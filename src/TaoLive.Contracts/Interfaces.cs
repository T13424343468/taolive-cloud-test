namespace TaoLive.Contracts;

// ============ L1 内核接口（最小公共能力集 + 缓冲控制） ============
// 主契约只含三端公共能力；ExoPlayer 与 Win 内核能力差异全部走 IPlayerKernelExtensions。
// 内核不懂频道、备源等业务概念。

public interface IPlayerKernel
{
    Task LoadAsync(string url, IReadOnlyDictionary<string, string>? headers, CancellationToken ct);
    Task PlayAsync(CancellationToken ct);
    Task PauseAsync(CancellationToken ct);
    Task StopAsync(CancellationToken ct);
    Task<KernelState> GetStateAsync(CancellationToken ct);
    Task<BufferStats> GetBufferStatsAsync(CancellationToken ct);

    /// <summary>出画时刻（出画快度量点）。主线程派发。</summary>
    event EventHandler<FirstFrameEventArgs> FirstFrameRendered;
    /// <summary>错误（含错误分类与 HEVC 解码归因）。主线程派发。</summary>
    event EventHandler<KernelErrorEventArgs> ErrorOccurred;
    /// <summary>缓冲状态变化（抖动检测输入）。后台线程。</summary>
    event EventHandler<BufferingEventArgs> BufferingChanged;
}

/// <summary>端特有能力走扩展，不进主契约，防止 Win 适配层膨胀成假内核。</summary>
public interface IPlayerKernelExtensions
{
    /// <summary>起播水位/持续播放水位（毫秒）——「播放稳」的内核抓手，4.4 抖动应对经此下发。</summary>
    Task SetBufferConfigAsync(BufferConfig config, CancellationToken ct);
    /// <summary>字幕/音轨（端特有）。</summary>
    Task SetTrackAsync(TrackSelection selection, CancellationToken ct);
}

// ============ L2 会话层接口（内部层接口，不对界面暴露） ============
// L2 只经 L3 只读快照拿源列表，紧急换源走申请（由 L3 执行写），杜绝两处写竞争。

public interface ISessionManager
{
    /// <summary>换台/起播唯一入口；防抖合并（窗口期内只执行最后一次）；幂等（连按同一频道只执行一次）。</summary>
    Task<IPlaybackSession> StartOrSwitchAsync(long channelId, CancellationToken ct);
    Task StopAsync(CancellationToken ct);
    IPlaybackSession? Current { get; }
    /// <summary>状态迁移通知（转 L4 事件）。主线程派发。</summary>
    event EventHandler<SessionEventArgs> SessionChanged;
}

public interface IPlaybackSession : IAsyncDisposable
{
    long ChannelId { get; }
    PlaybackState State { get; }
    SourceInfo? CurrentSource { get; }
    /// <summary>断流自救入口。换台请求与自救竞争时换台优先，自救随旧会话取消。</summary>
    Task RequestRecoveryAsync(RecoveryReason reason, CancellationToken ct);
}

/// <summary>习惯预热（4.3）：常看 Top N 优先，邻台只作次级候选；预热不抢播放（受播放优先资源闸约束）。</summary>
public interface IPreheatService
{
    Task WarmupAsync(IReadOnlyList<long> channelIds, CancellationToken ct);
    Task InvalidateAsync(long channelId, CancellationToken ct);
}

// ============ L3 服务层接口（内部服务） ============
// 源池维护归 L3（唯一写 sources 状态的地方）；不碰播放画面与内核。

public interface IFeedSyncService          // 订阅源与内置数据同步（4.1/4.2 供给侧）
{
    Task SyncFeedAsync(long feedId, CancellationToken ct);       // 拉取单个订阅源并合并
    Task SyncAllDueAsync(CancellationToken ct);                  // 刷新所有到期订阅源（后台定时调）
    Task SeedBuiltinAsync(CancellationToken ct);                 // 首启/库重建时灌内置频道数据
    Task<IReadOnlyList<FeedInfo>> GetFeedsAsync(CancellationToken ct);
    Task<long> AddFeedAsync(string name, string url, string format, CancellationToken ct);
    Task RemoveFeedAsync(long feedId, CancellationToken ct);     // 内置源拒绝删除
}

public interface IProbeScheduler           // 探活调度（4.2/4.3 供血）
{
    Task RunDueAsync(CancellationToken ct);                      // 处理到期探活任务（后台循环调）
    Task EnqueueAsync(long sourceId, bool priority, CancellationToken ct);   // 插队重探
    Task ResurrectAsync(long sourceId, CancellationToken ct);    // 拉黑源复活重探
}

public interface IWatchStatsService        // 观看习惯统计（4.3）
{
    Task RecordAsync(long channelId, int watchSeconds, CancellationToken ct);
    Task<IReadOnlyList<long>> GetTopHabitChannelsAsync(int topN, CancellationToken ct);
}

public interface IResourceService          // 台标等资源
{
    Task<string?> ResolveAsync(string resKey, CancellationToken ct);  // 相对路径→端内绝对路径
}

public interface ISettingsService          // 设置读写（内部实现，L4 同名契约转调）
{
    Task<string?> GetAsync(string key, CancellationToken ct);
    Task SetAsync(string key, string? value, CancellationToken ct);
}

public interface IEpgService               // 节目单（2.13，随订阅刷新合并）
{
    Task<IReadOnlyList<EpgProgram>> GetProgramsAsync(long channelId, CancellationToken ct);
    Task<EpgProgram?> GetCurrentProgramAsync(long channelId, CancellationToken ct);
    /// <summary>订阅刷新时合并（无节目单数据不调用）。</summary>
    Task MergeAsync(long channelId, IReadOnlyList<EpgProgram> programs, CancellationToken ct);
}

/// <summary>播放优先资源闸（4.2/4.3/4.9）：探活与预热抢带宽时播放优先，弱网自动让路。</summary>
public interface IResourceGate
{
    /// <summary>申请非播放类网络动作（探活/预热/台标下载）；播放高峰或弱网时返回 false 等待。</summary>
    bool TryAcquire(string purpose, out IDisposable lease);
    /// <summary>当前是否弱网档位。</summary>
    bool IsWeakNetwork { get; }
}

// ============ L4 契约层接口（三端唯一调用面） ============

public interface IChannelService
{
    /// <summary>分页渐进渲染：数千频道大列表不卡界面，界面按批加载。</summary>
    Task<IReadOnlyList<ChannelInfo>> GetChannelsAsync(string? category, int offset, int limit, CancellationToken ct);
    Task<IReadOnlyList<ChannelInfo>> SearchChannelsAsync(string keyword, CancellationToken ct);
    Task<ChannelDetail> GetChannelDetailAsync(long channelId, CancellationToken ct);
    Task RefreshChannelsAsync(CancellationToken ct);   // 手动触发全量刷新（内置+订阅）
}

public interface IPlaybackService
{
    Task PlayAsync(long channelId, CancellationToken ct);        // 换台/起播唯一入口
    Task StopAsync(CancellationToken ct);
    Task<PlaybackState> GetStateAsync(CancellationToken ct);     // 状态可查
    /// <summary>主线程派发。</summary>
    event EventHandler<PlaybackStateChangedEventArgs> StateChanged;
    /// <summary>主线程派发。</summary>
    event EventHandler<SourceSwitchedEventArgs> SourceSwitched;
    /// <summary>主线程派发。</summary>
    event EventHandler<PlaybackErrorEventArgs> ErrorOccurred;
}

public interface ISourceService
{
    Task<IReadOnlyList<SourceInfo>> GetSourcesAsync(long channelId, CancellationToken ct);
    Task<SourceInfo> AddSourceAsync(long channelId, string url, string sourceType, CancellationToken ct);
    Task RemoveSourceAsync(long channelId, long sourceId, CancellationToken ct);
    Task ProbeAsync(long sourceId, CancellationToken ct);        // 手动触发单源探活
    Task SetPriorityAsync(long channelId, long sourceId, int priority, CancellationToken ct);
}

public interface IFavoriteService
{
    Task<IReadOnlyList<ChannelInfo>> GetAllFavoritesAsync(CancellationToken ct);
    Task AddFavoriteAsync(long channelId, CancellationToken ct);      // 幂等
    Task RemoveFavoriteAsync(long channelId, CancellationToken ct);
}

public interface IUserSettingsService     // L4 对外契约（与 L3 ISettingsService 同形，内部转调）
{
    Task<string?> GetSettingAsync(string key, CancellationToken ct);
    Task SetSettingAsync(string key, string? value, CancellationToken ct);
}

public interface IUserEpgService          // L4 对外契约（内部转调 L3 IEpgService）
{
    Task<IReadOnlyList<EpgProgram>> GetProgramsAsync(long channelId, CancellationToken ct);  // 无节目单返回空列表
    Task<EpgProgram?> GetCurrentProgramAsync(long channelId, CancellationToken ct);
}
