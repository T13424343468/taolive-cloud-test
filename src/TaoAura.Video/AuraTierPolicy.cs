using System;

namespace TaoAura.Video;

/// <summary>
/// TaoAura 设备能力四级分档（方案 07-2）：启动时一次探测，运行中不反复探测。
/// 纯策略无安卓依赖——探测值由 Aura 层（安卓胶水）喂入，本类只管判档与降级阶梯。
/// </summary>
public enum AuraTier
{
    /// <summary>HDR 屏 + 高性能 GPU：全开（局部+全局映射），真 HDR 输出。</summary>
    HdrFull,

    /// <summary>HDR 屏 + 中端 GPU：只开全局映射，保真 HDR、控功耗。</summary>
    HdrGlobal,

    /// <summary>SDR 屏 + 性能充足：只做画质增强档（对比度/动态色彩），不标 HDR。</summary>
    SdrEnhance,

    /// <summary>低端设备/能力不足：默认直出，不硬塞增强——省下的开销还给播放流畅度。</summary>
    DirectOut,
}

/// <summary>探测输入（Aura 层喂入；三项能力任一探测失败按不支持计，不猜）。</summary>
public readonly record struct AuraDeviceCapabilities(
    bool HdrScreen,
    bool GpuHighTier,
    bool DecodeCapable,
    bool ProbeCompleted);

/// <summary>
/// 分档与功耗降级阶梯（方案 07-1/07-2）：效果与开销同权重，收益撑不起开销的档位不上。
/// 功耗超预算自动降级：局部映射 → 全局映射 → 旁路直出（07-1 性能预算口径）。
/// </summary>
public static class AuraTierPolicy
{
    /// <summary>启动判档：探测未完成或能力不足一律直出，不硬塞增强。
    /// 2026-12-22 老板令「只保留SDR转HDR」：SDR 屏增强档删除，非 HDR 屏一律直出。</summary>
    public static AuraTier Decide(AuraDeviceCapabilities caps)
    {
        var tier = !caps.ProbeCompleted ? AuraTier.DirectOut
            : !caps.DecodeCapable ? AuraTier.DirectOut
            : caps.HdrScreen ? (caps.GpuHighTier ? AuraTier.HdrFull : AuraTier.HdrGlobal)
            : AuraTier.DirectOut;
        // vc113 诊断补盲（插帧专项云测实锤：判档直出=工厂判关=MEMC 整链不启动，账面却零行可查）：
        // 判档沿落一行账，直出有据可查——「链路病」与「环境不支持」从此分得开。
        AuraLog.Info($"[Aura] 判档账：探测完={caps.ProbeCompleted} 解码可用={caps.DecodeCapable} HDR屏={caps.HdrScreen} GPU高档={caps.GpuHighTier} → 档位={tier}");
        return tier;
    }

    /// <summary>功耗降级阶梯下一档（07-1：超预算先降局部→全局，再超旁路直出）；已是直出则原地不动。
    /// 2026-12-22 老板令后 SdrEnhance 已不可达（SDR 屏直出），降级阶梯收口到直出。</summary>
    public static AuraTier Downgrade(AuraTier tier) => tier switch
    {
        AuraTier.HdrFull => AuraTier.HdrGlobal,
        _ => AuraTier.DirectOut,
    };

    /// <summary>该档是否做 HDR 真 HDR 输出（SDR 屏上做的是画质增强，UI 按设备能力如实标注，不叫 HDR）。</summary>
    public static bool IsRealHdr(AuraTier tier) => tier is AuraTier.HdrFull or AuraTier.HdrGlobal;

    /// <summary>该档是否启用画面处理（直出档零计算）。</summary>
    public static bool IsEnhancing(AuraTier tier) => tier != AuraTier.DirectOut;
}
