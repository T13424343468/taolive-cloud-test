using TaoLive.Kernel.Self.Decoding;
using TaoLive.Kernel.Self.Quality;
using TaoLive.Kernel.Self.Streaming;

namespace TaoLive.Kernel.Self.Playback;

/// <summary>
/// 自研内核播放管线（薄壳）：机制账全在 <see cref="LiveKernelEngine"/>（按源内核直播逻辑移植），
/// 本类只保留原管线门面（拉流→解包→解码→音画同步→画质→出画的调用路径不变）。
/// </summary>
public sealed class PlaybackPipeline
{
    private readonly LiveKernelEngine _engine;

    /// <summary>出画回调：真机=贴屏；沙箱=帧环记账。</summary>
    public Action<DecodedFrame>? OnFramePainted
    {
        get => _engine.OnFramePainted;
        set => _engine.OnFramePainted = value;
    }

    /// <summary>丢帧回调（迟帧追实时口径，账随内核走）。</summary>
    public Action<DecodedFrame>? OnFrameDropped
    {
        get => _engine.OnFrameDropped;
        set => _engine.OnFrameDropped = value;
    }

    /// <summary>出画帧账（自增）。</summary>
    public long PaintedFrames => _engine.PaintedFrames;

    /// <summary>迟帧丢弃账（自增）。</summary>
    public long DroppedFrames => _engine.DroppedFrames;

    public AvSyncClock Clock => _engine.Clock;

    /// <summary>移植后的直播机制账（统一闸/缓冲三档/换源清账等全在这里）。</summary>
    public LiveKernelEngine Engine => _engine;

    public PlaybackPipeline(IDecodeBackend decoder, IQualityEnginePass? quality = null)
    {
        _engine = new LiveKernelEngine(decoder, quality);
    }

    /// <summary>喂一段直播分片：解包→解码→同步裁决→画质→出画。返回本段出画帧数。</summary>
    public int FeedSegment(byte[] tsSegment) => _engine.FeedSegment(tsSegment);
}
