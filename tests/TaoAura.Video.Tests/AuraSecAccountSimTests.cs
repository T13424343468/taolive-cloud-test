using System;
using System.Collections.Generic;
using System.Linq;
using TaoAura.Video;
using Xunit;

namespace TaoAura.Video.Tests;

/// <summary>
/// 秒账进流守恒时序仿真（老板 2026-12-31 19:19 三令「秒账行必须账平」+ 19:48 令「你自己测明白」）：
/// 真机 vc112 批实锤在途 -1/-5/-10（出画重复记账）——本仿真逐字平移管线记账沿（喂帧流水分桶/
/// 采集吞帧沿/出画沿 PTS 去重与账本真帧腿/翻秒发布/链关弃账/换台清账），把真机工况全部建模：
/// 批深滞后渐升、渲染循环拖慢（两帧落一拍）、源停流（管线排空）、换台清账沿、解码重复回调、
/// MEMC 链关切直出沿（含关后重开）。
/// 铁律：任何工况任何发布秒，在途 ∈ [0,100]（负=出画重复记账，>100=收帧漏账）。
/// vc123 根因实锤（本仿真 LegacyMode 对照用例复现真机负在途）：
/// ①在途按秒独立算、无跨秒结转——滞后出画下真帧出画沿落后喂帧沿一个批深，管线排空一帧负一帧；
/// ②链关沿账本条目残留被直出沿按 PTS 再记一遍=一帧两账；
/// ③换台沿 FreeMemcResources 直接丢账（喂帧无去向）。
/// </summary>
public class AuraSecAccountSimTests
{
    private const int SrcFps = 25;
    private const int DispFps = 60;
    private const int BeatMs = 1000 / DispFps;
    private const int PairGapMs = 1000 / SrcFps;
    private const int RingSlots = 28;
    private const int LagTargetMs = 1000;

    /// <summary>秒账仿真器：记账沿逐字平移 AuraVideoPipeline.cs 渲染循环（vc123 批）。</summary>
    private sealed class SecSim
    {
        public bool LegacyMode; // true=vc122 旧账口径（无结转/无弃账/换台不清账），复现真机负在途用

        // —— 解码回调线程账（Pipeline.cs FrameCallback 平移）——
        private long _recvSeq;          // 收帧流水（喂帧唯一进流账）
        private long _recvSeqSeen;      // 渲染线程已分桶流水（帧处理沿推进）
        private bool _capturePending;
        private long _oesPts;           // OES 当前 PTS（最新到帧；重复回调同帧同 PTS）

        // —— 秒账（Pipeline.cs CountContentSecFrame/EmitSecAccount 平移）——
        private long _contentSecIndex = -1;
        private int _contentSecFrames, _secRealCount, _secFeedCount;
        private int _secCollapseCount, _secCapSkip, _secOverwriteSkip, _secLedgerFull;
        private long _lastCountedRealPts; // 直出真帧出画沿 PTS 去重
        private int _inFlightCarry;       // vc123 在途结转（LegacyMode 恒 0=旧口径）

        // —— 环 + 账本（真本体）——
        private readonly AuraMemcLedger _ledger = new();
        private readonly long[] _captMs = new long[RingSlots];
        private readonly long[] _captPts = new long[RingSlots]; // 槽 PTS（去重键）
        private readonly int[] _seq = new int[RingSlots];
        private readonly bool[] _drawn = new bool[RingSlots];
        private int _seqCounter;
        private bool _lagActive;
        private int _lagMs;
        private long _lastDisplayedContentMs;

        // —— 工况注入 ——
        public Func<int, int>? SlowBeats;   // 每拍最多交付帧数（默认 1；>1=循环拖慢两帧落一拍→塌缩）
        public bool DuplicateCallback;      // 解码重复回调：同帧回调两次（流水+2，OES 同帧同 PTS）
        public long StallFromMs = long.MaxValue; // 源停流窗（网络饿帧）：窗内无帧到达，管线排空
        public long StallToMs = long.MaxValue;
        public long ChainOffMs = long.MaxValue;  // 链关切换：激活后中途关链回直出
        public long ChainBackOnMs = 0;           // 关后重开（烂账本条目残留工况）
        public long ResetAtMs = long.MaxValue;   // 换台清账沿

        // —— 发布账 ——
        public readonly List<(long Sec, int Feed, int Real, int Interp, int Swallow, int InFlight)> Published = new();
        public int UnbalancedCount;

        public SecSim()
        {
            _ledger.CountFrame = (contentMs, isReal) => CountContentSecFrame(contentMs, isReal);
            _ledger.OnRealShown = slot => _drawn[slot] = true; // Pipeline.cs:613 平移：真帧出画沿环槽标已出
            _ledger.FreePool = _ => { };
            _ledger.DrawInterp = _ => true;
            _ledger.LogGate = (_, _) => { };
            _ledger.OnInterpPasted = (_, _, _) => { };
        }

        /// <summary>CountContentSecFrame 逐字平移（Pipeline.cs:352-376）：翻秒沿发布+清账。</summary>
        private void CountContentSecFrame(long contentMs, bool isReal)
        {
            long sec = contentMs / 1000;
            if (sec != _contentSecIndex)
            {
                if (_contentSecIndex >= 0 && _contentSecFrames > 0) EmitSecAccount(sec);
                _contentSecIndex = sec;
                _contentSecFrames = 0;
                _secRealCount = 0;
                _secFeedCount = 0;
                _secCollapseCount = 0;
                _secCapSkip = 0;
                _secOverwriteSkip = 0;
                _secLedgerFull = 0;
            }
            _contentSecFrames++;
            if (isReal) _secRealCount++;
        }

        /// <summary>EmitSecAccount 逐字平移（Pipeline.cs EmitSecAccount）：进流守恒+发布。
        /// vc123：在途=上秒结转+本秒残差（LegacyMode=旧口径无结转）。</summary>
        private void EmitSecAccount(long atSec)
        {
            int swallowed = _secCollapseCount + _secCapSkip + _secOverwriteSkip + _secLedgerFull;
            int interpOut = _contentSecFrames - _secRealCount;
            int inFlight = (_inFlightCarry + _secFeedCount - _secRealCount - swallowed);
            if (LegacyMode) inFlight = _secFeedCount - _secRealCount - swallowed;
            else _inFlightCarry = inFlight;
            Published.Add((atSec, _secFeedCount, _secRealCount, interpOut, swallowed, inFlight));
            if (inFlight < 0 || inFlight > 100) UnbalancedCount++;
        }

        /// <summary>采集沿（Enhance.cs CollectMemcCapture 平移，MEMC 腿口径）。链关=不采集（MemcChainActive 假）。</summary>
        private bool CollectCapture(long nowMs, long ptsSeq, bool chainOn)
        {
            if (!chainOn) return false; // Enhance.cs:380 链关沿直接回 false（_capturePending 保持）
            int victim = -1; long oldest = long.MaxValue;
            for (int i = 0; i < RingSlots; i++)
            {
                if (_seq[i] != 0 && !_drawn[i] && _seq[i] < oldest) { oldest = _seq[i]; victim = i; }
                if (_seq[i] == 0 || _drawn[i]) { victim = i; break; }
            }
            if (victim < 0) { _secCapSkip++; return false; } // 全护住跳捕获
            if (_seq[victim] != 0 && !_drawn[victim]) _secOverwriteSkip++; // 兜底覆写未出画真帧
            _seq[victim] = ++_seqCounter;
            _captMs[victim] = nowMs;
            _captPts[victim] = ptsSeq;
            _drawn[victim] = false;
            if (!_lagActive) { _drawn[victim] = true; _lastDisplayedContentMs = nowMs; } // 直出段捕获即上屏
            else if (!_ledger.Insert(victim, nowMs, true)) { _drawn[victim] = true; _secLedgerFull++; }
            return true;
        }

        /// <summary>vc123 链关/换台清沿弃账（Pipeline.Enhance.cs DrainLedgerStranded 平移）：
        /// 在途真帧条目弃账归吞帧+槽标已出+PTS 去重锚跟到最新弃账帧。</summary>
        private void DrainLedgerStranded()
        {
            long newestPts = 0;
            for (int i = _ledger.ReadIdx; i < _ledger.Count; i++)
            {
                if (_ledger.DoneFlags[i]) continue;
                _ledger.DoneFlags[i] = true;
                if (_ledger.IsRealFlags[i])
                {
                    _secOverwriteSkip++;
                    int slot = _ledger.Slots[i];
                    if (slot >= 0 && slot < RingSlots)
                    {
                        _drawn[slot] = true;
                        if (_captPts[slot] > newestPts) newestPts = _captPts[slot];
                    }
                }
            }
            if (newestPts > 0) _lastCountedRealPts = newestPts;
            _ledger.Reset();
        }

        /// <summary>跑 simMs 毫秒：60fps 拍，源帧 25fps 到达，记账沿逐字平移。</summary>
        public void Run(long simMs)
        {
            int beats = (int)(simMs / BeatMs);
            long nextSrcMs = 0;
            long ptsSeq = 0; // PTS 序（模拟流时间戳，逐帧步进）
            for (int b = 0; b < beats; b++)
            {
                long now = b * BeatMs;
                bool chainOn = now < ChainOffMs || now >= ChainBackOnMs;
                // —— 解码回调线程：到点帧回调（可注入拖慢/重复/停流）——
                int arrive = SlowBeats?.Invoke(b) ?? 1;
                while (nextSrcMs <= now && arrive-- > 0)
                {
                    if (now >= StallFromMs && now < StallToMs) break; // 源停流：无帧到达
                    _recvSeq++;
                    _capturePending = true;
                    _oesPts = ++ptsSeq;
                    nextSrcMs += PairGapMs;
                    if (DuplicateCallback) _recvSeq++; // 同帧重复回调（流水+2，OES 同帧同 PTS）
                }
                // —— 激活沿（环满切滞后出画，批深渐升）——
                if (!_lagActive && chainOn && _seqCounter >= RingSlots) { _lagActive = true; _lagMs = 0; }
                if (_lagActive && _lagMs < LagTargetMs) _lagMs = Math.Min(LagTargetMs, _lagMs + 10);
                bool memcLag = _lagActive && chainOn;
                // —— 采集沿（取帧沿，前置；链关=不采集）——
                if (_capturePending && CollectCapture(now, _oesPts, chainOn)) _capturePending = false;
                // —— 喂帧分桶（处理沿，逐字平移 Pipeline.cs:1000-1007）——
                int newRecv = (int)(_recvSeq - _recvSeqSeen);
                if (newRecv > 0)
                {
                    _recvSeqSeen += newRecv;
                    if (_contentSecIndex < 0) _contentSecIndex = now / 1000; // 首沿开账
                    _secFeedCount += newRecv;
                    if (newRecv > 1) _secCollapseCount += newRecv - 1; // 塌缩同沿同窗记账
                }
                // —— 链关沿弃账（vc123，Pipeline.cs 渲染循环平移）——
                if (_lagActive && !memcLag)
                {
                    if (!LegacyMode) DrainLedgerStranded();
                    _lagActive = false;
                }
                // —— 出画沿 ——
                if (memcLag)
                {
                    _ledger.PasteDue(now, _lagActive, _lagMs);
                    int outIdx = _ledger.DueRealIndex(now, _lagMs);
                    if (outIdx >= 0)
                    {
                        _ledger.ConsumeReal(outIdx); // 真帧出画沿→CountFrame(contentMs,true)
                    }
                }
                else
                {
                    // 直出分支：PTS 去重记账（逐字平移 Pipeline.cs:1198-1203）
                    bool countReal = _oesPts != _lastCountedRealPts;
                    if (countReal)
                    {
                        _lastCountedRealPts = _oesPts;
                        CountContentSecFrame(now, true);
                    }
                }
                // —— 换台清账沿（ResetInterpChain 平移：弃账+秒账整本随源清+环/账本/滞后全清）——
                if (now == ResetAtMs)
                {
                    if (!LegacyMode) DrainLedgerStranded();
                    _contentSecIndex = -1; _contentSecFrames = 0; _secRealCount = 0; _secFeedCount = 0;
                    _secCollapseCount = 0; _secCapSkip = 0; _secOverwriteSkip = 0; _secLedgerFull = 0;
                    if (!LegacyMode) _inFlightCarry = 0;
                    _lastCountedRealPts = 0;
                    _ledger.Reset();
                    for (int i = 0; i < RingSlots; i++) { _seq[i] = 0; _drawn[i] = false; }
                    _seqCounter = 0; _lagActive = false; _lagMs = 0;
                }
            }
        }
    }

    private static void AssertAllBalanced(SecSim sim, string scene)
    {
        var bad = sim.Published.Where(p => p.InFlight < 0 || p.InFlight > 100).ToList();
        Assert.True(bad.Count == 0,
            $"{scene}：{bad.Count} 秒账不平（铁律在途∈[0,100]）——首 3 秒：{string.Join(" | ", bad.Take(3).Select(p => $"秒{p.Sec} 喂{p.Feed}/真{p.Real}/插{p.Interp}/吞{p.Swallow}/在途{p.InFlight}"))}");
    }

    // ———— 修复后铁律用例（vc123 记账口径） ———---

    [Fact]
    public void 稳态_批深滞后渐升_账平()
    {
        var sim = new SecSim();
        sim.Run(30_000);
        AssertAllBalanced(sim, "稳态批深滞后");
    }

    [Fact]
    public void 渲染循环拖慢_两帧落一拍_账平()
    {
        var sim = new SecSim();
        sim.SlowBeats = b => (b % 12 < 5) ? 2 : 1; // 每 12 拍有 5 拍拖慢（两帧落一拍，塌缩工况）
        sim.Run(30_000);
        AssertAllBalanced(sim, "循环拖慢塌缩");
    }

    [Fact]
    public void 源停流_管线排空_账平()
    {
        // 真机喂帧 16-26 波动的形态：源饿帧一秒，管线排空——旧口径在途负 20+，结转口径在途归零不越界
        var sim = new SecSim();
        sim.StallFromMs = 15_000; sim.StallToMs = 16_000;
        sim.Run(30_000);
        AssertAllBalanced(sim, "源停流排空");
    }

    [Fact]
    public void 换台清账沿_账平()
    {
        var sim = new SecSim();
        sim.ResetAtMs = 15_000;
        sim.Run(30_000);
        AssertAllBalanced(sim, "换台清账");
    }

    [Fact]
    public void 解码重复回调_账平()
    {
        var sim = new SecSim();
        sim.DuplicateCallback = true;
        sim.Run(30_000);
        AssertAllBalanced(sim, "重复回调");
    }

    [Fact]
    public void 链关切直出沿_账平()
    {
        var sim = new SecSim();
        sim.ChainOffMs = 20_000; // 激活后中途关链回直出（账本条目残留工况）
        sim.Run(30_000);
        AssertAllBalanced(sim, "链关切换");
    }

    [Fact]
    public void 链关后重开_账平()
    {
        var sim = new SecSim();
        sim.ChainOffMs = 15_000;
        sim.ChainBackOnMs = 20_000; // 关 5 秒后重开（烂账本条目残留+重激活工况）
        sim.Run(30_000);
        AssertAllBalanced(sim, "链关重开");
    }

    // ———— 旧账口径对照（vc122 病根复现，防回退） ———---

    [Fact]
    public void 旧账口径_源停流_复现真机负在途()
    {
        var sim = new SecSim { LegacyMode = true };
        sim.StallFromMs = 15_000; sim.StallToMs = 16_000;
        sim.Run(30_000);
        // 旧口径：管线排空量被错记成负在途（真机 -1/-5/-10 同形态），必须复现，防「修好了」假象
        var neg = sim.Published.Where(p => p.InFlight < 0).ToList();
        Assert.True(neg.Count > 0,
            "旧账口径未复现负在途——对照用例失去病灶代表性，检查仿真器是否漂移");
    }

    [Fact]
    public void 旧账口径_链关沿_复现真机负在途()
    {
        var sim = new SecSim { LegacyMode = true };
        sim.ChainOffMs = 15_000;
        sim.ChainBackOnMs = 20_000; // 关后重开：残留条目被账本腿再消费=同帧双记（直出沿已记过一遍）
        sim.Run(30_000);
        // 旧口径：链关沿账本条目残留被直出沿按 PTS 再记一遍=一帧两账
        var neg = sim.Published.Where(p => p.InFlight < 0).ToList();
        Assert.True(neg.Count > 0,
            "旧账口径链关沿未复现负在途——对照用例失去病灶代表性，检查仿真器是否漂移");
    }
}
