// JNI 桥（安卓侧）：C# AuraAiEnhancer.INativeAiKernel ↔ taoai::TaoAiKernel
// 语义对齐：ProcessFrame（超分）/ Interpolate（RIFE 插帧）/ ApplyLevel（切档）/ Dispose（释放）
// 能力独立（老板 2026-12-04 令「所有能力独立」）：超分与插帧各自独立导出、独立记账、独立升降档，
// 一项挂了只关那项，另一项照跑。线程约束：单实例串行（内核内部有锁，但调用方应避免并发喂帧）。
#include <jni.h>
#include <android/log.h>
#include <atomic>
#include <string>
#include "taoai_kernel.h"

#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, "TaoAI", __VA_ARGS__)

static taoai::TaoAiKernel* g_kernel = nullptr;
// 档位账（2026-12-04 修：此前 nativeProcessFrame 硬编码 Sd320，C# 侧 ProcessFrame 无档位参数，
// 升降档在安卓端完全失效）。nativeApplyLevel 记账，process_frame 取账透传；初始 Full 对齐 Governor。
static std::atomic<int> g_level{static_cast<int>(taoai::TaoAiKernel::Level::Full)};

extern "C" JNIEXPORT jboolean JNICALL
Java_com_taolive_kernel_TaoAiJni_nativeInit(JNIEnv* env, jclass, jstring assetDir, jint numThreads)
{
    if (g_kernel) return JNI_TRUE; // 幂等
    const char* dir = env->GetStringUTFChars(assetDir, nullptr);
    g_kernel = new taoai::TaoAiKernel();
    bool ok = g_kernel->init(dir, numThreads > 0 ? numThreads : 2);
    env->ReleaseStringUTFChars(assetDir, dir);
    if (!ok) { delete g_kernel; g_kernel = nullptr; return JNI_FALSE; }
    LOGI("TaoAI kernel init ok");
    return JNI_TRUE;
}

extern "C" JNIEXPORT jboolean JNICALL
Java_com_taolive_kernel_TaoAiJni_nativeProcessFrame(JNIEnv* env, jclass,
    jobject inputBuf, jint srcW, jint srcH, jobject outputBuf, jint outBytes, jintArray outDims)
{
    if (!g_kernel || !g_kernel->inited()) return JNI_FALSE;
    if (srcW < 1 || srcH < 1) return JNI_FALSE;
    auto* in = static_cast<unsigned char*>(env->GetDirectBufferAddress(inputBuf));
    auto* out = static_cast<unsigned char*>(env->GetDirectBufferAddress(outputBuf));
    if (!in || !out) return JNI_FALSE;
    // 输出缓冲越界校验：内核实写 srcW*16 字节/行 × srcH*4 行 = srcW*srcH*64 字节（4× RGBA）
    if (outBytes < srcW * srcH * 64) return JNI_FALSE;
    jint dims[2] = {srcW, srcH};
    // 超分 4×：输出缓冲按 4× 预算；stride=宽×4（RGBA）；档位取 apply_level 记账值
    bool ok = g_kernel->process_frame(in, srcW * 4, srcW, srcH,
                                      out, (srcW * 4) * 4, &dims[0], &dims[1],
                                      static_cast<taoai::TaoAiKernel::Level>(g_level.load()));
    if (ok && outDims) env->SetIntArrayRegion(outDims, 0, 2, dims);
    return ok ? JNI_TRUE : JNI_FALSE;
}

// RIFE 插帧：两帧 RGBA（0-255，内核内部归一化），t∈[0,1]，输出中间帧 RGBA（同尺寸）。
// 输出缓冲越界校验：w*h*4 字节（RGBA，同尺寸无放大）。
extern "C" JNIEXPORT jboolean JNICALL
Java_com_taolive_kernel_TaoAiJni_nativeInterpolate(JNIEnv* env, jclass,
    jobject bufA, jobject bufB, jint w, jint h, jfloat t, jobject outBuf, jint outBytes)
{
    if (!g_kernel || !g_kernel->inited()) return JNI_FALSE;
    if (w < 1 || h < 1) return JNI_FALSE;
    auto* a = static_cast<unsigned char*>(env->GetDirectBufferAddress(bufA));
    auto* b = static_cast<unsigned char*>(env->GetDirectBufferAddress(bufB));
    auto* out = static_cast<unsigned char*>(env->GetDirectBufferAddress(outBuf));
    if (!a || !b || !out) return JNI_FALSE;
    if (outBytes < w * h * 4) return JNI_FALSE;
    // stride=宽×4（RGBA）；内核内部归一化，与 Win 端 taoai_interpolate 同口径
    return g_kernel->interpolate(a, w * 4, b, w * 4, w, h, t, out, w * 4) ? JNI_TRUE : JNI_FALSE;
}

extern "C" JNIEXPORT jboolean JNICALL
Java_com_taolive_kernel_TaoAiJni_nativeIsGpu(JNIEnv*, jclass)
{
    // GPU 推理在班否（老板 2026-12-04 丙令）：init 自检失败回 CPU 后=false，C# 侧据此降输入档
    if (!g_kernel) return JNI_FALSE;
    return g_kernel->is_gpu() ? JNI_TRUE : JNI_FALSE;
}

extern "C" JNIEXPORT jboolean JNICALL
Java_com_taolive_kernel_TaoAiJni_nativeApplyLevel(JNIEnv*, jclass, jint level)
{
    if (!g_kernel) return JNI_FALSE;
    auto lv = static_cast<taoai::TaoAiKernel::Level>(level);
    if (!g_kernel->apply_level(lv)) return JNI_FALSE;
    g_level.store(level); // 记账成功才更新，供后续 process_frame 透传
    return JNI_TRUE;
}

extern "C" JNIEXPORT void JNICALL
Java_com_taolive_kernel_TaoAiJni_nativeDispose(JNIEnv*, jclass)
{
    if (g_kernel) { g_kernel->dispose(); delete g_kernel; g_kernel = nullptr; }
}
