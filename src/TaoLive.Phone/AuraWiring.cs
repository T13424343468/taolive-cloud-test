using Android.Content;
using TaoAura.Video;
using TaoLive.Kernel.Android;

namespace TaoLive.Phone;

/// <summary>
/// 引擎接入班（老板 2026-12-03 令第二阶段）：TaoAura.Video（含 AI 优化站）接回手机版播放链路的
/// 壳层侧装配点。管线次序=取流标配→解码→AI 优化→音画质引擎收尾→上屏；铁律=不允许直出必须走引擎，
/// 引擎/AI 任何异常只跳过对应站，帧照常走完管线，播放永不被挡。
/// 引擎关（默认）=现状零差异：不建挂点、不判档、零开销。
/// AI 版基线纠偏批（2026-12-03 老板令「拿历史版本去做」）：自旧仓 AuraWiring.cs 移植，
/// 挂点工厂改接新一代内核 ExoPlayerKernel.VideoSinkFactory（旧仓 ExoPlayerPlayer 同口径）。
/// </summary>
public static class AuraWiring
{
    /// <summary>偏好键：音画质增强开关（默认开；AI 版评估分支老板 2026-12-03 令「所有开关都默认开」）。</summary>
    public const string PrefKey = "aura_enabled";

    /// <summary>引擎是否启用（壳层偏好读数；引擎上岗证 Certified 未过时读数不生效）。</summary>
    public static bool Enabled { get; private set; }

    /// <summary>启动装配（OnCreate 服务图建立后调用一次）：读偏好、初始化引擎总控（含 AI 站判档）、
    /// 注入视频挂点工厂、装载 AI 原生内核。
    /// 引擎初始化任何异常只落日志，不挡启动——播放稳定性红线。</summary>
    public static void Attach(Context context, ISharedPreferences prefs)
    {
        try
        {
            // AI 装载证据接线（2026-12-04 死线对账单第 4 步）：引擎 [AuraAI] 日志出口全仓只有 Win 接了，
            // 手机/TV 不接则云上/真机 logcat 永远查不到装载证据。
            // 2026-12-04 六条拍板令「诊断入口抓判档日志」：[AuraAI] 判档/升降档台账同步落诊断日志
            //（CrashNet.Record 同缓存层台账出口口径），诊断页日志页签直接可查判档结果。
            AuraLog.Sink ??= message =>
            {
                Android.Util.Log.Info("TaoLiveAura", message);
                CrashNet.Record(message);
            };
            // 屏幕目标首装账直灌（老板 2026-12-04 令「首装读设备能力的边直接用，没必要每次去读」）：
            // DeviceCaps 首装采一次落盘，这里取长短边+刷新率灌引擎（按当前方向取对应边），
            // 引擎不再读设备；首装账未装载才走引擎兜底直读（ProbeDisplay）
            DeviceCaps.EnsureLoaded(context);
            if (DeviceCaps.Loaded && DeviceCaps.ScreenShortSide > 0 && DeviceCaps.ScreenLongSide > 0)
            {
                bool landscape = context.Resources?.Configuration?.Orientation == Android.Content.Res.Orientation.Landscape;
                int dw = landscape ? DeviceCaps.ScreenLongSide : DeviceCaps.ScreenShortSide;
                int dh = landscape ? DeviceCaps.ScreenShortSide : DeviceCaps.ScreenLongSide;
                AuraVideoEngine.SetDisplayTarget(dw, dh, DeviceCaps.RefreshRate);
            }
            // AI 版评估分支（老板 2026-12-03 令「所有开关都默认开」）：默认开 + 上岗证门在本分支放行
            // （主线 vc 口径不变：主线仍默认关且未认证不生效；本分支为 AI 真机评估专用）
            AuraVideoEngine.Certified = true;
            Enabled = prefs.GetBoolean(PrefKey, true);
            if (!Enabled) return;
            if (context is Android.App.Activity activity)
                AuraVideoEngine.Current.Initialize(activity);
            WireSinkFactory();
            // R1 修复（2026-12-04 令）：AI 内核装载（模型落位+LoadLibrary+Init）是重 IO，挪后台线程——
            // 主线程只装配挂点工厂，装载完成沿经 AiEnhancer.Initialize 重判开站，不挡启动首帧。
            _ = System.Threading.Tasks.Task.Run(() => TryAttachAiKernel(context));
            TaoLive.Session.SessionTrace.Sink?.Invoke("[Aura] 引擎装配完成（含 AI 优化站）");
        }
        catch (System.Exception ex)
        {
            Enabled = false;
            WireSinkFactory();
            TaoLive.Session.SessionTrace.Sink?.Invoke($"[Aura] 引擎装配失败回直出：{ex.Message}");
        }
    }

    /// <summary>开关切换（设置页调）：持久化 + 引擎开关同步；异常只落日志。</summary>
    public static void SetEnabled(ISharedPreferences prefs, bool value)
    {
        try
        {
            prefs.Edit()?.PutBoolean(PrefKey, value)?.Apply();
            // 未认证时开关只存偏好不生效（上岗证口径，防真机残留旧开关把病引擎接回画面）
            Enabled = value && AuraVideoEngine.Certified;
            AuraVideoEngine.Current.HdrEnabled = Enabled;
            WireSinkFactory();
        }
        catch (System.Exception ex)
        {
            TaoLive.Session.SessionTrace.Sink?.Invoke($"[Aura] 开关切换异常：{ex.Message}");
        }
    }

    /// <summary>
    /// 视频挂点工厂注入（内核只认接口不认引擎实现，依赖倒置）：引擎开=解码输出经引擎管线
    /// （AI 优化→音画质收尾→上屏）；关=工厂置空=直出（现状口径）。挂点创建失败由内核降级直出。
    /// </summary>
    private static void WireSinkFactory()
    {
        ExoPlayerKernel.VideoSinkFactory = Enabled
            ? target => AuraVideoEngine.Current.CreateVideoSink(target) is { } sink
                ? new AuraSinkAdapter(sink)
                : null
            : null;
    }

    /// <summary>模型资产落位（随包口径）：把 Assets/taoai_models 清单逐个落到 FilesDir/taoai_models，
    /// 已在位且字节数一致者跳过（升级换模型按大小差异自动覆盖）。任何异常=false，AI 站关。</summary>
    private static bool TryExtractModelAssets(Context context, string assetDir)
    {
        try
        {
            string[] files =
            [
                "realesr-animevideov3-x4-int8.param", "realesr-animevideov3-x4-int8.bin",
                "realesr-animevideov3-x4.param", "realesr-animevideov3-x4.bin",
                "flownet.param", "flownet.bin",
            ];
            System.IO.Directory.CreateDirectory(assetDir);
            using var assets = context.Assets;
            if (assets == null) return false;
            foreach (var name in files)
            {
                var target = System.IO.Path.Combine(assetDir, name);
                using var src = assets.Open($"taoai_models/{name}");
                long expected = src.Length;
                if (System.IO.File.Exists(target) && new System.IO.FileInfo(target).Length == expected) continue;
                using var dst = System.IO.File.Create(target);
                src.CopyTo(dst);
            }
            return true;
        }
        catch (System.Exception ex)
        {
            TaoLive.Session.SessionTrace.Sink?.Invoke($"[Aura] 模型资产落位异常：{ex.Message}");
            return false;
        }
    }

    /// <summary>
    /// AI 原生内核装载（按 TaoAura.Video.Native/JNI_BRIDGE.md 签名）：模型资产随包落位后装载。
    /// </summary>
    private static void TryAttachAiKernel(Context context)
    {
        try
        {
            // 模拟器环境门（云测实锤 2026-12-04：x86_64 云模拟器靠 ARM 翻译层跑 arm64 内核，
            // ncnn 推理翻译执行极慢，AI 站开=CPU 打满=主线程饿死 ANR；真机不受影响）。
            // 模拟器直接跳过 AI 装载，AI 站关帧直通引擎。
            var abi = Android.OS.Build.SupportedAbis;
            bool emulator = false;
            if (abi != null)
            {
                foreach (var a in abi)
                {
                    if (a == "x86_64" || a == "x86") { emulator = true; break; }
                }
            }
            if (emulator)
            {
                TaoLive.Session.SessionTrace.Sink?.Invoke("[Aura] 模拟器环境（x86 翻译层），AI 内核不装载，AI 站关帧直通引擎");
                return;
            }
            // 模型资产随包（老板 2026-12-03 令 1.1 批）：Assets/taoai_models 首启落位 FilesDir 后装载内核
            var assetDir = System.IO.Path.Combine(context.FilesDir?.AbsolutePath ?? ".", "taoai_models");
            if (!TryExtractModelAssets(context, assetDir))
            {
                TaoLive.Session.SessionTrace.Sink?.Invoke("[Aura] AI 模型资产落位失败，AI 站关，帧直通引擎");
                return;
            }
            Java.Lang.JavaSystem.LoadLibrary("taoai"); // libtaoai.so 随包（NDK 产物；缺=AI 关，播放不受影响）
            var kernel = new TaoAiKernelJni(); // 所有权移交 AI 站（站释放时统一 Dispose，此处不 using）
            if (!kernel.Init(assetDir))
            {
                TaoLive.Session.SessionTrace.Sink?.Invoke("[Aura] AI 内核初始化失败，AI 站关，帧直通引擎");
                return;
            }
            // 经公开接缝注入（引擎 Initialize 先以 null 判档，宿主装载成功后重判开站）
            var engine = AuraVideoEngine.Current;
            string? soc = null;
            try { if (OperatingSystem.IsAndroidVersionAtLeast(31)) soc = Android.OS.Build.SocModel; } catch { soc = null; }
            engine.AiEnhancer.Initialize(socModel: soc, gpuRenderer: null, totalMemBytes: 0, cpuCores: 0, nativeKernel: kernel);
            engine.AiEnhancer.OnModelAssetsReady(true);
            TaoLive.Session.SessionTrace.Sink?.Invoke("[Aura] AI 原生内核装载完成，AI 站开");
        }
        catch (System.Exception ex)
        {
            TaoLive.Session.SessionTrace.Sink?.Invoke($"[Aura] AI 原生内核未装载（AI 站关，帧直通引擎）：{ex.Message}");
        }
    }
}

/// <summary>引擎挂点适配器：IAuraVideoSink → IEngineVideoSink（内核只认接口不认引擎实现，依赖倒置）。</summary>
internal sealed class AuraSinkAdapter(IAuraVideoSink sink) : IEngineVideoSink
{
    public Android.Views.Surface InputSurface => sink.InputSurface;
    public void SetOutputSurface(Android.Views.Surface? target) => sink.SetOutputSurface(target);
    public bool IsFailed => sink.IsFailed;
    public long HeartbeatAgeMs => sink.HeartbeatAgeMs;
    public void Dispose() => sink.Dispose();
}
