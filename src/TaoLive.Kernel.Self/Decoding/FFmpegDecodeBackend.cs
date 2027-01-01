using System.Diagnostics;

namespace TaoLive.Kernel.Self.Decoding;

/// <summary>
/// 沙箱解码后端：常驻 ffmpeg 解码进程把 TS 分片 ES 解成原始帧，流式逐帧产出。
/// 真机换硬解后端，本类不进真机包。
/// 口径（趟 vc123 零出画探针实锤）：旧口径每批/每 PES 起一个 ffmpeg 进程，起进程 ~300ms——
/// 音频一路每拍 ~5 个 PES 就吃掉 ~1.5s 锁时间，视频帧全被判迟帧（painted=4/dropped=80 幻灯片）；
/// 且中段切片（无 SPS/PPS/IDR）在新进程里丢解码器状态整批解不出。改常驻进程：
/// 解码器状态跨批保持（对齐真机 MediaCodec 语义，中段切片照常解出），
/// 批同步=输出静默窗（定长记录流式读，断流即批尾；音频微批不逐 PES 等静默，不占解码节拍）。
/// 进程意外退场=本批零帧语义收尾（对齐真机 MediaCodec「解不出先不出」），下批懒重启。
/// </summary>
public sealed class FFmpegDecodeBackend : IDecodeBackend
{
    public int AudioSampleRate => 48000;
    public int AudioChannels => 2;

    private readonly string _ffmpegPath;
    private PersistentDecoder? _video;
    private PersistentDecoder? _audio;
    private readonly object _lock = new();

    /// <summary>视频批读静默窗（毫秒）：输出断流此时长即本批结束。20ms 拍距下批读总耗时要压在拍内，静默窗取小。</summary>
    private const int VideoQuietMs = 10;

    /// <summary>首数据等待上限（毫秒）：解码器起播/探测期兜底，防死等。</summary>
    private const int FirstDataMs = 250;

    /// <summary>音频微批读窗（毫秒）：音频不逐 PES 等静默（每拍 ~5 个 PES 会吃满解码节拍），
    /// 只取即刻可读输出，积压交后续调用追平（解码吞吐远超实时，稳态滞后个位毫秒）。</summary>
    private const int AudioPeekMs = 0;

    public FFmpegDecodeBackend(string ffmpegPath = "ffmpeg") => _ffmpegPath = ffmpegPath;

    public IEnumerable<DecodedFrame> DecodeVideo(IReadOnlyList<VideoSample> samples)
    {
        if (samples.Count == 0) yield break;

        // 样本队列拼回 ES（源内核样本队列口径：解码器整段吃）；PTS 取首样本（帧级 PTS 由 25fps 口径推算）
        ulong pts = samples[0].Pts90k;
        var es = new byte[samples.Sum(s => s.Data.Length)];
        int off = 0;
        foreach (var s in samples)
        {
            Buffer.BlockCopy(s.Data, 0, es, off, s.Data.Length);
            off += s.Data.Length;
        }

        // RGB24 逐帧流式读：攒够一帧吐一帧，内存恒定单帧（直播不积压口径）
        int frameBytes = 1920 * 1080 * 3;
        lock (_lock)
        {
            _video ??= new PersistentDecoder(_ffmpegPath,
                "-v error -probesize 32 -analyzeduration 0 -f h264 -i pipe:0 -an -f rawvideo -pix_fmt rgb24 pipe:1");
            foreach (var record in _video.Feed(es, frameBytes, VideoQuietMs, FirstDataMs))
            {
                yield return new DecodedFrame(pts, 1920, 1080, record);
                pts += 90000 / 25; // 25fps 口径
            }
        }
    }

    public IEnumerable<DecodedAudio> DecodeAudio(byte[] data, ulong firstPts90k)
    {
        int chunkBytes = AudioSampleRate / 50 * AudioChannels * 2; // 20ms 块
        ulong pts = firstPts90k;
        lock (_lock)
        {
            _audio ??= new PersistentDecoder(_ffmpegPath,
                "-v error -probesize 32 -analyzeduration 0 -f aac -i pipe:0 -vn -f s16le -acodec pcm_s16le -ar 48000 -ac 2 pipe:1");
            foreach (var record in _audio.Feed(data, chunkBytes, AudioPeekMs, FirstDataMs))
            {
                var pcm = new short[chunkBytes / 2];
                for (int i = 0; i < pcm.Length; i++)
                    pcm[i] = (short)(record[i * 2] | (record[i * 2 + 1] << 8));
                yield return new DecodedAudio(pts, pcm);
                pts += (ulong)(AudioSampleRate / 50) * 90000 / (ulong)AudioSampleRate;
            }
        }
    }

    public void Dispose()
    {
        lock (_lock)
        {
            _video?.Dispose();
            _audio?.Dispose();
            _video = null;
            _audio = null;
        }
    }

    /// <summary>常驻解码进程：ES 从 stdin 进、定长记录从 stdout 出，批同步=静默窗。
    /// 解码器状态跨批保持（中段切片不再丢状态）；进程退场=零帧收尾，下批懒重启。</summary>
    private sealed class PersistentDecoder : IDisposable
    {
        private readonly string _fileName;
        private readonly string _args;
        private Process? _proc;
        private Task<int>? _pendingRead;
        private readonly byte[] _readBuf = new byte[64 * 1024];
        private List<byte>? _carry;   // 跨批记录余数（定长记录对齐不丢字节）

        public PersistentDecoder(string ffmpegPath, string args)
        {
            _fileName = ffmpegPath;
            _args = args;
        }

        /// <summary>喂一段 ES，产出本批解出的完整定长记录（惰性，消费一段读一段）。
        /// 输入后台任务写、输出并行读（趟 vc123 抢喂实锤：大块 ES 先写后读撞管道互锁——
        /// stdin 64KB 写满后 ffmpeg 停在读输入等 stdout 排水，Write 永不返回=死锁；
        /// 批界=输入写完+输出静默，写没完不判批尾，读排水解开互锁）。</summary>
        public IEnumerable<byte[]> Feed(byte[] es, int recordBytes, int quietMs, int firstDataMs)
        {
            EnsureProcess();
            if (_proc is null) yield break;   // 起进程失败：本批零帧收尾，下批重试

            var stdin = _proc.StandardInput.BaseStream;
            bool? writeOk = null;   // null=写未完 true=写完 false=管道断
            var writeTask = System.Threading.Tasks.Task.Run(() =>
            {
                try { stdin.Write(es, 0, es.Length); stdin.Flush(); writeOk = true; }
                catch { writeOk = false; }   // 管道断（进程退场）：零帧收尾，下批懒重启
            });

            _carry ??= new List<byte>(recordBytes * 2);
            bool gotData = false;
            var wait = System.Diagnostics.Stopwatch.StartNew();
            while (true)
            {
                var chunk = ReadChunk(gotData ? quietMs : firstDataMs, out bool eof);
                if (eof) { Kill(); yield break; }   // 进程退场：零帧收尾，下批懒重启
                if (chunk is null)
                {
                    if (writeOk == false) { Kill(); yield break; }   // 写端断：零帧收尾，下批懒重启
                    if (gotData && writeOk == true) break;   // 输入写完+输出静默=批尾（写没完不判批尾，防写读互锁）
                    if (!gotData && (quietMs <= 0 || wait.ElapsedMilliseconds >= firstDataMs)) break;   // 首数据等待有界：解码器探测期兜底，不锁死解码节拍
                    continue;
                }
                gotData = true;
                _carry.AddRange(chunk);
                while (_carry.Count >= recordBytes)
                {
                    yield return _carry.GetRange(0, recordBytes).ToArray();
                    _carry.RemoveRange(0, recordBytes);
                }
            }
            if (writeOk is null) writeTask.Wait(200);   // 微批早退：等写收尾（小块写微秒级），防下批写交错
            if (writeOk == false) Kill();   // 写端断：进程已亡，下批懒重启
        }

        /// <summary>读一段输出（超时返回 null）；eof=true 表示进程输出关（退场）。
        /// 未完成的读挂账复用（同一流禁止并发读）。</summary>
        private byte[]? ReadChunk(int timeoutMs, out bool eof)
        {
            eof = false;
            if (_proc is null) { eof = true; return null; }
            _pendingRead ??= _proc.StandardOutput.BaseStream.ReadAsync(_readBuf, 0, _readBuf.Length);
            if (!_pendingRead.Wait(timeoutMs)) return null;   // 静默/未就绪
            int n = _pendingRead.Result;
            _pendingRead = null;
            if (n == 0) { eof = true; return null; }
            var chunk = new byte[n];
            Buffer.BlockCopy(_readBuf, 0, chunk, 0, n);
            return chunk;
        }

        private void EnsureProcess()
        {
            if (_proc is not null && !_proc.HasExited) return;
            Kill();
            try
            {
                var psi = new ProcessStartInfo(_fileName, _args)
                {
                    RedirectStandardInput = true,
                    RedirectStandardOutput = true,
                    RedirectStandardError = false,
                    UseShellExecute = false,
                };
                _proc = Process.Start(psi);
                _pendingRead = null;
                _carry = null;
            }
            catch
            {
                _proc = null;   // 起进程失败：零帧收尾，下批重试
            }
        }

        private void Kill()
        {
            try { if (_proc is not null && !_proc.HasExited) _proc.Kill(); } catch { /* 收尾不掩盖主流程 */ }
            try { _proc?.Dispose(); } catch { /* 收尾不掩盖主流程 */ }
            _proc = null;
            _pendingRead = null;
            _carry = null;
        }

        public void Dispose() => Kill();
    }
}
