using System.Diagnostics;
using System.Text.Json;

namespace TaoAura.Station.Core;

/// <summary>单分片加工账（到点结算读数）：片长时钟、各腿耗时、贪心成果、结算余量全在这。</summary>
public sealed class SegmentAccount
{
    public long Seq { get; set; }
    public double SrcDurMs { get; set; }        // 源标称片长（EXTINF）
    public double ClockMs { get; set; }         // 加工时钟=片长+可用水位（水位提前量口径，老板 2026-12-30 令；水位≤下限回片长）
    public double BufferMs { get; set; }        // 本片吃到的水位提前量（ClockMs-SrcDurMs，对账用）
    public double FetchMs { get; set; }
    public double DecodeMs { get; set; }
    public double UnitsMs { get; set; }         // 贪心单元总耗时（插帧/超分）
    public double SrMs { get; set; }            // 超分腿耗时（从贪心里拆出，成本收益单独对账）
    public double EncodeMs { get; set; }
    public double TotalMs { get; set; }
    public double RemainingMs => ClockMs - TotalMs;

    public int SrcFrames { get; set; }
    public int InterpInserted { get; set; }     // 实插帧数（贪心成果）
    public int InterpStaticSkipped { get; set; } // 静止对免算（优先图判静止）
    public int InterpUnreliableSkipped { get; set; } // 不可靠对宁缺毋滥，交真帧
    public int SrSteps { get; set; }             // 超分步数（每步=保比例 16x9）
    public string SrResolution { get; set; } = "";
    public int OutputFrames { get; set; }
    public double OutputDurMs { get; set; }
    public bool Ok => TotalMs <= ClockMs + 1e-6;
    public string? Note { get; set; }
    public bool Copy { get; set; }              // 透传/熔断直拷标记（槽位图 copy 口径，对拍按整段直通验）
    public string[]? InterpSlots { get; set; }  // 槽位图（插帧槽位对中点，全质量结算时落盘）
}

/// <summary>
/// 伸缩式片长时钟（老板 12-30 令，替代旧「预算/预留/档位」设计）：
/// 无预算、无档位、无指标。单分片加工时钟＝片长+可用水位（水位提前量口径，2026-12-30 老板令：
/// 播放头先播完水位存货才轮到本片，加工可吃这段提前量；水位≤下限闸回片长），到点立即结算出片。
/// 最小单元：插帧=1 帧；超分=保比例一步（1920x1080→1936x1089，宽+16 高+9）。
/// 能干下一个单元就干下一个，时间到结算。地板=每片至少解一片、插一帧、编回去。
/// </summary>
public sealed class StretchClock
{
    private readonly double _clockMs;
    private readonly Stopwatch _sw = Stopwatch.StartNew();

    public StretchClock(double clockMs) => _clockMs = clockMs;
    public double ElapsedMs => _sw.Elapsed.TotalMilliseconds;

    /// <summary>时钟内还做得下这个单元吗（含已知单元成本账，不做预留不分档）。</summary>
    public bool CanSpend(double costMs) => ElapsedMs + costMs <= _clockMs;
    public double RemainingMs => _clockMs - ElapsedMs;
}

/// <summary>验证读数落盘：metrics.json 逐片账 + 汇总。</summary>
public sealed class MetricsSink(string path)
{
    private readonly List<SegmentAccount> _accounts = [];
    private readonly object _lock = new();

    public void Add(SegmentAccount a)
    {
        lock (_lock)
        {
            _accounts.Add(a);
            File.WriteAllText(path, JsonSerializer.Serialize(new
            {
                generatedAt = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
                accounts = _accounts,
                summary = Summarize()
            }, new JsonSerializerOptions { WriteIndented = true }));
        }
    }

    private object Summarize()
    {
        var ok = _accounts.Count(a => a.Ok);
        var over = _accounts.Where(a => !a.Ok).ToList();
        return new
        {
            segments = _accounts.Count,
            withinClock = ok,
            overClock = over.Count,
            maxTotalMs = _accounts.Count > 0 ? _accounts.Max(a => a.TotalMs) : 0.0,
            maxClockMs = _accounts.Count > 0 ? _accounts.Max(a => a.ClockMs) : 0.0,
            totalInterpInserted = _accounts.Sum(a => a.InterpInserted),
            totalSrSteps = _accounts.Sum(a => a.SrSteps),
            overClockSeqs = over.Select(a => a.Seq).ToArray(),
        };
    }
}
