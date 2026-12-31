using TaoAura.Video;
using Xunit;

namespace TaoAura.Video.Tests;

/// <summary>
/// TaoAura 分档与降级阶梯用例（方案 07-2 四级分档 + 07-1 功耗降级阶梯）。
/// </summary>
public class AuraTierPolicyTests
{
    [Fact]
    public void ProbeIncomplete_FallsBackToDirectOut()
    {
        var caps = new AuraDeviceCapabilities(HdrScreen: true, GpuHighTier: true, DecodeCapable: true, ProbeCompleted: false);
        Assert.Equal(AuraTier.DirectOut, AuraTierPolicy.Decide(caps)); // 未完成探测不猜，直出
    }

    [Fact]
    public void NoDecodeCapability_DirectOut()
    {
        var caps = new AuraDeviceCapabilities(true, true, DecodeCapable: false, ProbeCompleted: true);
        Assert.Equal(AuraTier.DirectOut, AuraTierPolicy.Decide(caps));
    }

    [Theory]
    [InlineData(true, true, AuraTier.HdrFull)]     // HDR 屏 + 高性能 GPU：全开
    [InlineData(true, false, AuraTier.HdrGlobal)]  // HDR 屏 + 中端 GPU：只开全局
    [InlineData(false, true, AuraTier.DirectOut)]  // 2026-12-22 老板令「只保留SDR转HDR」：SDR 屏增强档删除，一律直出
    [InlineData(false, false, AuraTier.DirectOut)] // 低端设备：直出
    public void FourTierGrading(bool hdr, bool gpuHigh, AuraTier expected)
    {
        var caps = new AuraDeviceCapabilities(hdr, gpuHigh, true, ProbeCompleted: true);
        Assert.Equal(expected, AuraTierPolicy.Decide(caps));
    }

    [Theory]
    [InlineData(AuraTier.HdrFull, AuraTier.HdrGlobal)]
    [InlineData(AuraTier.HdrGlobal, AuraTier.DirectOut)] // 2026-12-22 老板令后 SdrEnhance 不可达，阶梯收口到直出
    [InlineData(AuraTier.SdrEnhance, AuraTier.DirectOut)] // 已不可达档位，兜底仍直出
    [InlineData(AuraTier.DirectOut, AuraTier.DirectOut)] // 已直出原地不动
    public void PowerDowngradeLadder(AuraTier from, AuraTier expected)
    {
        Assert.Equal(expected, AuraTierPolicy.Downgrade(from));
    }

    [Fact]
    public void RealHdrOnlyOnHdrTiers()
    {
        Assert.True(AuraTierPolicy.IsRealHdr(AuraTier.HdrFull));
        Assert.True(AuraTierPolicy.IsRealHdr(AuraTier.HdrGlobal));
        Assert.False(AuraTierPolicy.IsRealHdr(AuraTier.SdrEnhance)); // SDR 屏不叫 HDR（诚实边界）
        Assert.False(AuraTierPolicy.IsRealHdr(AuraTier.DirectOut));
    }

    [Fact]
    public void DirectOutMeansNoEnhancement()
    {
        Assert.False(AuraTierPolicy.IsEnhancing(AuraTier.DirectOut));
        Assert.True(AuraTierPolicy.IsEnhancing(AuraTier.SdrEnhance));
    }
}
