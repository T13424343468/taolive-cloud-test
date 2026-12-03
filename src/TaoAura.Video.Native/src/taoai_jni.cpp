// JNI 桥（安卓侧）：C# AuraAiEnhancer.INativeAiKernel ↔ taoai::TaoAiKernel
// 语义对齐：ProcessFrame（超分）/ ApplyLevel（切档）/ Dispose（释放）
// 线程约束：单实例串行（内核内部有锁，但调用方应避免并发喂帧）
#include <jni.h>
#include <android/log.h>
#include <string>
#include "taoai_kernel.h"

#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, "TaoAI", __VA_ARGS__)

static taoai::TaoAiKernel* g_kernel = nullptr;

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
    auto* in = static_cast<unsigned char*>(env->GetDirectBufferAddress(inputBuf));
    auto* out = static_cast<unsigned char*>(env->GetDirectBufferAddress(outputBuf));
    if (!in || !out) return JNI_FALSE;
    jint dims[2] = {srcW, srcH};
    // 超分 4×：输出缓冲按 4× 预算；stride=宽×4（RGBA）
    bool ok = g_kernel->process_frame(in, srcW * 4, srcW, srcH,
                                      out, (srcW * 4) * 4, &dims[0], &dims[1],
                                      taoai::TaoAiKernel::Level::Sd320);
    if (ok && outDims) env->SetIntArrayRegion(outDims, 0, 2, dims);
    return ok ? JNI_TRUE : JNI_FALSE;
}

extern "C" JNIEXPORT jboolean JNICALL
Java_com_taolive_kernel_TaoAiJni_nativeApplyLevel(JNIEnv*, jclass, jint level)
{
    if (!g_kernel) return JNI_FALSE;
    auto lv = static_cast<taoai::TaoAiKernel::Level>(level);
    return g_kernel->apply_level(lv) ? JNI_TRUE : JNI_FALSE;
}

extern "C" JNIEXPORT void JNICALL
Java_com_taolive_kernel_TaoAiJni_nativeDispose(JNIEnv*, jclass)
{
    if (g_kernel) { g_kernel->dispose(); delete g_kernel; g_kernel = nullptr; }
}
