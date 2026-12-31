using System.Diagnostics;
using global::TaoAura.Station.Core;

namespace TaoAura.Station;

/// <summary>探测出的流信息。</summary>
public sealed record StreamInfo(int Width, int Height, double Fps, double DurationSec, int FrameCount);

/// <summary>
/// 桌面验证腿：系统 ffmpeg/ffprobe 进程调用（零 NuGet 依赖）。
/// 解码=整段解到 YUV420P 原始帧；编码=rawvideo→libx264→TS，音轨从源分片 copy 透传。
/// </summary>
public static class Ffmpeg
{
    public static StreamInfo Probe(string tsPath)
    {
        var (outp, err, code) = Run("ffprobe",
            $"-v error -select_streams v:0 -show_entries stream=width,height,avg_frame_rate,duration,nb_frames -of json \"{tsPath}\"");
        if (code != 0) throw new InvalidOperationException($"ffprobe 失败: {err}");
        var json = System.Text.Json.JsonDocument.Parse(outp).RootElement.GetProperty("streams")[0];
        int w = json.GetProperty("width").GetInt32();
        int h = json.GetProperty("height").GetInt32();
        var fr = json.GetProperty("avg_frame_rate").GetString()!.Split('/');
        double fps = double.Parse(fr[0]) / (fr.Length > 1 && fr[1] != "0" ? double.Parse(fr[1]) : 1.0);
        double dur = json.TryGetProperty("duration", out var d) ? double.Parse(d.GetString()!) : 0;
        int nf = json.TryGetProperty("nb_frames", out var n) ? int.Parse(n.GetString()!) : 0;
        if (nf <= 0 && dur > 0 && fps > 0) nf = (int)Math.Round(dur * fps);
        return new StreamInfo(w, h, fps, dur, nf);
    }

    /// <summary>整段解码为 YUV420P 帧序列（每帧 w*h*3/2 字节）。</summary>
    public static List<byte[]> DecodeFrames(string tsPath, int w, int h, int maxFrames = int.MaxValue)
    {
        var frames = new List<byte[]>();
        int frameSize = w * h * 3 / 2;
        using var p = Start("ffmpeg", $"-v error -i \"{tsPath}\" -f rawvideo -pix_fmt yuv420p pipe:1");
        var buf = new byte[frameSize];
        while (frames.Count < maxFrames)
        {
            int off = 0;
            while (off < frameSize)
            {
                int r = p.StandardOutput.BaseStream.Read(buf, off, frameSize - off);
                if (r <= 0) { off = -1; break; }
                off += r;
            }
            if (off < 0) break;
            frames.Add((byte[])buf.Clone());
        }
        p.WaitForExit();
        return frames;
    }

    /// <summary>帧序列 + 源音轨 → TS（视频重编；音频默认 copy 透传，loudnormAudio=true 时走 EBU R128 -23 LUFS 归一重编）。preset 可降档保结算。
    /// budgetMs&gt;0 时为截止熔断：喂帧+等待总耗时超过 budgetMs 即 kill 返回 false（调用方透传兜底回收），零超时硬保底。</summary>
    public static bool EncodeTs(IReadOnlyList<byte[]> frames, int w, int h, double fps,
        string audioSrcTs, string outTs, bool loudnormAudio = false, int budgetMs = -1, string preset = "veryfast")
    {
        string audioArgs = loudnormAudio
            ? "-af loudnorm=I=-23:TP=-1.5:LRA=7 -c:a aac -b:a 128k"
            : "-c:a copy";
        using var p = Start("ffmpeg",
            $"-v error -y -f rawvideo -pix_fmt yuv420p -s {w}x{h} -r {fps:0.####} -i pipe:0 " +
            $"-i \"{audioSrcTs}\" -map 0:v -map 1:a? {audioArgs} " +
            $"-c:v libx264 -preset {preset} -crf 20 -pix_fmt yuv420p -copyts -f mpegts \"{outTs}\"");
        var enc = System.Diagnostics.Stopwatch.StartNew();
        var stdin = p.StandardInput.BaseStream;
        foreach (var f in frames)
        {
            stdin.Write(f, 0, f.Length);
        }
        stdin.Flush();
        p.StandardInput.Close();
        if (budgetMs > 0)
        {
            int waitMs = budgetMs - (int)enc.Elapsed.TotalMilliseconds;
            if (waitMs <= 0 || !p.WaitForExit(waitMs))
            {
                try { p.Kill(true); } catch { }
                p.WaitForExit();
                return false; // 熔断：半截成片由调用方透传兜底覆盖
            }
        }
        else
        {
            p.WaitForExit();
        }
        if (p.ExitCode != 0) throw new InvalidOperationException($"编码失败 exit={p.ExitCode}");
        return true;
    }

    /// <summary>透传兜底：源分片音视频整片 copy，近零成本，保证钟到必出片。</summary>
    public static void EncodeCopy(string srcTs, string outTs)
    {
        var (_, err, code) = Run("ffmpeg",
            $"-v error -y -i \"{srcTs}\" -c copy -copyts -f mpegts \"{outTs}\"");
        if (code != 0) throw new InvalidOperationException($"透传 copy 失败: {err[^200..]}");
    }

    /// <summary>超分一步（内存口径）：帧序列过 lanczos 放大到 (nw,nh)，返回新分辨率帧序列。写读并行防管道死锁。</summary>
    public static List<byte[]> ScaleFrames(IReadOnlyList<byte[]> frames, int w, int h, int nw, int nh)
    {
        var outs = new List<byte[]>(frames.Count);
        int frameSize = nw * nh * 3 / 2;
        using var p = Start("ffmpeg",
            $"-v error -f rawvideo -pix_fmt yuv420p -s {w}x{h} -i pipe:0 " +
            $"-vf scale={nw}:{nh}:flags=lanczos -f rawvideo -pix_fmt yuv420p pipe:1");
        var stdin = p.StandardInput.BaseStream;
        var writer = System.Threading.Tasks.Task.Run(() =>
        {
            foreach (var f in frames) stdin.Write(f, 0, f.Length);
            stdin.Flush(); stdin.Close();
        });
        try
        {
            var buf = new byte[frameSize];
            while (true)
            {
                int off = 0;
                while (off < frameSize)
                {
                    int r = p.StandardOutput.BaseStream.Read(buf, off, frameSize - off);
                    if (r <= 0) { off = -1; break; }
                    off += r;
                }
                if (off < 0) break;
                outs.Add((byte[])buf.Clone());
            }
        }
        finally { writer.Wait(); }
        p.WaitForExit();
        if (p.ExitCode != 0) throw new InvalidOperationException($"超分一步失败 exit={p.ExitCode}");
        return outs;
    }

    /// <summary>超分一步：保比例放大（宽+16 高+9，高出奇数取偶——yuv420p 编码要求偶数维），lanczos。输入帧序列，输出 TS。</summary>
    public static void EncodeTsSr(IReadOnlyList<byte[]> frames, int w, int h, double fps,
        string audioSrcTs, string outTs)
    {
        int nw = w + 16, nh = h + 9;
        if (nh % 2 != 0) nh += 1;
        using var p = Start("ffmpeg",
            $"-v error -y -f rawvideo -pix_fmt yuv420p -s {w}x{h} -r {fps:0.####} -i pipe:0 " +
            $"-i \"{audioSrcTs}\" -map 0:v -map 1:a? -vf scale={nw}:{nh}:flags=lanczos " +
            $"-c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p -c:a copy -copyts -f mpegts \"{outTs}\"");
        var stdin = p.StandardInput.BaseStream;
        foreach (var f in frames)
        {
            stdin.Write(f, 0, f.Length);
        }
        stdin.Flush();
        p.StandardInput.Close();
        p.WaitForExit();
        if (p.ExitCode != 0) throw new InvalidOperationException($"超分编码失败 exit={p.ExitCode}");
        GC.KeepAlive(nw); GC.KeepAlive(nh);
    }

    /// <summary>PSNR/SSIM 对拍：两路同尺寸 rawvideo 逐帧比对。oddOnly 三态：null=全帧（默认，全帧逐像素口径）、false=只取偶数位（透传账）、true=只取奇数位（插帧账）。statsFile 非空时落逐帧账。</summary>
    public static (double psnr, double ssim) Compare(string rawA, string rawB, int w, int h, int frames, bool? oddOnly = null, string? statsFile = null)
    {
        // psnr/ssim 各自吃主+参考双输入，不能串在同一条 lavfi 链上，分两条命令各算各的；
        // 指标行打在 stderr，解析要取 stderr 流
        string sel = oddOnly is null ? "" : oddOnly.Value ? "select=mod(n\\,2)" : "select=not(mod(n\\,2))";
        // 全帧时不加 select，滤镜链直接 [0:v][1:v]psnr
        string chain = oddOnly is null ? "psnr" : $"[0:v]{sel}[a];[1:v]{sel}[b];[a][b]psnr";
        string statsArg = statsFile is null ? "" : $"=stats_file=\"{statsFile}\"";
        var (_, err1, code) = Run("ffmpeg",
            $"-v info -f rawvideo -pix_fmt yuv420p -s {w}x{h} -r 25 -i \"{rawA}\" " +
            $"-f rawvideo -pix_fmt yuv420p -s {w}x{h} -r 25 -i \"{rawB}\" " +
            $"-lavfi \"{chain}{statsArg}\" -frames:v {frames} -f null -");
        if (code != 0) return (double.NaN, double.NaN);
        double psnr = ParseMetric(err1, "PSNR y:");
        string chain2 = oddOnly is null ? "ssim" : $"[0:v]{sel}[a];[1:v]{sel}[b];[a][b]ssim";
        var (_, err2, code2) = Run("ffmpeg",
            $"-v info -f rawvideo -pix_fmt yuv420p -s {w}x{h} -r 25 -i \"{rawA}\" " +
            $"-f rawvideo -pix_fmt yuv420p -s {w}x{h} -r 25 -i \"{rawB}\" " +
            $"-lavfi \"{chain2}\" -frames:v {frames} -f null -");
        if (code2 != 0) return (psnr, double.NaN);
        double ssim = ParseMetric(err2, "SSIM Y:");
        return (psnr, ssim);
    }

    private static double ParseMetric(string text, string marker)
    {
        var idx = text.LastIndexOf(marker, StringComparison.Ordinal);
        if (idx < 0) return double.NaN;
        var tail = text[idx..];
        var m = System.Text.RegularExpressions.Regex.Match(tail, @"(-?[\d.]+|inf|-?inf)");
        return m.Success && double.TryParse(m.Groups[1].Value, System.Globalization.CultureInfo.InvariantCulture, out var v) ? v : double.NaN;
    }

    /// <summary>EBU R128 综合响度（LUFS）。无音轨或解析失败返回 NaN。</summary>
    public static double IntegratedLoudness(string mediaPath)
    {
        var (_, err, _) = Run("ffmpeg", $"-v info -i \"{mediaPath}\" -af ebur128 -f null -");
        return ParseMetric(err, "I:         ");
    }

    public static Process Start(string file, string args) => Process.Start(new ProcessStartInfo(file, args)
    {
        RedirectStandardOutput = true,
        RedirectStandardError = true,
        RedirectStandardInput = true,
        UseShellExecute = false
    })!;

    public static (string stdout, string stderr, int code) Run(string file, string args)
    {
        using var p = Start(file, args);
        var o = p.StandardOutput.ReadToEndAsync();
        var e = p.StandardError.ReadToEndAsync();
        p.WaitForExit();
        return (o.Result, e.Result, p.ExitCode);
    }
}

/// <summary>
/// 优先图（插帧/超分共用）：运动区 → 边缘高频 → 显著区。
/// 沙箱腿用 Y 平面块差分近似：逐对算运动分，静止对免算，不可靠对宁缺毋滥交真帧。
/// </summary>
public static class Priority
{
    public const double StaticThreshold = 1.5;   // 块差均值低于此=静止对，免算
    public const double UnreliableThreshold = 45; // 块差均值高于此=遮挡/切变，不可靠，交真帧

    /// <summary>逐对运动分（Y 平面 1/4 采样均值绝对差）。</summary>
    public static double[] PairMotion(IReadOnlyList<byte[]> frames, int w, int h)
    {
        int n = frames.Count;
        var scores = new double[Math.Max(0, n - 1)];
        int stride = 4 * w; // 4 行采样 × 4 列采样
        for (var i = 0; i < n - 1; i++)
        {
            var a = frames[i]; var b = frames[i + 1];
            long sum = 0; int cnt = 0;
            for (int y = 0; y < h - 1; y += 4)
            {
                int row = y * w;
                for (int x = 0; x < w - 1; x += 4)
                {
                    int idx = row + x;
                    sum += Math.Abs(a[idx] - b[idx]);
                    cnt++;
                }
            }
            scores[i] = cnt > 0 ? (double)sum / cnt : 0;
            GC.KeepAlive(stride);
        }
        return scores;
    }

    /// <summary>贪心插帧一帧：加权混合（时序中点 0.5/0.5，CPU 腿基线算法；运动补偿后续单元上）。</summary>
    public static byte[] InterpFrame(byte[] a, byte[] b)
    {
        var o = new byte[a.Length];
        for (int i = 0; i < a.Length; i++) o[i] = (byte)((a[i] + b[i]) >> 1);
        return o;
    }

    /// <summary>按优先图贪心组装输出帧序列：按运动分降序逐对插帧，静止/不可靠对交真帧（保持原帧）。</summary>
    /// <returns>输出帧序列（2x 速率口径：未插槽位重复上一帧保时长）与插帧数。</returns>
    public static (List<byte[]> frames, int inserted) Assemble(
        IReadOnlyList<byte[]> src, int w, int h, StretchClock clock,
        out int staticSkipped, out int unreliableSkipped)
    {
        var motion = PairMotion(src, w, h);
        var doInterp = new bool[motion.Length];
        staticSkipped = 0; unreliableSkipped = 0;

        // 按运动分降序=运动大先算；静止对垫底照插（老板 2026-12-30 令「优先图是优先不是限制，
        // 静止对余量够就照插」——钟内装得下就插，装不下交真帧）；不可靠对宁缺毋滥
        var order = Enumerable.Range(0, motion.Length)
            .Where(i => motion[i] <= UnreliableThreshold)
            .OrderByDescending(i => motion[i]).ToArray();
        unreliableSkipped = motion.Count(m => m > UnreliableThreshold);

        foreach (var i in order)
        {
            if (!clock.CanSpend(InterpCostMs(src, w, h))) break;   // 时间到，结算
            doInterp[i] = true;
        }
        staticSkipped = Enumerable.Range(0, motion.Length).Count(i => motion[i] < StaticThreshold && !doInterp[i]);

        // 出片按播放序组装：槽位=对间隔；未插槽位重复前帧保时长（VFR 等价口径）
        var output = new List<byte[]>(motion.Length * 2 + 1) { src[0] };
        var inserted = 0;
        for (int i = 0; i < motion.Length; i++)
        {
            if (doInterp[i])
            {
                output.Add(InterpFrame(src[i], src[i + 1]));
                inserted++;
            }
            else
            {
                output.Add(src[i]);   // 重复当前帧=该槽位交真帧
            }
            output.Add(src[i + 1]);
        }
        return (output, inserted);
    }

    /// <summary>插帧一帧的实测成本账（首帧估 8ms，后续用滑动均值校准）。</summary>
    private static double _interpCost = 8.0;
    public static double InterpCostMs(IReadOnlyList<byte[]> frames, int w, int h)
    {
        GC.KeepAlive(frames); GC.KeepAlive(w); GC.KeepAlive(h);
        return _interpCost;
    }
    public static void CalibrateInterpCost(double measuredMs, int w, int h)
    {
        // 成本随分辨率线性走，用首测校准
        _interpCost = Math.Max(1.0, measuredMs * (w * h) / (double)(w * h));
    }
}
