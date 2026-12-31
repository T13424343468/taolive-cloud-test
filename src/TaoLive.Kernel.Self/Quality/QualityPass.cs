using TaoLive.Kernel.Self.Decoding;

namespace TaoLive.Kernel.Self.Quality;

/// <summary>
/// 自研内核 M4：画质引擎直通口。
/// 一接口一入参一出参：帧进、帧出。默认直通（原帧过手不动）；
/// 画质引擎（插帧/超分/修色）就绪后从直通换成引擎后端，管线其余不动。
/// </summary>
public interface IQualityEnginePass
{
    /// <summary>帧级处理。返回处理后的帧（可原样返回=直通）。</summary>
    DecodedFrame Process(DecodedFrame frame);
}

/// <summary>直通后端：原帧过手不动（M4 最小闭环口径，引擎接入前保管线可验）。</summary>
public sealed class PassthroughQualityPass : IQualityEnginePass
{
    public DecodedFrame Process(DecodedFrame frame) => frame;
}
