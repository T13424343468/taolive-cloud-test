package com.taolive.kernel;

/**
 * TaoAI 原生内核 JNI 声明（引擎接入班 2026-12-03，按 TaoAura.Video.Native/JNI_BRIDGE.md 签名）。
 * 实现在 libtaoai.so（NDK 产物，随包或按需）；库未装载时调用 native 方法抛 UnsatisfiedLinkError，
 * C# 侧装载流程先显式 LoadLibrary 并全程 try/catch——AI 站关，帧直通引擎，播放不受影响。
 */
public final class TaoAiJni {
    private TaoAiJni() {}

    public static native boolean nativeInit(String assetDir, int numThreads);

    public static native boolean nativeProcessFrame(java.nio.ByteBuffer input, int srcW, int srcH,
                                                    java.nio.ByteBuffer output, int outBytes, int[] outDims);

    public static native boolean nativeInterpolate(java.nio.ByteBuffer rgbaA, java.nio.ByteBuffer rgbaB,
                                                   int w, int h, float t,
                                                   java.nio.ByteBuffer output, int outBytes);

    public static native boolean nativeApplyLevel(int level);

    /** GPU 推理在班否（老板 2026-12-04 丙令）：init 自检失败回 CPU 后=false，C# 侧据此降输入档。 */
    public static native boolean nativeIsGpu();

    public static native void nativeDispose();

    /** 装载修法 B（2026-12-04 真机实锤）：System.load 挪进随包 Java 类执行——Java 栈最近帧是本类
     * （PathClassLoader 加载），ART 解析库归属类加载器不再依赖调用线程的 Java 帧；纯托管线程直调
     * JavaSystem.Load 会因 VMStack.getStackClass1() 拿不到调用帧返回 null 类而 NPE。 */
    public static void loadNative(String path) { System.load(path); }

    /** 同修法 B 的按名装载路径：System.loadLibrary 走本类帧解析，兜底路径同样确定性。 */
    public static void loadLibrary(String name) { System.loadLibrary(name); }
}
