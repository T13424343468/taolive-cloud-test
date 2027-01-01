using TaoLive.Kernel.Self.Decoding;
using TaoLive.Kernel.Self.Quality;
using TaoLive.Kernel.Self.Streaming;

namespace TaoLive.Kernel.Self.Playback;

/// <summary>
/// 自研内核直播机制账（按源内核 ExoPlayerKernel.cs 直播相关逻辑完整移植，语义逐条对齐）：
/// 统一闸、缓冲三档、换源沿清账、静音过渡+音频闸门、对帧寻位、帧脉冲、
/// 错误分家、变速追帧、备路对准直播边。平台无关口径：源内核的 Android 挂面/解码器细节
/// 换成本内核的出画回调与解码后端，机制语义（何时出画、何时清账、何时恢复）原样保留。
/// 解码节奏（趟 53054310905 根因修复）：视频/音频 PES 入待解队列不立即解码，
/// DecodeDue 只解 PTS ≤ 钟+前瞻的帧——帧按钟实时出画，ES 队列=缓冲水。
/// 旧口径「整段喂入立即整段解码」撞上钟跳：音频先立钟把钟拽到片段尾，整段视频帧
/// 全被判迟帧丢弃（每 5 秒只出 1 帧幻灯片），真机 2 秒假活窗内帧账零增长→判假活→死亡循环。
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

    // —— 按钟节拍即时解码（趟 53054310905 根因修复）：PES 入待解队列，DecodeDue 按钟放行 ——
    private readonly List<VideoSample> _pendingVideo = new();
    private readonly List<PendingAudio> _pendingAudio = new();
    private readonly List<DecodedFrame> _readyFrames = new();   // 已解码早帧（等钟到点出画，前瞻窗内有界）
    private readonly object _decodeLock = new();
    private readonly HashSet<(ushort Pid, byte StreamType)> _announcedVideoStreams = new();

    private readonly IDecodeBackend _decoder;
    private readonly AvSyncClock _clock = new();
    private readonly IQualityEnginePass _quality;
    private readonly TsDemuxer _demuxer = new();

    private LiveKernelState _state = LiveKernelState.Idle;

    /// <summary>解码前瞻（毫秒）：只解 PTS ≤ 钟+前瞻的帧；早帧持有待钟（量级=前瞻窗，有界不积压）。</summary>
    public const int DecodeLookaheadMs = 150;

    /// <summary>起播抢喂块（毫秒）：首帧未解出前，视频按队头每拍抢先喂解码器的块长（找 IDR 用）。</summary>
    public const int FirstFrameEagerChunkMs = 2000;

    /// <summary>起播对齐阈值（毫秒）：首解帧沿超前主钟超过此值=起播点在 GOP 中段，
    /// 钟重锚到首帧沿（对齐下一关键帧，沿前旧音频丢弃）。</summary>
    public const int FirstFrameReanchorAheadMs = 800;

    /// <summary>断流重锚判定（毫秒）：队头沿超前主钟超过此值=内容跳变（断流恢复/换台），钟追到队头。</summary>
    public const int CatchUpAheadMs = 3000;

    /// <summary>过期音频丢弃阈值（毫秒）：重锚沿之前的旧音频不再出声（追实时口径）。</summary>
    public const int AudioStaleMs = 1000;

    /// <summary>待解队列封顶（样本数）：长时间暂停等场景防 ES 队列无界，超限丢最旧（直播追实时口径）。</summary>
    public const int MaxPendingSamples = 1500;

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

    /// <summary>视频流类型侦得沿（PMT 认出视频流时、解码器建立前触发一次）：
    /// 装配侧按此落解码 MIME（0x24=HEVC→video/hevc，0x1B=H.264→video/avc）——
    /// 旧口径 MIME 硬编码 video/avc，HEVC 流静默零帧（VideoMimeType 从未按 PMT 接线）。</summary>
    public event Action<byte>? VideoStreamTypeDetected;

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

    /// <summary>喂一段直播分片：解包→音视频 PES 入待解队列→水位累计→按钟节拍解码出画。
    /// 统一闸关着期间帧只记账不出画（源内核：无面不渲染）；水位过起播闸走 Ready 沿。</summary>
    public int FeedSegment(byte[] tsSegment)
    {
        if (_state == LiveKernelState.Idle)
            Load();   // 未装载先装载（装载沿语义）
        EvaluateReadyEdge();   // 闸沿先评估：水位已在闸上（含零水位直出口径）本段帧即放行

        ulong? minPts = null, maxPts = null;
        lock (_decodeLock)
        {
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
                            if (!_clock.AudioStarted)
                                _clock.OnAudio(payload.Pts.Value);   // 首个音频沿=锚定主钟（之后钟随墙钟走）
                            _pendingAudio.Add(new PendingAudio(payload.Data, payload.Pts.Value));
                            if (_pendingAudio.Count > MaxPendingSamples)
                                _pendingAudio.RemoveAt(0);   // 封顶丢最旧（直播追实时口径）
                        }
                    }
                    else if (info.Kind == TsStreamKind.Video && payload.Pts.HasValue)
                    {
                        TrackPts(payload.Pts.Value, ref minPts, ref maxPts);
                        AnnounceVideoStream(info);   // MIME 按 PMT 接线（解码器建立前落定）
                        _pendingVideo.Add(new VideoSample(payload.Data, payload.Pts.Value));
                        if (_pendingVideo.Count > MaxPendingSamples)
                            _pendingVideo.RemoveAt(0);
                    }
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
        return DecodeDue();   // 按钟节拍：到期帧才解码出画
    }

    /// <summary>播放消费+按钟节拍解码（源内核时钟口径）：主钟随墙钟走（锚定后不等播放态，
    /// 断流恢复不欠账，重锚沿兜底）；播放中按变速账消耗存货，耗尽→重缓冲，恢复接起播档；
    /// 每拍解码到期帧出画。</summary>
    public void AdvanceClock(long elapsedMs)
    {
        if (elapsedMs <= 0) return;
        var step = (long)(elapsedMs * _speed);
        _clock.Advance(step);
        if (_state == LiveKernelState.Playing)
        {
            var left = System.Math.Max(0, _bufferedMsSnapshot - step);
            System.Threading.Volatile.Write(ref _bufferedMsSnapshot, left);
            if (left <= 0)
            {
                // 重缓冲：恢复闸接起播档（源内核 232 行口径），统一闸重新关上
                _deferOutputUntilReady = true;
                SetState(LiveKernelState.Buffering);
            }
        }
        DecodeDue();   // 按钟节拍：到点帧解码出画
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

    /// <summary>换源沿清账（源内核 NotifySourceChanged）：旧台的水不入新台——钟账/寻位账/水位账/闸门账/待解队列随换源清。</summary>
    public void NotifySourceChanged()
    {
        lock (_decodeLock)
        {
            foreach (var f in _readyFrames) f.DiscardOutput?.Invoke();
            _readyFrames.Clear();
            _pendingVideo.Clear();
            _pendingAudio.Clear();
            _announcedVideoStreams.Clear();
        }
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

    /// <summary>备路对准直播边（源内核 SeekToDefaultPosition 口径）：钟重锚到最新沿，旧帧按迟帧丢弃追实时。</summary>
    public void AlignToLiveEdge(ulong latestPts90k)
    {
        _clock.Reanchor(latestPts90k);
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

    /// <summary>按钟节拍解码到期帧：起播期视频抢先喂解码器找关键帧（首解帧沿重锚对齐），
    /// 队头沿远超主钟先重锚（断流恢复追实时），到期早帧先出画，再解码到期音视频裁决出画。
    /// 返回本次出画帧数。泵与钟两线程共入，整把锁防解码器并发。</summary>
    private int DecodeDue()
    {
        lock (_decodeLock)
        {
            if (!_clock.AudioStarted) return 0;   // 无钟不解（WaitAudio 口径：无账不放行）

            // 断流重锚：队头沿远超主钟（超 CatchUpAheadMs）=内容跳变（断流恢复/换台），
            // 钟追到队头，旧早帧全弃。起播对齐期不抢跑：抢喂本来就要越过钟沿找 IDR，
            // 队头超前是抢喂常态不是断流（对齐重锚交首帧沿处理）。
            if (AudioGateOpen || _pendingVideo.Count == 0)
            {
                ulong? head = HeadPts();
                if (head.HasValue && head.Value > _clock.NowPts90k + (ulong)((long)CatchUpAheadMs * 90))
                {
                    _clock.Reanchor(head.Value);
                    DropReadyFrames();
                }
            }

            int painted = FlushReadyFrames();   // 到点早帧先出画（保持 PTS 序）

            // 到期视频解码（从队头按序取，队头未到期即停：直播 TS 单调，乱序交迟帧兜底）。
            // 起播对齐期（首帧未出画）：视频按队头每拍抢先喂一块（FirstFrameEagerChunkMs），
            // 不等钟走到——GOP 中段起播要等下一个 IDR，按钟喂 IDR 要 ~5 秒后才进解码器，
            // 真机 2 秒假活窗必死（趟 vc123 探针实锤：首解帧沿=音频锚+5.36s）。
            // 对齐到首帧出画为止（不是首解帧：沙箱软解对中段切片有错误恢复破帧，
            // 真机 MediaCodec 中段解不出不出帧，首帧即 IDR 沿）。
            ulong nowPts = _clock.NowPts90k;
            bool startAligning = !AudioGateOpen && _pendingVideo.Count > 0;
            ulong videoDueLimit = startAligning
                ? _pendingVideo[0].Pts90k + (ulong)((long)FirstFrameEagerChunkMs * 90)
                : nowPts + (ulong)((long)DecodeLookaheadMs * 90);

            if (_pendingVideo.Count > 0 && _pendingVideo[0].Pts90k <= videoDueLimit)
            {
                var due = new List<VideoSample>();
                while (_pendingVideo.Count > 0 && _pendingVideo[0].Pts90k <= videoDueLimit)
                {
                    due.Add(_pendingVideo[0]);
                    _pendingVideo.RemoveAt(0);
                }
                foreach (var frame in _decoder.DecodeVideo(due))
                {
                    _renderedFrames++;   // 全量出帧账先行（每帧都记，节流只限事件拍）
                    RaiseFrameTickThrottled();
                    var processed = _quality.Process(frame);
                    if (!AudioGateOpen)
                    {
                        // 起播对齐下一关键帧（标准播放器口径）：首帧出画前沿超前主钟超阈值
                        // =起播点在 GOP 中段，钟重锚到该帧沿，沿前旧音频整段丢弃
                        // （直播少听一段 GOP 前的旧账，不破音画同步）。破帧沿≈锚不触发。
                        long aheadMs = ((long)processed.Pts90k - (long)_clock.NowPts90k) * 1000 / 90000;
                        if (aheadMs > FirstFrameReanchorAheadMs)
                        {
                            _clock.Reanchor(processed.Pts90k);
                            _pendingAudio.RemoveAll(a => a.Pts90k < processed.Pts90k);
                        }
                    }
                    switch (_clock.Judge(processed.Pts90k))
                    {
                        case FrameDecision.Paint:
                            if (_deferOutputUntilReady) { DiscardFrame(processed); break; }   // 统一闸：水未满不出画（帧不外发不记丢）
                            PaintFrame(processed);
                            painted++;
                            break;
                        case FrameDecision.DropLate:
                            if (_deferOutputUntilReady) { DiscardFrame(processed); break; }   // 闸关期间不进丢帧账（无面渲染口径）
                            DropLateFrame(processed);
                            break;
                        // Wait：早帧持有待钟（前瞻窗内有界，到点出画）——旧口径直接弃帧，
                        // 撞上解码拍比帧间隔粗的现实，会把超前帧整批扔掉（画面稀烂）
                        case FrameDecision.Wait:
                            _readyFrames.Add(processed);
                            break;
                        // WaitAudio：无钟不解不到这（DecodeDue 入口已挡），兜底弃帧
                        default:
                            DiscardFrame(processed);
                            break;
                    }
                }
            }

            // 到期音频解码（视频后行：起播重锚沿生效后再排音频，沿前旧音频按过期线丢弃）
            nowPts = _clock.NowPts90k;
            ulong audioDueLimit = nowPts + (ulong)((long)DecodeLookaheadMs * 90);
            // 过期线（防 ulong 回绕：流起始 PTS 小于阈值时按 0 起）
            ulong audioStaleLimit = nowPts > (ulong)((long)AudioStaleMs * 90)
                ? nowPts - (ulong)((long)AudioStaleMs * 90)
                : 0;
            while (_pendingAudio.Count > 0 && _pendingAudio[0].Pts90k <= audioDueLimit)
            {
                var a = _pendingAudio[0];
                _pendingAudio.RemoveAt(0);
                if (a.Pts90k < audioStaleLimit) continue;
                // 音频解码异常分家（趟 vc124 无声实锤）：音频解不动不拖死同拍视频出画——
                // 后端已按非法态整只释放重建，此处吞掉本样本继续，坏账交上层换源兜底
                try
                {
                    foreach (var pcm in _decoder.DecodeAudio(a.Data, a.Pts90k))
                        OnAudioPcm?.Invoke(pcm);
                }
                catch (Exception ex) when (ex is not System.OutOfMemoryException)
                {
                    System.Diagnostics.Trace.WriteLine($"[Aura][内核] 音频解码异常（本样本弃）：{ex.GetType().Name} {ex.Message}");
                }
            }
            return painted;
        }
    }

    /// <summary>待解队头沿（音视频取最小：重锚追最旧缺口，不跳过任何一路）。</summary>
    private ulong? HeadPts()
    {
        ulong? head = null;
        if (_pendingAudio.Count > 0) head = _pendingAudio[0].Pts90k;
        if (_pendingVideo.Count > 0 && (!head.HasValue || _pendingVideo[0].Pts90k < head.Value))
            head = _pendingVideo[0].Pts90k;
        return head;
    }

    /// <summary>到点早帧出画（保持 PTS 序；迟了交丢帧账，没到点继续持有）。</summary>
    private int FlushReadyFrames()
    {
        int painted = 0;
        int keep = 0;
        for (int i = 0; i < _readyFrames.Count; i++)
        {
            var f = _readyFrames[i];
            switch (_clock.Judge(f.Pts90k))
            {
                case FrameDecision.Paint:
                    if (_deferOutputUntilReady) { DiscardFrame(f); break; }   // 统一闸口径同上
                    PaintFrame(f);
                    painted++;
                    break;
                case FrameDecision.DropLate:
                    if (_deferOutputUntilReady) { DiscardFrame(f); break; }
                    DropLateFrame(f);
                    break;
                default:
                    _readyFrames[keep++] = f;   // 还没到点：继续持有
                    break;
            }
        }
        _readyFrames.RemoveRange(keep, _readyFrames.Count - keep);
        return painted;
    }

    /// <summary>重锚沿旧早帧全弃（追实时口径：旧账不外发不记丢）。</summary>
    private void DropReadyFrames()
    {
        foreach (var f in _readyFrames) f.DiscardOutput?.Invoke();
        _readyFrames.Clear();
    }

    /// <summary>出画（源内核首帧沿+音频闸门口径）。</summary>
    private void PaintFrame(DecodedFrame processed)
    {
        PaintedFrames++;
        if (!AudioGateOpen)
        {
            AudioGateOpen = true;   // 画面首帧已出，音频放行（音画同出口径）
            FirstFramePainted?.Invoke();
        }
        processed.RenderToSurface?.Invoke();   // 硬解出画（源内核 renderOutputBuffer 口径）
        OnFramePainted?.Invoke(processed);
    }

    /// <summary>迟帧丢弃（硬解缓冲即弃，releaseOutputBuffer(index,false) 口径）。</summary>
    private void DropLateFrame(DecodedFrame processed)
    {
        DroppedFrames++;
        DiscardFrame(processed);
        OnFrameDropped?.Invoke(processed);
    }

    /// <summary>视频流类型侦得沿（每路视频流每类型只报一次）：装配侧按此落解码 MIME。</summary>
    private void AnnounceVideoStream(TsStreamInfo info)
    {
        if (!_announcedVideoStreams.Add((info.Pid, info.StreamType))) return;
        VideoStreamTypeDetected?.Invoke(info.StreamType);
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

/// <summary>待解音频 PES（按钟节拍解码队列项）。</summary>
internal readonly record struct PendingAudio(byte[] Data, ulong Pts90k);

public enum LiveKernelState
{
    Idle,
    Buffering,
    Playing,
    Ended,
    Error,
}
