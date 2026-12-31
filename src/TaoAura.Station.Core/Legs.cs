namespace TaoAura.Station.Core;

/// <summary>探测出的流信息。</summary>
public sealed record StreamInfo(int Width, int Height, double Fps, double DurationSec, int FrameCount);

/// <summary>
/// 分片编解码抽象（接线方案 M1）：引擎核心只认本口，不认 ffmpeg 也不认 MediaCodec。
/// 沙箱=进程调 ffmpeg（FfmpegSegmentCodec，exe 侧）；设备=MediaCodec 解码/编码+托管 TS 复用（Android 侧）。
/// 帧口径统一 yuv420p byte[]（w*h*3/2 字节），与腿接口同口径。
/// </summary>
public interface ISegmentCodec
{
    /// <summary>探流：从分片字节读宽高/帧率/时长/帧数。</summary>
    StreamInfo Probe(byte[] tsBytes);

    /// <summary>整段解码为 yuv420p 帧序列。</summary>
    List<byte[]> DecodeFrames(byte[] tsBytes, int w, int h);

    /// <summary>
    /// 帧序列+源音轨 → TS（视频重编；音频 loudnormAudio=true 走 -23 LUFS 归一重编，false 透传）。
    /// budgetMs&gt;0 为截止熔断：到点未编完返回 false（调用方透传兜底），零超时硬保底。
    /// </summary>
    bool EncodeFrames(IReadOnlyList<byte[]> frames, int w, int h, double fps,
        byte[] audioSrcTs, Stream outTs, bool loudnormAudio, int budgetMs);

    /// <summary>透传兜底：源分片音视频整片直拷（成片与源片逐比特一致）。</summary>
    void CopyPassthrough(byte[] srcTs, Stream outTs);
}

/// <summary>插帧腿接口（接线方案三腿探测）：统一 byte[]（yuv420p）进出，与引擎贪心单元口径一致。</summary>
public interface IInterpLeg
{
    /// <summary>腿名（Npu/GpuMemc/Cpu，账与降级记账用）。</summary>
    string Name { get; }

    /// <summary>贪心插帧一帧：a/b 为相邻两真帧（yuv420p），返回合成帧。</summary>
    byte[] Interp(byte[] a, byte[] b, int w, int h);
}

/// <summary>超分腿接口：单帧保比例放大到 (nw,nh)，yuv420p 进出。</summary>
public interface ISrLeg
{
    string Name { get; }

    /// <summary>单帧放大：输入 (w,h) 一帧，输出 (nw,nh) 一帧。</summary>
    byte[] Scale(byte[] frame, int w, int h, int nw, int nh);
}

/// <summary>
/// 降级腿（接线方案：腿故障运行期自动降级 NPU→GPU→CPU，降级记账不停摆）。
/// 按序尝试，主腿连续失败达阈值即切下一腿并记降级账；恢复探测不做（会话级一次性降级，防抖动）。
/// </summary>
public sealed class FallbackLeg<T> where T : notnull
{
    private readonly T[] _legs;
    private readonly string[] _names;
    private readonly Action<string>? _onDegrade;
    private int _active;
    private int _fails;

    public FallbackLeg(T[] legs, string[] names, Action<string>? onDegrade = null)
    {
        _legs = legs; _names = names; _onDegrade = onDegrade;
    }

    public string ActiveName => _names[_active];
    public int ActiveIndex => _active;

    public bool TryInvoke(Func<T, bool> call)
    {
        while (true)
        {
            try
            {
                bool ok = call(_legs[_active]);
                if (ok) { _fails = 0; return true; }
                // 腿返回 false=本次失败，计一次；连续超阈值降级
                if (++_fails >= 3 && _active < _legs.Length - 1)
                {
                    _active++;
                    _fails = 0;
                    _onDegrade?.Invoke(_names[_active]);
                }
                return false;
            }
            catch
            {
                if (++_fails >= 3 && _active < _legs.Length - 1)
                {
                    _active++;
                    _fails = 0;
                    _onDegrade?.Invoke(_names[_active]);
                }
                else if (_active >= _legs.Length - 1)
                {
                    return false; // 末腿仍败：调用方走兜底
                }
            }
        }
    }
}
