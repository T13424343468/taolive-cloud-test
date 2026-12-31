using System;

namespace TaoAura.Video;

/// <summary>
/// 缓冲批插档决策账（超帧超分方案稿 v2 03 节「缓冲批插档：把插帧藏进水位线」，2026-12-21 老板令
/// 「攒水提前优化」拍板＋「落码 先只出手机端看效果」）。
/// vc87（2026-12-26 老板令「变化帧/运动帧判定只作为排序 优先插，不限制插帧数」→「全面解除插帧数限制」
/// →「只把刷新率作为最终封顶 其它都不封」三连令定稿）：
/// 每秒预算、探针节奏、先探后开、静止段判活、水位停插全部撤除——
/// 唯一封顶＝屏幕刷新率：每秒补帧数不超过 刷新率−源帧率（输出不超屏），刷新率未知=不封顶；
/// 刷新率≤源帧率=输出已到顶，不插。变化分/运动判定只作排序参考，不参与判定。
/// 保留算力不足关链（单帧实测 EMA 超 3s=插不动整链关闭，vc53 真机实锤的安全网，非数量封顶）。
/// </summary>
public sealed class AuraBatchInterpPolicy
{
    /// <summary>算力不足关链阈值（毫秒）：单帧实测 EMA 超过此值=插不动，整链自动关闭（vc53 真机实锤）。</summary>
    public const long AutoCloseThresholdMs = 3000;

    /// <summary>读回拷贝关链阈值（毫秒）：vc108 止血（2026-12-30 老板令「123都要」）——拷贝干在渲染线程，
    /// 是环进帧节奏的下限；EMA 超过帧对间隔闸（200ms）=永远凑不出合法帧对，插帧零价值纯有害，
    /// 且出画被拖成幻灯片（vc107 真机实锤：1080p 整帧读回约 1s/帧，环进帧间隔 1008ms，一单没跑过）。</summary>
    public const long CopyAutoCloseThresholdMs = 200;

    private readonly float _srcFps;            // 源帧率（刷新率封顶=刷新率−源帧率）
    private readonly float _refreshHz;         // 屏幕刷新率（≤0=未知=不封顶）
    private long _capSecond = -1;              // 当前封顶秒（-1=未入账）
    private int _insertedThisSecond;           // 本秒已补帧数（刷新率封顶账）
    private int _partialUsed;                  // 本秒末轮名额已用数（轮次翻倍账，2026-12-30 老板令）
    private double _partialScoreSum;           // 本秒已过对变化分累计（末轮流式排序门槛用）
    private int _partialScoreN;                // 本秒已过对计数（均值分母）
    private double _emaJobMs;                  // RIFE 单帧耗时指数滑动平均（毫秒；0=尚无实测；关链判据用）
    private double _emaCopyMs;                 // 全帧读回拷贝耗时指数滑动平均（毫秒；0=尚无实测；落账用）
    private readonly object _gate = new();     // 账目闸（vc54：渲染线程管采集/塌档，工作线程管决策/回灌，两头共用本账）

    /// <param name="changeThreshold">变化分静止阈值（vc87 起仅作排序参考，不再参与判定；保留参数兼容调用点）。</param>
    /// <param name="srcFps">源帧率（刷新率封顶的扣减项）。</param>
    /// <param name="refreshHz">屏幕刷新率（唯一封顶；≤0=未知=不封顶）。</param>
    public AuraBatchInterpPolicy(float changeThreshold, float srcFps, float refreshHz = 0f)
    {
        _ = changeThreshold;
        if (srcFps <= 0f) throw new ArgumentOutOfRangeException(nameof(srcFps));
        _srcFps = srcFps;
        _refreshHz = refreshHz;
    }

    /// <summary>
    /// 每秒补帧封顶（vc87 老板令「只把刷新率作为最终封顶」）：刷新率−源帧率，向下取整，至少 0；
    /// 刷新率未知（≤0）=不封顶（返回 int.MaxValue）。
    /// </summary>
    public int PerSecondCap => _refreshHz <= 0f
        ? int.MaxValue
        : Math.Max(0, (int)MathF.Floor(_refreshHz - _srcFps));

    // —— 轮次翻倍插帧账（2026-12-30 老板令「一轮涨一倍 25-50-100-120，多出来的用排序最高的去插，
    //    每轮变化分重新计算排序以新基数为基」；手机批插档与电视 MEMC 腿同语义） ——

    /// <summary>
    /// 整轮翻倍级数：最大 L 使 源帧率×2^L ≤ 刷新率（L 封顶 3，防低帧源跑出荒唐轮数）；
    /// 刷新率未知（≤0）或 源帧率＞刷新率（输出已到顶）返回 -1=调用点走旧拍比路径。
    /// </summary>
    public int MaxFullRounds
    {
        get
        {
            if (_refreshHz <= 0f || _srcFps > _refreshHz) return -1;
            int l = 0;
            while (l < 3 && _srcFps * (1 << (l + 1)) <= _refreshHz) l++;
            return l;
        }
    }

    /// <summary>末轮名额/秒：整轮翻完后的余量 floor(刷新率−源帧率×2^L)；无余量或刷新率未知=0。</summary>
    public int PartialBudgetPerSecond
    {
        get
        {
            int l = MaxFullRounds;
            if (l < 0) return 0;
            return Math.Max(0, (int)MathF.Floor(_refreshHz - _srcFps * (1 << l)));
        }
    }

    /// <summary>
    /// 末轮名额发放（流式因果排序近似）：本秒变化分累计均值以上才放行（本秒首个名额无条件放）——
    /// 动得凶的间隔先拿名额，静止段沉底不插（画面本来没动，插了也不可见）。
    /// 流式无回溯，均值门槛是「排序最高优先」的因果近似；真帧对顺序出画纪律不受影响。
    /// </summary>
    public bool TryGrantPartial(long nowMs, float score)
    {
        lock (_gate)
        {
            long second = nowMs / 1000;
            if (second != _capSecond)
            {
                _capSecond = second;
                _insertedThisSecond = 0;
                _partialUsed = 0;
                _partialScoreSum = 0;
                _partialScoreN = 0;
            }
            int budget = PartialBudgetPerSecond;
            if (_partialUsed >= budget) return false;
            float mean = _partialScoreN > 0 ? (float)(_partialScoreSum / _partialScoreN) : 0f;
            if (_partialUsed > 0 && score < mean) return false;
            _partialUsed++;
            _partialScoreSum += score;
            _partialScoreN++;
            return true;
        }
    }

    /// <summary>RIFE 单帧实测耗时回灌（毫秒，工作线程每单完成时调；指数滑动平均 α=0.25）。</summary>
    public void ReportJobMs(double jobMs)
    {
        if (jobMs <= 0) return;
        lock (_gate)
        {
            _emaJobMs = _emaJobMs <= 0 ? jobMs : _emaJobMs + (jobMs - _emaJobMs) * 0.25;
        }
    }

    /// <summary>全帧读回拷贝实测耗时回灌（毫秒，渲染线程每单采集完成时调；指数滑动平均 α=0.25）。</summary>
    public void ReportCopyMs(double copyMs)
    {
        if (copyMs <= 0) return;
        lock (_gate)
        {
            _emaCopyMs = _emaCopyMs <= 0 ? copyMs : _emaCopyMs + (copyMs - _emaCopyMs) * 0.25;
        }
    }

    /// <summary>
    /// 在飞超时落账（vc53 修复：算不完也要能测）：单帧在飞超过判据耗时=推理挂死或磨到不可用，
    /// 直接把 EMA 抬到该耗时——供关链判据及时触发。只抬不降（elapsed ≤ EMA 说明在飞时长正常，不动账）。
    /// </summary>
    public void NotifyJobStalled(double elapsedMs)
    {
        lock (_gate)
        {
            if (elapsedMs <= _emaJobMs) return;
            _emaJobMs = elapsedMs;
        }
    }

    /// <summary>
    /// 采集放行判定（vc87 老板令「其它都不封」）：一律放行——采集节奏由环满拒写天然背压。
    /// 渲染线程逐帧调用，false=本拍跳过采集省 GPU/CPU 活。
    /// </summary>
    public bool CaptureAllowed(long nowMs, long bufferMs)
    {
        _ = nowMs; _ = bufferMs;
        return true;
    }

    /// <summary>算力是否不足到该关链（vc53 真机实锤后追加）：单帧实测 EMA 超过关链阈值=插不动，整链该关。
    /// vc108 止血：读回拷贝 EMA 超阈值一并判（拷贝优先——它决定环进帧节奏，超标时链先于推理死）。</summary>
    public bool ShouldAutoClose => _emaCopyMs > CopyAutoCloseThresholdMs || _emaJobMs > AutoCloseThresholdMs;

    /// <summary>关链原因读数（落账用）：拷贝超标报拷贝实测，否则报单帧实测（vc108 止血令：关链日志必须落因）。</summary>
    public string AutoCloseReason => _emaCopyMs > CopyAutoCloseThresholdMs
        ? $"读回拷贝实测 {_emaCopyMs:F0}ms，出画被拖成幻灯片"
        : $"单帧实测 {_emaJobMs:F0}ms";

    /// <summary>单帧实测耗时读数（落账用；0=尚无实测）。</summary>
    public double EmaJobMs => _emaJobMs;

    /// <summary>全帧读回拷贝实测耗时读数（vc108 落账与跑不动降级判据用；0=尚无实测）。</summary>
    public double EmaCopyMs => _emaCopyMs;

    /// <summary>
    /// 本拍是否插帧。nowMs=毫秒钟；bufferMs=网络缓冲水位读数（vc87 起不封顶，仅保留参数兼容调用点）；
    /// changeScore=本帧变化分（vc87 起仅作排序参考，不参与判定）。
    /// 唯一封顶＝刷新率：本秒补帧数未到 刷新率−源帧率 即放行；刷新率未知=不封顶。
    /// </summary>
    public bool ShouldInterp(long nowMs, long bufferMs, float changeScore)
    {
        _ = bufferMs; _ = changeScore;
        lock (_gate)
        {
        long second = nowMs / 1000;
        if (second != _capSecond)
        {
            _capSecond = second;
            _insertedThisSecond = 0;
        }
        int cap = PerSecondCap;
        if (_insertedThisSecond >= cap)
            return false;
        _insertedThisSecond++;
        return true;
        }
    }
}
