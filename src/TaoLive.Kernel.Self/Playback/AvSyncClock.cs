namespace TaoLive.Kernel.Self.Playback;

/// <summary>
/// 自研内核 M3：音画同步时钟（音频锚定+墙钟推进口径）。
/// 首个音频 PTS 锚定主钟，之后主钟随墙钟匀速前进（Advance），音频沿不再推钟——
/// 旧口径「音频沿=把钟推到最新音频 PTS」撞上整段喂入节奏：解包走完音频先立钟，
/// 钟被一口气拽到片段尾，整段视频帧全部被判迟帧丢弃（每 5 秒只出 1 帧幻灯片，
/// 云测趟 53054310905 实锤纹理=0）。断流恢复/直播边对准走显式重锚（NeedsReanchor/Reanchor）。
/// </summary>
public sealed class AvSyncClock
{
    /// <summary>迟帧丢弃阈值（毫秒）：画面落后音频超过此值直接丢帧追实时。</summary>
    public const int LateDropMs = 40;

    /// <summary>早帧等待上限（毫秒）：画面超前音频超过此值才挂起等待，防抖动。</summary>
    public const int EarlyWaitMs = 12;

    /// <summary>重锚判定阈值（毫秒）：沿超前主钟超过此值=内容跳变（断流恢复/直播边对准）。</summary>
    public const int ReanchorAheadMs = 2000;

    private ulong _anchorPts90k;
    private long _advancedMs;
    private bool _started;

    /// <summary>当前主钟（秒）。</summary>
    public double NowSeconds => NowPts90k / 90000.0;

    /// <summary>当前主钟（90kHz）：锚点沿 + 墙钟推进量。</summary>
    public ulong NowPts90k => _anchorPts90k + (ulong)(_advancedMs * 90);

    /// <summary>音频沿：仅首次调用生效=锚定主钟。之后的音频沿一律忽略——
    /// 钟随墙钟走，音频沿推钟会把钟拽到片段尾（幻灯片病根）；旧沿不回拨，近沿不抢跑。</summary>
    public void OnAudio(ulong pts90k)
    {
        if (_started) return;
        _anchorPts90k = pts90k;
        _advancedMs = 0;
        _started = true;
    }

    public bool AudioStarted => _started;

    /// <summary>主钟随墙钟推进（播放泵每拍调用）：锚定后按实时匀速走，不随音频沿跳变。</summary>
    public void Advance(long elapsedMs)
    {
        if (!_started || elapsedMs <= 0) return;
        _advancedMs += elapsedMs;
    }

    /// <summary>重锚判定：沿超前主钟超过阈值（断流恢复/直播边对准=内容跳变）。</summary>
    public bool NeedsReanchor(ulong pts90k)
        => _started && pts90k > NowPts90k + (ulong)((long)ReanchorAheadMs * 90);

    /// <summary>重锚：主钟跳到指定沿（只进不退，旧账交迟帧丢弃追实时）。</summary>
    public void Reanchor(ulong pts90k)
    {
        _anchorPts90k = pts90k;
        _advancedMs = 0;
        _started = true;
    }

    /// <summary>换源清账（源内核 NotifySourceChanged 口径）：旧台的水不入新台，钟账随换源清。</summary>
    public void Reset()
    {
        _anchorPts90k = 0;
        _advancedMs = 0;
        _started = false;
    }

    /// <summary>画面帧裁决。</summary>
    public FrameDecision Judge(ulong videoPts90k)
    {
        if (!_started)
            return FrameDecision.WaitAudio; // 音频未起：画面不抢跑（vc49 挂面闸口径：无账不放行）

        long diffMs = ((long)videoPts90k - (long)NowPts90k) * 1000 / 90000;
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
