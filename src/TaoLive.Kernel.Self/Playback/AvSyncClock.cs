namespace TaoLive.Kernel.Self.Playback;

/// <summary>
/// 自研内核 M3：音画同步时钟（音频主钟口径，直播标准打法）。
/// 音频 PTS 走到哪，画面跟到哪：迟帧丢弃保实时，早帧等待防抢跑。
/// </summary>
public sealed class AvSyncClock
{
    /// <summary>迟帧丢弃阈值（毫秒）：画面落后音频超过此值直接丢帧追实时。</summary>
    public const int LateDropMs = 40;

    /// <summary>早帧等待上限（毫秒）：画面超前音频超过此值才挂起等待，防抖动。</summary>
    public const int EarlyWaitMs = 12;

    private ulong _audioPts90k;
    private bool _audioStarted;

    /// <summary>当前主钟（秒）。</summary>
    public double NowSeconds => _audioPts90k / 90000.0;

    /// <summary>音频沿：每解出一段音频推进主钟。音频没来之前主钟不动（画面不自行抢跑）。</summary>
    public void OnAudio(ulong pts90k)
    {
        if (!_audioStarted || pts90k > _audioPts90k)
            _audioPts90k = pts90k;
        _audioStarted = true;
    }

    public bool AudioStarted => _audioStarted;

    /// <summary>换源清账（源内核 NotifySourceChanged 口径）：旧台的水不入新台，钟账随换源清。</summary>
    public void Reset()
    {
        _audioPts90k = 0;
        _audioStarted = false;
    }

    /// <summary>画面帧裁决。</summary>
    public FrameDecision Judge(ulong videoPts90k)
    {
        if (!_audioStarted)
            return FrameDecision.WaitAudio; // 音频未起：画面不抢跑（vc49 挂面闸口径：无账不放行）

        long diffMs = ((long)videoPts90k - (long)_audioPts90k) * 1000 / 90000;
        if (diffMs < -LateDropMs)
            return FrameDecision.DropLate;   // 迟到帧：丢弃追实时
        if (diffMs > EarlyWaitMs)
            return FrameDecision.Wait;       // 早帧：挂起等主钟
        return FrameDecision.Paint;          // 准点：出画
    }
}

public enum FrameDecision
{
    /// <summary>准点出画。</summary>
    Paint,
    /// <summary>早帧挂起等待主钟。</summary>
    Wait,
    /// <summary>迟帧丢弃追实时。</summary>
    DropLate,
    /// <summary>音频未起，画面等待（不抢跑）。</summary>
    WaitAudio,
}
