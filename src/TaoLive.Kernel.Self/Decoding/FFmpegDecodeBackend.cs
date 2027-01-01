using System.Diagnostics;
using System.Text;

namespace TaoLive.Kernel.Self.Decoding;

/// <summary>
/// 沙箱解码后端：调外部解码进程（ffmpeg）把 TS 分片解成原始帧，流式逐帧产出。
/// 真机换硬解后端，本类不进真机包。
/// 口径：解码失败不静默——抛出交上层换源（对齐拉流层坏列表口径）。
/// </summary>
public sealed class FFmpegDecodeBackend : IDecodeBackend
{
    public int AudioSampleRate => 48000;
    public int AudioChannels => 2;

    private readonly string _ffmpegPath;

    public FFmpegDecodeBackend(string ffmpegPath = "ffmpeg") => _ffmpegPath = ffmpegPath;

    public IEnumerable<DecodedFrame> DecodeVideo(IReadOnlyList<VideoSample> samples)
    {
        // 样本队列拼回 ES（源内核样本队列口径：解码器整段吃）；PTS 取首样本（帧级 PTS 由 25fps 口径推算）
        ulong pts = samples.Count > 0 ? samples[0].Pts90k : 0;
        var es = new byte[samples.Sum(s => s.Data.Length)];
        int off = 0;
        foreach (var s in samples)
        {
            Buffer.BlockCopy(s.Data, 0, es, off, s.Data.Length);
            off += s.Data.Length;
        }

        // RGB24 逐帧流式读：攒够一帧吐一帧，内存恒定单帧（直播不积压口径）
        int frameBytes = 1920 * 1080 * 3;
        var carry = new List<byte>(frameBytes * 2);
        foreach (var chunk in StreamDecode(es, $"-v error -an -f rawvideo -pix_fmt rgb24 -"))
        {
            carry.AddRange(chunk);
            while (carry.Count >= frameBytes)
            {
                var buf = carry.GetRange(0, frameBytes).ToArray();
                yield return new DecodedFrame(pts, 1920, 1080, buf);
                pts += 90000 / 25; // 25fps 口径
                carry.RemoveRange(0, frameBytes);
            }
        }
    }

    public IEnumerable<DecodedAudio> DecodeAudio(byte[] data, ulong firstPts90k)
    {
        int chunkBytes = AudioSampleRate / 50 * AudioChannels * 2; // 20ms 块
        ulong pts = firstPts90k;
        foreach (var chunk in StreamDecode(data, $"-v error -vn -f s16le -acodec pcm_s16le -"))
        {
            if (chunk.Length < chunkBytes) continue;
            var pcm = new short[chunkBytes / 2];
            for (int i = 0; i < pcm.Length; i++)
                pcm[i] = (short)(chunk[i * 2] | (chunk[i * 2 + 1] << 8));
            yield return new DecodedAudio(pts, pcm);
            pts += (ulong)(AudioSampleRate / 50) * 90000 / (ulong)AudioSampleRate;
        }
    }

    /// <summary>起解码进程，按块流式读标准输出；进程退出码非零抛错（坏流不静默）。</summary>
    private IEnumerable<byte[]> StreamDecode(byte[] data, string outputArgs)
    {
        var tmp = Path.Combine(Path.GetTempPath(), $"taokernel_{Guid.NewGuid():N}.es");
        Process? proc = null;
        try
        {
            File.WriteAllBytes(tmp, data.ToArray());
            var psi = new ProcessStartInfo(_ffmpegPath, $"-i \"{tmp}\" {outputArgs}")
            {
                RedirectStandardOutput = true,
                RedirectStandardError = true,
                UseShellExecute = false,
            };
            proc = Process.Start(psi)!;
            var stderr = new StringBuilder();
            proc.ErrorDataReceived += (_, e) => { if (e.Data is not null) stderr.AppendLine(e.Data); };
            proc.BeginErrorReadLine();

            var outStream = proc.StandardOutput.BaseStream;
            var buf = new byte[64 * 1024];
            int read;
            while ((read = outStream.Read(buf, 0, buf.Length)) > 0)
            {
                var chunk = new byte[read];
                Buffer.BlockCopy(buf, 0, chunk, 0, read);
                yield return chunk;
            }
            proc.WaitForExit(60000);
            if (proc.ExitCode != 0)
                throw new InvalidDataException($"解码失败（exit {proc.ExitCode}）：{stderr.ToString().Split('\n').FirstOrDefault()?.Trim()}");
        }
        finally
        {
            try { if (proc is not null && !proc.HasExited) proc.Kill(); } catch { /* 收尾不掩盖主流程 */ }
            try { File.Delete(tmp); } catch { /* 临时文件清理失败不掩盖主流程 */ }
        }
    }

    public void Dispose() { }
}
