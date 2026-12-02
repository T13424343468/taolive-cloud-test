using TaoLive.Contracts;

namespace TaoLive.Session;

/// <summary>
/// 单个播放会话：装载→出画→断流自救全流程（设计书 4.5）。
/// 自救有终止条件：同源重试 N 次→切备源；备源试尽（含补队复核）→报 ALL_SOURCES_FAILED，
/// 绝不无限重试、绝不冻帧假活。
/// 实战口径（Shim 验证过逻辑归位，vc8 主链切换令 2026-12-02）：
/// - 出画账：从未出画的会话内核错误=起播阶段报错收口，不自动连环换线（真机 18:08 死循环实锤）；
///   出过画的会话断流/坏票封顶=升级换线不断链（12:47 云测实锤）。
/// - 防快切闸：滑窗 60 秒内真实换线达上限即按住不切（老板 2026-11-17 拍板第 7 旋钮，默认 6 不降档）。
/// - 备源补队：队列耗尽先回源池复核（读库快照可能已更新），仍无源才收口。
/// </summary>
public sealed class PlaybackSession : IPlaybackSession
{
    /// <summary>同源重试上限：超过切备源（4.5 自救终止条件）。</summary>
    public const int MaxRetryPerSource = 2;
    /// <summary>防快切闸滑窗（Shim 口径 60 秒）。</summary>
    public static readonly TimeSpan FailoverThrottleWindow = TimeSpan.FromSeconds(60);
    /// <summary>防快切闸上限端壳下发覆盖（老板 2026-12-02 令「没接线的全部接线」）：端壳读 adv_failover_cap 赋值；null=出厂 6。</summary>
    public static int? FailoverCapOverride { get; set; }
    /// <summary>预防换源灵敏度水线端壳下发覆盖（毫秒，弱灌线口径=min(7000, LiveLagSec×500)）：
    /// 端壳读 adv_live_lag_sec 换算赋值；null=出厂 1000。</summary>
    public static int? WeakFillFloorOverride { get; set; }
    /// <summary>防快切闸上限：滑窗内真实换线次数（老板定稿默认 6 不降档；构造时接端壳下发档）。</summary>
    public int FailoverCapPerMin { get; set; } = FailoverCapOverride ?? 6;
    /// <summary>弱灌检测水线（毫秒）：库存低于此线报弱灌（预防性换源输入，Shim MainSignalWaterFloorMs 口径）。</summary>
    public const int MainSignalWaterFloorMs = 1_000;
    /// <summary>坏票轮换封顶：本次播放最多换新票次数（vc165 口径，超封顶上抛自救）。</summary>
    private const int MaxReissuePerPlay = 2;
    /// <summary>后台恢复重接阈值（毫秒）：后台超过此时长重接直播边缘（Shim ResumeAfterBackground 口径）。</summary>
    private const long ResumeRebuildThresholdMs = 10_000;
    /// <summary>源冷却窗（毫秒）：内核报错后此时长内视为源已知断供（vc177 断粮快切口径）。</summary>
    private const long SourceCoolingWindowMs = 30_000;

    private readonly IPlayerKernel _kernel;
    private readonly ISourceService _sourceReader;
    private readonly IWatchStatsService _watchStats;
    private readonly IResourceGate? _gate;
    private readonly ITicketGate? _tickets;        // 取票闸（vc8 主链切换致命项下沉，对账清单#1）
    private readonly TimeProvider _clock;

    private readonly List<SourceInfo> _sources = [];
    private int _sourceIndex;
    private int _retryCountOnCurrentSource;
    private PlaybackState _state = PlaybackState.Idle;
    private SourceInfo? _currentSource;
    private long _watchStartMs;
    private bool _stopped;
    private bool _everDrawn;                       // 出画账：本会话出过首帧即 true（封顶换线判据）
    private readonly Queue<long> _failoverTickMs = new();   // 防快切闸：滑窗内真实换线时刻账
    private int _failoverCount;
    private readonly object _stateLock = new();
    private int _failoverInFlight;                 // 自救单飞守卫（对账清单#2）：并发错误只放一条换线路
    private int _reissueInFlight;                  // 坏票轮换单飞守卫：轮换中不再叠加
    private string? _lastLoadedUrl;                // 最近喂内核的流地址（坏票轮换反查锚点）
    private IReadOnlyDictionary<string, string>? _lastHeaders;   // 装载请求头（轮换重装同头）
    private int _reissueCount;                     // 本次播放已轮换次数（封顶防循环）
    private long _bufferedStockMs;                 // 最近一次内核水位读数（界面读数泵直读，Shim BufferedStockMs 口径）
    private long _lastKernelErrorAtMs;             // 当前源最近内核报错时刻（冷却账；新装载清零）

    public long ChannelId { get; }
    public PlaybackState State => _state;
    /// <summary>底层播放内核（端壳诊断口：IVideoSinkDiagnostics 等扩展能力经此取用）。</summary>
    public IPlayerKernel Kernel => _kernel;
    public SourceInfo? CurrentSource => _currentSource;
    /// <summary>最近一次内核缓冲水位读数（毫秒；界面读数泵直读，边沿更新与 Shim 同口径）。</summary>
    public long BufferedStockMs => Interlocked.Read(ref _bufferedStockMs);
    /// <summary>备源队列长度（界面换线 UI 读数）。</summary>
    public int LineCount => _sources.Count;
    /// <summary>当前线序号（界面换线 UI 读数）。</summary>
    public int CurrentLineIndex => _sourceIndex;
    /// <summary>本会话真实换线次数。</summary>
    public int FailoverCount => _failoverCount;
    /// <summary>出画账（封顶换线判据；Start 重置）。</summary>
    public bool EverDrawn => _everDrawn;
    /// <summary>当前源冷却账（vc177 断粮快切口径归位）：近期内核报错=源已知断供，守卫跳过重建直切线。</summary>
    public bool CurrentSourceCooling
        => _lastKernelErrorAtMs != 0 && _clock.GetTimestampMs() - _lastKernelErrorAtMs < SourceCoolingWindowMs;
    /// <summary>开画闸放行读数（vc160 刀②④口径归位）：出过画或已有水位读数=攒流期已过，守卫可起算零帧窗。</summary>
    public bool StartupGateOpened => _everDrawn || Interlocked.Read(ref _bufferedStockMs) >= MainSignalWaterFloorMs;
    /// <summary>指定线序号的源（界面备源列表/换线预览读数；越界返回 null）。</summary>
    public SourceInfo? PeekSourceAt(int index)
        => index >= 0 && index < _sources.Count ? _sources[index] : null;

    /// <summary>换线通知（界面换源打点/黑屏埋点起点）：真实换线沿，带前后源与次数。</summary>
    public event EventHandler<FailoverNoticeEventArgs>? LineAdvanced;

    /// <summary>挂面（端壳 TextureView/SurfaceHolder 出画口）：经内核扩展口转发（vc8 主链切换）。</summary>
    public Task AttachSurfaceAsync(IntPtr surfaceHandle)
        => _kernel is IPlayerKernelExtensions ext ? ext.AttachSurfaceAsync(surfaceHandle) : Task.CompletedTask;

    /// <summary>摘面：经内核扩展口转发，重复摘无害。</summary>
    public Task DetachSurfaceAsync()
        => _kernel is IPlayerKernelExtensions ext ? ext.DetachSurfaceAsync() : Task.CompletedTask;

    public event EventHandler<SessionEventArgs>? StateChanged;
    /// <summary>弱灌检测（库存低于主动线）：预防性换源输入，不直接动播放。</summary>
    public event EventHandler<SourceInfo>? WeakFillDetected;

    internal PlaybackSession(long channelId, IPlayerKernel kernel, ISourceService sourceReader,
        IWatchStatsService watchStats, TimeProvider clock, IResourceGate? gate = null,
        ITicketGate? tickets = null)
    {
        ChannelId = channelId;
        _kernel = kernel;
        _sourceReader = sourceReader;
        _watchStats = watchStats;
        _clock = clock;
        _gate = gate;
        _tickets = tickets;

        _kernel.ErrorOccurred += OnKernelError;
        _kernel.FirstFrameRendered += OnFirstFrame;
        _kernel.BufferingChanged += OnBufferingChanged;
    }

    internal async Task StartAsync(CancellationToken ct, string? pinUrl = null)
    {
        SetState(PlaybackState.Loading, "start");
        await LoadSourceListAsync(ct).ConfigureAwait(false);
        // 指定源起播（老板令 12-02 19:2x 手动选源）：点名 URL 在队列中则定位到该线，找不到按评分序兜底
        if (!string.IsNullOrWhiteSpace(pinUrl))
        {
            var idx = _sources.FindIndex(s => string.Equals(s.Url, pinUrl, StringComparison.Ordinal));
            if (idx >= 0) _sourceIndex = idx;
        }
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
            await FailAllSourcesAsync("all_sources_failed").ConfigureAwait(false);
            throw new TaoLiveException(ErrorCode.AllSourcesFailed,
                $"频道 {ChannelId} 全部源尝试失败");
        }

        _currentSource = _sources[_sourceIndex];
        SetState(PlaybackState.Loading, $"load_source_{_sourceIndex}");
        _watchStartMs = _clock.GetTimestampMs();
        // 取票闸（vc8 主链切换致命项，对账清单#1）：Web 取票口先换真实流地址再喂内核；
        // 取不到票不吃死票硬撞——未出画报错收口（老板 12-01 令），出过画换下一线
        var url = _currentSource.Url;
        if (_tickets is not null)
        {
            var resolved = await _tickets.ResolveAsync(_currentSource, ChannelId, ct).ConfigureAwait(false);
            if (string.IsNullOrEmpty(resolved))
            {
                if (_everDrawn)
                {
                    // 出过画：换下一线（此处已在自救/换线流程内，直接走核心不重入单飞守卫）
                    await AdvanceToNextSourceAsync("ticket_failed", ct).ConfigureAwait(false);
                    return;
                }
                // 起播阶段取票失败：换下一线再试（vc10 同口径②），备源试尽才收口——
                // 取票口临时抽风不该判死整台，活备源（直连源）要有机会上
                await AdvanceToNextSourceAsync("ticket_failed", ct).ConfigureAwait(false);
                return;
            }
            url = resolved;
        }
        _lastLoadedUrl = url;                       // 坏票轮换反查锚点
        _lastHeaders = BuildLoadHeaders(_currentSource);
        _reissueCount = 0;                          // 新一次装载重置轮换账
        _lastKernelErrorAtMs = 0;                   // 新装载清冷却账：新源按未断供起算
        await _kernel.LoadAsync(url, _lastHeaders, ct).ConfigureAwait(false);
        await _kernel.PlayAsync(ct).ConfigureAwait(false);
    }

    /// <summary>
    /// 装载请求头（UA 纪律，对账清单#1）：源自带头优先；频道未带 UA 时统一兜底洗过指纹的浏览器 UA，
    /// 不让内核以缺省身份发请求（Dalvik UA 被 CDN 4xx 指纹放行口径，旧线 2026-11-27 真机实锤）。
    /// </summary>
    private IReadOnlyDictionary<string, string>? BuildLoadHeaders(SourceInfo source)
    {
        Dictionary<string, string>? headers = null;
        if (!string.IsNullOrWhiteSpace(source.Headers))
        {
            try
            {
                var parsed = System.Text.Json.JsonSerializer.Deserialize<Dictionary<string, string>>(source.Headers);
                if (parsed is not null) headers = new Dictionary<string, string>(parsed);
            }
            catch { /* 头解析失败按空头走，UA 兜底照注入 */ }
        }
        headers ??= new Dictionary<string, string>();
        var hasUa = headers.Keys.Any(k => k.Equals("User-Agent", StringComparison.OrdinalIgnoreCase));
        if (!hasUa) headers["User-Agent"] = _tickets?.FallbackUserAgent ?? "Mozilla/5.0 (Linux; Android 12) AppleWebKit/537.36 Chrome/124.0.0.0 Mobile Safari/537.36";
        return headers;
    }

    /// <summary>断流自救入口：快切下一优先级源；换台竞争时随旧会话取消。单飞守卫：并发自救只放一条。</summary>
    public async Task RequestRecoveryAsync(RecoveryReason reason, CancellationToken ct)
    {
        if (_stopped) return;
        if (Interlocked.CompareExchange(ref _failoverInFlight, 1, 0) != 0) return;   // 已有自救在跑，不叠加
        try
        {
            SetState(PlaybackState.Recovering, reason.ToString());

            _retryCountOnCurrentSource++;
            if (_retryCountOnCurrentSource > MaxRetryPerSource)
            {
                _sourceIndex++;                       // 切备源
                _retryCountOnCurrentSource = 0;
            }
            await _kernel.StopAsync(CancellationToken.None).ConfigureAwait(false);
            await PlayCurrentSourceAsync(ct).ConfigureAwait(false);
        }
        finally { Interlocked.Exchange(ref _failoverInFlight, 0); }
    }

    /// <summary>
    /// 强制换线（Shim ForceFailover 口径归位）：单飞守卫→防快切闸→备源补队→换线/收口。
    /// 出过画的会话断流自救走此路；闸只拦换线动作，不记次数不改状态。
    /// </summary>
    internal async Task ForceFailoverAsync(string reason, CancellationToken ct)
    {
        if (_stopped) return;
        // 单飞守卫（对账清单#2）：并发错误只放一条换线路，_sourceIndex/_retryCount 不交叉
        if (Interlocked.CompareExchange(ref _failoverInFlight, 1, 0) != 0) return;
        try
        {
            await AdvanceToNextSourceAsync(reason, ct).ConfigureAwait(false);
        }
        finally { Interlocked.Exchange(ref _failoverInFlight, 0); }
    }

    /// <summary>换线核心（调用方持单飞守卫）：防快切闸→备源补队→换线/收口。
    /// vc10 排查补：闸只拦出过画会话的连环换线（治同秒死循环）；起播阶段未出画时换线本身
    /// 受备源队列天然封顶，若也被闸按住会无人重驱、卡死在加载态——起播换线不过闸。</summary>
    private async Task AdvanceToNextSourceAsync(string reason, CancellationToken ct)
    {
        // 防快切闸：滑窗内真实换线达上限即按住不切（同秒连环换线死循环形态由闸兜底）
        var nowMs = _clock.GetTimestampMs();
        if (_everDrawn)
        {
            lock (_failoverTickMs)
            {
                while (_failoverTickMs.Count > 0 && nowMs - _failoverTickMs.Peek() >= (long)FailoverThrottleWindow.TotalMilliseconds)
                    _failoverTickMs.Dequeue();
                if (_failoverTickMs.Count >= FailoverCapPerMin)
                    return;   // 按住不切：守卫泵下一拍重入
            }
        }
        // 备源补队：队列耗尽先回源池复核（读库快照可能已更新——探活/订阅刷新后新源生效）
        if (_sourceIndex + 1 >= _sources.Count)
        {
            try
            {
                var fresh = await _sourceReader.GetSourcesAsync(ChannelId, ct).ConfigureAwait(false);
                foreach (var s in fresh.OrderByDescending(s => s.QualityScore).ThenBy(s => s.Priority))
                    if (!_sources.Any(x => x.SourceId == s.SourceId))
                        _sources.Add(s);
            }
            catch { /* 复核失败按原队列走收口 */ }
        }
        if (_sourceIndex + 1 < _sources.Count)
        {
            var from = _currentSource;
            _sourceIndex++;
            _retryCountOnCurrentSource = 0;
            _failoverCount++;
            lock (_failoverTickMs) { _failoverTickMs.Enqueue(nowMs); }   // 只记真实换线，被闸按住的尝试不占额度
            RaiseLineAdvanced(from, _sources[_sourceIndex], _failoverCount, reason);
            await _kernel.StopAsync(CancellationToken.None).ConfigureAwait(false);
            await PlayCurrentSourceAsync(ct).ConfigureAwait(false);
        }
        else
        {
            await FailAllSourcesAsync(reason).ConfigureAwait(false);
        }
    }

    /// <summary>手动重试（Shim RebuildSameSource 口径）：当前源原样重连，不推进队列。</summary>
    internal async Task RebuildSameSourceAsync(CancellationToken ct)
    {
        if (_stopped || _currentSource is null) return;
        _retryCountOnCurrentSource = 0;
        await _kernel.StopAsync(CancellationToken.None).ConfigureAwait(false);
        SetState(PlaybackState.Loading, "manual_retry");
        // 取票闸：同源重连也先换新票（死票重装同撞）；换不到按原地址走（直连源原样重连）
        var url = _currentSource.Url;
        if (_tickets is not null)
        {
            var resolved = await _tickets.ResolveAsync(_currentSource, ChannelId, ct).ConfigureAwait(false);
            if (!string.IsNullOrEmpty(resolved)) url = resolved;
        }
        _lastLoadedUrl = url;
        _lastHeaders = BuildLoadHeaders(_currentSource);
        _reissueCount = 0;
        await _kernel.LoadAsync(url, _lastHeaders, ct).ConfigureAwait(false);
        await _kernel.PlayAsync(ct).ConfigureAwait(false);
    }

    /// <summary>手动换线（界面备源列表点选）：切到指定线重连。</summary>
    internal async Task SwitchLineAsync(int lineIndex, CancellationToken ct)
    {
        if (_stopped || lineIndex < 0 || lineIndex >= _sources.Count) return;
        var from = _currentSource;
        _sourceIndex = lineIndex;
        _retryCountOnCurrentSource = 0;
        _failoverCount++;
        RaiseLineAdvanced(from, _sources[lineIndex], _failoverCount, "手动换线");
        await _kernel.StopAsync(CancellationToken.None).ConfigureAwait(false);
        await PlayCurrentSourceAsync(ct).ConfigureAwait(false);
    }

    /// <summary>按 URL 换线（老板令 12-02 19:2x 手动选源）：列表点选源行按地址定位，找不到不动。</summary>
    public async Task SwitchToUrlAsync(string url, CancellationToken ct)
    {
        var idx = _sources.FindIndex(s => string.Equals(s.Url, url, StringComparison.Ordinal));
        if (idx < 0 || idx == _sourceIndex) return;
        await SwitchLineAsync(idx, ct).ConfigureAwait(false);
    }

    private void RaiseLineAdvanced(SourceInfo? from, SourceInfo to, int attempt, string reason)
    {
        try { LineAdvanced?.Invoke(this, new FailoverNoticeEventArgs(from, to, attempt, reason)); }
        catch { /* 通知失败不拖垮换线 */ }
    }

    /// <summary>后台恢复（Shim ResumeAfterBackground 口径归位，对账清单#7）：后台超阈重接直播边缘，短后台直接续播。</summary>
    internal async Task ResumeAfterBackgroundAsync(long pausedMs, CancellationToken ct)
    {
        if (_stopped) return;
        if (pausedMs > ResumeRebuildThresholdMs)
        {
            await RebuildSameSourceAsync(ct).ConfigureAwait(false);   // 长后台：直播边缘已过，重接当前源
            return;
        }
        try { await _kernel.PlayAsync(ct).ConfigureAwait(false); }
        catch { /* 短后台续播失败交自救泵 */ }
    }

    /// <summary>弱灌检测（Shim CheckProactiveFailover 口径）：库存低于主动线且读数可靠→报弱灌。
    /// 主动线接端壳下发档（老板 2026-12-02 令「没接线的全部接线」）：覆盖档 ?? 出厂 1000ms。</summary>
    internal async Task CheckProactiveFailoverAsync()
    {
        if (_stopped || _state != PlaybackState.Playing) return;
        try
        {
            var floorMs = WeakFillFloorOverride ?? MainSignalWaterFloorMs;
            var stats = await _kernel.GetBufferStatsAsync(CancellationToken.None).ConfigureAwait(false);
            if (stats.BufferedDurationMs > 0 && stats.BufferedDurationMs < floorMs && _currentSource is not null)
                WeakFillDetected?.Invoke(this, _currentSource);
        }
        catch { /* 读数失败不报弱灌 */ }
    }

    private async Task FailAllSourcesAsync(string reason)
    {
        SetState(PlaybackState.Error, reason);
        _gate?.SetPlaybackActive(false);   // 收口即停播：资源闸回无播放口径
        try { await _kernel.StopAsync(CancellationToken.None).ConfigureAwait(false); }
        catch { /* 停止失败不阻断收口 */ }
    }

    private void OnFirstFrame(object? sender, FirstFrameEventArgs e)
    {
        if (_stopped) return;
        _everDrawn = true;   // 出画账先记再走状态机（重复首帧事件也保账）
        if (_state == PlaybackState.Playing) return;
        SetState(PlaybackState.Playing, "first_frame");
        _gate?.SetPlaybackActive(true);   // 出画即播放期：后台动作过水位闸
    }

    private void OnBufferingChanged(object? sender, BufferingEventArgs e)
    {
        if (_stopped) return;
        Interlocked.Exchange(ref _bufferedStockMs, e.Stats.BufferedDurationMs);   // 界面读数泵直读（Shim BufferedStockMs 口径）
        // 水位回报（老板 2026-12-02 令）：播放期水位进资源闸，中线以上放行后台；
        // 目标水位=持续播放水位档（与端壳下发内核的 OngoingWatermarkMs 同源口径）
        if (_state == PlaybackState.Playing)
            _gate?.SetPlaybackWaterMs(e.Stats.BufferedDurationMs, BufferConfigDefaults.OngoingWatermarkMs);
    }

    private void OnKernelError(object? sender, KernelErrorEventArgs e)
    {
        if (_stopped) return;
        _lastKernelErrorAtMs = _clock.GetTimestampMs();   // 冷却账：源已知断供起算（vc177 断粮快切输入）
        // 坏票轮换（vc165 口径归位，对账清单#1）：清单 4xx（票失效/防盗链拒绝）或直播流提前结束，
        // 先按播放地址反查换新票重装同源——换不动或超封顶才上抛交自救，不吃缓存死票硬撞。
        // vc10 排查补：直连源没有票可换（轮换账按播放地址反查必落空），跳过轮换直接交自救，省一轮空转
        if (IsReissueEligible(e.Message) && !IsDirectSource && _tickets is not null && _lastLoadedUrl is not null)
        {
            var attempt = Interlocked.Increment(ref _reissueCount);
            if (attempt <= MaxReissuePerPlay && Interlocked.CompareExchange(ref _reissueInFlight, 1, 0) == 0)
            {
                _ = ReissueAndReloadAsync();
                return; // 轮换中不上抛：自救让路
            }
            // 封顶上抛（vc187 口径）：消息带「坏票轮换封顶」明确标记，会话层凭出画账决定换线还是收口
            e = new KernelErrorEventArgs { Code = e.Code, Message = $"坏票轮换封顶（{e.Message}）@ {_lastLoadedUrl}" };
        }
        // 出过画的会话：断流自救升级换线不断链（12:47 云测实锤口径）
        if (_everDrawn)
        {
            _ = Task.Run(async () =>
            {
                try { await ForceFailoverAsync(e.Message, CancellationToken.None).ConfigureAwait(false); }
                catch { /* 收口已走 Error 态事件，端壳按状态提示 */ }
            });
            return;
        }
        // 起播阶段（未出画）内核错误：换下一线再试（vc10 修「秒断」根子②，老板 12-02 真机令
        // 「问题大概率在链接过程和判断」）——12-01 令「直接报错」治的是同源死循环（同秒起播失败
        // →Failed→Buffering 原地打转），不是叫一台只错一线就整台收口；换线走既有单飞守卫+防快切闸，
        // 备源试尽才收口，界面上仍是失败终态不空转。
        // vc3 审查修 2026-12-02：原直调 AdvanceToNextSourceAsync 绕过单飞守卫——坏票轮换失败重入
        // OnKernelError 与原始错误沿并发时两路同时推进 _sourceIndex，源队列账目交叉；统一过 CAS 守卫。
        _ = Task.Run(async () =>
        {
            if (Interlocked.CompareExchange(ref _failoverInFlight, 1, 0) != 0) return;
            try { await AdvanceToNextSourceAsync("startup_error", CancellationToken.None).ConfigureAwait(false); }
            catch { /* 收口已走 Error 态事件，端壳按状态提示 */ }
            finally { Interlocked.Exchange(ref _failoverInFlight, 0); }
        });
    }

    /// <summary>坏票轮换资格：清单 4xx（票失效/防盗链拒绝）或直播流提前结束——都按「票死了」处理换新票。</summary>
    private static bool IsReissueEligible(string message)
        => message.Contains("BAD_HTTP_STATUS", StringComparison.OrdinalIgnoreCase)
           || message.Contains("live stream ended", StringComparison.OrdinalIgnoreCase);

    /// <summary>当前源是否直连（票种空或 direct，口径同供给侧「未登记按 direct」）：直连无票可换。</summary>
    private bool IsDirectSource
        => _currentSource is null
           || string.IsNullOrWhiteSpace(_currentSource.TicketKind)
           || _currentSource.TicketKind.Equals("direct", StringComparison.OrdinalIgnoreCase);

    /// <summary>换新票重装同源：换不到新票或重装再败则上抛交自救，绝不无限轮换。</summary>
    private async Task ReissueAndReloadAsync()
    {
        try
        {
            var newUrl = await _tickets!.ReissueAsync(_lastLoadedUrl!, CancellationToken.None).ConfigureAwait(false);
            if (string.IsNullOrEmpty(newUrl) || _stopped)
            {
                Interlocked.Exchange(ref _reissueInFlight, 0);
                OnKernelError(this, new KernelErrorEventArgs { Code = ErrorCode.Internal, Message = "坏票轮换失败" });
                return;
            }
            _lastLoadedUrl = newUrl;
            await _kernel.StopAsync(CancellationToken.None).ConfigureAwait(false);
            await _kernel.LoadAsync(newUrl, _lastHeaders, CancellationToken.None).ConfigureAwait(false);
            await _kernel.PlayAsync(CancellationToken.None).ConfigureAwait(false);
        }
        catch (Exception ex)
        {
            if (_stopped) return;
            OnKernelError(this, new KernelErrorEventArgs { Code = ErrorCode.Internal, Message = ex.Message });
        }
        finally { Interlocked.Exchange(ref _reissueInFlight, 0); }
    }

    private void SetState(PlaybackState newState, string reason)
    {
        PlaybackState old;
        lock (_stateLock)
        {
            if (_state == newState) return;
            old = _state;   // vc3 审查修 2026-12-02：前态先存再改账——原实现在锁外读 _state 构造事件，
            _state = newState;   // OldState 恒等于 NewState，L4 SourceSwitched 判前态永假（换源打点全断）
        }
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
        _gate?.SetPlaybackActive(false);   // 停播清水位：资源闸回无播放口径
        try { await _kernel.StopAsync(CancellationToken.None).ConfigureAwait(false); }
        catch { /* 停止失败不阻断换台 */ }
        SetState(PlaybackState.Idle, "stop");
    }

    public async ValueTask DisposeAsync()
    {
        await StopInternalAsync().ConfigureAwait(false);
        _kernel.ErrorOccurred -= OnKernelError;
        _kernel.FirstFrameRendered -= OnFirstFrame;
        _kernel.BufferingChanged -= OnBufferingChanged;
    }

    /// <summary>同步释放：仅退订内核事件；停止流程由 SessionManager 先行调用 StopInternalAsync 负责。</summary>
    public void Dispose()
    {
        _kernel.ErrorOccurred -= OnKernelError;
        _kernel.FirstFrameRendered -= OnFirstFrame;
        _kernel.BufferingChanged -= OnBufferingChanged;
    }
}

/// <summary>缓冲档位出厂默认（与端壳 AdvancedTuning 下发值同源；会话层水位回报目标口径）。</summary>
internal static class BufferConfigDefaults
{
    public const long OngoingWatermarkMs = 30_000;
}

/// <summary>换线通知载荷（界面换源打点/黑屏埋点起点）：前后源与真实换线次数。</summary>
public sealed class FailoverNoticeEventArgs(SourceInfo? from, SourceInfo to, int attempt, string reason) : EventArgs
{
    public SourceInfo? From { get; } = from;
    public SourceInfo To { get; } = to;
    public int Attempt { get; } = attempt;
    public string Reason { get; } = reason;
}

internal static class TimeProviderExt
{
    public static long GetTimestampMs(this TimeProvider tp) => tp.GetTimestamp() / 1_000_000;
}
