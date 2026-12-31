using System;

namespace TaoAura.Video;

/// <summary>HDR 传输标准（方案 07-1：映射曲线支持 HLG 与 PQ 两种，按设备能力自动选）。</summary>
public enum AuraHdrStandard
{
    /// <summary>HLG 传输标准（广播/流媒体常用）。</summary>
    Hlg,
    /// <summary>PQ 传输标准（HDR10/流媒体常用）。</summary>
    Pq,
}

/// <summary>帧亮度统计（Aura 层从降采样亮度纹理统计后喂入）。</summary>
public readonly record struct AuraFrameStats(float AvgLuma, float MaxLuma, float P95Luma);

/// <summary>显示峰值亮度覆盖（短板补齐批六刀 2026-12-07，nit）：宿主探到真机 HDR 峰值即灌入
/// （AuraWiring 读 aura_peak_nits 偏好或系统探针），0=未探到用标准值（HLG 1000 / PQ 4000）。
/// 映射展开与软滚降按真机峰值缩放——显示峰值自适应。
/// 放在模型层而非引擎：引擎文件含 Android API 只进安卓目标，模型须双目标（含测试）可编译。</summary>
public static class AuraDisplayProfile
{
    /// <summary>真机显示峰值（nit），0=未定标用标准值。</summary>
    public static float PeakNitsOverride { get; set; }
}

/// <summary>
/// HDR 映射参数模型（2026-12-22 老板令「只保留SDR转HDR」收口）：
/// 画质三档优化调参（自然/标准/影院/源质档、场景判型、增强批、码率/亮度自适应）全部删除，
/// 只留信号必要通路——EOTF 标准（HLG/PQ）与显示峰值。uniform 恒中性：曝光/对比/饱和=1、
/// 局部/gamma 偏移/软肩=关。纯计算、无安卓依赖、可全测。
/// </summary>
public static class AuraHdrModel
{
    /// <summary>算一帧的着色器参数。tier=DirectOut/SdrEnhance 返回 null（旁路直出，零计算零上屏开销）；
    /// HDR 档返回中性 uniform（只带 EOTF 标准与显示峰值，SDR→HDR 转换语义）。</summary>
    public static AuraHdrUniforms? Compute(AuraTier tier, AuraHdrStandard std)
    {
        switch (tier)
        {
            case AuraTier.DirectOut: return null;
            case AuraTier.SdrEnhance: return null; // SDR 屏增强档已删（2026-12-22 老板令）：SDR 屏直出
            default: return FullMapping(std);
        }
    }

    /// <summary>中性映射（信号必要通路）：峰值亮度 HLG 参考白 203nit×4.93≈1000nit / PQ 4000nit 量级；
    /// 宿主探到真机峰值（AuraDisplayProfile.PeakNitsOverride>0）即覆盖——显示峰值自适应。</summary>
    internal static AuraHdrUniforms FullMapping(AuraHdrStandard std)
    {
        float peak = AuraDisplayProfile.PeakNitsOverride > 0
            ? AuraDisplayProfile.PeakNitsOverride
            : (std == AuraHdrStandard.Hlg ? 1000f : 4000f);
        return new AuraHdrUniforms(
            Exposure: 1f,
            Contrast: 1f,
            Saturation: 1f,
            PeakNits: peak,
            LocalStrength: 0f,
            Standard: std == AuraHdrStandard.Hlg ? 0f : 1f,
            Gamma: 2.2f);
    }
}

/// <summary>着色器 uniform 包（Aura 层逐帧喂 GPU）。Shoulder=逐通道高光软肩拐点（0=关，
/// 2026-12-22 老板令后恒 0：调参已删，字段保留与着色器历史口径对齐）。</summary>
public readonly record struct AuraHdrUniforms(
    float Exposure,
    float Contrast,
    float Saturation,
    float PeakNits,
    float LocalStrength,
    float Standard,
    float Gamma,
    float Shoulder = 0f);
