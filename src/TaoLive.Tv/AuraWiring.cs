using Android.Content;
using Android.OS;
using TaoAura.Station.Core;
using TaoAura.Video;
using TaoLive.Kernel.Android;
using TaoLive.Session.Standby;

namespace TaoLive.Tv;

/// <summary>
/// 精简版引擎装配·电视端（老板 2026-12-07 令「以最新常规版来做」+「NPU 等应该都不要，不要留一点多余的东西」）：
/// TaoAura.Video 音画质引擎接电视版播放链路的壳层侧装配点，一比一对齐手机端 AuraWiring——
/// 管线次序=取流标配→解码→音画质引擎收尾→上屏。
/// 精简口径：零 AI、零 NPU、零 QNN、零 ncnn、零降噪——包内只有杜比/HDR 音画质映射（GPU 着色器，纯引擎），
/// 无帧加工站（FrameStage 恒空=逐帧判空直出，零开销）。
/// 引擎关（默认）=现状零差异：不建挂点、不判档、零开销。引擎/任何异常只跳过，帧照常走完管线，播放永不被挡。
/// </summary>
public static class AuraWiring
{
    /// <summary>偏好键：音画质增强开关（默认开；老板 2026-12-04 00:54 令「所有端所有版本功能开关全部默认开」）。</summary>
    public const string PrefKey = "aura_enabled";

    /// <summary>引擎是否启用（壳层偏好读数；引擎上岗证 Certified 未过时读数不生效）。</summary>
    public static bool Enabled { get; private set; }
    internal static string? LastAssemblyNote; // vc113 诊断补盲：装配期异常注记（类型+消息+栈顶），播放期工厂判关读数可见

    /// <summary>启动装配（OnCreate 服务图建立后调用一次）：读偏好、初始化引擎总控、
    /// 注入视频挂点工厂。引擎初始化任何异常只落日志，不挡启动——播放稳定性红线。</summary>
    public static void Attach(Context context, ISharedPreferences prefs)
    {
        try
        {
            // 帧率九条之八（2026-12-20 老板令）：电视端同开帧率匹配——匹配器按解码输出实际帧间隔
            // 统计+滞回（48 帧窗/5 秒稳定）才对屏要档，即「按屏幕实测开档」口径；失败静默不挡播放
            SelfKernel.FrameRateMatchEnabled = true;
            // 电视三令（老板 2026-12-30「电视版也是一样 超分跟屏幕分辨率挂钩 读数按超分后的分辨率计算显示
            // 帧数是超帧后的真实总帧数」）：覆盖 12-28「电视版全面剔除超分超帧」旧令——两链重开；
            // 超分出口按分辨率超分、按屏幕尺寸挂画（引擎 SrOutSize 口径），选路运行时探测自动回退。
            AuraVideoEngine.SetUpscaleChainsEnabled(sr: true, interp: true);
            // RIFE 桥与模型资产已移出电视包（12-23 去依赖令，vc109 重新对齐）；桥接库缺失=RIFE 腿自动关闭，降 MEMC GLES 腿。
            // 加工站接线（接线方案 M2 电视侧补落，老板 2026-12-30 令「接线 出包 先手机后电视32」；
            // 2026-12-30 真机实锤 vc103 引擎全程没跑=本接线漏落，站不在岗装载走共享水原路）：
            // 腿=CPU 先行（方案 M1 口径，GPU MEMC 站腿后置）；编解码=AndroidSegmentCodec；
            // 校准账落 files 暖启动，站弃装沿落盘；站取流带装载头（UA/Referer 与内核同身份）。
            // 电视默认关（2026-12-30 TCL 真机实锤 vc106：CPU 站链扛不动 1080p 实时，供帧约 1 对/秒
            // 拖死播放成 PPT，引擎 RIFE/MEMC 腿被上游掐死一单未跑——站退位回共享水原路，
            // 插帧交引擎 GPU 腿；站吞吐闸与 GPU 站腿就位后再重开）。
            AndroidTemp.Dir = context.CacheDir!.AbsolutePath;
            var stationCalibPath = System.IO.Path.Combine(context.FilesDir!.AbsolutePath, "station_calib.json");
            StationHub.Enabled = prefs.GetBoolean(StationHub.PrefKey, false);
            StationHub.ProxyFactory = (upstream, headers) =>
            {
                var engine = new StationEngine(new AndroidSegmentCodec(), new CpuSrLeg(), new CpuInterpLeg(),
                    msg => TaoLive.Session.SessionTrace.Emit(msg, detail: true));
                // 水位提前量口径（老板 2026-12-30 令「按这个口径落码」）：加工钟=片长+可用水位，
                // 水位读数=内核缓冲快照（SelfKernel.BufferLevelSink 灌入）；水位≤下限闸回片长（实时对拍）。
                engine.BufferLevelMsProvider = () => AuraVideoEngine.BufferLevelMs;
                try
                {
                    if (System.IO.File.Exists(stationCalibPath))
                        engine.LoadCalibration(System.IO.File.ReadAllText(stationCalibPath));
                }
                catch (System.Exception calEx) { TaoLive.Session.SessionTrace.Emit($"[站] 校准账读取失败按冷启走：{calEx.Message}"); }
                var proxy = new StationProxy(engine, upstream, headers);
                proxy.Disposed += () =>
                {
                    try { System.IO.File.WriteAllText(stationCalibPath, engine.ExportCalibration()); } catch { }
                };
                return proxy;
            };
            TaoLive.Session.SessionTrace.Emit($"[站] 加工站装配完成：开关={(StationHub.Enabled ? "开" : "关")} 腿=CPU 先行（GPU MEMC 站腿后置）");
            // 装载证据接线：引擎 [Aura] 日志出口落诊断日志（CrashNet.Record 同缓存层台账出口口径），
            // 诊断页日志页签直接可查判档结果。
            AuraLog.Sink ??= message =>
            {
                Android.Util.Log.Info("TaoLiveAura", message);
                CrashNet.Record(message);
            };
            // 屏幕目标首装账直灌（老板 2026-12-04 令，电视端同步手机）：DeviceCaps 首装采一次落盘，
            // 这里取长短边+刷新率灌引擎（按当前方向取对应边），引擎不再读设备
            DeviceCaps.EnsureLoaded(context);
            if (DeviceCaps.Loaded && DeviceCaps.ScreenShortSide > 0 && DeviceCaps.ScreenLongSide > 0)
            {
                bool landscape = context.Resources?.Configuration?.Orientation == Android.Content.Res.Orientation.Landscape;
                int dw = landscape ? DeviceCaps.ScreenLongSide : DeviceCaps.ScreenShortSide;
                int dh = landscape ? DeviceCaps.ScreenShortSide : DeviceCaps.ScreenLongSide;
                AuraVideoEngine.SetDisplayTarget(dw, dh, DeviceCaps.RefreshRate);
            }
            // 默认开（vc132 恢复，老板令「全量ok出画，引擎全程在链上」）：引擎路径黑屏根因已定案
            // （vc130 手机探针+vc132 出口锁8bit定案=10bit EGL 窗口面合成器不合成），
            // vc132 出口面锁 8bit 实证路径，引擎恢复默认在链上。
            AuraVideoEngine.Certified = true;
            Enabled = prefs.GetBoolean(PrefKey, true);
            // 引擎总闸启动同步（2026-12-04 真机实锤 SM8850，电视端同步手机修）：HdrEnabled 只在
            // SetEnabled 切换路径置位，冷启动装配路径漏置 → 引擎直出、映射永无产出。
            AuraVideoEngine.Current.HdrEnabled = Enabled;
            // 云测排除法单点轮（老板令 2026-12-07）：预置档 aura_force_tier 强制判档，
            // 模拟器无 HDR 屏/高档 GPU 也能单开杜比映射逐项排除；预置档不在=自动判档，产品路径零影响。
            var forcedTier = prefs.GetString("aura_force_tier", null);
            if (Enum.TryParse<AuraTier>(forcedTier, out var forced) && forced != AuraTier.DirectOut)
                AuraVideoEngine.TierOverride = forced;
            // 云机/模拟器判档兜底（vc113 插帧专项云测实锤：云机无 HDR 屏 → 判档恒直出 → 引擎工厂判关 →
            // MEMC 链整链不启动，插帧专项云测无账可对）。模拟器指纹识别强制 HdrGlobal，
            // 产品路径零影响（真机指纹不命中）；aura_force_tier 预置档优先级更高，在班时不重复置。
            if (AuraVideoEngine.TierOverride is null && IsEmulator)
            {
                AuraVideoEngine.TierOverride = AuraTier.HdrGlobal;
                TaoLive.Session.SessionTrace.Sink?.Invoke("[Aura] 模拟器判档兜底：云机无 HDR 屏，强制 HdrGlobal（插帧专项云测专用，真机零影响）");
            }
            // 显示峰值亮度覆盖（短板补齐批六刀 2026-12-07，与手机端一致）：aura_peak_nits 偏好（真机定标口）>0 即灌引擎，
            // 映射展开与软滚降按真机峰值缩放；未定标=0，用标准值（HLG 1000 / PQ 4000）
            var peakNits = prefs.GetFloat("aura_peak_nits", 0f);
            if (peakNits > 0) AuraDisplayProfile.PeakNitsOverride = peakNits;
            // 能力表全量上诊断页（老板 2026-12-04 令「写完了就要用上，不要漏」，电视端同步手机）
            TaoLive.Session.SessionTrace.Sink?.Invoke(
                $"[Aura] 能力账：SoC={DeviceCaps.SoC} GPU={DeviceCaps.GpuRenderer} 核={DeviceCaps.Cores} " +
                $"内存={DeviceCaps.RamTotalMb}MB 加工线程={DeviceCaps.FxThreads}");
            // 内核日志双通道接线（2026-12-05 17:0x 埋点令，电视端同步手机）
            SelfKernel.TraceSink = msg => TaoLive.Session.SessionTrace.Emit(msg);
            // ⑬源色彩传输接线（2026-12-08 老板令「拉到最高 设备上自适应」，电视端同步手机）：帧元数据回调灌引擎，
            // 管线据此判 BT2020_PQ 输出面与 PQ 解码；接在开关判前——直出态也记账
            SelfKernel.SourceColorTransferSink = v => AuraVideoEngine.SetSourceColorTransfer(v);
            // ⑭色彩空间标记接线（2026-12-08 老板令 21 项，电视端同步手机）：标记灌引擎供管线核对配对一致性
            SelfKernel.SourceColorSpaceSink = v => AuraVideoEngine.SetSourceColorSpace(v);
            // ⑱缓冲水位接线（2026-12-08 老板令 21 项，电视端同步手机）：缓冲存货灌引擎作水位读数
            SelfKernel.BufferLevelSink = v => AuraVideoEngine.SetBufferLevelMs(v);
            if (!Enabled) return;
            if (context is Android.App.Activity activity)
                AuraVideoEngine.Current.Initialize(activity);
            WireSinkFactory();
            // 音画同出闸门接线（老板 2026-12-05 15:0x 令，电视端同步手机；源质=全关 2026-12-13 令随档位判）
            SyncAudioGate();
            TaoLive.Session.SessionTrace.Sink?.Invoke(TaoLive.Session.SessionTrace.DetailTag + "[Aura] 引擎装配完成（精简版：纯杜比/HDR 映射，零 AI 零 NPU）"); // 2026-12-12 日志瘦身令：一次性装配确认，详级
        }
        catch (System.Exception ex)
        {
            Enabled = false;
            // vc113 诊断补盲刀1：装配期异常完整注记（类型+消息+栈顶一行），播放期工厂判关读数可见——
            // 装配期账行走 Sink 时序在接线前全被吞，异常从此有处可查
            LastAssemblyNote = $"{ex.GetType().Name}: {ex.Message} @ {(ex.StackTrace is { } st ? st.Split('\n')[0].Trim() : "无栈")}";
            WireSinkFactory(); // 装配失败回直出
            TaoLive.Session.SessionTrace.Emit($"[Aura] 引擎装配失败回直出：{ex.Message}");
        }
    }

    /// <summary>
    /// 视频挂点工厂注入（内核只认接口不认引擎实现，依赖倒置）：引擎开=解码输出经引擎管线
    /// （音画质引擎收尾→上屏）；关=工厂置空=直出（现状口径）。挂点创建失败由内核降级直出。
    /// </summary>
    private static void WireSinkFactory()
    {
        // 源质档接轻过手（老板 2026-12-21 令，覆盖 12-13「源质=全关」旧口径）：源质档保持挂点在班，
        // 解码帧经零加工直通口（统计直通一段上屏，uniforms 全中性）由节拍器上屏——源质享受变化分拍数
        // 分配与静止帧吸收的节奏控制；代价=每帧一次轻搬运+约一帧延迟（老板已拍板接受）。
        // 引擎总开关关=工厂置空=直出（现状口径不变）。
        bool engineActive = Enabled;
        // vc113 诊断补盲刀2/刀3：关分支不再静默置空——播放期第一现场亮判关读数（Enabled+装配注）；
        // 开分支 CreateVideoSink 返回空（自检未过/档位直出）与工厂整体判关从此分得开
        SelfKernel.VideoSinkFactory = engineActive
            ? (Func<global::Android.Views.Surface, IEngineVideoSink?>)(target =>
            {
                if (AuraVideoEngine.Current.CreateVideoSink(target) is { } sink)
                    return new AuraSinkAdapter(sink);
                TaoLive.Session.SessionTrace.Emit("[Aura] CreateVideoSink 返回空（自检未过/档位直出）");
                return null;
            })
            : (Func<global::Android.Views.Surface, IEngineVideoSink?>)(target =>
            {
                TaoLive.Session.SessionTrace.Emit($"[Aura] 工厂判关读数：Enabled={Enabled}，装配注={LastAssemblyNote ?? "无"}");
                return null;
            });
    }

    /// <summary>云机/模拟器指纹（vc113 插帧专项云测）：仅用于判档兜底，真机一律 false。</summary>
    private static bool IsEmulator
    {
        get
        {
            var fp = Build.Fingerprint ?? "";
            var prod = Build.Product ?? "";
            return fp.Contains("emulator", StringComparison.OrdinalIgnoreCase) ||
                   fp.Contains("generic", StringComparison.OrdinalIgnoreCase) ||
                   prod.Contains("emulator", StringComparison.OrdinalIgnoreCase) ||
                   prod.Contains("sdk_gphone", StringComparison.OrdinalIgnoreCase);
        }
    }

    /// <summary>音画同出闸门查询同步（引擎在班=挂首帧账；关=摘除，否则音频白扣）。
    /// 引擎在班判据与 WireSinkFactory 同口径：总开关开（源质档轻过手在班，2026-12-21 令）。</summary>
    private static void SyncAudioGate()
    {
        bool engineActive = Enabled;
        SelfKernel.AudioGateQuery = engineActive
            ? (Func<bool>?)(() => AuraVideoEngine.FirstFrameOnScreen)
            : null;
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
            // 音画同出闸门查询随引擎开关同步（引擎关=无首帧账，查询必须摘除，否则音频白扣）
            SyncAudioGate();
            WireSinkFactory();
        }
        catch (System.Exception ex)
        {
            TaoLive.Session.SessionTrace.Sink?.Invoke($"[Aura] 开关切换异常：{ex.Message}");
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
    public bool StageBusy => sink.StageBusy;
    public bool BypassActive => sink.BypassActive;
    public Action<global::Android.Views.Surface?>? BypassSwitch
    {
        get => sink.BypassSwitch;
        set => sink.BypassSwitch = value;
    } // 2138 班甲：忙≠死，内核探针据此放宽心跳判据
    public event Action? FrameArrived
    {
        add => sink.FrameArrived += value;
        remove => sink.FrameArrived -= value;
    }
    public event Action? FirstFrameOut
    {
        add => sink.FirstFrameOut += value;
        remove => sink.FirstFrameOut -= value;
    }
    public void NotifySourceChanged() => sink.NotifySourceChanged(); // vc87 换源沿：旧台的水不入新台（老板令）
    public void Dispose() => sink.Dispose();
}
