/*
 * ANVIL 插帧 NPU 桥接（ANVIL 线落码 2026-12-25，接口仿 librife_bridge）：
 * dlopen QNN HTP 运行时，加载 ANVIL context 二进制（H*W*6 NHWC 入、H*W*3 残差出），
 * graphExecute 后残差叠加双帧均值并回写 CHW——对上层完全等价 RIFE 的中点帧语义。
 * 失败语义：任一步失败建会话返回 NULL / 推理返回非 0，上层整链回退 RIFE，播放零影响。
 * 依据：mpv-android-anvil demo（MIT）vf_anvil.c QNN loader 段移植；日志经回调交壳层 [Aura] 账口。
 */
#include <dlfcn.h>
#include <math.h>
#include <stdarg.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#include <pthread.h>
#include <arm_neon.h>

#include "QNN/QnnInterface.h"
#include "QNN/QnnTypes.h"
#include "QNN/System/QnnSystemInterface.h"
#include "QNN/HTP/QnnHtpDevice.h"
#include "QNN/HTP/QnnHtpPerfInfrastructure.h"

#define ANVIL_MAX_TENSORS 4

typedef Qnn_ErrorHandle_t (*GetProvidersFn)(const QnnInterface_t ***, uint32_t *);
typedef Qnn_ErrorHandle_t (*SysGetProvidersFn)(const QnnSystemInterface_t ***, uint32_t *);
typedef Qnn_ErrorHandle_t (*QnnLogCreateFn)(QnnLog_Callback_t, QnnLog_Level_t, Qnn_LogHandle_t *);
typedef Qnn_ErrorHandle_t (*QnnLogFreeFn)(Qnn_LogHandle_t);
typedef Qnn_ErrorHandle_t (*QnnErrorGetMsgFn)(Qnn_ErrorHandle_t, const char **);

/* 导出符号 C 链接（P/Invoke 按原名找入口；C++ 编译器默认改名=真机装载失败病根，vc78 实锤） */
#ifdef __cplusplus
#define ANVIL_API extern "C" __attribute__((visibility("default")))
#else
#define ANVIL_API __attribute__((visibility("default")))
#endif

/* —— 日志回调（壳层装配期注入；空=静默）—— */
typedef void (*anvil_log_fn)(const char *msg);
static anvil_log_fn g_log;

ANVIL_API void anvil_bridge_set_log_callback(anvil_log_fn cb) { g_log = cb; }

static void alog(const char *fmt, ...)
{
    if (!g_log) return;
    char buf[512];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(buf, sizeof(buf), fmt, ap);
    va_end(ap);
    g_log(buf);
}

/* QNN 后端日志接 [Aura] 账口（vc82）：HTP 真实报错全走这条通道，不再盲猜 */
static void qnn_log_cb(const char *fmt, QnnLog_Level_t level, uint64_t timestamp, va_list args)
{
    (void)timestamp;
    if (!g_log || !fmt) return;
    char buf[512];
    vsnprintf(buf, sizeof(buf), fmt, args);
    alog("QNN(L%u): %s", (unsigned)level, buf);
}

/* —— 会话状态 —— */
struct anvil_state {
    void *htp_lib;
    void *sys_lib;

    QNN_INTERFACE_VER_TYPE qnn;
    QNN_SYSTEM_INTERFACE_VER_TYPE sys;

    Qnn_BackendHandle_t backend;
    Qnn_ContextHandle_t context;
    Qnn_GraphHandle_t graph;
    QnnSystemContext_Handle_t sys_ctx;
    Qnn_LogHandle_t qnn_log;

    Qnn_Tensor_t in_tensors[ANVIL_MAX_TENSORS];
    Qnn_Tensor_t out_tensors[ANVIL_MAX_TENSORS];
    uint32_t n_in, n_out;

    uint32_t power_config_id;
    int power_config_set;
    QnnHtpDevice_Infrastructure_t *dev_infra; /* perfInfra 句柄（自适应电压档复用） */
    uint32_t corner_target, corner_max;       /* 当前电压档（vc100 自适应升档账） */

    /* I/O 缓冲（单缓冲，调用方串行） */
    float *input_buf;    /* H*W*6 float NHWC */
    float *output_buf;   /* H*W*3 float NHWC */
    uint8_t *in_quant_buf;
    uint8_t *out_quant_buf;
    uint32_t in_elems, out_elems;

    int input_is_quantized;
    int output_is_quantized;
    float in_scale, out_scale;
    int32_t in_offset, out_offset;

    /* vc106 异步推理（老板令「graphExecute 异步化」）：提交/收账拆分，
     * graphExecute 在桥内线程跑，与下一对的转换/等待重叠——吞吐上限≈max(推理,其余)。
     * 单飞口径：Submit 后必须 Complete 才能再 Submit（单量化缓冲，收账前不覆盖）。 */
    pthread_t exec_thread;
    int exec_thread_on;
    int exec_inline;         /* 线程创建失败=退回同步内联（语义不变） */
    pthread_mutex_t exec_mu;
    pthread_cond_t exec_cv;
    int exec_state;          /* 0=idle 1=submitted 2=done 3=failed */
    int exec_quit;
    double exec_submit_ms;   /* 提交时刻（打包后），exec 耗时=完成-提交（含唤起，口径同旧 process） */
    double exec_exec_ms;     /* 线程实测耗时（随 state 落账） */

    /* 分段耗时 EMA（vc101 定病账：打包/推理/合成，毫秒；0=尚无实测） */
    double ema_pack_ms, ema_exec_ms, ema_blend_ms;

    int ready;
};

#define ANVIL_EXEC_IDLE 0
#define ANVIL_EXEC_SUBMITTED 1
#define ANVIL_EXEC_DONE 2
#define ANVIL_EXEC_FAILED 3

static void *anvil_exec_loop(void *arg); /* 桥内推理线程（vc106 异步化，create 前向声明） */

static double now_ms(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec * 1000.0 + (double)ts.tv_nsec / 1000000.0;
}

static double ema_step(double ema, double sample)
{
    return ema <= 0.0 ? sample : ema + (sample - ema) * 0.25;
}

/* —— vc101 第二刀（老板令「自己改造优化」）：打包/合成 NEON 化 ——
 * Ace5 分段账实证：单帧 52ms 里打包+合成占 35ms（标量 roundf 逐元素），
 * 推理仅 17ms。NEON 向量化这两段，量化数学走向量、落盘走 48B 暂存。
 * 注：vcvtnq 就近偶数舍入与 roundf 半值远离零在量化边界差半级，视觉不可辨。 */

/* 量化打包：CHW 双帧 6 平面 → NHWC 6ch u8。8 像素一批，尾数走标量。 */
static void pack_quant_neon(const float *in0, const float *in1, uint32_t np,
                            float inv_s, int32_t off, uint8_t *dst)
{
    const float32x4_t vs = vdupq_n_f32(inv_s);
    const int32x4_t voff = vdupq_n_s32(off);
    uint8_t stage[48];
    uint32_t idx = 0;
    for (; idx + 8 <= np; idx += 8) {
        const float *p0 = in0 + idx, *p1 = in0 + np + idx, *p2 = in0 + 2 * np + idx;
        const float *p3 = in1 + idx, *p4 = in1 + np + idx, *p5 = in1 + 2 * np + idx;
        float32x4_t f[12];
        f[0] = vmulq_f32(vld1q_f32(p0), vs);  f[1] = vmulq_f32(vld1q_f32(p0 + 4), vs);
        f[2] = vmulq_f32(vld1q_f32(p1), vs);  f[3] = vmulq_f32(vld1q_f32(p1 + 4), vs);
        f[4] = vmulq_f32(vld1q_f32(p2), vs);  f[5] = vmulq_f32(vld1q_f32(p2 + 4), vs);
        f[6] = vmulq_f32(vld1q_f32(p3), vs);  f[7] = vmulq_f32(vld1q_f32(p3 + 4), vs);
        f[8] = vmulq_f32(vld1q_f32(p4), vs);  f[9] = vmulq_f32(vld1q_f32(p4 + 4), vs);
        f[10] = vmulq_f32(vld1q_f32(p5), vs); f[11] = vmulq_f32(vld1q_f32(p5 + 4), vs);
        for (int c = 0; c < 6; c++) {
            int32x4_t ia = vsubq_s32(vcvtnq_s32_f32(f[2 * c]), voff);
            int32x4_t ib = vsubq_s32(vcvtnq_s32_f32(f[2 * c + 1]), voff);
            ia = vminq_s32(vmaxq_s32(ia, vdupq_n_s32(0)), vdupq_n_s32(255));
            ib = vminq_s32(vmaxq_s32(ib, vdupq_n_s32(0)), vdupq_n_s32(255));
            int16x8_t h = vcombine_s16(vqmovn_s32(ia), vqmovn_s32(ib));
            uint8x8_t b = vreinterpret_u8_s8(vqmovn_s16(h));
            vst1_u8(stage + (size_t)c * 8, b);
        }
        memcpy(dst + (size_t)idx * 6, stage, 48);
    }
    for (; idx < np; idx++) {
        float v[6] = { in0[idx], in0[np + idx], in0[2 * np + idx],
                       in1[idx], in1[np + idx], in1[2 * np + idx] };
        uint8_t *d = dst + (size_t)idx * 6;
        for (int c = 0; c < 6; c++) {
            int iv = (int)(roundf(v[c] * inv_s) - (float)off);
            d[c] = (uint8_t)(iv < 0 ? 0 : (iv > 255 ? 255 : iv));
        }
    }
}

/* 量化合成：NHWC 3ch u8 残差 → 反量化 + 双帧均值 → clamp → CHW。16 像素一批。 */
static void blend_quant_neon(const float *in0, const float *in1, const uint8_t *qp,
                             uint32_t np, float out_s, float out_off, float *out)
{
    const float32x4_t vs = vdupq_n_f32(out_s);
    const float32x4_t vo = vdupq_n_f32(out_off);
    const float32x4_t vh = vdupq_n_f32(0.5f);
    const float32x4_t v0 = vdupq_n_f32(0.0f);
    const float32x4_t v1 = vdupq_n_f32(1.0f);
    uint32_t idx = 0;
    for (; idx + 16 <= np; idx += 16) {
        uint8x16x3_t q3 = vld3q_u8(qp + (size_t)idx * 3);
        for (int c = 0; c < 3; c++) {
            uint16x8_t wl = vmovl_u8(vget_low_u8(q3.val[c]));
            uint16x8_t wh = vmovl_u8(vget_high_u8(q3.val[c]));
            float32x4_t r0 = vmulq_f32(vaddq_f32(vcvtq_f32_s32(vreinterpretq_s32_u32(vmovl_u16(vget_low_u16(wl)))), vo), vs);
            float32x4_t r1 = vmulq_f32(vaddq_f32(vcvtq_f32_s32(vreinterpretq_s32_u32(vmovl_u16(vget_high_u16(wl)))), vo), vs);
            float32x4_t r2 = vmulq_f32(vaddq_f32(vcvtq_f32_s32(vreinterpretq_s32_u32(vmovl_u16(vget_low_u16(wh)))), vo), vs);
            float32x4_t r3 = vmulq_f32(vaddq_f32(vcvtq_f32_s32(vreinterpretq_s32_u32(vmovl_u16(vget_high_u16(wh)))), vo), vs);
            const float *a = in0 + (size_t)c * np + idx;
            const float *b = in1 + (size_t)c * np + idx;
            float *o = out + (size_t)c * np + idx;
            float32x4_t a0 = vmulq_f32(vaddq_f32(vld1q_f32(a), vld1q_f32(b)), vh);
            float32x4_t a1 = vmulq_f32(vaddq_f32(vld1q_f32(a + 4), vld1q_f32(b + 4)), vh);
            float32x4_t a2 = vmulq_f32(vaddq_f32(vld1q_f32(a + 8), vld1q_f32(b + 8)), vh);
            float32x4_t a3 = vmulq_f32(vaddq_f32(vld1q_f32(a + 12), vld1q_f32(b + 12)), vh);
            vst1q_f32(o, vminq_f32(vmaxq_f32(vaddq_f32(a0, r0), v0), v1));
            vst1q_f32(o + 4, vminq_f32(vmaxq_f32(vaddq_f32(a1, r1), v0), v1));
            vst1q_f32(o + 8, vminq_f32(vmaxq_f32(vaddq_f32(a2, r2), v0), v1));
            vst1q_f32(o + 12, vminq_f32(vmaxq_f32(vaddq_f32(a3, r3), v0), v1));
        }
    }
    for (; idx < np; idx++) {
        float res[3];
        const uint8_t *qpp = qp + (size_t)idx * 3;
        res[0] = out_s * ((float)qpp[0] + out_off);
        res[1] = out_s * ((float)qpp[1] + out_off);
        res[2] = out_s * ((float)qpp[2] + out_off);
        for (int c = 0; c < 3; c++) {
            float blend = (in0[c * np + idx] + in1[c * np + idx]) * 0.5f;
            float v = blend + res[c];
            if (v < 0.0f) v = 0.0f;
            if (v > 1.0f) v = 1.0f;
            out[c * np + idx] = v;
        }
    }
}

ANVIL_API const char *anvil_bridge_version(void) { return "anvil_bridge 1.3 (QNN HTP)"; }

/* 预载依赖：vendor DSP RPC + HTP Prepare + 档位 Stub（全路径，防命名空间搜不到） */

/* 在冒号分隔的搜索目录里逐段尝试 dlopen（"dir1:dir2" → dir1/lib、dir2/lib）。
   历史病根（vc80 真机实锤）：search_dir 整串拼进 snprintf，dlopen 把
   "dir1:dir2/libX.so" 当单个文件名，必然 not found。 */
static void *dlopen_in_search(const char *search_dir, const char *libname)
{
    char path[512];
    const char *p = search_dir;
    while (p && *p) {
        const char *e = strchr(p, ':');
        size_t n = e ? (size_t)(e - p) : strlen(p);
        if (n > 0 && n < sizeof(path) - 64) {
            memcpy(path, p, n);
            snprintf(path + n, sizeof(path) - n, "/%s", libname);
            void *h = dlopen(path, RTLD_NOW | RTLD_GLOBAL);
            if (h) return h;
        }
        if (!e) break;
        p = e + 1;
    }
    return NULL;
}

static void preload_deps(const char *dir, const char *soc)
{
    char path[512];

    void *h = dlopen("libcdsprpc.so", RTLD_NOW | RTLD_GLOBAL);
    if (!h) alog("preload libcdsprpc: %s（非致命）", dlerror());

    h = dlopen_in_search(dir, "libQnnHtpPrepare.so");
    if (!h) {
        snprintf(path, sizeof(path), "libQnnHtpPrepare.so 于 %s", dir);
        alog("preload libQnnHtpPrepare: %s（非致命）", path);
    }

    char stub[64];
    snprintf(stub, sizeof(stub), "libQnnHtp%sStub.so", soc);
    h = dlopen_in_search(dir, stub);
    if (!h) alog("preload %s: 各搜索目录均未命中（非致命）", stub);
}

/* HTP 性能档：拉满（performance mode + 睡眠禁用），插帧预算按实测回灌由上层管。
 * vc85 真机实锤：真机日志无任何性能档账 → 本块整段静默跳过，满档从未生效，
 * 单帧 80ms 是默认档跑出来的。vc86 补全每条失败路径的账 + 修类型强转（照 demo
 * vf_anvil.c:1829：dev_infra 是 QnnHtpDevice_Infrastructure_t，perfInfra 是其成员，
 * 直接强转成 PerfInfrastructure 是错的）。
 * vc100 自适应升档（老板令 2026-12-26「拉满需要什么档就用什么档」）：初始 NOM/TURBO/TURBO_PLUS，
 * 上层按插帧量缺口逐级升档（TURBO_PLUS→L2…L5→MAX），只升不降。 */
static int apply_corner(struct anvil_state *q, uint32_t corner_target, uint32_t corner_max)
{
    if (!q || !q->dev_infra || !q->power_config_set) return -1;
    QnnHtpPerfInfrastructure_PowerConfig_t dcvs;
    memset(&dcvs, 0, sizeof(dcvs));
    dcvs.option = QNN_HTP_PERF_INFRASTRUCTURE_POWER_CONFIGOPTION_DCVS_V3;
    dcvs.dcvsV3Config.contextId = q->power_config_id;
    dcvs.dcvsV3Config.setDcvsEnable = 1;
    dcvs.dcvsV3Config.dcvsEnable = 1;
    dcvs.dcvsV3Config.powerMode = QNN_HTP_PERF_INFRASTRUCTURE_POWERMODE_PERFORMANCE_MODE;
    dcvs.dcvsV3Config.setSleepLatency = 1;
    dcvs.dcvsV3Config.sleepLatency = 10;
    dcvs.dcvsV3Config.setSleepDisable = 1;
    dcvs.dcvsV3Config.sleepDisable = 1;
    dcvs.dcvsV3Config.setBusParams = 1;
    dcvs.dcvsV3Config.busVoltageCornerMin = DCVS_VOLTAGE_VCORNER_NOM;
    dcvs.dcvsV3Config.busVoltageCornerTarget = corner_target;
    dcvs.dcvsV3Config.busVoltageCornerMax = corner_max;
    dcvs.dcvsV3Config.setCoreParams = 1;
    dcvs.dcvsV3Config.coreVoltageCornerMin = DCVS_VOLTAGE_VCORNER_NOM;
    dcvs.dcvsV3Config.coreVoltageCornerTarget = corner_target;
    dcvs.dcvsV3Config.coreVoltageCornerMax = corner_max;

    QnnHtpPerfInfrastructure_PowerConfig_t rpc_lat;
    memset(&rpc_lat, 0, sizeof(rpc_lat));
    rpc_lat.option = QNN_HTP_PERF_INFRASTRUCTURE_POWER_CONFIGOPTION_RPC_CONTROL_LATENCY;
    rpc_lat.rpcControlLatencyConfig = 100;

    QnnHtpPerfInfrastructure_PowerConfig_t rpc_poll;
    memset(&rpc_poll, 0, sizeof(rpc_poll));
    rpc_poll.option = QNN_HTP_PERF_INFRASTRUCTURE_POWER_CONFIGOPTION_RPC_POLLING_TIME;
    rpc_poll.rpcPollingTimeConfig = 9999;

    const QnnHtpPerfInfrastructure_PowerConfig_t *configs[] = { &dcvs, &rpc_lat, &rpc_poll, NULL };
    Qnn_ErrorHandle_t perr = q->dev_infra->perfInfra.setPowerConfig(q->power_config_id, configs);
    if (perr != QNN_SUCCESS)
    {
        alog("HTP 电压档切换失败（target=0x%x max=0x%x err=0x%x）",
             corner_target, corner_max, (unsigned)perr);
        return -1;
    }
    q->corner_target = corner_target;
    q->corner_max = corner_max;
    alog("HTP 电压档已切（target=0x%x max=0x%x）", corner_target, corner_max);
    return 0;
}

/* 自适应升档出口（上层按插帧量缺口调用；只升不降由上层管） */
ANVIL_API int anvil_bridge_set_corner(void *handle, unsigned corner_target, unsigned corner_max)
{
    struct anvil_state *q = (struct anvil_state *)handle;
    if (!q || !q->ready) return -1;
    return apply_corner(q, (uint32_t)corner_target, (uint32_t)corner_max);
}

ANVIL_API void *anvil_bridge_create(const unsigned char *ctx_data, int ctx_len,
                          const char *search_dir, const char *soc,
                          int w, int h)
{
    if (!ctx_data || ctx_len <= 0 || !search_dir || !soc || w <= 0 || h <= 0) return NULL;

    const QnnSystemContext_GraphInfo_t *graphs = NULL;
    uint32_t num_graphs = 0;
    const char *graph_name = NULL;
    const QnnSystemContext_BinaryInfo_t *bin_info = NULL;
    Qnn_ContextBinarySize_t bin_info_size = 0;
    const QnnInterface_t **providers = NULL;
    uint32_t n_providers = 0;
    const QnnSystemInterface_t **sys_providers = NULL;
    uint32_t n_sys = 0;
    GetProvidersFn get_providers = NULL;
    SysGetProvidersFn sys_get = NULL;

    struct anvil_state *q = (struct anvil_state *)calloc(1, sizeof(*q));
    if (!q) return NULL;

    /* DSP RPC 加载 Skel 的搜索路径：fastrpc 官方口径以 ';' 分隔
     * （docs.qualcomm.com 教程原文 ADSP_LIBRARY_PATH="/vendor/lib/rfsa/adsp;$VENDOR_LIB;"）。
     * vc83 真机实锤：整串冒号被 DSP 加载器当一条不存在的路径，Skel 永远找不到，
     * contextCreateFromBinary 报 QNN_DEVICE_ERROR_INVALID_CONFIG(0x36b1)。
     * ':' 只是我们给 dlopen_in_search 的分隔符，进 ADSP 前统一换 ';'。 */
    {
        char adsp[2048];
        snprintf(adsp, sizeof(adsp), "%s", search_dir);
        for (char *p = adsp; *p; p++)
            if (*p == ':') *p = ';';
        setenv("LD_LIBRARY_PATH", adsp, 1);
        setenv("ADSP_LIBRARY_PATH", adsp, 1);
    }

    preload_deps(search_dir, soc);

    q->htp_lib = dlopen_in_search(search_dir, "libQnnHtp.so");
    if (!q->htp_lib) { alog("dlopen libQnnHtp: 各搜索目录均未命中（%s）", search_dir); goto fail; }

    q->sys_lib = dlopen_in_search(search_dir, "libQnnSystem.so");
    if (!q->sys_lib) { alog("dlopen libQnnSystem: 各搜索目录均未命中（%s）", search_dir); goto fail; }

    /* QNN 日志先建（backendCreate 前），HTP 报错经回调进 [Aura] */
    {
        QnnLogCreateFn log_create = (QnnLogCreateFn)dlsym(q->htp_lib, "QnnLog_create");
        if (log_create) {
            if (log_create(qnn_log_cb, QNN_LOG_LEVEL_WARN, &q->qnn_log) != QNN_SUCCESS)
                alog("QnnLog_create 失败（非致命，继续盲跑）");
        } else {
            alog("QnnLog_create 符号未找到（非致命）");
        }
    }

    get_providers = (GetProvidersFn)dlsym(q->htp_lib, "QnnInterface_getProviders");
    if (!get_providers) { alog("QnnInterface_getProviders 未找到"); goto fail; }
    providers = NULL;
    n_providers = 0;
    if (get_providers(&providers, &n_providers) != QNN_SUCCESS || n_providers == 0)
    { alog("getProviders 失败"); goto fail; }
    q->qnn = providers[0]->QNN_INTERFACE_VER_NAME;

    sys_get = (SysGetProvidersFn)dlsym(q->sys_lib, "QnnSystemInterface_getProviders");
    if (!sys_get) { alog("QnnSystemInterface_getProviders 未找到"); goto fail; }
    sys_providers = NULL;
    n_sys = 0;
    if (sys_get(&sys_providers, &n_sys) != QNN_SUCCESS || n_sys == 0)
    { alog("sys getProviders 失败"); goto fail; }
    q->sys = sys_providers[0]->QNN_SYSTEM_INTERFACE_VER_NAME;

    if (q->qnn.backendCreate(NULL, NULL, &q->backend) != QNN_SUCCESS)
    { alog("backendCreate 失败"); goto fail; }

    /* 图元数据：先经 System 接口读 context 二进制 */
    if (q->sys.systemContextCreate(&q->sys_ctx) != QNN_SUCCESS)
    { alog("systemContextCreate 失败"); goto fail; }

    bin_info = NULL;
    bin_info_size = 0;
    if (q->sys.systemContextGetBinaryInfo(q->sys_ctx, (void *)ctx_data, (uint64_t)ctx_len,
                                          &bin_info, &bin_info_size) != QNN_SUCCESS)
    { alog("systemContextGetBinaryInfo 失败（档位不匹配？soc=%s）", soc); goto fail; }

    graphs = bin_info->contextBinaryInfoV1.graphs;
    num_graphs = bin_info->contextBinaryInfoV1.numGraphs;
    if (bin_info->version == QNN_SYSTEM_CONTEXT_BINARY_INFO_VERSION_2) {
        graphs = bin_info->contextBinaryInfoV2.graphs;
        num_graphs = bin_info->contextBinaryInfoV2.numGraphs;
    } else if (bin_info->version == QNN_SYSTEM_CONTEXT_BINARY_INFO_VERSION_3) {
        graphs = bin_info->contextBinaryInfoV3.graphs;
        num_graphs = bin_info->contextBinaryInfoV3.numGraphs;
    }
    if (!graphs || num_graphs == 0) { alog("context 无图"); goto fail; }

    if (graphs[0].version == QNN_SYSTEM_CONTEXT_GRAPH_INFO_VERSION_1) {
        graph_name = graphs[0].graphInfoV1.graphName;
        q->n_in = graphs[0].graphInfoV1.numGraphInputs;
        q->in_tensors[0] = graphs[0].graphInfoV1.graphInputs[0];
        q->out_tensors[0] = graphs[0].graphInfoV1.graphOutputs[0];
        q->n_out = graphs[0].graphInfoV1.numGraphOutputs;
    } else if (graphs[0].version == QNN_SYSTEM_CONTEXT_GRAPH_INFO_VERSION_2) {
        graph_name = graphs[0].graphInfoV2.graphName;
        q->n_in = graphs[0].graphInfoV2.numGraphInputs;
        q->in_tensors[0] = graphs[0].graphInfoV2.graphInputs[0];
        q->out_tensors[0] = graphs[0].graphInfoV2.graphOutputs[0];
        q->n_out = graphs[0].graphInfoV2.numGraphOutputs;
    } else if (graphs[0].version == QNN_SYSTEM_CONTEXT_GRAPH_INFO_VERSION_3) {
        graph_name = graphs[0].graphInfoV3.graphName;
        q->n_in = graphs[0].graphInfoV3.numGraphInputs;
        q->in_tensors[0] = graphs[0].graphInfoV3.graphInputs[0];
        q->out_tensors[0] = graphs[0].graphInfoV3.graphOutputs[0];
        q->n_out = graphs[0].graphInfoV3.numGraphOutputs;
    }
    if (!graph_name || q->n_in == 0 || q->n_out == 0) { alog("图元数据无效"); goto fail; }
    alog("图 %s：入 %u 出 %u", graph_name, q->n_in, q->n_out);

    /* 元数据求和（多输入/输出拼接） */
    {
        const Qnn_Tensor_t *mi = NULL, *mo = NULL;
        if (graphs[0].version == QNN_SYSTEM_CONTEXT_GRAPH_INFO_VERSION_1) {
            mi = graphs[0].graphInfoV1.graphInputs;
            mo = graphs[0].graphInfoV1.graphOutputs;
        } else if (graphs[0].version == QNN_SYSTEM_CONTEXT_GRAPH_INFO_VERSION_2) {
            mi = graphs[0].graphInfoV2.graphInputs;
            mo = graphs[0].graphInfoV2.graphOutputs;
        } else {
            mi = graphs[0].graphInfoV3.graphInputs;
            mo = graphs[0].graphInfoV3.graphOutputs;
        }
        q->in_elems = 0;
        for (uint32_t i = 0; i < q->n_in && i < ANVIL_MAX_TENSORS; i++) {
            uint32_t e = 1;
            for (uint32_t d = 0; d < mi[i].v1.rank; d++) e *= mi[i].v1.dimensions[d];
            q->in_elems += e;
        }
        q->out_elems = 0;
        for (uint32_t i = 0; i < q->n_out && i < ANVIL_MAX_TENSORS; i++) {
            uint32_t e = 1;
            for (uint32_t d = 0; d < mo[i].v1.rank; d++) e *= mo[i].v1.dimensions[d];
            q->out_elems += e;
        }
        /* 分辨率闸：context 与源尺寸必须一致（ANVIL 模型定尺寸），不符=回退 RIFE */
        if (q->in_elems != (uint32_t)w * h * 6 || q->out_elems != (uint32_t)w * h * 3) {
            alog("context 尺寸 %ux%u 与源 %dx%d 不符，回退 RIFE",
                 q->in_elems / 6, q->out_elems / 3, w, h);
            goto fail;
        }
        /* INT8 量化判别：UFIXED_POINT_8=0x0408 / SFIXED_POINT_8=0x0308 */
        uint32_t in_dt = mi[0].v1.dataType;
        uint32_t out_dt = mo[0].v1.dataType;
        q->input_is_quantized = (in_dt == 0x0408 || in_dt == 0x0308);
        q->output_is_quantized = (out_dt == 0x0408 || out_dt == 0x0308);
        if (q->input_is_quantized) {
            q->in_scale = mi[0].v1.quantizeParams.scaleOffsetEncoding.scale;
            q->in_offset = mi[0].v1.quantizeParams.scaleOffsetEncoding.offset;
            alog("输入量化 scale=%f offset=%d", q->in_scale, (int)q->in_offset);
        }
        if (q->output_is_quantized) {
            q->out_scale = mo[0].v1.quantizeParams.scaleOffsetEncoding.scale;
            q->out_offset = mo[0].v1.quantizeParams.scaleOffsetEncoding.offset;
            alog("输出量化 scale=%f offset=%d", q->out_scale, (int)q->out_offset);
        }
    }

    if (q->input_is_quantized) {
        q->in_quant_buf = (uint8_t *)calloc(q->in_elems, 1);
        if (!q->in_quant_buf) goto fail;
    } else {
        q->input_buf = (float *)calloc(q->in_elems, sizeof(float));
        if (!q->input_buf) goto fail;
    }
    if (q->output_is_quantized) {
        q->out_quant_buf = (uint8_t *)calloc(q->out_elems, 1);
        if (!q->out_quant_buf) goto fail;
    } else {
        q->output_buf = (float *)calloc(q->out_elems, sizeof(float));
        if (!q->output_buf) goto fail;
    }

    {
        Qnn_ErrorHandle_t ctx_err = q->qnn.contextCreateFromBinary(q->backend, NULL, NULL, ctx_data,
                                                                   (Qnn_ContextBinarySize_t)ctx_len, &q->context, NULL);
        if (ctx_err != QNN_SUCCESS)
        {
            alog("contextCreateFromBinary 失败 err=0x%llx（查 ADSP_LIBRARY_PATH=%s 有 libQnnHtp%sSkel.so）",
                 (unsigned long long)(uintptr_t)ctx_err, search_dir, soc);
            QnnErrorGetMsgFn get_msg = (QnnErrorGetMsgFn)dlsym(q->htp_lib, "QnnError_getMessage");
            if (get_msg) {
                const char *msg = NULL;
                if (get_msg(ctx_err, &msg) == QNN_SUCCESS && msg)
                    alog("QNN 错误详情: %s", msg);
                else
                    alog("QNN 错误详情: 不可得");
            }
            goto fail;
        }
    }

    if (q->qnn.graphRetrieve(q->context, graph_name, &q->graph) != QNN_SUCCESS)
    { alog("graphRetrieve 失败"); goto fail; }

    {
        QnnDevice_Infrastructure_t dev_infra = NULL;
        Qnn_ErrorHandle_t infra_err = q->qnn.deviceGetInfrastructure
            ? q->qnn.deviceGetInfrastructure(&dev_infra) : QNN_DEVICE_ERROR_UNSUPPORTED_FEATURE;
        if (infra_err != QNN_SUCCESS || !dev_infra)
        {
            alog("HTP 性能档未生效：deviceGetInfrastructure err=0x%llx infra=%p（接口缺失或后端未实现）",
                 (unsigned long long)(uintptr_t)infra_err, dev_infra);
        }
        else
        {
            q->dev_infra = (QnnHtpDevice_Infrastructure_t *)dev_infra;
            QnnHtpDevice_Infrastructure_t *htpInfra = q->dev_infra;
            if (!htpInfra->perfInfra.createPowerConfigId || !htpInfra->perfInfra.setPowerConfig)
            {
                alog("HTP 性能档未生效：perfInfra 接口缺失（create=%p set=%p）",
                     (void *)htpInfra->perfInfra.createPowerConfigId,
                     (void *)htpInfra->perfInfra.setPowerConfig);
            }
            else
            {
                Qnn_ErrorHandle_t cid_err = htpInfra->perfInfra.createPowerConfigId(0, 0, &q->power_config_id);
                if (cid_err != QNN_SUCCESS)
                {
                    alog("HTP 性能档未生效：createPowerConfigId err=0x%llx",
                         (unsigned long long)(uintptr_t)cid_err);
                }
                else
                {
                    q->power_config_set = 1;
                    apply_corner(q, DCVS_VOLTAGE_VCORNER_TURBO, DCVS_VOLTAGE_VCORNER_TURBO_PLUS);
                }
            }
        }
    }

    /* 张量绑定 clientBuf（元数据拷贝后改内存指针） */
    {
        uint32_t off = 0;
        for (uint32_t i = 0; i < q->n_in && i < ANVIL_MAX_TENSORS; i++) {
            /* 首元已在元数据段拷入；其余拷元数据再绑缓冲 */
            if (i > 0) {
                const Qnn_Tensor_t *mi = NULL;
                if (graphs[0].version == QNN_SYSTEM_CONTEXT_GRAPH_INFO_VERSION_1) mi = graphs[0].graphInfoV1.graphInputs;
                else if (graphs[0].version == QNN_SYSTEM_CONTEXT_GRAPH_INFO_VERSION_2) mi = graphs[0].graphInfoV2.graphInputs;
                else mi = graphs[0].graphInfoV3.graphInputs;
                q->in_tensors[i] = mi[i];
            }
            q->in_tensors[i].v1.memType = QNN_TENSORMEMTYPE_RAW;
            uint32_t e = 1;
            for (uint32_t d = 0; d < q->in_tensors[i].v1.rank; d++) e *= q->in_tensors[i].v1.dimensions[d];
            if (q->input_is_quantized) {
                q->in_tensors[i].v1.clientBuf.data = q->in_quant_buf + off;
                q->in_tensors[i].v1.clientBuf.dataSize = e;
                off += e;
            } else {
                q->in_tensors[i].v1.clientBuf.data = (uint8_t *)q->input_buf + off * sizeof(float);
                q->in_tensors[i].v1.clientBuf.dataSize = e * sizeof(float);
                off += e;
            }
        }
        off = 0;
        for (uint32_t i = 0; i < q->n_out && i < ANVIL_MAX_TENSORS; i++) {
            if (i > 0) {
                const Qnn_Tensor_t *mo = NULL;
                if (graphs[0].version == QNN_SYSTEM_CONTEXT_GRAPH_INFO_VERSION_1) mo = graphs[0].graphInfoV1.graphOutputs;
                else if (graphs[0].version == QNN_SYSTEM_CONTEXT_GRAPH_INFO_VERSION_2) mo = graphs[0].graphInfoV2.graphOutputs;
                else mo = graphs[0].graphInfoV3.graphOutputs;
                q->out_tensors[i] = mo[i];
            }
            q->out_tensors[i].v1.memType = QNN_TENSORMEMTYPE_RAW;
            uint32_t e = 1;
            for (uint32_t d = 0; d < q->out_tensors[i].v1.rank; d++) e *= q->out_tensors[i].v1.dimensions[d];
            if (q->output_is_quantized) {
                q->out_tensors[i].v1.clientBuf.data = q->out_quant_buf + off;
                q->out_tensors[i].v1.clientBuf.dataSize = e;
                off += e;
            } else {
                q->out_tensors[i].v1.clientBuf.data = (uint8_t *)q->output_buf + off * sizeof(float);
                q->out_tensors[i].v1.clientBuf.dataSize = e * sizeof(float);
                off += e;
            }
        }
    }

    /* vc106 异步推理线程（graphExecute 与下一对转换/等待重叠；创建失败退内联同步） */
    pthread_mutex_init(&q->exec_mu, NULL);
    pthread_cond_init(&q->exec_cv, NULL);
    if (pthread_create(&q->exec_thread, NULL, anvil_exec_loop, q) == 0)
    {
        q->exec_thread_on = 1;
    }
    else
    {
        q->exec_inline = 1;
        alog("推理线程创建失败，退回同步内联（语义不变）");
    }

    q->ready = 1;
    alog("ANVIL 会话就绪（in=%u out=%u 量化 入%d出%d 异步%s）",
         q->in_elems, q->out_elems, q->input_is_quantized, q->output_is_quantized,
         q->exec_inline ? "关" : "开");
    return q;

fail:
    if (q->sys_ctx) q->sys.systemContextFree(q->sys_ctx);
    if (q->context) q->qnn.contextFree(q->context, NULL);
    if (q->backend) q->qnn.backendFree(q->backend);
    if (q->htp_lib) dlclose(q->htp_lib);
    if (q->sys_lib) dlclose(q->sys_lib);
    free(q->input_buf); free(q->output_buf); free(q->in_quant_buf); free(q->out_quant_buf);
    free(q);
    return NULL;
}

/* 残差+均值合成（可选量化），process 与 complete 共用 */
static void blend_out(const struct anvil_state *q, const float *in0, const float *in1,
                      uint32_t np, float *out)
{
    if (q->output_is_quantized) {
        blend_quant_neon(in0, in1, q->out_quant_buf, np, q->out_scale,
                         (float)q->out_offset, out);
    } else {
        for (uint32_t idx = 0; idx < np; idx++) {
            const float *res = q->output_buf + idx * 3;
            for (int c = 0; c < 3; c++) {
                float blend = (in0[c * np + idx] + in1[c * np + idx]) * 0.5f;
                float v = blend + res[c];
                if (v < 0.0f) v = 0.0f;
                if (v > 1.0f) v = 1.0f;
                out[c * np + idx] = v;
            }
        }
    }
}

/* 桥内推理线程：等提交 → graphExecute → 落账唤醒（vc106 异步化） */
static void *anvil_exec_loop(void *arg)
{
    struct anvil_state *q = (struct anvil_state *)arg;
    for (;;)
    {
        pthread_mutex_lock(&q->exec_mu);
        while (!q->exec_quit && q->exec_state != ANVIL_EXEC_SUBMITTED)
            pthread_cond_wait(&q->exec_cv, &q->exec_mu);
        if (q->exec_quit)
        {
            pthread_mutex_unlock(&q->exec_mu);
            break;
        }
        double t_submit = q->exec_submit_ms;
        pthread_mutex_unlock(&q->exec_mu);

        Qnn_ErrorHandle_t err = q->qnn.graphExecute(q->graph, q->in_tensors, q->n_in,
                                                    q->out_tensors, q->n_out, NULL, NULL);
        double t_end = now_ms();

        pthread_mutex_lock(&q->exec_mu);
        q->exec_exec_ms = t_end - t_submit;
        q->exec_state = (err == QNN_SUCCESS) ? ANVIL_EXEC_DONE : ANVIL_EXEC_FAILED;
        pthread_cond_broadcast(&q->exec_cv);
        pthread_mutex_unlock(&q->exec_mu);
    }
    return NULL;
}

/* 提交推理：打包（同步，用完调用方指针即收）→ 交桥内线程跑 graphExecute。
 * 返回 0 成功；-4=上一步未收账（单飞违例，调用方口径错）。 */
ANVIL_API int anvil_bridge_submit(void *handle, const float *in0, const float *in1,
                                  int w, int h)
{
    struct anvil_state *q = (struct anvil_state *)handle;
    if (!q || !q->ready) return -1;
    uint32_t np = (uint32_t)w * h;
    if (q->in_elems != np * 6) return -2;

    pthread_mutex_lock(&q->exec_mu);
    if (!q->exec_inline && q->exec_state == ANVIL_EXEC_SUBMITTED)
    {
        pthread_mutex_unlock(&q->exec_mu);
        return -4;
    }
    pthread_mutex_unlock(&q->exec_mu);

    /* 打包：CHW([R平面][G平面][B平面]) → NHWC 6ch [r0,g0,b0,r1,g1,b1] */
    double t0 = now_ms();
    if (q->input_is_quantized) {
        pack_quant_neon(in0, in1, np, 1.0f / q->in_scale, q->in_offset, q->in_quant_buf);
    } else {
        for (uint32_t idx = 0; idx < np; idx++) {
            float *dst = q->input_buf + idx * 6;
            dst[0] = in0[idx]; dst[1] = in0[np + idx]; dst[2] = in0[2 * np + idx];
            dst[3] = in1[idx]; dst[4] = in1[np + idx]; dst[5] = in1[2 * np + idx];
        }
    }
    double t1 = now_ms();
    q->ema_pack_ms = ema_step(q->ema_pack_ms, t1 - t0);

    if (q->exec_inline) return 0; /* 内联模式：complete 里同步跑 */

    pthread_mutex_lock(&q->exec_mu);
    q->exec_submit_ms = t1;
    q->exec_state = ANVIL_EXEC_SUBMITTED;
    pthread_cond_broadcast(&q->exec_cv);
    pthread_mutex_unlock(&q->exec_mu);
    return 0;
}

/* 收账：等桥内推理完成 → 残差+均值合成 → CHW。返回 0 成功；非 0 失败（上层回退/关链）。 */
ANVIL_API int anvil_bridge_complete(void *handle, const float *in0, const float *in1,
                                    int w, int h, float *out)
{
    struct anvil_state *q = (struct anvil_state *)handle;
    if (!q || !q->ready) return -1;
    uint32_t np = (uint32_t)w * h;
    if (q->in_elems != np * 6) return -2;

    double t1;
    if (q->exec_inline)
    {
        t1 = now_ms();
        if (q->qnn.graphExecute(q->graph, q->in_tensors, q->n_in,
                                q->out_tensors, q->n_out, NULL, NULL) != QNN_SUCCESS)
            return -3;
        q->ema_exec_ms = ema_step(q->ema_exec_ms, now_ms() - t1);
    }
    else
    {
        pthread_mutex_lock(&q->exec_mu);
        while (q->exec_state == ANVIL_EXEC_SUBMITTED)
            pthread_cond_wait(&q->exec_cv, &q->exec_mu);
        int st = q->exec_state;
        double exec_ms = q->exec_exec_ms;
        q->exec_state = ANVIL_EXEC_IDLE;
        pthread_mutex_unlock(&q->exec_mu);
        if (st != ANVIL_EXEC_DONE) return -3;
        q->ema_exec_ms = ema_step(q->ema_exec_ms, exec_ms);
    }

    /* 合成：blend=(warp0+warp1)/2 + 残差，clamp [0,1]，回写 CHW */
    double t2 = now_ms();
    blend_out(q, in0, in1, np, out);
    double t3 = now_ms();
    q->ema_blend_ms = ema_step(q->ema_blend_ms, t3 - t2);
    return 0;
}

/* CHW 双帧 → NHWC 6 通道（可选量化）→ graphExecute → 残差+均值合成 → CHW。
 * 同步等价口径（submit+complete），供兼容与冒烟；流水线走 submit/complete 拆分。
 * 返回 0 成功；非 0 失败（上层回退/关链）。 */
ANVIL_API int anvil_bridge_process(void *handle, const float *in0, const float *in1,
                         int w, int h, float timestep, float *out)
{
    (void)timestep;
    int sret = anvil_bridge_submit(handle, in0, in1, w, h);
    if (sret != 0) return sret;
    return anvil_bridge_complete(handle, in0, in1, w, h, out);
}

/* 分段耗时读数（vc101 定病账）：out[0]=打包 out[1]=推理 out[2]=合成，毫秒 EMA；0=尚无实测。 */
ANVIL_API int anvil_bridge_get_stage_ms(void *handle, double out[3])
{
    struct anvil_state *q = (struct anvil_state *)handle;
    if (!q || !q->ready || !out) return -1;
    out[0] = q->ema_pack_ms;
    out[1] = q->ema_exec_ms;
    out[2] = q->ema_blend_ms;
    return 0;
}

ANVIL_API void anvil_bridge_destroy(void *handle)
{
    struct anvil_state *q = (struct anvil_state *)handle;
    if (!q) return;
    if (q->exec_thread_on)
    {
        pthread_mutex_lock(&q->exec_mu);
        q->exec_quit = 1;
        pthread_cond_broadcast(&q->exec_cv);
        pthread_mutex_unlock(&q->exec_mu);
        pthread_join(q->exec_thread, NULL); /* 在途推理跑完再拆（防悬垂） */
    }
    if (q->exec_thread_on || q->exec_inline)
    {
        pthread_mutex_destroy(&q->exec_mu);
        pthread_cond_destroy(&q->exec_cv);
    }
    if (q->context) q->qnn.contextFree(q->context, NULL);
    if (q->backend) q->qnn.backendFree(q->backend);
    if (q->sys_ctx) q->sys.systemContextFree(q->sys_ctx);
    if (q->qnn_log) {
        QnnLogFreeFn log_free = (QnnLogFreeFn)dlsym(q->htp_lib, "QnnLog_free");
        if (log_free) log_free(q->qnn_log);
    }
    if (q->htp_lib) dlclose(q->htp_lib);
    if (q->sys_lib) dlclose(q->sys_lib);
    free(q->input_buf); free(q->output_buf); free(q->in_quant_buf); free(q->out_quant_buf);
    free(q);
}
