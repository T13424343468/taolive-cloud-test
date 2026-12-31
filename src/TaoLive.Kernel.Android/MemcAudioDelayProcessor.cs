using Java.Nio;
using AndroidX.Media3.Common;
using AndroidX.Media3.Common.Audio;

namespace TaoLive.Kernel.Android;

/// <summary>
/// MEMC 显示滞后音频对齐（vc68，老板令「先插好再上画」）：视频侧真帧进环晚 MemcDisplayLagMs 出画，
/// 音频必须同延迟，否则口型差一秒。挂在内核音频链上的延迟处理器——PCM 进队，等满延迟量后按序放出
/// （启动期队列不足补静音，时间线照走）。字节级延迟与编码无关（16bit/float 按每帧字节数折算）。
/// 延迟量 0=透传零开销（非 MEMC 场景不受影响）。实例随播放器走，换台重建即清队列。
/// </summary>
public sealed class MemcAudioDelayProcessor : BaseAudioProcessor
{
    private readonly int _delayMs;
    private readonly object _gate = new();
    private readonly System.Collections.Generic.Queue<byte[]> _chunks = new();
    private long _queuedBytes;                        // 队列现存字节
    private int _headOffset;                          // 队头块已消费字节（部分消费余量留队头，防挪队尾乱序）
    private long _bytesPerMs = 1;                     // 每毫秒字节数（OnConfigure 算）
    private long _targetBytes;                        // 延迟窗总字节（delayMs × bytesPerMs）
    private bool _active;                             // 配置成功才收流
    private byte[]? _scratch;                         // 输出搬运暂存（音频线程串行，实例私有免池）

    public MemcAudioDelayProcessor(int delayMs) => _delayMs = System.Math.Max(0, delayMs);

    protected override AudioProcessorAudioFormat OnConfigure(AudioProcessorAudioFormat? inputAudioFormat)
    {
        try
        {
            var fmt = inputAudioFormat ?? throw new ArgumentNullException(nameof(inputAudioFormat));
            int bytesPerSample = fmt.Encoding switch
            {
                AndroidX.Media3.Common.C.EncodingPcmFloat => 4,
                AndroidX.Media3.Common.C.EncodingPcm24bit => 3,
                AndroidX.Media3.Common.C.EncodingPcm32bit => 4,
                _ => 2, // EncodingPcm16bit 及兜底：按 16bit 折算
            };
            int channels = System.Math.Max(1, fmt.ChannelCount);
            int sampleRate = System.Math.Max(1, fmt.SampleRate);
            lock (_gate)
            {
                _bytesPerMs = (long)sampleRate * channels * bytesPerSample / 1000;
                _targetBytes = _bytesPerMs * _delayMs;
                _queuedBytes = 0;
                _headOffset = 0;
                _chunks.Clear();
            }
            _active = _delayMs > 0;
            return fmt; // 同规格进出（延迟不改格式）
        }
        catch { _active = false; return inputAudioFormat!; }
    }

    public override bool IsActive => _active;

    public override void QueueInput(ByteBuffer? input)
    {
        if (input is null) throw new ArgumentNullException(nameof(input));
        int len = input.Remaining();
        if (!_active || _delayMs <= 0)
        {
            // 透传：零延迟口径（非 MEMC 场景零开销）
            var pass = ReplaceOutputBuffer(len);
            pass!.Put(input);
            pass.Flip();
            return;
        }
        if (len == 0)
        {
            ReplaceOutputBuffer(0)!.Flip(); // 空轮询交空出（同闸门口径）
            return;
        }
        // 入队本块
        var chunk = new byte[len];
        input.Get(chunk); // 消费输入（契约：输入须吃干）
        bool windowFull;
        lock (_gate)
        {
            _chunks.Enqueue(chunk);
            _queuedBytes += len;
            windowFull = _queuedBytes >= _targetBytes;   // 延迟窗闸（vc68 口径「等满延迟量后按序放出」）：
        }                                                // 窗未满不出队（启动期补静音，时间线照走）；
                                                         // 窗满后每拍入=出，窗口恒满=恒定延迟 _delayMs
        // 出队等长数据：从队头取 len 字节；窗未满（启动期延迟窗未满）补静音
        var outBuf = ReplaceOutputBuffer(len)!;
        int produced = 0;
        if (windowFull)
        {
            lock (_gate)
            {
                while (produced < len && _chunks.Count > 0)
                {
                    var head = _chunks.Peek();
                    int avail = head.Length - _headOffset;
                    int take = System.Math.Min(avail, len - produced);
                    if (_scratch is null || _scratch.Length < take) _scratch = new byte[take];
                    System.Array.Copy(head, _headOffset, _scratch, 0, take);
                    outBuf.Put(_scratch, 0, take);
                    produced += take;
                    _headOffset += take;
                    if (_headOffset >= head.Length) { _chunks.Dequeue(); _headOffset = 0; }   // 整块吃干才出队：余量留队头（原实现挪队尾=音频乱序）
                    _queuedBytes -= take;
                }
            }
        }
        if (produced < len)
        {
            // 启动期延迟窗未满：补静音（时间线照走，声音晚到即对齐）
            int silence = len - produced;
            var zeros = new byte[silence];
            outBuf.Put(zeros, 0, silence);
        }
        outBuf.Flip();
    }
}
