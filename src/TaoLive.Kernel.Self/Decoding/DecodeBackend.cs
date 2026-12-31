/// <summary>
/// 自研内核 M2：解码出画层。
/// 口径：解码后端可插拔——真机走系统硬解（MediaCodec），沙箱验证走外部解码进程，
/// 内核侧逻辑（帧环、PTS 排序、迟帧丢弃、出画）与后端无关，全量可测。
/// </summary>
namespace TaoLive.Kernel.Self.Decoding;

/// <summary>解码出的一帧。Buffer 归内核所有，出画后由内核回收。</summary>
public readonly struct DecodedFrame
{
    public DecodedFrame(ulong pts90k, int width, int height, byte[] buffer, Action? renderToSurface = null, Action? discardOutput = null)
    {
        Pts90k = pts90k;
        Width = width;
        Height = height;
        Buffer = buffer;
        RenderToSurface = renderToSurface;
        DiscardOutput = discardOutput;
    }

    /// <summary>显示时间戳（90kHz 时钟）。</summary>
    public ulong Pts90k { get; }

    public int Width { get; }
    public int Height { get; }

    /// <summary>原始像素（沙箱后端=RGB24；真机硬解后端=空，出画走 RenderToSurface 直贴屏）。</summary>
    public byte[] Buffer { get; }

    /// <summary>硬解出画动作（源内核 MediaCodecVideoRenderer.renderOutputBuffer 口径：
    /// releaseOutputBuffer(index, render=true) 直贴屏）。空=沙箱 RGB 路径（Buffer 已含像素）；
    /// 非空=真机硬解路径，内核 Paint 裁决放行时调用，DropLate 裁决时丢弃（releaseOutputBuffer(index,false)）。
    /// 出画时机裁决权归内核（统一闸/音画同步口径不变），后端只执行。</summary>
    public Action? RenderToSurface { get; }

    /// <summary>硬解弃帧动作（源内核 releaseOutputBuffer(index, render=false) 口径）：
    /// 迟帧/统一闸扣帧沿归还解码器输出缓冲，不贴屏。空=沙箱路径无需归还。</summary>
    public Action? DiscardOutput { get; }

    public double PtsSeconds => Pts90k / 90000.0;
}

/// <summary>视频样本（源内核样本队列口径）：一段 ES 载荷 + 其 PES PTS。解码器按序整段吃。</summary>
public readonly record struct VideoSample(byte[] Data, ulong Pts90k);

/// <summary>解码后端抽象。真机=硬解后端；沙箱=外部解码进程后端。帧流式产出，内存恒定单帧（直播不积压口径）。</summary>
public interface IDecodeBackend
{
    /// <summary>喂一段已解复用的视频样本（按 PTS 升序），逐帧产出（惰性，消费一帧解一帧）。</summary>
    IEnumerable<DecodedFrame> DecodeVideo(IReadOnlyList<VideoSample> samples);

    /// <summary>解码音频为 PCM（采样率、声道数由后端声明）。</summary>
    IEnumerable<DecodedAudio> DecodeAudio(byte[] data, ulong firstPts90k);

    int AudioSampleRate { get; }
    int AudioChannels { get; }

    void Dispose();
}

/// <summary>解码出的音频段（PCM）。</summary>
public readonly struct DecodedAudio
{
    public DecodedAudio(ulong pts90k, short[] pcm)
    {
        Pts90k = pts90k;
        Pcm = pcm;
    }

    public ulong Pts90k { get; }
    public short[] Pcm { get; }

    public double PtsSeconds => Pts90k / 90000.0;
}
