using Android.Content;
using TaoAura.Video;
using TaoLive.Kernel.Android;

namespace TaoLive.Phone;

/// <summary>
/// 实弹接入装配 partial（画质引擎独立项目 2026-12-05，老板令「全绿了就可以做实弹接入测试」）：
/// 本副本=TaoLive 1.0 常规版实弹副本（原件只读零改动，改码只在副本）。
/// 内核档案=常规版 1.0 播放内核（taolive-regular，AuraKernelProfiles 在班档案）。
/// 引擎为第二通道：宿主保留原「源→内核」通道，内核装载失败/模型缺失一律关站直通，播放永不被挡。
/// </summary>
public static partial class AuraWiring
{
    /// <summary>最近一次内核装载结论（诊断页直读；装载失败原因不用翻日志）。</summary>
    public static string LastAttachNote { get; private set; } = "装载中";

    /// <summary>实弹内核档案名（对齐 AuraKernelProfiles 在班档案；静态核对口径=档案识别在班）。</summary>
    public const string KernelProfileName = "taolive-regular";

    /// <summary>AI 判档账接线：账本落 taolive_prefs:caps_ai_profile，EMA 更新，判档时读账修正起步档
    /// （老板 2026-12-04 令「落设备能力表、可更新、越用越准」）。</summary>
    static partial void WireStageProfile(ISharedPreferences prefs)
    {
        TaoAura.Video.AuraAiProfile.Wire(
            load: () => prefs.GetString("caps_ai_profile", null),
            save: s => prefs.Edit()?.PutString("caps_ai_profile", s)?.Apply());
        TaoAura.Video.AuraAiEnhancer.ProfileReporter = TaoAura.Video.AuraAiProfile.Report;
    }

    /// <summary>音频挂点工厂接线（2026-12-06 实弹音频接线批，自 AI 版树移植）：开关开且站在班才注入处理器工厂；
    /// 关/不在班=null=不注入零开销直通（C2 口径，与视频挂点工厂依赖倒置同构）。</summary>
    static partial void WireAudioFactory()
    {
        ExoPlayerKernel.AudioProcessorFactory = TaoAi.TaoAiAudioWire.ProcessorFactory(Enabled);
    }

    /// <summary>
    /// 实弹原生内核装载（按 TaoAura.Video.Native/JNI_BRIDGE.md 签名）：模型资产随包落位后装载。
    /// </summary>
    static partial void TryAttachStageKernel(Context context)
    {
        try
        {
            // 模拟器环境门（云测实锤 2026-12-04：x86_64 云模拟器靠 ARM 翻译层跑 arm64 内核，
            // ncnn 推理翻译执行极慢，AI 站开=CPU 打满=主线程饿死 ANR；真机不受影响）。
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
                LastAttachNote = "模拟器环境不装载";
                TaoLive.Session.SessionTrace.Sink?.Invoke("[Aura] 模拟器环境（x86 翻译层），实弹内核不装载，帧直通引擎");
                return;
            }
            // 模型资产随包：Assets/taoai_models 清单动态枚举，首启落位 FilesDir 后装载内核
            var assetDir = System.IO.Path.Combine(context.FilesDir?.AbsolutePath ?? ".", "taoai_models");
            if (!TryExtractModelAssets(context, assetDir))
            {
                LastAttachNote = "模型资产落位失败";
                TaoLive.Session.SessionTrace.Sink?.Invoke("[Aura] 实弹模型资产落位失败，站关，帧直通引擎");
                return;
            }
            // 装载方式收口（2026-12-04 装载失败排查）：System.load 绝对路径直装（不走类加载器找库路径，
            // 确定性装载）；目录异常才回退类内 LoadLibrary，异常统一落账。
            string nativeDir = context.ApplicationInfo?.NativeLibraryDir ?? "";
            string libPath = System.IO.Path.Combine(nativeDir, "libtaoai.so");
            if (!string.IsNullOrEmpty(nativeDir) && System.IO.File.Exists(libPath))
                TaoAi.TaoAiKernelJni.LoadNative(libPath);
            else
                TaoAi.TaoAiKernelJni.LoadLibrary("taoai"); // 兜底：目录异常时走类内 LoadLibrary（异常统一落账）
            var kernel = new TaoAi.TaoAiKernelJni(); // 所有权移交 AI 站（站释放时统一 Dispose，此处不 using）
            if (!kernel.Init(assetDir, DeviceCaps.FxThreads))
            {
                LastAttachNote = "内核初始化失败（nativeInit=false）";
                TaoLive.Session.SessionTrace.Sink?.Invoke("[Aura] 实弹内核初始化失败，站关，帧直通引擎");
                return;
            }
            // 经中性接缝注入（引擎 Initialize 先以探针判档，宿主装载成功后重判开站）；
            // 设备能力统一走首装表（老板 2026-12-04 令「有这个表就统一用这个表，不要到处都去单独获取」）
            var engine = AuraVideoEngine.Current;
            string? soc = string.IsNullOrEmpty(DeviceCaps.SoC) ? null : DeviceCaps.SoC;
            string? gpuRenderer = string.IsNullOrEmpty(DeviceCaps.GpuRenderer) ? null : DeviceCaps.GpuRenderer;
            var enhancer = new AuraAiEnhancer(); // 站实例由引擎 FrameStage 持有（站释放时统一 Dispose）
            enhancer.Initialize(socModel: soc, gpuRenderer: gpuRenderer,
                totalMemBytes: DeviceCaps.RamTotalMb * 1024L * 1024L, cpuCores: DeviceCaps.Cores, nativeKernel: kernel);
            enhancer.OnModelAssetsReady(true);
            engine.AttachFrameStage(enhancer);
            // 音频站装载（2026-12-06 实弹音频接线批，自 AI 版树移植，老板令「全部都要补」）：
            // DFN3 三件 ctx 随包落位后装载，失败只关音频增强（直通留痕），不挡视频 AI 站。
            // 辅助矩阵不在位=内核自生成口径（真机复验以文件为准）。
            TaoAi.TaoAiAudioWire.TryInit(assetDir, System.IO.Path.Combine(assetDir, "deepfilter-auxiliary.bin"), nativeDir);
            WireAudioFactory();
            LastAttachNote = "装载完成";
            TaoLive.Session.SessionTrace.Sink?.Invoke("[Aura] 实弹原生内核装载完成，站开（内核档案=taolive-regular）");
        }
        catch (System.Exception ex)
        {
            LastAttachNote = $"装载异常：{ex.Message}";
            TaoLive.Session.SessionTrace.Sink?.Invoke($"[Aura] 实弹原生内核未装载（站关，帧直通引擎）：{ex.Message}");
        }
    }

    /// <summary>模型资产落位（随包口径）：Assets/taoai_models 目录动态枚举逐个落到 FilesDir/taoai_models，
    /// 已在位且字节数一致者跳过（升级换模型按大小差异自动覆盖）。任何异常=false，站关。</summary>
    private static bool TryExtractModelAssets(Context context, string assetDir)
    {
        try
        {
            var assets = context.Assets;
            if (assets == null) return false;
            var names = assets.List("taoai_models");
            if (names == null || names.Length == 0) return false;
            System.IO.Directory.CreateDirectory(assetDir);
            foreach (var name in names)
            {
                if (string.IsNullOrEmpty(name)) continue;
                var rel = $"taoai_models/{name}";
                var target = System.IO.Path.Combine(assetDir, name);
                // 真机实锤（2026-12-04 老板日志）：资产流不可定位，Stream.Length 抛 NotSupportedException
                // → 落位恒败。长度探测改走 OpenFd（未压缩资产拿原长，快路径跳过）；
                // 拿不到（压缩资产）整读内存取长比对，同长跳过、异长整写覆盖。
                long? fdLen = null;
                try { using var fd = assets.OpenFd(rel); fdLen = fd?.Length; } catch { /* 压缩资产无 fd，走整读 */ }
                if (fdLen is long len && len > 0)
                {
                    if (System.IO.File.Exists(target) && new System.IO.FileInfo(target).Length == len) continue;
                    using var src = assets.Open(rel);
                    using var dst = System.IO.File.Create(target);
                    src.CopyTo(dst);
                    continue;
                }
                using var src2 = assets.Open(rel);
                using var ms = new System.IO.MemoryStream();
                src2.CopyTo(ms);
                if (System.IO.File.Exists(target) && new System.IO.FileInfo(target).Length == ms.Length) continue;
                System.IO.File.WriteAllBytes(target, ms.ToArray());
            }
            return true;
        }
        catch (System.Exception ex)
        {
            TaoLive.Session.SessionTrace.Sink?.Invoke($"[Aura] 模型资产落位异常：{ex.Message}");
            return false;
        }
    }
}
