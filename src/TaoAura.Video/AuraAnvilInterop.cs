using System;
using System.Runtime.InteropServices;

namespace TaoAura.Video;

/// <summary>
/// ANVIL 插帧 NPU 后端互操作（ANVIL 线落码 2026-12-25，接口仿 AuraRifeInterop）：
/// P/Invoke 桥接 libanvil_bridge.so（dlopen QNN HTP 运行时 + context 二进制内存加载）。
/// 失败语义：库缺失/context 缺失/档位不符一律 TryCreate=false，上层回退 RIFE（GPU），
/// 播放链路零影响。context 字节由宿主注入（Android Asset 读取归壳层，本库不碰平台 API）。
/// </summary>
public static class AuraAnvilInterop
{
    /// <summary>context 二进制提供者：返回 ANVIL context 字节；返回 null 或抛异常=回退 RIFE。壳层装配期注入。</summary>
    public static Func<byte[]>? ContextProvider { get; set; }

    /// <summary>QNN 库搜索路径（原生库目录；Skel 提取目录由壳层拼进 ADSP 搜索路径后一并传入）。</summary>
    public static string? SearchDir { get; set; }

    /// <summary>HTP 档位（V73/V75/V79…，按设备 SoC 映射；空=ANVIL 关闭回退 RIFE）。</summary>
    public static string? Soc { get; set; }

    private static bool _tried;
    private static bool _available;

    /// <summary>桥接库是否可用（懒探测一次，失败不再重试本会话）。</summary>
    public static bool Available
    {
        get
        {
            if (_tried) return _available;
            _tried = true;
            try
            {
                var v = Marshal.PtrToStringAnsi(anvil_bridge_version());
                _available = !string.IsNullOrEmpty(v);
                AuraLog.Sink?.Invoke($"[Aura] ANVIL 桥接探测：版本={v ?? "空"}，可用={_available}");
            }
            catch (Exception ex)
            {
                _available = false;
                AuraLog.Sink?.Invoke($"[Aura] ANVIL 桥接装载失败：{ex.Message}（回退 RIFE）");
            }
            return _available;
        }
    }

    /// <summary>创建 ANVIL 推理会话（NPU）。context 尺寸与源不符/库缺失/档位不符返回 IntPtr.Zero。</summary>
    public static IntPtr TryCreate(int w, int h)
    {
        if (!Available) return IntPtr.Zero;
        try
        {
            var provider = ContextProvider;
            if (provider is null) { AuraLog.Sink?.Invoke("[Aura] ANVIL 建会话：context 提供者未注入"); return IntPtr.Zero; }
            if (string.IsNullOrEmpty(SearchDir) || string.IsNullOrEmpty(Soc))
            { AuraLog.Sink?.Invoke("[Aura] ANVIL 建会话：搜索路径或档位未配置"); return IntPtr.Zero; }
            var ctx = provider();
            if (ctx is not { Length: > 0 }) { AuraLog.Sink?.Invoke("[Aura] ANVIL 建会话：context 字节为空"); return IntPtr.Zero; }
            // vc107 老板令：建会话「开始」日志撤（正常路径，结果账保留）
            var handle = anvil_bridge_create(ctx, ctx.Length, SearchDir, Soc, w, h);
            AuraLog.Sink?.Invoke($"[Aura] ANVIL 建会话：{(handle != IntPtr.Zero ? "成功" : "返回空句柄（native 拒建，见 native 落账）")}");
            return handle;
        }
        catch (Exception ex)
        {
            AuraLog.Sink?.Invoke($"[Aura] ANVIL 建会话异常：{ex.Message}");
            return IntPtr.Zero;
        }
    }

    /// <summary>帧对推理：in0/in1 为 RGB 三通道 CHW 浮点（w*h*3），out 同规格中点帧（残差已合成）。失败返回 false。</summary>
    public static bool Process(IntPtr handle, float[] in0, float[] in1, int w, int h, float timestep, float[] output)
    {
        if (handle == IntPtr.Zero) return false;
        try
        {
            return anvil_bridge_process(handle, in0, in1, w, h, timestep, output) == 0;
        }
        catch (Exception)
        {
            return false;
        }
    }

    /// <summary>vc106 异步化·提交：打包（同步收账调用方指针）后交桥内线程跑推理。
    /// 与下一对转换/等待重叠；Submit 后必须 Complete 才能再 Submit（单飞）。失败返回 false。</summary>
    public static bool Submit(IntPtr handle, float[] in0, float[] in1, int w, int h)
    {
        if (handle == IntPtr.Zero) return false;
        try { return anvil_bridge_submit(handle, in0, in1, w, h) == 0; }
        catch (Exception) { return false; }
    }

    /// <summary>vc106 异步化·收账：等推理完成并合成（in0/in1 须为提交对的同一份缓冲）。失败返回 false。</summary>
    public static bool Complete(IntPtr handle, float[] in0, float[] in1, int w, int h, float[] output)
    {
        if (handle == IntPtr.Zero) return false;
        try { return anvil_bridge_complete(handle, in0, in1, w, h, output) == 0; }
        catch (Exception) { return false; }
    }

    /// <summary>销毁推理会话（句柄为零时无操作；退场竞态异常吞掉无害）。</summary>
    public static void Destroy(IntPtr handle)
    {
        if (handle == IntPtr.Zero) return;
        try { anvil_bridge_destroy(handle); } catch { /* 退场竞态无害 */ }
    }

    /// <summary>HTP 电压档自适应升档（vc100 老板令「拉满需要什么档就用什么档」）：
    /// 上层按插帧量缺口逐级调用；失败只落账不抛（下个窗口再试）。</summary>
    public static void SetCorner(IntPtr handle, uint cornerTarget, uint cornerMax)
    {
        if (handle == IntPtr.Zero) return;
        try { anvil_bridge_set_corner(handle, cornerTarget, cornerMax); } catch { /* 竞态无害 */ }
    }

    /// <summary>分段耗时读数（vc101 定病账）：打包/推理/合成三段毫秒 EMA；取不到=全 0。</summary>
    public static (double PackMs, double ExecMs, double BlendMs) GetStageMs(IntPtr handle)
    {
        if (handle == IntPtr.Zero) return (0, 0, 0);
        try
        {
            double[] buf = new double[3];
            if (anvil_bridge_get_stage_ms(handle, buf) != 0) return (0, 0, 0);
            return (buf[0], buf[1], buf[2]);
        }
        catch { return (0, 0, 0); }
    }

    [UnmanagedFunctionPointer(CallingConvention.Cdecl)]
    private delegate void AnvilLogDelegate([MarshalAs(UnmanagedType.LPStr)] string message);

    // 静态持有防回调被回收（桥接侧只读，线程安全）
    private static readonly AnvilLogDelegate LogHandler = msg => AuraLog.Sink?.Invoke($"[Aura] ANVIL: {msg}");

    [DllImport("anvil_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern void anvil_bridge_set_log_callback(AnvilLogDelegate cb);

    [DllImport("anvil_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern IntPtr anvil_bridge_version();

    [DllImport("anvil_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern IntPtr anvil_bridge_create(byte[] ctxData, int ctxLen, string searchDir, string soc, int w, int h);

    [DllImport("anvil_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern int anvil_bridge_process(IntPtr handle, float[] in0, float[] in1, int w, int h, float timestep, float[] output);

    [DllImport("anvil_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern int anvil_bridge_submit(IntPtr handle, float[] in0, float[] in1, int w, int h);

    [DllImport("anvil_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern int anvil_bridge_complete(IntPtr handle, float[] in0, float[] in1, int w, int h, float[] output);

    [DllImport("anvil_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern void anvil_bridge_destroy(IntPtr handle);

    [DllImport("anvil_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern int anvil_bridge_set_corner(IntPtr handle, uint cornerTarget, uint cornerMax);

    [DllImport("anvil_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern int anvil_bridge_get_stage_ms(IntPtr handle, double[] outMs);

    /// <summary>装配期接线：日志回调注册（native 落账走 [Aura] 账口，真机日志唯一通道口径）。</summary>
    public static void AttachLog()
    {
        try { anvil_bridge_set_log_callback(LogHandler); }
        catch { /* 桥接缺失时静默，Available 探测会兜住 */ }
    }
}
