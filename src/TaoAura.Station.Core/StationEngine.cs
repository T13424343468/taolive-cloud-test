using System.Diagnostics;

namespace TaoAura.Station.Core;

/// <summary>
/// 分片加工站引擎核心（接线方案 M1 抽库）：自沙箱 exe 原样平移，逻辑一行不改——
/// 进分片出分片，单分片加工时间=片长，到点立即结算出片；零超时、编码熔断、紧界闸门、最差每帧自平衡全保留。
/// 编解码走 <see cref="ISegmentCodec"/>，超分/插帧走 <see cref="ISrLeg"/>/<see cref="IInterpLeg"/>，由宿主注入：
/// 沙箱=ffmpeg 进程腿；设备=MediaCodec+三腿探测选路（NPU/GPU/CPU）。
/// 无预算、无档位、无指标（伸缩式）：插帧最小单元=1 帧，超分最小单元=保比例一步（宽+16 高+9）。
/// 地板=每片至少解一片、插一帧、编回去；透传只是理论兜底，不是稳态档位。
/// </summary>
public sealed class StationEngine
{
    private readonly ISegmentCodec _codec;
    private readonly ISrLeg _sr;
    private readonly IInterpLeg _interp;
    private readonly Action<string>? _log;

    // 跨片校准：编码每帧成本、超分每帧每步成本、插帧单元成本（实测滑动校准；初值只是首片校准起点，跑一片即被实测替换）。
    // per-leg 账（接线方案）：键=腿名，闸门按当前腿的账问钟。
    private readonly Dictionary<string, double> _srPerFrameMs = new();
    private readonly Dictionary<string, double> _interpUnitMs = new();
    private double _encPerFrameMs = 10;
    private double _encMaxPerFrameMs = 12;   // 历史最差每帧编码成本（紧界闸门用，观察值随实测更新）

    /// <summary>播放缓冲水位读数（毫秒，宿主灌内核缓冲快照）：加工头领先播放头的提前量。
    /// 水位提前量口径（老板 2026-12-30 令「按这个口径落码」）：加工钟=片长+可用水位——
    /// 播放头要把水位里的存货播完才轮到本片，本片加工可吃这段提前量；真帧兜底永不断流。</summary>
    public Func<double>? BufferLevelMsProvider { get; set; }

    /// <summary>水位下限闸（毫秒）：水位低于此值=网络吃紧，加工不多花（钟回片长，实时对拍口径）。</summary>
    public const double BufferFloorMs = 2000;

    /// <summary>加工钟计算（纯函数，单测口径）：片长+可用水位；水位≤下限或无读数（≤0）回片长。</summary>
    public static double ComputeClockMs(double segDurMs, double bufferLevelMs)
        => segDurMs + Math.Max(0, bufferLevelMs - BufferFloorMs);

    public StationEngine(ISegmentCodec codec, ISrLeg sr, IInterpLeg interp, Action<string>? log = null)
    {
        _codec = codec; _sr = sr; _interp = interp; _log = log;
    }

    /// <summary>载入上次进程的实测校准（机器级成本，跨进程稳定；滑动更新自纠偏，夹紧防坏值）。</summary>
    public void LoadCalibration(string? json)
    {
        if (string.IsNullOrWhiteSpace(json)) return;
        try
        {
            using var doc = System.Text.Json.JsonDocument.Parse(json);
            var j = doc.RootElement;
            _encPerFrameMs = Math.Clamp(j.GetProperty("encPerFrameMs").GetDouble(), 5, 50);
            _encMaxPerFrameMs = j.TryGetProperty("encMaxPerFrameMs", out var jm)
                ? Math.Clamp(jm.GetDouble(), 5, 50) : _encPerFrameMs * 1.3;
            if (j.TryGetProperty("legs", out var legs))
            {
                foreach (var leg in legs.EnumerateObject())
                {
                    if (leg.Name.StartsWith("sr:", StringComparison.Ordinal))
                        _srPerFrameMs[leg.Name[3..]] = Math.Clamp(leg.Value.GetDouble(), 0.5, 50);
                    if (leg.Name.StartsWith("interp:", StringComparison.Ordinal))
                        _interpUnitMs[leg.Name[7..]] = Math.Clamp(leg.Value.GetDouble(), 1, 100);
                }
            }
            _log?.Invoke($"[校准] 载入跨进程实测：编{_encPerFrameMs:0.##}ms/帧 腿账 {_srPerFrameMs.Count + _interpUnitMs.Count} 条");
        }
        catch { /* 校准损坏：种子起步，跑一片即被实测替换 */ }
    }

    /// <summary>实测校准导出（宿主落盘，下个进程开机即热）。</summary>
    public string ExportCalibration()
    {
        string D(double v) => v.ToString(System.Globalization.CultureInfo.InvariantCulture);
        var legs = new List<string>();
        foreach (var (k, v) in _srPerFrameMs) legs.Add($"\"sr:{k}\":" + D(v));
        foreach (var (k, v) in _interpUnitMs) legs.Add($"\"interp:{k}\":" + D(v));
        return "{\"encPerFrameMs\":" + D(_encPerFrameMs) + ",\"encMaxPerFrameMs\":" + D(_encMaxPerFrameMs) +
               ",\"legs\":{" + string.Join(",", legs) + "}}";
    }

    /// <summary>
    /// 单分片加工：解→贪心（超分/插帧）→结算出片带账。时钟=片长；进料由调用方预取，不占时钟。
    /// outTs：成片 TS 落点（沙箱=文件流，设备=代理响应流/内存流）。
    /// </summary>
    public SegmentAccount ProcessSegment(HlsPlaylist.Segment seg, byte[] bytes, Stream outTs)
    {
        // 水位提前量口径（老板 2026-12-30 令）：钟=片长+可用水位（水位>下限闸的部分）；
        // 水位低/无读数回片长（实时对拍口径）。真帧兜底永不断流：钟内装不下的槽位交真帧。
        var bufferLevel = BufferLevelMsProvider?.Invoke() ?? 0;
        var clockMs = ComputeClockMs(seg.DurationSec * 1000, bufferLevel);
        var acct = new SegmentAccount { Seq = seg.Seq, SrcDurMs = seg.DurationSec * 1000, ClockMs = clockMs, BufferMs = Math.Max(0, clockMs - seg.DurationSec * 1000) };
        var clock = new StretchClock(acct.ClockMs);
        var ts = Stopwatch.StartNew();

        // 探流
        var info = _codec.Probe(bytes);
        acct.SrcFrames = info.FrameCount;
        acct.SrResolution = $"{info.Width}x{info.Height}";

        // 解一片（地板第一脚）
        var dec = Stopwatch.StartNew();
        var frames = _codec.DecodeFrames(bytes, info.Width, info.Height);
        acct.DecodeMs = dec.Elapsed.TotalMilliseconds;
        if (frames.Count < 2)
        {
            // 帧数不足：整片透传 copy 兜底，照样出片（结算保障口径）
            _codec.CopyPassthrough(bytes, outTs);
            acct.Note = "帧数不足，整片透传（兜底保结算）";
            acct.OutputFrames = frames.Count;
            acct.OutputDurMs = acct.SrcDurMs;
            acct.TotalMs = ts.Elapsed.TotalMilliseconds;
            return acct;
        }

        // 花钱优先级：优先图在源分辨率算一次（运动分口径不变，插帧决策与超分共用，不重算）；
        // 编码紧界=滑动均值×1.15、历史最差×1.05 取大者，再按内容缩放（可插帧占比低=好编码，
        // 账按0.85~1.0 缩；只缩不涨）。超分/插帧/结算三处闸门同用这条紧界，编码熔断兜底零超时
        var motion = Priority.PairMotion(frames, info.Width, info.Height);
        int eligible = motion.Count(m => m >= Priority.StaticThreshold && m <= Priority.UnreliableThreshold);
        double motionFactor = 0.85 + 0.15 * (eligible / (double)Math.Max(1, motion.Length));
        double encTightPerFrame = Math.Max(_encPerFrameMs * 1.15, _encMaxPerFrameMs * 1.05) * motionFactor;
        double basePixels = (double)info.Width * info.Height;

        // 数据流顺序（老板 12-30 拍板）：超分在前——真帧各超分一次，插帧在高清域做，合成帧不补超分。
        // 伸缩式榨干时钟（老板令：钟内尽可能多优化）：超分只带自己的账+编码账，够一步走一步，
        // 不设步数上限；超分抬分辨率后编码账按像素量等比放大，插帧自己按单元问钟填剩余
        double srCost = _srPerFrameMs.TryGetValue(_sr.Name, out var srC) ? srC : 4;
        var units = Stopwatch.StartNew();
        var cur = frames;
        int curW = info.Width, curH = info.Height;
        double srMs = 0;
        while (clock.CanSpend(cur.Count * srCost * 1.5 + (2 * frames.Count - 1) * encTightPerFrame * (curW * (double)curH) / basePixels + 150))
        {
            int upH = curH + 9; if (upH % 2 != 0) upH += 1;
            var step = Stopwatch.StartNew();
            for (int fi = 0; fi < cur.Count; fi++)
                cur[fi] = _sr.Scale(cur[fi], curW, curH, curW + 16, upH);
            step.Stop();
            srMs += step.Elapsed.TotalMilliseconds;
            srCost = Math.Max(0.5, (srCost + step.Elapsed.TotalMilliseconds / Math.Max(1, cur.Count)) / 2);
            _srPerFrameMs[_sr.Name] = srCost;
            curW += 16; curH = upH;
            acct.SrSteps++;
        }
        acct.UnitsMs = units.Elapsed.TotalMilliseconds;
        acct.SrMs = srMs;
        acct.SrResolution = $"{curW}x{curH}";

        // 插帧（吃超分后的高清帧），每帧问钟都带编码紧界（按超分后像素量放大）；运动分复用上面那次
        double encTightEff = (2 * frames.Count - 1) * encTightPerFrame * (curW * (double)curH) / basePixels + 150;
        double interpCost = _interpUnitMs.TryGetValue(_interp.Name, out var ic) ? ic : 8;
        var (output, doInterp, inserted, staticSkip, unreliableSkip) = GreedyInterp(cur, curW, curH, clock, motion, encTightEff, interpCost,
            cost => { interpCost = cost; _interpUnitMs[_interp.Name] = cost; });
        acct.InterpInserted = inserted;
        acct.InterpStaticSkipped = staticSkip;
        acct.InterpUnreliableSkipped = unreliableSkip;
        if (inserted > 0)
            _interpUnitMs[_interp.Name] = Math.Max(1, interpCost);

        // 结算保障（老板令：不允许任何超时，时间到必须结算出片）：
        // 无档位口径——钟内够全质量编码就全质量编；不够就透传兜底（架构地板），两态，无中间档。
        // 紧界闸门与超分/插帧闸门同用一条 encTightEff；编码带截止熔断：真超常到点 kill 转透传兜底，零超时硬保底。
        var enc = Stopwatch.StartNew();
        var outFps = info.Fps * (output.Count / (double)Math.Max(1, frames.Count));
        string mode;
        if (clock.RemainingMs >= encTightEff)
        {
            var budgetMs = (int)Math.Max(0, clock.RemainingMs - 250); // 留 250ms 给熔断后的透传兜底
            bool encoded = _codec.EncodeFrames(output, curW, curH, outFps, bytes, outTs, loudnormAudio: true, budgetMs);
            acct.EncodeMs = enc.Elapsed.TotalMilliseconds;
            if (encoded)
            {
                mode = "全质量";
                // 校准用刚发生的真实编码耗时（此前误读未赋值的账，校准一路塌零，账全虚）
                _encPerFrameMs = Math.Max(1, (_encPerFrameMs + acct.EncodeMs / Math.Max(1, output.Count)) / 2);
                // 最差观察自平衡：向现实缓慢衰减（每次成功-1%），但永不低于本次实测；
                // 撞线由熔断分支抬回——内容持续好编码就逐步放开，编码超常立刻收紧
                _encMaxPerFrameMs = Math.Max(acct.EncodeMs / Math.Max(1, output.Count), _encMaxPerFrameMs * 0.99);
                acct.OutputFrames = output.Count;
                acct.InterpSlots = doInterp.Select(b => b ? "1" : "0").ToArray();
            }
            else
            {
                // 编码超常熔断：整片透传兜底，账实相符——账本记源帧数，槽位图打 copy 标记，对拍按整段直通验；
                // 半截编码耗时不入校准（不是完整每帧成本），不毒化紧界
                outTs.SetLength(0);
                _codec.CopyPassthrough(bytes, outTs);
                mode = "编码熔断透传";
                // 熔断也是账：预算内没编完，真实每帧成本 ≥ 预算÷帧数（折回源分辨率口径），
                // 最差观察抬底，闸门自动变保守，熔断率自降
                _encMaxPerFrameMs = Math.Max(_encMaxPerFrameMs,
                    budgetMs / Math.Max(1, output.Count) / ((curW * (double)curH) / basePixels));
                acct.OutputFrames = frames.Count;
                acct.Copy = true;
            }
        }
        else
        {
            // 透传兜底=源片音视频整片直拷：成片与源片逐比特一致（源帧率原样、源响度原样），
            // 账实相符——账本记源帧数，槽位图打 copy 标记，对拍按整段直通验
            _codec.CopyPassthrough(bytes, outTs);
            acct.EncodeMs = enc.Elapsed.TotalMilliseconds;
            mode = "透传兜底";
            acct.OutputFrames = frames.Count;
            acct.Copy = true;
        }
        acct.Note = $"结算={mode}";

        acct.OutputDurMs = acct.SrcDurMs; // 片长跟源：插帧不改变时长
        acct.TotalMs = ts.Elapsed.TotalMilliseconds;
        return acct;
    }

    private static (List<byte[]> frames, bool[] doInterp, int inserted, int staticSkip, int unreliableSkip) GreedyInterp(
        List<byte[]> frames, int w, int h, StretchClock clock, double[] motion, double encodeReserve,
        double interpCost, Action<double> recordCost)
    {
        var doInterp = new bool[motion.Length];
        int unreliableSkip = motion.Count(m => m > Priority.UnreliableThreshold);

        // 老板 2026-12-30 令「优先图是优先不是限制，静止对余量够就照插」：静止对入队垫底
        // （运动分降序=最后花钟），钟内装得下就插，装不下交真帧；不可靠对维持宁缺毋滥硬跳（质量闸既定）。
        var order = Enumerable.Range(0, motion.Length)
            .Where(i => motion[i] <= Priority.UnreliableThreshold)
            .OrderByDescending(i => motion[i]);
        foreach (var i in order)
        {
            if (!clock.CanSpend(interpCost * 1.5 + encodeReserve)) break;
            doInterp[i] = true;
        }
        int staticSkip = Enumerable.Range(0, motion.Length).Count(i => motion[i] < Priority.StaticThreshold && !doInterp[i]);

        // 出片按播放序组装：未插槽位重复前帧保时长（VFR 等价口径，片长跟源）。
        // 插帧实际耗时在组装沿实测入账（per-leg 每帧账），问钟仍按账面成本
        var output = new List<byte[]>(motion.Length * 2 + 1) { frames[0] };
        int inserted = 0;
        var interpSw = Stopwatch.StartNew();
        for (int i = 0; i < motion.Length; i++)
        {
            if (doInterp[i]) { output.Add(Priority.InterpFrame(frames[i], frames[i + 1])); inserted++; }
            else output.Add(frames[i]);
            output.Add(frames[i + 1]);
        }
        interpSw.Stop();
        if (inserted > 0)
            recordCost(Math.Max(1, (interpCost + interpSw.Elapsed.TotalMilliseconds / inserted) / 2));
        return (output, doInterp, inserted, staticSkip, unreliableSkip);
    }
}

/// <summary>
/// 优先图（插帧/超分共用）：运动区 → 边缘高频 → 显著区。
/// CPU 腿基线用 Y 平面块差分近似：逐对算运动分，静止对免算，不可靠对宁缺毋滥交真帧。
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
}
