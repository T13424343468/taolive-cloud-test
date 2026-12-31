using TaoAura.Video;
using Xunit;

namespace TaoAura.Video.Tests;

/// <summary>
/// 出料账本全链仿真（沙箱仿真批 2026-12-31，老板令「沙箱也测」）：
/// vc113 账本直读逻辑本体（AuraMemcLedger）在 CPU 上逐闸验证——只桩 GPU 执行层，不桩业务逻辑。
/// 覆盖：按内容序混排出画、迟到不入账、账满压缩、到期先贴/一拍一帧、等账 2 拍超限、
/// gateBad 沿弃、超车兜底、上屏失败不计产出、真帧出画推进读位、读位清空与压缩、滞后激活前不放行。
/// </summary>
public class AuraMemcLedgerTests
{
    private sealed class Harness
    {
        public AuraMemcLedger Ledger = new();
        public List<int> Freed = new();
        public List<int> Drawn = new();
        public List<(long ContentMs, bool Real)> Counted = new();
        public List<(long NowMs, long ContentMs, long LagMs)> Pasted = new();
        public HashSet<int> VerifyPendingSlots = new();
        public HashSet<int> GateBadSlots = new();
        public bool DrawResult = true;
        public int LagMs;
        public bool LagActive;

        public Harness(int lagMs = 100, bool lagActive = true)
        {
            // 滞后量与激活态按调用传入 PasteDue/DueRealIndex，账本不持有状态
            LagMs = lagMs;
            LagActive = lagActive;
            Ledger.VerifyPending = i => VerifyPendingSlots.Contains(i);
            Ledger.TakeGateBad = i => { if (GateBadSlots.Remove(i)) return true; return false; };
            Ledger.FreePool = i => Freed.Add(i);
            Ledger.DrawInterp = i => { if (DrawResult) { Drawn.Add(i); return true; } return false; };
            Ledger.LogGate = (_, _) => { };
            Ledger.CountFrame = (contentMs, real) => Counted.Add((contentMs, real));
            Ledger.OnInterpPasted = (nowMs, contentMs, lagMs) => Pasted.Add((nowMs, contentMs, lagMs));
            Ledger.OnRealShown = _ => { };
        }
    }

    [Fact]
    public void 插入按内容序混排_真帧插帧交错出画序等于内容序()
    {
        var h = new Harness();
        Assert.True(h.Ledger.Insert(0, 1000, true));
        Assert.True(h.Ledger.Insert(1, 1500, false));
        Assert.True(h.Ledger.Insert(2, 2000, true));
        Assert.Equal(3, h.Ledger.Count);
        // 读位=内容最早的真帧（1000），到期（1000+100≤1100）
        Assert.Equal(0, h.Ledger.DueRealIndex(1100, 100));
        h.Ledger.ConsumeReal(0);
        Assert.Equal(1000, h.Ledger.LastDisplayedContentMs);
        Assert.Equal(1, h.Ledger.ReadIdx);
        // 真帧已出画，读位=到期插帧条目（1500）：先贴内容更早的插帧帧
        h.Ledger.PasteDue(2100, true, 100);
        Assert.Single(h.Drawn);
        Assert.Equal(1, h.Drawn[0]);
        Assert.Equal(1, h.Ledger.DiagPasteCount);
    }

    [Fact]
    public void 迟到插帧不入账_交真帧()
    {
        var h = new Harness();
        h.Ledger.Insert(0, 1000, true);
        h.Ledger.ConsumeReal(0);
        Assert.Equal(1000, h.Ledger.LastDisplayedContentMs);
        Assert.False(h.Ledger.Insert(1, 1000, false)); // 读位已过内容位
        Assert.False(h.Ledger.Insert(1, 900, false));
        Assert.True(h.Ledger.Insert(1, 1500, false));   // 未迟到照常入账
    }

    [Fact]
    public void 账本满载先压缩_仍满拒插并记账()
    {
        var h = new Harness();
        for (int i = 0; i < AuraMemcLedger.Cap; i++)
            Assert.True(h.Ledger.Insert(i, 1000 + i, true));
        Assert.False(h.Ledger.Insert(99, 9999, true)); // 满载：压缩后仍满
        Assert.Equal(1, h.Ledger.DiagLedgerFull);
    }

    [Fact]
    public void 到期插帧先贴_一拍一帧_产出账齐全()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(5, 1500, false);
        h.Ledger.Insert(6, 1600, false);
        h.Ledger.PasteDue(2100, true, 100);
        Assert.Single(h.Drawn);      // 一拍一帧
        Assert.Equal(5, h.Drawn[0]); // 内容更早的先贴
        Assert.Single(h.Pasted);
        Assert.Equal(1, h.Ledger.DiagPasteCount);
        Assert.Equal(1, h.Counted.Count(c => !c.Real)); // 内容秒账入账
        Assert.Equal(5, h.Freed.Single()); // 池槽归还
    }

    [Fact]
    public void 未到期不贴_下拍再判()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(5, 1500, false);
        h.Ledger.PasteDue(1550, true, 100); // 1500+100 > 1550
        Assert.Empty(h.Drawn);
        Assert.Equal(0, h.Ledger.DiagPasteCount);
        h.Ledger.PasteDue(1600, true, 100); // 到点即贴
        Assert.Single(h.Drawn);
    }

    [Fact]
    public void 等账闸_核验在途先等2拍_超限弃插交真帧()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(5, 1500, false);
        h.VerifyPendingSlots.Add(5);
        h.Ledger.PasteDue(2100, true, 100); // 第1拍：等
        Assert.Equal(1, h.Ledger.HoldBeats);
        h.Ledger.PasteDue(2100, true, 100); // 第2拍：等
        Assert.Equal(2, h.Ledger.HoldBeats);
        h.Ledger.PasteDue(2100, true, 100); // 第3拍：超限弃插
        Assert.Equal(1, h.Ledger.DiagHoldSkip);
        Assert.Contains(5, h.Freed);
        Assert.Empty(h.Drawn);
        Assert.Equal(0, h.Ledger.DiagPasteCount);
    }

    [Fact]
    public void 判坏沿弃_池槽归还不计产出()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(5, 1500, false);
        h.GateBadSlots.Add(5);
        h.Ledger.PasteDue(2100, true, 100);
        Assert.Contains(5, h.Freed);
        Assert.Empty(h.Drawn);
        Assert.Empty(h.Pasted);
        Assert.Equal(0, h.Ledger.DiagPasteCount);
    }

    [Fact]
    public void 超车兜底_屏已过内容时刻_宁迟勿倒()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(5, 1500, false);
        h.Ledger.LastDisplayedContentMs = 1600; // 屏超车（账本外推进，防账本外迟到条目）
        h.Ledger.PasteDue(2100, true, 100);
        Assert.Equal(1, h.Ledger.DiagOvertakeSkip);
        Assert.Contains(5, h.Freed);
        Assert.Empty(h.Drawn);
    }

    [Fact]
    public void 上屏失败_不计产出账_池槽照还()
    {
        var h = new Harness { DrawResult = false };
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(5, 1500, false);
        h.Ledger.PasteDue(2100, true, 100);
        Assert.Contains(5, h.Freed);
        Assert.Empty(h.Pasted);
        Assert.Equal(0, h.Ledger.DiagPasteCount);
    }

    [Fact]
    public void 真帧出画沿_跳过前方未贴插帧条目_宁迟勿倒()
    {
        var h = new Harness();
        h.Ledger.Insert(1, 1500, false); // 未贴出的插帧条目
        h.Ledger.Insert(2, 2000, true);
        Assert.Equal(1, h.Ledger.DueRealIndex(2100, 100)); // 真帧在 idx=1
        h.Ledger.ConsumeReal(1);
        Assert.Equal(1, h.Ledger.DiagOvertakeSkip); // 前方插帧条目沿弃
        Assert.Contains(1, h.Freed);                // 池槽归还
        Assert.Equal(2000, h.Ledger.LastDisplayedContentMs);
        Assert.Equal(0, h.Ledger.Count); // 读位到尾=整本清空
        Assert.Equal(0, h.Ledger.ReadIdx);
        Assert.Contains((2000L, true), h.Counted);  // 真帧入内容秒账
    }

    [Fact]
    public void 读位走到尾整本清空_过半压缩()
    {
        var h = new Harness();
        for (int i = 0; i < 40; i++) h.Ledger.Insert(i, 1000 + i, true);
        // 逐帧消费 33 帧：读位过半（32）触发压缩，第 33 帧消费后读位=1
        for (int i = 0; i < 33; i++)
        {
            int due = h.Ledger.DueRealIndex(5000, 0);
            Assert.True(due >= 0);
            h.Ledger.ConsumeReal(due);
        }
        Assert.Equal(8, h.Ledger.Count);  // 压缩后剩 8 条，第 33 帧消费掉 1 条
        Assert.Equal(1, h.Ledger.ReadIdx);
        Assert.Equal(1032, h.Ledger.ContentMs[0]); // 未出画条目前移
        // 消费完全部：读位到尾=整本清空
        for (int i = 0; i < 7; i++)
        {
            int due = h.Ledger.DueRealIndex(5000, 0);
            Assert.True(due >= 0);
            h.Ledger.ConsumeReal(due);
        }
        Assert.Equal(0, h.Ledger.Count);
        Assert.Equal(0, h.Ledger.ReadIdx);
    }

    [Fact]
    public void 滞后激活前账本不放行()
    {
        var h = new Harness(lagActive: false);
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(5, 1500, false);
        h.Ledger.PasteDue(2100, false, 100);
        Assert.Empty(h.Drawn);
        Assert.Equal(0, h.Ledger.DiagPasteCount);
    }

    [Fact]
    public void 占用水位随积压抬升()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        for (int i = 0; i < 3; i++) h.Ledger.Insert(10 + i, 1500 + i, false);
        h.Ledger.PasteDue(2100, true, 100);
        Assert.Equal(3, h.Ledger.Watermark); // 3 条在账未出画
    }

    // —— 抖动批（2026-12-31 老板令：异常/网络抖动/真机性能抖动要覆盖）——

    [Fact]
    public void 网络抖动_真帧迟到补入_前方插帧沿弃_后方照贴()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(5, 1300, false); // 插帧条目先入账
        h.Ledger.Insert(6, 1500, false);
        // 网络抖动：真帧 1400 迟到补入，按内容序插到 1300 与 1500 之间
        Assert.True(h.Ledger.Insert(2, 1400, true));
        Assert.Equal(1, h.Ledger.DueRealIndex(2100, 100)); // 真帧在 idx=1
        h.Ledger.ConsumeReal(1);
        Assert.Equal(1, h.Ledger.DiagOvertakeSkip); // 前方 1300 已落后屏=沿弃（宁迟勿倒）
        Assert.Contains(5, h.Freed);                // 池槽归还
        Assert.Equal(1400, h.Ledger.LastDisplayedContentMs);
        // 后方 1500 未受牵连，到期照贴
        h.Ledger.PasteDue(2100, true, 100);
        Assert.Single(h.Drawn);
        Assert.Equal(6, h.Drawn[0]);
        Assert.Equal(1, h.Ledger.DiagPasteCount);
    }

    [Fact]
    public void 滞后抖动_忽大忽小_未到期不贴_到点即贴_延迟账不为负()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(5, 1500, false);
        h.Ledger.PasteDue(1600, true, 500); // 滞后突增：1500+500 > 1600，未到期不贴
        Assert.Empty(h.Drawn);
        Assert.Equal(0, h.Ledger.DiagPasteCount);
        h.Ledger.PasteDue(1600, true, 100); // 滞后回落：到点即贴
        Assert.Single(h.Drawn);
        Assert.Equal(1, h.Ledger.DiagPasteCount);
        Assert.True(h.Ledger.DiagLastPasteDelayMs >= 0); // 贴屏只在到期后发生，延迟账恒不为负
    }

    [Fact]
    public void 渲染拍点抖动_忽快忽慢_一拍一帧不超发()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        for (int i = 0; i < 3; i++) h.Ledger.Insert(5 + i, 1500 + i * 100, false);
        h.Ledger.PasteDue(2100, true, 100);  // 正常拍
        Assert.Single(h.Drawn);
        h.Ledger.PasteDue(2116, true, 100);  // 快拍（16ms 后）
        Assert.Equal(2, h.Drawn.Count);
        h.Ledger.PasteDue(2400, true, 100);  // 渲染循环卡 284ms 后的补拍：仍一拍一帧，不爆发超发
        Assert.Equal(3, h.Drawn.Count);
        Assert.Equal(3, h.Ledger.DiagPasteCount);
    }

    [Fact]
    public void 拥塞恢复_等账超限弃插后_账回恢复贴屏()
    {
        var h = new Harness();
        h.Ledger.LastDisplayedContentMs = 1000;
        h.Ledger.Insert(5, 1500, false);
        h.Ledger.Insert(6, 1600, false);
        h.VerifyPendingSlots.Add(5);
        h.Ledger.PasteDue(2100, true, 100); // 第1拍：等
        h.Ledger.PasteDue(2100, true, 100); // 第2拍：等
        h.Ledger.PasteDue(2100, true, 100); // 第3拍：超限弃插；同拍后方条目不受牵连照贴
        Assert.Equal(1, h.Ledger.DiagHoldSkip);
        Assert.Contains(5, h.Freed);
        Assert.Equal(0, h.Ledger.HoldBeats); // 超限后等账拍清零
        Assert.Single(h.Drawn);              // 拥塞条目弃，后方 1600 正常贴出
        Assert.Equal(6, h.Drawn[0]);
        Assert.Equal(1, h.Ledger.DiagPasteCount);
        // 拥塞解除（核验账回）：后续条目恢复常规贴屏路径
        h.VerifyPendingSlots.Clear();
        h.Ledger.Insert(7, 1700, false);
        h.Ledger.PasteDue(2200, true, 100);
        Assert.Equal(2, h.Drawn.Count);
        Assert.Equal(7, h.Drawn[1]);
        Assert.Equal(2, h.Ledger.DiagPasteCount);
    }
}
