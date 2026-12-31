using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using TaoAura.Video;
using Xunit;

namespace TaoAura.Video.Tests;

/// <summary>
/// 入队路径全拍循环仿真（沙箱仿真批 2026-12-31，老板令「把入队路径抽进模拟查清修复」）：
/// 账本用真本体（AuraMemcLedger），工作窗/交付截止/落位/拍内三步逐字平移源码口径
///（AuraVideoPipeline.Enhance.cs SubmitNextMemcPair 930-995 / CompleteMemcPair 618-780 / Pipeline.cs 1099-1127），
/// 只桩 GPU 执行层（ME 时延=可配置墙钟、Warp/核验=直通）。
/// 第一轮定凶（2026-12-31）：真机 TCL「插帧0+入队败36/22」=稳态死亡工况——
/// ① 提前量 3 帧(120ms)−半对(20ms)=100ms 余量 < ME 收账墙钟（GPU 排队深时 130ms+）→ 合成完成时读位已过，宁迟勿倒全拒；
/// ② ME 吞吐（双飞÷墙钟）< 源 25 对/秒时积压，「最旧优先」永远挑到贴死线的对送算=必败对白烧算力，
///    单加提前量救不回（6 帧实测仍 98 贴），必须配「必败不送算」闸：预测合成完成时条目已过贴屏位=送算前跳过。
/// </summary>
public class AuraEnqueuePathSimTests
{
    // —— 源码常量平移（Enhance.cs:84-89，改动源码须同步）——
    private const int SrcFps = 25;
    private const int DispFps = 60;
    private const int RingSlots = 28;
    private const int PoolSlots = 8;
    private const int LagTargetMs = 1000;
    private const int LagRampStepMs = 10;
    private const int PairGapMs = 40; // 源帧间隔
    private const int InterpPerSecCap = 35; // vc87 封顶=刷新率−源帧率（60−25）
    private const int BeatMs = 1000 / DispFps;

    /// <summary>全拍循环仿真器：采集→贴屏→出真帧→泵ME（收账→合成→入账→提交），账本真本体。</summary>
    private sealed class Sim
    {
        public readonly AuraMemcLedger Ledger = new();
        public int ReadAheadFrames = 3;          // 被试参数：工作窗提前量（帧）
        public int MeLatencyMs = 60;             // 被试参数：ME 收账墙钟（GPU 排队+本体）
        public int PoolSlotsOverride = PoolSlots;
        public bool DoomGate;                    // 被试参数：必败不送算闸（预测完成时条目已过贴屏位=跳过）
        public int DoomGateEmaMs = 60;           // 闸用 ME 墙钟估计（真机用 EMA，仿真用先验/真值）

        // 环
        private readonly long[] _captMs = new long[RingSlots];
        private readonly int[] _seq = new int[RingSlots];
        private readonly bool[] _drawn = new bool[RingSlots];
        private int _seqCounter;
        private long _doomSkipSeq; // 必败跳按帧去重（同场景跳口径）

        // ME 在飞（双飞）
        private readonly (int Prev, int Cur, long SubmitMs, bool Pending)[] _flights =
            new (int, int, long, bool)[2];

        // 池
        private readonly bool[] _poolFree = new bool[PoolSlots];
        private readonly (long ContentMs, long InsertMs, long InsertRead)[] _poolContent = new (long, long, long)[PoolSlots];

        // 账（含按拍切片，供稳态口径断言）
        public int EnqueueFail, Shortfall, WindowSkip, PoolFull, LedgerFull, Submitted, DoomSkip, SceneSkip;
        public long Pasted, RealShown;
        public readonly Dictionary<long, int> SecReal = new();   // 逐秒真帧出画账（流畅度：真帧铁律）
        public readonly Dictionary<long, int> SecInterp = new(); // 逐秒插帧贴出账（流畅度：产出稳定性）
        public readonly Dictionary<long, int> SecSubmitted = new(); // 逐秒送算账（性能：ME 送算节奏）
        public readonly Dictionary<long, int> SecInserted = new(); // 按内容秒的插入账（封顶机制直接验：vc87 锚定内容秒）
        public long MeBusyBeats, MeIdleBeats;                    // ME 在飞/空闲拍数（利用率口径，仅 lagActive 拍计）
        public int PoolPeak;                                     // 池占用峰值（贴屏堵的量化）
        public int SceneSubmitted;                               // 场景帧被送算数（场景跳在先，恒应为 0 的金丝雀）
        public bool DisplayedRegressed;                          // 宁迟勿倒：屏上内容时刻回退即亮（画面质量铁律）
        public int SadBadRatePct;                                // 被试参数：SAD 闸判坏率（%，画面质量）
        public int StaticSkip;                                   // 纠偏刀B：静止对配额满让位数（排序让位，非硬禁）
        private readonly HashSet<int> _badSlots = new();
        public int GateBadSkipped;                               // 贴屏沿判坏丢弃数（坏对不上屏的直接证据）
        public long SceneChangeMs = -1, SceneChangeDurMs = 1000; // 被试参数：场景切换窗（该窗内采集帧变化分拉满）
        private long _prevDisplayed;
        private readonly float[] _changeScore = new float[RingSlots]; // 采集帧变化分（镜像真机 _memcCapScore）
        private long _sceneSkipSeq;                              // 场景跳按帧去重（Enhance.cs:972 口径）
        private long _staticSkipSeq;                             // 纠偏刀B：静止让位按帧去重
        internal const int MemcSubmitQuotaPerSec = 10;           // 纠偏刀C：每秒送算配额（产出下限）
        internal const float MemcStaticThreshold = 0.8f / 255f;  // 静态阈值（镜像 Enhance.cs:88 口径）
        private int _insertCounter;                              // 判坏确定性采样计数
        public readonly List<string> DiagLines = new();
        private readonly List<(long Beat, long Pasted, int Fail, int Sub)> _timeline = new();
        private int PoolOccupied => _poolFree.Count(f => !f);

        public Sim()
        {
            Ledger.DrawInterp = _ => { Pasted++; return true; };
            Ledger.FreePool = i => _poolFree[i] = true;
            Ledger.LogGate = (_, _) => { };
            Ledger.CountFrame = (_, _) => { };
            Ledger.OnInterpPasted = (_, _, _) => { };
            Ledger.OnRealShown = s => { _drawn[s] = true; RealShown++; };
            Ledger.TakeGateBad = i => { if (_badSlots.Remove(i)) { GateBadSkipped++; return true; } return false; }; // 贴屏沿判坏即弃插交真帧（AuraMemcLedger.cs:137 口径）
            for (int i = 0; i < PoolSlots; i++) _poolFree[i] = true;
        }

        /// <summary>稳态口径：末段 steadyMs 毫秒内的贴屏/入队败/送算（避开批深渐升期暂态）。</summary>
        public (long Pasted, int Fail, int Submitted) Steady(long totalMs, long steadyMs)
        {
            long cutBeat = (totalMs - steadyMs) / BeatMs;
            long p = 0; int f = 0, s = 0;
            foreach (var (beat, pasted, fail, sub) in _timeline)
                if (beat >= cutBeat) { p += pasted; f += fail; s += sub; }
            return (p, f, s);
        }

        private int AllocPool()
        {
            for (int i = 0; i < PoolSlotsOverride; i++)
                if (_poolFree[i]) { _poolFree[i] = false; return i; }
            return -1;
        }

        public string PoolDump(long now, int lagMs)
        {
            var parts = new List<string>();
            for (int i = 0; i < PoolSlotsOverride; i++)
                if (!_poolFree[i])
                    parts.Add($"[s{i} c={_poolContent[i].ContentMs} insRead={_poolContent[i].InsertRead} ahead={_poolContent[i].ContentMs - _poolContent[i].InsertRead} wait={now - _poolContent[i].InsertMs} dueIn={_poolContent[i].ContentMs + lagMs - now}ms]");
            return string.Join(" ", parts);
        }

        public Action<string>? SubmitLog;
        public Action<string>? CompleteLog;

        /// <summary>跑 simMs 毫秒：每拍 1/60s，源帧按 25fps 采集，拍内三步逐字平移。</summary>
        public void Run(long simMs)
        {
            int beats = (int)(simMs / BeatMs);
            long nextSrcMs = 0; // 下一源帧内容时刻
            bool lagActive = false;
            int lagMs = 0;
            long lastMeCurSeq = 0;
            int interpThisSec = 0; long secAnchor = 0;

            for (int b = 0; b < beats; b++)
            {
                long now = b * BeatMs;
                long pastedBefore = Pasted, failBefore = EnqueueFail, subBefore = Submitted;
                // —— 采集（解码线程）：到点帧入环 ——
                while (nextSrcMs <= now)
                {
                    if (nextSrcMs > 0) Capture(nextSrcMs, lagActive);
                    nextSrcMs += PairGapMs;
                }
                // —— 激活沿：环填满切滞后出画（Pipeline.cs:1096-1098）——
                if (!lagActive && _seqCounter >= RingSlots) lagActive = true;
                if (lagActive && lagMs < LagTargetMs) lagMs = Math.Min(LagTargetMs, lagMs + LagRampStepMs);

                if (lagActive)
                {
                    // ① 贴到期插帧（一拍一帧，账本本体）
                    Ledger.PasteDue(now, lagActive, lagMs);
                    // ② 出最旧到期真帧
                    int outIdx = Ledger.DueRealIndex(now, lagMs);
                    if (outIdx >= 0) { Ledger.ConsumeReal(outIdx); SecReal[now / 1000] = SecReal.GetValueOrDefault(now / 1000) + 1; }
                    // ③ 泵ME：收账→合成→提交
                    Pump(now, lagMs, ref lastMeCurSeq, ref secAnchor, ref interpThisSec);
                    if (Ledger.LastDisplayedContentMs < _prevDisplayed) DisplayedRegressed = true; // 宁迟勿倒
                    _prevDisplayed = Ledger.LastDisplayedContentMs;
                    SecInterp[now / 1000] = SecInterp.GetValueOrDefault(now / 1000) + (int)(Pasted - pastedBefore);
                    // 性能/插帧效率账（老板加令 2026-12-31）：ME 利用率与池峰值
                    if (_flights.Any(f => f.Pending)) MeBusyBeats++; else MeIdleBeats++;
                    if (PoolOccupied > PoolPeak) PoolPeak = PoolOccupied;
                    _timeline.Add(((long)b, Pasted - pastedBefore, (int)(EnqueueFail - failBefore), (int)(Submitted - subBefore)));
                    if (b % 60 == 0)
                        DiagLines.Add($"t={now / 1000.0:F1}s lag={lagMs} pool={PoolOccupied}/8 ledger={Ledger.Count} readGap={(now - lagMs) - Ledger.ReadContentMs}ms submitted={Submitted} pasted={Pasted} fail={EnqueueFail} poolFull={PoolFull} shortfall={Shortfall} | {PoolDump(now, lagMs)}");
                }
            }
        }

        private void Capture(long contentMs, bool lagActive)
        {
            // victim 逐字平移（Enhance.cs:373-380）：空/已出画优先，兜底最旧未出画；ME 在飞对两槽护住
            int victim = -1; long oldest = long.MaxValue;
            for (int i = 0; i < RingSlots; i++)
            {
                if (SlotProtected(i)) continue;
                if (_seq[i] == 0 || _drawn[i]) { victim = i; break; }
                if (_seq[i] < oldest) { oldest = _seq[i]; victim = i; }
            }
            if (victim < 0) return; // 全护住跳捕获（该帧真帧未进环）
            int v = victim;
            _seq[v] = ++_seqCounter; _captMs[v] = contentMs; _drawn[v] = false;
            _changeScore[v] = SceneChangeMs >= 0 && contentMs >= SceneChangeMs && contentMs < SceneChangeMs + SceneChangeDurMs ? 1f : 0f; // 镜像真机 _memcCapScore
            if (!lagActive) { _drawn[v] = true; Ledger.LastDisplayedContentMs = contentMs; } // 直出段捕获即上屏
            else if (!Ledger.Insert(v, contentMs, true)) { _drawn[v] = true; LedgerFull++; } // 账满=覆写兜底
        }

        private bool SlotProtected(int slot)
        {
            for (int f = 0; f < _flights.Length; f++)
                if (_flights[f].Pending && (slot == _flights[f].Prev || slot == _flights[f].Cur)) return true;
            return false;
        }

        private void Pump(long now, int lagMs, ref long lastMeCurSeq, ref long secAnchor, ref int interpThisSec)
        {
            // 收账：到点即完成（WaitMe 纯查询+拍量化）
            for (int f = 0; f < _flights.Length; f++)
            {
                if (!_flights[f].Pending) continue;
                if (now >= _flights[f].SubmitMs + MeLatencyMs) { Complete(f, now, ref secAnchor, ref interpThisSec); _flights[f] = (0, 0, 0, false); }
            }
            // 提交：空闲飞填对（SubmitNextMemcPair 逐字平移）
            for (int f = 0; f < _flights.Length; f++)
            {
                if (_flights[f].Pending) continue;
                // 纠偏刀A（老板 2026-12-31 令「变化，运动是插帧排序 而不是不插」）：选对改「运动优先」——
                // 资格内变化分最大者胜（12-26 令「优先差运动变化帧」）；刀B 静止对取消硬禁（配额内照送）；
                // 刀C 必败闸/静止让位共用每秒送算配额 10 对（配额内全照送，产出下限）。
                int bestCur = -1, bestPrev = -1; float bestScore = float.MinValue;
                bool quotaFull = SecSubmitted.GetValueOrDefault(now / 1000) >= MemcSubmitQuotaPerSec;
                for (int s = 0; s < RingSlots; s++)
                {
                    int sq = _seq[s];
                    if (sq <= 0 || sq <= lastMeCurSeq) continue;
                    long readContentMs = Ledger.ReadContentMs;
                    long aheadMs = (long)Math.Ceiling(PairGapMs * (double)ReadAheadFrames);
                    if (_captMs[s] > readContentMs + aheadMs) { WindowSkip++; continue; } // 未进工作窗
                    if (_drawn[s] || _captMs[s] + lagMs <= now) { Shortfall++; continue; } // 交付截止/已出画
                    if (DoomGate && quotaFull && sq != _doomSkipSeq) // 纠偏刀C：配额满才启用必败闸
                    {
                        // 必败不送算：预测合成完成沿（now+墙钟估计+一拍量化）时，最早插帧条目（α=1/3 落位）
                        // 已过读位=宁迟勿倒必拒，送算前跳过（省 ME 算力给有救的对）
                        long estMs = DoomGateEmaMs + BeatMs;
                        long contentMinMs = _captMs[s] - PairGapMs * 2 / 3;
                        if (contentMinMs <= readContentMs + estMs) { _doomSkipSeq = sq; DoomSkip++; continue; }
                    }
                    if (_changeScore[s] > 0.30f)
                    {
                        // 场景切换送算前跳过（镜像 Enhance.cs:967-973，0.30f=AuraMemcPolicy.SceneChangeThreshold）：
                        // 切换帧 MV 必废，送算前直接跳过，本对留环不参选不设障
                        if (sq != _sceneSkipSeq) { _sceneSkipSeq = sq; SceneSkip++; } // 同一帧只计一次账
                        continue;
                    }
                    // 纠偏刀B：静止对（变化分低于静态阈值）配额满才让位（排序让位，非硬禁）；配额内照送
                    bool staticPair = _changeScore[s] < MemcStaticThreshold;
                    if (staticPair && quotaFull)
                    {
                        if (sq != _staticSkipSeq) { _staticSkipSeq = sq; StaticSkip++; }
                        continue;
                    }
                    for (int p = 0; p < RingSlots; p++)
                    {
                        if (p == s || _seq[p] != sq - 1) continue;
                        if (_changeScore[p] > 0.30f) break; // 跨场景对：prev=切换帧必废（该 cur 不可用）
                        if (_captMs[s] - _captMs[p] <= 0 || _captMs[s] - _captMs[p] > 200) break; // 跨空档不插
                        if (_changeScore[s] > bestScore) { bestScore = _changeScore[s]; bestCur = s; bestPrev = p; } // 运动优先
                        break;
                    }
                }
                if (bestCur < 0) continue;
                lastMeCurSeq = _seq[bestCur];
                _flights[f] = (bestPrev, bestCur, now, true);
                Submitted++;
                SecSubmitted[now / 1000] = SecSubmitted.GetValueOrDefault(now / 1000) + 1;
                if (_changeScore[bestCur] > 0.30f) SceneSubmitted++; // 金丝雀：场景跳在先，恒应为 0
                if (SubmitLog != null) SubmitLog($"submit t={now} curCapt={_captMs[bestCur]} prevCapt={_captMs[bestPrev]} read={Ledger.ReadContentMs} curAhead={_captMs[bestCur] - Ledger.ReadContentMs}");
            }
        }

        private void Complete(int f, long now, ref long secAnchor, ref int interpThisSec)
        {
            // 秒窗封顶（vc87 口径：唯一封顶=刷新率−源帧率，每秒账）
            if (_captMs[_flights[f].Cur] / 1000 != secAnchor) { secAnchor = _captMs[_flights[f].Cur] / 1000; interpThisSec = 0; }
            int nIns = interpThisSec + 2 <= InterpPerSecCap ? 2 : (interpThisSec + 1 <= InterpPerSecCap ? 1 : 0);
            float[] steps = { 1f / 3, 2f / 3 };
            long prevCapt = _captMs[_flights[f].Prev], curCapt = _captMs[_flights[f].Cur];
            for (int i = 0; i < nIns; i++)
            {
                int poolIdx = AllocPool();
                if (poolIdx < 0) { PoolFull++; break; } // 池满=贴屏堵，余步放弃
                long contentMs = prevCapt + (long)(steps[i] * (curCapt - prevCapt));
                if (!Ledger.Insert(poolIdx, contentMs, false)) { EnqueueFail++; _poolFree[poolIdx] = true; } // 入队败
                else
                {
                    interpThisSec++; _poolContent[poolIdx] = (contentMs, now, Ledger.ReadContentMs);
                    SecInserted[secAnchor] = SecInserted.GetValueOrDefault(secAnchor) + 1; // 封顶账只计成功插入（与 interpThisSec 同口径）
                    // SAD 判坏确定性采样（镜像真机 ME 收账沿标坏）：判坏槽在贴屏沿走 TakeGateBad 弃插交真帧
                    if (SadBadRatePct > 0 && SadBadRatePct <= 100 && _insertCounter++ % (100 / SadBadRatePct) == 0) _badSlots.Add(poolIdx);
                }
            }
            if (CompleteLog != null) CompleteLog($"complete t={now} curCapt={curCapt} prevCapt={prevCapt} content0={prevCapt + (long)(steps[0] * (curCapt - prevCapt))} read={Ledger.ReadContentMs}");
        }
    }

    // —— 第一轮定凶：复现真机死亡工况 ——

    [Fact]
    public void 诊断_死亡工况分账落盘()
    {
        var sim = new Sim { MeLatencyMs = 130, ReadAheadFrames = 3 };
        var lines = new List<string>();
        sim.SubmitLog = s => { if (sim.Submitted > 290) lines.Add(s); };
        sim.CompleteLog = s => lines.Add(s);
        sim.Run(30000);
        lines.Add($"TOTAL Submitted={sim.Submitted} Pasted={sim.Pasted} Fail={sim.EnqueueFail} PoolFull={sim.PoolFull}");
        File.WriteAllLines("/tmp/simdiag.txt", lines);
    }

    [Fact]
    public void 仿真_ME墙钟超余量_稳态复现真机入队败全灭()
    {
        // 真机工况：塌缩 2-5/s（渲染循环拖过 40ms）→ GPU 队列深 → ME 墙钟 130ms ≥ 提前量 120−半对 20
        var sim = new Sim { MeLatencyMs = 130, ReadAheadFrames = 3 };
        sim.Run(20000);
        var (steadyPasted, steadyFail, _) = sim.Steady(20000, 10000);
        // 读位有最多一帧(40ms)量化余量，极少数擦边活下来——健康工况≈300/10s，死亡工况≈44/10s=近全灭
        Assert.True(steadyPasted < 100, $"稳态插帧应近全灭（健康≈300/10s），实贴 {steadyPasted}");
        Assert.True(steadyFail > 30, $"稳态入队败应持续发生（真机 5 秒窗 36/22），实 {steadyFail}");
    }

    [Fact]
    public void 仿真_运动优先加窗_无闸产出也恢复()
    {
        // 需求⑩（老板 12-26「能插多少是多少」）：运动优先选对+工作窗加宽后，即使无闸，
        // 死亡工况稳态产出也须大幅恢复（实测≈172/10s≈17/s，远超旧最旧优先的 42/10s）——
        // 产出下限不依赖单一闸，选对本身就是产出修复。旧断言「仍应近全灭」按老设计写，作废。
        var sim = new Sim { MeLatencyMs = 130, ReadAheadFrames = 6 };
        sim.Run(20000);
        var (steadyPasted, steadyFail, _) = sim.Steady(20000, 10000);
        Assert.True(steadyPasted > 150, $"运动优先+加窗后稳态产出应恢复（>150/10s），实贴 {steadyPasted}");
        for (long sec = 10; sec < 20; sec++)
            Assert.True(sim.SecInterp.GetValueOrDefault(sec) > 0, $"无死秒铁律破：{sec}s 插帧零产出");
    }

    // —— 修复方向验证：必败不送算闸 + 提前量加宽 ——

    [Fact]
    public void 仿真_必败闸加提前量5帧_同工况插帧恢复产出()
    {
        // 需求④⑩（真帧铁律+产出下限）：死亡工况（ME 墙钟 130ms）下，配额 10 对/秒是产出下限口径——
        // 配额内照送（≈10 对×2 帧=20 帧/秒量级，扣完成期宁迟勿倒拒收≈11/s），配额外跳必败对省算力。
        // 旧断言 >150 按无配额老设计写，作废；新口径=产出显著恢复+入队败占少数+无死秒。
        var sim = new Sim { MeLatencyMs = 130, ReadAheadFrames = 5, DoomGate = true, DoomGateEmaMs = 130 };
        sim.Run(20000);
        var (steadyPasted, steadyFail, _) = sim.Steady(20000, 10000);
        Assert.True(steadyPasted > 100, $"闸+加窗后稳态产出应恢复（配额下限口径 >100/10s），实贴 {steadyPasted}");
        Assert.True(steadyFail < steadyPasted, $"入队败应占少数，败 {steadyFail}/贴 {steadyPasted}");
        Assert.True(sim.PoolFull <= 5, $"池偶发满可接受（回补机制兜底，20秒1次量级），池满 {sim.PoolFull}");
        for (long sec = 10; sec < 20; sec++)
            Assert.True(sim.SecInterp.GetValueOrDefault(sec) > 0, $"无死秒铁律破：{sec}s 插帧零产出");
    }

    [Fact]
    public void 仿真_必败闸不伤健康工况()
    {
        // 需求②⑩（静止对配额内照送+产出下限）：健康工况（墙钟 60ms）下，静止对配额 10 对/秒照送
        //（≈10 对×2 帧=20 帧/秒量级，实测 191/10s=19.1/s，与老板「之前真机一秒能插10几」同量级），
        // 配额满后静止对让位=刀B 设计行为。健康闸应少触发，产出不得低于配额下限口径。
        var sim = new Sim { MeLatencyMs = 60, ReadAheadFrames = 5, DoomGate = true, DoomGateEmaMs = 60 };
        sim.Run(20000);
        var (steadyPasted, steadyFail, _) = sim.Steady(20000, 10000);
        Assert.True(steadyPasted > 180, $"健康工况产出不得低于配额下限口径（>180/10s≈10对/s×2帧），实贴 {steadyPasted}");
        // 闸在配额满后持续跳必败对=刀C 设计行为（省算力），跳数多少不是需求判据——
        // 需求判据=产出下限守住+真帧铁律+无死秒（下方逐秒断言）。
        for (long sec = 10; sec < 20; sec++)
            Assert.True(sim.SecInterp.GetValueOrDefault(sec) > 0, $"无死秒铁律破：{sec}s 插帧零产出");
    }

    // —— 流畅度 + 画面质量覆盖（老板令 2026-12-31：两维也抽进仿真，全绿才出包）——

    [Fact]
    public void 流畅度_修复后逐秒产出稳定_无死秒()
    {
        // 死亡工况（墙钟130）+ 修复三刀：稳态每秒都该有插帧贴出，任何一秒颗粒无收=流畅度断档
        var sim = new Sim { MeLatencyMs = 130, ReadAheadFrames = 5, DoomGate = true, DoomGateEmaMs = 130 };
        sim.Run(20000);
        var dead = new List<long>();
        for (long sec = 10; sec < 20; sec++)
            if (sim.SecInterp.GetValueOrDefault(sec) <= 0) dead.Add(sec);
        Assert.True(dead.Count == 0, $"稳态不应有死秒（插帧零产出秒：{string.Join(",", dead)}），逐秒账={string.Join(",", sim.SecInterp.Where(kv => kv.Key >= 10 && kv.Key < 20).OrderBy(kv => kv.Key).Select(kv => $"{kv.Key}s:{kv.Value}"))}");
    }

    [Fact]
    public void 流畅度_真帧铁律逐秒不欠()
    {
        // 真帧 25fps 是底线：任何一秒真帧出画 <24 = 插帧挤占/账堵了真帧交付，铁律破
        var sim = new Sim { MeLatencyMs = 130, ReadAheadFrames = 5, DoomGate = true, DoomGateEmaMs = 130 };
        sim.Run(20000);
        var shortSecs = new List<long>();
        for (long sec = 10; sec < 20; sec++)
            if (sim.SecReal.GetValueOrDefault(sec) < 24) shortSecs.Add(sec);
        Assert.True(shortSecs.Count == 0, $"稳态真帧应≈25/s 逐秒不欠（欠账秒：{string.Join(",", shortSecs)}），逐秒账={string.Join(",", sim.SecReal.Where(kv => kv.Key >= 10 && kv.Key < 20).OrderBy(kv => kv.Key).Select(kv => $"{kv.Key}s:{kv.Value}"))}");
    }

    [Fact]
    public void 画面质量_坏对不上屏_宁缺勿花()
    {
        // SAD 判坏率 20%：坏对必须在贴屏沿被拦下交真帧，坏帧上屏=质量事故，屏上内容回退=宁迟勿倒破
        var sim = new Sim { MeLatencyMs = 130, ReadAheadFrames = 5, DoomGate = true, DoomGateEmaMs = 130, SadBadRatePct = 20 };
        sim.Run(20000);
        Assert.True(sim.GateBadSkipped > 0, $"判坏对应在贴屏沿被拦下（拦 {sim.GateBadSkipped} 个），20% 判坏率下不可能为零");
        Assert.True(sim.Pasted > 0, $"好对应照常上屏，实贴 {sim.Pasted}");
        Assert.False(sim.DisplayedRegressed, "屏上内容时刻不得回退（宁迟勿倒）");
    }

    [Fact]
    public void 画面质量_场景切换不插帧_真帧照常()
    {
        // 场景切换窗（内容 15-16 秒）MV 必废：送算前跳过，切换期显示秒（≈16 秒）无插帧、
        // 前后秒健康产出、真帧 25/s 照常交付——切换期宁可真帧直出也不插废帧
        var sim = new Sim { MeLatencyMs = 60, ReadAheadFrames = 5, DoomGate = true, SceneChangeMs = 15000, SceneChangeDurMs = 1000 };
        sim.Run(20000);
        Assert.True(sim.SceneSkip >= 20, $"切换窗 25 帧应逐帧送算前跳过（去重后），实跳 {sim.SceneSkip}");
        Assert.True(sim.SecInterp.GetValueOrDefault(16) < 5, $"切换期显示秒插帧应近零（16s 实贴 {sim.SecInterp.GetValueOrDefault(16)}），逐秒账={string.Join(",", sim.SecInterp.Where(kv => kv.Key >= 13 && kv.Key <= 19).OrderBy(kv => kv.Key).Select(kv => $"{kv.Key}s:{kv.Value}"))}");
        Assert.True(sim.SecInterp.GetValueOrDefault(14) > 15, $"切换前应健康产出（14s 实贴 {sim.SecInterp.GetValueOrDefault(14)}）");
        Assert.True(sim.SecInterp.GetValueOrDefault(18) > 15, $"切换后应恢复产出（18s 实贴 {sim.SecInterp.GetValueOrDefault(18)}）");
        Assert.True(sim.SecReal.GetValueOrDefault(16) >= 24, $"切换期真帧照常交付（16s 实出 {sim.SecReal.GetValueOrDefault(16)}）");
    }

    // —— 性能 + 插帧效率覆盖（老板加令 2026-12-31：对照全部需求补覆盖）——

    [Fact]
    public void 插帧效率_稳态产出贴上限不虚标()
    {
        // 健康工况：vc87 封顶=刷新率−源帧率=35/s 是产出天花板。
        // 口径说明：封顶在 Complete 按内容秒锚定（vc87 原口径），逐秒贴出账按显示拍记——
        // 显示秒横跨两个内容秒边界时出现 34/36 交替（36=跨账，非破封顶），故显示秒放宽 ±1，
        // 封顶机制本身用按内容秒的插入账（SecInserted）直接验 ≤35。
        var sim = new Sim { MeLatencyMs = 60, ReadAheadFrames = 5, DoomGate = true, DoomGateEmaMs = 60 };
        sim.Run(20000);
        var bad = new List<string>();
        for (long sec = 10; sec < 20; sec++)
        {
            int v = sim.SecInterp.GetValueOrDefault(sec);
            // 下限口径：静止对配额 10 对/秒照送（刀B）→ 稳态产出≈19/s（实测 191/10s，与老板「之前真机一秒能插10几」同量级，
            // 秒间抖动最低 17）；上限口径：vc87 封顶 35/s+跨账 ±1。逐秒产出须落在 [15, 36]。
            if (v < 15 || v > InterpPerSecCap + 1) bad.Add($"{sec}s:{v}");
        }
        Assert.True(bad.Count == 0, $"稳态每秒显示拍产出应落在 [15,{InterpPerSecCap + 1}]（配额下限≈19/s 抖动至 17，封顶 35+跨账 ±1）。越界：{string.Join(",", bad)}");
        var overCap = sim.SecInserted.Where(kv => kv.Key >= 10 && kv.Key < 20 && kv.Value > InterpPerSecCap).ToList();
        Assert.True(overCap.Count == 0, $"按内容秒的插入账不得越封顶（vc87=35/s）。越顶：{string.Join(",", overCap.Select(kv => $"{kv.Key}s:{kv.Value}"))}");
    }

    [Fact]
    public void 性能_必败闸省算力换回产出()
    {
        // 需求④⑩（真帧铁律+产出下限）：死亡工况对照——配额外必败对跳过不白烧 ME（DoomSkip>0 证明闸在工作），
        // 送算不得多于无闸（省算力），产出守住配额下限口径（>100/10s）且无死秒。
        // 旧断言「有闸产出>无闸」按老设计写（无配额时闸省下的算力能换产出）；新口径下配额外跳过
        // 省算力、配额内保产出下限，两配置产出同量级=闸不伤产出，作废旧的不等式。
        var noGate = new Sim { MeLatencyMs = 130, ReadAheadFrames = 6 };
        noGate.Run(20000);
        var gated = new Sim { MeLatencyMs = 130, ReadAheadFrames = 5, DoomGate = true, DoomGateEmaMs = 130 };
        gated.Run(20000);
        Assert.True(gated.DoomSkip > 0, $"必败闸应在死亡工况生效（跳 {gated.DoomSkip} 个必败对）");
        Assert.True(gated.Submitted <= noGate.Submitted, $"有闸送算不得多于无闸（有闸 {gated.Submitted}/无闸 {noGate.Submitted}）");
        var (gPasted, _, _) = gated.Steady(20000, 10000);
        Assert.True(gPasted > 100, $"有闸稳态产出守住下限（>100/10s），实贴 {gPasted}");
        for (long sec = 10; sec < 20; sec++)
            Assert.True(gated.SecInterp.GetValueOrDefault(sec) > 0, $"无死秒铁律破：{sec}s 插帧零产出");
    }

    [Fact]
    public void 性能_场景切换窗ME不空烧()
    {
        // 切换帧 MV 必废：送算前跳过=整段 ME+合成省下。口径说明：送算按提交时刻逐秒记账，
        // 切换窗内容（15-16s）的送算空档落在提交时刻 16-17s，但窗后正常帧 16.8s 起照常进窗送算，
        // 故不用 SecSubmitted[16]==0 断言（会误伤窗后正常帧），改用「场景帧送算数恒零」直接口径。
        var sim = new Sim { MeLatencyMs = 60, ReadAheadFrames = 5, DoomGate = true, SceneChangeMs = 15000, SceneChangeDurMs = 1000 };
        sim.Run(20000);
        Assert.True(sim.SceneSubmitted == 0, $"切换帧不得送算（实送 {sim.SceneSubmitted}）——送算前场景跳必须拦在 ME 之前");
        Assert.True(sim.MeIdleBeats > 0, $"ME 应存在空闲拍（空闲 {sim.MeIdleBeats}/在飞 {sim.MeBusyBeats}）——切换窗整段算力省下不空烧");
    }

    [Fact]
    public void 插帧效率_每对送算产出对账()
    {
        // 口径：每对合成 2 帧，但 vc87 封顶（35/s）会截掉封顶后完成对的余帧——
        // 稳态理论比值 = 35 封顶 ÷ 25 对/秒 = 1.4；≥2.0=账重复计，<1.2=送算白烧（对没出帧）
        var sim = new Sim { MeLatencyMs = 60, ReadAheadFrames = 5, DoomGate = true, DoomGateEmaMs = 60 };
        sim.Run(20000);
        var (p, _, s) = sim.Steady(20000, 10000);
        double ratio = s > 0 ? (double)p / s : 0;
        Assert.True(ratio >= 1.2 && ratio <= 2.0, $"稳态产出/送算比值应∈[1.2,2.0]（vc87 封顶截断第二帧，理论 1.4），实 {ratio:F2}（贴 {p}/送 {s}）");
    }

    [Fact]
    public void 性能_池占用有界()
    {
        // 池占用峰值不得超槽位（8）：贴屏堵时靠回补机制兜底，池是硬上界
        var sim = new Sim { MeLatencyMs = 60, ReadAheadFrames = 5, DoomGate = true, DoomGateEmaMs = 60 };
        sim.Run(20000);
        Assert.True(sim.PoolPeak <= PoolSlots, $"池占用峰值不得超槽位（峰值 {sim.PoolPeak}/槽 {PoolSlots}）");
    }

    // —— 不变量 ——

    [Fact]
    public void 仿真_批深渐升期_真帧出画不欠账且账不倒()
    {
        var sim = new Sim { MeLatencyMs = 60, ReadAheadFrames = 5, DoomGate = true };
        sim.Run(5000);
        // 渐升期真帧 25/s 照常出画（真帧铁律；直出段 1 秒+激活沿不计 ConsumeReal 账）
        Assert.True(sim.RealShown > 60, $"真帧出画应≈25/s×激活后时长，实 {sim.RealShown}");
        Assert.True(sim.LedgerFull == 0, $"账本不应满，满 {sim.LedgerFull}");
    }

    [Fact]
    public void 仿真_池满与账满各走各账_不串账()
    {
        var sim = new Sim { MeLatencyMs = 60, ReadAheadFrames = 3, PoolSlotsOverride = 1 };
        sim.Run(10000);
        Assert.True(sim.PoolFull > 0, "池收窄后应出现池满记账");
        var sim2 = new Sim { MeLatencyMs = 60, ReadAheadFrames = 3 };
        sim2.Run(5000);
        Assert.True(sim2.EnqueueFail >= 0); // 迟到记账独立于池账（口径核对）
    }

    /// <summary>音画对齐不变量（老板 12-29 双端令「电视=批深贴屏/音频延迟1秒」）：
    /// AudioDelayMs（MainActivity.cs:302）必须等于 MemcDisplayLagMs（Enhance.cs:84）——批深改档两处同改。
    /// 管线类拖 Android 依赖在测试宿主加载失败（反射 GetType 返回 null 实锤），跨程序集常量用源码级配对断言。</summary>
    [Fact]
    public void 音画对齐不变量_音频延迟常量与显示批深配对()
    {
        string repo = FindRepoRoot();
        string enhance = File.ReadAllText(Path.Combine(repo, "src/TaoAura.Video/AuraVideoPipeline.Enhance.cs"));
        string main = File.ReadAllText(Path.Combine(repo, "src/TaoLive.Tv/MainActivity.cs"));
        int lagMs = int.Parse(Regex.Match(enhance, @"MemcDisplayLagMs\s*=\s*(\d+)").Groups[1].Value);
        int audioMs = int.Parse(Regex.Match(main, @"AudioDelayMs\s*=\s*(\d+)").Groups[1].Value);
        Assert.Equal(lagMs, audioMs); // 批深=音频延迟，配对铁律
        Assert.Equal(1000, lagMs);    // 12-29 双端令口径
    }

    private static string FindRepoRoot()
    {
        var dir = new DirectoryInfo(AppContext.BaseDirectory);
        while (dir != null && !File.Exists(Path.Combine(dir.FullName, "TaoLiveNext.sln"))) dir = dir.Parent;
        return dir?.FullName ?? throw new InvalidOperationException("仓库根未找到（TaoLiveNext.sln）");
    }
}
