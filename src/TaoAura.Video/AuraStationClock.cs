namespace TaoAura.Video;

/// <summary>
/// 分片加工站时钟（老板 2026-12-30 令「引擎=分片加工站」落引擎侧）：
/// 伸缩式片长时钟——无预算、无档位、无指标。单分片加工时钟＝片长，到点立即结算。
/// 能干下一个单元就干下一个，时间到结算交真帧；新片新时钟，不降档不记仇。
/// 纯计算零平台依赖；引擎关=零差异，任何异常只跳过不挡播放。
/// 2026-12-30 口径修正（老板令「全部落」）：超钟判定改按 GPU 累计账——预算本意=这片时长内
/// 允许花的 GPU 时间，墙钟自会走到片长附近、与花销无关（旧口径结构性片尾弃步，EMA 滞后放大）。
/// spentMs=本片 GPU 累计账（账本 TotalMs），只有 GPU 真跟不上（每秒 GPU 活超 1000ms）才弃。
/// </summary>
public sealed class AuraStretchClock
{
    private double _clockMs;

    /// <summary>当前片长时钟（毫秒）；≤0=无时钟口径（放行，等首片脉冲自校准）。</summary>
    public double ClockMs => _clockMs;

    /// <summary>换片重开时钟：clockMs=本片加工预算（片长）。≤0 时保持放行口径。</summary>
    public void Reset(double clockMs)
    {
        _clockMs = clockMs;
    }

    /// <summary>GPU 账内还做得下这个单元吗（spentMs=本片已花 GPU 累计账＋本单元成本，不做预留不分档）。无时钟口径=放行。</summary>
    public bool CanSpend(double costMs, double spentMs) => _clockMs <= 0 || spentMs + costMs <= _clockMs;
}

/// <summary>单分片结算账（到点读数）：各腿耗时、优先图成果、余量全在这。落 AuraLog 一行/片。</summary>
public sealed class AuraSegmentAccount
{
    /// <summary>片序号（自 1 起，脉冲递增）。</summary>
    public int Seq { get; private set; }

    /// <summary>本片加工时钟（毫秒=片长；0=首片未校准放行口径）。</summary>
    public double ClockMs { get; private set; }

    /// <summary>本片各腿累计耗时（毫秒）。</summary>
    public double TotalMs { get; private set; }

    /// <summary>超分腿累计耗时（毫秒）。</summary>
    public double UpMs { get; private set; }

    /// <summary>超分完成步数（每步=保比例一步）。</summary>
    public int UpDone { get; private set; }

    /// <summary>片钟耗尽交原链的步数（伸缩式弃算账）。</summary>
    public int UpSkipped { get; private set; }

    /// <summary>实插帧数（贪心成果）。</summary>
    public int InterpDone { get; private set; }

    /// <summary>静止对免算数（优先图判静止交真帧）。</summary>
    public int InterpStaticSkipped { get; private set; }

    /// <summary>不可靠对弃插数（遮挡/切变宁缺毋滥交真帧）。</summary>
    public int InterpUnreliableSkipped { get; private set; }

    /// <summary>超分出口分辨率（老板 2026-12-30 令「读数按分辨率显示」；0=本片超分未出画）。</summary>
    public int UpOutW { get; private set; }

    /// <summary>超分出口分辨率高（与 UpOutW 同灌同读）。</summary>
    public int UpOutH { get; private set; }

    /// <summary>灌超分出口分辨率（真帧链算出即灌，同片同口径）。</summary>
    public void SetUpRes(int w, int h) { UpOutW = w; UpOutH = h; }

    /// <summary>片钟余量（毫秒，可为负）。</summary>
    public double RemainingMs => ClockMs - TotalMs;

    /// <summary>结算判定：总耗时未超片钟（无时钟口径恒 OK）。</summary>
    public bool Ok => ClockMs <= 0 || TotalMs <= ClockMs + 1e-6;

    /// <summary>开片：seq=片序号，clockMs=片长时钟。</summary>
    public AuraSegmentAccount(int seq, double clockMs) { Seq = seq; ClockMs = clockMs; }

    /// <summary>超分腿入账：ms=本步实测耗时，done=true 完成/false 片钟耗尽交原链。</summary>
    public void AddUp(double ms, bool done) { TotalMs += ms; UpMs += ms; if (done) UpDone++; else UpSkipped++; }

    /// <summary>插帧腿入账：ms=本帧实测耗时，done=true 实插一帧。</summary>
    public void AddInterp(double ms, bool done) { TotalMs += ms; if (done) InterpDone++; }

    /// <summary>优先图判静止：本对免算交真帧。</summary>
    public void MarkStaticSkip() => InterpStaticSkipped++;

    /// <summary>优先图判不可靠：本对宁缺毋滥交真帧。</summary>
    public void MarkUnreliableSkip() => InterpUnreliableSkipped++;

    /// <summary>结算落账（[Aura] 台账出口；超钟=非正常，必落）。</summary>
    public void Settle()
    {
        string verdict = Ok ? "OK" : $"超钟{TotalMs - ClockMs:F0}ms";
        string upRes = UpOutW > 0 && UpOutH > 0 ? $"@{UpOutW}x{UpOutH}" : "";
        AuraLog.Sink?.Invoke(
            $"[Aura][站] 片{Seq} 时钟{ClockMs:F0}ms 总{TotalMs:F0}ms 余{RemainingMs:F0}ms {verdict} | " +
            $"超分{UpDone}步(弃{UpSkipped}){upRes} 插帧{InterpDone}帧(静跳{InterpStaticSkipped}/不可靠弃{InterpUnreliableSkipped})");
    }
}

/// <summary>
/// 优先图（插帧超分共用，老板 12-30 令）：运动大先算、静止对免算、不可靠对宁缺毋滥交真帧。
/// 变化分口径与管线现成 16×16 小图账一致（0-1，帧间平均亮度差）。
/// </summary>
public static class AuraPriorityMap
{
    /// <summary>静止对阈值（变化分低于此=静止）。与 AuraVideoPipeline.SrSkipDiffThreshold
    /// 同口径（0.8/255，纯逻辑半边不编管线故取字面值；改管线阈值须同步此处）。
    /// 2026-12-30 口径更新（老板令「优先图是优先不是限制，静止对余量够就照插」）：静止判据降为
    /// 排序参考，不再硬跳——投放统一走 ShouldInterp 唯一封顶（刷新率−源帧率），本判据只余阈值常量职责。</summary>
    public const float StaticThreshold = 0.8f / 255f;

    /// <summary>不可靠对阈值（变化分高于此=遮挡/切变，插出来是鬼影，宁缺毋滥交真帧）。
    /// 口径沿沙箱对拍标定（块差均值 45/255）。</summary>
    public const float UnreliableThreshold = 45f / 255f;
}
