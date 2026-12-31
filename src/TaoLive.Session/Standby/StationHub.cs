using TaoAura.Station.Core;

namespace TaoLive.Session.Standby;

/// <summary>
/// 加工站接线枢纽（接线方案 M2，老板 2026-12-30 令「接线 出包 先手机后电视32」）：
/// 会话层只认本枢纽，不认设备腿实现（依赖倒置，同 WireSinkFactory 口径）。
/// 腿组合由宿主（Phone=MediaCodec+CPU，TV=CPU）经 ProxyFactory 注入；
/// 开关关或工厂未注入=站不在岗，装载走共享水/直连原路，零差异。
/// 站代理与共享水代理择一：站在岗时主装载指站代理（上游加工），共享水让路；
/// 站起失败回共享水原路（起播永不被挡）。
/// </summary>
public static class StationHub
{
    /// <summary>偏好键：加工站开关（默认开，老板 2026-12-03 令「所有开关都默认开」同口径）。</summary>
    public const string PrefKey = "station_enabled";

    /// <summary>站总开关（宿主装配沿读偏好置位；关=装载原路）。</summary>
    public static bool Enabled { get; set; }

    /// <summary>
    /// 站代理工厂（宿主注入）：入参=上游流地址（票后真实流）+装载头（UA/Referer 纪律同口径），
    /// 返回未起站的站代理（引擎+腿组合已装配）。返回 null 或抛异常=站不在岗回原路。
    /// </summary>
    public static Func<string, IReadOnlyDictionary<string, string>?, StationProxy?>? ProxyFactory { get; set; }
}
