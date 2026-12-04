using Android.Content;
using Android.OS;
using Android.Runtime;
using Android.Views;
using AndroidX.Media3.Common;
using AndroidX.Media3.DataSource;
using AndroidX.Media3.ExoPlayer;
using AndroidX.Media3.ExoPlayer.Analytics;
using AndroidX.Media3.ExoPlayer.Source;
using Java.Lang;
using TaoLive.Contracts;
using TaoLive.Foundation;
using TaoLive.Playback;
using MediaItemLiveConfiguration = AndroidX.Media3.Common.MediaItem.LiveConfiguration;

namespace TaoLive.Kernel.Android;

/// <summary>
/// 安卓内核适配：Media3/ExoPlayer 实现（老板 2026-12-01 令「ExoPlayer 回归任发动机」）。
/// 本地 NuGet 缓存实有 Xamarin.AndroidX.Media3.* 1.11.1（此前「无货」系包名误记，正确包名 Xamarin.AndroidX.Media3.*）。
/// 新写不复用 vc183 内核代码（加速令「不要用代码」）；HEVC 走设备硬解（ExoPlayer 由 MediaCodec 选路），
/// 解码失败经 OnPlayerError 归因（解码类错误名归为解码能力问题，不与网络故障混报）。
/// 自定义请求头（Referer/UA）经 DefaultHttpDataSource.Factory 落地——MediaPlayer 的头通道缺口在此补齐。
/// 线程口径（真机 2026-12-01 实锤）：ExoPlayer 全部操作必须在创建线程（主 Looper）调用，
/// 会话层从后台线程进 LoadAsync——内核统一投递主线程执行，读数经主线程快照回传。
/// 对帧切换（老板 12-02 令「所有内部机制切换都按对帧口径」）：第二实例离屏解码到首帧
/// （解码器热、帧已到手）才激活换屏接棒——自动换备源与无感切回同走此路，不黑屏不转圈。
/// 引擎挂点（AI 版基线纠偏批 2026-12-03，老板令「拿历史版本去做」）：宿主注入 VideoSinkFactory 时，
/// 解码输出经引擎管线（AI 优化→音画质收尾→上屏）；工厂未注入/挂点失败/失活=直出，播放永不被引擎挡住。
/// </summary>
public sealed class ExoPlayerKernel : KernelBase, IPlayerKernel, IPlayerKernelExtensions, IPreloadCapableKernel, IPlaybackSpeedKernel, IDecoderCapacity, IVideoSinkDiagnostics
{
    private readonly Context _context;
    private readonly Handler _main = new Handler(Looper.MainLooper!);
    private IExoPlayer? _player;
    private readonly object _lock = new();
    private KernelState _state = KernelState.Idle;
    private BufferConfig _config = new();
    private Forwarder? _forwarder;
    private SegmentLoadForwarder? _segmentForwarder; // 取片监听桥随源装配（老板 2026-12-02 令「逐片爬升」），换源重建
    private readonly FrameTickForwarder _frameTickForwarder; // 帧脉冲桥随内核装配一次（vc189，老线 vc76 口径），Play 全程复用
    private DateTimeOffset _lastTickRaised; // 10Hz 节流账（渲染线程顺序回调，免锁）
    private IntPtr _surfaceHandle;
    private IReadOnlyDictionary<string, string>? _headers;
    private long _bufferedMsSnapshot; // 主线程快照：读数经主线程刷新，后台线程读缓存值
    private bool _hasReadingSnapshot = true; // 读数通道账（三备弱灌判定口径）：快照是否来自真实读数

    // 对帧切换预装载账（老板 12-02 令）：第二实例离屏解码，首帧到手才激活换屏
    private IExoPlayer? _prePlayer;
    private Forwarder? _preForwarder;
    private global::Android.Graphics.SurfaceTexture? _preTexture;
    private global::Android.Views.Surface? _preSurface;
    private TaskCompletionSource<bool>? _preReadyTcs;   // 预装载就绪账：首帧=true / 失败=false

    public ExoPlayerKernel(Context context)
    {
        _context = context;
        _frameTickForwarder = new FrameTickForwarder(this);
    }

    /// <summary>音轨诊断打点（老板 2026-12-03 23:3x 令「部分源出画不出音找软件自身问题」）：
    /// 轨道变化即上报音轨状态——声明了几路音轨、编码是什么、是否选中。归因口径：
    /// 声明 0 路=源本身无音轨；声明≥1 路但选中 0 路=本机解码器不支持（Media3 静默跳过不报错，
    /// 表现即出画不出音）；选中 1 路=软件侧正常，问题在源/网络。</summary>
    public event Action<string>? AudioTrackDiag;

    internal void RaiseAudioTrackDiag(string status)
    {
        try { AudioTrackDiag?.Invoke(status); } catch { /* 打点不致命 */ }
    }

    public override Task LoadCoreAsync(string url, IReadOnlyDictionary<string, string>? headers, CancellationToken ct)
    {
        _headers = headers;
        // 全程主线程：释放旧实例→建新实例→挂面→挂 MediaItem→Prepare（真机 IllegalStateException 修法）
        _main.Post(() =>
        {
            try
            {
                ReleasePreload();   // 换台/重装优先弃预装载：新装载取代在途切回，防双实例打架
                ReleasePlayer();
                var forwarder = new Forwarder(this);
                _forwarder = forwarder;

                var player = BuildConfiguredPlayer(headers);
                player.AddListener(forwarder);
                // 逐片爬升接线（老板 2026-12-02 令「每一次爬升先过智能判断闸」）：媒体块取完即上报端壳，
                // 端壳过闸尝试升一档（下一片生效）；清单/密钥等非媒体装载不上报
                _segmentForwarder = new SegmentLoadForwarder(this);
                player.AddAnalyticsListener(_segmentForwarder);
                // 帧脉冲接线（vc189，真机「出音不出画」根因）：视频帧真上屏才有节拍，
                // 遮罩撤牌/零帧守卫/帧活账全靠它——漏接则画面在播而遮罩永挂
                player.SetVideoFrameMetadataListener(_frameTickForwarder);
                if (_surfaceHandle != IntPtr.Zero)
                {
                    var surface = Java.Lang.Object.GetObject<global::Android.Views.Surface>(_surfaceHandle, JniHandleOwnership.DoNotTransfer);
                    // 引擎挂点（AI 版基线纠偏批）：工厂在班=解码输出经引擎管线；挂不上=直出，播放永不被引擎挡
                    try { if (surface is not null && !AttachViaEngine(player, surface)) player.SetVideoSurface(surface); }
                    catch { if (surface is not null) player.SetVideoSurface(surface); }
                }
                _player = player;

                // 码率上限跨实例重放（老板 12-03 令「静默重连从最低档重走升档」）：装载=重建播放器实例，
                // 端壳此前套的上限随旧实例丢失——这里把最近一次套用的上限重放到新实例，重连不裸奔
                ApplyMaxVideoBitrateCore(player, _appliedMaxBitrateBps);

                player.SetMediaItem(BuildMediaItem(url));
                player.Prepare();
                SetState(KernelState.Buffering);
            }
            catch (System.Exception ex)
            {
                SetState(KernelState.Error);
                RaiseError(Contracts.ErrorCode.Internal, $"ExoPlayer load failed: {ex.Message}");
            }
        });
        return Task.CompletedTask;
    }

    /// <summary>按当前配置建播放器实例（主实例/预装载第二实例共用一套口径）：
    /// 请求头通道+缓冲三档+内存软顶，与 LoadCoreAsync 原实现逐行同口径。</summary>
    private IExoPlayer BuildConfiguredPlayer(IReadOnlyDictionary<string, string>? headers)
    {
        // 步进式 setter（绑定空性标注下链式触发 CS8602，拆步落局部变量消除，同旧口径）
        var httpFactory = new DefaultHttpDataSource.Factory();
        httpFactory.SetAllowCrossProtocolRedirects(true);
        if (headers is not null)
        {
            if (headers.TryGetValue("User-Agent", out var ua) && !string.IsNullOrWhiteSpace(ua))
                httpFactory.SetUserAgent(ua);
            if (headers.TryGetValue("Referer", out var referer) && !string.IsNullOrWhiteSpace(referer))
                httpFactory.SetDefaultRequestProperties(new Dictionary<string, string> { ["Referer"] = referer });
        }

        var loadBuilder = new DefaultLoadControl.Builder();
        // 「不限制」档（老板 2026-12-02 定稿）：上限哨兵 0 → LoadControl 上限放开 int.MaxValue，
        // 另设内存软顶（约可用内存 1/4，setTargetBufferBytes）兜底防内存无界
        var maxBufferMs = _config.MaxBufferMs == 0
            ? int.MaxValue
            : (int)System.Math.Min(_config.MaxBufferMs, int.MaxValue);
        loadBuilder.SetBufferDurationsMs(
            /* minBufferMs */ (int)System.Math.Min(_config.OngoingWatermarkMs, int.MaxValue),
            /* maxBufferMs */ maxBufferMs,
            /* bufferForPlaybackMs */ (int)System.Math.Min(_config.StartPlaybackWatermarkMs, int.MaxValue),
            /* bufferForPlaybackAfterRebufferMs */ (int)System.Math.Min(_config.OngoingWatermarkMs, int.MaxValue));
        if (_config.MaxBufferMs == 0)
        {
            var am = (global::Android.App.ActivityManager?)_context.GetSystemService(global::Android.Content.Context.ActivityService);
            if (am is not null)
            {
                var mi = new global::Android.App.ActivityManager.MemoryInfo();
                am.GetMemoryInfo(mi);
                var softCapBytes = (int)System.Math.Min(mi.TotalMem / 4, int.MaxValue); // 内存软顶：约可用内存 1/4
                loadBuilder.SetTargetBufferBytes(softCapBytes);
            }
        }

        var builder = new ExoPlayerBuilder(_context);
        // 解码器回退兜底（老板 2026-12-03 23:3x 令「出画不出音找软件自身问题」）：
        // 设备有多个可用解码器时允许回退，减少硬解不支持导致的静默无声
        var renderers = new DefaultRenderersFactory(_context);
        renderers.SetEnableDecoderFallback(true);
        builder.SetRenderersFactory(renderers);
        builder.SetLoadControl(loadBuilder.Build()!);
        builder.SetMediaSourceFactory(new DefaultMediaSourceFactory(httpFactory));
        return builder.Build()!;
    }

    /// <summary>按流地址建 MediaItem（HLS 显式 MIME，旧线 vc183 纪律）：主装载/预装载共用。</summary>
    private static MediaItem BuildMediaItem(string url)
    {
        var mediaItemBuilder = new MediaItem.Builder();
        mediaItemBuilder.SetUri(url);
        mediaItemBuilder.SetLiveConfiguration(new MediaItemLiveConfiguration.Builder().Build());
        // HLS 显式 MIME（旧线 vc183 纪律）：清单地址以 .m3u8 结尾时不再依赖嗅探，
        // 避免 CDN 返回非典型 Content-Type 时误判容器格式
        if (url.EndsWith(".m3u8", System.StringComparison.OrdinalIgnoreCase))
            mediaItemBuilder.SetMimeType(MimeTypes.ApplicationM3u8);
        return mediaItemBuilder.Build() ?? throw new InvalidOperationException("MediaItem build returned null");
    }

    // ============ 对帧切换预装载（老板 12-02 令「所有内部机制切换都按对帧口径」） ============

    /// <summary>后台预装载：第二实例挂离屏解码面（SurfaceTexture）装载到首帧——解码器热、帧已到手，
    /// 不占真输出面、不向会话层报事件（Forwarder.IsPreload 改道）。返回 true=已取到画可激活。</summary>
    public Task<bool> PreloadAsync(string url, IReadOnlyDictionary<string, string>? headers, CancellationToken ct)
    {
        var tcs = new TaskCompletionSource<bool>(TaskCreationOptions.RunContinuationsAsynchronously);
        ct.Register(() => tcs.TrySetResult(false));
        _main.Post(() =>
        {
            try
            {
                ReleasePreload();   // 幂等：在途预装载先弃
                _preReadyTcs = tcs;
                var forwarder = new Forwarder(this) { IsPreload = true };
                _preForwarder = forwarder;

                var player = BuildConfiguredPlayer(headers);
                player.AddListener(forwarder);
                // 离屏解码面：帧渲染进 SurfaceTexture 证明「已取到画」，真输出面仍归主实例
                var texture = new global::Android.Graphics.SurfaceTexture(0);
                var surface = new global::Android.Views.Surface(texture);
                player.SetVideoSurface(surface);
                player.SetMediaItem(BuildMediaItem(url));
                player.Prepare();
                _prePlayer = player;
                _preTexture = texture;
                _preSurface = surface;
            }
            catch (System.Exception)
            {
                tcs.TrySetResult(false);   // 建实例失败：预装载不成立，交会话层降级
            }
        });
        return tcs.Task;
    }

    /// <summary>激活预装载实例（对帧换屏）：新实例接真输出面接棒，旧实例随后退——
    /// 解码器已热，画面无缝续上。无在途预装载返回 false。</summary>
    public Task<bool> ActivatePreloadedAsync(CancellationToken ct)
    {
        var tcs = new TaskCompletionSource<bool>(TaskCreationOptions.RunContinuationsAsynchronously);
        _main.Post(() =>
        {
            try
            {
                var pre = _prePlayer;
                if (pre is null) { tcs.TrySetResult(false); return; }
                // 旧实例先退场（摘面→释放，防旧实例错误沿进会话）；随后新实例接真面
                ReleasePlayer();
                if (_surfaceHandle != IntPtr.Zero)
                {
                    var surface = Java.Lang.Object.GetObject<global::Android.Views.Surface>(_surfaceHandle, JniHandleOwnership.DoNotTransfer);
                    // 引擎挂点（AI 版基线纠偏批）：换屏接棒同走引擎判断，挂不上=直出
                    try { if (surface is not null && !AttachViaEngine(pre, surface)) pre.SetVideoSurface(surface); }
                    catch { if (surface is not null) pre.SetVideoSurface(surface); }
                }
                pre.Play();
                _player = pre;
                _forwarder = _preForwarder;
                if (_preForwarder is { } f) f.IsPreload = false;   // 转正：事件恢复进会话
                _prePlayer = null;
                _preForwarder = null;
                _preReadyTcs = null;
                DisposePreSurface();
                SetState(KernelState.Playing);
                tcs.TrySetResult(true);
            }
            catch (System.Exception)
            {
                tcs.TrySetResult(false);
            }
        });
        return tcs.Task;
    }

    /// <summary>弃预装载：切回取消/超时/换台时释放第二实例，幂等无害。</summary>
    public Task DiscardPreloadedAsync()
    {
        _main.Post(() => { try { ReleasePreload(); } catch { } });
        return Task.CompletedTask;
    }

    /// <summary>变速追帧口（静默重连极致化批，老板 2026-12-03 拍板 C）：Media3 PlaybackParameters
    /// 落地，音调固定 1.0（时间拉伸不改音高，直播追帧不尖声）。无实例返回 false，会话层记账降级。</summary>
    public Task<bool> SetSpeedAsync(float speed, CancellationToken ct)
    {
        var tcs = new TaskCompletionSource<bool>(TaskCreationOptions.RunContinuationsAsynchronously);
        _main.Post(() =>
        {
            try
            {
                var p = _player;
                if (p is null) { tcs.TrySetResult(false); return; }
                p.PlaybackParameters = new PlaybackParameters(speed, 1.0f);
                tcs.TrySetResult(true);
            }
            catch { tcs.TrySetResult(false); }
        });
        return tcs.Task;
    }

    /// <summary>预装载首帧沿（Forwarder 改道入口）：帧已到手，就绪账置真。</summary>
    internal void OnPreloadFirstFrame() => _preReadyTcs?.TrySetResult(true);

    /// <summary>预装载失败沿（Forwarder 改道入口）：装载/解码失败，就绪账置假，会话层降级。</summary>
    internal void OnPreloadFailed() => _preReadyTcs?.TrySetResult(false);

    private void DisposePreSurface()
    {
        try { _preSurface?.Release(); } catch { }
        try { _preTexture?.Release(); } catch { }
        _preSurface = null;
        _preTexture = null;
    }

    /// <summary>释放预装载实例（幂等）：预装载期事件已改道，释放不进会话。</summary>
    private void ReleasePreload()
    {
        if (_prePlayer is null) return;
        try { _prePlayer.Release(); } catch { }
        _prePlayer = null;
        _preForwarder = null;
        _preReadyTcs = null;
        DisposePreSurface();
    }

    public override Task PlayAsync(CancellationToken ct)
    {
        _main.Post(() => { try { _player?.Play(); SetState(KernelState.Playing); } catch { } });
        return Task.CompletedTask;
    }

    public override Task PauseAsync(CancellationToken ct)
    {
        _main.Post(() => { try { _player?.Pause(); SetState(KernelState.Paused); } catch { } });
        return Task.CompletedTask;
    }

    public override Task StopAsync(CancellationToken ct)
    {
        _main.Post(() => { try { ReleasePlayer(); SetState(KernelState.Idle); } catch { } });
        return Task.CompletedTask;
    }

    public override Task<KernelState> GetStateAsync(CancellationToken ct) => Task.FromResult(_state);

    public override Task<BufferStats> GetBufferStatsAsync(CancellationToken ct)
    {
        // 老板令 12-02 21:52「读数要真的」：快照每次取数实时刷新，稳态播放不再冻结旧值。
        // Player 须主线程访问：派主线程同步刷新后回读快照（超时按旧快照走，不阻塞取数）。
        if (!ct.IsCancellationRequested)
        {
            var done = new TaskCompletionSource<bool>(TaskCreationOptions.RunContinuationsAsynchronously);
            _main.Post(() =>
            {
                try { RefreshBufferedSnapshot(); }
                catch { /* 刷新失败按旧快照走 */ }
                finally { done.TrySetResult(true); }
            });
            try { done.Task.Wait(TimeSpan.FromMilliseconds(50)); }
            catch { /* 等待失败按旧快照走 */ }
        }
        return Task.FromResult(SnapshotStats());
    }

    private BufferStats SnapshotStats() => new()
    {
        BufferedDurationMs = Volatile.Read(ref _bufferedMsSnapshot),
        BufferedBytes = 0, // Media3 不直接给字节数；抖动检测走毫秒水位
        ThroughputBytesPerSecond = -1,
        HasReading = Volatile.Read(ref _hasReadingSnapshot),   // 三备弱灌判定：未上报不判，上报真实 0 判
    };

    /// <summary>解码器并发上限（三备机型降级判据）：系统视频解码器 maxSupportedInstances 探得；
    /// 探不到按 3 兜底（方案档五.4 口径）。</summary>
    public int DecoderInstanceCap
    {
        get
        {
            try
            {
                var list = new global::Android.Media.MediaCodecList(global::Android.Media.MediaCodecListKind.RegularCodecs);
                int cap = 0;
                foreach (var info in list.GetCodecInfos() ?? Array.Empty<global::Android.Media.MediaCodecInfo>())
                {
                    if (info.IsEncoder) continue;
                    var types = info.GetSupportedTypes() ?? Array.Empty<string>();
                    var key = types.FirstOrDefault(t => string.Equals(t, "video/avc", StringComparison.OrdinalIgnoreCase))
                        ?? types.FirstOrDefault(t => string.Equals(t, "video/hevc", StringComparison.OrdinalIgnoreCase));
                    if (key is null) continue;
                    var c = info.GetCapabilitiesForType(key)?.MaxSupportedInstances ?? 0;
                    if (c > cap) cap = c;
                }
                return cap > 0 ? cap : 3;
            }
            catch { return 3; }   // 探不到按三备兜底，运行时创建失败再降级
        }
    }

    public Task SetBufferConfigAsync(BufferConfig config, CancellationToken ct)
    {
        _config = config; // 生效于下次 LoadCore 重建（LoadControl 不可热改，口径如实记账）
        return Task.CompletedTask;
    }

    public Task SetTrackAsync(TrackSelection selection, CancellationToken ct)
    {
        // 字幕/音轨选路真实现（老板 2026-12-02 令接线）：Media3 TrackSelectionParameters 落地；
        // 界面侧暂隐藏（多数直播源无可选轨），预留通道先接通
        _main.Post(() =>
        {
            try
            {
                if (_player is null) return;
                var p = _player.TrackSelectionParameters?.BuildUpon() ?? new TrackSelectionParameters.Builder();
                // 音轨/字幕偏好经参数面表达（Media3 无按 id 直选原语，走偏好通道）
                if (!string.IsNullOrEmpty(selection.AudioTrackId)) p.SetPreferredAudioLanguage(selection.AudioTrackId);
                if (!string.IsNullOrEmpty(selection.SubtitleTrackId)) p.SetPreferredTextLanguage(selection.SubtitleTrackId);
                _player.TrackSelectionParameters = p.Build();
            }
            catch { /* 选路失败不致命，保持原轨 */ }
        });
        return Task.CompletedTask;
    }

    /// <summary>码率上限落内核（老板 2026-12-02 令「按源设置」）：TrackSelectionParameters.setMaxVideoBitrate；
    /// null=回智能（清上限）。生效于下次轨道重选，装载后调用即全程有效。
    /// 上限同时记账（_appliedMaxBitrateBps），装载重建播放器实例时重放（老板 12-03 令）。</summary>
    public void ApplyMaxVideoBitrate(long? maxVideoBitrate)
    {
        _appliedMaxBitrateBps = maxVideoBitrate;   // 记账：跨播放器实例重建重放
        _main.Post(() =>
        {
            try
            {
                if (_player is null) return;
                ApplyMaxVideoBitrateCore(_player, maxVideoBitrate);
            }
            catch { /* 参数面失败保持原状 */ }
        });
    }

    private long? _appliedMaxBitrateBps;   // 最近一次套用的码率上限（跨实例重放账）

    private static void ApplyMaxVideoBitrateCore(IExoPlayer player, long? maxVideoBitrate)
    {
        var p = player.TrackSelectionParameters?.BuildUpon() ?? new TrackSelectionParameters.Builder();
        if (maxVideoBitrate is { } cap) p.SetMaxVideoBitrate((int)System.Math.Min(cap, int.MaxValue));
        else p.SetMaxVideoBitrate(int.MaxValue); // 智能=不设上限，降档逻辑交智能账
        player.TrackSelectionParameters = p.Build();
    }

    /// <summary>首帧兜底查询（老板 2026-12-02 令）：OnVideoSizeChanged 漏报时首帧沿直接读播放器宽高补报。</summary>
    internal void RaiseVideoSizeFallback()
    {
        try
        {
            var vs = _player?.VideoSize;
            if (vs is { } size && size.Width > 0 && size.Height > 0) RaiseVideoSize(size.Width, size.Height);
        }
        catch { /* 读不到即不报，端壳按 16:9 回落 */ }
    }

    /// <summary>接输出面：传入 Surface 句柄（壳层持有所有权，不转移）；起播前挂面，换台重挂不重建设置。</summary>
    public Task AttachSurfaceAsync(IntPtr surfaceHandle)
    {
        _surfaceHandle = surfaceHandle;
        _main.Post(() =>
        {
            try
            {
                if (_player is not null && surfaceHandle != IntPtr.Zero)
                {
                    var surface = Java.Lang.Object.GetObject<global::Android.Views.Surface>(surfaceHandle, JniHandleOwnership.DoNotTransfer);
                    // 引擎挂点（AI 版基线纠偏批）：引擎开=解码输出经引擎管线；关/挂不上=直出（现状口径）
                    if (surface is not null && !AttachViaEngine(_player, surface))
                        _player.SetVideoSurface(surface);
                }
            }
            catch { /* 挂面失败走错误沿自救 */ }
        });
        return Task.CompletedTask;
    }

    /// <summary>摘输出面：换源/换台/退出前必调，防黑屏花屏。重复 detach 无害。</summary>
    public Task DetachSurfaceAsync()
    {
        _surfaceHandle = IntPtr.Zero;
        _main.Post(() =>
        {
            try { _engineSink?.SetOutputSurface(null); } catch { } // 引擎挂点：暂停输出保留最后帧（不拆挂点待复挂）
            try { _player?.ClearVideoSurface(); } catch { }
        });
        return Task.CompletedTask;
    }

    private void SetState(KernelState s) => _state = s;

    private void ReleasePlayer()
    {
        if (_player is null) return;
        RetireEngineSink(); // 引擎挂点（AI 版基线纠偏批）：停机拆挂点（GL 线程退场），下次挂面按新面重建
        try { _player.ClearVideoFrameMetadataListener(null); } catch { }
        try { _player.ClearVideoSurface(); } catch { }
        try { _player.Release(); } catch { }
        _player = null;
        _forwarder = null;
    }

    // —— 引擎挂点（AI 版基线纠偏批 2026-12-03，老板令「拿历史版本去做」）———————————————————
    // 管线次序（老板 2026-12-03 拍板）：解码 → AI 优化（引擎内）→ 音画质引擎收尾 → 上屏；
    // 引擎开=解码器配引擎中间面（不允许直出必须走引擎）；引擎/AI 任何异常只跳站，
    // 帧照常走完管线，播放永不被挡（稳定性红线）。自旧仓 ExoPlayerPlayer 同口径移植。

    /// <summary>视频挂点工厂（宿主注入；null=引擎关=直出，现状口径）。工厂返回 null 或抛异常=直出，播放永不被引擎挡住。</summary>
    public static Func<global::Android.Views.Surface, IEngineVideoSink?>? VideoSinkFactory { get; set; }

    /// <summary>挂点心跳失明阈值（毫秒）：渲染线程活着每轮 ≤100ms 必刷心跳；超此值=线程挂起，摘引擎回直出（R1）。</summary>
    private const long EngineSinkStaleMs = 5000;

    /// <summary>挂点探针轮询节拍（毫秒），与失明阈值同量级。</summary>
    private const long EngineProbeIntervalMs = 5000;

    private IEngineVideoSink? _engineSink;   // 引擎挂点：开=解码输出经引擎管线
    private global::Android.Views.Surface? _engineSinkTarget; // 挂点当前目标面（同面复用，避免换台反复拆建 GL 管线）
    private bool _engineProbeScheduled;      // 探针在班账（自终止轮询）

    /// <summary>经引擎挂解码输出：成功=true（解码器配引擎中间面）；false=直出。任何异常只落台账不外抛。</summary>
    private bool AttachViaEngine(IExoPlayer player, global::Android.Views.Surface target)
    {
        var factory = VideoSinkFactory;
        if (factory is null) return false;
        try
        {
            if (_engineSink is { } existing)
            {
                bool sameFace = _engineSinkTarget is not null && target.Equals(_engineSinkTarget);
                bool alive = !existing.IsFailed && existing.HeartbeatAgeMs <= EngineSinkStaleMs;
                if (sameFace && alive)
                {
                    player.SetVideoSurface(existing.InputSurface);
                    return true;
                }
                RetireEngineSink(); // 失活/换面：旧挂点退场，按新面重建
            }
            var created = factory(target);
            if (created is null) return false; // 引擎判直出（关/直出档/创建失败），现状口径
            _engineSink = created;
            _engineSinkTarget = target;
            player.SetVideoSurface(created.InputSurface);
            EnsureEngineProbe(); // 挂点在班即起探针（B15/R1：失活或心跳超时摘引擎回直出）
            return true;
        }
        catch (System.Exception ex)
        {
            RetireEngineSink();
            global::Android.Util.Log.Info("TaoLive", $"[引擎挂点] 挂接失败降级直出：{ex.Message}");
            return false;
        }
    }

    /// <summary>摘引擎挂点回直出：挂点自释放（GL 线程退场，后台线程做防主线程卡顿），解码器输出面由调用方重配。重复调无害。</summary>
    private void RetireEngineSink()
    {
        if (_engineSink is not { } sink) return;
        _engineSink = null;
        _engineSinkTarget = null;
        var retire = new System.Threading.Thread(() => { try { sink.Dispose(); } catch { /* 退场竞态无害 */ } })
            { IsBackground = true, Name = "EngineSinkRetire" };
        retire.Start();
    }

    /// <summary>探针排班：自终止轮询——挂点在班续探，摘完（直出态）即停，下次挂点重挂时再起。</summary>
    private void EnsureEngineProbe()
    {
        if (_engineProbeScheduled) return;
        _engineProbeScheduled = true;
        _main.PostDelayed(() =>
        {
            _engineProbeScheduled = false;
            if (_engineSink is null) return; // 直出态不续探
            try
            {
                if (_engineSink is { } sink && (sink.IsFailed || sink.HeartbeatAgeMs > EngineSinkStaleMs))
                {
                    RetireEngineSink();
                    global::Android.Util.Log.Info("TaoLive", "[引擎挂点] 探针判失活，摘引擎回直出（B15/R1）");
                    RaiseVideoSinkUnhealthy("engine sink stale or failed");
                    if (_surfaceHandle != IntPtr.Zero) _ = AttachSurfaceAsync(_surfaceHandle); // 重挂：探针再判，工厂不可用即直出
                    return;
                }
            }
            catch { /* 探针异常不致命，下轮再判 */ }
            EnsureEngineProbe();
        }, EngineProbeIntervalMs);
    }

    /// <summary>分诊口（IVideoSinkDiagnostics）：零帧守卫摘引擎回直出（vc172 水位闸口径）——
    /// 有货零帧时端壳调此口摘挂点，帧恢复沿一到重挂。重复调无害。</summary>
    public void DetachVideoSink()
    {
        _main.Post(() =>
        {
            if (_engineSink is not { } sink) return;
            RetireEngineSink();
            global::Android.Util.Log.Info("TaoLive", "[引擎挂点] 分诊口摘引擎回直出（vc172 水位闸）");
            if (_surfaceHandle != IntPtr.Zero && _player is not null)
            {
                try
                {
                    var surface = Java.Lang.Object.GetObject<global::Android.Views.Surface>(_surfaceHandle, JniHandleOwnership.DoNotTransfer);
                    if (surface is not null) _player.SetVideoSurface(surface); // 直出重挂真面
                }
                catch { /* 挂面失败走错误沿自救 */ }
            }
        });
    }

    /// <summary>分诊事件（IVideoSinkDiagnostics）：挂点失活沿，端壳据此对账。</summary>
    public event EventHandler<string>? VideoSinkUnhealthy;

    private void RaiseVideoSinkUnhealthy(string reason)
    {
        try { VideoSinkUnhealthy?.Invoke(this, reason); } catch { /* 分诊订阅方异常不外溢 */ }
    }

    private float? _srcFrameRate; // 源帧率账（画质读数取数口，老板 12-04 令）：逐帧回调格式参数带出，AI 加工前的解码器值

    /// <summary>源帧率读数（画质显示用）：逐帧回调格式参数，未探得 null。</summary>
    public float? SrcFrameRate => _srcFrameRate;

    /// <summary>帧回调上报（vc189 接线，老线 vc76 口径 10Hz 节流）：渲染线程高频回调按 100ms 拍合并；
    /// 内核已释放（_player 为空）后的在途回调即弃。帧率先记账再节流（每帧都更新，不受拍限制）。</summary>
    internal void HandleFrameAboutToBeRendered(float? frameRate)
    {
        if (frameRate is { } fr && fr > 0) _srcFrameRate = fr;
        if (_player is null) return;
        var now = DateTimeOffset.UtcNow;
        if (_lastTickRaised != default && now - _lastTickRaised < TimeSpan.FromMilliseconds(100)) return;
        _lastTickRaised = now;
        RaiseFrameTick(now);
    }

    /// <summary>播放点之后的存货毫秒（主线程刷新快照）：未就绪/位置异常按 0=无读数，防误判趋势。
    /// 三备弱灌判定口径：无读数（player 空/TIME_UNSET/异常）置 HasReading=false，与上报真实 0 区分。</summary>
    private void RefreshBufferedSnapshot()
    {
        try
        {
            if (_player is null)
            {
                Volatile.Write(ref _bufferedMsSnapshot, 0L);
                Volatile.Write(ref _hasReadingSnapshot, false);
                return;
            }
            long buffered = _player.BufferedPosition;
            long position = _player.CurrentPosition;
            if (buffered < 0 || position < 0)
            {
                Volatile.Write(ref _bufferedMsSnapshot, 0L);
                Volatile.Write(ref _hasReadingSnapshot, false);   // TIME_UNSET=未就绪：无读数
                return;
            }
            Volatile.Write(ref _bufferedMsSnapshot, System.Math.Max(0, buffered - position));
            Volatile.Write(ref _hasReadingSnapshot, true);
        }
        catch
        {
            Volatile.Write(ref _bufferedMsSnapshot, 0L);   // 内核已释放等边界：按无读数
            Volatile.Write(ref _hasReadingSnapshot, false);
        }
    }

    /// <summary>内核事件桥：Media3 Player.Listener 绑定接口（全默认方法，只重写契约需要的回调）。
    /// 回调在主线程到达；OnPlaybackStateChanged 映射 Buffering/Ready/Ended 三态；OnRenderedFirstFrame=出画量点；
    /// OnPlayerError 归因（错误名含解码类字样归为解码能力问题，HEVC 场景不与网络故障混报）。
    /// IsPreload=预装载实例桥：首帧/错误改道预装载账，不进会话（激活时转正恢复直通）。</summary>
    private sealed class Forwarder : Java.Lang.Object, IPlayerListener
    {
        private readonly ExoPlayerKernel _owner;
        public bool IsPreload;   // 预装载期改道账：首帧→OnPreloadFirstFrame，错误→OnPreloadFailed
        public Forwarder(ExoPlayerKernel owner) => _owner = owner;

        public void OnPlaybackStateChanged(int playbackState)
        {
            if (IsPreload) return;   // 预装载期状态不进会话：主实例状态机不受第二实例扰动
            _owner.RefreshBufferedSnapshot();
            switch (playbackState)
            {
                case BasePlayer.InterfaceConsts.StateBuffering:
                    _owner.SetState(KernelState.Buffering);
                    _owner.RaiseBuffering(new BufferStats { BufferedDurationMs = Volatile.Read(ref _owner._bufferedMsSnapshot) }, true);
                    break;
                case BasePlayer.InterfaceConsts.StateReady:
                    _owner.SetState(KernelState.Playing);
                    _owner.RaiseBuffering(new BufferStats { BufferedDurationMs = Volatile.Read(ref _owner._bufferedMsSnapshot) }, false);
                    break;
                case BasePlayer.InterfaceConsts.StateEnded:
                    _owner.SetState(KernelState.Ended);
                    // 直播流 Ended 视为断流信号，交会话层自救
                    _owner.RaiseError(Contracts.ErrorCode.Internal, "live stream ended unexpectedly");
                    break;
            }
        }

        public void OnRenderedFirstFrame()
        {
            if (IsPreload) { _owner.OnPreloadFirstFrame(); return; }   // 预装载首帧=就绪信号，不进出画账
            _owner.RaiseFirstFrame();
            _owner.RaiseVideoSizeFallback(); // 首帧兜底查询（老板 2026-12-02 令）：防 OnVideoSizeChanged 漏报
        }

        /// <summary>视频真实宽高回调（老板 2026-12-02 令接线）：Media3 探得流宽高即上报端壳。</summary>
        public void OnVideoSizeChanged(VideoSize? videoSize)
        {
            if (IsPreload) return;
            if (videoSize is null) return;
            var w = videoSize.Width;
            var h = videoSize.Height;
            if (w > 0 && h > 0) _owner.RaiseVideoSize(w, h);
        }

        /// <summary>音轨诊断（老板 2026-12-03 23:3x 令）：轨道变化即盘点音轨声明/选中状态，
        /// 出画不出音时按此归因（源无音轨 / 本机解码器不支持 / 软件侧正常）。</summary>
        public void OnTracksChanged(Tracks? tracks)
        {
            if (IsPreload || tracks is null) return;
            try
            {
                int declared = 0, selected = 0;
                string codecs = "";
                var groups = tracks.Groups;
                if (groups is null) return;
                for (int g = 0; g < groups.Size(); g++)
                {
                    var group = (Tracks.Group)groups.Get(g)!;
                    if (group.Type != C.TrackTypeAudio) continue;
                    declared++;
                    bool sel = false;
                    for (int t = 0; t < group.Length; t++)
                        if (group.IsTrackSelected(t)) sel = true;
                    if (sel) selected++;
                    var fmt = group.Length > 0 ? group.GetTrackFormat(0) : null;
                    string mime = fmt?.SampleMimeType ?? "?";
                    string label = fmt?.Label ?? fmt?.Language ?? "";
                    codecs += $" [{mime}{(string.IsNullOrEmpty(label) ? "" : "|" + label)}{(sel ? "|选中" : "|未选")}]";
                }
                string verdict = declared == 0
                    ? "源无音轨"
                    : selected == 0
                        ? "音轨未选中（疑本机解码器不支持，Media3 静默跳过）"
                        : "音轨正常选中";
                _owner.RaiseAudioTrackDiag($"音轨盘点: 声明{declared}路 选中{selected}路 {verdict}{codecs}");
            }
            catch { /* 打点不致命 */ }
        }

        public void OnPlayerError(PlaybackException? error)
        {
            var code = error?.ErrorCodeName ?? "UNKNOWN";
            // 解码类错误归因：错误名含解码字样归为解码能力问题（HEVC 场景），不与网络故障混报
            bool decoderIssue = code.Contains("DECODING", StringComparison.OrdinalIgnoreCase)
                || code.Contains("CODEC", StringComparison.OrdinalIgnoreCase);
            if (IsPreload) { _owner.OnPreloadFailed(); return; }   // 预装载失败只记账，不进会话自救
            _owner.SetState(KernelState.Error);
            _owner.RaiseError(Contracts.ErrorCode.Internal, $"ExoPlayer error: {code}", decoderIssue);
        }
    }

    /// <summary>帧元数据监听桥（vc189 接线，老线同款）：Media3 渲染线程回调 → 帧脉冲。</summary>
    private sealed class FrameTickForwarder : Java.Lang.Object, AndroidX.Media3.ExoPlayer.Video.IVideoFrameMetadataListener
    {
        private readonly ExoPlayerKernel _owner;
        public FrameTickForwarder(ExoPlayerKernel owner) : base() => _owner = owner;

        public void OnVideoFrameAboutToBeRendered(long presentationTimeUs, long eventTimeMs,
            AndroidX.Media3.Common.Format? format, global::Android.Media.MediaFormat? mediaFormat)
            => _owner.HandleFrameAboutToBeRendered(format?.FrameRate is { } fr && fr > 0 ? fr : null);
    }

    /// <summary>取片监听桥（老板 2026-12-02 令「逐片爬升」）：媒体块（DATA_TYPE_MEDIA）装载完成即上报，
    /// 清单/密钥等非媒体装载不掺和。回调在主线程到达。</summary>
    private sealed class SegmentLoadForwarder : Java.Lang.Object, IAnalyticsListener
    {
        private readonly ExoPlayerKernel _owner;
        public SegmentLoadForwarder(ExoPlayerKernel owner) => _owner = owner;

        public void OnLoadCompleted(AnalyticsListenerEventTime? eventTime, LoadEventInfo? loadEventInfo, MediaLoadData? mediaLoadData)
        {
            if (mediaLoadData is null || mediaLoadData.DataType != C.DataTypeMedia) return;
            _owner.RaiseSegmentLoaded();
        }
    }
}
