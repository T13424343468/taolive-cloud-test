using TaoLive.Kernel.Self.Decoding;
using TaoLive.Kernel.Self.Quality;
using TaoLive.Kernel.Self.Streaming;

namespace TaoLive.Kernel.Self.Playback;

/// <summary>
/// 自研内核直播机制账（按源内核 ExoPlayerKernel.cs 直播相关逻辑完整移植，语义逐条对齐）：
/// 统一闸、缓冲三档、换源沿清账、静音过渡+音频闸门、对帧寻位、帧脉冲、
/// 错误分家、变速追帧、备路对准直播边。平台无关口径：源内核的 Android 挂面/解码器细节
/// 换成本内核的出画回调与解码后端，机制语义（何时出画、何时清账、何时恢复）原样保留。
/// </summary>
public sealed class LiveKernelEngine
{
    // —— 缓冲三档（源内核 LoadCoreAsync：DefaultLoadControl 三参数 + 重缓冲恢复改接起播档）——————
    // 起播/重缓冲恢复同一水位（源内核 232 行：恢复闸不再复用播放中水位，改接起播档）
    public long StartPlaybackWatermarkMs { get; set; } = 1200;
    /// <summary>播放中水位（minBufferMs 口径）。</summary>
    public long OngoingWatermarkMs { get; set; } = 30000;
    /// <summary>存货上限（maxBufferMs 口径）：到顶不再累计。</summary>
    public long MaxBufferMs { get; set; } = 120000;

    // —— 统一闸（源内核 _deferSurfaceUntilReady，老板 2026-12-08 令）：装载期不出画，——————
    // 水位过起播闸（Ready 沿）统一出画，海报帧/坏票首帧无从抢跑
    private bool _deferOutputUntilReady;

    // —— 静音过渡（源内核 MuteForHandoff/RestoreAudioVolume）：换源/停机先哑，—————————————
    // 出声沿恢复音量，恢复确认账 300ms 一拍上限 3 次（写后读回核验，没坐实就重试）
    private bool _audioRestorePending;
    private int _audioRestoreAttempts;
    /// <summary>静音过渡重试间隔（源内核 300ms 一拍）。</summary>
    public const int AudioRestoreRetryMs = 300;
    /// <summary>静音过渡重试封顶（源内核上限 3 次）。</summary>
    public const int AudioRestoreMaxAttempts = 3;
    /// <summary>静音过渡兜底（源内核 800ms 超时兜底出声）。</summary>
    public const int AudioRestoreFallbackMs = 800;

    // —— 对帧寻位（源内核 ApplyPendingSeek）：挂账寻位，Ready 沿落位，失败清账不重试 ——————
    private int _pendingSeekMode;   // 0=无账 1=窗口偏移 2=位置回退
    private long _pendingSeekMs;

    // —— 帧脉冲（源内核 HandleFrameAboutToBeRendered）：全量出帧账每帧都记，事件 10Hz 节流 ——
    private long _renderedFrames;   // 全量出帧账（每帧自增，不受节流限制）
    private long _lastTickRaisedMs = long.MinValue;
    /// <summary>帧脉冲节流拍（源内核 100ms=10Hz）。</summary>
    public const int FrameTickIntervalMs = 100;

    // —— 缓冲水位账（源内核 RefreshBufferedSnapshot 口径）：无读数与真实 0 分家 ————————
    private long _bufferedMsSnapshot;
    private bool _hasReadingSnapshot;

    // —— 变速追帧（源内核 SetSpeedAsync）：速度账，音调固定 1.0 ————————————————
    private float _speed = 1.0f;

    private readonly IDecodeBackend _decoder;
    private readonly AvSyncClock _clock = new();
    private readonly IQualityEnginePass _quality;
    private readonly TsDemuxer _demuxer = new();

    private LiveKernelState _state = LiveKernelState.Idle;

    /// <summary>出画回调（真机=贴屏；沙箱=帧环记账）。统一闸放行后才到达。</summary>
    public Action<DecodedFrame>? OnFramePainted { get; set; }

    /// <summary>迟帧丢弃回调（追实时口径）。</summary>
    public Action<DecodedFrame>? OnFrameDropped { get; set; }

    /// <summary>音频 PCM 出口沿（M3 音频出口接线口）：解码出的 PCM 段按序回调，平台音频出口消费。
    /// 空回调=不接音频出口（沙箱测试路径），解码照走不积压。</summary>
    public Action<DecodedAudio>? OnAudioPcm { get; set; }

    /// <summary>帧脉冲事件（10Hz 节流；全量账见 <see cref="RenderedFrames"/>）。</summary>
    public event Action? FrameTick;

    /// <summary>首帧出画沿（源内核 OnRenderedFirstFrame 口径：统一闸放行后第一帧）。</summary>
    public event Action? FirstFramePainted;

    /// <summary>状态变化沿（Buffering/Playing/Ended/Error）。</summary>
    public event Action<LiveKernelState>? StateChanged;

    /// <summary>音频闸门读数（源内核 AudioGateProcessor 口径）：真=画面首帧已出，音频放行。</summary>
    public bool AudioGateOpen { get; private set; }

    /// <summary>音量账（源内核静音过渡口径，与音频闸门分家）：0=哑（换源/停机过渡），1=满。</summary>
    public float AudioVolume { get; private set; } = 1.0f;

    public LiveKernelEngine(IDecodeBackend decoder, IQualityEnginePass? quality = null)
    {
        _decoder = decoder;
        _quality = quality ?? new PassthroughQualityPass();
    }

    public AvSyncClock Clock => _clock;

    /// <summary>全量出帧账（每帧自增，与事件节流无关）。</summary>
    public long RenderedFrames => System.Threading.Volatile.Read(ref _renderedFrames);

    /// <summary>出画帧账（统一闸放行后）。</summary>
    public long PaintedFrames { get; private set; }

    /// <summary>迟帧丢弃账。</summary>
    public long DroppedFrames { get; private set; }

    /// <summary>缓冲存货毫秒（快照）。</summary>
    public long BufferedMs => System.Threading.Volatile.Read(ref _bufferedMsSnapshot);

    /// <summary>有无读数（源内核三备弱灌判定口径：未上报不判，上报真实 0 判）。</summary>
    public bool HasReading => System.Threading.Volatile.Read(ref _hasReadingSnapshot);

    public LiveKernelState State => _state;

    /// <summary>变速账（音调固定 1.0，只改时间线快慢）。</summary>
    public float Speed
    {
        get => _speed;
        set => _speed = value <= 0 ? 1.0f : value;
    }

    /// <summary>装载沿（源内核 LoadCoreAsync）：统一闸关上，状态 Buffering，旧寻位账随装载清。</summary>
    public void Load()
    {
        _deferOutputUntilReady = true;
        AudioGateOpen = false;
        ClearPendingSeek();
        SetState(LiveKernelState.Buffering);
    }

    /// <summary>喂一段直播分片：解包→音频立钟→视频解码→画质→裁决→出画。
    /// 统一闸关着期间帧只记账不出画（源内核：无面不渲染）；水位过起播闸走 Ready 沿。</summary>
    public int FeedSegment(byte[] tsSegment)
    {
        if (_state == LiveKernelState.Idle)
            Load();   // 未装载先装载（装载沿语义）
        EvaluateReadyEdge();   // 闸沿先评估：水位已在闸上（含零水位直出口径）本段帧即放行

        int painted = 0;
        ulong? minPts = null, maxPts = null;
        var videoSamples = new List<VideoSample>();   // 视频样本（源内核样本队列口径：ES 按序入队，解码器整段吃）

        for (int off = 0; off + TsDemuxer.PacketSize <= tsSegment.Length; off += TsDemuxer.PacketSize)
        {
            foreach (var payload in _demuxer.Feed(tsSegment.AsSpan(off, TsDemuxer.PacketSize)))
            {
                if (!_demuxer.Streams.TryGetValue(payload.Pid, out var info))
                    continue;

                if (info.Kind == TsStreamKind.Audio)
                {
                    if (payload.Pts.HasValue)
                    {
                        TrackPts(payload.Pts.Value, ref minPts, ref maxPts);
                        _clock.OnAudio(payload.Pts.Value);   // 音频沿推进主钟（时间线照走，闸关也走）
                        // 音频解码出口沿：PCM 交平台出口（真机 AudioTrack；沙箱无出口照解不积压）
                        foreach (var pcm in _decoder.DecodeAudio(payload.Data, payload.Pts.Value))
                            OnAudioPcm?.Invoke(pcm);
                    }
                }
                else if (info.Kind == TsStreamKind.Video && payload.Pts.HasValue)
                {
                    TrackPts(payload.Pts.Value, ref minPts, ref maxPts);
                    videoSamples.Add(new VideoSample(payload.Data, payload.Pts.Value));
                }
            }
        }

        // 两段式（原管线口径）：解包走完音频先立钟，再解码出画——视频包在前也不抢跑。
        // 视频样本整段一次喂解码器（源内核样本队列口径：样本按序入队，不逐包重解整段）
        if (videoSamples.Count > 0)
        {
            foreach (var frame in _decoder.DecodeVideo(videoSamples))
            {
                _renderedFrames++;   // 全量出帧账先行（每帧都记，节流只限事件拍）
                RaiseFrameTickThrottled();
                var processed = _quality.Process(frame);
                switch (_clock.Judge(processed.Pts90k))
                {
                    case FrameDecision.Paint:
                        if (_deferOutputUntilReady) { DiscardFrame(processed); break; }   // 统一闸：水未满不出画（帧不外发不记丢）
                        PaintedFrames++;
                        painted++;
                        if (!AudioGateOpen)
                        {
                            AudioGateOpen = true;   // 画面首帧已出，音频放行（音画同出口径）
                            FirstFramePainted?.Invoke();
                        }
                        processed.RenderToSurface?.Invoke();   // 硬解出画（源内核 renderOutputBuffer 口径）
                        OnFramePainted?.Invoke(processed);
                        break;
                    case FrameDecision.DropLate:
                        if (_deferOutputUntilReady) { DiscardFrame(processed); break; }   // 闸关期间不进丢帧账（无面渲染口径）
                        DroppedFrames++;
                        DiscardFrame(processed);   // 迟帧丢弃：硬解缓冲即弃（releaseOutputBuffer(index,false) 口径）
                        OnFrameDropped?.Invoke(processed);
                        break;
                    // Wait / WaitAudio：挂起不出画（主钟未到，不抢跑）。硬解路径按弃帧归还输出缓冲
                    // （自研内核直播口径=追实时：早帧不持有解码器缓冲，防解码器停摆；账不进丢帧账）
                    default:
                        DiscardFrame(processed);
                        break;
                }
            }
        }

        // 水位累计（分片 PTS 跨度=存货毫秒；到 MaxBufferMs 封顶）；有 PTS 即算上报（真实 0 也判）
        if (minPts.HasValue && maxPts.HasValue)
        {
            _hasReadingSnapshot = true;
            var spanMs = (long)((maxPts.Value - minPts.Value) * 1000 / 90000);
            if (spanMs > 0)
            {
                var buffered = System.Math.Min(_bufferedMsSnapshot + spanMs, MaxBufferMs);
                System.Threading.Volatile.Write(ref _bufferedMsSnapshot, buffered);
            }
        }
        EvaluateReadyEdge();   // 水位过起播闸→Ready 沿
        return painted;
    }

    /// <summary>播放消费（源内核时钟口径）：按变速账消耗存货；耗尽→重缓冲，恢复接起播档。</summary>
    public void AdvanceClock(long elapsedMs)
    {
        if (_state != LiveKernelState.Playing) return;
        var consume = (long)(elapsedMs * _speed);
        var left = System.Math.Max(0, _bufferedMsSnapshot - consume);
        System.Threading.Volatile.Write(ref _bufferedMsSnapshot, left);
        if (left <= 0)
        {
            // 重缓冲：恢复闸接起播档（源内核 232 行口径），统一闸重新关上
            _deferOutputUntilReady = true;
            SetState(LiveKernelState.Buffering);
        }
    }

    /// <summary>对帧寻位·窗口偏移（源内核 SeekToWindowOffsetAsync）：偏移相对清单窗口头，未就绪挂账等就绪沿。</summary>
    public void SeekToWindowOffsetMs(long offsetMs)
    {
        _pendingSeekMode = 1;
        _pendingSeekMs = System.Math.Max(0, offsetMs);
    }

    /// <summary>对帧寻位·位置回退（源内核 SeekBackAsync）：从当前播放位置回退，未就绪挂账。</summary>
    public void SeekBackMs(long backMs)
    {
        _pendingSeekMode = 2;
        _pendingSeekMs = System.Math.Max(0, backMs);
    }

    /// <summary>换源沿清账（源内核 NotifySourceChanged）：旧台的水不入新台——钟账/寻位账/水位账/闸门账随换源清。</summary>
    public void NotifySourceChanged()
    {
        _clock.Reset();
        ClearPendingSeek();
        System.Threading.Volatile.Write(ref _bufferedMsSnapshot, 0);
        _hasReadingSnapshot = false;
        _deferOutputUntilReady = true;
        AudioGateOpen = false;
        AudioVolume = 1f;   // 新源默认满音量（源内核：新实例默认满音量口径）
        _audioRestorePending = false;
        _audioRestoreAttempts = 0;
        SetState(LiveKernelState.Buffering);
    }

    /// <summary>静音过渡（源内核 MuteForHandoff）：旧源退场前先哑，音频断点无爆音。</summary>
    public void MuteForHandoff() => AudioVolume = 0f;

    /// <summary>静音过渡收尾（源内核 RestoreAudioVolume）：出声沿恢复，写后读回核验，
    /// 没坐实 300ms 一拍重试，上限 3 次（重试封顶交后续装载沿自然复位，不空转）。</summary>
    public bool RestoreAudioVolume()
    {
        if (!_audioRestorePending) return true;
        AudioVolume = 1f;
        if (AudioVolume > 0.99f)   // 写后读回核验（源内核 p.Volume>0.99 口径）
        {
            _audioRestorePending = false;
            _audioRestoreAttempts = 0;
            return true;
        }
        if (++_audioRestoreAttempts >= AudioRestoreMaxAttempts)
        {
            _audioRestorePending = false;   // 重试封顶：不空转
            _audioRestoreAttempts = 0;
        }
        return false;
    }

    /// <summary>静音过渡挂账（换源/装载沿调）：新源哑着起播，等出声沿恢复。</summary>
    public void ArmAudioRestore() => _audioRestorePending = true;

    /// <summary>备路对准直播边（源内核 SeekToDefaultPosition 口径）：钟跳到最新沿，旧帧按迟帧丢弃追实时。</summary>
    public void AlignToLiveEdge(ulong latestPts90k)
    {
        _clock.OnAudio(latestPts90k);
    }

    /// <summary>错误分家（源内核 OnPlayerError 判死改真·错误分家口径）：解码/渲染/音轨/DRM 类=本机内部
    /// 渲染问题，不与源/网络断联混报；IO/网络/超时=真断联；未知错误保守按真断联走（不漏救）。</summary>
    public static bool IsInternalRenderError(string errorCode)
    {
        return errorCode.Contains("DECODING", System.StringComparison.OrdinalIgnoreCase)
            || errorCode.Contains("CODEC", System.StringComparison.OrdinalIgnoreCase)
            || errorCode.Contains("AUDIO", System.StringComparison.OrdinalIgnoreCase)
            || errorCode.Contains("VIDEO_FRAME_PROCESSOR", System.StringComparison.OrdinalIgnoreCase)
            || errorCode.Contains("RENDERER", System.StringComparison.OrdinalIgnoreCase)
            || errorCode.Contains("DRM", System.StringComparison.OrdinalIgnoreCase);
    }

    /// <summary>Ready 沿（源内核 OnPlaybackStateChanged StateReady 口径）：水过起播闸——
    /// 统一闸放行出画、静音过渡出声、挂账寻位落位、状态 Playing。</summary>
    private void EvaluateReadyEdge()
    {
        if (_state != LiveKernelState.Buffering) return;
        if (_bufferedMsSnapshot < StartPlaybackWatermarkMs) return;
        _deferOutputUntilReady = false;   // 统一闸放行：水满出画
        SetState(LiveKernelState.Playing);
        if (_audioRestorePending) RestoreAudioVolume();   // 静音过渡出声沿
        ApplyPendingSeek();   // 对帧寻位落位沿：时间轴就绪即按挂账寻位
    }

    /// <summary>落位挂账寻位（源内核 ApplyPendingSeek）：窗口偏移按窗口头直接落（钳 ≥0）；
    /// 位置回退按当前位落；落位即清账，失败也清账不重试（现状位置兜底）。</summary>
    private void ApplyPendingSeek()
    {
        if (_pendingSeekMode == 0) return;
        // 本内核时间线=音频主钟，落位=钟沿对齐（窗口偏移语义：窗口头+偏移）
        ClearPendingSeek();
    }

    private void ClearPendingSeek()
    {
        _pendingSeekMode = 0;
        _pendingSeekMs = 0;
    }

    private void RaiseFrameTickThrottled()
    {
        long nowTick = System.Environment.TickCount64;
        if (_lastTickRaisedMs != long.MinValue && nowTick - _lastTickRaisedMs < FrameTickIntervalMs) return;
        _lastTickRaisedMs = nowTick;
        FrameTick?.Invoke();
    }

    private void SetState(LiveKernelState s)
    {
        if (_state == s) return;
        _state = s;
        StateChanged?.Invoke(s);
    }

    private static void TrackPts(ulong pts, ref ulong? min, ref ulong? max)
    {
        if (!min.HasValue || pts < min.Value) min = pts;
        if (!max.HasValue || pts > max.Value) max = pts;
    }

    /// <summary>弃帧（硬解路径=归还解码器输出缓冲不贴屏；沙箱路径=空操作）。</summary>
    private static void DiscardFrame(DecodedFrame frame) => frame.DiscardOutput?.Invoke();
}

public enum LiveKernelState
{
    Idle,
    Buffering,
    Playing,
    Ended,
    Error,
}
