using Android.Media;
using Android.Views;
using TaoLive.Kernel.Self.Decoding;

namespace TaoLive.Kernel.Android;

/// <summary>
/// 自研内核 M2 真机硬解后端：按源内核 MediaCodecRenderer.java / MediaCodecVideoRenderer.java
/// （Media3 1.11.1，libraries/exoplayer/.../mediacodec/ 与 .../video/）同步模式语义移植，
/// C# 直调安卓 MediaCodec：
/// configure(解码器, Surface)→start→样本逐段 queueInputBuffer（对齐 TsDemuxer 视频包，
/// 每样本带自身 PES PTS）→dequeueOutputBuffer→格式变更记账（真实宽高）→
/// 出画=releaseOutputBuffer(index, render:true) 直贴屏（源内核 renderOutputBuffer 口径）→
/// 弃帧=releaseOutputBuffer(index, render:false)（源内核 2298/2312 行口径）。
/// 挂面与主线程口径对齐 ExoPlayerKernel.cs：Surface 由壳层主线程持有传入，后端不碰窗口管理；
/// 出画时机裁决权归内核（统一闸/音画同步），后端只执行贴屏/弃帧。
/// 直播口径砍掉：EOS 流尾语义（直播无尾）、异步适配器（同步模式全测可覆盖）、
/// DRM/隧道模式/多解码器回退（IPTV 直播用不上）。
/// 错误口径：CodecException 不静默——抛出交上层换源（对齐拉流层坏票口径）。
/// </summary>
public sealed class MediaCodecDecodeBackend : IDecodeBackend
{
    /// <summary>视频解码 MIME（0x1B=video/avc，0x24=video/hevc；由装配侧按 PMT 流类型落）。</summary>
    public string VideoMimeType { get; set; } = "video/avc";

    /// <summary>音频解码 MIME（0x0F=AAC ADTS → audio/mp4a-latm）。</summary>
    public string AudioMimeType { get; set; } = "audio/mp4a-latm";

    public int AudioSampleRate { get; private set; } = 48000;
    public int AudioChannels { get; private set; } = 2;

    private Surface? _surface;   // 真机出画面（统一闸口径：内核 Paint 裁决才贴屏）
    private MediaCodec? _videoCodec;
    private MediaCodec? _audioCodec;
    /// <summary>解码前占位（真实宽高随输出格式变更记账，源内核 onOutputFormatChanged 口径）。
    /// 分辨率全档位口径（老板 2027-01-01 令）：320p~8K 按流实际尺寸参数化支持，此处只作解码器
    /// configure 的初始提示值，不设档位上限——真实尺寸以输出格式变更为准（8K=7680x4320 同账）。</summary>
    public int InitialVideoWidth { get; set; } = 1920;
    public int InitialVideoHeight { get; set; } = 1080;

    private int _videoWidth = 1920;   // 解码前占位（真实宽高随输出格式变更记账）
    private int _videoHeight = 1080;
    private int _pendingOutputIndex = -1;   // 在手未裁决的输出缓冲（防泄漏账）

    public MediaCodecDecodeBackend(Surface? surface) => _surface = surface;

    public MediaCodecDecodeBackend() { }

    /// <summary>热态换面（挂面沿/摘面沿）：更新解码目标面，已建解码器整只释放，下拍按新面重建。</summary>
    public void SetSurface(Surface? surface)
    {
        if (ReferenceEquals(_surface, surface)) return;
        _surface = surface;
        Reset();
    }

    /// <summary>换源沿清账（源内核 MediaCodecRenderer.releaseCodec 口径）：解码器整只释放重建，账随清。</summary>
    public void Reset()
    {
        ReleaseVideoCodec();
        ReleaseAudioCodec();
        _pendingOutputIndex = -1;
    }

    public IEnumerable<DecodedFrame> DecodeVideo(IReadOnlyList<VideoSample> samples)
    {
        if (samples.Count == 0) yield break;

        foreach (var sample in samples)
        {
            DecodedFrame[] frames;
            try
            {
                EnsureVideoCodec();
                var codec = _videoCodec!;
                var info = new MediaCodec.BufferInfo();
                QueueSample(codec, sample.Data, sample.Pts90k);
                // 出一拍输出（源内核 drainOutputBuffer 口径：喂一段排一拍，不空转不积压）
                var list = new List<DecodedFrame>();
                list.AddRange(DrainVideoOutputs(codec, info));
                // 段尾再排一拍：解码器内部可能还有攒着的帧（直播口径=追实时，排干不拖段）
                list.AddRange(DrainVideoOutputs(codec, info, drainAll: true));
                frames = list.ToArray();
            }
            catch (MediaCodec.CodecException) { Reset(); throw; }   // 解码器异常：整只释放重建，交上层换源（不自留死解码器）
            catch (Java.Lang.IllegalStateException) { Reset(); throw; }   // 解码器非法态（趟53032664773 getBufferAndFormat 同族）：释放重建再抛
            catch (InvalidOperationException) { Reset(); throw; }   // 排队超时/缓冲缺失：同口径释放重建再抛
            foreach (var frame in frames)
                yield return frame;
        }
    }

    /// <summary>样本入队（源内核 queueInputBuffer 口径）：按输入缓冲容量切块，续块同 PTS。
    /// 取输入缓冲走有界重试口径（趟53032664773 实锤：见负数一律秒抛→换源风暴）。</summary>
    private void QueueSample(MediaCodec codec, byte[] data, ulong pts90k)
    {
        long ptsUs = (long)(pts90k / 90m);   // 90kHz → µs
        int offset = 0;
        while (offset < data.Length)
        {
            int index = DequeueInputWithRetry(codec);
            using var inputBuffer = codec.GetInputBuffer(index) ?? throw new InvalidOperationException("解码器输入缓冲缺失");
            int capacity = inputBuffer.Capacity();
            int size = Math.Min(capacity, data.Length - offset);
            inputBuffer.Clear();
            inputBuffer.Put(data, offset, size);
            codec.QueueInputBuffer(index, 0, size, ptsUs, MediaCodecBufferFlags.None);
            offset += size;
        }
    }

    /// <summary>输入缓冲有界重试（趟53032664773 口径）：-2=输入格式变更沿（直接重试）；
    /// -1=暂无缓冲（有界重试，预算 500ms 后才判真超时交上层换源），不再见负就秒抛引发换源风暴。</summary>
    private int DequeueInputWithRetry(MediaCodec codec)
    {
        int waitedUs = 0;
        while (true)
        {
            int index = codec.DequeueInputBuffer(DefaultDequeueTimeoutUs);
            if (index >= 0) return index;
            if (index == (int)MediaCodecInfoState.OutputFormatChanged)
                continue;   // 输入格式变更哨兵：无缓冲可取，直接重试
            waitedUs += DefaultDequeueTimeoutUs;
            if (waitedUs >= InputRetryBudgetUs)
                throw new InvalidOperationException("解码器输入排队超时（直播不积压口径，交上层换源）");
        }
    }

    /// <summary>排输出（源内核 drainOutputBuffer 口径）：格式变更记账、帧产出（出画/弃帧动作随帧带出）。</summary>
    private IEnumerable<DecodedFrame> DrainVideoOutputs(MediaCodec codec, MediaCodec.BufferInfo info, bool drainAll = false)
    {
        while (true)
        {
            DiscardPendingOutput(codec);   // 上一帧未裁决（防御性）：先归还再排，防解码器停摆
            int index = codec.DequeueOutputBuffer(info, drainAll ? DefaultDequeueTimeoutUs : 0);
            if (index == (int)MediaCodecInfoState.TryAgainLater)
                yield break;   // 暂无输出：本拍收工
            if (index == (int)MediaCodecInfoState.OutputBuffersChanged)
                continue;   // 输出缓冲集变更哨兵（趟53032664773 口径）：无帧可出，继续排，不落假帧
            if (index == (int)MediaCodecInfoState.OutputFormatChanged)
            {
                // 格式变更（源内核 onOutputFormatChanged 口径）：真实宽高记账。
                // 无参重取格式（趟53032664773 实锤：带参重载在负哨兵上走 getBufferAndFormat 校验抛 IllegalState）
                using var format = codec.OutputFormat!;   // 属性=无参 getOutputFormat()（绑定口径）
                _videoWidth = format.ContainsKey(MediaFormat.KeyWidth) ? format.GetInteger(MediaFormat.KeyWidth) : _videoWidth;
                _videoHeight = format.ContainsKey(MediaFormat.KeyHeight) ? format.GetInteger(MediaFormat.KeyHeight) : _videoHeight;
                continue;
            }

            // 输出帧在手：出画/弃帧动作随帧带出，裁决权归内核（统一闸/音画同步口径）
            ulong pts90k = (ulong)System.Math.Max(0, info.PresentationTimeUs) * 90;
            int frameIndex = index;
            _pendingOutputIndex = frameIndex;   // 在手账：出画/弃帧动作归还时清，防二次归还
            var render = MakeRenderAction(codec, frameIndex);
            var discard = MakeDiscardAction(codec, frameIndex);
            yield return new DecodedFrame(pts90k, _videoWidth, _videoHeight, Array.Empty<byte>(), render, discard);
        }
    }

    /// <summary>归还在手未裁决的输出缓冲（releaseOutputBuffer(index, false) 口径），幂等。</summary>
    private void DiscardPendingOutput(MediaCodec codec)
    {
        if (_pendingOutputIndex < 0) return;
        int index = _pendingOutputIndex;
        _pendingOutputIndex = -1;
        try { codec.ReleaseOutputBuffer(index, false); }
        catch { /* 缓冲已归还等竞态：收口不掩盖主流程 */ }
    }

    /// <summary>出画动作（源内核 renderOutputBuffer 口径）：releaseOutputBuffer(index, render=true) 直贴屏。
    /// 幂等：已归还的缓冲不再二次归还（防 IllegalState）。</summary>
    private Action MakeRenderAction(MediaCodec codec, int index) => () =>
    {
        if (_pendingOutputIndex != index) return;
        _pendingOutputIndex = -1;
        try { codec.ReleaseOutputBuffer(index, true); }
        catch (MediaCodec.CodecException) { throw; }   // 解码器异常不静默：交上层换源
        catch { /* 缓冲已归还等竞态：出画动作幂等收口 */ }
    };

    /// <summary>弃帧动作（源内核 releaseOutputBuffer(index, false) 口径）：归还缓冲不贴屏。幂等。</summary>
    private Action MakeDiscardAction(MediaCodec codec, int index) => () =>
    {
        if (_pendingOutputIndex != index) return;
        _pendingOutputIndex = -1;
        try { codec.ReleaseOutputBuffer(index, false); }
        catch { /* 缓冲已归还等竞态：弃帧动作幂等收口 */ }
    };

    private void EnsureVideoCodec()
    {
        if (_videoCodec is not null) return;
        var codec = MediaCodec.CreateDecoderByType(VideoMimeType)
            ?? throw new InvalidOperationException($"设备无 {VideoMimeType} 硬解解码器（交上层换源/软解兜底）");
        try
        {
            using var format = MediaFormat.CreateVideoFormat(VideoMimeType, InitialVideoWidth, InitialVideoHeight)!;
            codec.Configure(format, _surface, null, MediaCodecConfigFlags.None);
            codec.Start();
            SelfKernel.TraceSink?.Invoke($"[自研内核] 解码器建面：面={(_surface is null ? "空(无面解码=屏必黑)" : $"0x{_surface.Handle:x}")} mime={VideoMimeType}");   // vc125 面身份账：解码器建在哪个面，一眼定黑屏
        }
        catch
        {
            try { codec.Release(); } catch { /* 收口不掩盖主错 */ }
            throw;
        }
        _videoCodec = codec;
    }

    // —— 音频解码（AAC ADTS → PCM）：接口完整口径，播放接线随 M3 音频出口批 ————————

    public IEnumerable<DecodedAudio> DecodeAudio(byte[] data, ulong firstPts90k)
    {
        if (data.Length == 0) yield break;
        EnsureAudioCodec();
        var codec = _audioCodec!;
        var info = new MediaCodec.BufferInfo();
        try { QueueSample(codec, data, firstPts90k); }
        catch (Java.Lang.IllegalStateException) { Reset(); throw; }   // 解码器非法态：释放重建再抛（与视频同口径）
        catch (InvalidOperationException) { Reset(); throw; }

        ulong pts = firstPts90k;
        while (true)
        {
            int index = codec.DequeueOutputBuffer(info, DefaultDequeueTimeoutUs);
            if (index == (int)MediaCodecInfoState.TryAgainLater) yield break;
            if (index == (int)MediaCodecInfoState.OutputBuffersChanged) continue;   // 输出缓冲集变更哨兵：继续排（与视频同口径）
            if (index == (int)MediaCodecInfoState.OutputFormatChanged)
            {
                // 无参重取格式（带参重载在负哨兵上抛 IllegalState，趟53032664773 同族）
                using var format = codec.OutputFormat!;   // 属性=无参 getOutputFormat()（绑定口径）
                AudioSampleRate = format.ContainsKey(MediaFormat.KeySampleRate) ? format.GetInteger(MediaFormat.KeySampleRate) : AudioSampleRate;
                AudioChannels = format.ContainsKey(MediaFormat.KeyChannelCount) ? format.GetInteger(MediaFormat.KeyChannelCount) : AudioChannels;
                continue;
            }
            using var outBuffer = codec.GetOutputBuffer(index);
            if (outBuffer is null) { codec.ReleaseOutputBuffer(index, false); continue; }
            int size = info.Size;
            var pcm = new short[size / 2];
            var bytes = new byte[size];
            outBuffer.Position(info.Offset);
            outBuffer.Get(bytes, 0, size);
            for (int i = 0; i < pcm.Length; i++)
                pcm[i] = (short)(bytes[i * 2] | (bytes[i * 2 + 1] << 8));
            codec.ReleaseOutputBuffer(index, false);
            yield return new DecodedAudio(pts, pcm);
            pts += (ulong)((long)pcm.Length / Math.Max(1, AudioChannels) * 90000 / Math.Max(1, AudioSampleRate));
        }
    }

    private void EnsureAudioCodec()
    {
        if (_audioCodec is not null) return;
        var codec = MediaCodec.CreateDecoderByType(AudioMimeType)
            ?? throw new InvalidOperationException("设备无 AAC 硬解解码器");
        try
        {
            using var format = MediaFormat.CreateAudioFormat(AudioMimeType, AudioSampleRate, AudioChannels)!;
            format.SetInteger(MediaFormat.KeyIsAdts, 1);   // TS 里 AAC 是 ADTS 裸流（源内核 TsExtractor 同口径）
            codec.Configure(format, null, null, MediaCodecConfigFlags.None);
            codec.Start();
        }
        catch
        {
            try { codec.Release(); } catch { /* 收口不掩盖主错 */ }
            throw;
        }
        _audioCodec = codec;
    }

    private void ReleaseVideoCodec()
    {
        if (_videoCodec is null) return;
        try { _videoCodec.Stop(); } catch { /* 收口不掩盖主流程 */ }
        try { _videoCodec.Release(); } catch { /* 收口不掩盖主流程 */ }
        try { _videoCodec.Dispose(); } catch { /* 收口不掩盖主流程 */ }
        _videoCodec = null;
    }

    private void ReleaseAudioCodec()
    {
        if (_audioCodec is null) return;
        try { _audioCodec.Stop(); } catch { /* 收口不掩盖主流程 */ }
        try { _audioCodec.Release(); } catch { /* 收口不掩盖主流程 */ }
        try { _audioCodec.Dispose(); } catch { /* 收口不掩盖主流程 */ }
        _audioCodec = null;
    }

    private const int DefaultDequeueTimeoutUs = 10_000;   // 10ms（源内核同步模式排空拍口径）
    private const int InputRetryBudgetUs = 500_000;   // 输入缓冲有界重试预算 500ms（超预算才判真超时）

    public void Dispose()
    {
        ReleaseVideoCodec();
        ReleaseAudioCodec();
    }
}
