using System;
using Android.Graphics;
using Android.Opengl;
using System.Threading;

namespace TaoAura.Video;

/// <summary>插帧+超分加工面（电视三令 2026-12-30：电视编译恢复全量，链开关由壳层装配置位）。</summary>
internal sealed partial class AuraVideoPipeline
{
    /// <summary>批插档是否在班：平台开关＋未关账＋源尺寸已知。桥接库/模型缺失由工作线程首单探测落账关链。</summary>
    private bool InterpChainActive =>
        AuraVideoEngine.BatchInterpEnabled && !_interpChainOff && _fxW > 0 && _fxH > 0;

    /// <summary>引擎侧选路（老板 2026-12-26 令）：本挂点插帧走 GPU MEMC 腿（电视口径：无 NPU 且桥接库不在包）。
    /// 判据全在引擎能力账（AuraVideoEngine.InterpBackend），壳层只置平台开关。
    /// 腿级降级（2026-12-30 老板令）：RIFE 腿挂（桥接/模型/Vulkan）降 MEMC，MEMC 腿挂（ES 3.1 不可用）降 RIFE。</summary>
    private bool UseMemcBackend =>
        _legFallback == 2 ||
        (_legFallback == 0 && AuraVideoEngine.InterpBackend == AuraVideoEngine.AuraInterpBackend.GpuMemc);


    /// <summary>MEMC 腿在班判据（与 InterpChainActive 同族口径）。vc98 剔除令补闸：平台开关必须
    /// 在判据内——电视 interp:false 时 ME 读数/采集环/滞后出画一律不跑（12-28 实锤两漏之二）。</summary>
    private bool MemcChainActive => UseMemcBackend && AuraVideoEngine.BatchInterpEnabled && !_interpChainOff && _fxW > 0 && _fxH > 0;

    /// <summary>vc108 跑不动降级（2026-12-30 老板令「能接上不代表能正常跑 不能正常就应该降级」）：
    /// RIFE 腿接得上（桥接在、会话建得起）但跑不动（整帧读回拖死出画/在班超时无一单成交）→ 降 MEMC 腿记因
    /// （零读回不拖出画）；MEMC 也不可用（上下文非 ES 3.1+）或已试挂过（_legFallback=1，回切必乒乓）才关链回直出。
    /// 与既有腿级降级账同口径（_legFallback=2）。</summary>
    private void DegradeRifeLegToMemc(string reason)
    {
        if (AuraMemcPass.Gles31ComputeAvailable && _legFallback != 1)
        {
            if (_legFallback != 2)
            {
                _legFallback = 2;
                LogOnceInWindow(ref _legFallbackLogged, $"[Aura] RIFE 腿接得上跑不动（{reason}），降 MEMC 腿（零读回不拖出画，播放链零影响）");
            }
        }
        else if (!_interpChainOff)
        {
            _interpChainOff = true;
            if (!_interpChainOffLogged)
            {
                _interpChainOffLogged = true;
                AuraLog.Sink?.Invoke($"[Aura] 插帧腿全挂关链：RIFE 腿跑不动（{reason}）+ MEMC 腿不可用或已试挂（上下文非 ES 3.1+ / 预暖资源曾失败），回直出");
            }
        }
    }

    public static volatile bool InterpOn;           // 插帧链有产出（贴图成功即置位，换源清账）
    public static float InterpOutFps;               // 插帧产出帧率（5 秒滑窗实测）
    public static long InterpLastPasteMs;           // 最近一次插帧贴图时刻（读数新鲜度判据）

    // —— 增强字段块（vc98 剔除令：自主管线整体迁入，电视编译不进）——
    private const long InterpPairMaxGapMs = 200; // 帧对连续判据：两帧采集时刻差超此值=跨空档（探针/静止段跳采），不插
    private const int InterpRingSlots = 5;
    // vc108 跑不动降级判据（2026-12-30 老板令「能接上不代表能正常跑 不能正常就应该降级」）：
    // RIFE 腿接得上（桥接在、会话建得起）但跑不动=降 MEMC 腿（零读回），MEMC 不可用才关链回直出
    // （拷贝拖档阈值统一用 AuraBatchInterpPolicy.CopyAutoCloseThresholdMs=200ms——帧对间隔闸口径，
    // 拷贝是环进帧节奏下限，超 200ms 永远凑不出合法帧对；vc107 真机实锤 1008ms/张）
    private const long FirstJobDegradeMs = 30_000; // 在班超此时长无一单成交=跑不动，降级（封顶允许插才计，不冤枉腿）
    private static readonly float[] InterpStepT1 = { 0.5f };
    private static readonly float[] InterpStepT2A = { 0.25f, 0.5f };
    private static readonly float[] InterpStepT2B = { 0.5f, 0.75f };
    private static readonly float[] InterpStepT3 = { 0.25f, 0.5f, 0.75f };
    // 轮次翻倍中点表（2026-12-30 老板令「一轮涨一倍」）：每轮在现有序列每间隔插中点——
    // L1={1/2}，L2=+{1/4,3/4}，L3=+{1/8,3/8,5/8,7/8}；步步异位口径与 T1–T3 同源
    private static readonly float[] InterpStepR1 = { 0.5f };
    private static readonly float[] InterpStepR2 = { 0.5f, 0.25f, 0.75f };
    private static readonly float[] InterpStepR3 = { 0.5f, 0.25f, 0.75f, 0.125f, 0.375f, 0.625f, 0.875f };

    /// <summary>轮次中点表现算（L&gt;3 兜底，MaxFullRounds 封顶 3 正常不达）：全级联 odd/2^k。</summary>
    private static float[] BuildRoundSteps(int levels)
    {
        var steps = new float[(1 << levels) - 1];
        int idx = 0;
        for (int k = 1; k <= levels; k++)
            for (int i = 1; i < (1 << k); i += 2)
                steps[idx++] = i / (float)(1 << k);
        return steps;
    }
    private const int MemcDisplayLagMs = 1000;
    private const int MemcIterBudgetMs = 30;             // vc97 修闸口径：插帧活自身 CPU 加工预算（40ms 帧间隔的 3/4）——只拦驱动同步阻塞类真加工，GPU 排队等待不计（vc96 旧口径把排队算进预算=闸常关=泵饿死，vc97 真机实锤提交3/收账5/贴出4 每5秒=插帧4.4FPS）
    private const int MemcPoolSlots = 8;                 // 合成池槽数（有罪推论批收窄：核验链拆除后槽位周转加快，读位提前 3 帧合成≈4 槽在途仍有余量）
    private const int MemcRingSlots = 28;                // 环纹理数组上限（实际槽数按显存自适应，见 EnsureMemcResources）
    private static readonly float MemcStaticThreshold = SrSkipDiffThreshold / 255f; // 静止判据与超分跳过同口径（帧间平均亮度差）
    private const int MemcReadAheadFrames = 5;           // vc122 入队路径仿真定凶（2026-12-31）：提前量须覆盖 ME 收账墙钟+半对落位+拍量化——3 帧(120ms)余量仅 100ms，真机 GPU 队列深时 ME 墙钟 130ms+ 合成完成沿读位已过=入队败全灭；5 帧(200ms)余量 173ms，池占用≈贴率×(提前量−半对)≈35×0.17≈6/8 槽（仿真核过，偶发池满由缺口回补兜底）
    private int _anvilFailLogged;                   // ANVIL 推理失败落账计数（首三次定病根）
    private const int AnvilFlights = 4;             // vc121 自适应飞上限（老板令 2026-12-30「自适应飞」）：初始双飞基线，缺口驱动逐级加飞，NPU 余量喂满为止
    private const int AnvilBaseFlights = 2;         // 初始在途数（vc119 双飞基线，实测口径不变）
    private readonly IntPtr[] _anvilHandles = new IntPtr[AnvilFlights]; // ANVIL 会话按飞（工作线程专用；基线懒建，加飞由自适应账驱动）
    private int _anvilFlightCount;                  // 可用会话数（0=未建/全败，1=单发，2=双飞基线，3+=自适应加飞）
    private int _anvilDeficitWins;                  // 连续缺口窗口数（加飞判据：连续两窗供不上才加，防抖）
    private bool _anvilRampCapped;                  // 加飞封顶账（新飞无增益或建会话失败，本源不再加飞；已建飞照常轮换）
    private float _anvilLastRampFps;                // 上次加飞时窗口产出（判增益用）
    private readonly float[][][] _anvilInBuf = new float[AnvilFlights][][]; // 按飞输入双缓冲（[飞][0=prev 1=cur][像素]，懒分配）
    private int _anvilFlight;                       // 下一发提交的飞（轮换；在途对缓冲留给收账合成）
    private bool _anvilOff;                         // ANVIL 关闭账（探测/建会话/连续失败，回退 RIFE）
    private readonly bool[] _anvilPendingF = new bool[AnvilFlights]; // 按飞在途账（Submit 后 Complete 前）
    private long _anvilSubmitNo;                    // 提交序号（收账按序判据：先提交先出）
    private readonly long[] _pendNoF = new long[AnvilFlights];       // 按飞提交序号
    private bool _anvilTried;                       // 本源已试过 ANVIL（建会话一次性判）
    private int _interpBudgetLogged = -1;           // 已落账的动态预算档（变化才落账，防刷屏）
    private int _interpCapTex, _interpCapFbo, _interpCapW, _interpCapH; // 捕获纹理（源分辨率）
    private double _interpCarry;                    // 插帧数零头累加账（工作线程专用）
    private volatile bool _interpChainOff;          // 链关闭账（超尺寸/异常，会话内不回升）
    private bool _interpChainOffLogged;
    // 腿级降级账（2026-12-30 老板令「支持什么就用什么，不直接挂」）：0=按引擎选路；1=MEMC 腿挂降 RIFE；
    // 2=RIFE 腿挂降 MEMC。唯一允许关链=两腿全不可用且日志列清试过什么挂在哪。
    private volatile int _legFallback;
    private int _legFallbackLogged;
    private long _interpContentId;                  // 产出内容账（工作线程专用，新推理递增）
    private long _interpDrawnSeq;                   // 已出画序号
    private long[]? _interpFence;
    private int _interpFpsWinCount;                 // 插帧帧率滑窗计数
    private long _interpFpsWinStartMs;              // 插帧帧率滑窗起点
    private int[]? _interpPbo;                      // 双槽 PBO（口径同加工读回账）
    private int _interpPboIdx;
    private bool[]? _interpPboPending;
    private AuraBatchInterpPolicy? _interpPolicy;   // 懒建（源帧时长账稳后才有 srcFps 口径）
    private float _interpPolicyFps;                 // 建账时源帧率（漂移超 20% 重建）
    private volatile bool _interpReady;             // 插帧纹理有新账（空拍出画前置）
    private readonly AuraDecodedFrameRing _interpRing = new(InterpRingSlots);
    private int _interpTex, _interpTexW, _interpTexH; // 插帧输出纹理（源分辨率）
    private long _interpTexContentId = -1;          // 渲染线程已贴内容账（-1=纹理未知须重贴）
    private long _interpTexSeq;                     // 插帧纹理账序号（空拍出画去重）
    private readonly bool[] _memcCapDrawn = new bool[MemcRingSlots]; // 槽已出画旗（出画环消费账）
    private int _memcCapW, _memcCapH;                    // 捕获资源尺寸账（换源重建判据）
    private readonly long[] _memcCapPtsNs = new long[MemcRingSlots]; // 槽 PTS（出画节拍器对齐用，0=未知按捕获钟）
    private readonly float[] _memcCapScore = new float[MemcRingSlots]; // 槽变化分（选对排序用，老板令「优先差运动变化帧」）
    private int _pendingScoreSlot = -1;                  // 待补新鲜分槽号（vc112 刀三：变化分 PBO 读回天然滞后一拍，采集沿写入的是上一帧的分——切镜头帧漏拦、下一帧好帧反被拦；读回就绪沿补写新鲜分，-1=无待补）
    private readonly long[] _memcCapSeq = new long[MemcRingSlots]; // 槽内容序号（0=空；对判据=seq 连续）
    private long _memcCapSeqCounter;                     // 捕获序号计数器（单调递增）
    private readonly int[] _memcCapSlotFbo = new int[MemcRingSlots];     // 捕获槽 FBO（vc88 刀二：每槽预挂纹理，采集只换绑不重挂）
    private readonly int[] _memcCapTex = new int[MemcRingSlots]; // 捕获环纹理（源分辨率 RGBA8）
    private double _memcCarry;                           // 多帧变步长累加器（vc100 口径移植：carry+=拍比−1，贴满刷新率）
    private long _memcCrossSkipSeq;                      // 最近跨场景跳过帧 seq（同一帧环内重扫只计一次账）
    private int _memcErrLogged;                          // 异常落账计数（首三次定病根，之后静音）
    private bool _memcLagActive;                         // 滞后出画激活账（环填满前源帧直出，填满后切滞后）
    private int _memcLagMs;                              // 当前批深（vc83 激活沿从 0 渐升到目标，防切换沿出画节奏瞬移顿挫）
    private int _memcLagTargetMs = MemcDisplayLagMs;     // 目标批深（EnsureMemcResources 按环深定：min(1000, (槽数−2)×40ms)，4K 小环防覆写未到期帧）
    private long _memcLastMeCurSeq;                      // 上一发 ME 已收对的 cur 序号（prev 金字塔复用判据，双飞共享：提交序=对序）
    private readonly int[] _memcMeCurSlot = new int[AuraMemcPass.Flights];
    private readonly bool[] _memcMePending = new bool[AuraMemcPass.Flights]; // ME 在飞（按飞：收账前该飞不提交新对）
    private readonly int[] _memcMePrevSlot = new int[AuraMemcPass.Flights];  // ME 在飞对槽位（护槽不被覆写）
    private readonly long[] _memcMeSubmitMs = new long[AuraMemcPass.Flights]; // vc122：ME 提交时刻（收账沿算墙钟 EMA）
    private int _meWallEmaMs = 60;                       // vc122：ME 收账墙钟 EMA（必败闸估计用；初值=健康先验，收账沿 0.2 逐次回灌，夹 [0,500]）
    private bool _memcOnboardLogged;                     // 在班一次性账
    private readonly AuraMemcPass _memcPass = new();
    private int _memcPasteCalLogged;                     // 首帧贴屏校准账计数（首三次后静音）
    private readonly int[] _memcPoolTex = new int[MemcPoolSlots];   // 合成池纹理（源分辨率 RGBA8）
    private readonly bool[] _memcPoolUsed = new bool[MemcPoolSlots]; // 池槽占用账
    private int _memcRingSlots = MemcRingSlots;          // 实际槽数（EnsureMemcResources 按源分辨率定）
    private long _memcSceneSkipSeq;                      // 最近场景跳过帧 seq（同一帧环内重扫只计一次账）
    private int _memcShortfall;                          // vc83 稳帧：丢对缺口账（交付截止/池满逐对记，收账沿限幅回补，产出贴满刷新率−源帧率）
    private long _memcStaticSkipSeq;                     // 最近静态跳过帧 seq（同一帧环内重扫只计一次账）
    private long _memcDoomSkipSeq;                       // vc122：最近必败跳过帧 seq（同一帧环内重扫只计一次账）
    // 纠偏刀C（老板 2026-12-31 令「你要这么省干什么？」）：每秒送算配额——配额内必败闸不跳、静止对不让位，
    // 保插帧产出下限；配额满才启用省算闸。墙钟秒窗（渲染线程私有），随窗清零。
    internal const int MemcSubmitQuotaPerSec = 10;
    private long _quotaWinStartMs;
    private int _quotaSubmitCount;
    private int QuotaSubmitCount
    {
        get
        {
            long nowMs = Environment.TickCount64;
            if (_quotaWinStartMs == 0 || nowMs - _quotaWinStartMs >= 1000) { _quotaWinStartMs = nowMs; _quotaSubmitCount = 0; }
            return _quotaSubmitCount;
        }
    }
    private int _diagDoomSkip;                           // vc122：必败跳账（送算前预测合成完成沿已过读位=宁迟勿倒必拒）
    private readonly long[] _memcTexCaptMs = new long[MemcRingSlots]; // 槽捕获时刻（帧对连续判据，与 RIFE 腿同口径）
    private int _memcWarpFailStreak;                     // 合成连败账（vc78 审查：持续失败白烧算力+零产出=PPT 来源，须关链；vc107 改回 Warp 口径）
    // —— vc85 异步核验链（vc107 自供体搬回）：账户闸按飞、块级核验按池槽、贴屏等账兜底 ——
    private readonly bool[] _acctPending = new bool[AuraMemcPass.Flights];   // 账户闸在途（按飞）
    private readonly int[] _acctBeats = new int[AuraMemcPass.Flights];       // 账户闸等待拍数（超 10 拍 fail-closed）
    private readonly int[] _verifyHandle = new int[MemcPoolSlots];           // 块级核验环槽句柄（-1=无在途）
    private readonly int[] _verifyPrevSlot = new int[MemcPoolSlots];         // 核验参照 prev 槽（FixSynth 显式传参防飞位错账）
    private readonly int[] _verifyCurSlot = new int[MemcPoolSlots];          // 核验参照 cur 槽
    private readonly float[] _verifyAlpha = new float[MemcPoolSlots];        // 核验时间位（坏块替换取 prev/cur 判据）
    private readonly int[] _verifyFlight = new int[MemcPoolSlots];           // 核验所属飞（-1=无；SAD 闸判坏沿标 gateBad）
    private readonly long[] _verifyGen = new long[MemcPoolSlots];            // 核验账序（诊断用）
    private long _verifyGenCounter;
    private readonly int[] _verifyBeats = new int[MemcPoolSlots];            // 块级核验等待拍数（超 20 拍收容弃插防护槽雪崩）
    private readonly int[] _verifyOrphans = new int[8];                      // 孤儿句柄环（池槽先释放的在途核验）
    private int _verifyOrphanCount;
    private readonly byte[] _memcBlockMask = new byte[AuraMemcPass.AcctSize * AuraMemcPass.AcctSize]; // 坏块掩码账（PollSynthCheck 填、FixSynth 上传）
    private int _memcOutFbo;                             // 合成输出 FBO（Warp 渲染目标，逐帧挂池槽纹理）
    private int _pasteHoldBeats { get => _ledger.HoldBeats; set => _ledger.HoldBeats = value; }  // 贴屏等账拍数（vc86 刀1：核验账未回先等 2 拍，超限弃插；账本持有）
    private float _memcSadEma;                           // ME 匹配账滑动基线（SAD 闸自校准，只吃合格对）
    private bool _memcSadRelaxed;                        // SAD 闸放宽旗（连弃≥5 对自动放宽到绝对顶单阈）
    private int _memcSadConsecSkip;                      // SAD 闸连弃计数（放宽/恢复判据）
    private int _memcSadOkStreak;                        // SAD 闸连续合格计数（恢复双阈判据）
    private readonly bool[] _gateBad = new bool[MemcPoolSlots]; // 核验闸判坏账（SAD 闸/等账超限/整帧对画/坏块替换失败沿标，贴屏沿丢弃交真帧）
    private readonly float[][] _pendStepsF = new float[][] { InterpStepT1, InterpStepT1 }; // 按飞在途对步长表
    private int _rifeFailLogged;                    // RIFE 推理失败落账计数（vc53：首三次定病根，防刷屏）
    private IntPtr _rifeHandle;                     // RIFE 会话（工作线程专用，懒建一次）
    private float[] _rifeIn0 = Array.Empty<float>(), _rifeIn1 = Array.Empty<float>(), _rifeOutF = Array.Empty<float>();
    private long _rifeInFlightSince;                // 在飞起点毫秒（vc53：0=无在飞；投递超时塌档判据）
    private long _rifeLegOnMs;                      // vc108：本源 RIFE 腿在班起点（首单成交清零，换源清账；跑不动降级判据用）
    private long _rifeJobDispatchMs;                // 投递时刻毫秒（取单延迟观察点，看门狗口径备用）
    private readonly object _rifeLock = new();
    private Java.Nio.ByteBuffer? _rifeOutBbA, _rifeOutBbB;
    private IntPtr _rifeOutBufA, _rifeOutBufB;      // 产出双缓冲（RGBA8，渲染线程贴走归还）
    private bool _rifeOutBufAFree = true, _rifeOutBufBFree = true;
    private readonly AutoResetEvent _rifePulse = new(false);
    private volatile bool _rifeQuit;
    private volatile bool _rifeWorkHasOut;
    private IntPtr _rifeWorkOut;                    // 已完成产出（渲染线程贴走清零）
    private int _rifeWorkOutW, _rifeWorkOutH;
    private long _rifeWorkPairId;                   // 交接内容账（随产出交渲染线程）
    private long _rifeWorkSeq;
    private Thread? _rifeWorker;                    // RIFE 推理工作线程（镜像 _fxWorker 模式）
    private Java.Nio.ByteBuffer[]? _ringBbs;        // 槽 DirectBuffer 包装（PBO map 拷贝目标）
    private IntPtr[]? _ringBufs;                    // CPU 字节槽（RGBA8 源分辨率）
    private readonly long[] _ringCaptMs = new long[InterpRingSlots];
    private readonly float[] _ringScore = new float[InterpRingSlots];

    // vc130 插帧闸取证（老板令「插帧真出画」）：vc128/129 真机站账插帧零产出且全程无插帧链日志=
    // 采集在第一道闸就被静默弹回，病根藏在哪个判据无从知晓。闸未过落一次性全量账，下轮日志一锤定音。
    private bool _interpGateLogged;
    private void LogInterpGateOnce()
    {
        if (_interpGateLogged) return;
        _interpGateLogged = true;
        AuraLog.Sink?.Invoke(
            $"[Aura] 插帧采集闸未过（vc130 取证）：MEMC腿={UseMemcBackend} 批插开关={AuraVideoEngine.BatchInterpEnabled} " +
            $"关链={_interpChainOff} 源={_fxW}x{_fxH} 刷新率={AuraVideoEngine.DisplayRefresh}Hz " +
            $"插帧后端={AuraVideoEngine.InterpBackend}（一次性账，闸过沿不再报）");
    }

    private bool CollectInterpCapture(long ptsNs = 0)
    {
        if (UseMemcBackend) return CollectMemcCapture(ptsNs);
        if (!InterpChainActive) { LogInterpGateOnce(); return false; }
        // vc87 判活降级（老板令 2026-12-26「变化帧/运动帧判定只作为排序 优先插，不限制插帧数」）：
        // 静止段判活闸整道撤除——变化分只随槽记账（_ringScore）供排序/占拍用，不再拦采集。
        // 采集节奏仍由水位闸＋每秒预算管（算力账，非运动判定），vc54 省活诉求由采集侧预算承担。
        // vc54 装表（原投递侧塌档挪到渲染线程）：在飞超 3s 未归=推理挂死或磨到不可用，
        // 直接抬账塌档转探针；实测超关链阈值=插不动，整链关闭不再白耗
        var stallPolicy = _interpPolicy;
        if (stallPolicy is not null)
        {
            long inFlightSince = Volatile.Read(ref _rifeInFlightSince);
            if (inFlightSince != 0)
            {
                long elapsed = Environment.TickCount64 - inFlightSince;
                if (elapsed > 3000)
                {
                    stallPolicy.NotifyJobStalled(elapsed);
                    if (stallPolicy.ShouldAutoClose && !_interpChainOff)
                    {
                        _interpChainOff = true;
                        if (!_interpChainOffLogged)
                        {
                            _interpChainOffLogged = true;
                            AuraLog.Sink?.Invoke($"[Aura] 批插帧算力不足整链关闭（{stallPolicy.AutoCloseReason}，插不动不白耗）");
                        }
                    }
                }
            }
        }
        // vc87 老板令「全面解除插帧数限制」：采集仅水位低不采，其余逐帧放行（环满拒写=天然背压）
        var capPolicy = _interpPolicy;
        if (capPolicy is not null && !capPolicy.CaptureAllowed(Environment.TickCount64, AuraVideoEngine.BufferLevelMs)) return false;
        try
        {
            if (_interpCapTex == 0 || _interpCapW != _fxW || _interpCapH != _fxH) EnsureInterpResources();
            if (_interpCapTex == 0 || _interpChainOff) return false;
            CollectInterpReadback(); // 先收上一拍账（栅栏就绪才收，未就绪=丢该帧采集）
            // 捕获：OES → 源分辨率 2D（统计直通程序，中性恒等映射，与站输入第一遍同口径）
            GLES20.GlBindFramebuffer(GlFramebuffer, _interpCapFbo);
            GLES20.GlViewport(0, 0, _fxW, _fxH);
            GLES20.GlUseProgram(_statsProgram);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GlTextureExternalOes, _oesTex);
            GLES20.GlUniform1i(_statsLocTex, 0);
            UploadTexMatrix(_statsLocTexMatrix); // 套 SurfaceTexture 变换矩阵（画面正立）
            DrawQuad();
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);
            // 本帧读回落 PBO 队列待下拍收（口径同 CollectFxReadback）
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _interpPbo![_interpPboIdx]);
            GLES30.GlReadPixels(0, 0, _fxW, _fxH, GlRgba, GlUnsignedByte, 0);
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
            if (_interpFence![_interpPboIdx] != 0) GLES30.GlDeleteSync(_interpFence[_interpPboIdx]);
            _interpFence[_interpPboIdx] = GLES30.GlFenceSync(GLES30.GlSyncGpuCommandsComplete, 0);
            _interpPboPending![_interpPboIdx] = true;
            _interpPboIdx = (_interpPboIdx + 1) % 2;
            return true; // 读回已投递（vc80：采集账据此清账）
        }
        catch (Exception ex)
        {
            _interpChainOff = true; // 红线：采集异常整链关闭，帧照常走原链（不吞帧、不挡播放）
            AuraLog.Sink?.Invoke($"[Aura] 批插帧采集异常整链关闭：{ex.Message}");
            return false;
        }
    }

    /// <summary>采集读回收账：上一拍 PBO 栅栏就绪才收进环（AdvanceWrite 拒写=-1 跳过，防读写同槽），
    /// 收进即叫醒工作线程取帧对（vc54：变化分/投递/推理全在工作线程，渲染线程只管出画）。</summary>
    private void CollectInterpReadback()
    {
        int bytes = _fxW * _fxH * 4;
        int collectIdx = (_interpPboIdx + 1) % 2;
        if (!_interpPboPending![collectIdx]) return;
        var wait = GLES30.GlClientWaitSync(_interpFence![collectIdx], 0, 4_000_000); // 最多等 4ms
        bool ready = wait == GLES30.GlAlreadySignaled || wait == GLES30.GlConditionSatisfied;
        GLES30.GlDeleteSync(_interpFence[collectIdx]);
        _interpFence[collectIdx] = 0;
        _interpPboPending[collectIdx] = false;
        if (!ready) return; // 栅栏未就绪：丢该帧采集（环账不推进，下一帧补）
        int slot = _interpRing.AdvanceWrite();
        if (slot < 0) return; // 环满未消费：拒写（方案稿落点 08 铁律：槽位被覆盖前必须已消费）
        // vc108（2026-12-30 老板令）：判活账先落再拷贝——时间戳=进环时刻，不等 8MB 拷完才落。
        // 真机实锤：拷贝秒级时诊断 5 秒一报抄到半截账，报出负的开机时长（-150229419ms≈开机 41.7h）。
        // 帧对判活账随槽走（三刀之一）：16×16 小图变化分（渲染线程逐帧现成）+采集时刻
        // （工作线程据此判帧对是否跨空档，探针/静止段跳采后的首对不插）
        _ringCaptMs[slot] = Environment.TickCount64;
        _ringScore[slot] = _changeScore;
        long copyStart = Environment.TickCount64;
        GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _interpPbo![collectIdx]);
        var mapped = GLES30.GlMapBufferRange(GLES30.GlPixelPackBuffer, 0, bytes, GLES30.GlMapReadBit);
        if (mapped is Java.Nio.ByteBuffer mb)
        {
            try
            {
                mb.Rewind();
                var dst = _ringBbs![slot];
                dst.Rewind();
                dst.Put(mb);
                // 三刀配套（2026-12-23 老板令）：拷贝实测进预算账——弱机读回本身就能吃死出画，
                // 可持续产出率按「推理+读回」合计算，预算跟总账力走（vc54 真机：拷贝 240ms 不进账=预算虚高）
                _interpPolicy?.ReportCopyMs(Environment.TickCount64 - copyStart);
                // vc108 止血（2026-12-30 老板令「能接上不代表能正常跑 不能正常就应该降级」）：
                // 拷贝实测超过帧对间隔闸（200ms）=环进帧节奏永远凑不出合法帧对，插帧零价值纯有害，
                // 且出画被读回吃死（真机实锤：环进帧 1008ms/张，画面 PPT，首单永远跑不成）——
                // MEMC 腿可用且未试挂、又不在 ANVIL 会话内（4824111 线不动）才降 MEMC（零读回）记因；
                // 否则整链关闭回直出（关链日志落因，与工作线程关链点同口径）
                var dragPolicy = _interpPolicy;
                if (dragPolicy is not null && dragPolicy.EmaCopyMs > AuraBatchInterpPolicy.CopyAutoCloseThresholdMs)
                {
                    if (AuraMemcPass.Gles31ComputeAvailable && _legFallback == 0 && !(_anvilTried && !_anvilOff))
                    {
                        _legFallback = 2;
                        LogOnceInWindow(ref _legFallbackLogged, $"[Aura] 整帧读回拷贝实测 {dragPolicy.EmaCopyMs:F0}ms，拖死出画，RIFE 腿降 MEMC 腿（零读回，播放链零影响）");
                    }
                    else if (!_interpChainOff)
                    {
                        _interpChainOff = true;
                        if (!_interpChainOffLogged)
                        {
                            _interpChainOffLogged = true;
                            AuraLog.Sink?.Invoke($"[Aura] 批插帧算力不足整链关闭（{dragPolicy.AutoCloseReason}，插不动不白耗）");
                        }
                    }
                }
                // vc54 无损写法：渲染线程到此为止（变化分/投递/推理全在工作线程）——
                // 叫醒工作线程取最新帧对，渲染线程立刻回去出画
                _rifeJobDispatchMs = Environment.TickCount64;
                _rifePulse.Set();
            }
            finally { GLES30.GlUnmapBuffer(GLES30.GlPixelPackBuffer); }
        }
        else
        {
            _ringCaptMs[slot] = 0; // map 失败：槽判活账作废（判活闸拒对，陈帧字节不冒充新帧）
        }
        GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
    }

    /// <summary>插档政策账懒建：源帧时长账稳后才有 srcFps 口径；漂移超 20% 重建（换源已显式清账）。</summary>
    private void EnsureInterpPolicy()
    {
        if (_srcFrameNs <= 0) return;
        float fps = (float)(1e9 / _srcFrameNs);
        if (_interpPolicy is null || _interpPolicyFps <= 0f || Math.Abs(fps - _interpPolicyFps) > _interpPolicyFps * 0.2f)
        {
            // vc87 老板令「只把刷新率作为最终封顶 其它都不封」：唯一封顶=刷新率−源帧率
            _interpPolicy = new AuraBatchInterpPolicy(SrSkipDiffThreshold / 255f, fps, AuraVideoEngine.DisplayRefresh);
            _interpPolicyFps = fps;
        }
    }

    /// <summary>MEMC 捕获（渲染线程，真帧沿调）：OES→捕获环槽纹理（GPU 内流转，零读回）。
    /// v2 按秒吞吐调度：捕获只进环不提交 ME——ME 单飞在拍内选对提交（收账后挑变化分最高且未过期的对）。
    /// 槽保护：ME 在飞对的两槽不被覆写（warp 采样与参照账都指着），其余槽最旧序号先淘汰。
    /// 异常只关链不挡播放（方案稿 08 节降级矩阵口径）。</summary>
    private bool CollectMemcCapture(long ptsNs)
    {
        if (!MemcChainActive) { LogInterpGateOnce(); return false; }
        // vc96 刀1（一秒一插一结算·整链收账）：秒界整链结算——采集环、SAD 基线、ME 在飞账、读回缓冲、
        // 贴屏账五笔整链账不跨秒，算的永远是正播源的水（vc95 刀1 只落了分配账，此处补齐整链）。
        long settleSec = Environment.TickCount64 / 1000;
        if (settleSec != _chainSettleSec) { _chainSettleSec = settleSec; SettleChainAccounts(); }
        try
        {
            EnsureInterpPolicy();
            EnsureMemcResources();
            if (_interpChainOff || _memcCapSlotFbo[0] == 0) return false;
            // 选槽：已出画/空槽优先（出画环消费账），其次最旧序号；ME 在飞对两槽护住（present 采样指着）。
            // 极端全护住=跳一拍捕获，无害。
            int victim = -1;
            long oldest = long.MaxValue;
            for (int i = 0; i < _memcRingSlots; i++)
            {
                if (MemcSlotProtected(i)) continue;
                if (_memcCapSeq[i] == 0 || _memcCapDrawn[i]) { victim = i; break; } // 空/已出画：第一个即最旧（环序进账）
                if (_memcCapSeq[i] < oldest) { oldest = _memcCapSeq[i]; victim = i; } // 兜底：最旧未出画（覆写=跳帧）
            }
            if (victim < 0) { _secCapSkip++; return false; } // vc95 诊断：全护住跳捕获=该帧真帧未进环（滞后激活后即丢失）
            // 捕获：OES → 源分辨率 2D（统计直通程序，中性恒等映射，与 RIFE 腿同口径）
            // vc88 刀二：槽纹理已在资源期预挂到槽 FBO，采集只换绑不重挂（省每帧 GlFramebufferTexture2D）
            if (_memcCapSeq[victim] != 0 && !_memcCapDrawn[victim]) _secOverwriteSkip++; // vc95 诊断：兜底覆写未出画真帧=该帧丢失
            GLES20.GlBindFramebuffer(GlFramebuffer, _memcCapSlotFbo[victim]);
            GLES20.GlViewport(0, 0, _fxW, _fxH);
            GLES20.GlUseProgram(_statsProgram);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GlTextureExternalOes, _oesTex);
            GLES20.GlUniform1i(_statsLocTex, 0);
            UploadTexMatrix(_statsLocTexMatrix); // 套 SurfaceTexture 变换矩阵（画面正立）
            DrawQuad();
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);
            _memcCapSeq[victim] = ++_memcCapSeqCounter;
            _memcTexCaptMs[victim] = Environment.TickCount64;
            _memcCapPtsNs[victim] = ptsNs;      // 出画节拍器对齐用
            _memcCapDrawn[victim] = !_memcLagActive; // 滞后激活前进环即标已出（源帧直出段），激活后待出画
            if (!_memcLagActive) { _lastDisplayedContentMs = _memcTexCaptMs[victim]; } // vc78：直出段捕获即上屏，内容时刻跟走（超车判据基准）；真帧秒账改在直出出画沿计（Pipeline 渲染分支 PTS 去重），捕获沿不重复记账（老板 19:19 实锤三：出画沿逐路径核对无漏）
            else if (!LedgerInsert(victim, _memcTexCaptMs[victim], true)) { _memcCapDrawn[victim] = true; _secLedgerFull++; } // vc113 账本直读：激活后真帧条目入账（账本满=读位停走异常信号，槽标已出走覆写兜底，账 _diagLedgerFull）；账满沿进吞帧明细（老板 19:19 实锤三）
            _memcCapScore[victim] = _changeScore; // 变化分随槽记账（选对排序用）——兜底分（读回滞后一拍，vc112 刀三读回沿补新鲜分）
            _pendingScoreSlot = victim;           // vc112 刀三：登记待补槽，读回就绪沿写新鲜分
            return true; // 入环成功（vc80：采集账据此清账）
        }
        catch (Exception ex)
        {
            _interpChainOff = true; // 红线：采集异常整链关闭，帧照常走原链（不吞帧、不挡播放）
            LogOnceInWindow(ref _memcErrLogged, $"[Aura] MEMC 采集异常整链关闭：{ex.Message}");
            return false;
        }
    }

    /// <summary>捕获槽保护判据（vc85 双飞）：ME 在飞对的 prev/cur 两槽（present 采样与参照账都指着）。</summary>
    private bool MemcSlotProtected(int slot)
    {
        for (int f = 0; f < AuraMemcPass.Flights; f++)
            if (_memcMePending[f] && (slot == _memcMePrevSlot[f] || slot == _memcMeCurSlot[f])) return true;
        return false;
    }

    /// <summary>MEMC 资源懒建（渲染线程）：GLES31 计算可用性闸 + 捕获环纹理 + 合成池纹理
    /// （出画路径与 RIFE 腿全复用）。不可用/失败=整链关闭回直出，播放零影响。</summary>
    private void EnsureMemcResources()
    {
        if (_memcCapSlotFbo[0] != 0 && _memcCapW == _fxW && _memcCapH == _fxH) return;
        FreeMemcResources();
        if (!AuraMemcPass.Gles31ComputeAvailable)
        {
            // 腿级降级（2026-12-30 老板令「支持什么就用什么」）：ES 3.1 不可用只关 MEMC 腿，RIFE 腿照走；
            // 两腿全挂才关链（日志列清试过什么挂在哪）
            if (AuraRifeInterop.Available)
            {
                if (_legFallback == 0)
                {
                    _legFallback = 1;
                    LogOnceInWindow(ref _legFallbackLogged, "[Aura] MEMC 腿跳过（上下文非 ES 3.1+，无计算着色器），降 RIFE 腿（播放链零影响）");
                }
            }
            else
            {
                _interpChainOff = true;
                LogOnceInWindow(ref _memcErrLogged, "[Aura] 插帧腿全挂关链：RIFE 桥接不在包/不可用 + 上下文非 ES 3.1+ 无计算着色器（试过：RIFE 桥、MEMC GLES31 计算），回直出");
            }
            return;
        }
        try
        {
            // vc79 秒批管线：槽数按显存自适应——上限 28（≈1 秒@25fps + ME 在飞对 + 余量），显存帽 232MB
            //（1080p 28×8.3≈232MB 占 TCL 2GB 一成强）；4K 源自动缩到 8 槽（批深 0.32s，仍远大于 80ms 旧窗）。
            // 排队深浅随槽数走已三版真机实锤（76版11槽220ms/77版18槽684ms）——秒批架构槽数=批深=预算，
            // 不再是排队税（ME 按序算，无时间位竞争），槽数只定显存与批深。
            long frameBytes = (long)_fxW * _fxH * 4;
            int slots = (int)Math.Clamp(232L * 1024 * 1024 / Math.Max(frameBytes, 1), 8, MemcRingSlots);
            _memcRingSlots = slots;
            // vc79：批深跟环深走（min(1 秒, (槽数−2)×40ms)）——4K 小环（8 槽=0.32s）批深若仍 1 秒，
            // 未到期帧会被覆写丢帧；批深≤环深−护槽，环永远装得下未交付的水。
            _memcLagTargetMs = Math.Min(MemcDisplayLagMs, Math.Max((_memcRingSlots - 2) * 40, 120));
            _memcLagMs = 0; // vc83：批深从 0 渐升（激活沿起步，每拍 +10ms 到目标）——直出→滞后切换沿出画节奏平滑拉长，不再瞬移一个批深
            for (int i = 0; i < _memcRingSlots; i++) _memcCapTex[i] = MakeRgbaTex(_fxW, _fxH);
            // vc88 刀二：每槽预挂 FBO（采集期零重挂；_memcCapFbo 单 FBO 逐帧重挂退役）
            int[] slotFbos = new int[_memcRingSlots];
            GLES20.GlGenFramebuffers(_memcRingSlots, slotFbos, 0);
            for (int i = 0; i < _memcRingSlots; i++)
            {
                _memcCapSlotFbo[i] = slotFbos[i];
                GLES20.GlBindFramebuffer(GlFramebuffer, _memcCapSlotFbo[i]);
                GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, _memcCapTex[i], 0);
            }
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);
            // 合成池纹理（源分辨率；v2 调度：合成进池、到期贴屏，出画路径 DrawInterpBeat 全复用）
            for (int i = 0; i < MemcPoolSlots; i++) _memcPoolTex[i] = MakeRgbaTex(_fxW, _fxH);
            // 合成输出 FBO（vc107 自供体搬回：Warp 渲染目标，逐帧挂池槽纹理——供体口径 _memcOutFbo）
            if (_memcOutFbo == 0)
            {
                int[] ofbo = new int[1];
                GLES20.GlGenFramebuffers(1, ofbo, 0);
                _memcOutFbo = ofbo[0];
            }
            // 出画账口纹理（源分辨率；与 RIFE 腿同账口 _interpTex，DrawInterpBeat 出画判据用）
            if (_interpTex == 0 || _interpTexW != _fxW || _interpTexH != _fxH)
            {
                if (_interpTex != 0) GLES20.GlDeleteTextures(1, new int[] { _interpTex }, 0);
                _interpTex = MakeRgbaTex(_fxW, _fxH);
                _interpTexW = _fxW; _interpTexH = _fxH;
                _interpTexContentId = -1;
            }
            _memcCapW = _fxW; _memcCapH = _fxH;
            // vc118 刀4：链建立沿预暖十程序编译——编译停顿挪到链起点，激活爬坡段不再吃编译重活
            //（真机实锤：切换秒重活拖拍回调塌缩=真帧丢失病源）。失败=整链关闭回直出，播放零影响。
            if (!_memcPass.Prewarm(_fxW, _fxH))
            {
                FreeMemcResources();
                // 腿级降级：MEMC 预暖挂只关 MEMC 腿，RIFE 腿照走（2026-12-30 老板令「支持什么就用什么」）
                if (AuraRifeInterop.Available)
                {
                    if (_legFallback == 0)
                    {
                        _legFallback = 1;
                        LogOnceInWindow(ref _legFallbackLogged, "[Aura] MEMC 预暖失败，降 RIFE 腿（播放链零影响）");
                    }
                }
                else
                {
                    _interpChainOff = true;
                    LogOnceInWindow(ref _memcErrLogged, "[Aura] 插帧腿全挂关链：MEMC 预暖失败 + RIFE 桥接不在包/不可用（试过：RIFE 桥、MEMC GLES31 计算），回直出");
                }
                return;
            }
            if (!_memcOnboardLogged)
            {
                _memcOnboardLogged = true;
                AuraLog.Sink?.Invoke($"[Aura] MEMC 腿在班：源 {_fxW}x{_fxH}，vc107 供体 Warp 管线（环 {_memcRingSlots} 槽+池 {MemcPoolSlots} 槽+ME 双飞+批深 {_memcLagMs}ms+异步核验链），GLES31 计算");
            }
        }
        catch (Exception ex)
        {
            FreeMemcResources();
            // 腿级降级：MEMC 资源创建挂只关 MEMC 腿，RIFE 腿照走（2026-12-30 老板令「支持什么就用什么」）
            if (AuraRifeInterop.Available)
            {
                if (_legFallback == 0)
                {
                    _legFallback = 1;
                    LogOnceInWindow(ref _legFallbackLogged, $"[Aura] MEMC 资源创建失败（{ex.Message}），降 RIFE 腿（播放链零影响）");
                }
            }
            else
            {
                _interpChainOff = true;
                LogOnceInWindow(ref _memcErrLogged, $"[Aura] 插帧腿全挂关链：MEMC 资源创建失败（{ex.Message}）+ RIFE 桥接不在包/不可用（试过：RIFE 桥、MEMC GLES31 计算），回直出");
            }
        }
    }

    /// <summary>ME 泵（渲染线程，每拍拍首调，真帧拍也跑）：vc78 真机复训（TCL 墙钟 100ms=ME 排在出画命令后
    /// 白吃 97ms 排队税）——拍首收账/提交让 ME 命令先入队，GPU 先跑 ME 再出画。vc85 双飞泵序：
    /// ①先收核验账（账户闸/块级核验都是挂栅栏就走，先收防在飞账被覆盖）→②双飞收账→③每个空闲飞填一对
    /// （两发 ME 在 GPU 队列排队重叠，吞吐 1/墙钟→N/墙钟）。
    /// vc107：核验账收账腿自供体搬回（异步核验链，CPU 永不判像素——闸只读 16×16 小图账）。</summary>
    private void MemcPumpMe()
    {
        try
        {
            // ① 核验账收账：账户闸判坏标 gateBad（贴屏沿丢弃），块级核验坏块走真帧替换
            PollMemcVerify();
            // ② ME 双飞收账：WaitMe(f,0) 纯查询不堵拍；就绪则走合成→入贴屏队。
            // 栅栏丢失（收账异常清零）时弃对重排在飞账，防 WaitMe 永假=链永久停摆
            for (int f = 0; f < AuraMemcPass.Flights; f++)
            {
                if (!_memcMePending[f]) continue;
                if (_memcPass.WaitMe(f, 0))
                {
                    _memcMePending[f] = false;
                    // vc122：收账沿回灌 ME 墙钟 EMA（必败闸估计用）——墙钟=提交→收账全程（GPU 排队+本体+拍量化）
                    long wallMs = Environment.TickCount64 - _memcMeSubmitMs[f];
                    if (wallMs > 0) _meWallEmaMs = (int)Math.Clamp(_meWallEmaMs * 0.8 + wallMs * 0.2, 0, 500);
                    CompleteMemcPair(f);
                }
                else if (!_memcPass.MeFenceAlive(f))
                {
                    _memcMePending[f] = false;
                    LogOnceInWindow(ref _memcErrLogged, "[Aura] ME 收账栅栏丢失，弃对重排（防在飞账卡死）");
                }
            }
            // ③ ME 空闲飞填对：每个空闲位一发（变化分排序优先，老板令「优先差运动变化帧」）
            for (int f = 0; f < AuraMemcPass.Flights; f++)
                if (!_memcMePending[f]) SubmitNextMemcPair(f);
            // ④ 诊断账：5 秒窗滚动清零（vc82 去写入，正常路径零日志）
            LogMemcDiag();
            // vc112 刀二：塌档检测改墙钟驱动独立走——原塌档行只在贴出成功分支内关窗，贴出=0 时窗口永不
            // 关闭=塌档行永不亮（vc111 真机实锤：插帧归零但账面只见「杀了多少」不见「谁杀的」）。
            CheckMemcCollapseWindow();
        }
        catch (Exception ex)
        {
            LogOnceInWindow(ref _memcErrLogged, $"[Aura] MEMC 泵异常本拍跳过：{ex.Message}");
        }
    }

    /// <summary>诊断账（vc73 立账，vc82 老板令去写入）：5 秒窗只滚动清零计数，不再落日志——
    /// 正常路径零写入（日志新规：只保留非正常关键写入）；计数账保留，要查链路时一行即可接回。</summary>
    private void LogMemcDiag()
    {
        long nowMs = Environment.TickCount64;
        if (_diagWinStartMs == 0) { _diagWinStartMs = (int)nowMs; return; }
        if (nowMs - _diagWinStartMs < 5000) return;
        _diagWinStartMs = (int)nowMs;
        // vc118 刀2（静默闸补账）：vc82 去写入后静默闸零日志，变化分贴零嫌疑（贴零=全判静止）无法定因——
        // 窗闭沿任一闸有命中就落一行汇总账（含变化分读数+新鲜度），正常路径仍然零日志。
        // vc112 刀二：补质量闸四读数（SAD弃/整帧弃/等账弃/入队败）——vc111 真机实锤：过了选路闸的对
        // 死在质量闸上，账面却看不见「谁杀的」=插帧归零定不了死因。
        // vc113 刀一（账行拆短）：原单行账被电视屏幕宽度截断，质量闸四读数（SAD弃/整帧弃/等账弃/入队败）
        // 真机看不见=「谁杀的」定不了死因——拆两行短账：静默闸行+质量闸行，行行都在屏宽内。
        if (_diagStaticSkip > 0 || _diagSceneSkip > 0 || _diagCrossSkip > 0 || _diagOvertakeSkip > 0
            || _ledgerWatermark > 0 || _diagBurstCount > 0 || _diagSettleSkip > 0 || _diagSubmitCount > 0) // 在班读数随窗可见（老板 12-31 令「插帧在班判定单独给读数」）
        {
            AuraLog.Sink?.Invoke($"[Aura] MEMC 静默闸账（5秒窗）：静态跳{_diagStaticSkip}/场景跳{_diagSceneSkip}/跨场景跳{_diagCrossSkip}/" +
                $"超车跳{_diagOvertakeSkip}/账本水位{_ledgerWatermark}/涌帧{_diagBurstCount}/资格线{_diagSettleSkip}，在班读数:送算{_diagSubmitCount}/收账{_diagCompleteCount}/贴出{_diagPasteCount}/贴屏败{_diagPasteFail}/配额余{MemcSubmitQuotaPerSec - QuotaSubmitCount}"); // vc116 补盲：收账/贴出/贴屏败进账行（原清了不打印=产出盲区）
            bool changeFresh1 = Environment.TickCount64 - _changeReadyMs < 500;
            AuraLog.Sink?.Invoke($"[Aura] MEMC 质量闸账（5秒窗）：SAD弃{_diagSadSkip}/整帧弃{_diagFrameSkip}/等账弃{_diagHoldSkip}/" +
                $"入队败{_diagEnqueueFail}/账本满{_diagLedgerFull}/必败跳{_diagDoomSkip}，变化分 {_changeScore:F3}（{(changeFresh1 ? "新鲜" : "过期")}，账就绪={(_changeHasPrev ? "是" : "否")}）");
        }
        else if (_diagSadSkip > 0 || _diagFrameSkip > 0 || _diagHoldSkip > 0 || _diagEnqueueFail > 0 || _diagLedgerFull > 0 || _diagDoomSkip > 0 || _diagPasteFail > 0)
        {
            bool changeFresh = Environment.TickCount64 - _changeReadyMs < 500;
            AuraLog.Sink?.Invoke($"[Aura] MEMC 质量闸账（5秒窗）：SAD弃{_diagSadSkip}/整帧弃{_diagFrameSkip}/等账弃{_diagHoldSkip}/" +
                $"入队败{_diagEnqueueFail}/账本满{_diagLedgerFull}/必败跳{_diagDoomSkip}/贴屏败{_diagPasteFail}，变化分 {_changeScore:F3}（{(changeFresh ? "新鲜" : "过期")}，账就绪={(_changeHasPrev ? "是" : "否")}）"); // vc116：贴屏败进质量闸行（静默闸行未亮也可见）
        }
        _diagSubmitCount = 0; _diagCompleteCount = 0; _diagPasteCount = 0;
        _diagOvertakeSkip = 0; _diagWallCount = 0; _diagSceneSkip = 0; _diagStaticSkip = 0; _diagCrossSkip = 0; // vc78/vc81/vc82 窗随资源清
        _diagBadBlocks = 0; _diagTrailBlocks = 0; _diagOverBlocks = 0; _diagGhostBlocks = 0; _diagFixBlocks = 0; _diagHoldSkip = 0; _diagFrameSkip = 0; _diagSadSkip = 0; // vc107 核验账窗随资源清（vc84 对拍双账+vc86 等账+vc87 整帧）
        _diagBurstCount = 0; _diagSettleSkip = 0; // vc118 刀2：静默闸账随窗清
        _diagEnqueueFail = 0; _diagLedgerFull = 0; _ledgerWatermark = 0; // vc112 刀二/vc113：入队败·账本满·占用水位随窗清
        _diagDoomSkip = 0; // vc122：必败跳随窗清
    }

    /// <summary>ME 收账后处理（渲染线程，vc85 按飞收账即调）：场景切换直通→多帧变步长 Warp 进合成池
    /// →对屏入贴屏队（vc79 秒批口径：每步内容时刻按 α 线性落两真帧之间，贴屏位=内容时刻+批深，
    /// 先插好再上画；唯一丢弃=贴屏超车判据，宁迟勿倒）。
    /// vc107：Warp 后存核验上下文→BeginSynthCheck 挂栅栏就走；对尾 BeginPairAccounts 挂栅栏就走——
    /// SAD 闸移到收账沿判（ProcessPairAccounts），判坏标 gateBad 贴屏沿丢弃，本函数不被核验同步点阻塞。</summary>
    private void CompleteMemcPair(int flight)
    {
        var policy = _interpPolicy;
        int prevSlot = _memcMePrevSlot[flight], curSlot = _memcMeCurSlot[flight];
        long startMs = Environment.TickCount64;
        _diagCompleteCount++; // vc73 诊断账：ME 收账即计（后续政策封顶/场景切换/池满放弃另计）
        // vc78 墙钟样本入账（P50/P95 定排队真凶，均值被长尾掩盖；vc85 按飞读该飞实测）
        if (_diagWallCount < _diagWallBuf.Length) _diagWallBuf[_diagWallCount++] = _memcPass.LastMeMs(flight);
        else { for (int i = 1; i < _diagWallBuf.Length; i++) _diagWallBuf[i - 1] = _diagWallBuf[i]; _diagWallBuf[^1] = _memcPass.LastMeMs(flight); }
        try
        {
            if (policy is null || prevSlot < 0 || curSlot < 0) return;
            // 场景切换直通（方案稿内核 5 口径）：切换帧不插帧防鬼影（用本对 cur 槽变化分）
            if (_memcCapScore[curSlot] > AuraMemcPolicy.SceneChangeThreshold) return;
            // vc83 跨场景对兜底（真机「偶尔插入旧帧」定因）：prev=切换帧的对 MV 场必废，收账沿补拦——
            // 送算前 prev 检查为主刀，此处兜底防漏（prev 槽变化分随槽记账，同口径直读）。
            if (_memcCapScore[prevSlot] > AuraMemcPolicy.SceneChangeThreshold) { _diagCrossSkip++; return; }
            // 轮次翻倍插帧（2026-12-30 老板令「手机电视都是这样」两端同语义）：整轮翻倍照插（中点表），
            // 末轮名额不足由变化分排序最高拿（均值门槛流式近似）；vc83 两层分配账由轮次末轮名额账收编
            //（同一「运动分排序给名额」意图，账口统一到 AuraBatchInterpPolicy）。
            double frameNs = Volatile.Read(ref _srcFrameNs);
            float refresh = AuraVideoEngine.DisplayRefresh;
            int maxFull = policy.MaxFullRounds;
            int nIns;
            float[] steps = Array.Empty<float>(); // carry 路径缺省均匀铺（下方 ??= 按 2 帧换边表落位）
            if (maxFull >= 0)
            {
                nIns = (1 << maxFull) - 1;
                steps = maxFull switch
                {
                    0 => Array.Empty<float>(),
                    1 => InterpStepR1,
                    2 => InterpStepR2,
                    3 => InterpStepR3,
                    _ => BuildRoundSteps(maxFull),
                };
                if (policy.TryGrantPartial(Environment.TickCount64, _memcCapScore[curSlot]))
                {
                    // 末轮中点落位：整轮翻满后下一级的半区中点，变化分走向定半区（cur>prev=后动取+）
                    float extraT = maxFull == 0
                        ? 0.5f
                        : 0.5f + (_memcCapScore[curSlot] > _memcCapScore[prevSlot] ? 1f : -1f) / (1 << (maxFull + 1));
                    float[] withExtra = new float[nIns + 1];
                    Array.Copy(steps, withExtra, nIns);
                    withExtra[nIns] = extraT;
                    steps = withExtra;
                    nIns++;
                }
                if (nIns < 1) return; // 本对整轮无帧且末轮名额未拿到：不强补
            }
            else
            {
                // 刷新率未知：旧 carry 拍比口径原样（vc100/vc103 既定）
                nIns = 0;
                if (frameNs > 0 && refresh > 0)
                {
                    double ratio = refresh / (1e9 / frameNs);
                    if (ratio < 1.0) return; // 源帧率≥刷新率：不插（vc87 封顶口径）
                    if (ratio <= 6.0)        // 闸门只防幻灯片源跑出荒唐拍比（vc103 口径）
                    {
                        _memcCarry += ratio - 1.0;
                        nIns = (int)_memcCarry;
                        _memcCarry -= nIns;
                    }
                }
                if (nIns < 1) return; // carry 零头不足一对：不强补
                // vc83 两层分配（老板令「插满一倍后 剩余空间按排序 运动变化再插」+「按秒内排名」+「保稳」）：
                // carry 定总量（贴满拍比，秒间趋于一致=保稳），第 2 帧给谁按运动变化分秒内排名——
                // 本对变化分高于本秒已拿第 2 帧对的最低分才接；分低则顺延欠账，等下一个高分对来领。
                // 总量账不动，只改「哪对拿第 2 帧」：快速动作段帧密度上去（打拖影），静止段不白烧。
                long allocSec = startMs / 1000;
                // vc95 七条架构刀1（一秒一插一结算·无欠账）：秒界清账——上一秒差多少帧都过去了，不存在排队，
                // 欠账/回补账不跨秒（永远只管当前这一秒要插的）。秒内后对仍可回补本秒前对损失（秒内结算）。
                if (allocSec != _allocSec) { _allocSec = allocSec; _allocLayer2Min = -1f; _allocExtraSide = 0; _memcShortfall = 0; _layer2Debt = 0; } // 秒窗重置：新秒重新排名+换边+清欠账
                if (nIns >= 2)
                {
                    if (_memcCapScore[curSlot] > _allocLayer2Min) _allocLayer2Min = _memcCapScore[curSlot]; // 高分接第 2 帧，抬准入线
                    else { _layer2Debt += nIns - 1; nIns = 1; } // 低分让出，欠账顺延
                }
                else if (_layer2Debt > 0 && _memcCapScore[curSlot] > _allocLayer2Min)
                {
                    nIns++; _layer2Debt--; // 高分领欠账：第 2 帧按排名补到运动对
                    _allocLayer2Min = _memcCapScore[curSlot];
                }
            }
            // vc83 稳帧·缺口回补（老板令「保证每一秒的帧率稳定在45左右」）：交付截止/池满丢掉的对逐个记账，
            // 后续对收账时限幅回补（每对最多补 2，防 ME 吞吐不足时硬补=池满雪崩）——产出逐秒向目标
            //（刷新率−源帧率）回贴，秒间不再因偶发丢对掉档。
            if (_memcShortfall > 0 && nIns >= 1)
            {
                int back = Math.Min(_memcShortfall, 2);
                nIns = Math.Min(nIns + back, MemcPoolSlots);
                _memcShortfall -= back;
            }
            // carry 路径（maxFull<0）落位口径原样（vc100/vc103 既定）：2 帧走换边中点表，其余均匀铺兜底；
            // 轮次路径 steps 已在上方分支落表，此处不动
            steps ??= nIns == 2
                ? (AuraMemcPolicy.Layer2FrontTick(ref _allocExtraSide) ? InterpStepT2A : InterpStepT2B)
                : Array.Empty<float>();
            long prevCapt = _memcTexCaptMs[prevSlot], curCapt = _memcTexCaptMs[curSlot];
            // 轮次落位（2026-12-30 老板令）：合成时刻直取轮次中点表（出画按内容时刻排序，表序不影出画序）；
            // 缺口回补多出的帧无表现成落位，按均匀铺兜底（不与已落位冲突即可）
            int prevTex = _memcCapTex[prevSlot], curTex = _memcCapTex[curSlot];
            for (int i = 0; i < nIns; i++)
            {
                // 政策封顶逐帧核销（vc87 口径：唯一封顶=刷新率−源帧率，每秒账）
                if (!policy.ShouldInterp(Environment.TickCount64, AuraVideoEngine.BufferLevelMs, 0f)) break;
                int poolIdx = AllocMemcPool();
                if (poolIdx < 0) { _memcShortfall++; break; } // 池满=贴屏堵，余步放弃不积压（vc83 稳帧：丢对记账，后续对回补）
                float alpha = i < steps.Length
                    ? steps[i]
                    : (i + 1) / (float)(nIns + 1); // 回补帧均匀铺兜底
                // vc107 供体 Warp：挂池槽纹理→双向补偿+OBMC 合成→摘挂（vc105 实锤 present 出池连败，
                // 供体 Warp 是唯一真机验证过的合成路径）
                GLES20.GlBindFramebuffer(GlFramebuffer, _memcOutFbo);
                GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, _memcPoolTex[poolIdx], 0);
                GLES20.GlBindFramebuffer(GlFramebuffer, 0);
                if (!_memcPass.Warp(_memcOutFbo, _fxW, _fxH, alpha, flight))
                {
                    FreeMemcPool(poolIdx);
                    // vc78 审查修正：合成连败达限关链（采集异常同口径）——持续失败=白烧算力+零产出=PPT 来源
                    if (++_memcWarpFailStreak >= 8)
                    {
                        _interpChainOff = true;
                        LogOnceInWindow(ref _memcErrLogged, $"[Aura] MEMC 合成连败 {_memcWarpFailStreak} 次，插帧整链关闭");
                    }
                    break;
                }
                _memcWarpFailStreak = 0;
                // vc85 异步核验（vc107 自供体搬回）：存核验上下文（收账沿对号入座）→BeginSynthCheck 挂栅栏就走
                //（环满=-1=fail-closed 弃插交真帧，宁缺勿花）
                _verifyPrevSlot[poolIdx] = prevSlot;
                _verifyCurSlot[poolIdx] = curSlot;
                _verifyAlpha[poolIdx] = alpha;
                _verifyFlight[poolIdx] = flight;
                _verifyHandle[poolIdx] = _memcPass.BeginSynthCheck(_memcPoolTex[poolIdx], _memcCapTex[prevSlot], _memcCapTex[curSlot]);
                if (_verifyHandle[poolIdx] < 0) _gateBad[poolIdx] = true; // vc86 刀2：核验环满/挂账失败=fail-closed 弃插交真帧
                _verifyGen[poolIdx] = ++_verifyGenCounter;
                // vc79 批深口径：内容时刻按 α 落两真帧之间；vc113 账本直读：条目入账（贴屏位=读位推进沿判，不再按批深墙钟排队）
                long contentMs = prevCapt + (long)(alpha * (curCapt - prevCapt));
                if (!LedgerInsert(poolIdx, contentMs, false)) { _diagEnqueueFail++; FreeMemcPool(poolIdx); } // vc113：账本满/迟到条目=宁缺勿花交真帧（入队败记账口径不变）
            }
            // vc85 账户闸提交（对尾挂栅栏就走；vc107 自供体搬回）；vc86 刀2：上一发未回/Begin 失败=fail-closed
            // 弃插交真帧（拥塞期放行=坏帧成批上屏=马赛克风暴，块级核验独守不够——整对闸必须真拦）。
            if (_acctPending[flight])
            {
                _acctPending[flight] = false;
                for (int i = 0; i < MemcPoolSlots; i++)
                    if (_verifyFlight[i] == flight) { _gateBad[i] = true; _verifyFlight[i] = -1; }
            }
            if (_memcPass.BeginPairAccounts(flight)) { _acctPending[flight] = true; _acctBeats[flight] = 0; }
            else
                for (int i = 0; i < MemcPoolSlots; i++)
                    if (_verifyFlight[i] == flight) { _gateBad[i] = true; _verifyFlight[i] = -1; }
        }
        finally
        {
            policy?.ReportJobMs(Environment.TickCount64 - startMs); // 实测算力回灌（关链安全网）
        }
    }

    /// <summary>核验账收账（vc107 自供体搬回的异步核验链）：①账户闸——PollPairAccounts 就绪即跑 SAD 闸判坏
    /// （判坏标本对池槽 gateBad，贴屏沿丢弃交真帧），超 10 拍未回=fail-closed 弃插（闸降级不挡产出）；
    /// ②块级核验——PollSynthCheck 就绪即记账，坏块走 FixSynthFrame 真帧替换（显式参照上下文防飞位错账）；
    /// ③孤儿句柄——池槽先释放的在途核验收账即弃（防环槽永久占位堵环）。</summary>
    private void PollMemcVerify()
    {
        for (int f = 0; f < AuraMemcPass.Flights; f++)
        {
            if (!_acctPending[f]) continue;
            if (_memcPass.PollPairAccounts(f, out float pairSad, out _))
            {
                _acctPending[f] = false;
                ProcessPairAccounts(f, pairSad);
            }
            else if (++_acctBeats[f] > 10)
            {
                _acctPending[f] = false; // vc86 刀2：账迟迟不回=fail-closed 弃插交真帧（拥塞期放行=坏帧成批上屏=马赛克风暴）
                for (int i = 0; i < MemcPoolSlots; i++)
                    if (_verifyFlight[i] == f) { _gateBad[i] = true; _verifyFlight[i] = -1; }
            }
        }
        for (int i = 0; i < MemcPoolSlots; i++)
        {
            if (_verifyHandle[i] < 0) continue;
            // vc86 刀4：在途核验限时收账（核验在途 10 槽时参照槽护住 20 槽+ME 4 槽，环 28 只剩 4 槽可采集
            // =采集瘫痪恶性循环）。超 20 拍（约 1/3 秒）强制收容弃插：句柄转孤儿、帧标 gateBad 交真帧、
            // 参照槽释放，护槽上限封死。
            if (++_verifyBeats[i] > 20)
            {
                if (_verifyOrphanCount < _verifyOrphans.Length)
                    _verifyOrphans[_verifyOrphanCount++] = _verifyHandle[i];
                _verifyHandle[i] = -1;
                _gateBad[i] = true;
                LogGateOnce("核验超时", $"块级核验超 20 拍未回，收容弃插交真帧（防护槽雪崩断采集）");
                continue;
            }
            if (!_memcPass.PollSynthCheck(_verifyHandle[i], _memcBlockMask, _verifyAlpha[i], out int bad, out int trail, out int over, out int ghost,
                    out float dSPMean, out float dSCMean, out float dPCMean))
                continue; // 未就绪，下一拍再来
            _verifyHandle[i] = -1;
            _diagBadBlocks += bad; _diagTrailBlocks += trail; _diagOverBlocks += over; _diagGhostBlocks += ghost;
            // vc87 整帧对画闸（老板令「贴上屏之前拿补出来的帧跟当前真帧对一遍画」）：256 块差均值整帧包络，
            // 合成帧偏离插值线=凭空内容（块级包络在雪地/细纹理场景限值被 dPC 抬高漏判成片坏块=满屏马赛克），
            // 整对弃插交真帧——宁缺勿花，坏帧不再有第二条上屏路。
            if (AuraMemcPolicy.SynthFrameBad(dSPMean, dSCMean, dPCMean))
            {
                _gateBad[i] = true;
                _diagFrameSkip++;
                LogGateOnce("整帧对画", $"整帧包络超限（对prev {dSPMean:F1}/对cur {dSCMean:F1}/帧间 {dPCMean:F1}），整对弃插交真帧");
                continue;
            }
            if (bad > 0) FixSynthFrame(i, bad, trail, over, ghost);
        }
        for (int o = _verifyOrphanCount - 1; o >= 0; o--)
        {
            if (_memcPass.PollSynthCheck(_verifyOrphans[o], _memcBlockMask, 0.5f, out _, out _, out _, out _, out _, out _, out _))
            {
                _verifyOrphans[o] = _verifyOrphans[--_verifyOrphanCount]; // 收账即弃（内容已随池槽释放）
            }
        }
    }

    /// <summary>SAD 闸判定（vc107 自供体搬回：闸移到核验账收账沿——异步化后合成先走、闸后到，判坏沿丢弃交真帧）：
    /// 超运行基线 2.5 倍+3 或绝对顶 16 = MV 场不可信（块状错位马赛克病根），本对已入池的帧标 gateBad
    /// ——宁缺勿花。基线只吃合格对（坏对不抬基线），产出掉多少诊断行见真章。</summary>
    private void ProcessPairAccounts(int flight, float pairSad)
    {
        if (_memcSadEma <= 0f)
        {
            _memcSadEma = pairSad; _memcSadConsecSkip = 0; // 首对立基线
            for (int i = 0; i < MemcPoolSlots; i++)
                if (_verifyFlight[i] == flight) _verifyFlight[i] = -1;
            return;
        }
        if (pairSad > 16f || (!_memcSadRelaxed && pairSad > _memcSadEma * 2.5f + 3f))
        {
            _diagSadSkip++;
            _memcSadOkStreak = 0;
            for (int i = 0; i < MemcPoolSlots; i++)
                if (_verifyFlight[i] == flight) { _gateBad[i] = true; _verifyFlight[i] = -1; }
            // vc83 基线未立防节奏断（老板令「三个都认为有 做机制预防 检测有就处理」）：起播画面剧变期
            // 基线被拉低，2.5 倍+3 阈过严=连弃=插帧节奏断（闪）。检测连弃≥5 对自动放宽到绝对顶单阈
            //（只拦真坏对），连续 8 对合格自动恢复双阈——没有连弃就不管，双阈照常。
            if (!_memcSadRelaxed && ++_memcSadConsecSkip >= 5)
            {
                _memcSadRelaxed = true;
                LogGateOnce("SAD放宽", $"ME 匹配账连弃 {_memcSadConsecSkip} 对（基线 {_memcSadEma:F1} 期剧变），放宽到绝对顶单阈");
            }
            LogGateOnce("SAD闸", $"ME 匹配账超阈（SAD {pairSad:F1}，基线 {_memcSadEma:F1}），本对弃插交真帧");
            return;
        }
        _memcSadConsecSkip = 0;
        _memcSadEma += (pairSad - _memcSadEma) * 0.05f;
        if (_memcSadRelaxed && ++_memcSadOkStreak >= 8)
        {
            _memcSadRelaxed = false; // vc83：连续合格 8 对，恢复双阈严闸
            _memcSadOkStreak = 0;
        }
        for (int i = 0; i < MemcPoolSlots; i++)
            if (_verifyFlight[i] == flight) _verifyFlight[i] = -1; // 闸过，解除在判标记
    }

    /// <summary>坏块真帧块替换（vc107 自供体搬回，ANVIL 可抄清单）：PollSynthCheck 收账判出坏块后，
    /// 用池槽存的核验上下文（prev/cur 参照槽+时间位）做真帧块替换——拷贝零算力，坏块率趋 0=整帧准确率
    /// 趋 100%，帧率不掉。替换腿失败=fail-closed 弃插交真帧（宁缺勿花）。坏块分类账在 PollMemcVerify
    /// 已记，LogGateOnce 分类别首三次亮账。</summary>
    private void FixSynthFrame(int poolIdx, int bad, int trail, int over, int ghost)
    {
        try
        {
            int fixTex = _memcPass.FixSynth(_memcPoolTex[poolIdx], _memcCapTex[_verifyPrevSlot[poolIdx]], _memcCapTex[_verifyCurSlot[poolIdx]], _verifyAlpha[poolIdx], _memcBlockMask);
            if (fixTex == 0) { _gateBad[poolIdx] = true; return; } // 替换腿不在班=fail-closed 弃插交真帧（有坏块替换不了，宁缺勿花）
            // 恒等拷回池纹理（主管线现成 _copyProgram，真机实证可编译，Tier0 保底同体量）
            GLES20.GlBindFramebuffer(GlFramebuffer, _memcOutFbo);
            GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, _memcPoolTex[poolIdx], 0);
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);
            GLES20.GlViewport(0, 0, _fxW, _fxH);
            GLES20.GlUseProgram(_copyProgram);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GLES20.GlTexture2d, fixTex);
            GLES20.GlUniform1i(_copyLocTex, 0);
            UploadMatrix(_copyLocTexMatrix, _fxIdentity); // vc30 热修口径：恒等矩阵必传
            DrawQuad();
            _diagFixBlocks += bad;
            LogGateOnce("坏块替换", $"坏块 {bad}（拖尾{trail}/过冲{over}/鬼影{ghost}），真帧块替换");
        }
        catch (Exception ex)
        {
            LogOnceInWindow(ref _memcErrLogged, $"[Aura] MEMC 块级核验异常本帧跳过：{ex.Message}");
        }
    }

    /// <summary>ME 选对提交（渲染线程，ME 空闲拍调）：vc79 秒批口径——按序批处理，取环内最旧的未算连续对
    /// （cur=prev+1），插帧帧均匀分布节奏均匀；预算闸拆除（批深秒级=ME 时间预算，无单帧耗时限制）。
    /// 交付截止=批深：cur 帧已出画或已到贴屏位（captMs+批深≤now）的对直接跳过——该帧按真帧交付，
    /// ME 慢的唯一后果=这一秒帧数少一点，绝不硬算注定交不了货的对。跨空档不插（探针/跳采后首对是鬼影）。
    /// vc82 送算前两刀（老板令「坏帧纯白耗性能」）：场景切换对（MV 必废）与静态对（无运动可插）提交前
    /// 直接跳过，算力让给运动对——GPU 队列排空后 ME 吞吐恢复，插帧节奏连续=闪屏病根。
    /// prev 金字塔复用判据：prev 槽 seq=上一发 ME 收对 cur seq 才轮换复用（按序处理天然连续，复用率最高）。</summary>
    private void SubmitNextMemcPair(int flight)
    {
        long nowMs = Environment.TickCount64;
        // vc113 账本直读（拆队满闸）：贴屏队拆除=队满闸随拆——vc112 真机实锤：队容量 8 按老批深 300ms 定，
        // 批深改回 1 秒后队满闸把产出结构性锁死在约 8 帧/秒（低于算力墙 18 对/秒）。账本 64 条目接全量，
        // 池槽（8 槽）随贴出周转是唯一天然约束，池满走 shortfall 回补（vc83 稳帧口径不变）。
        // vc95 七条架构刀5（涌帧沿直接交真帧）：水位一拍跳涨=网络涌帧——涌进来的帧不硬塞给算力，
        // 直接放真帧，匀了再补（涌帧期插帧纯白烧：环瞬间填满，算完也赶不上交付）。
        long bufLvl = AuraVideoEngine.BufferLevelMs;
        bool burst = _lastBufLevelMs > 0 && bufLvl - _lastBufLevelMs > 200;
        _lastBufLevelMs = bufLvl;
        if (burst) { _diagBurstCount++; return; } // vc118 刀2：命中记账
        // 纠偏刀A（老板 2026-12-31 19:12 令「变化，运动是插帧排序 而不是不插」；12-26 令原话「按照秒排序插
        // 一秒25源帧 优先差运动变化帧 能插多少是多少」）：选对从「最旧优先」改为「运动优先」——变化分是
        // 送算排序权重（运动大的对优先），不是禁插判据。各闸（工作窗/交付截止/必败配额/场景跳）只筛资格，
        // 资格内按变化分降序选对；静止对不再因变化分被禁插（纠偏刀B），省算力只走「配额满且静止」的
        // 排序让位（纠偏刀C：每秒送算配额 10 对，配额内必败闸不跳、静止对照送）。
        int bestPrev = -1, bestCur = -1;
        float bestScore = float.MinValue;
        for (int cur = 0; cur < _memcRingSlots; cur++)
        {
            long curSeq = _memcCapSeq[cur];
            if (curSeq <= 0 || curSeq <= _memcLastMeCurSeq) continue; // 空/已 ME 过
            if (curSeq <= Volatile.Read(ref _settleSeq))
            {
                if (curSeq != _memcSettleSkipSeq) { _memcSettleSkipSeq = curSeq; _diagSettleSkip++; } // vc118 刀2：按帧去重记账（资格线刀1后仅换源沿短暂在位，命中即异常信号）
                continue;
            } // vc96 刀1：跨秒帧不配对（一秒一结算，歪账不跨秒）；真帧照常出画，缺口不记账
            // vc113 账本直读（拆逐帧批深等待）：排活窗口改按读位提前——cur 内容位在读位前方 3 帧内才接活
            //（插帧按读位提前合成，池槽随贴出周转，不再按批深墙钟排队白等；读位=账本下一条待出画条目内容位）。
            long readContentMs = _ledgerReadIdx < _ledgerCount ? _ledgerContentMs[_ledgerReadIdx] : _lastDisplayedContentMs;
            double srcFrameMs = Volatile.Read(ref _srcFrameNs) / 1e6;
            long aheadMs = srcFrameMs > 0 ? (long)Math.Ceiling(srcFrameMs * MemcReadAheadFrames) : MemcReadAheadFrames * 40;
            if (_memcTexCaptMs[cur] > readContentMs + aheadMs) continue; // 未进工作窗：读位前方超过提前量，排活不抢跑
            if (_memcCapDrawn[cur] || _memcTexCaptMs[cur] + _memcLagMs <= nowMs) { _memcShortfall++; continue; } // 交付截止：cur 已出画/已到贴屏位，真帧交付不硬算（vc83 稳帧：丢对记账，后续对回补）
            // vc122 必败不送算（入队路径仿真定凶第二刀）+ 纠偏刀C 产出下限配额（老板 2026-12-31 令
            // 「之前真机一秒能插10几 你要这么省干什么？」）：本秒送算 <10 对时必败闸不跳（照送，宁可贵），
            // ≥10 对才启用——闸保算力，配额保产出，两头都不丢。
            if (QuotaSubmitCount >= MemcSubmitQuotaPerSec)
            {
                if (curSeq != _memcDoomSkipSeq)
                {
                    long contentMinMs = _memcTexCaptMs[cur] - (long)Math.Ceiling(srcFrameMs * 2 / 3);
                    long estMs = _meWallEmaMs + MemcIterBudgetMs; // 一拍量化余量取插帧预算同口径 30ms 上沿
                    if (contentMinMs <= readContentMs + estMs) { _memcDoomSkipSeq = curSeq; _diagDoomSkip++; continue; } // 同一帧只计一次账
                }
            }
            if (_memcCapScore[cur] > AuraMemcPolicy.SceneChangeThreshold)
            {
                // vc82 场景切换送算前跳过（老板令「拦只是最后手段 关键在于质量 否则坏帧纯白耗性能」）：
                // 切换帧 MV 必废，ME 收账后再弃=整段 ME+合成白烧；提交前直接跳过，本对留环不参选不设障，
                // 后续对 prevPyramidValid 判据自然为 false 现建金字塔，无错账。CompleteMemcPair 场景检查保留作兜底。
                if (curSeq != _memcSceneSkipSeq) { _memcSceneSkipSeq = curSeq; _diagSceneSkip++; } // 同一帧只计一次
                continue;
            }
            // 纠偏刀B（老板 12-30 令「静止对余量够就照插」+ 2026-12-31 质问令「变化，运动是插帧排序 而不是不插」）：
            // 静止对取消「变化分低=不送算」硬禁——配额内照送算（静止内容插帧照产出，真帧 25fps 与插帧 60fps
            // 视觉等价的省算语义只在算力紧张时让位）；配额满且对静止=排序让位（算力让给运动对，账照记）。
            bool staticPair = _memcCapScore[cur] < MemcStaticThreshold;
            if (staticPair && QuotaSubmitCount >= MemcSubmitQuotaPerSec)
            {
                if (curSeq != _memcStaticSkipSeq) { _memcStaticSkipSeq = curSeq; _diagStaticSkip++; } // 同一帧只计一次
                continue;
            }
            for (int prev = 0; prev < _memcRingSlots; prev++)
            {
                if (prev == cur || _memcCapSeq[prev] != curSeq - 1) continue; // 对判据：seq 连续
                if (_memcCapScore[prev] > AuraMemcPolicy.SceneChangeThreshold)
                {
                    // vc83 跨场景对送算前跳过（真机实锤「偶尔插入一两帧早之前的帧」定因）：场景跳过刀只拦
                    // cur=切换帧的对，切换帧留环后下一对 prev 判据（seq 连续）恰好选中它——用切换前旧场景帧
                    // 当 prev 送算，收账沿场景检查只查 cur 不查 prev，跨场景混合帧合成上屏=旧帧内容闪现。
                    // prev=切换帧的对必废，送算前直接跳过；切换后第一对不插，第二对 prev=正常帧恢复。
                    if (curSeq != _memcCrossSkipSeq) { _memcCrossSkipSeq = curSeq; _diagCrossSkip++; } // 同一帧只计一次
                    break; // 该 cur 的唯一 prev 被跨场景拦：cur 不可用，继续选下一个 cur
                }
                long gap = _memcTexCaptMs[cur] - _memcTexCaptMs[prev];
                if (gap <= 0 || gap > InterpPairMaxGapMs) break; // 跨空档不插（探针/跳采后首对是鬼影）：cur 不可用
                bestScore = _memcCapScore[cur]; // 运动优先：登记当前最优，继续扫更高分 cur
                bestPrev = prev; bestCur = cur;
                break; // 该 cur 合格：登记后继续扫
            }
        }
        if (bestCur < 0) return;
        int prevTex = _memcCapTex[bestPrev], curTex = _memcCapTex[bestCur];
        _memcPass.BindCapture(flight, prevTex, curTex, DrawQuad); // vc107：按飞登记捕获纹理（Warp 采样账，供体口径）
        bool prevPyramidValid = _memcCapSeq[bestPrev] == _memcLastMeCurSeq;
        if (_memcPass.SubmitMe(prevTex, curTex, _fxW, _fxH, flight, prevPyramidValid))
        {
            _memcMePending[flight] = true;
            _memcMePrevSlot[flight] = bestPrev;
            _memcMeCurSlot[flight] = bestCur;
            _memcMeSubmitMs[flight] = Environment.TickCount64; // vc122：墙钟 EMA 起点必败闸用
            _memcLastMeCurSeq = _memcCapSeq[bestCur];
            _diagSubmitCount++; // vc73 诊断账
            _ = QuotaSubmitCount; // 触发窗翻转（跨秒沿清配额）
            _quotaSubmitCount++; // 纠偏刀C：本秒送算计数（配额判据+秒账在班读数）
        }
    }

    /// <summary>贴屏（渲染线程，每拍调）：账本读位起，到期插帧条目先贴（一拍一帧）。
    /// vc113 账本直读：贴屏队拆除，条目按内容序混排在统一账本，读位即出画位——队满闸与逐帧批深等待
    /// 随队拆除（vc112 结构性锁死病根），池槽随贴出周转。保留闸：等账兜底（核验账未回先等 2 拍，
    /// 超限弃插交真帧）、超车兜底（宁迟勿倒）、gateBad 沿弃（宁缺勿花）。产出账与 RIFE 腿同口径
    /// （InterpOn/5 秒滑窗实测产出帧率）。首三次落实际贴屏延迟校准账（水位估计偏差真机可见）。</summary>
    private void PasteLedgerDue() => _ledger.PasteDue(Environment.TickCount64, _memcLagActive, _memcLagMs); // 沙箱仿真批：逻辑本体在 AuraMemcLedger.PasteDue，行为逐字平移

    /// <summary>插帧贴出成功沿（产出账，原 PasteLedgerDue 内联段平移）：InterpOn/滑窗/首三次贴屏校准账。</summary>
    private void OnInterpPastedAccounting(long nowMs, long contentMs, long lagMs)
    {
        // 产出账（与 UploadInterpOutput 同口径）：合成成功贴屏=插帧链有产出
        InterpOn = true;
        InterpLastPasteMs = nowMs;
        if (_interpFpsWinStartMs == 0) _interpFpsWinStartMs = nowMs;
        _interpFpsWinCount++;
        // 首帧校准账：实际贴屏延迟（now−贴屏位），水位估计偏差真机台账可见
        if (_memcPasteCalLogged < 3)
        {
            _memcPasteCalLogged++;
            AuraLog.Sink?.Invoke($"[Aura] MEMC 贴屏校准（{_memcPasteCalLogged}/3）：实际延迟 {nowMs - (contentMs + lagMs)}ms（水位 {AuraVideoEngine.BufferLevelMs}ms）");
        }
    }

    /// <summary>vc113 账本直读：读位起最旧到期真帧条目下标（-1=无）。条目按内容序，真帧出画序=内容序
    ///（原环全扫选最旧到期帧口径平移到账本；真帧纹理仍从环直出，零拷贝）。</summary>
    private int LedgerDueReal() => _ledger.DueRealIndex(Environment.TickCount64, _memcLagMs); // 沙箱仿真批：逻辑本体在 AuraMemcLedger.DueRealIndex

    /// <summary>vc113 账本直读：真帧条目出画沿消费——环槽标已出、内容时刻跟走、真帧入内容秒账、
    /// 读位直推；读位前方被跳过的到期插帧条目（等账中/未贴出）内容已落后本真帧=宁迟勿倒沿弃，池槽归还。</summary>
    private void LedgerConsumeReal(int idx) => _ledger.ConsumeReal(idx); // 沙箱仿真批：逻辑本体在 AuraMemcLedger.ConsumeReal

    /// <summary>vc123 链关/换台清沿（老板 19:48 令「账平」）：账本读位后方未出画真帧条目不再走账本出画腿
    /// （直出接管或整链清账），逐条弃账归吞帧——喂过帧必须有去向（真帧出画/吞帧/仍在途），守恒才平。
    /// 原实现条目残留：换台沿 FreeMemcResources 直接 _ledgerCount=0 丢账（喂帧无去向=在途正虚高），
    /// 链关沿条目残留被直出沿按 PTS 再记一遍真帧=一帧两账（在途负病根）。
    /// PTS 去重锚跟到最新弃账条目（OES 正显示的就是它），防直出沿同帧双记；插帧条目池槽归还。</summary>
    private void DrainLedgerStranded()
    {
        long newestPts = 0;
        for (int i = _ledger.ReadIdx; i < _ledger.Count; i++)
        {
            if (_ledger.DoneFlags[i]) continue;
            _ledger.DoneFlags[i] = true;
            if (_ledger.IsRealFlags[i])
            {
                _secOverwriteSkip++; // 弃真帧归吞帧明细（与覆写同性质：真帧未出画被弃）
                int slot = _ledger.Slots[i];
                if (slot >= 0 && slot < _memcCapDrawn.Length)
                {
                    _memcCapDrawn[slot] = true; // 槽标已出：防覆写沿再记一遍吞帧
                    if (_memcCapPtsNs[slot] > newestPts) newestPts = _memcCapPtsNs[slot];
                }
            }
            else FreeMemcPool(_ledger.Slots[i]); // 插帧条目：池槽归还（核验在飞账不动，孤儿收账沿自清）
        }
        if (newestPts > 0) _lastCountedRealPts = newestPts; // 直出去重锚跟到最新弃账帧（同帧不双记）
        _ledger.Reset();
    }

    /// <summary>vc113 账本读位推进：只跨已出画条目；读位走到尾=整本清空，过半=压缩（搬平摊还插入扫描成本）。</summary>
    private void LedgerAdvance() => _ledger.Advance(); // 沙箱仿真批：逻辑本体在 AuraMemcLedger.Advance

    /// <summary>vc113 账本压缩：读位前已出画条目搬走，未出画条目前移（渲染线程私有，无并发）。</summary>
    private void LedgerCompact() => _ledger.Compact(); // 沙箱仿真批：逻辑本体在 AuraMemcLedger.Compact

    /// <summary>vc113 出料账本插入（渲染线程）：条目按内容时刻升序混排（真帧环槽/插帧池槽），
    /// 出画序恒等于内容序（vc83 严格按序口径平移到账本）。索引非帧，零新增显存。
    /// 插帧条目迟到（读位已过内容位）不入账交真帧（宁迟勿倒）；账本满载先压缩，仍满=读位停走异常，
    /// 插帧条目弃（宁缺勿花）、真帧条目弃并记账（环槽走覆写兜底）。</summary>
    private bool LedgerInsert(int slot, long contentMs, bool isReal) => _ledger.Insert(slot, contentMs, isReal); // 沙箱仿真批：逻辑本体在 AuraMemcLedger.Insert

    /// <summary>vc112 刀二：产出率窗口关闭+塌档检测（渲染线程，MEMC 泵每拍调，墙钟驱动）。
    /// 原实现窗口只在贴出成功分支内关闭（vc83 立账口径），贴出=0 时窗口永不关闭=塌档行永不亮——
    /// vc111 真机实锤：插帧归零但台账只见选路闸「杀了多少」，质量闸「谁杀的」与产出缺口全部静默。
    /// 改墙钟关窗后：贴出=0 的窗口照常结算（产出=0 照常亮塌档行），沿触发口径不变（vc90 老板令）。</summary>
    private void CheckMemcCollapseWindow()
    {
        long nowMs = Environment.TickCount64;
        if (_interpFpsWinStartMs == 0)
        {
            if (InterpLastPasteMs == 0) return; // 从未有产出：窗口随首贴或首结算立
            _interpFpsWinStartMs = nowMs;       // 有过产出后窗口被清（换源）：墙钟重立
            return;
        }
        if (nowMs - _interpFpsWinStartMs < 5000) return;
        InterpOutFps = _interpFpsWinCount * 1000f / (nowMs - _interpFpsWinStartMs);
        // vc83 稳帧检测（老板令「保证每一秒的帧率稳定在45左右」）：产出低于目标（刷新率−源帧率）八成
        // =塌档，亮账带缺口——真机台账直接见稳不稳、缺多少，定因有据。
        double srcNsStable = Volatile.Read(ref _srcFrameNs);
        float refreshStable = AuraVideoEngine.DisplayRefresh;
        bool collapsed = false;
        if (srcNsStable > 0 && refreshStable > 0)
        {
            float targetFps = refreshStable - (float)(1e9 / srcNsStable);
            if (targetFps > 1f && InterpOutFps < targetFps * 0.8f)
            {
                collapsed = true;
                // vc90 老板令「几秒一次的日志去掉」：塌档行改沿触发——进塌档亮一次全量账，
                // 持续塌档不再每窗刷屏；出塌档复旗，再进再亮。台账定因能力不减。
                if (!_collapseLogged)
                {
                    _collapseLogged = true;
                    // vc85：塌档行带全链计数+ME 墙钟 P50/P95——一行定缺口在哪一段（提交/收账/贴出/场景跳/静态跳/跨场景跳/超车跳）；
                    // vc112 刀二：补质量闸四读数（SAD弃/整帧弃/等账弃/入队败），塌档行一行定死因；
                    // vc113 刀一：拆两行短账（同静默闸账口径），行行都在电视屏宽内。
                    var (p50, p95) = MeWallP50P95();
                    AuraLog.Sink?.Invoke($"[Aura] MEMC 产出塌档：{InterpOutFps:F1}FPS（目标 {targetFps:F1}，缺口 {targetFps - InterpOutFps:F1}）——" +
                        $"提交{_diagSubmitCount}/收账{_diagCompleteCount}/贴出{_diagPasteCount}/" +
                        $"场景跳{_diagSceneSkip}/静态跳{_diagStaticSkip}/跨场景跳{_diagCrossSkip}/超车跳{_diagOvertakeSkip}");
                    AuraLog.Sink?.Invoke($"[Aura] MEMC 塌档质量账：SAD弃{_diagSadSkip}/整帧弃{_diagFrameSkip}/等账弃{_diagHoldSkip}/" +
                        $"入队败{_diagEnqueueFail}/账本满{_diagLedgerFull}，ME墙钟P50 {p50:F0}ms P95 {p95:F0}ms");
                }
            }
        }
        if (!collapsed) _collapseLogged = false;
        _interpFpsWinStartMs = nowMs;
        _interpFpsWinCount = 0;
    }

    private int AllocMemcPool()
    {
        for (int i = 0; i < MemcPoolSlots; i++)
            if (!_memcPoolUsed[i])
            {
                _memcPoolUsed[i] = true;
                return i;
            }
        return -1;
    }

    private void FreeMemcPool(int idx)
    {
        if (idx >= 0 && idx < MemcPoolSlots) _memcPoolUsed[idx] = false;
    }

    /// <summary>vc86 刀3：闸账分类别预算——每类独立首三次亮账，互不挤占（vc85 真机实锤：全局 3 条被
    /// 超车消息吃光=诊断黑窗；有罪推论批仅超车判据在用，塌档行沿触发另走 _collapseLogged）。</summary>
    private void LogGateOnce(string category, string msg)
    {
        _gateLogBudget.TryGetValue(category, out int n);
        if (n < 3)
        {
            _gateLogBudget[category] = n + 1;
            AuraLog.Sink?.Invoke($"[Aura] MEMC 调度账[{category}]（{n + 1}/3）：{msg}");
        }
    }

    /// <summary>MEMC 资源退场（渲染线程，幂等）：捕获环/合成池 GL 对象删净，通道与调度账清（换源/关链走同一路径）。</summary>
    private void FreeMemcResources()
    {
        try
        {
            for (int i = 0; i < MemcRingSlots; i++)
                if (_memcCapTex[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _memcCapTex[i] }, 0); _memcCapTex[i] = 0; }
            for (int i = 0; i < MemcPoolSlots; i++)
            {
                if (_memcPoolTex[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _memcPoolTex[i] }, 0); _memcPoolTex[i] = 0; }
                _memcPoolUsed[i] = false;
            }
            for (int i = 0; i < MemcRingSlots; i++)
                if (_memcCapSlotFbo[i] != 0) { GLES20.GlDeleteFramebuffers(1, new int[] { _memcCapSlotFbo[i] }, 0); _memcCapSlotFbo[i] = 0; }
            for (int i = 0; i < MemcRingSlots; i++)
            {
                _memcCapSeq[i] = 0;
                _memcTexCaptMs[i] = 0;
                _memcCapPtsNs[i] = 0;
                _memcCapDrawn[i] = false;
                _memcCapScore[i] = 0;
            }
            _ledgerCount = 0; _ledgerReadIdx = 0; _ledgerWatermark = 0; // vc113：账本随资源清（换台清账：条目索引非帧，池槽已全部释放）
            _memcCapSeqCounter = 0;
            _memcLagActive = false; // vc75：换源复位滞后账，新源重新热身（环填满前源帧直出，防环空冻屏）
            _memcLagMs = 0; // vc83：批深随换源归零，激活沿重新渐升
            _diagWinStartMs = 0; _diagSubmitCount = 0; _diagCompleteCount = 0; _diagPasteCount = 0; _diagLastPasteDelayMs = -1; // vc73 诊断账随资源清
            _diagOvertakeSkip = 0; _diagWallCount = 0; // vc78 账随资源清
            _memcCarry = 0; _lastDisplayedContentMs = 0; _memcWarpFailStreak = 0; // vc79 秒批账随资源清（vc107 改 Warp 连败账口径）
            // vc107 核验链账随资源清（核验上下文/等账/SAD 闸自校准/孤儿环全重建）
            for (int i = 0; i < MemcPoolSlots; i++)
            {
                _verifyHandle[i] = -1; _verifyPrevSlot[i] = -1; _verifyCurSlot[i] = -1;
                _verifyAlpha[i] = 0; _verifyFlight[i] = -1; _verifyGen[i] = 0; _verifyBeats[i] = 0;
                _gateBad[i] = false;
            }
            _verifyGenCounter = 0; _verifyOrphanCount = 0;
            for (int f = 0; f < AuraMemcPass.Flights; f++) { _acctPending[f] = false; _acctBeats[f] = 0; }
            _pasteHoldBeats = 0;
            _memcSadEma = 0; _memcSadRelaxed = false; _memcSadConsecSkip = 0; _memcSadOkStreak = 0;
            if (_memcOutFbo != 0) { GLES20.GlDeleteFramebuffers(1, new int[] { _memcOutFbo }, 0); _memcOutFbo = 0; } // 合成输出 FBO 随资源清
            _diagBadBlocks = 0; _diagTrailBlocks = 0; _diagOverBlocks = 0; _diagGhostBlocks = 0; _diagFixBlocks = 0; _diagHoldSkip = 0; _diagFrameSkip = 0; _diagSadSkip = 0; // vc107 核验账随资源清
            _diagSceneSkip = 0; _memcSceneSkipSeq = 0; // vc82 场景跳过账随资源清
            _diagStaticSkip = 0; _memcStaticSkipSeq = 0; // vc82 静态跳过账随资源清
            _diagCrossSkip = 0; _memcCrossSkipSeq = 0; // vc83 跨场景跳过账随资源清
            _diagLedgerFull = 0; _ledgerWatermark = 0; _diagBurstCount = 0; _diagSettleSkip = 0; _memcSettleSkipSeq = 0; // vc118 刀2/vc113：静默闸账随资源清
            _pendingScoreSlot = -1; // vc112 刀三：待补槽随资源清（环已清，旧分不回写）
            _memcShortfall = 0; // vc83 稳帧缺口账随资源清
            _allocSec = 0; _allocLayer2Min = -1f; _layer2Debt = 0; _allocExtraSide = 0; // vc83 两层分配账随资源清
            _memcLastMeCurSeq = 0;
            for (int f = 0; f < AuraMemcPass.Flights; f++) _memcMePrevSlot[f] = _memcMeCurSlot[f] = -1; // vc85 按飞清
            _contentSecIndex = -1; ContentSecFrames = 0; ContentSecStampMs = 0; // vc93 刀二：内容秒账随资源清
            _secRealCount = 0; _secCapSkip = 0; _secOverwriteSkip = 0; // vc95 诊断：秒账拆分计数随资源清
            _chainSettleSec = 0; _settleSeq = 0; // vc96 刀1：整链结算秒界与配对资格线随资源清
        }
        catch { /* GL 上下文已失等边界：随进程回收 */ }
        _memcPass.Reset();
        for (int f = 0; f < AuraMemcPass.Flights; f++) _memcMePending[f] = false; // vc85 按飞清
        _memcCapW = _memcCapH = 0;
    }

    /// <summary>RIFE 推理工作线程（vc54 无损写法：变化分/决策/取单全在本线程，渲染线程只管出画）：
    /// 只看环内最新帧对（零拷贝直读，未消费槽受拒写铁律保护）→SAD 达标且政策放行才转格式并消费
    /// →推理（timestep=0.5 中点帧）→CHW 转 RGBA8→产出双缓冲交接渲染线程贴图。任何失败只丢本单，链不关
    /// （桥接缺失除外：首单探测失败落账关链，方案稿 08 节降级矩阵）。</summary>
    private void RifeWorkerLoop()
    {
        while (!_rifeQuit)
        {
            _rifePulse.WaitOne(200);
            if (_rifeQuit) break;
            EnsureInterpPolicy();
            var policy = _interpPolicy;
            if (policy is null) continue;
            if (UseMemcBackend) continue; // vc108：腿已降级 MEMC，本线程停工（环不再进帧，存量对不插）
            // vc87 首单账（vc86 静默跳过教训＋老板令 2026-12-26）：首单实测到账前每 5s 报一次卡点，
            // 环写入/消费、最新帧对间隔、变化分、水位全量落账；首单跑起来（EMA>0）即停，不刷屏
            if (policy.EmaJobMs <= 0 && Environment.TickCount64 - _firstJobAccountMs >= 5000)
            {
                _firstJobAccountMs = Environment.TickCount64;
                var (accPrev, accCur) = _interpRing.TryPeekInterpPair();
                long accGap = accPrev >= 0 ? _ringCaptMs[accCur] - _ringCaptMs[accPrev] : -1;
                AuraLog.Sink?.Invoke($"[Aura] 插帧首单未跑：环写{_interpRing.WrittenCount}/消费{_interpRing.ConsumedCount}，" +
                    $"帧对间隔{accGap}ms（上限{InterpPairMaxGapMs}），变化分{_changeScore:F4}，水位{AuraVideoEngine.BufferLevelMs}ms");
                // vc108 跑不动降级（2026-12-30 老板令「能接上不代表能正常跑 不能正常就应该降级」）：
                // 在班超时仍无一单成交（刷新率封顶允许插才计，不冤枉腿）=接得上跑不动，降 MEMC 腿记因
                if (_rifeLegOnMs == 0) _rifeLegOnMs = Environment.TickCount64;
                else if (Environment.TickCount64 - _rifeLegOnMs >= FirstJobDegradeMs && policy.PerSecondCap != 0)
                    DegradeRifeLegToMemc($"在班 {FirstJobDegradeMs / 1000}s 无一单成交（环写{_interpRing.WrittenCount}，水位{AuraVideoEngine.BufferLevelMs}ms）");
            }
            // vc106 刀一·流水线收口 → vc119 双飞：按提交序收最老在途单（两发推理在途重叠，
            // 收最老单的等待期另一发照跑；产出严格按对序，绝不倒序）。收账在取对判据之前：
            // 拒投/跨空档只影响本对，在途产出照交不拖。
            int oldestF = OldestPendingFlight();
            if (oldestF >= 0)
            {
                try { FlushAnvilPending(oldestF, policy); }
                catch (Exception ex)
                {
                    _anvilPendingF[oldestF] = false;
                    AuraLog.Sink?.Invoke($"[Aura] ANVIL 收账异常本单跳过：{ex.Message}");
                }
            }
            var (prevSlot, curSlot) = _interpRing.TryPeekInterpPair(); // 只看不取（零拷贝直读）
            if (prevSlot < 0) continue;
            int w = _fxW, h = _fxH;
            IntPtr prev = _ringBufs![prevSlot], cur = _ringBufs[curSlot];
            long seq = _interpRing.WrittenCount;
            // 三刀之一（2026-12-23 老板令「全部落码」）：判活用 16×16 小图变化分（渲染线程逐帧现成，
            // 1KB 读回≈0 开销，与全帧 SAD 同 0-1 口径）——全帧 SAD 整个砍掉（弱机实锤：被饿时 133ms/遍）。
            // 跨空档帧对不插：探针/静止段跳采后首对的两帧隔了远超一帧周期，插出来是鬼影——消费跳过
            long pairGapMs = _ringCaptMs[curSlot] - _ringCaptMs[prevSlot];
            if (pairGapMs < 0 || pairGapMs > InterpPairMaxGapMs)
            {
                _interpRing.TryGetInterpPair(); // 消费账照记（覆盖前豁免达成）
                continue;
            }
            Volatile.Write(ref _fxBusy, 1); // 忙账复用（看门狗放宽判据，口径同加工轨）
            Volatile.Write(ref _rifeInFlightSince, Environment.TickCount64); // 在飞起点（渲染线程超时塌档判据）
            long jobStartMs = Environment.TickCount64; // 单帧实测起点（取单到产出，含转换+推理全活）
            try
            {
                float score = _ringScore[curSlot];
                // 优先图（老板 2026-12-30 令「优先图是优先不是限制，静止对余量够就照插」）：
                // 静止判据降为排序参考——静止对不再硬跳，投放交给下方 ShouldInterp 唯一封顶
                // （刷新率−源帧率），封顶满才交真帧；不可靠对（遮挡/切变）维持宁缺毋滥硬跳（质量闸既定）。
                if (score > AuraPriorityMap.UnreliableThreshold)
                {
                    lock (_stationGate) { _stationAccount?.MarkUnreliableSkip(); }
                    _interpRing.TryGetInterpPair(); // 消费账照记，真帧照出
                    continue;
                }
                bool isStaticPair = score < AuraPriorityMap.StaticThreshold;
                if (!policy.ShouldInterp(Environment.TickCount64, AuraVideoEngine.BufferLevelMs, score))
                {
                    if (isStaticPair)
                    {
                        lock (_stationGate) { _stationAccount?.MarkStaticSkip(); } // 余量不够才交真帧，静止账照记
                    }
                    _interpRing.TryGetInterpPair(); // 拒投=明确跳过（消费账照记，覆盖前豁免达成）
                    continue;
                }
                int np = w * h;
                // 后端选路（ANVIL 线落码 2026-12-25）：ANVIL（NPU）优先，探测/建会话失败回退 RIFE（GPU），
                // 会话内不回升
                if (!_anvilTried)
                {
                    _anvilTried = true;
                    for (int f = 0; f < AnvilBaseFlights; f++) _anvilHandles[f] = AuraAnvilInterop.TryCreate(w, h); // 基线双飞先建，余量自适应加飞（vc121 老板令）
                    _anvilFlightCount = _anvilHandles.Count(h => h != IntPtr.Zero);
                    _anvilOff = _anvilFlightCount == 0;
                    if (_anvilOff)
                        AuraLog.Sink?.Invoke("[Aura] ANVIL 不可用，插帧回退 RIFE（播放链零影响）");
                    else if (_anvilFlightCount == 1)
                        AuraLog.Sink?.Invoke("[Aura] ANVIL 双会话第二发建失败，降单发在班（播放链零影响）");
                    else
                        AuraLog.Sink?.Invoke($"[Aura] ANVIL {_anvilFlightCount} 会话在班（双飞基线，缺口自适应加飞至上限 {AnvilFlights}）");
                }
                // 轮次翻倍插帧（2026-12-30 老板令「一轮涨一倍 25-50-100-120，多出来的用排序最高的去插，
                // 每轮变化分重新计算排序以新基数为基」）：整轮名额管够照插（合成时刻=轮次中点表，步步异位），
                // 末轮名额不足由变化分均值门槛近似排序发放（流式因果：动得凶先拿，静止段沉底不插）；
                // 构造上每秒总额 ≤刷新率−源帧率，ShouldInterp 逐帧核销兜底正常永不触发。
                double beatFrameNs = Volatile.Read(ref _srcFrameNs);
                float beatRefresh = AuraVideoEngine.DisplayRefresh;
                int maxFull = policy.MaxFullRounds;
                int nIns;
                float[] steps;
                if (maxFull >= 0)
                {
                    nIns = (1 << maxFull) - 1;
                    steps = maxFull switch
                    {
                        0 => Array.Empty<float>(),
                        1 => InterpStepR1,
                        2 => InterpStepR2,
                        3 => InterpStepR3,
                        _ => BuildRoundSteps(maxFull),
                    };
                    if (policy.TryGrantPartial(Environment.TickCount64, score))
                    {
                        // 末轮中点落位：整轮翻满后下一级的半区中点，变化分走向定半区（cur>prev=后动取+）
                        float extraT = maxFull == 0
                            ? 0.5f
                            : 0.5f + (score > _ringScore[prevSlot] ? 1f : -1f) / (1 << (maxFull + 1));
                        float[] withExtra = new float[nIns + 1];
                        Array.Copy(steps, withExtra, nIns);
                        withExtra[nIns] = extraT;
                        steps = withExtra;
                        nIns++;
                    }
                }
                else
                {
                    // 刷新率未知=不封顶：旧拍比零头账（carry）口径原样（vc100/vc103 既定）
                    nIns = 1;
                    if (beatFrameNs > 0 && beatRefresh > 0)
                    {
                        double beatRatio = beatRefresh / (1e9 / beatFrameNs);
                        if (beatRatio >= 1.0 && beatRatio <= 6.0) // 闸门 ≤6 只防幻灯片源跑出荒唐拍比
                        {
                            _interpCarry += beatRatio - 1.0;
                            nIns = (int)_interpCarry;
                            _interpCarry -= nIns;
                        }
                    }
                    if (nIns == 2)
                        steps = (_allocExtraSide++ & 1) == 0 ? InterpStepT2A : InterpStepT2B;
                    else if (nIns <= 3)
                        steps = nIns switch { 1 => InterpStepT1, _ => InterpStepT3 };
                    else
                    {
                        steps = new float[nIns];
                        for (int i = 0; i < nIns; i++) steps[i] = (i + 1) / (float)(nIns + 1);
                    }
                }
                if (!_anvilOff)
                {
                    // vc106 刀一·ANVIL 流水线路径 → vc119 双飞：本对转换入本飞缓冲 → 提交本飞推理
                    //（桥内线程跑，另一发在途推理照跑）→ 下轮循环顶部按序收账。vc103 同对免重算口径不变：
                    // 收账后步 0 产出，余步同缓冲重贴（刀二免重传）。
                    if (_anvilInBuf[_anvilFlight] == null || _anvilInBuf[_anvilFlight].Length < 2 || _anvilInBuf[_anvilFlight][0] == null || _anvilInBuf[_anvilFlight][0].Length != np * 3)
                    {
                        for (int bf = 0; bf < _anvilFlightCount; bf++)
                            if (_anvilInBuf[bf] == null || _anvilInBuf[bf].Length < 2 || _anvilInBuf[bf][0] == null || _anvilInBuf[bf][0].Length != np * 3)
                                _anvilInBuf[bf] = new[] { new float[np * 3], new float[np * 3] }; // 按飞双缓冲懒分配（vc121 自适应飞）
                    }
                    if (_rifeOutF.Length != np * 3) _rifeOutF = new float[np * 3];
                    int f = _anvilFlight;
                    if (_anvilPendingF[f]) { try { FlushAnvilPending(f, policy); } catch { _anvilPendingF[f] = false; } } // 防御：目标飞在途先收（正常轮换不会命中）
                    var b0 = _anvilInBuf[f][0];
                    var b1 = _anvilInBuf[f][1];
                    RgbaToChw(prev, b0, w, h);
                    RgbaToChw(cur, b1, w, h);
                    _interpRing.TryGetInterpPair(); // 转换完成再消费（直读期槽位受拒写铁律保护）
                    if (AuraAnvilInterop.Submit(_anvilHandles[f], b0, b1, w, h))
                    {
                        _pendWF[f] = w; _pendHF[f] = h; _pendSeqF[f] = seq;
                        _pendScoreF[f] = score; _pendNInsF[f] = nIns; _pendStepsF[f] = steps;
                        _pendNoF[f] = ++_anvilSubmitNo;
                        _anvilPendingF[f] = true;
                        _anvilFlight = (_anvilFlight + 1) % _anvilFlightCount; // 下一发换飞（双飞在途重叠）
                    }
                    else
                    {
                        // vc53 同款口径：失败回灌耗时（预算塌档）+ 首三次落账定病根；连败回退 RIFE
                        double failMs = Environment.TickCount64 - jobStartMs;
                        _interpPolicy?.ReportJobMs(failMs);
                        if (_anvilFailLogged < 3)
                        {
                            _anvilFailLogged++;
                            AuraLog.Sink?.Invoke($"[Aura] ANVIL 提交失败：耗时 {failMs:F0}ms（第 {_anvilFailLogged} 次落账，native 拒收）");
                        }
                        if (_anvilFailLogged >= 3)
                        {
                            _anvilOff = true;
                            for (int df = 0; df < AnvilFlights; df++) AuraAnvilInterop.Destroy(_anvilHandles[df]);
                            for (int df = 0; df < AnvilFlights; df++) _anvilHandles[df] = IntPtr.Zero;
                            AuraLog.Sink?.Invoke("[Aura] ANVIL 连续失败，插帧回退 RIFE（播放链零影响）");
                        }
                    }
                }
                else
                {
                    // RIFE 同步路径（步步异位真插值，流水线不适用）：转换+逐步推理+交接，原口径不变
                    if (_rifeIn0.Length != np * 3)
                    {
                        _rifeIn0 = new float[np * 3]; _rifeIn1 = new float[np * 3]; _rifeOutF = new float[np * 3];
                    }
                    RgbaToChw(prev, _rifeIn0, w, h);
                    RgbaToChw(cur, _rifeIn1, w, h);
                    _interpRing.TryGetInterpPair(); // 转换完成再消费（直读期槽位受拒写铁律保护）
                    for (int stepIdx = 0; stepIdx < nIns; stepIdx++)
                    {
                        float stepT = steps[stepIdx];
                        jobStartMs = Environment.TickCount64; // 每帧各记各账（EMA 口径=单帧实测）
                        if (!policy.ShouldInterp(Environment.TickCount64, AuraVideoEngine.BufferLevelMs, score))
                            break; // 刷新率封顶账：本秒补帧数到顶，余帧下秒再插
                        if (_rifeHandle == IntPtr.Zero) _rifeHandle = AuraRifeInterop.TryCreate(0);
                        if (_rifeHandle == IntPtr.Zero)
                        {
                            // 腿级降级（2026-12-30 老板令「支持什么就用什么」）：RIFE 会话建不起来（桥接/模型/Vulkan）
                            // 只关 RIFE 腿，MEMC GLES 腿照走；两腿全挂才关链（日志列清试过什么挂在哪）
                            if (AuraMemcPass.Gles31ComputeAvailable)
                            {
                                if (_legFallback != 2)
                                {
                                    _legFallback = 2;
                                    LogOnceInWindow(ref _legFallbackLogged, "[Aura] RIFE 会话创建失败（桥接/模型/Vulkan），降 MEMC GLES 腿（播放链零影响）");
                                }
                            }
                            else if (!_interpChainOff)
                            {
                                _interpChainOff = true;
                                if (!_interpChainOffLogged) { _interpChainOffLogged = true; AuraLog.Sink?.Invoke("[Aura] 插帧腿全挂关链：RIFE 会话创建失败 + 上下文非 ES 3.1+（试过：RIFE 桥、MEMC GLES31 计算），回直出"); }
                            }
                            break;
                        }
                        // 审核黄5 2026-12-24：原此处还有一道同款分配检查——w/h 本轮未变，纯冗余，删（同效取简）
                        if (!AuraRifeInterop.Process(_rifeHandle, _rifeIn0, _rifeIn1, w, h, stepT, _rifeOutF))
                        {
                            // vc53 修复（真机盲区）：推理失败原来静默 continue，零帧算完却查无实据——
                            // 快速失败也要回灌耗时（预算塌档）+ 首三次落账定病根（之后静音，不刷屏）
                            double failMs = Environment.TickCount64 - jobStartMs;
                            _interpPolicy?.ReportJobMs(failMs);
                            if (_rifeFailLogged < 3)
                            {
                                _rifeFailLogged++;
                                AuraLog.Sink?.Invoke($"[Aura] RIFE 推理失败：耗时 {failMs:F0}ms（第 {_rifeFailLogged} 次落账，native 拒算）");
                            }
                            break;
                        }
                        // 产出双缓冲取空位（背压：双缓冲全占=呈现端没跟上，丢本单产出）
                        IntPtr outBuf;
                        lock (_rifeLock)
                        {
                            if (_rifeOutBufAFree) { outBuf = _rifeOutBufA; _rifeOutBufAFree = false; }
                            else if (_rifeOutBufBFree) { outBuf = _rifeOutBufB; _rifeOutBufBFree = false; }
                            else break;
                        }
                        ChwToRgba(_rifeOutF, outBuf, w, h);
                        // 实测算力回灌（vc87 起仅供落账与关链判据，不再驱动预算）
                        double jobMs = Environment.TickCount64 - jobStartMs;
                        _interpPolicy?.ReportJobMs(jobMs);
                        _rifeLegOnMs = 0; // vc108：首单成交，跑不动计时清零
                        lock (_stationGate) { _stationAccount?.AddInterp(jobMs, true); } // 站结算账：实插一帧入账
                        // 算力不足关链（vc54 先探后开收口）：单帧实测超 3s=插不动，整链关闭不再白耗
                        var policyAfter = _interpPolicy;
                        if (policyAfter is not null && policyAfter.ShouldAutoClose && !_interpChainOff)
                        {
                            _interpChainOff = true;
                            if (!_interpChainOffLogged)
                            {
                                _interpChainOffLogged = true;
                                AuraLog.Sink?.Invoke($"[Aura] 批插帧算力不足整链关闭（{policyAfter.AutoCloseReason}，插不动不白耗）");
                            }
                            break;
                        }
                        // vc87 老板令「全面解除插帧数限制」：预算档撤除，首单落地一次性落账（EMA 读数照记）
                        if (_interpBudgetLogged != 0)
                        {
                            _interpBudgetLogged = 0;
                            AuraLog.Sink?.Invoke($"[Aura] 插帧不限档（插帧数限制全面解除）：首单实测 {jobMs:F0}ms，水位够就插");
                        }
                        lock (_rifeLock)
                        {
                            while (_rifeWorkHasOut && !_rifeQuit) Monitor.Wait(_rifeLock, 100);
                            if (!_rifeQuit)
                            {
                                _rifeWorkOut = outBuf; _rifeWorkOutW = w; _rifeWorkOutH = h; _rifeWorkSeq = seq;
                                _rifeWorkPairId = ++_interpContentId; // vc106 刀二：每帧新内容新账
                                _rifeWorkHasOut = true;
                                Monitor.Pulse(_rifeLock);
                            }
                            else
                            {
                                if (outBuf == _rifeOutBufA) _rifeOutBufAFree = true; else _rifeOutBufBFree = true;
                            }
                        }
                    } // vc100 步长循环收口
                }
            }
            catch (Exception ex)
            {
                AuraLog.Sink?.Invoke($"[Aura] RIFE 工作线程异常本单跳过：{ex.Message}");
            }
            finally
            {
                Volatile.Write(ref _rifeInFlightSince, 0); // 在飞归零（vc53：正常/异常收单都清）
                Volatile.Write(ref _fxBusy, 0);
                Volatile.Write(ref _lastHeartbeatMs, Environment.TickCount64); // 推理返回即补拍心跳（口径同加工轨）
            }
        }
    }

    /// <summary>vc119 双飞收账判据：取最老在途飞（_pendNoF 最小者）。
    /// 无在途返回 -1。产出严格按提交序，绝不倒序（防倒放硬令）。</summary>
    private int OldestPendingFlight()
    {
        int oldest = -1;
        for (int f = 0; f < AnvilFlights; f++)
        {
            if (!_anvilPendingF[f]) continue;
            if (oldest < 0 || _pendNoF[f] < _pendNoF[oldest]) oldest = f;
        }
        return oldest;
    }

    /// <summary>vc106 刀一·ANVIL 在途收账 → vc119 按飞收账（工作线程循环顶部按提交序调）：
    /// 等该飞桥内推理完成并合成，然后走 vc103 步循环（步 0 算账产出，余步同缓冲重贴）。
    /// 失败口径同旧 Process 失败（回灌+首三次落账+连败回退）。</summary>
    private void FlushAnvilPending(int f, AuraBatchInterpPolicy policy)
    {
        _anvilPendingF[f] = false; // 先清账：失败也不重入（本单产出放弃）
        if (_anvilOff || _anvilHandles[f] == IntPtr.Zero) return;
        int w = _pendWF[f], h = _pendHF[f];
        int np = w * h;
        if (_rifeOutF.Length != np * 3) return; // 换源尺寸变了：在途账作废（防御）
        var b0 = _anvilInBuf[f] != null && _anvilInBuf[f].Length >= 2 ? _anvilInBuf[f][0] : null;
        var b1 = _anvilInBuf[f] != null && _anvilInBuf[f].Length >= 2 ? _anvilInBuf[f][1] : null;
        if (b0 == null || b1 == null || b0.Length != np * 3) return; // 缓冲未就绪：在途账作废（防御）
        long flushStartMs = Environment.TickCount64; // 收账实测起点（含推理等待+合成+转换）
        if (!AuraAnvilInterop.Complete(_anvilHandles[f], b0, b1, w, h, _rifeOutF))
        {
            // vc53 同款口径：失败回灌耗时（预算塌档）+ 首三次落账定病根；连败回退 RIFE
            double failMs = Environment.TickCount64 - flushStartMs;
            _interpPolicy?.ReportJobMs(failMs);
            if (_anvilFailLogged < 3)
            {
                _anvilFailLogged++;
                AuraLog.Sink?.Invoke($"[Aura] ANVIL 推理失败：耗时 {failMs:F0}ms（第 {_anvilFailLogged} 次落账，native 拒算）");
            }
            if (_anvilFailLogged >= 3)
            {
                _anvilOff = true;
                for (int df = 0; df < AnvilFlights; df++) AuraAnvilInterop.Destroy(_anvilHandles[df]);
                for (int df = 0; df < AnvilFlights; df++) _anvilHandles[df] = IntPtr.Zero;
                AuraLog.Sink?.Invoke("[Aura] ANVIL 连续失败，插帧回退 RIFE（播放链零影响）");
            }
            return;
        }
        _interpContentId++; // 新推理新内容（复用步同账，渲染线程免重传）
        long pairId = _interpContentId;
        // vc103 同对免重算（老板令「继续提」）：ANVIL 桥不理会 stepT（中点模型），
        // 同对多步产出逐位相同——步 0 算账入 _rifeOutF，余步免打包免推理免转换，同缓冲重贴
        IntPtr reuseOut = IntPtr.Zero;
        for (int stepIdx = 0; stepIdx < _pendNInsF[f]; stepIdx++)
        {
            long jobStartMs = Environment.TickCount64;
            if (!policy.ShouldInterp(Environment.TickCount64, AuraVideoEngine.BufferLevelMs, _pendScoreF[f]))
                break; // 刷新率封顶账：本秒补帧数到顶，余帧下秒再插
            bool anvilReuse = stepIdx > 0;
            IntPtr outBuf;
            if (anvilReuse)
            {
                outBuf = reuseOut;
            }
            else
            {
                lock (_rifeLock)
                {
                    if (_rifeOutBufAFree) { outBuf = _rifeOutBufA; _rifeOutBufAFree = false; }
                    else if (_rifeOutBufBFree) { outBuf = _rifeOutBufB; _rifeOutBufBFree = false; }
                    else break;
                }
                ChwToRgba(_rifeOutF, outBuf, w, h);
                reuseOut = outBuf;
            }
            if (!anvilReuse)
            {
                // 实测算力回灌（vc87 起仅供落账与关链判据，不再驱动预算）；
                // vc106 口径=收账起点（含推理等待+合成+转换），与旧 process 全活账同族；
                // vc103 余步免重算不回灌（耗时只剩贴图握手等待，回灌会污染 EMA 口径）
                double jobMs = Environment.TickCount64 - flushStartMs;
                _interpPolicy?.ReportJobMs(jobMs);
                lock (_stationGate) { _stationAccount?.AddInterp(jobMs, true); } // 站结算账：ANVIL 实插一帧入账（补记账盲区，老板令「全部落」）
                // 算力不足关链（vc54 先探后开收口）：单帧实测超 3s=插不动，整链关闭不再白耗
                var policyAfter = _interpPolicy;
                if (policyAfter is not null && policyAfter.ShouldAutoClose && !_interpChainOff)
                {
                    _interpChainOff = true;
                    if (!_interpChainOffLogged)
                    {
                        _interpChainOffLogged = true;
                        AuraLog.Sink?.Invoke($"[Aura] 批插帧算力不足整链关闭（{policyAfter.AutoCloseReason}，插不动不白耗）");
                    }
                    break;
                }
                // vc87 老板令「全面解除插帧数限制」：预算档撤除，首单落地一次性落账（EMA 读数照记）
                if (_interpBudgetLogged != 0)
                {
                    _interpBudgetLogged = 0;
                    AuraLog.Sink?.Invoke($"[Aura] 插帧不限档（插帧数限制全面解除）：首单实测 {jobMs:F0}ms，水位够就插");
                }
            } // vc103 anvilReuse 收口：余步只重贴，不回灌不判关
            lock (_rifeLock)
            {
                while (_rifeWorkHasOut && !_rifeQuit) Monitor.Wait(_rifeLock, 100);
                if (!_rifeQuit)
                {
                    _rifeWorkOut = outBuf; _rifeWorkOutW = w; _rifeWorkOutH = h; _rifeWorkSeq = _pendSeqF[f];
                    _rifeWorkPairId = pairId; // vc106 刀二：复用步同账，渲染线程免重传
                    _rifeWorkHasOut = true;
                    Monitor.Pulse(_rifeLock);
                }
                else
                {
                    if (outBuf == _rifeOutBufA) _rifeOutBufAFree = true; else _rifeOutBufBFree = true;
                }
            }
        } // vc100 步长循环收口
    }

    /// <summary>RGBA8 → RGB 三通道 CHW float（0-1 归一化，rife-ncnn-vulkan 参考实现口径）。
    /// vc54 无损写法：NEON 走原生（装机自检对答案，不过=托管回退，口径逐位一致）。</summary>
    private static void RgbaToChw(IntPtr rgba, float[] chw, int w, int h)
        => AuraArgbInterop.RgbaToChw(rgba, chw, w, h);

    /// <summary>RGB 三通道 CHW float（0-1）→ RGBA8（A 恒 255）。
    /// vc54 无损写法：NEON 走原生（ncnn mat_pixel 写法移植，clamp+0.5 截断同口径），库缺失=托管回退。</summary>
    private static void ChwToRgba(float[] chw, IntPtr rgba, int w, int h)
        => AuraArgbInterop.ChwToRgba(chw, rgba, w, h);

    /// <summary>产出贴账（渲染线程）：工作线程完成的插帧帧贴进 _interpTex，贴走即归还产出缓冲。</summary>
    private void UploadInterpOutput()
    {
        lock (_rifeLock)
        {
            if (!_rifeWorkHasOut || _rifeWorkOut == IntPtr.Zero) return;
            try
            {
                if (_interpTex == 0 || _interpTexW != _rifeWorkOutW || _interpTexH != _rifeWorkOutH)
                {
                    if (_interpTex != 0) GLES20.GlDeleteTextures(1, new int[] { _interpTex }, 0);
                    int[] tex = new int[1];
                    GLES20.GlGenTextures(1, tex, 0);
                    _interpTex = tex[0];
                    _interpTexW = _rifeWorkOutW; _interpTexH = _rifeWorkOutH;
                    _interpTexContentId = -1; // 新纹理内容未知：下账必重贴
                }
                // vc106 刀二·复用步免重贴图：同内容账（vc103 复用步同缓冲重交）跳过 GlTexImage2D
                // 重传——同缓冲同内容，重传纯白干（1080p 一遍 ~3ms，nIns-1 次/对白吃）。
                // 纹理内容不变，账照记（_interpTexSeq++ 驱动空拍出画），节奏与旧路径一致。
                bool contentSame = _rifeWorkPairId > 0 && _rifeWorkPairId == _interpTexContentId;
                var bb = _rifeWorkOut == _rifeOutBufA ? _rifeOutBbA : _rifeOutBbB;
                if (bb is not null)
                {
                    if (!contentSame)
                    {
                        bb.Rewind();
                        GLES20.GlActiveTexture(GLES20.GlTexture0);
                        GLES20.GlBindTexture(GLES20.GlTexture2d, _interpTex);
                        GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, _rifeWorkOutW, _rifeWorkOutH, 0, GlRgba, GlUnsignedByte, bb);
                        _interpTexContentId = _rifeWorkPairId;
                    }
                    _interpTexSeq++;
                    _interpReady = true;
                    // 读数账口（vc56 移植）：贴图成功=插帧链有产出，5 秒滑窗实测产出帧率
                    InterpOn = true;
                    InterpLastPasteMs = Environment.TickCount64;
                    if (_interpFpsWinStartMs == 0) _interpFpsWinStartMs = InterpLastPasteMs;
                    _interpFpsWinCount++;
                    if (InterpLastPasteMs - _interpFpsWinStartMs >= 5000)
                    {
                        InterpOutFps = _interpFpsWinCount * 1000f / (InterpLastPasteMs - _interpFpsWinStartMs);
                        _interpFpsWinStartMs = InterpLastPasteMs;
                        _interpFpsWinCount = 0;
                        // vc100 自适应升档（老板令 2026-12-26「拉满需要什么档就用什么档」）：
                        // 窗口产出低于刷新率封顶需求=供不上，HTP 电压档逐级上抬（TURBO_PLUS→L2…L5→MAX），
                        // 只升不降；ANVIL 腿在班才管（RIFE 腿无档位账）。
                        var pol = _interpPolicy;
                        int needed = pol?.PerSecondCap ?? 0;
                        // vc107 老板令：5 秒一次的分段账日志整行撤掉（刷屏）；分段 EMA 桥内照记，
                        // 要定病根时随时可取，不再周期落账。
                        if (needed > 0 && InterpOutFps < needed - 1f
                            && _cornerStep < CornerLadder.Length - 2
                            && !_anvilOff && _anvilHandles[0] != IntPtr.Zero)
                        {
                            _cornerStep++;
                            uint t = CornerLadder[_cornerStep];
                            uint m = CornerLadder[_cornerStep + 1];
                            AuraLog.Sink?.Invoke($"[Aura] 插帧量缺口（窗口 {InterpOutFps:F1} < 需求 {needed}），HTP 电压档上抬（target=0x{t:X} max=0x{m:X}）");
                            for (int af = 0; af < AnvilFlights; af++)
                                if (_anvilHandles[af] != IntPtr.Zero) AuraAnvilInterop.SetCorner(_anvilHandles[af], t, m);
                        }
                        // vc121 自适应飞（老板令 2026-12-30「自适应飞」）：缺口连续两窗才加飞（防抖）；
                        // 新飞无增益（<3fps）或建会话失败即封顶（已建飞照常轮换，不拆）；NPU 余量喂满为止。
                        if (needed > 0 && InterpOutFps < needed - 1f && !_anvilOff && _anvilHandles[0] != IntPtr.Zero)
                            _anvilDeficitWins++;
                        else
                            _anvilDeficitWins = 0;
                        if (_anvilDeficitWins >= 2 && !_anvilRampCapped && _anvilFlightCount < AnvilFlights
                            && _anvilHandles[0] != IntPtr.Zero)
                        {
                            int nf = _anvilFlightCount;
                            try
                            {
                                _anvilLastRampFps = InterpOutFps;
                                _anvilHandles[nf] = AuraAnvilInterop.TryCreate(_fxW, _fxH);
                                if (_anvilHandles[nf] != IntPtr.Zero)
                                {
                                    _anvilFlightCount = nf + 1;
                                    _anvilInBuf[nf] = new[] { new float[_fxW * _fxH * 3], new float[_fxW * _fxH * 3] };
                                    AuraLog.Sink?.Invoke($"[Aura] 自适应加飞（{_anvilFlightCount} 发在班，窗口 {InterpOutFps:F1} < 需求 {needed}）");
                                }
                                else
                                {
                                    _anvilRampCapped = true;
                                    AuraLog.Sink?.Invoke("[Aura] 自适应加飞：会话建不起来，维持现有飞数（播放链零影响）");
                                }
                            }
                            catch (Exception ex)
                            {
                                _anvilRampCapped = true;
                                AuraLog.Sink?.Invoke($"[Aura] 自适应加飞失败：{ex.Message}，维持现有飞数");
                            }
                        }
                        else if (_anvilLastRampFps > 0 && InterpOutFps < _anvilLastRampFps + 3f && !_anvilRampCapped && _anvilFlightCount > AnvilBaseFlights)
                        {
                            _anvilRampCapped = true; // 上次加飞后整窗增益不足：NPU 已到拐点，停止加飞（已建飞照用）
                            AuraLog.Sink?.Invoke($"[Aura] 自适应加飞封顶（加飞后窗口 {InterpOutFps:F1} 增益不足），维持 {_anvilFlightCount} 发在班");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                AuraLog.Sink?.Invoke($"[Aura] 插帧产出贴图异常本单跳过：{ex.Message}");
            }
            finally
            {
                if (_rifeWorkOut == _rifeOutBufA) _rifeOutBufAFree = true;
                else if (_rifeWorkOut == _rifeOutBufB) _rifeOutBufBFree = true;
                _rifeWorkOut = IntPtr.Zero; _rifeWorkHasOut = false;
                Monitor.Pulse(_rifeLock);
            }
        }
    }

    /// <summary>锁拍空拍插帧出画（方案稿 03 节）：插帧纹理（源分辨率）超分在班先过 _upPass，
    /// 再 DrawFrame(fxPath:true) 直出屏。
    /// 失败只跳过本空拍（屏保持原状），绝不吞真帧节奏。</summary>
    private bool DrawInterpBeat(int overrideTex = 0)
    {
        try
        {
            if (_dpy is null || _ctx is null || _outSurface is null) return false; // 出口不在班：如实回执（口径同 RenderOutput）
            // vc116 根因修复（真机 vc115 插帧零产出定因）：贴屏沿补每拍 MakeCurrent——RenderOutput 自
            // vc167 刀⑤起每帧重挂出口（真机实锤：出口 current 态会失效，不重挂=首帧后引擎活着却永不出画），
            // 本路径漏挂同款刀：真机 TCL 50V8G 实锤贴屏沿 GL 全部落空、SwapBuffers 必败=条目过全闸却
            // 零出画（真帧腿每帧重挂照常出画=两条腿唯一结构差异即此）。失败如实回执交贴屏败账。
            if (!EGL14.EglMakeCurrent(_dpy, _outSurface, _outSurface, _ctx))
            {
                MarkEglFailure("MakeCurrent");
                return false; // 贴屏失败如实回执，防产出账虚高 AI 标虚亮
            }
            int srcTex = overrideTex != 0 ? overrideTex : _interpTex;
            if (srcTex == 0) return false;
            // 出口尺寸重查（口径同 RenderOutput：转屏/布局变化视口跟窗走）
            if (EGL14.EglQuerySurface(_dpy, _outSurface, EglWidth, _outWq, 0) && _outWq[0] > 0) _outW = _outWq[0];
            if (EGL14.EglQuerySurface(_dpy, _outSurface, EglHeight, _outHq, 0) && _outHq[0] > 0) _outH = _outHq[0];
            GLES20.GlViewport(0, 0, _outW, _outH);
            int tex = srcTex;
            if (UpscaleDue && _fxProgram != 0)
            {
                // 超分在班：插帧帧同享 L1 链（方案稿 03 节时序：超分在 Output2D 之前，插帧帧走同一条路）
                // 老板 2026-12-30 令「按分辨率超分，按屏幕尺寸挂画」：出口跟真机分辨率走，窗口只做挂画映射。
                _upPass.EnsurePrograms();
                (int srW, int srH) = AuraVideoEngine.SrOutSize(_interpTexW, _interpTexH);
                _upPass.Resize(srW, srH);
                GLES20.GlGetError(); // vc118 刀3：清历史错误位，只认本次 Draw 的新错
                int upTex = _upPass.Draw(srcTex, _interpTexW, _interpTexH, srW, srH,
                    AuraHdrUpscalePass.SharpnessStops(null), DrawQuad);
                if (GLES20.GlGetError() != 0)
                {
                    // vc118 刀3（闪黑保底）：超分通道 GL 错误=upTex 内容不可信（vc104 恢复从未真机验证，
                    // 插帧帧先过它=黑帧病源），弃 upTex 用 srcTex 原链出画——宁出原清度，不放黑帧。
                    AuraLog.Sink?.Invoke("[Aura] 插帧出画超分通道 GlGetError 非零，弃超分帧走原链出画");
                    upTex = 0;
                }
                if (upTex != 0) { tex = upTex; } // RCAS 已锐化，Output2D 锐化收口防二次锐化
                // 超分失败不回退重出：空拍屏保持即可，真帧节奏不受影响
            }
            DrawFrame(true, tex); // Output2D 链直出屏（fxPath=true）
            _watermark.Draw(_outW, _outH);
            if (!EGL14.EglSwapBuffers(_dpy, _outSurface))
            {
                MarkEglFailure("SwapBuffers");
                return false; // vc78 审查修正：上屏失败如实回执，防产出账虚高 AI 标虚亮
            }
            _renderWatch.RecordSuccess();
            _interpDrawnSeq = _interpTexSeq; // 出画去重账（同一插帧帧不重复烧 GPU）
            _lastDrawMs = Environment.TickCount64;
            return true;
        }
        catch (Exception ex)
        {
            // vc116 补盲：出画异常不再静默——原 catch 吞异常零日志，真机死因不可见（vc115 实锤黑洞）
            AuraLog.Sink?.Invoke($"[Aura] 插帧出画异常本空拍跳过：{ex.Message}");
            _interpReady = false; // 出画异常：本空拍跳过（屏保持原状），不吞真帧节奏
            return false;
        }
    }

    /// <summary>批插档托管内存退场（渲染线程收尾或换源兜底，幂等）：先停工作线程再放缓冲，防悬垂写。</summary>
    private void FreeInterpWorker()
    {
        _rifeQuit = true;
        try { _rifePulse.Set(); } catch { }
        if (_rifeWorker is { } wk && wk.IsAlive)
        {
            try { wk.Join(1500); } catch { }
        }
        if (_rifeWorker is { } wk2 && wk2.IsAlive)
        {
            AuraLog.Sink?.Invoke("[Aura] RIFE 工作线程收尾超时，缓冲随进程回收（防悬垂写不释放）");
        }
        else
        {
            for (int df = 0; df < AnvilFlights; df++) AuraAnvilInterop.Destroy(_anvilHandles[df]); // ANVIL 会话随链退场（幂等）
            AuraRifeInterop.Destroy(_rifeHandle);
            if (_ringBufs is not null)
            {
                foreach (var q in _ringBufs)
                    if (q != IntPtr.Zero) System.Runtime.InteropServices.Marshal.FreeHGlobal(q);
            }
            foreach (var p in new[] { _rifeOutBufA, _rifeOutBufB })
                if (p != IntPtr.Zero) System.Runtime.InteropServices.Marshal.FreeHGlobal(p);
        }
        _ringBufs = null; _ringBbs = null;
        _rifeOutBufA = _rifeOutBufB = IntPtr.Zero;
        _rifeWorkOut = IntPtr.Zero;
        _rifeHandle = IntPtr.Zero;
        for (int df = 0; df < AnvilFlights; df++) _anvilHandles[df] = IntPtr.Zero;
        _anvilTried = false; _anvilOff = false; _anvilFailLogged = 0; // 链重建：ANVIL 选路账重开（换源可重试）
        _rifeWorker = null; _rifeQuit = false;
        _rifeWorkHasOut = false;
        for (int df = 0; df < AnvilFlights; df++) _anvilPendingF[df] = false; // vc106 流水线在途账清零（工作线程已停，无在途）
        _anvilFlight = 0;
        _interpTexContentId = -1; _rifeWorkPairId = 0; _interpContentId = 0; // vc106 内容账随链重建
        Volatile.Write(ref _rifeInFlightSince, 0); // 链重建：在飞账清零（vc53）
        _rifeFailLogged = 0;
        _interpReady = false;
    }

    /// <summary>批插档资源懒建（渲染线程）：捕获 FBO+纹理（源分辨率）、双槽 PBO、环 CPU 字节槽、
    /// RIFE 工作线程与投递/产出缓冲。源尺寸变化经 ResetInterpChain 走同一路径重建。</summary>
    private void EnsureInterpResources()
    {
        // 源像素封顶已撤（老板令 2026-12-26「去掉」）：不再按像素关链，直接建资源
        try
        {
            int bytes = _fxW * _fxH * 4;
            // 捕获纹理+FBO（OES→2D 落点，统计直通程序中性恒等映射）
            int[] tex = new int[1];
            GLES20.GlGenTextures(1, tex, 0);
            _interpCapTex = tex[0];
            GLES20.GlBindTexture(GLES20.GlTexture2d, _interpCapTex);
            GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, _fxW, _fxH, 0, GlRgba, GlUnsignedByte, null);
            GLES20.GlBindTexture(GLES20.GlTexture2d, 0);
            int[] fbo = new int[1];
            GLES20.GlGenFramebuffers(1, fbo, 0);
            _interpCapFbo = fbo[0];
            GLES20.GlBindFramebuffer(GlFramebuffer, _interpCapFbo);
            GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, _interpCapTex, 0);
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);
            _interpCapW = _fxW; _interpCapH = _fxH;
            // 双槽 PBO（口径同加工读回账：GlStreamRead+栅栏）
            _interpPbo = new int[2]; _interpFence = new long[2]; _interpPboPending = new bool[2];
            int[] pbo = new int[2];
            GLES30.GlGenBuffers(2, pbo, 0);
            for (int i = 0; i < 2; i++)
            {
                _interpPbo[i] = pbo[i];
                GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _interpPbo[i]);
                GLES30.GlBufferData(GLES30.GlPixelPackBuffer, bytes, null, GLES30.GlStreamRead);
            }
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
            _interpPboIdx = 0;
            // 环 CPU 字节槽（HGlobal+DirectBuffer 包装，PBO map 拷贝目标）
            _ringBufs = new IntPtr[InterpRingSlots];
            _ringBbs = new Java.Nio.ByteBuffer[InterpRingSlots];
            for (int i = 0; i < InterpRingSlots; i++)
            {
                _ringBufs[i] = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)bytes);
                _ringBbs[i] = WrapDirectBuffer(_ringBufs[i], bytes);
            }
            // RIFE 工作线程资源（投递缓冲+产出双缓冲）
            _rifeOutBufA = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)bytes);
            _rifeOutBufB = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)bytes);
            _rifeOutBbA = WrapDirectBuffer(_rifeOutBufA, bytes);
            _rifeOutBbB = WrapDirectBuffer(_rifeOutBufB, bytes);
            _rifeOutBufAFree = true; _rifeOutBufBFree = true;
            _rifeWorkHasOut = false;
            // 插帧输出纹理（源分辨率，工作线程产出贴图目标）
            int[] itex = new int[1];
            GLES20.GlGenTextures(1, itex, 0);
            _interpTex = itex[0];
            GLES20.GlBindTexture(GLES20.GlTexture2d, _interpTex);
            GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, _fxW, _fxH, 0, GlRgba, GlUnsignedByte, null);
            GLES20.GlBindTexture(GLES20.GlTexture2d, 0);
            _interpTexW = _fxW; _interpTexH = _fxH;
            _interpReady = false; _interpTexSeq = 0; _interpDrawnSeq = 0;
            _interpTexContentId = -1; _rifeWorkPairId = 0; _interpContentId = 0; // vc106 内容账随链重建
            for (int df = 0; df < AnvilFlights; df++) _anvilPendingF[df] = false; // vc106 流水线在途账清零（链重建无在途）
            _anvilFlight = 0;
            _rifeQuit = false;
            if (_rifeWorker is null)
            {
                // 三刀之三（2026-12-23 老板令「全部落码」）：优先级从 BelowNormal 提到 Normal——
                // vc54 真机实锤 BelowNormal 在弱机 A53 上被出画/解码抢到只剩零头 CPU
                // （几毫秒的活干成 133ms），喂饱才算得动；渲染线程仍 AboveNormal 在前，出画优先不变
                _rifeWorker = new Thread(RifeWorkerLoop) { Name = "aura-rife-worker", IsBackground = true, Priority = ThreadPriority.Normal };
                _rifeWorker.Start();
            }
            if (!_interpChainOffLogged)
            {
                _interpChainOffLogged = true;
                AuraLog.Sink?.Invoke($"[Aura] 批插帧在班：源 {_fxW}x{_fxH}，环 {InterpRingSlots} 槽，RIFE 桥接={(AuraRifeInterop.Available ? "可用" : "探测中/缺失（缺失则首单后自动关链）")}");
            }
        }
        catch (Exception ex)
        {
            ResetInterpChain(); // 建资源半套失败：删净重建（幂等），不留半套 GL 对象/缓冲
            _interpChainOff = true; // 红线：建资源失败整链关闭，帧照常走原链
            AuraLog.Sink?.Invoke($"[Aura] 批插帧资源创建失败整链关闭：{ex.Message}");
        }
    }


    /// <summary>换源清账（渲染线程）：环账归零、GL 资源删净重建、托管缓冲随工作线程停机释放（跨源残影防污染）。</summary>
    private void ResetInterpChain()
    {
        DrainLedgerStranded(); // vc123 换台清沿：账本在途真帧弃账归吞帧（喂过帧必有去向），先于 FreeMemcResources 的账本清零
        _capturePending = false; // 采集账随源清（vc80：换源残账不带入新环）
        _interpRing.Reset();
        _interpReady = false;
        _interpTexSeq = 0; _interpDrawnSeq = 0;
        InterpOn = false; InterpOutFps = 0; InterpLastPasteMs = 0; // 读数账口随源清（vc56 移植）
        _interpFpsWinStartMs = 0; _interpFpsWinCount = 0;
        _collapseLogged = false; // 换台清账：塌档旗随清，新台再塌再亮
        _interpChainOffLogged = false; // 12-22 老板令：换源重建后重新落账，「在班」日志须反映真实源尺寸（320x180 占位账不再顶到底）
        FreeInterpWorker(); // 环槽/投递/产出缓冲随源尺寸变，停机释放重建（防旧尺寸槽溢出）
        if (_interpCapTex != 0) { GLES20.GlDeleteTextures(1, new int[] { _interpCapTex }, 0); _interpCapTex = 0; }
        if (_interpCapFbo != 0) { GLES20.GlDeleteFramebuffers(1, new int[] { _interpCapFbo }, 0); _interpCapFbo = 0; }
        if (_interpTex != 0) { GLES20.GlDeleteTextures(1, new int[] { _interpTex }, 0); _interpTex = 0; }
        if (_interpPbo is not null)
        {
            for (int i = 0; i < _interpPbo.Length; i++)
            {
                if (_interpFence![i] != 0) { try { GLES30.GlDeleteSync(_interpFence[i]); } catch { } }
                if (_interpPbo[i] != 0) GLES30.GlDeleteBuffers(1, new int[] { _interpPbo[i] }, 0);
            }
            _interpPbo = null; _interpFence = null; _interpPboPending = null;
        }
        _interpCapW = _interpCapH = 0;
        _interpPolicy = null; // srcFps 口径随源重建
        _rifeLegOnMs = 0; // vc108：跑不动计时随源清
        Array.Clear(_ringCaptMs, 0, _ringCaptMs.Length); // 帧对判活账随源清（跨源残影防污染）
        FreeMemcResources(); // MEMC 腿账随源清（捕获纹理/合成 FBO/ME 在飞账全重建，跨源残影防污染）
        _memcOnboardLogged = false; // 12-22 老板令同口径：换源重建后「在班」账重落，反映真实源尺寸
        // vc123 换台新账（老板 19:19 实锤三「秒账行必须账平」）：半秒账不跨源发布，秒账计数与在途结转随源关——
        // 原实现旧台喂帧残账滚入新台秒窗（喂帧虚高），PTS 去重锚跨源残留（新源 PTS 重启撞旧锚=真帧漏记）。
        _contentSecIndex = -1; _contentSecFrames = 0; _secRealCount = 0; _secFeedCount = 0;
        _secCollapseCount = 0; _secCapSkip = 0; _secOverwriteSkip = 0; _secLedgerFull = 0;
        _inFlightCarry = 0;
        _lastCountedRealPts = 0;
    }



    // —— 自主管线迁入（vc98 剔除令）——
    // —— 超帧超分方案稿落码 v2（2026-12-21 老板令「严格按照方案重做 全部抛弃旧代码」）——
    // L1=FSR1 真 EASU+RCAS（AuraHdrUpscalePass，官方 ffx_fsr1.h 逐行移植）；预算闸=落点 06。
    // 纪律：任何失败路径（编译失败/Draw 异常/预算闸降档）都回退原链呈现分辨率出画，绝不降分辨率、绝不带病出画。
    private readonly AuraHdrUpscalePass _upPass = new();
    private readonly System.Diagnostics.Stopwatch _upWatch = new();
    private bool _upFailLogged;               // 回退一次性落账旗
    // 分片加工站状态账（字段/脉冲处理在 AuraVideoPipeline.cs 主管线半边——电视编译剔除本文件，
    // 构造/退订的引用不能悬空；本文件只消费账，插帧/超分两腿入账口径见各调用点）

    // —— 批插档（方案稿 03/04 节落点 08/09「缓冲批插档：把插帧藏进水位线」）——
    // 真帧进链时 OES→源分辨率 2D 捕获纹理，PBO 异步读回进 CPU 字节槽环形缓冲（5 槽≈40MB@1080p）；
    // 批插节点消费环内相邻帧对跑 RIFE（MIT）生成中间帧，锁拍空拍替代屏保持出画。
    // vc87 唯一封顶（老板令 2026-12-26「只把刷新率作为最终封顶 其它都不封」）在 AuraBatchInterpPolicy；桥接库或模型缺失=整条链
    // 自动关闭零影响（方案稿 08 节降级矩阵），任何异常只关链不挡播放。
    // 源像素封顶已撤（老板令 2026-12-26「去掉」）：插帧量口径唯一封顶=刷新率，源尺寸不再设限；
    // 大源耗时由算力不足关链（3s EMA 安全网）兜底，不另设像素闸。
    // vc54 无损写法：投递缓冲随零拷贝直读取消（工作线程直读环槽，转换完成才消费）
    // ANVIL 后端选路（ANVIL 线落码 2026-12-25）：NPU 优先、RIFE 回退，会话内不回升
    private long _firstJobAccountMs;                // vc87 首单账最近落账时刻（首单 EMA 到账即停报）
    // vc100 多帧变步长（老板令 2026-12-26「能拉多少拉多少」）：每对帧对按拍比动态定插帧数，
    // 零头累加账定本对帧数（1→[0.5]，2→[1/3,2/3]，3→[.25,.5,.75]），25帧@60Hz 呈 1,1,2 循环
    // =每秒 35 帧贴满刷新率；唯一封顶仍是刷新率（AuraBatchInterpPolicy 账）。
    // vc83 两层落位（老板令「第二轮的帧 需要在50的基础上去重评重排 不然第二轮和第一轮的帧可能是倒的」）：
    // 2 帧不再均铺 [1/3,2/3]（基准帧被挤离 50 基准位=两轮帧序倒挂）——第 1 轮基准帧钉死 1/2，
    // 第 2 轮帧只落半格空档：A=前半格 [1/4,1/2]，B=后半格 [1/2,3/4]，秒内轮流换边摊匀，按 α 升序出画。
    // vc100 电压档阶梯（老板令「拉满需要什么档就用什么档」）：TURBO→TURBO_PLUS→L2→L3→L4→L5→MAX，
    // 索引 0=建会话初始档（TURBO/TURBO_PLUS），缺口驱动逐级上抬，只升不降。
    private static readonly uint[] CornerLadder = { 0x80, 0x90, 0x92, 0x93, 0x94, 0x95, 0xA0 };
    private int _cornerStep;                        // 当前电压档阶梯位（0=初始档）

    // vc106 两刀（老板令 2026-12-26「graphExecute 异步化+复用步免重贴图」）：
    // 刀一·流水线：ANVIL 腿提交/收账拆分——本对转换入双缓冲槽并提交推理，下一对到来时先收上对账
    // （收账+步循环+交接），推理与下一对转换/等待重叠，吞吐上限≈max(推理, 其余)。RIFE 腿步步异位不适用。
    private readonly int[] _pendWF = new int[AnvilFlights];         // 按飞在途对尺寸
    private readonly int[] _pendHF = new int[AnvilFlights];
    private readonly long[] _pendSeqF = new long[AnvilFlights];     // 按飞在途对环序号（交接账用）
    private readonly float[] _pendScoreF = new float[AnvilFlights]; // 按飞在途对变化分（步循环判据用）
    private readonly int[] _pendNInsF = new int[AnvilFlights];      // 按飞在途对插帧数
    // 刀二·复用步免重贴图：交接账带内容序号（新推理递增，复用步同账），
    // 渲染线程同账跳过 GlTexImage2D 重传（同缓冲同内容，重传纯白干）。

    // —— GPU MEMC 腿（引擎侧选路落码 2026-12-26，老板令「要跟手机版做兼容落在引擎侧
    // 根据真机类型能力选择不同的执行路径」）——
    // 电视（无 NPU、桥接库不在包）走 GLES31 计算腿：捕获纹理全程 GPU 流转零拷贝（无 PBO 读回/CPU 环/
    // 无重上传），ME 提交与空拍合成全在渲染线程（与超分 Pass 同上下文同纪律），无独立工作线程；
    // 配方=mvtools（分层块匹配+lambda 平滑+LSAD）+av-denoise（GPU 金字塔/线程划分）+minterpolate（双向 OBMC）。
    // —— v2 按秒吞吐调度（2026-12-26 老板令「按照秒排序插 一秒25源帧 优先差运动变化帧 能插多少是多少
    // 为什么要卡单帧时间」）：真截止线=显示滞后窗（vc75 老板令「两条路都要走」：vc68 滞后架构缩量版，
    // L=100ms——vc74 真机实锤 ME 56ms>帧间隔 40ms，无滞后对屏插帧物理不可行；真帧进环晚 100ms 出画，
    // ME 有整窗，插帧帧插显示进度前方的帧对永不倒退；起播环未填满前源帧直出，填满后每拍都是插好的）。
    // 捕获环上限 16 槽（100ms@25fps=3 帧+ME 护槽+余量；1080p 约 133MB），实际槽数按源分辨率自适应。
    // vc78 定深管线（老板令「重构一次做好」）：槽数恒定（不再按窗口算槽）——排队深浅随槽数走已三版真机实锤
    // （76版11槽220ms/77版18槽684ms），定深=排队源头物理拆除。
    // vc79 秒批管线（老板令 2026-12-27「取到的水先给引擎 引擎出的水永远是处理好的水 直接给内核用」）：
    // 引擎=蓄水池——真帧进环攒一批（批深≈1 秒），ME 按序算，算完的对插进帧序列；秒末交付=真帧+插帧帧
    // 按内容序混排的成品队列，内核按屏刷新率对拍消费（一拍一帧，空拍保持）。引擎不再管上屏时机：
    // 墙钟预算闸/超车判据/时间位/单帧耗时限制全部退场——ME 慢的唯一后果=这一秒帧数少一点（26/28/30），
    // 绝不出零（批深秒级，墙钟 100ms 也算得完一对），更不卡画面（真帧按序在列，插帧只增不减）。
    // 预算=取水快于播放的水位时间（起播 7 秒水位预算最足，稳态收敛到批深档位，水位浅自动缩——
    // 水位就是天然的预算调节器）。代价=画面与声音比直播源慢约批深+流水线（唯一代价，老板已认）。
    /// <summary>工作窗（vc79 秒批口径「一秒插一秒的画面」）：ME 只处理贴屏位前 200ms 内的对——不是限制，
    /// 是排活：ME 吞吐（60 对/秒）远超实时（25 对/秒），抢跑只会让合成帧在池里白等批深；排到贴屏位前
    /// 刚好做完，池占用最小。ME 慢时窗内积压自然排空，过期对走真帧交付（少插不硬算）。</summary>
    /// <summary>批深（vc79 立 1000ms，vc84 收 300ms，vc93 老板令改回一秒片）：批深=分片长度 1 秒——
    /// 取水按 1 秒分片整片进引擎，片内按秒插、能插多少是多少，绝不跨秒排队（一秒内没插完的交真帧转下一秒），
    /// 整片完成才灌内核；ME 时间预算 1000ms，拥塞期积压在片内消化，过期对走真帧交付。
    /// 音频同延迟同源（TaoLive.Tv MainActivity AudioDelayMs=1000）。</summary>
    // vc85 双飞（老板令「不是要最稳 是要根治」）：ME 在飞账按飞——每飞独立收账/提交，两发 ME 在 GPU
    // 队列排队重叠，吞吐公式 1/墙钟→N/墙钟；完成乱序由严格按序出画兜底（vc83 已在）。
    private long _lastBufLevelMs;                        // vc95 刀5：上一拍水位账（涌帧沿判据：一拍跳涨>200ms=涌帧）
    // —— vc113 包3 出料账本直读（已批方案）：统一有序帧序列账本——索引非帧，零新增显存 ——
    // 条目=真帧{环槽号,内容时刻}+插帧{池槽号,内容时刻}按内容序混排；读位单点推进，出画序恒等于内容序。
    // 真帧从环直出（纹理零拷贝），插帧按读位提前合成（贴屏队/队满闸/逐帧批深等待随队拆除=vc112 结构性锁死病根根除）。
    private readonly AuraMemcLedger _ledger = new();     // vc113 出料账本（沙箱仿真批 2026-12-31：逻辑本体抽到平台无关类 AuraMemcLedger，沙箱可测；行为逐字平移）
    private long[] _ledgerContentMs => _ledger.ContentMs; // 条目内容时刻（升序；直读别名）
    private int[] _ledgerSlot => _ledger.Slots;           // 条目槽号（真帧=环槽，插帧=池槽）
    private bool[] _ledgerIsReal => _ledger.IsRealFlags;  // true=真帧（环槽直出），false=插帧（池槽贴出）
    private bool[] _ledgerDone => _ledger.DoneFlags;      // 条目已出画旗（读位只跨已出画条目）
    private int _ledgerCount { get => _ledger.Count; set => _ledger.Count = value; }   // 在账条目数
    private int _ledgerReadIdx { get => _ledger.ReadIdx; set => _ledger.ReadIdx = value; } // 读位下标（下一条待出画条目）
    private int _ledgerWatermark { get => (int)_ledger.Watermark; set => _ledger.Watermark = value; } // 本窗账本占用水位（队积压账改口径：读位后方未出画条目峰值）
    // vc79 秒批管线在账：超车判据（安全网）/多帧变步长/墙钟分布（仪表）
    private long _lastDisplayedContentMs { get => _ledger.LastDisplayedContentMs; set => _ledger.LastDisplayedContentMs = value; } // 最近上屏真帧内容时刻（超车判据：插帧内容落后屏=跳过，宁迟勿倒；账本持有）
    private readonly double[] _diagWallBuf = new double[32]; // ME 墙钟样本环（P50/P95 定排队真凶）
    private int _diagWallCount;                          // 墙钟样本数
    private int _diagOvertakeSkip { get => _ledger.DiagOvertakeSkip; set => _ledger.DiagOvertakeSkip = value; }       // 窗内超车跳过数（唯一丢弃路径，账可见；账本持有）
    // vc107 核验账（vc84 对拍双账+vc86 等账弃插，自供体搬回；vc71 拆除的同步读回链不回来，回的是 vc85 异步链）
    private int _diagSadSkip;                            // 窗内 SAD 闸判坏弃插对数
    private int _diagBadBlocks;                          // 窗内坏块数（块级包络判坏）
    private int _diagTrailBlocks;                        // 窗内拖尾块数（合成帧更像 prev）
    private int _diagOverBlocks;                         // 窗内过冲块数（合成帧越过 cur）
    private int _diagGhostBlocks;                        // 窗内鬼影块数（两侧双超包络）
    private int _diagFixBlocks;                          // 窗内真帧替换块数
    private int _diagHoldSkip { get => _ledger.DiagHoldSkip; set => _ledger.DiagHoldSkip = value; }      // 窗内等账超限弃插数（vc86 刀1；账本持有）
    private int _diagFrameSkip;                          // 窗内整帧对画闸弃插数（vc87）
    private readonly Dictionary<string, int> _gateLogBudget = new(); // vc86 刀3：闸账分类别预算（每类首三次亮账，互不挤占）
    // vc73 诊断账（老板令「出诊断包核 ME 单帧耗时、贴屏校准账、塌档账，先把产出缺口定死」）：
    // 5 秒窗汇总一行亮全链计数——产出 fps / ME 提交与收账 / ME 实测耗时 / 过期丢弃 / 最近贴屏延迟 / 水位
    private int _diagWinStartMs;                         // 诊断窗起点（0=未起）
    private int _diagSubmitCount;                        // 窗内 ME 提交对数
    private int _diagCompleteCount;                      // 窗内 ME 收账对数
    private int _diagPasteCount { get => _ledger.DiagPasteCount; set => _ledger.DiagPasteCount = value; } // 窗内实际贴出数（账本持有）
    private long _chainSettleSec;                        // vc96 刀1：整链结算秒界（渲染线程采集沿私有，墙钟秒）
    private long _settleSeq;                             // vc96 刀1：配对资格线——秒界采集序号，跨秒帧只出真帧不配对（worker 线程 Volatile 读）
    private int _diagSceneSkip;                          // 窗内场景切换送算前跳过对数（vc82：切换帧 MV 必废，送算前省整段 ME+合成）
    private int _diagStaticSkip;                         // 窗内静态对免算跳过数（vc82：静止内容真帧直出，算力让给运动对）
    private int _diagCrossSkip;                          // 窗内跨场景对跳过数（vc83：prev=切换帧的对 MV 场必废，旧帧混入病根）
    private int _diagLedgerFull { get => _ledger.DiagLedgerFull; set => _ledger.DiagLedgerFull = value; } // 窗内账本满载弃条目数（vc113：真帧条目挤不进=读位停走异常信号；账本持有）
    private int _diagPasteFail { get => _ledger.DiagPasteFail; set => _ledger.DiagPasteFail = value; }   // vc116 补盲：窗内贴屏失败数（条目过全闸却没出画=零产出黑洞账；账本持有）
    private int _diagBurstCount;                         // 窗内涌帧闸命中数（vc118 刀2）
    private int _diagSettleSkip;                         // 窗内资格线拦下帧数（vc118 刀2，按帧去重）
    private int _diagEnqueueFail;                        // 窗内贴屏队入队败对数（vc112 刀二：合成完入队被拒=池槽白烧，账面可见）
    private long _memcSettleSkipSeq;                     // 资格线拦下去重序号（vc118 刀2）
    private long _allocSec;                              // vc83 两层分配：秒窗戳（跨秒重置第二层排名线）
    private float _allocLayer2Min;                       // vc83 两层分配：本秒已拿第 2 帧对的最低变化分（排名准入线）
    private int _layer2Debt;                             // vc83 两层分配：第 2 帧欠账（低分让出顺延，高分对来领）
    private int _allocExtraSide;                         // vc83 两层落位：第 2 轮帧换边账（秒内轮流落前/后半格，摊匀节奏）
    private long _diagLastPasteDelayMs { get => _ledger.DiagLastPasteDelayMs; set => _ledger.DiagLastPasteDelayMs = value; } // 最近一次贴屏实际延迟（now−due；账本持有）
    private bool _collapseLogged;                   // 塌档在账旗（沿触发：进塌档亮一次，出塌档复旗，不每窗刷屏）


    /// <summary>vc96 刀1（一秒一插一结算·整链收账）：秒界整链结算（渲染线程采集沿调）。
    /// 12-30 真机查实修正（老板令「落」）：资格线不再每秒抬——原每秒把 _settleSeq 抬到当前采集计数，
    /// 而 ME 工作窗=帧龄 800-1000ms，逐行推导只有每秒前 200ms 采集的帧够得着窗且在线后，约 80% 帧对被
    /// 静默拦掉=插帧归零主缺陷。修正：资格线只在换源/链重建时立（FreeMemcResources 清零），秒界只做
    /// ②读回缓冲——RIFE 腿 PBO 在途旗清+栅栏删（MEMC 腿无 PBO，防御性清账）。
    /// 跨秒歪账防护由对判据 seq 连续+InterpPairMaxGapMs 跨空档不插兜底，不靠资格线。
    /// 拆除项：SAD 基线（核验闸第一道随读回链删）、ME 在飞核验槽标坏（无核验账可标）、贴屏等账拍数（等账段已删）。</summary>
    private void SettleChainAccounts()
    {
        if (_interpPboPending is not null) // 读回缓冲：在途旗清+栅栏删（MEMC 腿激活时该账为空，防御性清）
        {
            for (int i = 0; i < _interpPboPending.Length; i++)
            {
                _interpPboPending[i] = false;
                if (_interpFence![i] != 0) { try { GLES30.GlDeleteSync(_interpFence[i]); } catch { } _interpFence[i] = 0; }
            }
        }
    }


    /// <summary>RGBA8 源分辨率纹理（捕获/合成输出公用建法：LINEAR 过滤+CLAMP_TO_EDGE）。</summary>
    private static int MakeRgbaTex(int w, int h)
    {
        int[] tex = new int[1];
        GLES20.GlGenTextures(1, tex, 0);
        GLES20.GlBindTexture(GLES20.GlTexture2d, tex[0]);
        GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, w, h, 0, GlRgba, GlUnsignedByte, null);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlLinear);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlLinear);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapS, GLES20.GlClampToEdge);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapT, GLES20.GlClampToEdge);
        GLES20.GlBindTexture(GLES20.GlTexture2d, 0);
        return tex[0];
    }














    /// <summary>ME 墙钟分布（vc85：P50/P95——均值被长尾掩盖，分位数直接见排队真凶）。</summary>
    private (double p50, double p95) MeWallP50P95()
    {
        if (_diagWallCount == 0) return (0, 0);
        var arr = new double[_diagWallCount];
        Array.Copy(_diagWallBuf, arr, _diagWallCount);
        Array.Sort(arr);
        return (arr[arr.Length / 2], arr[Math.Max(0, (int)Math.Ceiling(arr.Length * 0.95) - 1)]);
    }
}