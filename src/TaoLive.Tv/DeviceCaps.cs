using Android.App;
using Android.Content;
using Android.OS;

namespace TaoLive.Tv;

/// <summary>
/// 设备能力表（手机端同款首装表，电视端 2026-12-04 对齐；老板令「有这个表就统一用这个表，不要到处都去单独获取」）：
/// - 首装首启采集一次落盘（taolive_prefs: caps_* 键组），以后每次启动只读这一次盘灌进本静态类，
///   整个打开-关闭生命周期用内存这份，随处可用不再读设备；
/// - 电视端先收 AI 判档所需芯片字段（SoC/核数/内存/GPU 名），屏幕口径由 UiScale 底账负责不在此表；
/// - 存档走逐字段偏好键（不走 JSON 反射序列化：裁剪环境下反射元数据不可靠）。
/// </summary>
public static class DeviceCaps
{
    // —— 系统与芯片（AI 判档底账） ——
    public static int SdkInt { get; private set; }
    public static string Manufacturer { get; private set; } = "";
    public static string Model { get; private set; } = "";
    public static string SoC { get; private set; } = "";
    public static int Cores { get; private set; }
    public static long RamTotalMb { get; private set; }
    public static string GpuRenderer { get; private set; } = "";

    /// <summary>AI 推理线程数（老板 2026-12-04 令「线程自适应偏激进，默认可以跑到6成以上，只要不会卡设备」，电视端同步手机）：
    /// 按核数六成向上取整，2~6 封顶；扛不住由调速器降档兜底。派生自 Cores，不单独落盘。</summary>
    public static int AiThreads => Math.Clamp((int)Math.Ceiling(Math.Max(1, Cores) * 0.6), 2, 6);

    public static bool Loaded { get; private set; }

    /// <summary>启动装载（整个生命周期只此一次盘读）：存档在→灌静态类；不在→现采一次落盘再灌。</summary>
    public static void EnsureLoaded(Context ctx)
    {
        if (Loaded) return;
        var prefs = ctx.GetSharedPreferences("taolive_prefs", FileCreationMode.Private)!;
        if (prefs.GetBoolean("caps_saved", false))
        {
            SdkInt = prefs.GetInt("caps_sdk", 0);
            Manufacturer = prefs.GetString("caps_mfr", "") ?? "";
            Model = prefs.GetString("caps_model", "") ?? "";
            SoC = prefs.GetString("caps_soc", "") ?? "";
            Cores = prefs.GetInt("caps_cores", 0);
            RamTotalMb = prefs.GetLong("caps_ram", 0);
            GpuRenderer = prefs.GetString("caps_gpu", "") ?? "";
            // 芯片/GPU 字段空缺（旧存档无此键）回落现采补档：AI 判档底账，宁可补也不带病用
            if (string.IsNullOrEmpty(SoC) || string.IsNullOrEmpty(GpuRenderer))
            {
                var fix = Capture();
                if (string.IsNullOrEmpty(SoC)) SoC = fix.SoC;
                if (string.IsNullOrEmpty(GpuRenderer)) GpuRenderer = fix.GpuRenderer;
                Persist(prefs, SoC, GpuRenderer);
            }
        }
        else
        {
            var dto = Capture(); // 首装首启：采集一次直接持久化
            Apply(dto);
            Persist(prefs, dto.SoC, dto.GpuRenderer);
        }
        Loaded = true;
    }

    private static CapsDto Capture()
    {
        var dto = new CapsDto
        {
            SdkInt = (int)Build.VERSION.SdkInt,
            Manufacturer = Build.Manufacturer ?? "",
            Model = Build.Model ?? "",
            SoC = OperatingSystem.IsAndroidVersionAtLeast(31) && !string.IsNullOrEmpty(Build.SocModel)
                ? Build.SocModel
                : (!string.IsNullOrEmpty(Build.Hardware) ? Build.Hardware : (Build.Board ?? "")),
            Cores = System.Environment.ProcessorCount,
        };
        try
        {
            var mi = new ActivityManager.MemoryInfo();
            var am = (ActivityManager?)Android.App.Application.Context.GetSystemService(Context.ActivityService);
            am?.GetMemoryInfo(mi);
            dto.RamTotalMb = mi.TotalMem / (1024 * 1024);
        }
        catch { dto.RamTotalMb = 0; }
        try { dto.GpuRenderer = Android.Opengl.GLES10.GlGetString(0x1F01) ?? ""; } // 0x1F01=GL_RENDERER（Xamarin 未绑常量，用原值）
        catch { dto.GpuRenderer = ""; }
        return dto;
    }

    private static void Persist(ISharedPreferences prefs, string soc, string gpu)
    {
        var e = prefs.Edit()!;
        e.PutBoolean("caps_saved", true);
        e.PutInt("caps_sdk", SdkInt);
        e.PutString("caps_mfr", Manufacturer);
        e.PutString("caps_model", Model);
        e.PutString("caps_soc", soc);
        e.PutInt("caps_cores", Cores);
        e.PutLong("caps_ram", RamTotalMb);
        e.PutString("caps_gpu", gpu);
        e.Apply();
    }

    private static void Apply(CapsDto d)
    {
        SdkInt = d.SdkInt;
        Manufacturer = d.Manufacturer;
        Model = d.Model;
        SoC = d.SoC;
        Cores = d.Cores;
        RamTotalMb = d.RamTotalMb;
        GpuRenderer = d.GpuRenderer;
    }

    private sealed class CapsDto
    {
        public int SdkInt;
        public string Manufacturer = "";
        public string Model = "";
        public string SoC = "";
        public int Cores;
        public long RamTotalMb;
        public string GpuRenderer = "";
    }
}
