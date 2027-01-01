using Android.Content;
using Android.Media;
using Android.Runtime;
using Android.Views;
using TaoLive.Contracts;
using TaoLive.Kernel.Self.Decoding;
using TaoLive.Kernel.Self.Playback;
using TaoLive.Kernel.Self.Streaming;
using TaoLive.Playback;

// ErrorCode 消歧（Android.Media 也有同名枚举）：本文件语义全走契约层错误码
using ErrorCode = TaoLive.Contracts.ErrorCode;

namespace TaoLive.Kernel.Android;

/// <summary>
/// 自研内核安卓适配器（老板 2027-01-01 令「接线啊 不接线怎么验证」）：手机壳播放路唯一内核。
/// 链路=HttpStreamSource（拉流/自定义头）→ HlsLiveLoader（直播窗口推进/刷新节奏）→ TsDemuxer（引擎内）
/// → LiveKernelEngine（统一闸/音画同步/迟帧丢弃，机制账全在引擎）→ MediaCodecDecodeBackend（硬解出画）
/// → AudioTrack（音频出口）。旧 ExoPlayer/Media3 依赖全摘除（老板令「旧内核去掉」）。
/// 壳层接线面（静态出口/事件/属性）与旧内核同名同形，壳层零改动换发动机。
/// 分辨率全档位口径（老板 2027-01-01 令）：320p~8K 按流实际尺寸参数化支持，不设档位上限。
/// 能力接口按自研内核现状落：寻位/变速/帧账/解码并发在班；预装载/指纹/码率台阶缺位，
/// 会话层按契约降级路径走（不挡播放）。
/// </summary>
public sealed class SelfKernel : KernelBase, IPlayerKernelExtensions, IPlaybackSpeedKernel,
    IPositionSeekKernel, IDecoderCapacity, ISourceLadderKernel, IFrameAccountKernel, IDisposable
{
    // —— 静态出口（壳层接线面，与旧内核同名同形）—————————————————————
    public static Action<string>? TraceSink { get; set; }
    public static Action<string>? DiagSink { get; set; }
    public static Action<long>? BufferLevelSink { get; set; }
    public static Action<int>? SourceColorTransferSink { get; set; }
    public static Action<int>? SourceColorSpaceSink { get; set; }
    public static Func<Surface, IEngineVideoSink?>? VideoSinkFactory { get; set; }
    public static Func<bool>? AudioGateQuery { get; set; }
    public static bool FrameRateMatchEnabled { get; set; }

    /// <summary>音轨诊断打点（壳层落日志）：自研内核按流声明/解码实况打点。</summary>
    public event Action<string>? AudioTrackDiag
    {
        add { }
        remove { }
    }

    // —— 壳层读数（自研内核现状：无码率台阶账/插帧账，读数走壳层兜底口径） ——
    public long[]? SourceVideoBitrates => null;
    public float MeasuredContentRate => 0f;
    public float SrcFrameRate => 0f;
    public bool? VideoDecoderIsSoftware => null;
    public int DecoderInstanceCap => 3;

    /// <summary>累计出帧数（IFrameAccountKernel）：引擎全量出帧账直读。</summary>
    public long RenderedFrames => _engine?.RenderedFrames ?? 0;

    public void ApplyMaxVideoBitrate(long? maxVideoBitrate)
    {
        // 自研内核暂无码率台阶账（ISourceLadderKernel 缺位=壳层按全台阶口径走）：空实现不挡调用
    }

    // —— 实例账 ————————————————————————————————————————————————
    private HttpStreamSource? _source;
    private HlsLiveLoader? _loader;
    private LiveKernelEngine? _engine;
    private MediaCodecDecodeBackend? _backend;
    private IEngineVideoSink? _engineSink;
    private Surface? _surface;
    private IntPtr _surfaceHandle;
    private IReadOnlyDictionary<string, string>? _headers;
    private string? _url;
    private CancellationTokenSource? _cts;
    private Task? _pumpLoop;
    private Task? _clockLoop;
    private AudioOut? _audio;
    private BufferConfig _bufferConfig = new();
    private KernelState _state = KernelState.Idle;
    private volatile bool _paused;
    private long _loadStartMs;                 // 装载起点（首片/首帧遥测锚）
    private bool _firstSegmentLogged;          // 首片到手遥测（每装载一次）
    private bool _firstFrameLogged;            // 首帧出画遥测（每装载一次）
    private System.Threading.Channels.Channel<HlsSegment> _pendingSegments =
        System.Threading.Channels.Channel.CreateUnbounded<HlsSegment>(new()
            { SingleReader = true, SingleWriter = true });

    public SelfKernel(Context context)
    {
        _ = context;   // 壳层上下文（旧内核构造签名兼容）；自研内核不依赖全局上下文
        Trace("[自研内核] 实例诞生（Self+MediaCodec 路径）");
    }

    private static void Trace(string msg)
    {
        TraceSink?.Invoke(msg);
        DiagSink?.Invoke(msg);
    }

    // —— 装载（KernelBase.LoadAsync → LoadCoreAsync）——————————————————
    public override async Task LoadCoreAsync(string url, IReadOnlyDictionary<string, string>? headers, CancellationToken ct)
    {
        await StopInternalAsync().ConfigureAwait(false);   // 换源沿整只收口（旧账随清）
        _pendingSegments = System.Threading.Channels.Channel.CreateUnbounded<HlsSegment>(new()
            { SingleReader = true, SingleWriter = true });   // 新装载新通道：停机把旧通道关门，不跨装载沿用
        _url = url;
        _headers = headers;
        SetState(KernelState.Buffering);
        Trace($"[自研内核] 装载：{url}");
        _loadStartMs = Environment.TickCount64;   // 首片/首帧遥测锚（装载沿起算）
        _firstSegmentLogged = false;
        _firstFrameLogged = false;

        _source = new HttpStreamSource();
        if (headers is { Count: > 0 })
            _source.DefaultRequestProperties = headers;

        _loader = new HlsLiveLoader(_source, url);
        _loader.NewSegments += segments =>
        {
            foreach (var s in segments) _pendingSegments.Writer.TryWrite(s);
        };
        _loader.PlaylistReset += () =>
            RaiseError(ErrorCode.Internal, $"live stream ended（列表重置）@ {url}");

        // 出画面：引擎挂点优先（引擎在班=解码器配中间面），否则直出真面（老板令口径同旧内核）
        _engineSink = _surface is not null ? VideoSinkFactory?.Invoke(_surface) : null;
        _engineSink?.NotifySourceChanged();
        var decodeTarget = _engineSink?.InputSurface ?? _surface;
        _backend = new MediaCodecDecodeBackend(decodeTarget);
        _engine = new LiveKernelEngine(_engineSink is not null ? new EngineSinkBackend(_backend, _engineSink) : _backend);
        _engine.StartPlaybackWatermarkMs = _bufferConfig.StartPlaybackWatermarkMs;
        _engine.MaxBufferMs = _bufferConfig.MaxBufferMs <= 0 ? 120_000 : _bufferConfig.MaxBufferMs;
        _engine.FrameTick += () => RaiseFrameTick(DateTimeOffset.UtcNow);
        _engine.FirstFramePainted += () =>
        {
            if (!_firstFrameLogged)
            {
                _firstFrameLogged = true;
                Trace($"[自研内核] 首帧出画（装载后{Environment.TickCount64 - _loadStartMs}ms）");   // 泵遥测补盲：真机日志从此能定位首帧卡点
            }
            RaiseFirstFrame();
        };
        _engine.VideoStreamTypeDetected += streamType =>
        {
            var backend = _backend;
            if (backend is null) return;
            var mime = streamType switch
            {
                0x24 => "video/hevc",   // PMT 流类型接线（0x1B=H.264，0x24=HEVC）：旧口径硬编码 avc，HEVC 流静默零帧
                _ => "video/avc",
            };
            if (!string.Equals(mime, backend.VideoMimeType, StringComparison.Ordinal))
            {
                backend.VideoMimeType = mime;
                Trace($"[自研内核] 视频流类型 0x{streamType:X2} → {mime}（PMT 接线）");
            }
        };
        _engine.OnFramePainted += frame => RaiseVideoSize(frame.Width, frame.Height);
        _engine.OnAudioPcm += pcm => _audio?.Enqueue(pcm);
        _engine.StateChanged += _ => RaiseBufferingSnapshot();

        await _loader.LoadInitialAsync(ct).ConfigureAwait(false);   // 首轮窗口分片入队

        _cts = new CancellationTokenSource();
        var token = _cts.Token;
        _audio = new AudioOut(this);
        _pumpLoop = Task.Run(() => PumpAsync(token), CancellationToken.None);
        _clockLoop = Task.Run(() => ClockLoopAsync(token), CancellationToken.None);
        Trace("[自研内核] 装载完成，泵与钟已起");
    }

    public override Task PlayAsync(CancellationToken ct)
    {
        _paused = false;
        _audio?.Resume();
        SetState(_engine?.State == LiveKernelState.Playing ? KernelState.Playing : KernelState.Buffering);
        return Task.CompletedTask;
    }

    public override Task PauseAsync(CancellationToken ct)
    {
        _paused = true;
        _audio?.Pause();
        SetState(KernelState.Paused);
        return Task.CompletedTask;
    }

    public override async Task StopAsync(CancellationToken ct)
    {
        await StopInternalAsync().ConfigureAwait(false);
        SetState(KernelState.Idle);
    }

    public override Task<KernelState> GetStateAsync(CancellationToken ct) => Task.FromResult(_state);

    public override Task<BufferStats> GetBufferStatsAsync(CancellationToken ct)
    {
        if (_engine is null) return Task.FromResult(new BufferStats { HasReading = false });
        return Task.FromResult(new BufferStats
        {
            BufferedDurationMs = _engine.BufferedMs,
            HasReading = _engine.HasReading,
            PositionPdtMs = null,   // 自研内核暂无 PDT 账（对帧对准走水位口径）
        });
    }

    // —— 能力接口 ————————————————————————————————————————————————
    public Task SetBufferConfigAsync(BufferConfig config, CancellationToken ct)
    {
        _bufferConfig = config;
        if (_engine is not null)
        {
            _engine.StartPlaybackWatermarkMs = config.StartPlaybackWatermarkMs;
            _engine.MaxBufferMs = config.MaxBufferMs <= 0 ? 120_000 : config.MaxBufferMs;
        }
        return Task.CompletedTask;
    }

    public Task SetTrackAsync(TrackSelection selection, CancellationToken ct) => Task.CompletedTask;   // 自研内核单音轨口径

    public Task AttachSurfaceAsync(IntPtr surfaceHandle)
    {
        _surfaceHandle = surfaceHandle;
        if (surfaceHandle == IntPtr.Zero) return Task.CompletedTask;
        try
        {
            _surface = Java.Lang.Object.GetObject<Surface>(surfaceHandle, JniHandleOwnership.DoNotTransfer);
        }
        catch { _surface = null; }
        if (_surface is null) return Task.CompletedTask;
        if (_engineSink is not null) { try { _engineSink.SetOutputSurface(_surface); } catch { } }
        else _backend?.SetSurface(_surface);
        Trace($"[自研内核] 挂面完成：面句柄=0x{_surfaceHandle:x} 有效={_surface.IsValid} 直出={_engineSink is null}");   // vc125 面身份账：屏黑先对壳层同号面
        return Task.CompletedTask;
    }

    public Task DetachSurfaceAsync()
    {
        _surfaceHandle = IntPtr.Zero;
        _surface = null;
        try { _engineSink?.SetOutputSurface(null); } catch { }   // 引擎挂点：暂停输出保留最后帧
        return Task.CompletedTask;
    }

    public Task<bool> SetSpeedAsync(float speed, CancellationToken ct)
    {
        if (_engine is null) return Task.FromResult(false);
        _engine.Speed = speed;
        return Task.FromResult(true);
    }

    public Task SeekToWindowOffsetAsync(long offsetMs, CancellationToken ct)
    {
        _engine?.SeekToWindowOffsetMs(offsetMs);   // 引擎挂账，就绪沿落位（对帧精度批口径）
        return Task.CompletedTask;
    }

    public Task SeekBackAsync(long backMs, CancellationToken ct)
    {
        _engine?.SeekBackMs(backMs);
        return Task.CompletedTask;
    }

    // —— 泵：分片下载喂引擎 + 清单刷新节奏 ————————————————————————————————
    private async Task PumpAsync(CancellationToken ct)
    {
        long nextRefreshMs = 0;
        while (!ct.IsCancellationRequested)
        {
            if (_pendingSegments.Reader.TryRead(out var segment))
            {
                try { await DownloadAndFeedAsync(segment, ct).ConfigureAwait(false); }
                catch (InvalidResponseCodeException ex)
                {
                    // 坏票可见化（InvalidResponseCodeException 继承 HttpRequestException，须先于其捕获）：
                    // 泵在 Task.Run 里静默重抛=无日志死亡，改打点+报错+收口
                    Trace($"[自研内核] 分片拉流坏票：HTTP {ex.ResponseCode} @ {segment.Url}");
                    RaiseError(ErrorCode.Internal, $"BAD_HTTP_STATUS: {ex.ResponseCode} @ {segment.Url}");
                    break;
                }
                catch (System.Net.Http.HttpRequestException ex)
                {
                    Trace($"[自研内核] 分片拉流网络失败：{ex.Message} @ {segment.Url}");
                    RaiseError(ErrorCode.Internal, $"{ex.Message} @ {segment.Url}");
                    break;
                }
                catch (OperationCanceledException) { break; }
                catch (Exception ex)
                {
                    Trace($"[自研内核] 分片喂解失败：{ex.Message} @ {segment.Url}");
                    RaiseError(ErrorCode.Internal, $"{ex.Message} @ {segment.Url}");
                    break;
                }
                continue;
            }

            if (_loader is not null && Environment.TickCount64 >= nextRefreshMs)
            {
                try
                {
                    var delay = await _loader.RefreshOnceAsync(ct).ConfigureAwait(false);
                    if (delay < 0)
                    {
                        RaiseError(ErrorCode.Internal, $"live stream ended（点播化收口）@ {_url}");
                        break;
                    }
                    nextRefreshMs = Environment.TickCount64 + delay;
                }
                catch (PlaylistStuckException ex)
                {
                    RaiseError(ErrorCode.Internal, $"live stream ended（{ex.Message}）");   // 卡死=票死了，交坏票轮换/换源
                    break;
                }
                catch (PlaylistResetException ex)
                {
                    RaiseError(ErrorCode.Internal, $"live stream ended（{ex.Message}）");
                    break;
                }
                catch (OperationCanceledException) { break; }
                catch (InvalidResponseCodeException ex)
                {
                    RaiseError(ErrorCode.Internal, $"BAD_HTTP_STATUS: {ex.ResponseCode} @ {_url}");   // 坏票轮换资格口径
                    break;
                }
                catch (Exception ex)
                {
                    Trace($"[自研内核] 刷新失败：{ex.Message}");
                    nextRefreshMs = Environment.TickCount64 + 1000;
                }
                continue;
            }

            await Task.Delay(30, ct).ConfigureAwait(false);
        }
    }

    private async Task DownloadAndFeedAsync(HlsSegment segment, CancellationToken ct)
    {
        if (_source is null || _engine is null) return;
        _source.Close();
        await _source.OpenAsync(segment.Url, headers: null, ct).ConfigureAwait(false);
        using var ms = new System.IO.MemoryStream();
        var chunk = new byte[64 * 1024];
        int read;
        while ((read = await _source.ReadAsync(chunk, 0, chunk.Length, ct).ConfigureAwait(false)) > 0)
            ms.Write(chunk, 0, read);
        _source.Close();
        if (!_firstSegmentLogged)
        {
            _firstSegmentLogged = true;
            Trace($"[自研内核] 首片到手（{Environment.TickCount64 - _loadStartMs}ms，{ms.Length / 1024}KB）");   // 泵遥测补盲：真机日志从此能定位首片下载卡点
        }
        _engine.FeedSegment(ms.ToArray());
        RaiseSegmentLoaded();   // 逐片爬升脉冲（老板 2026-12-02 令口径）
    }

    // —— 钟：消费存货 + 水位上报 ——————————————————————————————————————
    // 拍距 20ms（趟 vc123 探针实锤）：迟帧线 40ms < 旧拍距 100ms，早帧在两拍之间从
    // 「等」直接跌进「迟」被判丢（出画率仅 ~27% 幻灯片）；20ms 拍距下帧的 diff 穿过
    // 出画窗（迟线 40ms+早线 12ms=52ms）至少判 2 次，出画节拍对齐帧率。
    private async Task ClockLoopAsync(CancellationToken ct)
    {
        long lastMs = Environment.TickCount64;
        bool faultLogged = false;   // 异常落账只打一次（趟 vc124 无声实锤：钟循环无守卫，解码异常
                                    // 静默杀死 Task.Run=钟冻结=音频到期线冻结无声、视频停摆）
        while (!ct.IsCancellationRequested)
        {
            await Task.Delay(20, ct).ConfigureAwait(false);
            var engine = _engine;
            if (engine is null) continue;
            long nowMs = Environment.TickCount64;
            long elapsed = nowMs - lastMs;
            lastMs = nowMs;
            if (!_paused)
            {
                try
                {
                    engine.AdvanceClock(elapsed);
                }
                catch (Exception ex)
                {
                    if (!faultLogged)
                    {
                        faultLogged = true;
                        Trace($"[自研内核] 钟拍异常（首次，循环继续）：{ex.GetType().Name} {ex.Message}");
                    }
                }
                BufferLevelSink?.Invoke(engine.BufferedMs);   // 水位读数灌引擎（壳层实时对拍口径）
                RaiseBufferingSnapshot();
            }
        }
    }

    private void RaiseBufferingSnapshot()
    {
        var engine = _engine;
        if (engine is null) return;
        var state = engine.State;
        var stats = new BufferStats { BufferedDurationMs = engine.BufferedMs, HasReading = engine.HasReading };
        RaiseBuffering(stats, isBuffering: state != LiveKernelState.Playing);
        SetState(_paused ? KernelState.Paused
            : state == LiveKernelState.Playing ? KernelState.Playing : KernelState.Buffering);
    }

    private void SetState(KernelState s)
    {
        if (_state == s) return;
        _state = s;
    }

    private async Task StopInternalAsync()
    {
        if (_cts is not null)
        {
            _cts.Cancel();
            try { await Task.WhenAll(_pumpLoop ?? Task.CompletedTask, _clockLoop ?? Task.CompletedTask)
                    .ConfigureAwait(false); }
            catch { /* 泵随取消收口，异常不掩盖主流程 */ }
            _cts.Dispose();
            _cts = null;
            _pumpLoop = null;
            _clockLoop = null;
        }
        _pendingSegments.Writer.TryComplete();
        _engine = null;
        _backend = null;
        if (_engineSink is not null) { try { _engineSink.Dispose(); } catch { } _engineSink = null; }
        _loader = null;
        _source?.Dispose();
        _source = null;
        _audio?.Dispose();
        _audio = null;
        ResetVideoSizeLedger();   // 尺寸去重账随停机清（vc82 口径）
    }

    public async void Dispose()
    {
        await StopInternalAsync().ConfigureAwait(false);
    }

    // —— 音频出口（AudioTrack，PCM16 直写；直播口径=追实时，队列满即弃不积压） ————
    private sealed class AudioOut : IDisposable
    {
        private readonly SelfKernel _kernel;
        private readonly System.Collections.Concurrent.BlockingCollection<DecodedAudio> _queue = new(64);
        private AudioTrack? _track;
        private Task? _writer;
        private CancellationTokenSource _cts = new();

        public AudioOut(SelfKernel kernel) => _kernel = kernel;

        public void Enqueue(DecodedAudio pcm)
        {
            if (_writer is null)
            {
                Trace($"[自研内核] 音频首块入队（{pcm.Pcm.Length} 短帧）→ 建出口");   // vc124 音频落账：无声先看这段在不在
                Start(pcm);
            }
            _queue.TryAdd(pcm);   // 满=直播弃旧不积压（TryAdd 失败即弃）
        }

        private void Start(DecodedAudio first)
        {
            var backend = _kernel._backend;
            int rate = backend?.AudioSampleRate ?? 48000;
            int channels = backend?.AudioChannels ?? 2;
            try
            {
                var attrsBuilder = new AudioAttributes.Builder();
                attrsBuilder!.SetUsage(AudioUsageKind.Media);
                attrsBuilder.SetContentType(AudioContentType.Movie);
                var attrs = attrsBuilder.Build()!;
                var formatBuilder = new AudioFormat.Builder();
                formatBuilder!.SetEncoding(Encoding.Pcm16bit);
                formatBuilder.SetSampleRate(rate);
                formatBuilder.SetChannelMask(channels == 1 ? ChannelOut.Mono : ChannelOut.Stereo);
                var format = formatBuilder.Build()!;
                _track = new AudioTrack.Builder()
                    .SetAudioAttributes(attrs)
                    .SetAudioFormat(format)
                    .SetTransferMode(AudioTrackMode.Stream)
                    .SetBufferSizeInBytes(rate * channels * 2 / 4)   // 250ms 环
                    .Build();
                Trace($"[自研内核] 音频出口建立：state={_track?.State} rate={rate} ch={channels}");   // vc124 音频落账：建失败/未初始化在这现形
                _track?.Play();
                Trace($"[自研内核] 音频出口播放态：{_track?.PlayState}");   // vc124 音频落账：Play 后核对，防静默不起播
            }
            catch (Exception ex)
            {
                Trace($"[自研内核] 音频出口建立失败：{ex.Message}");
                return;
            }
            _writer = Task.Run(() => WriteLoop(_cts.Token));
        }

        private long _blocks;   // vc124 音频落账：写出块计数（首块与错误现形用）

        private void WriteLoop(CancellationToken ct)
        {
            foreach (var pcm in _queue.GetConsumingEnumerable(ct))
            {
                var track = _track;
                if (track is null) continue;
                var bytes = new byte[pcm.Pcm.Length * 2];
                System.Buffer.BlockCopy(pcm.Pcm, 0, bytes, 0, bytes.Length);
                try
                {
                    var written = track.Write(bytes, 0, bytes.Length);
                    _blocks++;
                    if (_blocks == 1) Trace($"[自研内核] 音频首块写出：{written}B state={track.State}");   // vc124 音频落账
                    else if (written < 0) Trace($"[自研内核] 音频写出错误码：{written}（块{_blocks}）");   // vc124 音频落账：负数错误码不再静默吞
                    else if (_blocks % 375 == 0) Trace($"[自研内核] 音频写出块{_blocks}");   // vc124 音频落账：约15秒一拍心跳
                }
                catch (Exception ex) { Trace($"[自研内核] 音频写出失败：{ex.Message}"); }
            }
        }

        public void Pause() { try { _track?.Pause(); } catch { } }
        public void Resume() { try { _track?.Play(); } catch { } }

        public void Dispose()
        {
            _cts.Cancel();
            _queue.CompleteAdding();
            try { _writer?.Wait(500); } catch { }
            try { _track?.Stop(); } catch { }
            try { _track?.Release(); } catch { }
            _track = null;
            _cts.Dispose();
        }
    }

    /// <summary>引擎挂点后端桥：解码走 MediaCodec 后端，帧沿/首帧沿从引擎挂点带出（依赖倒置同旧内核口径）。</summary>
    private sealed class EngineSinkBackend : IDecodeBackend
    {
        private readonly MediaCodecDecodeBackend _inner;
        private readonly IEngineVideoSink _sink;

        public EngineSinkBackend(MediaCodecDecodeBackend inner, IEngineVideoSink sink)
        {
            _inner = inner;
            _sink = sink;
            _sink.FrameArrived += () => { };   // 帧沿由引擎 FrameTick 统一报（挂点只做管线）
            _sink.FirstFrameOut += () => { };
        }

        public int AudioSampleRate => _inner.AudioSampleRate;
        public int AudioChannels => _inner.AudioChannels;

        public IEnumerable<DecodedFrame> DecodeVideo(IReadOnlyList<VideoSample> samples) => _inner.DecodeVideo(samples);
        public IEnumerable<DecodedAudio> DecodeAudio(byte[] data, ulong firstPts90k) => _inner.DecodeAudio(data, firstPts90k);
        public void Dispose() { }
    }
}
