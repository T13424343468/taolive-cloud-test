namespace TaoAura.Station.Core;

/// <summary>CPU 超分腿（托管双线性，平台无关兜底）：单帧保比例放大。NPU/GPU 腿就位前由本腿顶住。</summary>
public sealed class CpuSrLeg : ISrLeg
{
    public string Name => "Cpu";

    public byte[] Scale(byte[] frame, int w, int h, int nw, int nh)
    {
        var o = new byte[nw * nh * 3 / 2];
        ScalePlane(frame, 0, w, h, o, 0, nw, nh);
        ScalePlane(frame, w * h, w / 2, h / 2, o, nw * nh, nw / 2, nh / 2);
        ScalePlane(frame, w * h + w / 2 * h / 2, w / 2, h / 2, o, nw * nh + nw / 2 * nh / 2, nw / 2, nh / 2);
        return o;
    }

    private static void ScalePlane(byte[] src, int srcOff, int w, int h, byte[] dst, int dstOff, int nw, int nh)
    {
        double rx = (double)w / nw, ry = (double)h / nh;
        for (int y = 0; y < nh; y++)
        {
            int sy = Math.Min(h - 1, (int)(y * ry));
            int rowS = srcOff + sy * w;
            int rowD = dstOff + y * nw;
            for (int x = 0; x < nw; x++)
            {
                int sx = Math.Min(w - 1, (int)(x * rx));
                dst[rowD + x] = src[rowS + sx];
            }
        }
    }
}

/// <summary>CPU 插帧腿（托管单帧线性插值，平台无关兜底）：Priority.InterpFrame 静态口包装。
/// NPU/GPU 腿就位前由本腿顶住（接线方案 M1 口径：CPU 腿先行）。</summary>
public sealed class CpuInterpLeg : IInterpLeg
{
    public string Name => "Cpu";
    public byte[] Interp(byte[] a, byte[] b, int w, int h) => Priority.InterpFrame(a, b);
}

/// <summary>
/// 三腿探测选路（接线方案专项，平移老引擎 AuraDeviceProbe 判定，手机/电视不同序）：
/// 手机：ANVIL SoC 在册 → NPU；否则 GPU 可用 → MEMC；否则 CPU。
/// 电视：GPU 可用 → MEMC；否则 CPU（电视包无 NPU 无桥接库，vc98 剔除令既定）。
/// 探测一次、会话级缓存；腿故障运行期自动降级（FallbackLeg），降级记账。
/// </summary>
public static class StationLegSelector
{
    public sealed record Legs(IInterpLeg Interp, ISrLeg Sr, string Route);

    /// <summary>按端别与可用腿选路。npu/gpu 传 null=该腿不可用（资产不在包或探测失败）。</summary>
    public static Legs Select(bool isTv,
        IInterpLeg? npuInterp, ISrLeg? npuSr,
        IInterpLeg? gpuInterp, ISrLeg? gpuSr,
        IInterpLeg cpuInterp, ISrLeg cpuSr,
        Action<string>? log = null)
    {
        if (!isTv && npuInterp is not null)
        {
            log?.Invoke("[站] 选路：NPU（ANVIL 在册）");
            return new Legs(npuInterp, npuSr ?? cpuSr, "NPU");
        }
        if (!isTv && gpuInterp is not null)
        {
            log?.Invoke("[站] 选路：GPU MEMC（ANVIL 不在册）");
            return new Legs(gpuInterp, gpuSr ?? cpuSr, "GPU");
        }
        if (isTv && gpuInterp is not null)
        {
            log?.Invoke("[站] 选路：GPU MEMC（电视口径）");
            return new Legs(gpuInterp, gpuSr ?? cpuSr, "GPU");
        }
        log?.Invoke("[站] 选路：CPU 兜底");
        return new Legs(cpuInterp, cpuSr, "CPU");
    }
}
