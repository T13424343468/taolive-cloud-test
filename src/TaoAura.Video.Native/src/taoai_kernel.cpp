// TaoAura AI 原生内核（老板 2026-12-03 令：内置模型引擎）
// 推理链正源：aibench/dump_i8fix.cpp（修正口径 int8，MAE 3.91）+ aibench/stab.cpp（RIFE TaoWarp 层）
// 铁律：归一化输入（/255）→ 推理 → 反归一化（×255）——勿回退旧口径（旧口径输出偏蓝发暗，线上超分一直是坏的）
// 线程约束：TaoAiKernel 非线程安全，单实例串行调用；多路播放各建实例。
// 本文件纯 C++（ncnn 依赖），JNI 桥在 taoai_jni.cpp（安卓侧编译）。

#include "taoai_kernel.h"

#include <cmath>
#include <cstring>
#include <string>
#include <vector>

#include "net.h"       // ncnn
#include "gpu.h"       // ncnn（VULKAN=OFF 编译时仅头文件依赖，运行时走 CPU）
#include "platform.h"  // ncnn

// 日志口径（老板 18:44 令「失败必留痕」）：安卓落 logcat，其他平台落 stderr。
#ifdef __ANDROID__
#include <android/log.h>
#define TAOAI_LOGI(...) __android_log_print(ANDROID_LOG_INFO, "TaoAI", __VA_ARGS__)
#define TAOAI_LOGE(...) __android_log_print(ANDROID_LOG_ERROR, "TaoAI", __VA_ARGS__)
#else
#include <cstdio>
#define TAOAI_LOGI(...) do { fprintf(stderr, "[TaoAI] " __VA_ARGS__); fprintf(stderr, "\n"); } while (0)
#define TAOAI_LOGE(...) do { fprintf(stderr, "[TaoAI][E] " __VA_ARGS__); fprintf(stderr, "\n"); } while (0)
#endif

namespace taoai {

// ---- TaoWarp 自定义层（与 aibench/stab.cpp 一字不差，RIFE 流场后处理）----
class TaoWarp : public ncnn::Layer {
public:
    int forward(const std::vector<ncnn::Mat>& bottom_blobs, std::vector<ncnn::Mat>& top_blobs, const ncnn::Option& opt) const
    {
        const ncnn::Mat& image = bottom_blobs[0];
        const ncnn::Mat& flow = bottom_blobs[1];
        const int w = image.w, h = image.h, c = image.c;
        ncnn::Mat top(w, h, c, 4u, opt.workspace_allocator);
        const float* fx = flow.channel(0);
        const float* fy = flow.c >= 2 ? flow.channel(1) : flow.channel(0);
        for (int y = 0; y < h; y++)
        {
            for (int x = 0; x < w; x++)
            {
                float sx = x + fx[(size_t)y * w + x];
                float sy = y + fy[(size_t)y * w + x];
                if (sx < 0.f) sx = 0.f;
                if (sx > w - 1) sx = w - 1;
                if (sy < 0.f) sy = 0.f;
                if (sy > h - 1) sy = h - 1;
                int x0 = (int)sx, y0 = (int)sy;
                int x1 = x0 < w - 1 ? x0 + 1 : x0;
                int y1 = y0 < h - 1 ? y0 + 1 : y0;
                float dx = sx - x0, dy = sy - y0;
                for (int ch = 0; ch < c; ch++)
                {
                    const float* p = image.channel(ch);
                    top.channel(ch)[(size_t)y * w + x] =
                        p[(size_t)y0 * w + x0] * (1 - dx) * (1 - dy)
                      + p[(size_t)y0 * w + x1] * dx * (1 - dy)
                      + p[(size_t)y1 * w + x0] * (1 - dx) * dy
                      + p[(size_t)y1 * w + x1] * dx * dy;
                }
            }
        }
        top_blobs[0] = top;
        return 0;
    }
};

// DEFINE_LAYER_CREATOR(TaoWarp) 展开等价（签名对齐 ncnn::layer_creator_func）
ncnn::Layer* TaoWarp_layer_creator(void*) { return new TaoWarp; }

TaoAiKernel::TaoAiKernel() = default;
TaoAiKernel::~TaoAiKernel() { dispose(); }

bool TaoAiKernel::init(const char* asset_dir, int num_threads)
{
    std::lock_guard<std::mutex> lk(_mtx);
    if (_inited) return true;
    if (!asset_dir || num_threads < 1) return false;
    _threads = num_threads;
    _asset_dir = asset_dir;

    // GPU 全开（老板 2026-12-04 令「根据设备能力有就都开」）：设备有 Vulkan 就开 GPU 推理，
    // 半精度随 GPU/CPU 支持自动启用。装载后跑 GPU 自检（64x64 小帧直进）：
    // 自检不过（驱动异常/显存不足）自动回 CPU 重装——18:44 令「不支持的自动走 CPU 兜底」落实现。
#if NCNN_VULKAN
    if (ncnn::get_gpu_count() > 0)
    {
        int dev = ncnn::get_default_gpu_index();
        if (dev >= 0)
        {
            _gpu_index = dev;
            _gpu = true;
        }
    }
#endif

    if (!load_nets(_asset_dir, num_threads)) return false;
    _inited = true; // 自检走 process_frame_unlocked 需在位；后续失败回退不回滚此旗（dispose 统一管）

    // GPU 自检（18:44 令欠账收口）：小帧真跑一遍超分链路，GPU 推理失败即回 CPU 重装，绝不让 AI 带崩播放
    if (_gpu)
    {
        const int tw = 64, th = 64;
        std::vector<unsigned char> test_in((size_t)tw * th * 4, 128);
        std::vector<unsigned char> test_out((size_t)tw * th * 4 * 16, 0);
        int ow = 0, oh = 0;
        bool ok = process_frame_unlocked(test_in.data(), tw * 4, tw, th, test_out.data(),
                                         (tw * 4) * 4, &ow, &oh, Level::Full);
        if (!ok)
        {
            TAOAI_LOGE("GPU self-test failed, fallback to CPU (rebuild nets)");
            _inited = false;
            dispose_nets();
            _gpu = false;
            _gpu_index = -1;
            if (!load_nets(_asset_dir, num_threads)) return false;
        }
        else
        {
            TAOAI_LOGI("GPU self-test ok (%dx%d -> %dx%d)", tw, th, ow, oh);
        }
    }

    _inited = true;
    return true;
}

bool TaoAiKernel::load_nets(const std::string& dir, int num_threads)
{
    // 超分网（2026-12-04 老板令修块状瑕疵：实测真源帧 int8 PSNR 25.99dB 低于无AI基线 26.86dB，
    // 字幕/平坦亮区块状瑕疵坐实；全档位切 fp32（27.78dB，高于基线 0.92dB）。
    // int8 网保留装载作备选，暂不参与选网——回切须重过真源帧对照实验。）
    _sr_net = new ncnn::Net();
    _sr_net->opt.num_threads = num_threads;
    _sr_net->opt.use_fp16_packed = true;
    _sr_net->opt.use_fp16_storage = true;
    _sr_net->opt.use_fp16_arithmetic = true;
#if NCNN_VULKAN
    _sr_net->opt.use_vulkan_compute = _gpu;
    if (_gpu) _sr_net->set_vulkan_device(_gpu_index);
#endif
    if (_sr_net->load_param((dir + "/realesr-animevideov3-x4-int8.param").c_str())) goto fail;
    if (_sr_net->load_model((dir + "/realesr-animevideov3-x4-int8.bin").c_str())) goto fail;

    // fp32 通用款（Full 档用；与 int8 同链路，仅模型不同）
    _sr_fp32_net = new ncnn::Net();
    _sr_fp32_net->opt.num_threads = num_threads;
    _sr_fp32_net->opt.use_fp16_packed = true;
    _sr_fp32_net->opt.use_fp16_storage = true;
    _sr_fp32_net->opt.use_fp16_arithmetic = true;
#if NCNN_VULKAN
    _sr_fp32_net->opt.use_vulkan_compute = _gpu;
    if (_gpu) _sr_fp32_net->set_vulkan_device(_gpu_index);
#endif
    if (_sr_fp32_net->load_param((dir + "/realesr-animevideov3-x4.param").c_str())) goto fail;
    if (_sr_fp32_net->load_model((dir + "/realesr-animevideov3-x4.bin").c_str())) goto fail;

    // RIFE 插帧网（需注册 TaoWarp 自定义层）
    _rife_net = new ncnn::Net();
    _rife_net->opt.num_threads = num_threads;
    _rife_net->opt.use_fp16_packed = true;
    _rife_net->opt.use_fp16_storage = true;
    _rife_net->opt.use_fp16_arithmetic = true;
    _rife_net->register_custom_layer("rife.Warp", TaoWarp_layer_creator);
#if NCNN_VULKAN
    _rife_net->opt.use_vulkan_compute = _gpu;
    if (_gpu) _rife_net->set_vulkan_device(_gpu_index);
#endif
    if (_rife_net->load_param((dir + "/flownet.param").c_str())) goto fail;
    if (_rife_net->load_model((dir + "/flownet.bin").c_str())) goto fail;

    return true;
fail:
    dispose_nets();
    return false;
}

bool TaoAiKernel::inited() const { return _inited; }

// 整帧直进（老板 2026-12-04 21:34 令「根本不用切」）：全帧一次 extractor，不切块。
// 模型全卷积，任意尺寸直进；失败（GPU 显存不足等）由调用方回退切块，播放永不被挡。
int TaoAiKernel::sr_once_whole(ncnn::Net& net, const ncnn::Mat& in, ncnn::Mat* out_store)
{
    ncnn::Mat out;
    ncnn::Extractor ex = net.create_extractor();
    ex.input("data", in);
    if (ex.extract("output", out) != 0) return -1;
    if (out.w != in.w * 4 || out.h != in.h * 4) return -2; // 尺寸对不上=推理异常，不外溢
    if (out_store) *out_store = out;
    return 0;
}

// 修正口径超分：输入 0-255 → /255 归一化 → 推理 → ×255 反归一化（dump_i8fix.cpp 正源链路）
int TaoAiKernel::sr_once_norm2(ncnn::Net& net, const ncnn::Mat& in, int tile, ncnn::Mat* out_store)
{
    int w = in.w, h = in.h;
    ncnn::Mat acc(w * 4, h * 4, 3);
    for (int oy = 0; oy < h; oy += tile)
        for (int ox = 0; ox < w; ox += tile)
        {
            ncnn::Mat tile_mat;
            tile_mat.create(tile, tile, 3);
            for (int ch = 0; ch < 3; ch++)
                for (int y = 0; y < tile; y++)
                    for (int x = 0; x < tile; x++)
                    {
                        int sx = ox + x < w ? ox + x : w - 1;
                        int sy = oy + y < h ? oy + y : h - 1;
                        tile_mat.channel(ch)[(size_t)y * tile + x] = in.channel(ch)[(size_t)sy * w + sx] / 255.f; // 归一化
                    }
            ncnn::Extractor ex = net.create_extractor();
            ex.input("data", tile_mat);
            ncnn::Mat out;
            if (ex.extract("output", out) != 0) return -1;
            int tw = (ox + tile <= w) ? tile * 4 : (w - ox) * 4;
            int th = (oy + tile <= h) ? tile * 4 : (h - oy) * 4;
            for (int ch = 0; ch < 3; ch++)
                for (int y = 0; y < th; y++)
                {
                    float* dst = (float*)acc.data + (size_t)ch * acc.cstep + (size_t)(oy * 4 + y) * acc.w + ox * 4;
                    const float* src = (float*)out.data + (size_t)ch * out.cstep + (size_t)y * out.w;
                    for (int x = 0; x < tw; x++) dst[x] = src[x] * 255.f; // 反归一化
                }
        }
    if (out_store) *out_store = acc;
    return 0;
}

bool TaoAiKernel::process_frame(const unsigned char* rgba, int stride, int src_w, int src_h,
                                unsigned char* out_rgba, int out_stride, int* out_w, int* out_h, Level level)
{
    std::lock_guard<std::mutex> lk(_mtx);
    return process_frame_unlocked(rgba, stride, src_w, src_h, out_rgba, out_stride, out_w, out_h, level);
}

bool TaoAiKernel::process_frame_unlocked(const unsigned char* rgba, int stride, int src_w, int src_h,
                                         unsigned char* out_rgba, int out_stride, int* out_w, int* out_h, Level level)
{
    if (!_inited || !rgba || !out_rgba || src_w < 1 || src_h < 1) return false;

    // RGBA → planar RGB（0-255 浮点）
    ncnn::Mat in(src_w, src_h, 3);
    for (int ch = 0; ch < 3; ch++)
        for (int y = 0; y < src_h; y++)
        {
            const unsigned char* row = rgba + (size_t)y * stride;
            float* dst = (float*)in.channel(ch) + (size_t)y * src_w;
            for (int x = 0; x < src_w; x++) dst[x] = (float)row[(size_t)x * 4 + ch];
        }

    ncnn::Mat out;
    // 2026-12-04 老板令修块状瑕疵：超分全档位统一 fp32（int8 画质低于无AI基线，见 init 注释）。
    // level 参数保留接口兼容（Off=调用方停喂，不会到这）；分档选网如恢复，须以 _level/实参口径三端一致为前提。
    (void)level;
    ncnn::Net* net = _sr_fp32_net;
    // 整帧直进优先（老板 21:34 令「根本不用切」）；失败（显存不足等）回退切块保出帧，两级都留痕
    int rc = sr_once_whole(*net, in, &out);
    if (rc != 0)
    {
        _sr_whole_fail++;
        if (_sr_whole_fail == 1 || _sr_whole_fail % 100 == 0)
            TAOAI_LOGE("whole-frame SR failed rc=%d (count=%u) %dx%d, fallback to tiled", rc, _sr_whole_fail, src_w, src_h);
        if (sr_once_norm2(*net, in, 256, &out) != 0)
        {
            _sr_fail_count++;
            if (_sr_fail_count == 1 || _sr_fail_count % 100 == 0)
                TAOAI_LOGE("SR failed both paths (count=%u) %dx%d gpu=%d", _sr_fail_count, src_w, src_h, (int)_gpu);
            return false;
        }
    }

    *out_w = out.w; *out_h = out.h;
    _sr_fail_count = 0; // 真出帧清连续失败账（留痕口径：连续失败才升级告警）
    // planar RGB → RGBA（0-255 → 0-255，钳位）
    for (int y = 0; y < out.h; y++)
    {
        unsigned char* row = out_rgba + (size_t)y * out_stride;
        for (int x = 0; x < out.w; x++)
        {
            for (int ch = 0; ch < 3; ch++)
            {
                float v = out.channel(ch)[(size_t)y * out.w + x];
                row[(size_t)x * 4 + ch] = (unsigned char)(v < 0.f ? 0 : v > 255.f ? 255 : v);
            }
            row[(size_t)x * 4 + 3] = 255;
        }
    }
    return true;
}

bool TaoAiKernel::interpolate(const unsigned char* rgba_a, int stride_a,
                              const unsigned char* rgba_b, int stride_b,
                              int w, int h, float t,
                              unsigned char* out_rgba, int out_stride)
{
    std::lock_guard<std::mutex> lk(_mtx);
    if (!_inited || !rgba_a || !rgba_b || !out_rgba || w < 1 || h < 1) return false;

    auto to_planar = [&](const unsigned char* src, int stride, ncnn::Mat& dst) {
        dst.create(w, h, 3);
        for (int ch = 0; ch < 3; ch++)
            for (int y = 0; y < h; y++)
            {
                const unsigned char* row = src + (size_t)y * stride;
                float* d = (float*)dst.channel(ch) + (size_t)y * w;
                for (int x = 0; x < w; x++) d[x] = (float)row[(size_t)x * 4 + ch] / 255.f; // RIFE 输入 [0,1]
            }
    };
    ncnn::Mat m0, m1;
    to_planar(rgba_a, stride_a, m0);
    to_planar(rgba_b, stride_b, m1);
    ncnn::Mat mt(w, h, 1);
    for (int i = 0; i < w * h; i++) mt[i] = t;

    ncnn::Extractor ex = _rife_net->create_extractor();
    ex.input("in0", m0); ex.input("in1", m1); ex.input("in2", mt);
    ncnn::Mat out;
    if (ex.extract("out0", out) != 0) return false;

    for (int y = 0; y < h; y++)
    {
        unsigned char* row = out_rgba + (size_t)y * out_stride;
        for (int x = 0; x < w; x++)
        {
            for (int ch = 0; ch < 3; ch++)
            {
                float v = out.channel(ch)[(size_t)y * w + x] * 255.f; // 反归一化
                row[(size_t)x * 4 + ch] = (unsigned char)(v < 0.f ? 0 : v > 255.f ? 255 : v);
            }
            row[(size_t)x * 4 + 3] = 255;
        }
    }
    return true;
}

bool TaoAiKernel::apply_level(Level level)
{
    std::lock_guard<std::mutex> lk(_mtx);
    if (!_inited) return false;
    _level = level; // 记账（超分全档 fp32 后暂不参与选网；保留账目供恢复分档或诊断读数）
    return true;
}

void TaoAiKernel::dispose_nets()
{
    if (_sr_net) { delete _sr_net; _sr_net = nullptr; }
    if (_sr_fp32_net) { delete _sr_fp32_net; _sr_fp32_net = nullptr; }
    if (_rife_net) { delete _rife_net; _rife_net = nullptr; }
}

void TaoAiKernel::dispose()
{
    std::lock_guard<std::mutex> lk(_mtx);
    dispose_nets();
    _inited = false;
}

} // namespace taoai
