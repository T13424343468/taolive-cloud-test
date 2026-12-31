using System;

namespace TaoAura.Video;

/// <summary>
/// vc113 出料账本（账本直读）——平台无关核心（沙箱仿真批 2026-12-31）：
/// 贴屏队拆除后的统一出料账本，条目按内容时刻升序混排（真帧环槽/插帧池槽），出画序恒等于内容序
/// （vc83 严格按序口径）。索引非帧，零新增显存。读位即出画位：队满闸与逐帧批深等待随队拆除
/// （vc112 真机实锤：队容量 8 按老批深 300ms 定，批深改回 1 秒后队满闸把产出结构性锁死在约 8 帧/秒）。
/// 保留闸：等账兜底（核验账未回先等 2 拍，超限弃插交真帧）、超车兜底（宁迟勿倒）、gateBad 沿弃（宁缺勿花）。
/// 逻辑本体抽到平台无关类，供沙箱全链仿真测试（老板令「沙箱也测」）；管线侧经委托缝协作，行为逐字平移。
/// </summary>
public sealed class AuraMemcLedger
{
    /// <summary>账本条目容量（≈1 秒帧序列：25 真帧+35 插帧封顶仍有余量）。</summary>
    public const int Cap = 64;

    private readonly long[] _contentMs = new long[Cap];  // 条目内容时刻（升序）
    private readonly int[] _slot = new int[Cap];         // 条目槽号（真帧=环槽，插帧=池槽）
    private readonly bool[] _isReal = new bool[Cap];     // true=真帧（环槽直出），false=插帧（池槽贴出）
    private readonly bool[] _done = new bool[Cap];       // 条目已出画旗（读位只跨已出画条目）

    // —— 直读别名（管线侧既有直读点零改动平移；渲染线程私有，无并发）——
    /// <summary>条目内容时刻数组（升序）。</summary>
    public long[] ContentMs => _contentMs;
    /// <summary>条目槽号数组（真帧=环槽，插帧=池槽）。</summary>
    public int[] Slots => _slot;
    /// <summary>真帧旗数组。</summary>
    public bool[] IsRealFlags => _isReal;
    /// <summary>已出画旗数组。</summary>
    public bool[] DoneFlags => _done;

    /// <summary>条目数（读位之后仍在账的条目含在内）。</summary>
    public int Count { get; set; }

    /// <summary>读位（下一条待出画条目下标）。</summary>
    public int ReadIdx { get; set; }

    /// <summary>占用水位峰值（窗内账本积压峰值，队积压账口径）。</summary>
    public long Watermark { get; set; }

    /// <summary>贴屏等账拍数（vc86 刀1：核验账未回先等 2 拍，超限弃插）。</summary>
    public int HoldBeats { get; set; }

    /// <summary>最近上屏真帧内容时刻（超车判据：插帧内容落后屏=跳过，宁迟勿倒）。</summary>
    public long LastDisplayedContentMs { get; set; }

    // —— 窗内诊断账（管线侧静默闸账行直读，随窗清由管线调 ResetWindowCounters）——
    /// <summary>窗内实际贴出数。</summary>
    public int DiagPasteCount { get; set; }
    /// <summary>窗内超车跳过数（唯一丢弃路径，账可见）。</summary>
    public int DiagOvertakeSkip { get; set; }
    /// <summary>窗内等账超限弃插数（vc86 刀1）。</summary>
    public int DiagHoldSkip { get; set; }
    /// <summary>窗内账本满载弃条目数（vc113：真帧条目挤不进=读位停走异常信号）。</summary>
    public int DiagLedgerFull { get; set; }
    /// <summary>窗内贴屏失败数（vc116 补盲：DrawInterp 返回 false=条目过全闸却没出画，
    /// 原实现零计数零日志=插帧零产出定不了死因的真黑洞，真机 vc115 实锤）。</summary>
    public int DiagPasteFail { get; set; }
    /// <summary>最近一次实际贴屏延迟毫秒（-1=无账）。</summary>
    public long DiagLastPasteDelayMs { get; set; } = -1;

    // —— 协作缝（管线侧装配；沙箱测试侧用桩替，只桩 GPU 执行层不桩业务逻辑）——
    /// <summary>池槽核验账在途判据（在途=先等账）。</summary>
    public Func<int, bool>? VerifyPending { get; set; }
    /// <summary>取走池槽判坏旗（取走即清，SAD 闸账后到沿弃）。</summary>
    public Func<int, bool>? TakeGateBad { get; set; }
    /// <summary>归还插帧池槽。</summary>
    public Action<int>? FreePool { get; set; }
    /// <summary>贴一插帧帧出画（false=上屏失败，不计产出账）。</summary>
    public Func<int, bool>? DrawInterp { get; set; }
    /// <summary>闸账日志（去重由管线侧管）。</summary>
    public Action<string, string>? LogGate { get; set; }
    /// <summary>内容秒账（读数=正播那一秒的实际帧数；isReal=真帧出画沿）。</summary>
    public Action<long, bool>? CountFrame { get; set; }
    /// <summary>插帧贴出成功沿（产出账：InterpOn/滑窗/校准账，管线侧口径不变）。</summary>
    public Action<long, long, long>? OnInterpPasted { get; set; } // (nowMs, contentMs, lagMs)
    /// <summary>真帧条目出画沿（环槽标已出；内容时刻跟走由账本自记）。</summary>
    public Action<int>? OnRealShown { get; set; }

    /// <summary>读位内容时刻（账空=屏上内容时刻；排活窗口判据用）。</summary>
    public long ReadContentMs => ReadIdx < Count ? _contentMs[ReadIdx] : LastDisplayedContentMs;

    /// <summary>出料账本插入（渲染线程）：条目按内容时刻升序混排。
    /// 插帧条目迟到（读位已过内容位）不入账交真帧（宁迟勿倒）；账本满载先压缩，仍满=读位停走异常，
    /// 插帧条目弃（宁缺勿花）、真帧条目弃并记账（环槽走覆写兜底）。</summary>
    public bool Insert(int slot, long contentMs, bool isReal)
    {
        if (!isReal)
        {
            if (contentMs <= ReadContentMs) return false; // 迟到插帧（读位已过内容位）：不入账交真帧
        }
        if (Count >= Cap)
        {
            Compact();
            if (Count >= Cap) { DiagLedgerFull++; return false; }
        }
        int pos = AuraMemcPolicy.PasteQueueInsertPos(_contentMs, Count, contentMs);
        for (int i = Count; i > pos; i--)
        {
            _contentMs[i] = _contentMs[i - 1];
            _slot[i] = _slot[i - 1];
            _isReal[i] = _isReal[i - 1];
            _done[i] = _done[i - 1];
        }
        _contentMs[pos] = contentMs;
        _slot[pos] = slot;
        _isReal[pos] = isReal;
        _done[pos] = false;
        Count++;
        return true;
    }

    /// <summary>贴屏（渲染线程，每拍调）：账本读位起，到期插帧条目先贴（一拍一帧）。
    /// 真帧在前=贴屏相位结束（真帧出画走账本真帧腿，先贴内容更早的插帧帧口径不变）。</summary>
    public void PasteDue(long nowMs, bool lagActive, int lagMs)
    {
        if (!lagActive) return; // vc75：滞后激活前账本不放行（热身插帧帧内容超前于屏，贴出=倒退）
        if (ReadIdx >= Count) { HoldBeats = 0; return; } // vc86 刀1：账空清等账
        Watermark = Math.Max(Watermark, Count - ReadIdx); // vc113：队积压账改账本占用水位
        while (ReadIdx < Count)
        {
            int i = ReadIdx;
            if (_isReal[i]) break; // 真帧在前：贴屏相位结束（真帧出画走账本真帧腿，先贴内容更早的插帧帧口径不变）
            if (_contentMs[i] + lagMs > nowMs) break; // 未到期（条目按内容序，后面更晚）：下拍再贴
            int poolIdx = _slot[i];
            long contentMs = _contentMs[i];
            // vc86 刀1（vc107 自供体搬回）：贴屏沿兜底闸——核验账未回（块级在途/账户在途）先等 2 拍，
            // 超限弃插交真帧。GPU 拥塞时账晚于贴屏到期返回，坏帧先上屏、判坏标落在已释放槽上拦了个空；
            // 等账封死竞态，超限=拥塞深期宁缺勿花交真帧（推演：墙钟≤120ms 零损耗，≥200ms 全弃插）。
            if ((VerifyPending?.Invoke(poolIdx) ?? false) && HoldBeats < 2)
            {
                HoldBeats++;
                break; // 条目留账本，下拍再判
            }
            HoldBeats = 0;
            _done[i] = true;
            ReadIdx++;
            // vc85 异步核验（vc107 自供体搬回）：SAD 闸判坏的对（账后到）沿丢弃交真帧（宁缺勿花，账在 ProcessPairAccounts 已记）
            if (TakeGateBad?.Invoke(poolIdx) ?? false)
            {
                FreePool?.Invoke(poolIdx);
                continue;
            }
            // vc86 刀1 超限：等满 2 拍账仍未回=未核验，弃插交真帧（拥塞深期宁缺勿花，账随后到沿照常收）
            if (VerifyPending?.Invoke(poolIdx) ?? false)
            {
                FreePool?.Invoke(poolIdx);
                DiagHoldSkip++;
                LogGate?.Invoke("等账超限", $"核验账超 2 拍未回，弃插交真帧（内容 {contentMs}）");
                continue;
            }
            // vc78 超车兜底（账本按序出画不应发生，保留防账本外迟到条目）：宁迟勿倒
            if (LastDisplayedContentMs >= contentMs)
            {
                FreePool?.Invoke(poolIdx);
                DiagOvertakeSkip++; // vc78 诊断账
                LogGate?.Invoke("超车", $"贴屏超车跳过（插帧内容 {contentMs}，屏已到 {LastDisplayedContentMs}）：宁迟勿倒");
                continue;
            }
            // vc78 审查修正：上屏失败（屏保持原状）不计产出账——虚账=AI 标虚亮=状态造假
            // vc116 补盲：失败沿必记账+首三次落日志（原实现零计数零日志=真机 vc115 插帧零产出黑洞）
            if (!(DrawInterp?.Invoke(poolIdx) ?? false))
            {
                FreePool?.Invoke(poolIdx);
                DiagPasteFail++;
                LogGate?.Invoke("贴屏败", $"插帧条目过全闸贴屏失败（内容 {contentMs}，池槽 {poolIdx}），屏保持原状交真帧");
                continue;
            }
            FreePool?.Invoke(poolIdx);
            DiagPasteCount++;              // vc73 诊断账
            DiagLastPasteDelayMs = nowMs - (contentMs + lagMs);
            CountFrame?.Invoke(contentMs, false); // vc93 刀二：插帧贴屏沿入内容秒账（读数=正播那一秒的实际帧数）
            OnInterpPasted?.Invoke(nowMs, contentMs, lagMs); // 产出账（与 UploadInterpOutput 同口径）：合成成功贴屏=插帧链有产出
            break; // 一拍一帧
        }
        Advance();
    }

    /// <summary>vc113 账本直读：读位起最旧到期真帧条目下标（-1=无）。条目按内容序，真帧出画序=内容序
    ///（原环全扫选最旧到期帧口径平移到账本；真帧纹理仍从环直出，零拷贝）。</summary>
    public int DueRealIndex(long nowMs, int lagMs)
    {
        for (int i = ReadIdx; i < Count; i++)
        {
            if (!_isReal[i]) continue;
            if (_contentMs[i] + lagMs > nowMs) return -1; // 未到期（按内容序，后面更晚）
            return i;
        }
        return -1;
    }

    /// <summary>vc113 账本直读：真帧条目出画沿消费——环槽标已出、内容时刻跟走、真帧入内容秒账、
    /// 读位直推；读位前方被跳过的到期插帧条目（等账中/未贴出）内容已落后本真帧=宁迟勿倒沿弃，池槽归还。</summary>
    public void ConsumeReal(int idx)
    {
        int slot = _slot[idx];
        long contentMs = _contentMs[idx];
        for (int i = ReadIdx; i < idx; i++)
        {
            if (_done[i] || _isReal[i]) continue;
            FreePool?.Invoke(_slot[i]); // 池槽归还（在途核验账不动，孤儿收账沿自清）
            _done[i] = true;
            DiagOvertakeSkip++;
        }
        _done[idx] = true;
        ReadIdx = idx + 1;
        OnRealShown?.Invoke(slot);
        LastDisplayedContentMs = contentMs; // vc78：上屏内容时刻跟走（超车判据基准）
        CountFrame?.Invoke(contentMs, true); // vc93 刀二：真帧出画沿入内容秒账
        Advance();
    }

    /// <summary>vc113 账本读位推进：只跨已出画条目；读位走到尾=整本清空，过半=压缩（搬平摊还插入扫描成本）。</summary>
    public void Advance()
    {
        while (ReadIdx < Count && _done[ReadIdx]) ReadIdx++;
        if (ReadIdx >= Count) { Count = 0; ReadIdx = 0; }
        else if (ReadIdx >= Cap / 2) Compact();
    }

    /// <summary>vc113 账本压缩：读位前已出画条目搬走，未出画条目前移（渲染线程私有，无并发）。</summary>
    public void Compact()
    {
        if (ReadIdx <= 0) return;
        int remain = Count - ReadIdx;
        for (int i = 0; i < remain; i++)
        {
            _contentMs[i] = _contentMs[i + ReadIdx];
            _slot[i] = _slot[i + ReadIdx];
            _isReal[i] = _isReal[i + ReadIdx];
            _done[i] = _done[i + ReadIdx];
        }
        Count = remain;
        ReadIdx = 0;
    }

    /// <summary>换台清账：条目索引非帧，池槽已全部释放（管线侧负责）。</summary>
    public void Reset()
    {
        Count = 0; ReadIdx = 0; Watermark = 0; HoldBeats = 0; LastDisplayedContentMs = 0;
        DiagLastPasteDelayMs = -1;
    }

    /// <summary>窗随资源清（5 秒诊断窗沿，口径同管线静默闸账）。</summary>
    public void ResetWindowCounters()
    {
        DiagPasteCount = 0; DiagOvertakeSkip = 0; DiagHoldSkip = 0; DiagLedgerFull = 0; DiagPasteFail = 0; Watermark = 0;
    }
}
