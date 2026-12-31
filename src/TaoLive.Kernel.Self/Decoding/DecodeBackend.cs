/// <summary>
/// 自研内核 M2：解码出画层。
/// 口径：解码后端可插拔——真机走系统硬解（MediaCodec），沙箱验证走外部解码进程，
/// 内核侧逻辑（帧环、PTS 排序、迟帧丢弃、出画）与后端无关，全量可测。
/// </summary>
namespace TaoLive.Kernel.Self.Decoding;

/// <summary>解码出的一帧。Buffer 归内核所有，出画后由内核回收。</summary>
public readonly struct DecodedFrame
{
    public DecodedFrame(ulong pts90k, int width, int height, byte[] buffer)
    {
        Pts90k = pts90k;
        Width = width;
        Height = height;
        Buffer = buffer;
    }

    /// <summary>显示时间戳（90kHz 时钟）。</summary>
    public ulong Pts90k { get; }

    public int Width { get; }
    public int Height { get; }

    /// <summary>原始像素（沙箱后端=RGB24；真机硬解后端=可用 GPU 纹理句柄替换）。</summary>
    public byte[] Buffer { get; }

    public double PtsSeconds => Pts90k / 90000.0;
}

/// <summary>解码后端抽象。真机=硬解后端；沙箱=外部解码进程后端。帧流式产出，内存恒定单帧（直播不积压口径）。</summary>
public interface IDecodeBackend
{
    /// <summary>喂一段已解复用的音视频数据，按 PTS 升序逐帧产出（惰性，消费一帧解一帧）。</summary>
    IEnumerable<DecodedFrame> DecodeVideo(byte[] data, ulong firstPts90k);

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
