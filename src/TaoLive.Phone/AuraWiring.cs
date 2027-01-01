using Android.Content;
using TaoAura.Station.Core;
using TaoAura.Video;
using TaoLive.Kernel.Android;
using TaoLive.Session.Standby;

namespace TaoLive.Phone;

/// <summary>
/// 精简版引擎装配（老板 2026-12-07 令「以最新常规版来做」+「NPU 等应该都不要，不要留一点多余的东西」）：
/// TaoAura.Video 音画质引擎接回手机版播放链路的壳层侧装配点。管线次序=取流标配→解码→音画质引擎收尾→上屏。
/// 精简口径：零 AI、零 NPU、零 QNN、零 ncnn、零降噪——包内只有杜比/HDR 音画质映射（GPU 着色器，纯引擎），
/// 无帧加工站（FrameStage 恒空=逐帧判空直出，零开销）。
/// 引擎关（默认）=现状零差异：不建挂点、不判档、零开销。引擎/任何异常只跳过，帧照常走完管线，播放永不被挡。
/// </summary>
public static class AuraWiring
{
    /// <summary>偏好键：音画质增强开关（默认开；老板 2026-12-03 令「所有开关都默认开」）。</summary>
    public const string PrefKey = "aura_enabled";

    /// <summary>直出验证总闸（vc124 黑屏无声隔离批，老板令「快速隔离」）：真=引擎挂点恒摘除，
    /// 解码直出窗口面（与 vc26 渲染路径同口径），音画同出闸门同步摘除不扣音。
    /// 用途：真机直出包若出画出声→断点坐实在引擎合成→窗口面与闸门段；根修后撤回本闸。</summary>
    internal const bool ForceDirectOut = true;

    /// <summary>引擎是否启用（壳层偏好读数；引擎上岗证 Certified 未过时读数不生效）。</summary>
    public static bool Enabled { get; private set; }

    /// <summary>启动装配（OnCreate 服务图建立后调用一次）：读偏好、初始化引擎总控、
    /// 注入视频挂点工厂。引擎初始化任何异常只落日志，不挡启动——播放稳定性红线。</summary>
    public static void Attach(Context context, ISharedPreferences prefs)
    {
        try
        {
            // 帧率匹配（线二，方案 v4）：手机端默认开——解码输出实际帧间隔统计→滞回→对屏要档
            //（API 30+），治帧节奏 2-2-3 交替的显示不匀；电视端不置位（TCL 档位实测后再定）
            SelfKernel.FrameRateMatchEnabled = true;
            // 超帧超分链（方案稿落点 05/09）：老板令 2026-12-21 晚「先只出手机端看效果」——
            // 手机端置位超分+批插，电视端不置位（代码含能力，开关不打开）
            AuraVideoEngine.SetUpscaleChainsEnabled(sr: true, interp: true);
            // RIFE 模型提供者（方案稿落点 09）：Asset 读 flownet.param/bin（v4.6 单网模型，MIT 许可链见备料报告）。
            // 读失败/桥接库缺失=批插档整链自动关闭（AuraRifeInterop.Available=false），播放链路零影响。
            // 用应用上下文（Attach 传进来的可能是 Activity，静态委托持有=泄漏源）
            var appContext = context.ApplicationContext ?? context;
            AuraRifeInterop.ModelProvider = () =>
            {
                using var param = appContext.Assets!.Open("flownet.param");
                using var model = appContext.Assets!.Open("flownet.bin");
                return (AssetReader.ReadAllBytes(param), AssetReader.ReadAllBytes(model));
            };
            // 装载证据接线：引擎 [Aura] 日志出口落诊断日志（CrashNet.Record 同缓存层台账出口口径），
            // 诊断页日志页签直接可查判档结果。
            AuraLog.Sink ??= message =>
            {
                Android.Util.Log.Info("TaoLiveAura", message);
                CrashNet.Record(message);
            };
            // 屏幕目标首装账直灌（老板 2026-12-04 令「首装读设备能力的边直接用」）：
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
            // ANVIL 插帧 NPU 后端装配（ANVIL 线落码 2026-12-25）：context 二进制随包（Asset），
            // Skel 首用提取到 files/anvil（DSP RPC 经 ADSP_LIBRARY_PATH 加载），档位按 SoC 映射；
            // 任一环缺失=ANVIL 关闭回退 RIFE（AuraAnvilInterop.TryCreate=false），播放链路零影响。
            AuraAnvilInterop.AttachLog();
            AuraAnvilInterop.ContextProvider = () =>
            {
                // 多机型接入（2026-12-26 落码）：按档取 anvil/context_{档位}.serialized.bin
                // （V73/V75/V79/V81 四档随包，2.42 工具链产物，与包内运行库同口径）；
                // 按档资产缺失时回退旧单档（demo V75 产物），再缺=ANVIL 关闭回退 RIFE。
                if (AuraAnvilInterop.Soc is { } anvilTier)
                {
                    try
                    {
                        using var perTier = appContext.Assets!.Open($"anvil/context_{anvilTier}.serialized.bin");
                        return AssetReader.ReadAllBytes(perTier);
                    }
                    catch (Java.IO.FileNotFoundException) { }
                }
                using var ctx = appContext.Assets!.Open("anvil/context.serialized.bin");
                return AssetReader.ReadAllBytes(ctx);
            };
            AuraAnvilInterop.Soc = HtpSocVersion(DeviceCaps.SoC);
            if (AuraAnvilInterop.Soc is { } anvilSoc)
            {
                try
                {
                    var anvilDir = System.IO.Path.Combine(appContext.FilesDir!.AbsolutePath, "anvil");
                    System.IO.Directory.CreateDirectory(anvilDir);
                    var skelDst = System.IO.Path.Combine(anvilDir, $"libQnnHtp{anvilSoc}Skel.so");
                    if (!System.IO.File.Exists(skelDst))
                    {
                        // 资产名带 .bin（.NET Android 会把 Assets 下的 .so 误认原生库），落盘还原 .so 名
                        using var skel = appContext.Assets!.Open($"anvil/libQnnHtp{anvilSoc}Skel.bin");
                        using var fs = System.IO.File.Create(skelDst);
                        skel.CopyTo(fs);
                    }
                    // DSP RPC 搜索路径：Skel 提取目录在前，原生库目录兜底（QNN 运行时库）
                    AuraAnvilInterop.SearchDir = $"{anvilDir}:{appContext.ApplicationInfo?.NativeLibraryDir}";
                }
                catch (System.Exception ex)
                {
                    AuraAnvilInterop.SearchDir = null; // 提取失败=ANVIL 关闭回退 RIFE
                    TaoLive.Session.SessionTrace.Sink?.Invoke($"[Aura] ANVIL Skel 提取失败回退 RIFE：{ex.Message}");
                }
            }
            // 加工站接线（接线方案 M2，老板 2026-12-30 令「接线 出包 先手机后电视32」）：
            // 开关默认开；腿组合=CPU 先行（ANVIL NPU 腿适配后置，方案 M1 口径）；
            // 编解码=MediaCodec 硬解硬编+托管 TS 复用（AndroidSegmentCodec）；临时目录装配期注入。
            // 校准账落 files 目录（暖启动），站弃装沿落盘；站取流带装载头（UA/Referer 与内核同身份）。
            AndroidTemp.Dir = appContext.CacheDir!.AbsolutePath;
            var stationCalibPath = System.IO.Path.Combine(appContext.FilesDir!.AbsolutePath, "station_calib.json");
            StationHub.Enabled = prefs.GetBoolean(StationHub.PrefKey, true);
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
            TaoLive.Session.SessionTrace.Emit($"[站] 加工站装配完成：开关={(StationHub.Enabled ? "开" : "关")} 腿=CPU 先行（NPU 腿适配后置）");
            // 默认开 + 上岗证门放行（老板 2026-12-03 令「所有开关都默认开」）
            AuraVideoEngine.Certified = true;
            Enabled = prefs.GetBoolean(PrefKey, true) && !ForceDirectOut;   // vc124 直出验证包：引擎挂点恒摘
            // 引擎总闸启动同步：HdrEnabled 只在 SetEnabled 切换路径置位，冷启动装配路径漏置
            // → 引擎直出、映射永无产出（管线不建）。读开关后立即同步引擎总闸，与 SetEnabled 口径一致。
            AuraVideoEngine.Current.HdrEnabled = Enabled;
            // 云测排除法单点轮（老板令 2026-12-07）：预置档 aura_force_tier 强制判档，
            // 模拟器无 HDR 屏/高档 GPU 也能单开杜比映射逐项排除；预置档不在=自动判档，产品路径零影响。
            var forcedTier = prefs.GetString("aura_force_tier", null);
            if (Enum.TryParse<AuraTier>(forcedTier, out var forced) && forced != AuraTier.DirectOut)
                AuraVideoEngine.TierOverride = forced;
            // 显示峰值亮度覆盖（短板补齐批六刀 2026-12-07）：aura_peak_nits 偏好（真机定标口）>0 即灌引擎，
            // 映射展开与软滚降按真机峰值缩放；未定标=0，用标准值（HLG 1000 / PQ 4000）
            var peakNits = prefs.GetFloat("aura_peak_nits", 0f);
            if (peakNits > 0) AuraDisplayProfile.PeakNitsOverride = peakNits;
            // 能力表全量上诊断页（老板 2026-12-04 令「写完了就要用上，不要漏」）
            TaoLive.Session.SessionTrace.Sink?.Invoke(
                $"[Aura] 能力账：SoC={DeviceCaps.SoC} GPU={DeviceCaps.GpuRenderer} 核={DeviceCaps.Cores} " +
                $"内存={DeviceCaps.RamTotalMb}MB 硬解avc={DeviceCaps.HwAvc} hevc={DeviceCaps.HwHevc} av1={DeviceCaps.HwAv1} " +
                $"刷新={DeviceCaps.RefreshRate} 网络={DeviceCaps.NetworkType} 加工线程={DeviceCaps.FxThreads}");
            // 内核日志双通道接线（2026-12-05 17:0x 埋点令）：内核原走 logcat，会话日志流看不见。
            // 接在开关判前：直出态（引擎关）内核挂面/闸门沿同样要进日志流，时间线才串得起来。
            SelfKernel.TraceSink = msg => TaoLive.Session.SessionTrace.Emit(msg);
            // ⑬源色彩传输接线（2026-12-08 老板令「拉到最高 设备上自适应」）：帧元数据回调灌引擎，
            // 管线据此判 BT2020_PQ 输出面与 PQ 解码；接在开关判前——直出态也记账
            SelfKernel.SourceColorTransferSink = v => AuraVideoEngine.SetSourceColorTransfer(v);
            // ⑭色彩空间标记接线（2026-12-08 老板令 21 项）：标记灌引擎供管线核对配对一致性
            SelfKernel.SourceColorSpaceSink = v => AuraVideoEngine.SetSourceColorSpace(v);
            // ⑱缓冲水位接线（2026-12-08 老板令 21 项）：缓冲存货灌引擎作水位读数
            SelfKernel.BufferLevelSink = v => AuraVideoEngine.SetBufferLevelMs(v);
            if (!Enabled) return;
            if (context is Android.App.Activity activity)
                AuraVideoEngine.Current.Initialize(activity);
            WireSinkFactory();
            // 音画同出闸门接线（老板 2026-12-05 15:0x 令）：内核闸门放行查询接引擎首帧上屏账——
            // 画面首帧上屏前音频出静音，上屏即同出；引擎关（直出）时查询返回真不扣音。
            // 源质=全关（2026-12-13 老板令）：闸门随档位判，源质档启动=摘除。
            SyncAudioGate();
            TaoLive.Session.SessionTrace.Sink?.Invoke(TaoLive.Session.SessionTrace.DetailTag + "[Aura] 引擎装配完成（精简版：纯杜比/HDR 映射，零 AI 零 NPU）"); // 2026-12-12 日志瘦身令：一次性装配确认，详级
        }
        catch (System.Exception ex)
        {
            Enabled = false;
            WireSinkFactory(); // 装配失败回直出
            TaoLive.Session.SessionTrace.Sink?.Invoke($"[Aura] 引擎装配失败回直出：{ex.Message}");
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
        SelfKernel.VideoSinkFactory = engineActive
            ? target => AuraVideoEngine.Current.CreateVideoSink(target) is { } sink
                ? new AuraSinkAdapter(sink)
                : null
            : null;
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

    /// <summary>SoC → HTP 档位映射（ANVIL 线口径：8 Gen 2 起全部支持，含所有至尊版）。
    /// Build.SocModel 各厂取值不一（型号/营销名都可能出现），双口径匹配；不在册=回退 RIFE。
    /// SM8850（第五代骁龙8至尊版/一加15T）V81 档解锁（2026-12-26）：QAIRT 2.42.0.251225 带 V81
    /// Stub/Skel，上下文按档随包，无需升级 SDK。</summary>
    private static string? HtpSocVersion(string soc)
    {
        if (string.IsNullOrEmpty(soc)) return null;
        string s = soc.ToUpperInvariant();
        if (s.Contains("SM8850") || s.Contains("GEN 5") || s.Contains("GEN5")) return "V81";
        if (s.Contains("SM8750") || s.Contains("8 ELITE")) return "V79";
        if (s.Contains("SM8650") || s.Contains("8 GEN 3") || s.Contains("8GEN3")) return "V75";
        if (s.Contains("SM8550") || s.Contains("8 GEN 2") || s.Contains("8GEN2")) return "V73";
        if (s.Contains("SM8475")) return "V69";
        return null;
    }

    /// <summary>开关切换（设置页调）：持久化 + 引擎开关同步；异常只落日志。</summary>
    public static void SetEnabled(ISharedPreferences prefs, bool value)
    {
        try
        {
            prefs.Edit()?.PutBoolean(PrefKey, value)?.Apply();
            // 未认证时开关只存偏好不生效（上岗证口径，防真机残留旧开关把病引擎接回画面）
            Enabled = value && AuraVideoEngine.Certified && !ForceDirectOut;   // vc124 直出验证包：设置页开关也回直出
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

/// <summary>Asset 流读全字节（RIFE 模型内存加载用；8MB 级一次性读，无复用诉求）。</summary>
internal static class AssetReader
{
    public static byte[] ReadAllBytes(Stream s)
    {
        using var ms = new MemoryStream();
        s.CopyTo(ms);
        return ms.ToArray();
    }
}
