using System.Diagnostics;
using System.Net.Http;
using TaoAura.Station.Core;

namespace TaoAura.Station;

/// <summary>
/// TaoAura.Station —— 分片加工站沙箱验证口（引擎核心已抽库至 TaoAura.Station.Core，接线方案 M1）：
/// 本 exe 只留沙箱腿（ffmpeg 进程腿）与验证命令；加工核心/时钟/校准/账本全在核心库，与设备端同一份代码。
///
/// 用法：
///   live  &lt;m3u8&gt; [片数]   —— 直播进料，逐片加工出片（out/seg_*.ts + metrics.json）
///   verify &lt;ts文件&gt;        —— 丢帧对拍：隔帧丢弃后插帧复原，PSNR/SSIM 对拍原片
/// </summary>
public static class Program
{
    public static async Task<int> Main(string[] args)
    {
        if (args.Length == 0) { Usage(); return 1; }
        return args[0] switch
        {
            "live" => await RunLive(args.Length > 1 ? args[1] : "", args.Length > 2 ? int.Parse(args[2]) : 6),
            "verify" => RunVerify(args.Length > 1 ? args[1] : ""),
            "verify-sr" => RunVerifySr(args.Length > 1 ? args[1] : ""),
            "verify-audio" => RunVerifyAudio(args.Length > 1 ? args[1] : ""),
            _ => Usage()
        };
    }

    private static int Usage() { Console.WriteLine("用法: live <m3u8> [片数] | verify <ts> | verify-sr <ts> | verify-audio <ts>"); return 1; }

    // ───────────────────────── 沙箱腿（ffmpeg 进程腿，实现核心库腿接口） ─────────────────────────

    /// <summary>沙箱超分腿：ffmpeg lanczos 单帧放大（六圈口径原样）。</summary>
    private sealed class FfmpegSrLeg : ISrLeg
    {
        public string Name => "Cpu";

        public byte[] Scale(byte[] frame, int w, int h, int nw, int nh)
        {
            var outs = Ffmpeg.ScaleFrames(new[] { frame }, w, h, nw, nh);
            return outs[0];
        }
    }

    /// <summary>沙箱插帧腿：CPU 均值混合（Priority.InterpFrame，六圈口径原样）。</summary>
    private sealed class CpuInterpLeg : IInterpLeg
    {
        public string Name => "Cpu";
        public byte[] Interp(byte[] a, byte[] b, int w, int h) => Priority.InterpFrame(a, b);
    }

    /// <summary>沙箱编解码腿：ffmpeg 进程（探流/解码/编码/透传，六圈口径原样；临时文件走 out/）。</summary>
    private sealed class FfmpegSegmentCodec : ISegmentCodec
    {
        public global::TaoAura.Station.Core.StreamInfo Probe(byte[] tsBytes)
        {
            var tmp = Path.Combine("out", "probe_tmp.ts");
            File.WriteAllBytes(tmp, tsBytes);
            var info = Ffmpeg.Probe(tmp);
            File.Delete(tmp);
            return new global::TaoAura.Station.Core.StreamInfo(info.Width, info.Height, info.Fps, info.DurationSec, info.FrameCount);
        }

        public List<byte[]> DecodeFrames(byte[] tsBytes, int w, int h)
        {
            var tmp = Path.Combine("out", "decode_tmp.ts");
            File.WriteAllBytes(tmp, tsBytes);
            try { return Ffmpeg.DecodeFrames(tmp, w, h); }
            finally { File.Delete(tmp); }
        }

        public bool EncodeFrames(IReadOnlyList<byte[]> frames, int w, int h, double fps,
            byte[] audioSrcTs, Stream outTs, bool loudnormAudio, int budgetMs)
        {
            var inTmp = Path.Combine("out", "enc_in_tmp.ts");
            var outTmp = Path.Combine("out", "enc_out_tmp.ts");
            File.WriteAllBytes(inTmp, audioSrcTs);
            try
            {
                bool ok = Ffmpeg.EncodeTs(frames, w, h, fps, inTmp, outTmp, loudnormAudio, budgetMs);
                if (!ok) return false;
                using var fs = File.OpenRead(outTmp);
                fs.CopyTo(outTs);
                return true;
            }
            finally { File.Delete(inTmp); if (File.Exists(outTmp)) File.Delete(outTmp); }
        }

        public void CopyPassthrough(byte[] srcTs, Stream outTs)
        {
            var inTmp = Path.Combine("out", "copy_in_tmp.ts");
            var outTmp = Path.Combine("out", "copy_out_tmp.ts");
            File.WriteAllBytes(inTmp, srcTs);
            try
            {
                Ffmpeg.EncodeCopy(inTmp, outTmp);
                using var fs = File.OpenRead(outTmp);
                fs.CopyTo(outTs);
            }
            finally { File.Delete(inTmp); if (File.Exists(outTmp)) File.Delete(outTmp); }
        }
    }

    // ───────────────────────── verify-sr：超分腿对拍 ─────────────────────────

    /// <summary>超分一步升采样→编码→回解→缩回对拍。验机械正确性（偶数维）、回程保真、单帧成本。</summary>
    private static int RunVerifySr(string tsPath)
    {
        if (string.IsNullOrWhiteSpace(tsPath) || !File.Exists(tsPath)) { Console.WriteLine("缺 ts 文件"); return 1; }
        var info = Ffmpeg.Probe(tsPath);
        int upW = info.Width + 16, upH = info.Height + 9;
        if (upH % 2 != 0) upH += 1;
        string srNote = (info.Height + 9) % 2 == 0 ? "" : "出奇数，已取偶";
        Console.WriteLine($"[超分] {info.Width}x{info.Height} → {upW}x{upH}（高+9 口径{srNote}）");

        var frames = Ffmpeg.DecodeFrames(tsPath, info.Width, info.Height);
        var sw = System.Diagnostics.Stopwatch.StartNew();
        var upTs = Path.Combine("out", "verify_sr_up.ts");
        Ffmpeg.EncodeTsSr(frames, info.Width, info.Height, info.Fps, tsPath, upTs);
        sw.Stop();
        Console.WriteLine($"[超分] 升采样+编码 {frames.Count} 帧，总耗时 {sw.ElapsedMilliseconds}ms（{sw.ElapsedMilliseconds / (double)Math.Max(frames.Count, 1):0.#}ms/帧）");

        // 回程：缩回原尺寸对拍（保真口径：升采样信息不丢）
        var back = Ffmpeg.DecodeFrames(upTs, upW, upH);
        Console.WriteLine($"[超分] 回解 {back.Count} 帧 @{upW}x{upH}");
        var origRaw = Path.Combine("out", "verify_orig.yuv");
        var rtRaw = Path.Combine("out", "verify_sr_rt.yuv");
        using (var proc = Ffmpeg.Start("ffmpeg",
            $"-v error -i \"{upTs}\" -vf scale={info.Width}:{info.Height}:flags=lanczos -f rawvideo -pix_fmt yuv420p -"))
        using (var fs = File.Create(rtRaw))
        {
            proc.StandardOutput.BaseStream.CopyTo(fs);
            proc.WaitForExit();
            if (proc.ExitCode != 0) throw new InvalidOperationException("回程缩放失败");
        }
        int cmp = Math.Min(frames.Count, (int)(new FileInfo(rtRaw).Length / (info.Width * info.Height * 1.5)));
        var (psnr, ssim) = Ffmpeg.Compare(origRaw, rtRaw, info.Width, info.Height, cmp);
        Console.WriteLine($"[超分] 回程保真 {cmp} 帧：PSNR(Y)={psnr:0.##}dB SSIM(Y)={ssim:0.####}");
        File.WriteAllText(Path.Combine("out", "verify_sr_result.json"),
            $"{{\"src\":\"{info.Width}x{info.Height}\",\"up\":\"{upW}x{upH}\",\"frames\":{cmp},\"cost_ms_per_frame\":{sw.ElapsedMilliseconds / (double)Math.Max(frames.Count, 1):0.#},\"roundtrip_psnr_y\":{psnr},\"roundtrip_ssim_y\":{ssim}}}");
        return 0;
    }

    // ───────────────────────── verify-audio：音频腿对拍 ─────────────────────────

    /// <summary>响度归一（EBU R128 -23 LUFS / TP -1.5dB）→ 复测达标。验音频腿第一里程碑。</summary>
    private static int RunVerifyAudio(string tsPath)
    {
        if (string.IsNullOrWhiteSpace(tsPath) || !File.Exists(tsPath)) { Console.WriteLine("缺 ts 文件"); return 1; }
        double before = Ffmpeg.IntegratedLoudness(tsPath);
        var normWav = Path.Combine("out", "verify_audio_norm.wav");
        var (_, err, code) = Ffmpeg.Run("ffmpeg",
            $"-v error -i \"{tsPath}\" -map 0:a -af \"loudnorm=I=-23:TP=-1.5:LRA=7\" -c:a pcm_s16le -y \"{normWav}\"");
        if (code != 0) { Console.WriteLine($"[音频] 归一失败：{err[^200..]}"); return 1; }
        double after = Ffmpeg.IntegratedLoudness(normWav);
        bool pass = Math.Abs(after - (-23.0)) <= 0.5;
        Console.WriteLine($"[音频] 响度归一：{before:0.#} LUFS → {after:0.#} LUFS（标 -23，{(pass ? "达标" : "未达标")}）");
        File.WriteAllText(Path.Combine("out", "verify_audio_result.json"),
            $"{{\"before_lufs\":{before},\"after_lufs\":{after},\"target_lufs\":-23,\"pass\":{pass.ToString().ToLower()}}}");
        return 0;
    }

    // ───────────────────────── live：直播进料加工站 ─────────────────────────

    private static async Task<int> RunLive(string playlistUrl, int maxSegments)
    {
        if (string.IsNullOrWhiteSpace(playlistUrl)) { Console.WriteLine("缺 m3u8 地址"); return 1; }
        Directory.CreateDirectory("out");
        var engine = new StationEngine(new FfmpegSegmentCodec(), new FfmpegSrLeg(), new CpuInterpLeg());
        try { engine.LoadCalibration(File.ReadAllText(Path.Combine("out", "calibration.json"))); } catch { }
        var metrics = new MetricsSink(Path.Combine("out", "metrics.json"));
        using var http = new HttpClient { Timeout = TimeSpan.FromSeconds(10) };
        await using var source = new HlsSource(http, playlistUrl);
        source.Start(default);

        Console.WriteLine($"[站] 进料口开：{playlistUrl}（目标 {maxSegments} 片）");
        var stationCts = new CancellationTokenSource(TimeSpan.FromMinutes(6));
        var ct = stationCts.Token;
        var done = 0;

        // 领片+下载流水线：下一片的领取与下载和当前片加工并行，网络时间不占加工时钟
        var cur = await DequeueAndFetchAsync(source, ct);
        while (done < maxSegments && !ct.IsCancellationRequested && cur.Seg is not null)
        {
            var next = DequeueAndFetchAsync(source, ct);
            var fetch = Stopwatch.StartNew();
            var acct = ProcessOne(engine, cur.Seg, cur.Bytes!);
            acct.FetchMs = fetch.Elapsed.TotalMilliseconds;
            metrics.Add(acct);
            File.WriteAllText(Path.Combine("out", "calibration.json"), engine.ExportCalibration());
            Console.WriteLine(
                $"[片 {acct.Seq}] {acct.SrcDurMs:0}ms 时钟 | 解{acct.DecodeMs:0} 贪心{acct.UnitsMs:0} 编{acct.EncodeMs:0} " +
                $"| 插{acct.InterpInserted}帧(静跳{acct.InterpStaticSkipped}/弃{acct.InterpUnreliableSkipped}) " +
                $"超分{acct.SrSteps}步 {acct.SrResolution} | 总{acct.TotalMs:0}ms 余{acct.RemainingMs:0}ms {(acct.Ok ? "OK" : "超时!")}");
            done++;
            cur = await next;
        }
        Console.WriteLine($"[站] 收工：{done} 片，账在 out/metrics.json");
        return 0;
    }

    /// <summary>单片加工（文件落盘口径）：源片/成片/槽位图落 out/，引擎核心在库内跑。</summary>
    private static SegmentAccount ProcessOne(StationEngine engine, HlsPlaylist.Segment seg, byte[] bytes)
    {
        File.WriteAllBytes(Path.Combine("out", $"src_{seg.Seq}.ts"), bytes);
        using var outFs = File.Create(Path.Combine("out", $"seg_{seg.Seq}.ts"));
        var acct = engine.ProcessSegment(seg, bytes, outFs);
        if (acct.Copy)
            File.WriteAllText(Path.Combine("out", $"slots_{seg.Seq}.json"), "{\"copy\":true,\"srcFrames\":" + acct.OutputFrames + "}");
        else
            File.WriteAllText(Path.Combine("out", $"slots_{seg.Seq}.json"),
                "{\"srcFrames\":" + acct.SrcFrames + ",\"interp\":[" + (acct.InterpSlots is null ? "" : string.Join(",", acct.InterpSlots)) + "]}");
        return acct;
    }

    private static readonly HttpClient FetchHttp = new() { Timeout = TimeSpan.FromSeconds(10) };

    /// <summary>领下一片并下载（与当前片加工并行跑）。</summary>
    private static async Task<(HlsPlaylist.Segment? Seg, byte[]? Bytes)> DequeueAndFetchAsync(HlsSource source, CancellationToken ct)
    {
        var seg = await source.DequeueAsync(ct);
        if (seg is null) return (null, null);
        var bytes = await FetchHttp.GetByteArrayAsync(seg.Url, ct);
        return (seg, bytes);
    }

    // ───────────────────────── verify：丢帧对拍 ─────────────────────────

    /// <summary>隔帧丢弃→插帧复原→与原片逐帧 PSNR/SSIM 对拍。验证插帧腿真质量，不等真机。</summary>
    private static int RunVerify(string tsPath)
    {
        if (string.IsNullOrWhiteSpace(tsPath) || !File.Exists(tsPath)) { Console.WriteLine("缺 ts 文件"); return 1; }
        var info = Ffmpeg.Probe(tsPath);
        Console.WriteLine($"[对拍] {info.Width}x{info.Height} {info.Fps:0.##}fps {info.DurationSec:0.##}s {info.FrameCount}帧");

        var frames = Ffmpeg.DecodeFrames(tsPath, info.Width, info.Height);
        Console.WriteLine($"[对拍] 实解 {frames.Count} 帧");

        // 隔帧丢弃：只留偶数位帧（半速率）
        var kept = Enumerable.Range(0, frames.Count).Where(i => i % 2 == 0).Select(i => frames[i]).ToList();
        Console.WriteLine($"[对拍] 丢帧后 {kept.Count} 帧（半速率），插帧复原…");

        // 插帧复原：每对中间插一帧（对拍模式不设时钟，验算法上限）
        var restored = new List<byte[]>(frames.Count) { kept[0] };
        for (int i = 0; i < kept.Count - 1; i++)
        {
            restored.Add(Priority.InterpFrame(kept[i], kept[i + 1]));
            restored.Add(kept[i + 1]);
        }
        Console.WriteLine($"[对拍] 复原 {restored.Count} 帧");

        // 编码出片再解码回来对拍（走完整出片链，不抄近路）
        var restoredTs = Path.Combine("out", "verify_restored.ts");
        Directory.CreateDirectory("out");
        // 复原序列 49 帧=25fps（kept[i]=frames[2i] 占位 2i，插帧占位 2i+1），时长≈原片 2s
        Ffmpeg.EncodeTs(restored, info.Width, info.Height, info.Fps, tsPath, restoredTs);
        var back = Ffmpeg.DecodeFrames(restoredTs, info.Width, info.Height);
        Console.WriteLine($"[对拍] 出片回解 {back.Count} 帧");

        // 对齐：逐帧同位对拍——restored[j] 对 frames[j]。
        // 偶数位=真帧透传（只量编码损耗），奇数位=插帧质量（真考题），分开记账防错位掩盖
        var origRaw = Path.Combine("out", "verify_orig.yuv");
        var restRaw = Path.Combine("out", "verify_rest.yuv");
        int cmp = Math.Min(frames.Count, back.Count);
        using (var fo = new FileStream(origRaw, FileMode.Create))
        using (var fr = new FileStream(restRaw, FileMode.Create))
        {
            for (int i = 0; i < cmp; i++)
            {
                fo.Write(frames[i], 0, frames[i].Length);
                fr.Write(back[i], 0, back[i].Length);
            }
        }
        // 全体、真帧透传、插帧三本账；全帧逐像素口径，逐帧账落盘备查
        int cmpEven = cmp / 2, cmpOdd = cmp - cmpEven;
        var perFrameLog = Path.Combine("out", "verify_perframe_psnr.log");
        var (psnrAll, ssimAll) = Ffmpeg.Compare(origRaw, restRaw, info.Width, info.Height, cmp, statsFile: perFrameLog);
        var (psnrEven, ssimEven) = Ffmpeg.Compare(origRaw, restRaw, info.Width, info.Height, cmp, oddOnly: false);
        var (psnrOdd, ssimOdd) = Ffmpeg.Compare(origRaw, restRaw, info.Width, info.Height, cmp, oddOnly: true);
        // 逐帧账审计：行数=帧数（全帧覆盖，不许抽样），报最差帧
        var perFrame = File.ReadAllLines(perFrameLog);
        double worst = double.MaxValue; int worstN = -1;
        foreach (var line in perFrame)
        {
            var m = System.Text.RegularExpressions.Regex.Match(line, @"psnr_y:([\d.]+|inf)");
            if (m.Success && double.TryParse(m.Groups[1].Value, System.Globalization.CultureInfo.InvariantCulture, out var v) && v < worst) { worst = v; worstN = perFrame.ToList().IndexOf(line) + 1; }
        }
        Console.WriteLine($"[对拍] 逐帧账 {perFrame.Length}/{cmp} 帧{(perFrame.Length == cmp ? "（全帧覆盖）" : "（覆盖不全!）")}，最差第 {worstN} 帧 PSNR(Y)={worst:0.##}dB");
        Console.WriteLine($"[对拍] 全体{cmp}帧：PSNR(Y)={psnrAll:0.##}dB SSIM(Y)={ssimAll:0.####}");
        Console.WriteLine($"[对拍] 真帧透传{cmpEven}帧：PSNR(Y)={psnrEven:0.##}dB SSIM(Y)={ssimEven:0.####}");
        Console.WriteLine($"[对拍] 插帧{cmpOdd}帧：PSNR(Y)={psnrOdd:0.##}dB SSIM(Y)={ssimOdd:0.####}");
        File.WriteAllText(Path.Combine("out", "verify_result.json"),
            $"{{\"frames\":{cmp},\"psnr_y\":{psnrAll},\"ssim_y\":{ssimAll},\"psnr_y_passthrough\":{psnrEven},\"ssim_y_passthrough\":{ssimEven},\"psnr_y_interp\":{psnrOdd},\"ssim_y_interp\":{ssimOdd}}}");
        return 0;
    }
}
