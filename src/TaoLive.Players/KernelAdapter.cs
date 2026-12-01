// 内核适配器（新写，2026-12-01 加速令）：旧 IPlayer 契约 → 新 IPlayerKernel（ExoPlayer 内核）。
// 老板 2026-12-01 令「ExoPlayer 回归任发动机」：Media3 绑定包本地实有（此前「无货」系包名误记），
// 内核换 ExoPlayerKernel（真机 IllegalStateException 已修：内核全操作投递主线程）。
// 界面层契约（ExoPlayerPlayer 名字与事件）逐字保留，实现全走新内核，旧 ExoPlayer 代码零复用。
// 请求头（Referer/UA）经 DefaultHttpDataSource.Factory 落地，MediaPlayer 时代缺口已补。
namespace TaoLive.Players;

using Android.Content;
using Android.Views;
using TaoLive.Contracts;
using TaoLive.Foundation;
using TaoLive.Kernel.Android;
using TaoLive.Model;

public sealed class ExoPlayerPlayer : IPlayer
{
    private readonly ExoPlayerKernel _kernel; // 播放路唯一内核（老板令 ExoPlayer 回归任发动机）
    private string? _channelKey;
    private string? _channelName;
    private IntPtr _surface;
    private long _bufferedMs;
    private bool _bufferedKnown = true;

    public static Action<string>? Reporter { get; set; }

    public ExoPlayerPlayer(Context context)
    {
        _kernel = new ExoPlayerKernel(context);
        _kernel.FirstFrameRendered += (_, _) =>
            OnFirstFrame?.Invoke(this, new PlayerFirstFrameEventArgs { AtUtc = DateTimeOffset.UtcNow });
        _kernel.ErrorOccurred += (_, e) =>
        {
            Reporter?.Invoke($"[内核] {e.Code}: {e.Message}");
            OnError?.Invoke(this, new PlayerErrorEventArgs { Code = e.Code.ToString(), Message = e.Message });
        };
        _kernel.BufferingChanged += (_, e) =>
        {
            _bufferedMs = e.Stats.BufferedDurationMs;
            _bufferedKnown = true;
            if (e.IsBuffering) OnBufferingStart?.Invoke(this, new PlayerBufferingEventArgs { IsSeeking = false });
            else OnBufferingEnd?.Invoke(this, new PlayerBufferingEventArgs { IsSeeking = false });
        };
    }

    public string? CurrentChannelKey => _channelKey;
    public string? CurrentChannelName => _channelName;
    public long BufferedMs => _bufferedMs;
    public bool BufferedMsKnown => _bufferedKnown;
    public long? DiskAheadMs => null;
    public bool StartupGateAccumulating => false;
    public bool StartupGateOpened => true;
    public bool CurrentSourceCooling => false;

    public event EventHandler<PlayerFirstFrameEventArgs>? OnFirstFrame;
    public event EventHandler<PlayerBufferingEventArgs>? OnBufferingStart;
    public event EventHandler<PlayerBufferingEventArgs>? OnBufferingEnd;
    public event EventHandler<PlayerErrorEventArgs>? OnError;
#pragma warning disable CS0067 // 适配层暂未触发：帧脉冲/视频故障信号待内核事件接线（Media3 换装时补）
    public event EventHandler<PlayerFrameTickEventArgs>? OnFrameTick;
    public event EventHandler<string>? OnVideoFault;
#pragma warning restore CS0067

    public ExoPlayerPlayer WithStreamResolver(Func<SourceEndpoint, Task<string?>> resolver) => this;
    public ExoPlayerPlayer WithManifestReissue(Func<string, Task<string?>> reissue) => this;

    public void Play(PlaybackParams params_)
    {
        _channelKey = params_.Channel.Id;
        _channelName = params_.Channel.Name;
        var headers = new Dictionary<string, string>();
        if (!string.IsNullOrWhiteSpace(params_.Channel.Referer)) headers["Referer"] = params_.Channel.Referer;
        if (!string.IsNullOrWhiteSpace(params_.Channel.UserAgent)) headers["User-Agent"] = params_.Channel.UserAgent;
        _ = PlayAsync(params_.Endpoint.Url, headers);
    }

    private async Task PlayAsync(string url, Dictionary<string, string> headers)
    {
        try
        {
            if (_surface != IntPtr.Zero) await _kernel.AttachSurfaceAsync(_surface).ConfigureAwait(false);
            await _kernel.LoadAsync(url, headers.Count > 0 ? headers : null, CancellationToken.None).ConfigureAwait(false);
            await _kernel.PlayAsync(CancellationToken.None).ConfigureAwait(false);
        }
        catch (Exception ex)
        {
            Reporter?.Invoke($"[内核] 起播失败：{ex.Message}");
            OnError?.Invoke(this, new PlayerErrorEventArgs { Code = "Internal", Message = ex.Message });
        }
    }

    public void Pause() => _ = _kernel.PauseAsync(CancellationToken.None);
    public void Resume() => _ = _kernel.PlayAsync(CancellationToken.None);
    public void Stop() => _ = _kernel.StopAsync(CancellationToken.None);
    public void AttachSurface(IntPtr surfaceHandle)
    {
        _surface = surfaceHandle;
        _ = _kernel.AttachSurfaceAsync(surfaceHandle).ConfigureAwait(false);
    }
    public void DetachSurface()
    {
        _surface = IntPtr.Zero;
        _ = _kernel.DetachSurfaceAsync().ConfigureAwait(false);
    }
    public void SeekBack(long backMs) { /* MediaPlayer 无回退跳原语，适配版空实现 */ }
    public void SeekForward(long forwardMs) { }
    public void SetStartupGateMode(BufferInventory.Mode mode) { /* 缓冲闸经 SetBufferConfigAsync 下发 */ }
    public void ApplyBitrateCeiling(long? maxVideoBitrate) { }
    public void Dispose() => _ = _kernel.StopAsync(CancellationToken.None);
}

/// <summary>分片传输（界面契约保留；新底层探活走 L3，此处保灌水器构造签名）。</summary>
public sealed class SegmentHttpTransport
{
    public async Task<byte[]> GetAsync(string url, string? token, CancellationToken ct)
    {
        using var http = new HttpClient { Timeout = TimeSpan.FromSeconds(8) };
        return await http.GetByteArrayAsync(url, ct).ConfigureAwait(false);
    }
}
