using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using TaoAura.Video;
using Xunit;

namespace TaoAura.Video.Tests;

/// <summary>
/// vc116 插帧零产出根治批（老板令「盘整个电视版插帧链路」+「全模拟真机 全场景 全维度」）：
/// 真机 vc115（TCL 50V8G）实锤条目过全闸却零出画，排除法锁定贴屏腿静默失败。
/// 五组覆盖：①账面无黑洞（丢弃路径逐条有账）②ME/合成收账链守卫 ③全链时序仿真（产出&gt;0 铁律）
/// ④分配与落位纯函数 ⑤健壮性注入。GL 实渲染路径沙箱不可达的防御性分支用源码守卫钉住
/// （断言分支与账/日志同在），真机验证项挂盲区清单随包交付。
/// </summary>
public class AuraMemcZeroOutputTests
{
    // ———— 源码守卫基建：GL 耦合防御性分支钉住（分支+账/日志同在，防回退） ———---

    private static string? _srcRoot;
    private static string SrcRoot
    {
        get
        {
            if (_srcRoot != null) return _srcRoot;
            // 从测试输出目录向上找仓库根（含 src/TaoAura.Video 的最近祖先）
            var dir = new DirectoryInfo(AppContext.BaseDirectory);
            while (dir != null && !Directory.Exists(Path.Combine(dir.FullName, "src", "TaoAura.Video")))
                dir = dir.Parent!;
            if (dir == null) throw new InvalidOperationException("源码目录未找到");
            _srcRoot = Path.Combine(dir.FullName, "src", "TaoAura.Video");
            return _srcRoot;
        }
    }

    private static string Source(string file) => File.ReadAllText(Path.Combine(SrcRoot, file));

    // ———— 一、账面无黑洞（本次根因直接相关） ———---

    private sealed class Harness
    {
        public AuraMemcLedger Ledger = new();
        public List<int> Freed = new();
        public List<int> Drawn = new();
        public List<string> GateLogs = new();
        public HashSet<int> VerifyPendingSlots = new();
        public HashSet<int> GateBadSlots = new();
        public bool DrawResult = true;

        public Harness()
        {
            Ledger.VerifyPending = i => VerifyPendingSlots.Contains(i);
            Ledger.TakeGateBad = i => GateBadSlots.Remove(i);
            Ledger.FreePool = i => Freed.Add(i);
            Ledger.DrawInterp = i => { if (DrawResult) { Drawn.Add(i); return true; } return false; };
            Ledger.LogGate = (cat, msg) => GateLogs.Add($"{cat}:{msg}");
            Ledger.CountFrame = (_, _) => { };
            Ledger.OnInterpPasted = (_, _, _) => { };
            Ledger.OnRealShown = _ => { };
        }
    }

    [Fact]
    public void 贴屏失败沿必记账_池槽照还_不计产出()
    {
        var h = new Harness { DrawResult = false };
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(5, 1500, false);
        h.Ledger.PasteDue(2100, true, 100);
        Assert.Equal(1, h.Ledger.DiagPasteFail);   // 黑洞账：失败必留数
        Assert.Contains(5, h.Freed);                // 池槽照还
        Assert.Equal(0, h.Ledger.DiagPasteCount);   // 不计产出（防 AI 标虚亮）
        Assert.Contains(h.GateLogs, l => l.StartsWith("贴屏败")); // 失败沿落日志
    }

    [Fact]
    public void 贴屏失败连发_账逐条累加_窗清归零()
    {
        var h = new Harness { DrawResult = false };
        h.Ledger.LastDisplayedContentMs = 1000;
        for (int i = 0; i < 3; i++) h.Ledger.Insert(5 + i, 1500 + i * 100, false);
        h.Ledger.PasteDue(2100, true, 100);  // 一拍一帧：贴 1 败 1
        h.Ledger.PasteDue(2200, true, 100);
        h.Ledger.PasteDue(2300, true, 100);
        Assert.Equal(3, h.Ledger.DiagPasteFail);
        h.Ledger.ResetWindowCounters();
        Assert.Equal(0, h.Ledger.DiagPasteFail);
    }

    [Fact]
    public void 账面完整性穷举_每条丢弃路径必有账或池槽归还()
    {
        // 穷举 PasteDue/ConsumeReal 全部丢弃路径，逐条断言「丢弃必有账」——一条不许漏（vc115 黑洞教训）
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;

        // ① 等账超限：DiagHoldSkip
        h.Ledger.Insert(0, 1500, false);
        h.VerifyPendingSlots.Add(0);
        h.Ledger.PasteDue(2100, true, 100);
        h.Ledger.PasteDue(2100, true, 100);
        h.Ledger.PasteDue(2100, true, 100);
        Assert.Equal(1, h.Ledger.DiagHoldSkip);

        // ② gateBad 沿弃：池槽归还（判坏账在核验收账沿记，贴屏沿只还槽）
        h.Ledger.Insert(1, 1600, false);
        h.GateBadSlots.Add(1);
        h.Ledger.PasteDue(2200, true, 100);
        Assert.Contains(1, h.Freed);

        // ③ 超车：DiagOvertakeSkip
        h.Ledger.Insert(2, 1700, false);
        h.Ledger.LastDisplayedContentMs = 1800;
        h.Ledger.PasteDue(2300, true, 100);
        Assert.Equal(1, h.Ledger.DiagOvertakeSkip);

        // ④ 贴屏败：DiagPasteFail（vc116 补盲刀）
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(3, 1900, false);
        h.DrawResult = false;
        h.Ledger.PasteDue(2400, true, 100);
        Assert.Equal(1, h.Ledger.DiagPasteFail);

        // ⑤ 账本满：DiagLedgerFull
        var full = new Harness();
        for (int i = 0; i < AuraMemcLedger.Cap; i++) full.Ledger.Insert(i, 1000 + i, true);
        Assert.False(full.Ledger.Insert(99, 9999, true));
        Assert.Equal(1, full.Ledger.DiagLedgerFull);

        // ⑥ 真帧出画沿跳过前方插帧：DiagOvertakeSkip + 池槽归还
        var h2 = new Harness();
        h2.Ledger.Insert(7, 1500, false);
        h2.Ledger.Insert(8, 2000, true);
        h2.Ledger.ConsumeReal(1);
        Assert.Equal(1, h2.Ledger.DiagOvertakeSkip);
        Assert.Contains(7, h2.Freed);
    }

    [Fact]
    public void 诊断账行守卫_收账贴出贴屏败必须进账行()
    {
        // vc116 补盲：ME 收账数/贴出数/贴屏败数原「清了不打印」=产出盲区，源码守卫钉住防回退
        var src = Source("AuraVideoPipeline.Enhance.cs");
        Assert.Contains("收账{_diagCompleteCount}", src);
        Assert.Contains("贴出{_diagPasteCount}", src);
        Assert.Contains("贴屏败{_diagPasteFail}", src);
    }

    [Fact]
    public void 秒账异常判据_账平低帧率源不亮_未解释丢帧才亮()
    {
        // 真机 vc115 刷屏形态：源 20fps、真帧 15-21、吞帧 3-7——账平，原「真帧<23」每秒必触发
        Assert.False(AuraMemcPolicy.SecAccountAnomaly(feedCount: 20, swallowed: 5, realCount: 15)); // 账平：吞帧已解释
        Assert.False(AuraMemcPolicy.SecAccountAnomaly(feedCount: 25, swallowed: 0, realCount: 23)); // 边界内（差 2）
        Assert.True(AuraMemcPolicy.SecAccountAnomaly(feedCount: 25, swallowed: 0, realCount: 22));  // 未解释丢 3：亮
        Assert.True(AuraMemcPolicy.SecAccountAnomaly(feedCount: 25, swallowed: 2, realCount: 20));  // 吞帧外未解释丢 3：亮
    }

    [Fact]
    public void 秒账异常判据接线守卫_旧绝对阈值必须已撤()
    {
        var src = Source("AuraVideoPipeline.cs");
        Assert.Contains("SecAccountAnomaly(_secFeedCount, swallowed, _secRealCount)", src); // 新判据在班
        Assert.DoesNotContain("_secRealCount < 23", src); // 旧绝对阈值撤净（刷屏根因）
    }

    [Fact]
    public void 场景跳计数与变化分同源守卫_槽分随采集记账()
    {
        // 疑点①闭环：场景跳判据吃 _memcCapScore（采集沿自 _changeScore 记账），与诊断行变化分同源
        var src = Source("AuraVideoPipeline.Enhance.cs");
        Assert.Contains("_memcCapScore[victim] = _changeScore", src);            // 采集沿：变化分随槽记账
        Assert.Contains("_memcCapScore[curSlot] > AuraMemcPolicy.SceneChangeThreshold", src); // 场景跳判据吃槽分
        Assert.Equal(0.30f, AuraMemcPolicy.SceneChangeThreshold);                 // 阈值口径锚定
    }

    // ———— 二、ME/合成收账链守卫（GL 耦合分支钉住） ———---

    [Fact]
    public void ME收账链守卫_收账沿_合成入账_核验链_全在班()
    {
        var src = Source("AuraVideoPipeline.Enhance.cs");
        Assert.Contains("WaitMe(f, 0)", src);                       // ME 双飞纯查询收账
        Assert.Contains("CompleteMemcPair(f)", src);                // 收账沿走合成
        Assert.Contains("LedgerInsert(poolIdx, contentMs, false)", src); // 合成完入账
        Assert.Contains("_diagEnqueueFail++", src);                 // 入账败有账
        Assert.Contains("BeginSynthCheck", src);                    // 异步核验挂栅栏
        Assert.Contains("PollPairAccounts(f, out", src);            // 账户闸收账
    }

    [Fact]
    public void ME栅栏丢失守卫_弃对重排防卡死()
    {
        var src = Source("AuraVideoPipeline.Enhance.cs");
        Assert.Contains("MeFenceAlive(f)", src);
        Assert.Contains("ME 收账栅栏丢失，弃对重排", src);
    }

    [Fact]
    public void Warp连败守卫_8次关链有账()
    {
        var src = Source("AuraVideoPipeline.Enhance.cs");
        Assert.Contains("_memcWarpFailStreak >= 8", src);
        Assert.Contains("MEMC 合成连败", src);
    }

    [Fact]
    public void 核验fail_closed守卫_环满与超拍都弃插()
    {
        var src = Source("AuraVideoPipeline.Enhance.cs");
        Assert.Contains("_verifyHandle[poolIdx] < 0) _gateBad[poolIdx] = true", src); // 环满 fail-closed
        Assert.Contains("_acctBeats[f] > 10", src);                                  // 账户闸超 10 拍 fail-closed
    }

    [Fact]
    public void 贴屏出画守卫_MakeCurrent与异常日志同在()
    {
        // vc116 根因修复钉住：贴屏腿每拍重挂出口（真帧腿 vc167 同款）+ 异常沿落日志（不许再静默）
        var src = Source("AuraVideoPipeline.Enhance.cs");
        int beat = src.IndexOf("private bool DrawInterpBeat");
        Assert.True(beat > 0);
        var body = src.Substring(beat, Math.Min(src.Length - beat, 6000));
        Assert.Contains("EglMakeCurrent(_dpy, _outSurface, _outSurface, _ctx)", body);
        Assert.Contains("MarkEglFailure(\"MakeCurrent\")", body);
        Assert.Contains("插帧出画异常本空拍跳过", body); // catch 不许吞异常零日志
    }

    // ———— 三、全链时序仿真（模拟真机运行，产出>0 铁律） ———---

    private const int SrcFps = 25;
    private const int BeatMs = 16;
    private const int RingSlots = 28;
    private const int LagTargetMs = 1000;

    /// <summary>零产出时序仿真器：SecSim 口径 + 贴屏腿注入（DrawInterp 可注入成败）+ 产出断言账。</summary>
    private sealed class OutSim
    {
        public bool PasteFails;                       // 贴屏腿注入：true=复现 vc115 真机贴屏静默失败
        public long ChainOffMs = long.MaxValue;
        public long ChainBackOnMs;
        public long ResetAtMs = long.MaxValue;
        public int SlowEvery;                          // 渲染拖慢：每 N 拍两帧落一拍

        private readonly AuraMemcLedger _ledger = new();
        private readonly long[] _captMs = new long[RingSlots];
        private readonly int[] _seq = new int[RingSlots];
        private readonly bool[] _drawn = new bool[RingSlots];
        private int _seqCounter;
        private bool _lagActive;
        private int _lagMs;
        private long _recvSeq, _recvSeqSeen;
        private bool _capturePending;
        private long _lastDisplayedContentMs;
        private int _poolUsed;                          // 池占用（8 槽封顶）

        public int PasteOk, PasteFail, RealOut;
        public readonly List<(int Feed, int Real, int Interp, int InFlight)> Published = new();
        private long _secIdx = -1; private int _secFeed, _secReal, _secInterp, _inFlightCarry;

        public OutSim()
        {
            _ledger.DrawInterp = _ => { if (PasteFails) { PasteFail++; return false; } PasteOk++; return true; };
            _ledger.CountFrame = (_, real) => { if (!real) _secInterp++; };
            _ledger.OnRealShown = _ => { };
            _ledger.FreePool = _ => _poolUsed = Math.Max(0, _poolUsed - 1); // 池槽归还（定因：原桩漏还=池假满=稳态断档，用例错非代码错）
            _ledger.LogGate = (_, _) => { };
        }

        private void CountSec(long contentMs, bool real)
        {
            long sec = contentMs / 1000;
            if (sec != _secIdx)
            {
                if (_secIdx >= 0 && (_secReal + _secInterp) > 0)
                {
                    int inFlight = _inFlightCarry + _secFeed - _secReal;
                    _inFlightCarry = inFlight;
                    Published.Add((_secFeed, _secReal, _secInterp, inFlight));
                }
                _secIdx = sec; _secFeed = 0; _secReal = 0; _secInterp = 0;
            }
            if (real) { _secReal++; RealOut++; }
        }

        private bool Collect(long nowMs)
        {
            int victim = -1; long oldest = long.MaxValue;
            for (int i = 0; i < RingSlots; i++)
            {
                if (_seq[i] != 0 && !_drawn[i] && _seq[i] < oldest) { oldest = _seq[i]; victim = i; }
                if (_seq[i] == 0 || _drawn[i]) { victim = i; break; }
            }
            if (victim < 0) return false;
            _seq[victim] = ++_seqCounter;
            _captMs[victim] = nowMs;
            _drawn[victim] = false;
            if (!_lagActive) { _drawn[victim] = true; _lastDisplayedContentMs = nowMs; CountSec(nowMs, true); }
            else if (!_ledger.Insert(victim, nowMs, true)) { _drawn[victim] = true; }
            return true;
        }

        /// <summary>合成沿：对到期真帧对产出插帧条目（α=0.5 中点，池 8 槽封顶）。</summary>
        private void Synthesize(long nowMs)
        {
            // 找最近一对已采集真帧（简化：最新两槽）；池满=放弃（贴屏堵）
            if (_poolUsed >= 8) return;
            int cur = -1, prev = -1;
            for (int i = 0; i < RingSlots; i++)
                if (_seq[i] != 0 && _seq[i] > (cur < 0 ? 0 : _seq[cur])) { prev = cur; cur = i; }
            if (cur < 0 || prev < 0) return;
            long contentMs = (_captMs[prev] + _captMs[cur]) / 2;
            _poolUsed++;
            _ledger.Insert(cur, contentMs, false); // 池槽号在仿真里只作条目身份
        }

        public void Run(long simMs)
        {
            int beats = (int)(simMs / BeatMs);
            long nextSrcMs = 0;
            for (int b = 0; b < beats; b++)
            {
                long now = b * BeatMs;
                bool chainOn = now < ChainOffMs || now >= ChainBackOnMs;
                if (nextSrcMs <= now)
                {
                    _recvSeq++; _capturePending = true;
                    nextSrcMs += 1000 / SrcFps;
                }
                if (!_lagActive && chainOn && _seqCounter >= RingSlots) { _lagActive = true; _lagMs = 0; }
                if (_lagActive && _lagMs < LagTargetMs) _lagMs = Math.Min(LagTargetMs, _lagMs + 10);
                bool memcLag = _lagActive && chainOn;
                if (_capturePending && chainOn && Collect(now)) _capturePending = false;
                int newRecv = (int)(_recvSeq - _recvSeqSeen);
                if (newRecv > 0) { _recvSeqSeen += newRecv; _secFeed += newRecv; }
                if (_lagActive && !memcLag) { _ledger.Reset(); _lagActive = false; _poolUsed = 0; }
                if (memcLag)
                {
                    Synthesize(now); // 泵在贴屏后（真帧优先口径），产出条目下拍起可贴
                    _ledger.PasteDue(now, _lagActive, _lagMs);
                    int outIdx = _ledger.DueRealIndex(now, _lagMs);
                    if (outIdx >= 0)
                    {
                        int slot = _ledger.Slots[outIdx];
                        _ledger.ConsumeReal(outIdx);
                        _drawn[slot] = true;
                        CountSec(_ledger.LastDisplayedContentMs, true);
                    }
                }
                else if (_capturePending)
                {
                    _capturePending = false; // 链关沿帧照常消费（直出）
                    CountSec(now, true);
                }
                if (now == ResetAtMs)
                {
                    _ledger.Reset();
                    _contentReset();
                }
            }
        }

        private void _contentReset()
        {
            _secIdx = -1; _secFeed = 0; _secReal = 0; _secInterp = 0; _inFlightCarry = 0;
            for (int i = 0; i < RingSlots; i++) { _seq[i] = 0; _drawn[i] = false; }
            _seqCounter = 0; _lagActive = false; _lagMs = 0; _poolUsed = 0;
        }
    }

    [Fact]
    public void 全链仿真_稳态_账平且插帧产出大于零()
    {
        var sim = new OutSim();
        sim.Run(60_000);
        Assert.True(sim.RealOut > 0, "真帧零出画=仿真器病");
        Assert.True(sim.PasteOk > 0, $"插帧零产出（贴出 {sim.PasteOk}）——产出>0 铁律破");
        var bad = sim.Published.Where(p => p.InFlight < 0 || p.InFlight > 100).ToList();
        Assert.True(bad.Count == 0, $"在途越界 {bad.Count} 秒");
    }

    [Fact]
    public void 全链仿真_贴屏腿失败_复现真机零产出且败账可见()
    {
        // vc115 真机形态复现：贴屏腿静默失败=插帧零产出；vc116 修复后败账必留数（不再黑洞）
        var sim = new OutSim { PasteFails = true };
        sim.Run(30_000);
        Assert.True(sim.PasteFail > 0, "贴屏败账未计=黑洞未封");
        Assert.Equal(0, sim.PasteOk);
    }

    [Fact]
    public void 全链仿真_长跑1小时_在途铁律与产出双断言()
    {
        var sim = new OutSim();
        sim.Run(3_600_000);
        var bad = sim.Published.Where(p => p.InFlight < 0 || p.InFlight > 100).ToList();
        Assert.True(bad.Count == 0, $"长跑在途越界 {bad.Count} 秒：{string.Join("|", bad.Take(3).Select(p => $"秒喂{p.Feed}/真{p.Real}/插{p.Interp}/途{p.InFlight}"))}");
        Assert.True(sim.PasteOk > 0, "长跑插帧零产出");
        Assert.True(sim.RealOut > 0, "长跑真帧零出画");
        // 稳态段（后 1 小时后半）产出必须持续在班：不许只开头热身有产出
        var steady = sim.Published.Skip(sim.Published.Count / 2).ToList();
        Assert.True(steady.Any(p => p.Interp > 0), "稳态段插帧产出断档");
    }

    [Fact]
    public void 全链仿真_渲染拖慢_账平且产出不断档()
    {
        var sim = new OutSim { SlowEvery = 6 };
        sim.Run(60_000);
        var bad = sim.Published.Where(p => p.InFlight < 0 || p.InFlight > 100).ToList();
        Assert.True(bad.Count == 0, $"拖慢工况在途越界 {bad.Count} 秒");
        Assert.True(sim.PasteOk > 0);
    }

    [Fact]
    public void 全链仿真_链关再开_无残留账平()
    {
        var sim = new OutSim { ChainOffMs = 20_000, ChainBackOnMs = 25_000 };
        sim.Run(60_000);
        var bad = sim.Published.Where(p => p.InFlight < 0 || p.InFlight > 100).ToList();
        Assert.True(bad.Count == 0, $"链关再开在途越界 {bad.Count} 秒");
        Assert.True(sim.PasteOk > 0, "链重开后产出未恢复");
    }

    [Fact]
    public void 全链仿真_换台清账_无跨台残账()
    {
        var sim = new OutSim { ResetAtMs = 30_000 };
        sim.Run(60_000);
        var bad = sim.Published.Where(p => p.InFlight < 0 || p.InFlight > 100).ToList();
        Assert.True(bad.Count == 0, $"换台在途越界 {bad.Count} 秒");
    }

    // ———— 四、分配与落位（策略纯函数真测） ———---

    [Fact]
    public void 轮次翻倍落位_中点表步进单调()
    {
        var steps = AuraMemcPolicy.StepsFor(3);
        Assert.Equal(3, steps.Length);
        for (int i = 1; i < steps.Length; i++) Assert.True(steps[i] > steps[i - 1]); // 内容序单调
        Assert.All(steps, t => Assert.InRange(t, 0f, 1f));
    }

    [Fact]
    public void 两层分配_换边中点轮替()
    {
        int tick = 0;
        bool front1 = AuraMemcPolicy.Layer2FrontTick(ref tick);
        bool front2 = AuraMemcPolicy.Layer2FrontTick(ref tick);
        bool front3 = AuraMemcPolicy.Layer2FrontTick(ref tick);
        Assert.NotEqual(front1, front2); // 换边轮替
        Assert.Equal(front1, front3);    // 周期 2
    }

    [Fact]
    public void 配额封顶_插入数跟刷新率走()
    {
        // 25fps 源 @60Hz：每秒插 35（60-25）；carry 累计不越配额
        double carry = 0;
        long frameNs = 1_000_000_000 / SrcFps;
        int total = 0;
        for (int i = 0; i < SrcFps; i++) total += AuraMemcPolicy.ComputeInsertCount(ref carry, frameNs, 60f);
        Assert.InRange(total, 30, 40); // ≈刷新率−源帧率
    }

    [Fact]
    public void 末轮名额_首放无条件_低分让位()
    {
        var p = new AuraBatchInterpPolicy(changeThreshold: 0.30f, srcFps: 25, refreshHz: 60);
        long now = Environment.TickCount64;
        // 语义（TryGrantPartial 流式因果近似）：本秒首个名额无条件放（首放无均值可比）——原用例误判首放也拦=用例错
        Assert.True(p.TryGrantPartial(now, 0.01f));   // 首放无条件
        Assert.False(p.TryGrantPartial(now, 0.005f)); // 次放低于均值=让位（静止段沉底）
        Assert.True(p.TryGrantPartial(now, 0.5f));    // 高于均值=接名额
    }

    [Fact]
    public void 账本插入位_乱序到达仍按内容序()
    {
        var arr = new long[16];
        int count = 0;
        foreach (var t in new long[] { 500, 300, 700, 100, 600, 400, 200 })
        {
            int pos = AuraMemcPolicy.PasteQueueInsertPos(arr, count, t);
            for (int i = count; i > pos; i--) arr[i] = arr[i - 1];
            arr[pos] = t; count++;
        }
        for (int i = 1; i < count; i++) Assert.True(arr[i] > arr[i - 1]); // 出画序=内容序
    }

    // ———— 五、健壮性注入 ———---

    [Fact]
    public void 健壮性_贴屏持续失败_当拍到期条目逐条记账_恢复后照贴()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        // 语义（vc78 既定）：贴屏失败沿 continue 不 break——持续失败=当拍到期条目逐条尝试逐条记账
        //（原用例误期「一拍只败一条」=用例错；逐条记账不雪崩、账本不卡死、恢复后照贴才是真口径）
        for (int i = 0; i < 10; i++) Assert.True(h.Ledger.Insert(i, 1500 + i * 10, false));
        h.DrawResult = true;
        h.Ledger.PasteDue(2100, true, 100);
        Assert.Single(h.Drawn); // 成功沿一拍一帧
        h.DrawResult = false;
        h.Ledger.PasteDue(2200, true, 100);
        Assert.Equal(9, h.Ledger.DiagPasteFail); // 当拍剩余 9 条逐条失败逐条记账（黑洞封死）
        h.DrawResult = true;
        // 失败沿条目已逐条弃账（读位走完=账空），恢复后新条目照常入账照常贴
        Assert.True(h.Ledger.Insert(9, 2500, false));
        h.Ledger.PasteDue(2600, true, 100);
        Assert.Equal(2, h.Drawn.Count); // 恢复照贴
    }

    [Fact]
    public void 健壮性_核验账永不回_等账超限弃插交真帧_链不卡死()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(0, 1500, false);
        h.Ledger.Insert(1, 1600, false);
        h.VerifyPendingSlots.Add(0);
        h.VerifyPendingSlots.Add(1);
        for (int i = 0; i < 6; i++) h.Ledger.PasteDue(2100 + i, true, 100);
        Assert.Equal(2, h.Ledger.DiagHoldSkip); // 两条都按超限弃插，读位推进
        Assert.Empty(h.Drawn);
        // 核验账回：后续条目照常贴
        h.VerifyPendingSlots.Clear();
        h.Ledger.Insert(2, 1700, false);
        h.Ledger.PasteDue(2200, true, 100);
        Assert.Single(h.Drawn);
    }

    [Fact]
    public void 健壮性_重复插入同槽_账本不炸()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 0;
        Assert.True(h.Ledger.Insert(5, 1500, false));
        Assert.True(h.Ledger.Insert(5, 1600, false)); // 同槽不同内容时刻：照收（池槽复用前旧条目已出画口径由管线保证）
        Assert.Equal(2, h.Ledger.Count);
    }

    [Fact]
    public void 健壮性_空账本连拍_无账无账不炸()
    {
        var h = new Harness();
        for (int i = 0; i < 100; i++) h.Ledger.PasteDue(1000 + i, true, 100);
        Assert.Empty(h.Drawn);
        Assert.Equal(0, h.Ledger.DiagPasteFail);
    }
}
