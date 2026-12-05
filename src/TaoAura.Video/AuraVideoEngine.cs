using System;

namespace TaoAura.Video;

/// <summary>
/// TaoAura 画质引擎总控（独立立项改造 2026-12-05：契约终版——设备能力引擎自探、
/// 屏幕账引擎自持、源尺寸从入口流自识别，宿主零灌参；平台度量经探针委托注入，依赖倒置）。
/// 探测判档一次、独立开关、按档位创建视频挂点（HDR/画质增强）。不参与取流、不参与换台决策；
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

    /// <summary>当前档位（诊断页读数用）。</summary>
    public AuraTier Tier => _tier;

    /// <summary>设备屏幕真实分辨率（引擎自探，无人为上限；加工输出目标与画质读数取数口，
    /// 老板 2026-12-04 六条拍板令「加工目标跟设备屏幕真实分辨率走，8K 也照追」）。</summary>
    public static int DisplayW { get; private set; } = 1280;
    public static int DisplayH { get; private set; } = 720;

    /// <summary>设备屏幕真实刷新率（引擎自探支持档最大值，无人为上限，165Hz 也照追；
    /// 插帧目标与画质读数取数口，同令）。</summary>
    public static float DisplayRefresh { get; private set; } = 60f;

    /// <summary>屏幕目标已探测（引擎自探一次落账，运行中不反复探测）。</summary>
    public static bool DisplayProbed { get; private set; }

    /// <summary>加工输出封顶（老板 2026-12-05 令「帧率等于设备最大帧率，分辨率等于最大分辨率加0.5K，源等比」）：
    /// 封顶=屏幕分辨率各边加 0.5K（500px：1080x2376 屏→1580x2876 封顶盒）；
    /// 输出保持源宽高比等比放大，钳在封顶盒内（源×4 超封顶时输入等比收到封顶/4，低清源仍全尺寸跟源）；
    /// 帧率跟设备最大刷新率走，无人为上限（合成目标封顶=屏幕刷新率）。</summary>
    public static int SrCapW { get; private set; }
    public static int SrCapH { get; private set; }

    private static void SetSrCap(int width, int height)
    {
        SrCapW = Math.Max(2, width + 500);
        SrCapH = Math.Max(2, height + 500);
    }

    /// <summary>探测与判档（启动时一次；运行中不反复探测）。
    /// 独立立项改造：不再收 Activity——设备能力与屏幕账经探针委托引擎自探（契约终版口径），
    /// 探针未注入=保守默认档直出，引擎永不因探测失败而挡播放。</summary>
    public void Initialize()
    {
        _caps = AuraDeviceProbeSource.Probe();
        _tier = AuraTierPolicy.Decide(_caps);
        ProbeDisplay();
        // 加工站判档（分树 2026-12-05）：判档随站实现走（版本侧宿主装配时经站 Initialize 完成），
        // 共享底层不摸站内部——不装配版本此处零引用零分支。
        // 日志瘦身令 2026-12-06：判档/屏幕实读属正常流水，不落账
    }

    /// <summary>屏幕自探（引擎自持，端壳依赖切断点①）：经平台探针委托读数；
    /// 未注入或读数失败=保守默认 1280x720@60 不外溢。
    /// 读数落 AuraVideoPipeline.StageOutW/H（加工输出目标）。</summary>
    private static void ProbeDisplay()
    {
        if (DisplayProbed) return; // 已探过，不重复读设备
        try
        {
            if (AuraDeviceProbeSource.ProbeDisplay() is { } d && d.W > 0 && d.H > 0)
            {
                DisplayW = d.W; DisplayH = d.H;
                SetSrCap(DisplayW, DisplayH);
                if (d.Refresh > 0) DisplayRefresh = d.Refresh;
            }
            // 超分输出目标=屏幕真实分辨率（无人为上限，8K 屏也照追）
            AuraVideoPipeline.StageOutW = DisplayW;
            AuraVideoPipeline.StageOutH = DisplayH;
            DisplayProbed = true;
        }
        catch (Exception ex)
        {
            AuraLog.Info($"[Aura] 屏幕实读失败保底 1280x720@60：{ex.Message}");
            DisplayProbed = true;
        }
    }

    /// <summary>视频挂点工厂（宿主接给内核 VideoSinkFactory）。关闭/直出档/创建失败 → null=直出。</summary>
    private AuraVideoPipeline? _currentPipeline; // 当前挂点（源尺寸账转发口）

    /// <summary>最近一次视频真实宽高（引擎从入口流自识别账；管线创建时灌入，换源即更新）。</summary>
    public static int LastVideoW { get; private set; }
    public static int LastVideoH { get; private set; }

    /// <summary>源视频尺寸自识别（端壳依赖切断点②：原「宿主从内核 VideoSizeChanged 转接」改为引擎从入口流识别；
    /// 老板 2026-12-04 令「源是多少就以多少输入」）：记账 + 转发当前挂点（挂点未建时先记账，创建时灌入）。
    /// CPU 回退机按 StageInputCap 等比压档（丙令）。</summary>
    public void SetVideoSize(int width, int height)
    {
        if (width < 1 || height < 1) return;
        LastVideoW = width;
        LastVideoH = height;
        // 解码缓冲钉尺寸（缓冲尺寸保护 2026-12-05 老板批）：按源真实尺寸钉中间面，
        // 在加工输入封顶之前——封顶只管 AI 站输入，解码缓冲必须跟源 1:1
        _currentPipeline?.PinInputBufferSize(width, height);
        (width, height) = ApplyStageInputCap(width, height);
        _currentPipeline?.SetStageSourceSize(width, height);
    }

    /// <summary>加工输入档封顶（丙令数据账）：null=不封顶（GPU 机）；CPU 回退机=(640,360)。引擎按设备能力自置。</summary>
    public static (int W, int H)? StageInputCap { get; private set; }

    /// <summary>首帧上屏账（12-05 音画同出令）：任一挂点首次成功上屏后置真，音频闸门据此放行；
    /// 新挂点创建时重置（换台/重连=音画重新同出）。宿主经查询委托读（内核不依赖引擎，依赖倒置）。</summary>
    public static bool FirstFrameOnScreen;

    /// <summary>管线首次成功上屏回写（幂等，渲染线程串行调用）。</summary>
    internal static void NoteFirstFrameOnScreen() => System.Threading.Volatile.Write(ref FirstFrameOnScreen, true);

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

    /// <summary>视频挂点工厂（端壳依赖切断点③：原收 Android Surface，改收引擎出口面句柄；
    /// 出口面语义由出口契约定义，引擎不引用任何平台视图类型）。关闭/直出档/创建失败 → null=直出。</summary>
    public IAuraVideoSink? CreateVideoSink(IntPtr outputSurfaceHandle)
    {
        if (!HdrEnabled || !AuraTierPolicy.IsEnhancing(_tier)) return null;
        try
        {
            var pipeline = new AuraVideoPipeline(outputSurfaceHandle, _tier, FrameStage);
            _currentPipeline = pipeline;
            // 首帧账重置（12-05 音画同出令）：新挂点=新会话，音频闸门重新等首帧上屏
            System.Threading.Volatile.Write(ref FirstFrameOnScreen, false);
            if (LastVideoW > 0 && LastVideoH > 0)
            {
                // 会话中途建挂点也带上源尺寸账；直灌同样过封顶档（丙令：CPU 回退机不绕道）
                // 解码缓冲钉尺寸（缓冲尺寸保护 2026-12-05 老板批）：新挂点=新纹理，按源真实尺寸先钉
                pipeline.PinInputBufferSize(LastVideoW, LastVideoH);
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

    /// <summary>输出面尺寸变化（转屏/进出小窗，宿主从画面视图尺寸回调转接）：灌给当前挂点，
    /// 出画视口下一拍跟新——原视口只在挂点创建时定死，转屏后画面缩在输出面左下角（真机截图实锤）。</summary>
    public void OnOutputSurfaceResized(int width, int height)
    {
        if (width < 1 || height < 1) return;
        _currentPipeline?.OnOutSurfaceResized(width, height);
    }

    /// <summary>功耗看门狗（方案 07-1：超预算自动降级 局部→全局→旁路直出）。帧耗时超预算时调用。</summary>
    public void ReportOverBudget()
    {
        var next = AuraTierPolicy.Downgrade(_tier);
        if (next != _tier)
        {
            _tier = next;
            AuraLog.Info($"[Aura] 功耗超预算降级 → {_tier}");
        }
    }
}
