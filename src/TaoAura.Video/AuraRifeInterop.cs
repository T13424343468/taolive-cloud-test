using System;
using System.Runtime.InteropServices;

namespace TaoAura.Video;

/// <summary>
/// RIFE 批插帧后端互操作（方案稿 04 节落点 09，2026-12-21 老板令「严格按照方案重做」）：
/// P/Invoke 桥接动态库 librife_bridge.so（ncnn Vulkan 静态链接 + rife.Warp 自定义层，MIT 许可链见备料报告）。
/// 失败语义：库缺失/模型缺失/Vulkan 不可用一律 TryCreate=false，批插档整条关闭（方案稿 08 节降级矩阵），
/// 播放链路零影响。模型字节由宿主注入（Android Asset 读取归壳层，本库不碰平台 API）。
/// </summary>
public static class AuraRifeInterop
{
    /// <summary>模型提供者：返回 (param, model) 字节；返回 null 或抛异常=批插档不可用。壳层装配期注入。</summary>
    public static Func<(byte[] Param, byte[] Model)>? ModelProvider { get; set; }

    private static bool _tried;
    private static bool _available;

    /// <summary>桥接库与模型是否可用（懒探测一次，失败不再重试本会话）。</summary>
    public static bool Available
    {
        get
        {
            if (_tried) return _available;
            _tried = true;
            try
            {
                // vc54 真机仍秒闪退定锤（vc53/54 同病根）：version() 返回 .rodata 静态字符串，
                // string 返回值封送器复制后按 CoTaskMemFree 释放只读段指针=bionic abort，
                // native 崩溃 try/catch 拦不住；改 IntPtr 接收不释放（vc51/52 dlopen 失败抛托管异常被接住故从未暴露）。
                // vc107 老板令：探测「开始」日志撤（正常路径，结果账保留）
                var v = Marshal.PtrToStringAnsi(rife_bridge_version());
                _available = !string.IsNullOrEmpty(v);
                AuraLog.Sink?.Invoke($"[Aura] RIFE 桥接探测：版本={v ?? "空"}，可用={_available}");
            }
            catch (Exception ex)
            {
                // 装载失败不再静默——dlopen 拒载/入口缺失都落账，真机日志直接看得到病根
                // （DllNotFoundException.Message 自带 bionic dlopen 原因串，如 "dlopen failed: library ... not found"；
                //   依赖库缺失时补 InnerException 链，一次看全）
                _available = false;
                var why = ex.Message;
                for (var inner = ex.InnerException; inner != null; inner = inner.InnerException)
                    why += $" ← {inner.Message}";
                AuraLog.Sink?.Invoke($"[Aura] RIFE 桥接装载失败：{why}（批插帧整链关闭，回退 MEMC/直出）");
            }
            return _available;
        }
    }

    /// <summary>创建 RIFE 推理会话（Vulkan）。失败返回 IntPtr.Zero。</summary>
    public static IntPtr TryCreate(int gpuId)
    {
        if (!Available) return IntPtr.Zero;
        try
        {
            var provider = ModelProvider;
            if (provider is null) { AuraLog.Sink?.Invoke("[Aura] RIFE 建会话：模型提供者未注入"); return IntPtr.Zero; }
            var (param, model) = provider();
            if (param is not { Length: > 0 } || model is not { Length: > 0 }) { AuraLog.Sink?.Invoke("[Aura] RIFE 建会话：模型字节为空"); return IntPtr.Zero; }
            AuraLog.Sink?.Invoke($"[Aura] RIFE 建会话：开始（param {param.Length}B / model {model.Length}B / gpu {gpuId}）");
            var h = rife_bridge_create(param, param.Length, model, model.Length, gpuId);
            AuraLog.Sink?.Invoke($"[Aura] RIFE 建会话：{(h != IntPtr.Zero ? "成功" : "返回空句柄（native 拒建，见 native 落账）")}");
            return h;
        }
        catch (Exception ex)
        {
            AuraLog.Sink?.Invoke($"[Aura] RIFE 建会话异常：{ex.Message}");
            return IntPtr.Zero;
        }
    }

    /// <summary>帧对推理：in0/in1 为 RGB 三通道 CHW 浮点（w*h*3），out 同规格中间帧。失败返回 false。</summary>
    public static bool Process(IntPtr handle, float[] in0, float[] in1, int w, int h, float timestep, float[] output)
    {
        if (handle == IntPtr.Zero) return false;
        try
        {
            return rife_bridge_process(handle, in0, in1, w, h, timestep, output) == 0;
        }
        catch (Exception)
        {
            return false;
        }
    }

    /// <summary>销毁推理会话（句柄为零时无操作；退场竞态异常吞掉无害）。</summary>
    public static void Destroy(IntPtr handle)
    {
        if (handle == IntPtr.Zero) return;
        try { rife_bridge_destroy(handle); } catch { /* 退场竞态无害 */ }
    }

    [DllImport("rife_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern IntPtr rife_bridge_version();

    [DllImport("rife_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern IntPtr rife_bridge_create(byte[] paramData, int paramLen, byte[] modelData, int modelLen, int gpuId);

    [DllImport("rife_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern int rife_bridge_process(IntPtr handle, float[] in0, float[] in1, int w, int h, float timestep, float[] output);

    [DllImport("rife_bridge", CallingConvention = CallingConvention.Cdecl)]
    private static extern void rife_bridge_destroy(IntPtr handle);
}
