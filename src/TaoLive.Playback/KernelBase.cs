using TaoLive.Contracts;

namespace TaoLive.Playback;

/// <summary>
/// L1 内核共享基座：内核无关的公共逻辑（出画计时、状态缓存、事件转发）。
/// 各端内核（ExoPlayer/MediaFoundation/FFmpeg）继承本类，只实现平台装载与解码。
/// 沙箱可编译；平台实现类在端壳工程内（真机编译）。
/// </summary>
public abstract class KernelBase : IPlayerKernel
{
    protected readonly TimeProvider Clock;
    private long _loadRequestedMs;

    protected KernelBase(TimeProvider? clock = null)
        => Clock = clock ?? TimeProvider.System;

    public event EventHandler<FirstFrameEventArgs>? FirstFrameRendered;
    public event EventHandler<KernelErrorEventArgs>? ErrorOccurred;
    public event EventHandler<BufferingEventArgs>? BufferingChanged;

    /// <summary>视频帧脉冲（vc189 接线）：视频帧真上屏时触发（内核侧 10Hz 节流）。
    /// 壳层遮罩撤牌、零帧守卫、帧活账全挂此信号——缺线则「画面在播、遮罩永挂」=真机出音不出画根因。</summary>
    public event EventHandler<DateTimeOffset>? FrameTick;

    /// <summary>视频真实宽高回调（老板 2026-12-02 令接线）：内核探得流的真实宽高即转发，
    /// 端壳按真实比例适配画面（cover），未知回落 16:9。</summary>
    public event EventHandler<VideoSizeEventArgs>? VideoSizeChanged;

    /// <summary>取片完成脉冲（老板 2026-12-02 令「逐片爬升」）：内核每取完一片媒体块即转发，
    /// 端壳过智能判断闸尝试升一档（清单/密钥等非媒体装载不上报）。</summary>
    public event EventHandler? SegmentLoaded;

    public abstract Task<KernelState> GetStateAsync(CancellationToken ct);
    public abstract Task<BufferStats> GetBufferStatsAsync(CancellationToken ct);

    public virtual async Task LoadAsync(string url, IReadOnlyDictionary<string, string>? headers, CancellationToken ct)
    {
        _loadRequestedMs = Clock.GetTimestampMs();
        await LoadCoreAsync(url, headers, ct).ConfigureAwait(false);
    }

    public abstract Task LoadCoreAsync(string url, IReadOnlyDictionary<string, string>? headers, CancellationToken ct);
    public abstract Task PlayAsync(CancellationToken ct);
    public abstract Task PauseAsync(CancellationToken ct);
    public abstract Task StopAsync(CancellationToken ct);

    /// <summary>平台内核在首帧上屏时调用：统一算出画耗时并转发。</summary>
    protected void RaiseFirstFrame()
    {
        var latency = Clock.GetTimestampMs() - _loadRequestedMs;
        FirstFrameRendered?.Invoke(this, new FirstFrameEventArgs { RenderLatencyMs = latency });
    }

    /// <summary>平台内核出错时调用：统一错误归因后转发（internalRender=内部渲染类，判死改真分家口径）。</summary>
    protected void RaiseError(ErrorCode code, string message, bool decoderIssue = false, bool internalRender = false)
        => ErrorOccurred?.Invoke(this, new KernelErrorEventArgs
            { Code = code, Message = message, IsDecoderCapabilityIssue = decoderIssue, IsInternalRender = internalRender });

    /// <summary>平台内核缓冲变化时调用。</summary>
    protected void RaiseBuffering(BufferStats stats, bool isBuffering)
        => BufferingChanged?.Invoke(this, new BufferingEventArgs { Stats = stats, IsBuffering = isBuffering });

    /// <summary>平台内核视频帧即将上屏时调用（vc189）：节流在内核侧做，基座只转发。</summary>
    protected void RaiseFrameTick(DateTimeOffset atUtc)
        => FrameTick?.Invoke(this, atUtc);

    private int _lastRaisedW, _lastRaisedH; // vc81：尺寸去重账（0=未报过）

    /// <summary>尺寸去重账随停机清（vc82 修读数消失）：账挂内核实例，而同源重建/换线（RebuildSameSource/
    /// SwitchToUrl/静默重连）复用同一内核只走 Stop→Load——端壳换台沿已清 _videoW/_videoH，内核若仍按
    /// 旧账去重，重启后同尺寸补报被拦=端壳分辨率段永久丢失（读数只剩帧率）。停机即清账，新装载重新立账。</summary>
    protected void ResetVideoSizeLedger()
    {
        _lastRaisedW = 0;
        _lastRaisedH = 0;
    }

    /// <summary>平台内核探得视频真实宽高时调用（老板 2026-12-02 令接线）：基座只转发。
    /// vc81 重建循环斩根：同尺寸不重报——首帧沿兜底补报（RaiseVideoSizeFallback）每次 OnRenderedFirstFrame
    /// 都来，重复灌引擎=SetStageSourceSize 置脏=加工/插帧链整链重建（真机 1-8 秒重建循环=闪+马赛克放大器）。</summary>
    protected void RaiseVideoSize(int width, int height)
    {
        if (width == _lastRaisedW && height == _lastRaisedH) return;
        _lastRaisedW = width;
        _lastRaisedH = height;
        VideoSizeChanged?.Invoke(this, new VideoSizeEventArgs { Width = width, Height = height });
    }

    /// <summary>平台内核取完一片媒体块时调用（老板 2026-12-02 令「逐片爬升」）：基座只转发。</summary>
    protected void RaiseSegmentLoaded()
        => SegmentLoaded?.Invoke(this, EventArgs.Empty);
}

internal static class ClockExt
{
    // 黄7：时戳换算按 TimestampFrequency——原硬除 1_000_000 只对 1GHz 频率成立，Win QPC 10MHz 账全歪
    public static long GetTimestampMs(this TimeProvider tp) => (long)(tp.GetTimestamp() * 1000.0 / tp.TimestampFrequency);
}
