using TaoLive.Contracts;

namespace TaoLive.Session;

/// <summary>
/// 单个播放会话：装载→出画→断流自救全流程（设计书 4.5）。
/// 自救有终止条件：同源重试 N 次→切备源；备源试尽→报 ALL_SOURCES_FAILED，绝不无限重试、绝不冻帧假活。
/// </summary>
public sealed class PlaybackSession : IPlaybackSession
{
    private readonly IPlayerKernel _kernel;
    private readonly ISourceService _sourceReader;
    private readonly IWatchStatsService _watchStats;
    private readonly TimeProvider _clock;

    private readonly List<SourceInfo> _sources = [];
    private int _sourceIndex;
    private int _retryCountOnCurrentSource;
    private PlaybackState _state = PlaybackState.Idle;
    private SourceInfo? _currentSource;
    private long _watchStartMs;
    private bool _stopped;

    public long ChannelId { get; }
    public PlaybackState State => _state;
    public SourceInfo? CurrentSource => _currentSource;

    public event EventHandler<SessionEventArgs>? StateChanged;

    internal PlaybackSession(long channelId, IPlayerKernel kernel, ISourceService sourceReader,
        IWatchStatsService watchStats, TimeProvider clock)
    {
        ChannelId = channelId;
        _kernel = kernel;
        _sourceReader = sourceReader;
        _watchStats = watchStats;
        _clock = clock;

        _kernel.ErrorOccurred += OnKernelError;
    }

    internal async Task StartAsync(CancellationToken ct)
    {
        SetState(PlaybackState.Loading, "start");
        await LoadSourceListAsync(ct).ConfigureAwait(false);
        await PlayCurrentSourceAsync(ct).ConfigureAwait(false);
    }

    private async Task LoadSourceListAsync(CancellationToken ct)
    {
        _sources.Clear();
        var list = await _sourceReader.GetSourcesAsync(ChannelId, ct).ConfigureAwait(false);
        // 按优先级+质量分排序：主源在前，质量分高在前
        foreach (var s in list.OrderByDescending(s => s.QualityScore).ThenBy(s => s.Priority))
            _sources.Add(s);
        _sourceIndex = 0;
        _retryCountOnCurrentSource = 0;
    }

    private async Task PlayCurrentSourceAsync(CancellationToken ct)
    {
        if (_stopped) return;
        if (_sourceIndex >= _sources.Count)
        {
            // 备源试尽：报错收口，绝不冻帧假活
            SetState(PlaybackState.Error, "all_sources_failed");
            await _kernel.StopAsync(CancellationToken.None).ConfigureAwait(false);
            throw new TaoLiveException(ErrorCode.AllSourcesFailed,
                $"频道 {ChannelId} 全部源尝试失败");
        }

        _currentSource = _sources[_sourceIndex];
        SetState(PlaybackState.Loading, $"load_source_{_sourceIndex}");
        _watchStartMs = _clock.GetTimestampMs();
        await _kernel.LoadAsync(_currentSource.Url, ParseHeaders(_currentSource.Headers), ct).ConfigureAwait(false);
        await _kernel.PlayAsync(ct).ConfigureAwait(false);
    }

    /// <summary>断流自救入口：快切下一优先级源；换台竞争时随旧会话取消。</summary>
    public async Task RequestRecoveryAsync(RecoveryReason reason, CancellationToken ct)
    {
        if (_stopped) return;
        SetState(PlaybackState.Recovering, reason.ToString());

        _retryCountOnCurrentSource++;
        if (_retryCountOnCurrentSource > SessionConstants.MaxRetryPerSourceConst)
        {
            _sourceIndex++;                       // 切备源
            _retryCountOnCurrentSource = 0;
        }
        await _kernel.StopAsync(CancellationToken.None).ConfigureAwait(false);
        await PlayCurrentSourceAsync(ct).ConfigureAwait(false);
    }

    private void OnKernelError(object? sender, KernelErrorEventArgs e)
    {
        if (_stopped) return;
        // 起播阶段（未出画）内核错误：直接报错收口（老板 2026-12-01 令「不用了 直接报错」），
        // 不自动连环换源重试（同秒「起播失败→Failed→Buffering」死循环形态，真机 18:08 实锤）
        if (_state == PlaybackState.Loading)
        {
            SetState(PlaybackState.Error, "startup_error");
            return;
        }
        // 播放中断流自救走后台，不阻塞内核事件线程
        _ = Task.Run(() => RequestRecoveryAsync(RecoveryReason.KernelError, CancellationToken.None));
    }

    private void SetState(PlaybackState newState, string reason)
    {
        if (_state == newState) return;
        var old = _state;
        _state = newState;
        StateChanged?.Invoke(this, new SessionEventArgs { OldState = old, NewState = newState, Reason = reason });
    }

    internal async Task StopInternalAsync()
    {
        if (_stopped) return;
        _stopped = true;
        var watched = (int)Math.Clamp((_clock.GetTimestampMs() - _watchStartMs) / 1000, 0, int.MaxValue);
        if (_state is PlaybackState.Playing or PlaybackState.Recovering && watched > 0)
        {
            try { await _watchStats.RecordAsync(ChannelId, watched, CancellationToken.None).ConfigureAwait(false); }
            catch { /* 习惯统计失败不拖垮播放 */ }
        }
        try { await _kernel.StopAsync(CancellationToken.None).ConfigureAwait(false); }
        catch { /* 停止失败不阻断换台 */ }
        SetState(PlaybackState.Idle, "stop");
    }

    private static IReadOnlyDictionary<string, string>? ParseHeaders(string? json)
    {
        if (string.IsNullOrWhiteSpace(json)) return null;
        try
        {
            var dict = System.Text.Json.JsonSerializer.Deserialize<Dictionary<string, string>>(json);
            return dict;
        }
        catch { return null; }
    }

    public async ValueTask DisposeAsync()
    {
        await StopInternalAsync().ConfigureAwait(false);
        _kernel.ErrorOccurred -= OnKernelError;
    }

    /// <summary>同步释放：仅退订内核事件；停止流程由 SessionManager 先行调用 StopInternalAsync 负责。</summary>
    public void Dispose()
    {
        _kernel.ErrorOccurred -= OnKernelError;
    }
}

internal static class SessionConstants
{
    // 与 SessionManager 常量同源（会话内部使用）
    public const int MaxRetryPerSourceConst = 2;
}

internal static class TimeProviderExt
{
    public static long GetTimestampMs(this TimeProvider tp) => tp.GetTimestamp() / 1_000_000;
}
