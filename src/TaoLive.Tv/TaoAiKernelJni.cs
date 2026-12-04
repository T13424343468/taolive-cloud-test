using System;
using Android.Runtime;

namespace TaoLive.Tv;

/// <summary>
/// AI 原生内核 JNI 包装（引擎接入班 2026-12-03，按 TaoAura.Video.Native/JNI_BRIDGE.md 签名）：
/// com.taolive.kernel.TaoAiJni（Java 源随包装包）↔ libtaoai.so（NDK 产物，随包或按需）。
/// 实现 AuraAiEnhancer.INativeAiKernel 接缝；任何异常向上抛由 AI 站关站兜底（帧直通引擎）。
/// 线程约束（JNI_BRIDGE.md）：单实例串行喂帧，与引擎渲染线程对齐。
/// </summary>
internal sealed class TaoAiKernelJni : TaoAura.Video.AuraAiEnhancer.INativeAiKernel
{
    private const string ClassDescriptor = "com/taolive/kernel/TaoAiJni";

    // 类引用进程级一次（单实例内核，类引用随进程生命周期，不随实例删——删错引用语义风险大于一个类引用）
    private static IntPtr _class;
    private static IntPtr _midInit, _midProcess, _midInterpolate, _midLevel, _midDispose;
    private static IntPtr _midLoadNative, _midLoadLibrary, _midIsGpu;
    private static readonly object ClassInitLock = new();

    // DirectBuffer 包装缓存（零拷贝，AI 站插桩 12-03）：调用方（引擎管线）传稳定 HGlobal 指针，
    // 同指针同尺寸直接复用包装；指针/尺寸变化才重包。包装对象由 GC 托管本地引用，无需手删。
    private Java.Nio.ByteBuffer? _inWrap;
    private IntPtr _inWrapPtr;
    private int _inWrapBytes;
    private Java.Nio.ByteBuffer? _outWrap;
    private IntPtr _outWrapPtr;
    private int _outWrapBytes;
    // 插帧轨独立包装缓存（能力独立 12-04：prev/cur/out 三缓冲，与超分轨互不干扰）
    private Java.Nio.ByteBuffer? _fiWrapA, _fiWrapB, _fiWrapOut;
    private IntPtr _fiWrapAPtr, _fiWrapBPtr, _fiWrapOutPtr;
    private int _fiWrapABytes, _fiWrapBBytes, _fiWrapOutBytes;
    private IntPtr _dimsArray; // 输出尺寸 Java int[]（每帧复用，免 JNI 数组分配）

    private static void EnsureClass()
    {
        lock (ClassInitLock)
        {
            if (_class != IntPtr.Zero) return;
            _class = JNIEnv.FindClass(ClassDescriptor);
            _midInit = JNIEnv.GetStaticMethodID(_class, "nativeInit", "(Ljava/lang/String;I)Z");
            _midProcess = JNIEnv.GetStaticMethodID(_class, "nativeProcessFrame",
                "(Ljava/nio/ByteBuffer;IILjava/nio/ByteBuffer;I[I)Z");
            _midInterpolate = JNIEnv.GetStaticMethodID(_class, "nativeInterpolate",
                "(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIFLjava/nio/ByteBuffer;I)Z");
            _midLevel = JNIEnv.GetStaticMethodID(_class, "nativeApplyLevel", "(I)Z");
            _midDispose = JNIEnv.GetStaticMethodID(_class, "nativeDispose", "()V");
            _midLoadNative = JNIEnv.GetStaticMethodID(_class, "loadNative", "(Ljava/lang/String;)V");
            _midLoadLibrary = JNIEnv.GetStaticMethodID(_class, "loadLibrary", "(Ljava/lang/String;)V");
            _midIsGpu = JNIEnv.GetStaticMethodID(_class, "nativeIsGpu", "()Z");
        }
    }

    /// <summary>装载原生库（装载修法 B，2026-12-04 真机实锤）：System.load 挪进随包 Java 类
    /// com.taolive.kernel.TaoAiJni 内执行——Java 栈最近帧是 TaoAiJni 自身（PathClassLoader 加载），
    /// ART 解析库归属类加载器不再依赖调用线程的 Java 帧；纯托管后台线程直调 JavaSystem.Load
    /// 会因 VMStack.getStackClass1() 拿不到调用帧返回 null 类而 NPE（真机 getClassLoader null 实锤）。</summary>
    public static void LoadNative(string libPath)
    {
        EnsureClass();
        using var jstr = new Java.Lang.String(libPath);
        JNIEnv.CallStaticVoidMethod(_class, _midLoadNative, new JValue(jstr));
    }

    /// <summary>按库名装载（同修法 B）：LoadLibrary 走本类帧解析，目录异常兜底路径同样确定性。</summary>
    public static void LoadLibrary(string name)
    {
        EnsureClass();
        using var jstr = new Java.Lang.String(name);
        JNIEnv.CallStaticVoidMethod(_class, _midLoadLibrary, new JValue(jstr));
    }

    /// <summary>装载模型资产（nativeInit，主线程一次；幂等）。失败返回 false=AI 站关。
    /// 线程自适应偏激进（老板 2026-12-04 令「默认可以跑到6成以上，只要不会卡设备」，电视端同步手机）：
    /// 线程数统一取首装表 AiThreads（核数六成向上取整，2~6 封顶）；扛不住由调速器降档兜底。</summary>
    public bool Init(string assetDir)
    {
        EnsureClass();
        using var jstr = new Java.Lang.String(assetDir);
        return JNIEnv.CallStaticBooleanMethod(_class, _midInit, new JValue(jstr), new JValue(DeviceCaps.AiThreads));
    }

    /// <summary>超分一帧；返回 false=本帧放弃 AI（帧仍交引擎，不吞）。
    /// 零拷贝：DirectBuffer 直接包调用方内存（渲染线程单实例串行喂帧，包装按指针+尺寸缓存复用）。</summary>
    public bool ProcessFrame(IntPtr frameBuf, int frameBytes, int srcW, int srcH, IntPtr outBuf, int outBytes, out int outW, out int outH)
    {
        EnsureClass();
        outW = srcW;
        outH = srcH;
        var input = GetWrap(ref _inWrap, ref _inWrapPtr, ref _inWrapBytes, frameBuf, frameBytes);
        var output = GetWrap(ref _outWrap, ref _outWrapPtr, ref _outWrapBytes, outBuf, outBytes);
        if (_dimsArray == IntPtr.Zero)
            _dimsArray = JNIEnv.NewArray(new int[2]);
        try
        {
            bool ok = JNIEnv.CallStaticBooleanMethod(_class, _midProcess,
                new JValue(input), new JValue(srcW), new JValue(srcH),
                new JValue(output), new JValue(outBytes), new JValue(_dimsArray));
            if (!ok) return false;
            var dims = new int[2];
            JNIEnv.CopyArray(_dimsArray, dims);
            outW = dims[0];
            outH = dims[1];
            return true;
        }
        finally
        {
            // _dimsArray 跨帧复用，不删本地引用（单实例内核随进程生命周期）
        }
    }

    /// <summary>取 DirectBuffer 包装：同指针同尺寸复用，否则重包（调用方内存稳定期由调用方保证）。
    /// JNIEnv.NewDirectByteBuffer 返回本地引用 nint，转托管包装交 GC 托管生命周期。
    /// 包装失败直接抛——零拷贝是接缝前提，半拷贝会让输出帧到不了调用方；异常交 AI 站关站兜底（帧直通引擎）。</summary>
    private static Java.Nio.ByteBuffer GetWrap(ref Java.Nio.ByteBuffer? wrap, ref IntPtr ptr, ref int bytes, IntPtr buf, int len)
    {
        if (wrap is not null && ptr == buf && bytes == len) return wrap;
        nint h = JNIEnv.NewDirectByteBuffer(buf, len);
        if (h == 0)
            throw new InvalidOperationException("DirectBuffer 包装失败（JNIEnv.NewDirectByteBuffer 不可用）");
        var w = Java.Lang.Object.GetObject<Java.Nio.ByteBuffer>(h, JniHandleOwnership.TransferLocalRef)
            ?? throw new InvalidOperationException("DirectBuffer 包装转换失败");
        ptr = buf;
        bytes = len;
        wrap = w;
        return w;
    }

    /// <summary>RIFE 插帧：两帧 RGBA 输入，t∈[0,1]，输出中间帧 RGBA（同尺寸）。
    /// 零拷贝同超分口径；返回 false=本帧放弃插帧（帧仍交引擎，不吞）。</summary>
    public bool Interpolate(IntPtr rgbaA, IntPtr rgbaB, int w, int h, float t, IntPtr outBuf, int outBytes)
    {
        EnsureClass();
        var bufA = GetWrap(ref _fiWrapA, ref _fiWrapAPtr, ref _fiWrapABytes, rgbaA, w * h * 4);
        var bufB = GetWrap(ref _fiWrapB, ref _fiWrapBPtr, ref _fiWrapBBytes, rgbaB, w * h * 4);
        var bufOut = GetWrap(ref _fiWrapOut, ref _fiWrapOutPtr, ref _fiWrapOutBytes, outBuf, outBytes);
        return JNIEnv.CallStaticBooleanMethod(_class, _midInterpolate,
            new JValue(bufA), new JValue(bufB), new JValue(w), new JValue(h),
            new JValue(t), new JValue(bufOut), new JValue(outBytes));
    }

    /// <summary>切换运行口径（升降档时调用；切档失败返回 false=保持原口径）。</summary>
    public bool ApplyLevel(TaoAura.Video.AuraAiGovernor.RunLevel level)
    {
        EnsureClass();
        return JNIEnv.CallStaticBooleanMethod(_class, _midLevel, new JValue((int)level));
    }

    /// <summary>GPU 推理在班否（老板 2026-12-04 丙令）：init 自检失败回 CPU 后=false，调用方据此降输入档。
    /// 查询失败按 CPU 口径返回 false（降档保守侧，宁可慢帧不爆帧）。</summary>
    public bool IsGpu
    {
        get
        {
            try { EnsureClass(); return JNIEnv.CallStaticBooleanMethod(_class, _midIsGpu); }
            catch { return false; }
        }
    }

    public void Dispose()
    {
        try
        {
            EnsureClass();
            JNIEnv.CallStaticVoidMethod(_class, _midDispose);
        }
        catch { /* 库已卸载等边界：释放自身即可 */ }
    }
}
