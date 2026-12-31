using System;
using Android.App;
using Android.OS;
using Android.Views;

namespace TaoAura.Video;

/// <summary>
/// TaoAura 画质引擎总控（方案 02 图1 第四层·视频半边）：探测判档一次、独立开关、
/// 按档位创建视频挂点（HDR/画质增强）。不参与取流、不参与换台决策；
/// 创建失败一律降级直出，播放永不被引擎挡住。
/// </summary>
public sealed class AuraVideoEngine
{
    public static AuraVideoEngine Current { get; } = new();

    private AuraTier _tier = AuraTier.DirectOut;
    private AuraDeviceCapabilities _caps = default;

    /// <summary>帧加工站（分树改造 2026-12-05，老板令「共享底层只留中性缝」）：解码后先过站加工、
    /// 再走音画质引擎收尾；站内任何异常只跳过加工，帧照常走引擎管线——不允许直出，必须走引擎。
    /// 共享底层只认 IAuraFrameStage 中性接缝，实现全在版本侧模块；
    /// 不装配=FrameStage=null，管线逐帧判空直出，包内零版本特有代码。</summary>
    public IAuraFrameStage? FrameStage { get; private set; }

    /// <summary>宿主注入帧加工站（有站版本装配时调；不装配=站恒空=直出）。</summary>
    public void AttachFrameStage(IAuraFrameStage stage) => FrameStage = stage;

    /// <summary>画质引擎独立开关（方案 09-M4：可独立开关；持久化由宿主偏好管）。默认关=直出（老板 2026-12-01 令：引擎稳定前不接用户画面）。</summary>
    public bool HdrEnabled { get; set; } = false;

    /// <summary>引擎上岗证（老板 2026-12-01 令：引擎测试做透做通、全测通过前不接用户画面）。
    /// 未认证=false：宿主偏好即使存了「开」也强制直出，防真机残留旧开关把病引擎接回画面。</summary>
    public static bool Certified { get; set; } = false;

    /// <summary>云测判档强制（排除法单点轮专用，2026-12-07）：非空=跳过自动判档直接用指定档位。
    /// 模拟器无 HDR 屏/高档 GPU，自动判档恒直出，单点轮靠宿主预置档指定档位逐项排除。</summary>
    public static AuraTier? TierOverride { get; set; }

    /// <summary>HDR 屏探测值（2026-12-20 老板令「SDR转HDR常开底座」直连口）：常开底座只认
    /// 驱动 PQ 输出支持+HDR 屏两项探测，不再经旧判档阶梯转手——判档哪环落假都不拖累底座。</summary>
    public static bool HdrScreenDetected => Current._caps.HdrScreen;

    // —— 画质读数账口（vc56 移植，vc59 精修口径）：管线静态账直通，壳层读数取数 ——
    public static bool InterpOn => AuraVideoPipeline.InterpOn;
    public static float InterpOutFps => AuraVideoPipeline.InterpOutFps;
    public static long InterpLastPasteMs => AuraVideoPipeline.InterpLastPasteMs;
    public static int ContentSecFrames => AuraVideoPipeline.ContentSecFrames;       // vc93 刀二：内容秒账（读数=正播那一秒的实际帧数）
    public static long ContentSecStampMs => AuraVideoPipeline.ContentSecStampMs;    // vc93 刀二：内容秒账新鲜度判据
    public static int SrOutW => AuraVideoPipeline.SrOutW;                           // 老板 12-30 令「读数按分辨率显示」：超分出口实际宽
    public static int SrOutH => AuraVideoPipeline.SrOutH;                           // 超分出口实际高
    public static long SrOutStampMs => AuraVideoPipeline.SrOutStampMs;              // 超分出口账新鲜度判据

    /// <summary>源色彩传输特征（⑬真 HDR 通路，2026-12-08 老板令「拉到最高 设备上自适应」）：
    /// MediaFormat.ColorTransfer 原值（6=PQ/ST2084、7=HLG、1=SDR sRGB、0=未知），内核解码回调灌入，
    /// 管线逐帧消费判 HDR 输出面；直出态也记账（接线在 Enabled 判前）。</summary>
    private static int _sourceColorTransfer;
    public static int SourceColorTransfer => System.Threading.Volatile.Read(ref _sourceColorTransfer);
    public static void SetSourceColorTransfer(int transfer) => System.Threading.Volatile.Write(ref _sourceColorTransfer, transfer);

    /// <summary>源色彩空间标记（⑭色彩空间标记核对，2026-12-08 老板令 21 项）：MediaFormat.ColorStandard 原值
    /// （1=BT709、6=BT2020），内核帧元数据回调灌入，管线核对与传输特征标记的配对一致性（一次性落账）。</summary>
    private static int _sourceColorSpace;
    public static int SourceColorSpace => System.Threading.Volatile.Read(ref _sourceColorSpace);
    public static void SetSourceColorSpace(int colorSpace) => System.Threading.Volatile.Write(ref _sourceColorSpace, colorSpace);

    /// <summary>播放缓冲存货（毫秒，⑱缓冲水位联动，2026-12-08 老板令 21 项）：内核缓冲快照灌入，
    /// 留作水位联动判据（超分插帧链已删）；0=无读数（不判低水位，防误降）。</summary>
    private static long _bufferLevelMs;
    public static long BufferLevelMs => System.Threading.Volatile.Read(ref _bufferLevelMs);
    public static void SetBufferLevelMs(long ms) => System.Threading.Volatile.Write(ref _bufferLevelMs, ms);

    /// <summary>分片装载脉冲（分片加工站，老板 2026-12-30 令）：内核每取完一片媒体块，壳层接线灌一拍，
    /// 管线据此到点结算上一片、开新片时钟（伸缩式片长时钟=片长）。引擎关=无订阅零开销。</summary>
    public static event EventHandler? SegmentPulse;
    public static void NotifySegmentLoaded() => SegmentPulse?.Invoke(null, EventArgs.Empty);

    /// <summary>当前档位（诊断页读数用）。</summary>
    public AuraTier Tier => _tier;

    /// <summary>设备屏幕真实分辨率（系统实读，无人为上限；加工输出目标与画质读数取数口，
    /// 老板 2026-12-04 六条拍板令「加工目标跟设备屏幕真实分辨率走，8K 也照追」）。</summary>
    public static int DisplayW { get; private set; } = 1280;
    public static int DisplayH { get; private set; } = 720;

    /// <summary>设备屏幕真实刷新率（系统实读支持档最大值，无人为上限，165Hz 也照追；
    /// 画质读数取数口，同令）。</summary>
    public static float DisplayRefresh { get; private set; } = 60f;

    /// <summary>屏幕目标已由宿主首装账灌入（DeviceCaps 首装读一次落盘口径，老板 2026-12-04 令
    /// 「首装读设备能力的边可以直接用，没必要每次去读」）：true=ProbeDisplay 直读兜底不再重复跑。</summary>
    public static bool DisplayProbed { get; private set; }

    /// <summary>宿主灌屏幕目标（首装账优先路径）：端壳从 DeviceCaps 取长短边+刷新率灌入，
    /// 引擎不再读设备；灌入即视为已探测。</summary>
    public static void SetDisplayTarget(int width, int height, float refresh)
    {
        if (width > 0 && height > 0)
        {
            DisplayW = width; DisplayH = height;
            AuraVideoPipeline.StageOutW = width; AuraVideoPipeline.StageOutH = height;
            SetSrCap(width, height);
        }
        if (refresh > 0) DisplayRefresh = refresh;
        DisplayProbed = true;
    }

    /// <summary>加工输出封顶（老板 2026-12-08 03:5x 令「分辨率 8K 封顶」+「全部设备自适应」）：
    /// 封顶盒=8K（7680x4320），输出保持源宽高比等比放大，钳在封顶盒内；
    /// 帧率跟设备最大刷新率走（DisplayRefresh 自适应 pacing），无人为上限。</summary>
    public static int SrCapW { get; private set; }
    public static int SrCapH { get; private set; }

    /// <summary>超分链平台开关（超帧超分方案稿落点 05）：默认关，宿主按端置位。
    /// 老板令 2026-12-21 晚「先只出手机端看效果」：手机端置位，电视端不置位（代码含能力）。</summary>
    public static bool SrUpscaleEnabled { get; private set; }

    /// <summary>批插档平台开关（方案稿落点 09）：默认关，与超分链同批置位。</summary>
    public static bool BatchInterpEnabled { get; private set; }

    /// <summary>宿主置位超分与批插链（一次置位，两端各自决定；不置位=链路零开销直通）。</summary>
    public static void SetUpscaleChainsEnabled(bool sr, bool interp)
    {
        SrUpscaleEnabled = sr;
        BatchInterpEnabled = interp;
    }

    /// <summary>插帧后端（引擎侧选路，老板 2026-12-26 令「要跟手机版做兼容落在引擎侧
    /// 根据真机类型能力选择不同的执行路径」）：按真机能力分档选执行路径，壳层不传端别。</summary>
    public enum AuraInterpBackend
    {
        /// <summary>插帧链关闭（平台开关未置位）。</summary>
        None,
        /// <summary>现有 NPU/GPU 腿：ANVIL（NPU）优先、RIFE（ncnn Vulkan）回退——手机口径。</summary>
        Npu,
        /// <summary>GPU 运动补偿插帧腿（GLES31 计算，零 NPU 零模型资产）——电视口径。</summary>
        GpuMemc,
    }

    /// <summary>
    /// 当前插帧后端（懒判，随装配账就绪）：ANVIL SoC 在册=NPU 腿（最优先，4824111 线不动）；
    /// vc108 治本（2026-12-30 老板令「123都要」）：MEMC 腿零读回（画面全程 GPU 流转）优先于 RIFE——
    /// RIFE 整帧 GPU→CPU 读回干在渲染线程，弱机实锤 1080p 约 1s/帧吃死出画（vc107 真机台账）；
    /// ES 3.1+ 计算可用即走 MEMC，RIFE 降为 MEMC 腿挂时的回退（腿级降级账在管线侧）。
    /// 判据全在引擎侧能力账，壳层只置平台开关。
    /// </summary>
    public static AuraInterpBackend InterpBackend
    {
        get
        {
            if (!BatchInterpEnabled) return AuraInterpBackend.None;
            if (AuraAnvilInterop.Soc is not null) return AuraInterpBackend.Npu;
            if (AuraMemcPass.Gles31ComputeAvailable) return AuraInterpBackend.GpuMemc;
            return AuraRifeInterop.Available ? AuraInterpBackend.Npu : AuraInterpBackend.GpuMemc;
        }
    }

    /// <summary>8K 封顶盒常量（老板 2026-12-08 令）：分辨率上限不随屏幕走，统一 7680x4320。</summary>
    public const int Cap8KW = 7680;
    public const int Cap8KH = 4320;

    /// <summary>超分出口尺寸（老板 2026-12-30 令「按分辨率超分，按屏幕尺寸挂画」）：超分目的=提升画质细节，
    /// 出口跟真机分辨率走、不被呈现窗口拖小——源长边贴真机屏长边（面板实读账 DisplayW/H，
    /// 如 1264x2780 的 1.5K 屏→长边 2780），保比例；源长边≥屏长边时原尺寸过链（缩小过 EASU+RCAS=超采样抗锯齿）。
    /// 挂画归呈现：窗口只做映射（超分通道画完恢复调用方视口，Output2D 按屏挂画），窗口尺寸不参与超分目标。
    /// 屏幕账未灌（0）时保输入尺寸不猜。</summary>
    public static (int w, int h) SrOutSize(int inW, int inH)
    {
        int panelLong = Math.Max(DisplayW, DisplayH);
        int inLong = Math.Max(inW, inH);
        if (panelLong <= 0 || inLong <= 0 || inLong >= panelLong) return (inW, inH);
        double scale = (double)panelLong / inLong;
        int w = Math.Max(2, (int)(inW * scale) & ~1); // 偶数维（编解码口径）
        int h = Math.Max(2, (int)(inH * scale) & ~1);
        return (w, h);
    }

    private static void SetSrCap(int width, int height)
    {
        // 8K 封顶（老板令）：不再用「屏+0.5K」口径，统一 8K 盒；width/height 参数保留兼容旧调用签名
        _ = width; _ = height;
        SrCapW = Cap8KW;
        SrCapH = Cap8KH;
    }

    /// <summary>探测与判档（启动时一次，主线程；运行中不反复探测）。</summary>
    public void Initialize(Activity activity)
    {
        _caps = AuraDeviceProbe.Probe(activity);
        _tier = TierOverride ?? AuraTierPolicy.Decide(_caps);
        ProbeDisplay(activity);
        // 加工站判档（分树 2026-12-05）：判档随站实现走（版本侧宿主装配时经站 Initialize 完成），
        // 共享底层不摸站内部——不装配版本此处零引用零分支。
        // 日志瘦身令 2026-12-06：判档/屏幕实读属启动正常进展，不落账（实读失败保底仍落账）
    }

    /// <summary>屏幕实读（兜底路径，老板 2026-12-04 令「首装账直接用，没必要每次去读」）：
    /// 宿主已灌首装账（DisplayProbed=true）即跳过；未灌才直读——分辨率取窗口真实度量
    /// （API30+ CurrentWindowMetrics，兜底 Display.GetRealMetrics），刷新率取当前值直读；任何异常保底值不外溢。
    /// 读数落 AuraVideoPipeline.StageOutW/H（加工输出目标）。</summary>
    private static void ProbeDisplay(Activity activity)
    {
        if (DisplayProbed) return; // 首装账已灌，不重复读设备
        try
        {
            int w = 0, h = 0;
            if (OperatingSystem.IsAndroidVersionAtLeast(30))
            {
                var metrics = activity.WindowManager?.CurrentWindowMetrics;
                if (metrics is { } wm) { w = wm.Bounds.Width(); h = wm.Bounds.Height(); }
            }
            else
            {
                var dm = new Android.Util.DisplayMetrics();
                activity.WindowManager?.DefaultDisplay?.GetRealMetrics(dm);
                if (dm.WidthPixels > 0) { w = dm.WidthPixels; h = dm.HeightPixels; }
            }
            if (w > 0) { DisplayW = w; DisplayH = h; SetSrCap(DisplayW, DisplayH); }
            float maxRefresh = 0f;
            var disp = OperatingSystem.IsAndroidVersionAtLeast(30) ? activity.Display : activity.WindowManager?.DefaultDisplay;
            // 账跟真走（2026-12-30 老板令）：支持档最大值——当前档在视频场景常被系统降到 60，
            // 旧口径只读当前档，把 120Hz 面板按 60 封顶（插帧名额少六分之五实锤）
            if (disp is { } d && OperatingSystem.IsAndroidVersionAtLeast(23) && d.GetSupportedModes() is { Length: > 0 } modes)
                foreach (var m in modes)
                    if (m.RefreshRate > maxRefresh) maxRefresh = m.RefreshRate;
            if (maxRefresh <= 0 && disp is { } dCur) maxRefresh = dCur.RefreshRate; // 拿不到支持档退当前档
            if (maxRefresh > 0) DisplayRefresh = maxRefresh;
            // 输出目标=屏幕真实分辨率（无人为上限，8K 屏也照追）
            AuraVideoPipeline.StageOutW = DisplayW;
            AuraVideoPipeline.StageOutH = DisplayH;
        }
        catch (Exception ex)
        {
            AuraLog.Info($"[Aura] 屏幕实读失败保底 1280x720@60：{ex.Message}");
        }
    }

    /// <summary>视频挂点工厂（宿主接给内核 VideoSinkFactory）。关闭/直出档/创建失败 → null=直出。</summary>
    private AuraVideoPipeline? _currentPipeline; // 当前挂点（源尺寸账转发口）

    /// <summary>首帧上屏账（12-05 音画同出令）：任一挂点首次成功上屏后置真，音频闸门据此放行；
    /// 新挂点创建时重置（换台/重连=音画重新同出）。宿主经查询委托读（内核不依赖引擎，依赖倒置）。</summary>
    public static bool FirstFrameOnScreen;

    /// <summary>管线首次成功上屏回写（幂等，渲染线程串行调用）。</summary>
    internal static void NoteFirstFrameOnScreen() => System.Threading.Volatile.Write(ref FirstFrameOnScreen, true);

    /// <summary>最近一次视频真实宽高（内核 VideoSizeChanged 账；管线创建时灌入，换源即更新）。</summary>
    public static int LastVideoW { get; private set; }
    public static int LastVideoH { get; private set; }

    /// <summary>灌源视频尺寸（宿主从内核 VideoSizeChanged 转接；老板 2026-12-04 令「源是多少就以多少输入」）：
    /// 记账 + 转发当前挂点（挂点未建时先记账，创建时灌入）。CPU 回退机按 StageInputCap 等比压档（丙令）。</summary>
    public void SetVideoSize(int width, int height)
    {
        if (width < 1 || height < 1) return;
        LastVideoW = width;
        LastVideoH = height;
        (width, height) = ApplyStageInputCap(width, height);
        _currentPipeline?.SetStageSourceSize(width, height);
    }

    /// <summary>加工输入档封顶（丙令数据账）：null=不封顶（GPU 机）；CPU 回退机=(640,360)。宿主装载内核后按 is_gpu 置。</summary>
    public static (int W, int H)? StageInputCap { get; private set; }

    /// <summary>按封顶档等比压输入尺寸（丙令）：GPU 机不设限（源是多少就以多少输入）。</summary>
    private static (int, int) ApplyStageInputCap(int width, int height)
    {
        if (StageInputCap is { } cap && (width > cap.W || height > cap.H))
        {
            double scale = Math.Min((double)cap.W / width, (double)cap.H / height);
            width = Math.Max(1, (int)(width * scale));
            height = Math.Max(1, (int)(height * scale));
        }
        return (width, height);
    }

    /// <summary>置加工输入档封顶（丙令）：置账后按最近源尺寸重推当前挂点（已建挂点也立即生效）。</summary>
    public void SetStageInputCap(int w, int h)
    {
        StageInputCap = (w, h);
        AuraLog.Info($"[Aura] 加工输入档封顶 {w}x{h}（CPU 回退机，丙令）");
        if (LastVideoW > 0 && LastVideoH > 0)
            SetVideoSize(LastVideoW, LastVideoH); // 重推：已建挂点按封顶档重建
    }

    public IAuraVideoSink? CreateVideoSink(Surface target)
    {
        if (!HdrEnabled || !AuraTierPolicy.IsEnhancing(_tier)) return null;
        try
        {
            // 首帧账重置（12-05 音画同出令）：新挂点=新会话，音频闸门重新等首帧上屏
            System.Threading.Volatile.Write(ref FirstFrameOnScreen, false);
            var pipeline = new AuraVideoPipeline(target, _tier, FrameStage);
            _currentPipeline = pipeline;
            if (LastVideoW > 0 && LastVideoH > 0)
            {
                // 会话中途建挂点也带上源尺寸账；直灌同样过封顶档（丙令：CPU 回退机不绕道）
                (var w, var h) = ApplyStageInputCap(LastVideoW, LastVideoH);
                pipeline.SetStageSourceSize(w, h);
            }
            return pipeline;
        }
        catch (Exception ex)
        {
            AuraLog.Info($"[Aura] 视频挂点创建失败降级直出：{ex.Message}");
            return null;
        }
    }
}
