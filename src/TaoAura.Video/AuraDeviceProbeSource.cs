// 引擎自持设备探测（2026-12-05 独立立项：端壳依赖切断点①②④）。
// 契约终版：设备能力引擎自探、屏幕账引擎自持、源尺寸从入口流自识别——宿主零灌参。
// 安卓实现侧经平台探针委托注入（依赖倒置），纯逻辑半边零平台依赖。

namespace TaoAura.Video;

/// <summary>设备能力探针委托：平台壳在装配时注入实现，引擎不引用任何平台类型。</summary>
public static class AuraDeviceProbeSource
{
    /// <summary>平台探测实现（安卓壳注入；未注入=引擎按保守默认档直出，永不炸）。</summary>
    public static Func<AuraDeviceCapabilities>? ProbeImpl { get; set; }

    /// <summary>屏幕度量委托：返回 (宽, 高, 刷新率)；未注入或返回 null=用保守默认。</summary>
    public static Func<(int W, int H, float Refresh)?>? DisplayImpl { get; set; }

    internal static AuraDeviceCapabilities Probe()
        => ProbeImpl?.Invoke() ?? default;

    internal static (int W, int H, float Refresh)? ProbeDisplay()
        => DisplayImpl?.Invoke();
}
