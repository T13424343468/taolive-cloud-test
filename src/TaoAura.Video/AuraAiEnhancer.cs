using System;
using System.Threading;

namespace TaoAura.Video;

/// <summary>
/// AI 优化站（AI增强内置方案，老板 2026-12-03 拍板）：解码后的帧先过本站、再走音画质引擎收尾。
/// 铁律：不允许直出，必须走引擎——本站任何异常只跳过 AI 加工，帧照常流向引擎管线，绝不绕过引擎、绝不吞帧。
/// 模型资产约 12MB 按需下载，不拖累引擎包；下载失败=AI 关，播放照常。
/// 能力独立（老板 2026-12-04 令「所有能力独立，吃不到这个可以吃那个」＋「所有档能吃什么吃什么」
/// ＋「起步后也可以根据实际情况自动升档」）：超分与插帧拆双轨——
/// 各自独立记账、独立升降档、独立开关；档位只定起步口径，运行后各轨按实际帧耗时自动调整；
/// 一轨挂了只关那轨，另一轨照跑（超分挂了插帧不陪葬，插帧挂了超分不牵连）；
/// 关掉的轨周期探测回升（从 Off 也能升档），修掉「Off 是终态」的旧账。
/// </summary>
public sealed class AuraAiEnhancer : IDisposable
{
    /// <summary>原生内核接缝（libtaoai 落地后由 JNI 实现注入；沙箱/未装载=null=站关，帧直通引擎）。</summary>
    public interface INativeAiKernel
    {
        /// <summary>超分一帧；返回 false=本帧放弃 AI（帧仍交引擎，不吞）。</summary>
        bool ProcessFrame(IntPtr frameBuf, int frameBytes, int srcW, int srcH, IntPtr outBuf, int outBytes, out int outW, out int outH);

        /// <summary>RIFE 插帧：两帧 RGBA 输入，t∈[0,1]，输出中间帧 RGBA（同尺寸）；返回 false=本帧放弃插帧。</summary>
        bool Interpolate(IntPtr rgbaA, IntPtr rgbaB, int w, int h, float t, IntPtr outBuf, int outBytes);

        /// <summary>切换超分运行口径（超分轨升降档时调用；切档失败返回 false=保持原口径）。</summary>
        bool ApplyLevel(AuraAiGovernor.RunLevel level);

        /// <summary>释放原生内核（站关后随站释放；实现方自行保证幂等与异常吞）。</summary>
        void Dispose();
    }

    /// <summary>关轨探测回升间隔（毫秒）：关掉的轨每 5 秒探一帧，连续达标即回升（老板令「可自动升档」）。</summary>
    public const int ProbeIntervalMs = 5000;

    /// <summary>探测回升触发线：连续达标探测次数（防单帧抖动误升）。</summary>
    public const int ProbeOkStreakToUpgrade = 3;

    /// <summary>插帧轨降档触发线：连续真超预算次数（口径对齐超分轨 AuraAiGovernor.OverStreakToDowngrade）。</summary>
    public const int FiOverStreakToDowngrade = 30;

    private AuraAiTier _tier = AuraAiTier.C;
    private AuraAiGovernor? _srGovernor;        // 超分轨调速器（Full→Sd320→Off，独立记账）
    private INativeAiKernel? _kernel;
    private volatile bool _srOff = true;        // 超分轨关旗：true=跳过超分（帧照常走引擎）
    private volatile bool _fiOff = true;        // 插帧轨关旗：true=跳过插帧（当前帧照常出画）
    private long _budgetMs = 33;                // 30fps 基准；插帧档由引擎喂实际口径

    // 插帧轨独立记账（On/Off 双态，纯逻辑可全测）
    private readonly double[] _fiSamples = new double[60];
    private int _fiSampleCount, _fiSampleHead;
    private double _fiMeanMs;
    private int _fiOverStreak;

    // 关轨探测回升账（各轨独立；Initialize 起步即到点）
    private long _srLastProbeMs;
    private int _srProbeOkStreak;
    private long _fiLastProbeMs;
    private int _fiProbeOkStreak;

    // 产出账（审计风险一修法）：各轨最近一次真出帧时刻（TickCount64；0=从未产出）。
    // 读数判据用「近几秒真有产出」而非「内核装载」——装载但每帧失败时读数不得虚挂 AI 标记。
    private long _lastSrOkMs;
    private long _lastFiOkMs;

    // 实际输出尺寸账（审计风险二修法）：超分最近一次真出帧的实际输出宽高（0=无产出）。
    // 读数优先用实际输出，不用 AiOutW/H 目标值冒充实际值。
    private int _lastOutW;
    private int _lastOutH;

    private readonly object _lock = new();

    /// <summary>初始档（启动判档结果，诊断读数；运行后各轨独立升降，档位不再锁死能力）。</summary>
    public AuraAiTier Tier => _tier;

    /// <summary>超分轨是否在加工（独立开关：挂了只关这轨）。</summary>
    public bool SrActive => !_srOff && _kernel is not null;

    /// <summary>插帧轨是否在加工（独立开关：挂了只关这轨）。</summary>
    public bool FiActive => !_fiOff && _kernel is not null;

    /// <summary>站是否有任一能力在加工（诊断读数；管线 gating 用 SrActive/FiActive/ProbeDue 细粒度口径）。</summary>
    public bool Active => SrActive || FiActive;

    /// <summary>产出判据窗口（毫秒）：近此窗口内真出过帧才算「在产出」（审计风险一修法）。</summary>
    public const int ProducingWindowMs = 3000;

    /// <summary>超分轨近几秒真有产出帧（读数判据：装载≠产出，每帧失败不虚挂 AI 标记）。</summary>
    public bool SrProducing => _lastSrOkMs != 0 && Environment.TickCount64 - _lastSrOkMs <= ProducingWindowMs;

    /// <summary>插帧轨近几秒真有产出帧（读数判据同上）。</summary>
    public bool FiProducing => _lastFiOkMs != 0 && Environment.TickCount64 - _lastFiOkMs <= ProducingWindowMs;

    /// <summary>超分最近一次实际输出宽（0=无产出；读数优先实际值，不用目标值冒充）。</summary>
    public int LastOutW => _lastOutW;

    /// <summary>超分最近一次实际输出高（0=无产出）。</summary>
    public int LastOutH => _lastOutH;

    /// <summary>超分最近一次实际输入宽（0=无产出；输入跟源口径读数，老板 2026-12-04 令）。</summary>
    public int LastInW { get; private set; }

    /// <summary>超分最近一次实际输入高（0=无产出）。</summary>
    public int LastInH { get; private set; }

    /// <summary>超分轨最近窗口均值毫秒（运行统计读数；0=无账）。</summary>
    public double SrMeanMs => _srGovernor?.MeanMs ?? 0;

    /// <summary>超分轨当前运行档文案（Full/Sd320/Off；运行统计读数）。</summary>
    public string SrLevelText => _srGovernor is null ? "—" : _srGovernor.Level.ToString();

    /// <summary>实测账回灌口（宿主接线 AuraAiProfile.Report；每满 ReportBatchFrames 帧真产出调一次）。</summary>
    public static Action<double, double, int, int>? ProfileReporter;

    /// <summary>实测账回灌批大小（帧）：约 10 秒一账（30fps 口径），越用越准不刷屏。</summary>
    public const int ReportBatchFrames = 300;

    private int _srOkSinceReport;

    /// <summary>
    /// 是否有关轨到点该探测了（管线每帧问一次，零开销）：任一关轨距上次探测 ≥ 间隔即 true。
    /// 探测帧照常走对应加工口，成功且达标连续 3 次即回升该轨。
    /// </summary>
    public bool ProbeDue
    {
        get
        {
            if (_kernel is null) return false;
            long now = Environment.TickCount64;
            return (_srOff && now - _srLastProbeMs >= ProbeIntervalMs)
                || (_fiOff && now - _fiLastProbeMs >= ProbeIntervalMs);
        }
    }

    /// <summary>
    /// 启动判档（主线程一次）：只读系统信息，毫秒级零负载；三层识别落初始档。
    /// 档位只定起步档（2026-12-04 六条拍板令「全档全开」）：四档双轨全开——
    /// S=(超分Full,插帧开) A/B/C=(超分Sd320,插帧开)；起步后各轨按实际帧耗时独立升降（调速器管上下）。
    /// nativeKernel 为 null（内核未装载）时站保持关闭，不影响引擎其余部分。
    /// </summary>
    public void Initialize(string? socModel, string? gpuRenderer, long totalMemBytes, int cpuCores, INativeAiKernel? nativeKernel)
    {
        lock (_lock)
        {
            _tier = AuraAiTierPolicy.Decide(socModel, gpuRenderer, totalMemBytes, cpuCores);
            // 实测账修正起步档（老板 2026-12-04 令「落设备能力表、越用越准」）：历史账够且实测吃得下
            // 全尺寸输入的机器直接 S 起步，不再被查表档连坐；账不足维持查表档（宁可保守不错升）。
            AuraAiProfile.EnsureLoaded();
            if (AuraAiProfile.RecommendTier(_budgetMs) is { } profileTier && profileTier > _tier)
            {
                AuraLog.Sink?.Invoke($"[AuraAI] 实测账修正起步档：{_tier} → {profileTier}（{AuraAiProfile.Snapshot}）");
                _tier = profileTier;
            }
            _kernel = nativeKernel;
            _srGovernor = null;
            _srProbeOkStreak = 0;
            _fiProbeOkStreak = 0;
            _fiOverStreak = 0;
            _fiSampleCount = 0;
            _lastSrOkMs = 0; _lastFiOkMs = 0; // 换内核清产出账，防旧账虚挂读数
            _lastOutW = 0; _lastOutH = 0;
            // 关轨探测计时起步即到点（关掉的轨首帧就可试吃，能吃就升档——老板令「起步后可自动升档」）
            _srLastProbeMs = Environment.TickCount64 - ProbeIntervalMs;
            _fiLastProbeMs = Environment.TickCount64 - ProbeIntervalMs;
            if (nativeKernel is null)
            {
                _srOff = true;
                _fiOff = true;
                AuraLog.Sink?.Invoke("[AuraAI] 内核未装载，双轨全关（帧直通引擎）");
                return;
            }
            // 档位 → 双轨起步口径（2026-12-04 六条拍板令「全档全开：档位只定起步档，超分+插帧不再硬关，
            // 智能调度管上下」）：四档双轨全开，档位只定超分起步档（S=全尺寸，A/B/C=Sd320），
            // 起步后各轨按实际帧耗时独立升降（调速器管上下，关轨周期探测回升）
            (_srOff, _fiOff) = _tier switch
            {
                AuraAiTier.S => (false, false),
                AuraAiTier.A => (false, false),
                AuraAiTier.B => (false, false),
                _ => (false, false), // C：全档全开（不再硬关），起步档由调速器管上下
            };
            if (!_srOff)
            {
                _srGovernor = new AuraAiGovernor(_budgetMs);
                // 非 S 档超分从 320 档起步（档位只定起步档，老板四档口径）
                if (_tier != AuraAiTier.S) _srGovernor.Downgrade();
            }
            AuraLog.Sink?.Invoke($"[AuraAI] 判档={_tier} 起步口径=超分{(_tier == AuraAiTier.S ? "全尺寸" : "Sd320")}+插帧开（全档全开，双轨独立记账，调速器管上下）");
        }
    }

    /// <summary>超分轨喂一帧：轨开或到点探测才加工；异常只关超分轨不吞帧——返回 false=本帧未超分，帧照常交引擎。</summary>
    public bool TryProcessFrame(IntPtr frameBuf, int frameBytes, int srcW, int srcH, IntPtr outBuf, int outBytes, out int outW, out int outH)
    {
        outW = srcW; outH = srcH;
        var kernel = _kernel;
        if (kernel is null) return false;
        if (_srOff)
        {
            // 关轨探测：到点才探，探成且达标连续 3 次即回升（从 Off 也能升档）
            long now = Environment.TickCount64;
            if (now - _srLastProbeMs < ProbeIntervalMs) return false;
            _srLastProbeMs = now;
            var sw = System.Diagnostics.Stopwatch.StartNew();
            try
            {
                if (!kernel.ProcessFrame(frameBuf, frameBytes, srcW, srcH, outBuf, outBytes, out var pw, out var ph))
                    { _srProbeOkStreak = 0; return false; }
                outW = pw; outH = ph;
                _lastSrOkMs = Environment.TickCount64; // 产出账：探测帧真出也算产出
                _lastOutW = pw; _lastOutH = ph;
                sw.Stop();
                // 探测达标线：单帧 ≤ 预算×2（对齐调速器「真超」口径）
                if (sw.Elapsed.TotalMilliseconds <= _budgetMs * 2 && ++_srProbeOkStreak >= ProbeOkStreakToUpgrade)
                {
                    _srGovernor = new AuraAiGovernor(_budgetMs); // 回升后重开账（非 S 档起步 320 的机型从 Sd320 续）
                    if (_tier != AuraAiTier.S) _srGovernor.Downgrade();
                    _srOff = false;
                    AuraLog.Sink?.Invoke($"[AuraAI] 超分轨探测回升 → {(_tier == AuraAiTier.S ? "Full" : "Sd320")}（连续达标 {ProbeOkStreakToUpgrade} 次）");
                    _srProbeOkStreak = 0;
                }
                return true; // 探测帧加工成功照常上屏（不白探）
            }
            catch (Exception ex)
            {
                _srProbeOkStreak = 0;
                AuraLog.Sink?.Invoke($"[AuraAI] 超分轨探测异常（保持关轨，帧直通引擎）：{ex.Message}");
                return false;
            }
        }

        var gov = _srGovernor;
        if (gov is null) return false;
        var watch = System.Diagnostics.Stopwatch.StartNew();
        try
        {
            if (!kernel.ProcessFrame(frameBuf, frameBytes, srcW, srcH, outBuf, outBytes, out var w, out var h))
            {
                // 内核主动放弃本帧（如首帧预热）：不吞帧，也不计超时账
                return false;
            }
            outW = w; outH = h;
            _lastSrOkMs = Environment.TickCount64; // 产出账：真出帧才记
            _lastOutW = w; _lastOutH = h;
            LastInW = srcW; LastInH = srcH; // 输入跟源口径读数（老板 2026-12-04 令）
            watch.Stop();
            var changed = gov.RecordFrame(watch.Elapsed.TotalMilliseconds);
            // 实测账回灌（老板 2026-12-04 令「落设备能力表、越用越准」）：每满一批真产出帧报一次窗口均值
            if (++_srOkSinceReport >= ReportBatchFrames)
            {
                _srOkSinceReport = 0;
                try { ProfileReporter?.Invoke(gov.MeanMs, _fiMeanMs, srcW, srcH); } catch { /* 账本异常不挡帧 */ }
            }
            if (changed)
            {
                if (gov.Level == AuraAiGovernor.RunLevel.Off)
                {
                    _srOff = true; // 超分轨独立降档，插帧轨不陪葬
                    _srLastProbeMs = Environment.TickCount64; // 关轨即起算探测间隔
                }
                ApplyLevel(gov.Level);
            }
            return true;
        }
        catch (Exception ex)
        {
            // 红线：超分轨挂了只关这轨，帧照常走引擎管线（插帧轨不牵连）
            _srOff = true;
            AuraLog.Sink?.Invoke($"[AuraAI] 超分轨异常关闭（插帧轨照跑，帧直通引擎）：{ex.Message}");
            return false;
        }
    }

    /// <summary>插帧轨喂一对帧：轨开或到点探测才加工；异常只关插帧轨不吞帧——返回 false=本帧不出中间帧。</summary>
    public bool TryInterpolate(IntPtr rgbaA, IntPtr rgbaB, int w, int h, IntPtr outBuf, int outBytes)
    {
        var kernel = _kernel;
        if (kernel is null) return false;
        if (_fiOff)
        {
            // 关轨探测：到点才探，探成且达标连续 3 次即回升
            long now = Environment.TickCount64;
            if (now - _fiLastProbeMs < ProbeIntervalMs) return false;
            _fiLastProbeMs = now;
            var sw = System.Diagnostics.Stopwatch.StartNew();
            try
            {
                if (!kernel.Interpolate(rgbaA, rgbaB, w, h, 0.5f, outBuf, outBytes))
                    { _fiProbeOkStreak = 0; return false; }
                _lastFiOkMs = Environment.TickCount64; // 产出账：探测帧真出也算产出
                sw.Stop();
                if (sw.Elapsed.TotalMilliseconds <= _budgetMs * 2 && ++_fiProbeOkStreak >= ProbeOkStreakToUpgrade)
                {
                    _fiOff = false;
                    _fiOverStreak = 0;
                    _fiSampleCount = 0;
                    _fiProbeOkStreak = 0;
                    AuraLog.Sink?.Invoke($"[AuraAI] 插帧轨探测回升 → 开（连续达标 {ProbeOkStreakToUpgrade} 次）");
                }
                return true; // 探测帧出中间帧照常上屏
            }
            catch (Exception ex)
            {
                _fiProbeOkStreak = 0;
                AuraLog.Sink?.Invoke($"[AuraAI] 插帧轨探测异常（保持关轨）：{ex.Message}");
                return false;
            }
        }

        var watch = System.Diagnostics.Stopwatch.StartNew();
        try
        {
            if (!kernel.Interpolate(rgbaA, rgbaB, w, h, 0.5f, outBuf, outBytes))
                return false; // 内核放弃本帧：不吞帧不计账
            _lastFiOkMs = Environment.TickCount64; // 产出账：真出帧才记
            watch.Stop();
            RecordFi(watch.Elapsed.TotalMilliseconds);
            if (_fiMeanMs > _budgetMs * 2 && ++_fiOverStreak >= FiOverStreakToDowngrade)
            {
                _fiOff = true; // 插帧轨独立降档，超分轨不牵连
                _fiOverStreak = 0;
                _fiLastProbeMs = Environment.TickCount64; // 关轨即起算探测间隔
                AuraLog.Sink?.Invoke("[AuraAI] 插帧轨持续超预算 → 关（超分轨照跑，周期探测回升）");
            }
            return true;
        }
        catch (Exception ex)
        {
            // 红线：插帧轨挂了只关这轨（超分轨不牵连），当前帧照常出画
            _fiOff = true;
            _fiLastProbeMs = Environment.TickCount64;
            AuraLog.Sink?.Invoke($"[AuraAI] 插帧轨异常关闭（超分轨照跑）：{ex.Message}");
            return false;
        }
    }

    /// <summary>插帧轨记账（窗口均值口径对齐超分轨调速器）。</summary>
    private void RecordFi(double costMs)
    {
        _fiSamples[_fiSampleHead] = costMs;
        _fiSampleHead = (_fiSampleHead + 1) % _fiSamples.Length;
        if (_fiSampleCount < _fiSamples.Length) _fiSampleCount++;
        double sum = 0;
        for (int i = 0; i < _fiSampleCount; i++) sum += _fiSamples[i];
        _fiMeanMs = sum / _fiSampleCount;
    }

    /// <summary>插帧轨最近窗口均值毫秒（诊断读数，全测口径）。</summary>
    public double FiMeanMs => _fiMeanMs;

    private void ApplyLevel(AuraAiGovernor.RunLevel level)
    {
        try
        {
            _kernel?.ApplyLevel(level);
            AuraLog.Sink?.Invoke($"[AuraAI] 超分轨运行口径 → {level}{(level == AuraAiGovernor.RunLevel.Off ? "（超分关，插帧轨独立照跑）" : "")}");
        }
        catch (Exception ex)
        {
            _srOff = true; // 切档异常只关超分轨
            AuraLog.Sink?.Invoke($"[AuraAI] 超分轨切档异常关闭（帧直通引擎）：{ex.Message}");
        }
    }

    /// <summary>模型资产就位通知（下载完成后由宿主调；失败也照调——双轨保持关闭，播放不受影响）。</summary>
    public void OnModelAssetsReady(bool ok)
    {
        lock (_lock)
        {
            if (!ok)
            {
                _srOff = true;
                _fiOff = true;
                AuraLog.Sink?.Invoke("[AuraAI] 模型资产不可用，双轨全关（帧直通引擎，播放不受影响）");
            }
        }
    }

    /// <summary>释放 AI 优化站（双轨关帧直通；原生内核随站释放，异常吞掉不外抛）。</summary>
    public void Dispose()
    {
        lock (_lock)
        {
            _srOff = true;
            _fiOff = true;
            _lastSrOkMs = 0; _lastFiOkMs = 0; // 站关清产出账
            _lastOutW = 0; _lastOutH = 0;
            try { _kernel?.Dispose(); } catch { }
            _kernel = null;
            _srGovernor = null;
        }
    }
}
