using Android.Content;
using Android.Runtime;
using Android.Views;
using AndroidX.Media3.Common;
using AndroidX.Media3.DataSource;
using AndroidX.Media3.ExoPlayer;
using AndroidX.Media3.ExoPlayer.Source;
using Java.Lang;
using TaoLive.Contracts;
using TaoLive.Playback;
using MediaItemLiveConfiguration = AndroidX.Media3.Common.MediaItem.LiveConfiguration;

namespace TaoLive.Kernel.Android;

/// <summary>
/// 安卓内核适配：Media3/ExoPlayer 实现（老板 2026-12-01 令「ExoPlayer 回归任发动机」）。
/// 本地 NuGet 缓存实有 Xamarin.AndroidX.Media3.* 1.11.1（此前「无货」系包名误记，正确包名 Xamarin.AndroidX.Media3.*）。
/// 新写不复用 vc183 内核代码（加速令「不要用代码」）；HEVC 走设备硬解（ExoPlayer 由 MediaCodec 选路），
/// 解码失败经 OnPlayerError 归因（解码类错误名归为解码能力问题，不与网络故障混报）。
/// 自定义请求头（Referer/UA）经 DefaultHttpDataSource.Factory 落地——MediaPlayer 的头通道缺口在此补齐。
/// </summary>
public sealed class ExoPlayerKernel : KernelBase, IPlayerKernel, IPlayerKernelExtensions
{
    private readonly Context _context;
    private IExoPlayer? _player;
    private readonly object _lock = new();
    private KernelState _state = KernelState.Idle;
    private BufferConfig _config = new();
    private Forwarder? _forwarder;
    private IntPtr _surfaceHandle;
    private IReadOnlyDictionary<string, string>? _headers;

    public ExoPlayerKernel(Context context) => _context = context;

    public override Task LoadCoreAsync(string url, IReadOnlyDictionary<string, string>? headers, CancellationToken ct)
    {
        lock (_lock)
        {
            ReleasePlayer();
            _headers = headers;
            var forwarder = new Forwarder(this);
            _forwarder = forwarder;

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

            // 步进式 builder（消 CS8602 可空链，同旧口径）：绑定 fluent 链挂在可空返回上会报空解引用
            var loadBuilder = new DefaultLoadControl.Builder();
            loadBuilder.SetBufferDurationsMs(
                /* minBufferMs */ (int)System.Math.Min(_config.OngoingWatermarkMs, int.MaxValue),
                /* maxBufferMs */ (int)System.Math.Min(_config.MaxBufferMs, int.MaxValue),
                /* bufferForPlaybackMs */ (int)System.Math.Min(_config.StartPlaybackWatermarkMs, int.MaxValue),
                /* bufferForPlaybackAfterRebufferMs */ (int)System.Math.Min(_config.OngoingWatermarkMs, int.MaxValue));

            var builder = new ExoPlayerBuilder(_context);
            builder.SetLoadControl(loadBuilder.Build()!);
            builder.SetMediaSourceFactory(new DefaultMediaSourceFactory(httpFactory));
            var player = builder.Build()!;
            player.AddListener(forwarder);
            if (_surfaceHandle != IntPtr.Zero)
            {
                var surface = Java.Lang.Object.GetObject<global::Android.Views.Surface>(_surfaceHandle, JniHandleOwnership.DoNotTransfer);
                try { if (surface is not null) player.SetVideoSurface(surface); } catch { }
            }
            _player = player;

            var mediaItemBuilder = new MediaItem.Builder();
            mediaItemBuilder.SetUri(url);
            mediaItemBuilder.SetLiveConfiguration(new MediaItemLiveConfiguration.Builder().Build());
            var item = mediaItemBuilder.Build() ?? throw new InvalidOperationException("MediaItem build returned null");
            player.SetMediaItem(item);
            player.Prepare();
            SetState(KernelState.Buffering);
        }
        return Task.CompletedTask;
    }

    public override Task PlayAsync(CancellationToken ct)
    {
        lock (_lock) { _player?.Play(); SetState(KernelState.Playing); }
        return Task.CompletedTask;
    }

    public override Task PauseAsync(CancellationToken ct)
    {
        lock (_lock) { _player?.Pause(); SetState(KernelState.Paused); }
        return Task.CompletedTask;
    }

    public override Task StopAsync(CancellationToken ct)
    {
        lock (_lock) { ReleasePlayer(); SetState(KernelState.Idle); }
        return Task.CompletedTask;
    }

    public override Task<KernelState> GetStateAsync(CancellationToken ct) => Task.FromResult(_state);

    public override Task<BufferStats> GetBufferStatsAsync(CancellationToken ct)
        => Task.FromResult(new BufferStats
        {
            BufferedDurationMs = BufferedMsSnapshot(),
            BufferedBytes = 0, // Media3 不直接给字节数；抖动检测走毫秒水位
            ThroughputBytesPerSecond = -1,
        });

    public Task SetBufferConfigAsync(BufferConfig config, CancellationToken ct)
    {
        _config = config; // 生效于下次 LoadCore 重建（LoadControl 不可热改，口径如实记账）
        return Task.CompletedTask;
    }

    public Task SetTrackAsync(TrackSelection selection, CancellationToken ct) => Task.CompletedTask;

    /// <summary>接输出面：传入 Surface 句柄（壳层持有所有权，不转移）；起播前挂面，换台重挂不重建设置。</summary>
    public Task AttachSurfaceAsync(IntPtr surfaceHandle)
    {
        _surfaceHandle = surfaceHandle;
        lock (_lock)
        {
            if (_player is not null && surfaceHandle != IntPtr.Zero)
            {
                var surface = Java.Lang.Object.GetObject<global::Android.Views.Surface>(surfaceHandle, JniHandleOwnership.DoNotTransfer);
                try { if (surface is not null) _player.SetVideoSurface(surface); }
                catch { /* 挂面失败走错误沿自救 */ }
            }
        }
        return Task.CompletedTask;
    }

    /// <summary>摘输出面：换源/换台/退出前必调，防黑屏花屏。重复 detach 无害。</summary>
    public Task DetachSurfaceAsync()
    {
        _surfaceHandle = IntPtr.Zero;
        lock (_lock) { try { _player?.ClearVideoSurface(); } catch { } }
        return Task.CompletedTask;
    }

    private void SetState(KernelState s) => _state = s;

    private void ReleasePlayer()
    {
        if (_player is null) return;
        try { _player.ClearVideoSurface(); } catch { }
        try { _player.Release(); } catch { }
        _player = null;
        _forwarder = null;
    }

    /// <summary>播放点之后的存货毫秒（内核窗实读）：未就绪/位置异常按 0=无读数，防误判趋势。</summary>
    private long BufferedMsSnapshot()
    {
        try
        {
            lock (_lock)
            {
                if (_player is null) return 0;
                long buffered = _player.BufferedPosition;
                long position = _player.CurrentPosition;
                if (buffered < 0 || position < 0) return 0; // TIME_UNSET=未就绪：按无读数
                return System.Math.Max(0, buffered - position);
            }
        }
        catch { return 0; } // 内核已释放等边界：按无读数，交既有卡流自救路径兜底
    }

    /// <summary>内核事件桥：Media3 Player.Listener 绑定接口（全默认方法，只重写契约需要的回调）。
    /// OnPlaybackStateChanged 映射 Buffering/Ready/Ended 三态；OnRenderedFirstFrame=出画量点；
    /// OnPlayerError 归因（错误名含解码类字样归为解码能力问题，HEVC 场景不与网络故障混报）。</summary>
    private sealed class Forwarder : Java.Lang.Object, IPlayerListener
    {
        private readonly ExoPlayerKernel _owner;
        public Forwarder(ExoPlayerKernel owner) => _owner = owner;

        public void OnPlaybackStateChanged(int playbackState)
        {
            switch (playbackState)
            {
                case BasePlayer.InterfaceConsts.StateBuffering:
                    _owner.SetState(KernelState.Buffering);
                    _owner.RaiseBuffering(new BufferStats { BufferedDurationMs = _owner.BufferedMsSnapshot() }, true);
                    break;
                case BasePlayer.InterfaceConsts.StateReady:
                    _owner.SetState(KernelState.Playing);
                    _owner.RaiseBuffering(new BufferStats { BufferedDurationMs = _owner.BufferedMsSnapshot() }, false);
                    break;
                case BasePlayer.InterfaceConsts.StateEnded:
                    _owner.SetState(KernelState.Ended);
                    // 直播流 Ended 视为断流信号，交会话层自救
                    _owner.RaiseError(Contracts.ErrorCode.Internal, "live stream ended unexpectedly");
                    break;
            }
        }

        public void OnRenderedFirstFrame() => _owner.RaiseFirstFrame();

        public void OnPlayerError(PlaybackException? error)
        {
            var code = error?.ErrorCodeName ?? "UNKNOWN";
            // 解码类错误归因：错误名含解码字样归为解码能力问题（HEVC 场景），不与网络故障混报
            bool decoderIssue = code.Contains("DECODING", StringComparison.OrdinalIgnoreCase)
                || code.Contains("CODEC", StringComparison.OrdinalIgnoreCase);
            _owner.SetState(KernelState.Error);
            _owner.RaiseError(Contracts.ErrorCode.Internal, $"ExoPlayer error: {code}", decoderIssue);
        }
    }
}
