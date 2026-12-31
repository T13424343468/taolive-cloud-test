using System;

namespace TaoAura.Video;

/// <summary>
/// 解码帧环形缓冲账（超帧超分方案稿 04 节落点 08，2026-12-21 老板令「落码 先只出手机端看效果」）：
/// 槽位账目纯逻辑——GL 纹理槽由管线持有（渲染线程专用），本类只管序号推进与读写槽位判定，
/// 铁律=槽位被覆盖前必须已被批插节点消费或明确跳过，不允许读写同槽。全测可达。
/// 容量 4–6 槽（方案稿口径：1080p 每帧约 8MB，共 32–48MB GPU 内存）。
/// </summary>
public sealed class AuraDecodedFrameRing
{
    /// <summary>容量下限（方案稿口径 4 槽）。</summary>
    public const int MinSlots = 4;
    /// <summary>容量上限（方案稿口径 6 槽）。</summary>
    public const int MaxSlots = 6;

    private readonly int _slots;
    private long _writeSeq;     // 已写入帧序号（首帧=1；0=空环）
    private long _consumedSeq;  // 已被批插节点消费/明确跳过的最大帧序号

    /// <param name="slots">槽位数（4–6）。</param>
    public AuraDecodedFrameRing(int slots = 5)
    {
        if (slots < MinSlots || slots > MaxSlots)
            throw new ArgumentOutOfRangeException(nameof(slots), $"容量须在 {MinSlots}–{MaxSlots} 槽");
        _slots = slots;
    }

    /// <summary>槽位数。</summary>
    public int Slots => _slots;

    /// <summary>已写入帧数（序号口径）。</summary>
    public long WrittenCount => _writeSeq;

    /// <summary>已消费帧数（序号口径；vc87 首单落账用）。</summary>
    public long ConsumedCount => _consumedSeq;

    /// <summary>
    /// 采集指针前移一格，返回本帧应写入的槽位。槽位被覆盖前检查消费账：
    /// 待覆盖槽的帧序号（writeSeq+1-slots）必须已消费（≤_consumedSeq），否则返回 -1 拒写（防读写同槽）。
    /// </summary>
    public int AdvanceWrite()
    {
        long next = _writeSeq + 1;
        long victim = next - _slots; // 将被覆盖的帧序号（≤0=空槽/首轮）
        if (victim > 0 && victim > _consumedSeq)
            return -1; // 覆盖目标未消费：拒写，批插节点先消费（管线侧跳过本帧采集）
        _writeSeq = next;
        return (int)((next - 1) % _slots);
    }

    /// <summary>
    /// 取批插帧对（prev, cur）的槽位：最新完整对=（writeSeq-1, writeSeq），
    /// 呈现指针落后采集 2–3 帧（方案稿 80–120ms 前瞻窗口）由管线侧拍点保证——
    /// 空拍插值发生在真帧间隙，取材对恒为最近两个真帧。无完整对返回 -1。
    /// </summary>
    public (int prevSlot, int curSlot) TryGetInterpPair()
    {
        if (_writeSeq < 2)
            return (-1, -1); // 首帧无 prev，插帧从第二帧起
        long prev = _writeSeq - 1, cur = _writeSeq;
        // 消费账推进：帧对已取用=明确消费（覆盖前豁免达成）
        if (prev > _consumedSeq) _consumedSeq = prev;
        if (cur > _consumedSeq) _consumedSeq = cur;
        return ((int)((prev - 1) % _slots), (int)((cur - 1) % _slots));
    }

    /// <summary>
    /// 只看不取（vc54 无损写法：变化分挪工作线程，零拷贝直读环槽）：
    /// 返回最新完整帧对槽位但不推进消费账——未消费槽受 AdvanceWrite 拒写铁律保护，
    /// 工作线程直读期间渲染线程不会覆盖（环满拒写=天然背压）。无完整对返回 -1。
    /// </summary>
    public (int prevSlot, int curSlot) TryPeekInterpPair()
    {
        if (_writeSeq < 2)
            return (-1, -1);
        long prev = _writeSeq - 1, cur = _writeSeq;
        return ((int)((prev - 1) % _slots), (int)((cur - 1) % _slots));
    }

    /// <summary>换台/seek 清账：序号归零，纹理槽由管线侧重建（跨源残影防污染）。</summary>
    public void Reset()
    {
        _writeSeq = 0;
        _consumedSeq = 0;
    }
}
