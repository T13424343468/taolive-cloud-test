using TaoLive.Contracts;

namespace TaoLive.Session;

/// <summary>
/// L2 会话层核心：换台状态机 + 防抖 + 备源切换 + 断流自救（设计书 4.3/4.5）。
/// 只经 L3 只读快照拿源列表；紧急换源走申请，杜绝两处写竞争。
/// 状态机五态：Idle/Loading/Playing/Recovering/Error；迁移由本层唯一驱动，禁止界面直改。
/// </summary>
public sealed class SessionManager : ISessionManager, IDisposable
{
    /// <summary>换台防抖窗口（毫秒）：窗口期内只执行最后一次。</summary>
    private const int DebounceWindowMs = 350;
    /// <summary>同源重试上限：超过切备源（4.5 自救终止条件）。</summary>
    private const int MaxRetryPerSource = 2;

    private readonly ISourceService _sourceReader;             // 只读快照
    private readonly IPlayerKernel _kernel;
    private readonly IWatchStatsService _watchStats;
    private readonly TimeProvider _clock;

    private readonly SemaphoreSlim _switchGate = new(1, 1);
    private CancellationTokenSource? _pendingDebounce;
    private PlaybackSession? _current;
    private long _currentChannelId = -1;
    private bool _disposed;

    public IPlaybackSession? Current => _current;

    /// <summary>状态迁移通知（转 L4 事件）。主线程派发由端壳调度器负责。</summary>
    public event EventHandler<SessionEventArgs>? SessionChanged;

    public SessionManager(ISourceService sourceReader, IPlayerKernel kernel,
        IWatchStatsService watchStats, TimeProvider? clock = null)
    {
        _sourceReader = sourceReader;
        _kernel = kernel;
        _watchStats = watchStats;
        _clock = clock ?? TimeProvider.System;
    }

    /// <summary>换台/起播唯一入口；防抖合并；幂等（连按同一频道只执行一次）。</summary>
    public async Task<IPlaybackSession> StartOrSwitchAsync(long channelId, CancellationToken ct)
    {
        ObjectDisposedException.ThrowIf(_disposed, this);

        // 幂等：同一频道且已在播，直接返回当前会话
        if (_current is { State: PlaybackState.Playing or PlaybackState.Loading } &&
            _current.ChannelId == channelId)
            return _current;

        // 防抖：窗口期内只执行最后一次
        await _switchGate.WaitAsync(ct).ConfigureAwait(false);
        try
        {
            if (_pendingDebounce is not null)
            {
                await _pendingDebounce.CancelAsync().ConfigureAwait(false);
                _pendingDebounce.Dispose();
            }
            _pendingDebounce = new CancellationTokenSource();
            var debounceCt = _pendingDebounce.Token;
            var linked = CancellationTokenSource.CreateLinkedTokenSource(debounceCt, ct);

            await Task.Delay(DebounceWindowMs, linked.Token).ConfigureAwait(false);
            linked.Token.ThrowIfCancellationRequested();
        }
        finally
        {
            _switchGate.Release();
        }

        return await SwitchCoreAsync(channelId, ct).ConfigureAwait(false);
    }

    private async Task<PlaybackSession> SwitchCoreAsync(long channelId, CancellationToken ct)
    {
        // 旧会话先停后建，杜绝新旧两路同时出画
        if (_current is not null)
        {
            await _current.StopInternalAsync().ConfigureAwait(false);
            _current.Dispose();
            _current = null;
        }

        var session = new PlaybackSession(channelId, _kernel, _sourceReader, _watchStats, _clock);
        session.StateChanged += (o, e) => SessionChanged?.Invoke(this, e);
        _current = session;
        _currentChannelId = channelId;
        await session.StartAsync(ct).ConfigureAwait(false);
        return session;
    }

    public async Task StopAsync(CancellationToken ct)
    {
        if (_current is null) return;
        await _current.StopInternalAsync().ConfigureAwait(false);
        _current.Dispose();
        _current = null;
    }

    public void Dispose()
    {
        if (_disposed) return;
        _disposed = true;
        _pendingDebounce?.Dispose();
        _current?.Dispose();
        _current = null;
        _switchGate.Dispose();
    }
}
