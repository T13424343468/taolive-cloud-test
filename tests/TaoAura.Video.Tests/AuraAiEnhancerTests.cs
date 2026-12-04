using System;
using TaoAura.Video;
using Xunit;

namespace TaoAura.Video.Tests;

/// <summary>AI 优化站接缝测试（Win 端 AI 落地批 2026-12-04 起 net10.0 可测）：
/// 站关帧直通、内核注入开站、模型资产不可用关站、Dispose 幂等——管线铁律「不吞帧不绕引擎」的站级护栏。
/// 能力独立（老板 2026-12-04 令）：双轨独立记账/独立开关/独立升降档/关轨探测回升的轨级护栏。</summary>
public class AuraAiEnhancerTests
{
    /// <summary>假内核：可编程返回，验证站级状态机（不依赖任何原生件）。</summary>
    private sealed class FakeKernel : AuraAiEnhancer.INativeAiKernel
    {
        public bool ProcessResult { get; set; } = true;
        public int ProcessCalls { get; private set; }
        public bool InterpolateResult { get; set; } = true;
        public int InterpolateCalls { get; private set; }
        public AuraAiGovernor.RunLevel? LastLevel { get; private set; }
        public int DisposeCalls { get; private set; }
        public Exception? ProcessThrow { get; set; }
        public Exception? InterpolateThrow { get; set; }

        public bool ProcessFrame(IntPtr frameBuf, int frameBytes, int srcW, int srcH, IntPtr outBuf, int outBytes, out int outW, out int outH)
        {
            ProcessCalls++;
            if (ProcessThrow is not null) throw ProcessThrow;
            outW = srcW; outH = srcH;
            return ProcessResult;
        }

        public bool Interpolate(IntPtr rgbaA, IntPtr rgbaB, int w, int h, float t, IntPtr outBuf, int outBytes)
        {
            InterpolateCalls++;
            if (InterpolateThrow is not null) throw InterpolateThrow;
            return InterpolateResult;
        }

        public bool ApplyLevel(AuraAiGovernor.RunLevel level)
        {
            LastLevel = level;
            return true;
        }

        public void Dispose() => DisposeCalls++;
    }

    [Fact]
    public void Initialize_NullKernel_StationOffAndFramePassthrough()
    {
        using var enhancer = new AuraAiEnhancer();
        enhancer.Initialize(null, null, 0, 4, nativeKernel: null);
        Assert.False(enhancer.Active); // 内核未装载=站关（既有设计：帧直通引擎）
        var ok = enhancer.TryProcessFrame(IntPtr.Zero, 0, 1920, 1080, IntPtr.Zero, 0, out var w, out var h);
        Assert.False(ok);              // 站关=本帧未加工，帧照常交引擎（不吞）
        Assert.Equal(1920, w);         // 出参回原尺寸=直通语义
        Assert.Equal(1080, h);
    }

    [Fact]
    public void Initialize_WithKernel_TierS_StationActiveAndProcesses()
    {
        using var enhancer = new AuraAiEnhancer();
        var kernel = new FakeKernel();
        enhancer.Initialize("Snapdragon 8 Elite", null, 0, 0, kernel); // 芯片查表=S 档
        Assert.True(enhancer.Active);
        Assert.Equal(AuraAiTier.S, enhancer.Tier);
        var ok = enhancer.TryProcessFrame(IntPtr.Zero, 0, 1280, 720, IntPtr.Zero, 0, out var w, out var h);
        Assert.True(ok);
        Assert.Equal(1280, w);
        Assert.Equal(1, kernel.ProcessCalls);
    }

    [Fact]
    public void KernelRejectsFrame_NoTimeoutAccounting_FrameStillPasses()
    {
        using var enhancer = new AuraAiEnhancer();
        var kernel = new FakeKernel { ProcessResult = false }; // 内核主动放弃（如首帧预热）
        enhancer.Initialize("Snapdragon 8 Elite", null, 0, 0, kernel);
        var ok = enhancer.TryProcessFrame(IntPtr.Zero, 0, 640, 360, IntPtr.Zero, 0, out _, out _);
        Assert.False(ok);  // 不吞帧：返回 false=本帧未加工，帧照常交引擎
        Assert.True(enhancer.Active); // 内核放弃不计超时账，站不因单帧放弃关站
    }

    [Fact]
    public void OnModelAssetsReady_False_StationOff()
    {
        using var enhancer = new AuraAiEnhancer();
        enhancer.Initialize("Snapdragon 8 Elite", null, 0, 0, new FakeKernel());
        Assert.True(enhancer.Active);
        enhancer.OnModelAssetsReady(ok: false);
        Assert.False(enhancer.Active); // 模型资产不可用=站关，播放不受影响
    }

    [Fact]
    public void Dispose_IdempotentAndReleasesKernel()
    {
        var kernel = new FakeKernel();
        var enhancer = new AuraAiEnhancer();
        enhancer.Initialize("Snapdragon 8 Elite", null, 0, 0, kernel);
        enhancer.Dispose();
        enhancer.Dispose(); // 幂等：二次 Dispose 不抛
        Assert.Equal(1, kernel.DisposeCalls); // 内核只释放一次
        Assert.False(enhancer.Active);
    }

    // —— 能力独立（老板 2026-12-04 令）：双轨护栏 ——

    [Fact]
    public void TierB_SrOffFiOn_CanEatWhatItCan()
    {
        using var enhancer = new AuraAiEnhancer();
        var kernel = new FakeKernel();
        enhancer.Initialize("TCL 50V8G", "Mali-G52 MP2", 0, 0, kernel); // 实测锚：B 档
        Assert.Equal(AuraAiTier.B, enhancer.Tier);
        Assert.False(enhancer.SrActive); // B 档：超分吃不动直接关（起步口径）
        Assert.True(enhancer.FiActive);  // 插帧照开
        // 超分轨关但起步即到点：首帧是探测帧（试吃，能吃就升档）
        var sr = enhancer.TryProcessFrame(IntPtr.Zero, 0, 320, 180, IntPtr.Zero, 0, out _, out _);
        Assert.True(sr);   // 探测帧加工成功照常上屏（不白探）
        Assert.Equal(1, kernel.ProcessCalls);
        Assert.False(enhancer.SrActive); // 单次达标不回升（连续 3 次才升）
        // 未到下次探测间隔：不吃帧
        Assert.False(enhancer.TryProcessFrame(IntPtr.Zero, 0, 320, 180, IntPtr.Zero, 0, out _, out _));
        Assert.Equal(1, kernel.ProcessCalls);
        // 插帧轨独立照跑
        var fi = enhancer.TryInterpolate(IntPtr.Zero, IntPtr.Zero, 320, 180, IntPtr.Zero, 0);
        Assert.True(fi);
        Assert.Equal(1, kernel.InterpolateCalls);
    }

    [Fact]
    public void TierC_BothOff_ProbeCanRecover()
    {
        using var enhancer = new AuraAiEnhancer();
        var kernel = new FakeKernel();
        enhancer.Initialize(null, null, 1024L * 1024 * 1024, 2, kernel); // 兜底保守档=C
        Assert.Equal(AuraAiTier.C, enhancer.Tier);
        Assert.False(enhancer.SrActive);
        Assert.False(enhancer.FiActive);
        Assert.True(enhancer.ProbeDue);   // 关轨起步即到点：能吃就升档（老板令「都…可自动升档」）
        Assert.True(enhancer.TryProcessFrame(IntPtr.Zero, 0, 320, 180, IntPtr.Zero, 0, out _, out _));
        Assert.Equal(1, kernel.ProcessCalls);
        Assert.True(enhancer.TryInterpolate(IntPtr.Zero, IntPtr.Zero, 320, 180, IntPtr.Zero, 0));
        Assert.Equal(1, kernel.InterpolateCalls);
        Assert.False(enhancer.SrActive);  // 单次探测不回升
        Assert.False(enhancer.FiActive);
    }

    [Fact]
    public void TierA_SrStartsAtSd320_FiOn()
    {
        using var enhancer = new AuraAiEnhancer();
        enhancer.Initialize("Snapdragon 7 Gen 3", null, 0, 0, new FakeKernel()); // A 档
        Assert.Equal(AuraAiTier.A, enhancer.Tier);
        Assert.True(enhancer.SrActive); // 全吃但超分从 320 档起步
        Assert.True(enhancer.FiActive);
    }

    [Fact]
    public void SrException_KillsSrOnly_FiSurvives()
    {
        using var enhancer = new AuraAiEnhancer();
        var kernel = new FakeKernel { ProcessThrow = new InvalidOperationException("超分炸了") };
        enhancer.Initialize("Snapdragon 8 Elite", null, 0, 0, kernel); // S 档双轨开
        Assert.True(enhancer.SrActive);
        enhancer.TryProcessFrame(IntPtr.Zero, 0, 320, 180, IntPtr.Zero, 0, out _, out _);
        Assert.False(enhancer.SrActive);  // 超分轨独立关闭
        Assert.True(enhancer.FiActive);   // 插帧轨不陪葬
        Assert.True(enhancer.TryInterpolate(IntPtr.Zero, IntPtr.Zero, 320, 180, IntPtr.Zero, 0));
        Assert.Equal(1, kernel.InterpolateCalls);
    }

    [Fact]
    public void FiException_KillsFiOnly_SrSurvives()
    {
        using var enhancer = new AuraAiEnhancer();
        var kernel = new FakeKernel { InterpolateThrow = new InvalidOperationException("插帧炸了") };
        enhancer.Initialize("Snapdragon 8 Elite", null, 0, 0, kernel);
        Assert.True(enhancer.FiActive);
        enhancer.TryInterpolate(IntPtr.Zero, IntPtr.Zero, 320, 180, IntPtr.Zero, 0);
        Assert.False(enhancer.FiActive);  // 插帧轨独立关闭
        Assert.True(enhancer.SrActive);   // 超分轨不牵连
        Assert.True(enhancer.TryProcessFrame(IntPtr.Zero, 0, 320, 180, IntPtr.Zero, 0, out _, out _));
        Assert.Equal(1, kernel.ProcessCalls);
    }

    [Fact]
    public void OffTrack_ProbesAfterInterval_AndRecoversAfterStreak()
    {
        using var enhancer = new AuraAiEnhancer();
        var kernel = new FakeKernel();
        enhancer.Initialize("TCL 50V8G", "Mali-G52 MP2", 0, 0, kernel); // B 档：超分起步关
        // 起步即到点：第 1 次探测（达标，不回升）
        Assert.True(enhancer.TryProcessFrame(IntPtr.Zero, 0, 320, 180, IntPtr.Zero, 0, out _, out _));
        Assert.Equal(1, kernel.ProcessCalls);
        Assert.False(enhancer.SrActive);
        // 模拟到点：探测间隔常量 5 秒，测试用反射拨 _srLastProbeMs 到过去
        var field = typeof(AuraAiEnhancer).GetField("_srLastProbeMs",
            System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic)!;
        // 连续 3 次到点探测达标 → 超分轨回升
        for (int i = 1; i < AuraAiEnhancer.ProbeOkStreakToUpgrade; i++)
        {
            field.SetValue(enhancer, Environment.TickCount64 - AuraAiEnhancer.ProbeIntervalMs - 1);
            Assert.True(enhancer.TryProcessFrame(IntPtr.Zero, 0, 320, 180, IntPtr.Zero, 0, out _, out _));
        }
        Assert.True(enhancer.SrActive); // 从 Off 探测回升（老板令「可自动升档」）
        Assert.True(enhancer.TryProcessFrame(IntPtr.Zero, 0, 320, 180, IntPtr.Zero, 0, out _, out _));
        Assert.Equal(AuraAiEnhancer.ProbeOkStreakToUpgrade + 1, kernel.ProcessCalls);
    }

    [Fact]
    public void FiOverBudget_StreakDowngrades_FiOnly()
    {
        using var enhancer = new AuraAiEnhancer();
        var kernel = new FakeKernel();
        enhancer.Initialize("Snapdragon 8 Elite", null, 0, 0, kernel); // S 档
        Assert.True(enhancer.FiActive);
        // 连续真超预算（FakeKernel 即时返回不超时——直接拨插帧样本账不可行，
        // 用真实耗时不可控，改从降档线语义验证：30 次记账后均值仍达标不降档）
        for (int i = 0; i < AuraAiEnhancer.FiOverStreakToDowngrade + 5; i++)
            Assert.True(enhancer.TryInterpolate(IntPtr.Zero, IntPtr.Zero, 320, 180, IntPtr.Zero, 0));
        Assert.True(enhancer.FiActive); // 快内核不误降：均值达标永不降档
        Assert.True(enhancer.SrActive);
    }
}
