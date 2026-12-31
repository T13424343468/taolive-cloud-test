using TaoLive.Session;
using TaoLive.Model;
using Xunit;

namespace TaoLive.Tests;

/// <summary>
/// 页签口径回归护栏（2026-12-31 按现行口径重写；旧稿停在 12-03 口径，副本4重铺后枚举收敛未跟）：
/// 老板 2026-12-12 令「真实分类四类一一对应」——央视/卫视/海外各归各，地方收编城市台与自有源；
/// 分类枚举注释口径：Cctv=央视（CCTV/CGTN/中国教育电视台），Satellite=真上星，Local=省市级非上星。
/// 断言先行（编码规范一.10）：什么输入、什么预期，逐条落明。
/// </summary>
public class ListTabFilterTests
{
    private static Channel Ch(int n, string name, ChannelCategory cat) => new()
    {
        Number = n, Name = name, Category = cat, SourceId = $"src{n}",
        SourceEndpoints = { new SourceEndpoint($"http://s{n}/live.m3u8", SourceKind.Cdn, 0) },
    };

    private static readonly Channel[] Sample =
    {
        Ch(1, "CCTV1综合", ChannelCategory.Cctv),
        Ch(2, "CGTN纪录", ChannelCategory.Cctv),   // 12-03 令「CGTN 归央视」，枚举收敛后同属 Cctv
        Ch(3, "CETV-1", ChannelCategory.Cctv),     // 中国教育电视台归央视（枚举注释口径）
        Ch(4, "浙江卫视", ChannelCategory.Satellite),
        Ch(5, "杭州综合", ChannelCategory.Local),
        Ch(6, "我的自有台", ChannelCategory.UserSource),
        Ch(7, "TVBS", ChannelCategory.Overseas),
        Ch(8, "VoA TV China", ChannelCategory.Overseas),
        Ch(9, "CCTV风云剧场", ChannelCategory.Cctv), // 12-03 令：CCTV 开头专项台归央视
    };

    private static bool Always(Channel _) => true;

    [Fact]
    public void Overseas_Tab_OverseasOnly()
    {
        var got = ListTabs.Filter(ListTabs.Tab.Overseas, Sample, Always);
        // 断言：海外页签只收真海外台（12-12 令四类一一对应，专项/教育台不再兜入海外）。
        Assert.Equal(
            new HashSet<string> { "TVBS", "VoA TV China" },
            got.Select(c => c.Name).ToHashSet());
        // 断言：央视（含专项/教育）/卫视/地方不混入海外页签。
        Assert.DoesNotContain(got, c => c.Category is not ChannelCategory.Overseas);
    }

    [Fact]
    public void Overseas_Tab_ExcludesCctvNamedChannels_CctvTab_IncludesThem()
    {
        // 12-03 令延续：CCTV 开头的频道（风云剧场等央视专版）在海外页签绝迹、归央视。
        var overseas = ListTabs.Filter(ListTabs.Tab.Overseas, Sample, Always);
        // 断言：海外页签不含任何 CCTV 开头的台。
        Assert.DoesNotContain(overseas, c => c.Name.StartsWith("CCTV", StringComparison.OrdinalIgnoreCase));

        var cctv = ListTabs.Filter(ListTabs.Tab.Cctv, Sample, Always);
        // 断言：央视页签含 CCTV 开头的专项台（CCTV风云剧场），且排在本类央视台之后（按频道表原序缀后）。
        Assert.Contains("CCTV风云剧场", cctv.Select(c => c.Name));
        Assert.True(cctv.First(c => c.Name == "CCTV1综合").Number < cctv.First(c => c.Name == "CCTV风云剧场").Number);
    }

    [Fact]
    public void Satellite_Tab_SatelliteOnly_Local_Tab_LocalAndUserSource()
    {
        // 断言：卫视页签只留真上星台（12-12 令一一对应）。
        var sat = ListTabs.Filter(ListTabs.Tab.Satellite, Sample, Always);
        Assert.Equal(["浙江卫视"], sat.Select(c => c.Name));

        // 断言：地方台页签收编城市台与自有源（12-12 令「地方收编城市台与自有源」）。
        var local = ListTabs.Filter(ListTabs.Tab.Local, Sample, Always);
        Assert.Equal(["杭州综合", "我的自有台"], local.Select(c => c.Name));
    }

    [Fact]
    public void Cctv_Tab_IncludesCgtnEduSpecial_All_Tab_ReturnsEverything()
    {
        // 断言：央视页签含 CGTN/教育台/CCTV 专项台（枚举注释口径：CCTV/CGTN/中国教育电视台）。
        var cctv = ListTabs.Filter(ListTabs.Tab.Cctv, Sample, Always);
        Assert.Equal(["CCTV1综合", "CGTN纪录", "CETV-1", "CCTV风云剧场"], cctv.Select(c => c.Name));

        // 断言：全部页签原序全量返回。
        var all = ListTabs.Filter(ListTabs.Tab.All, Sample, Always);
        Assert.Equal(Sample.Length, all.Count);
    }

    [Fact]
    public void NextTab_Cycle_EnumOrder()
    {
        // 断言：页签循环顺序 全部→收藏→央视→卫视→海外→地方（枚举序即行序），地方后回全部。
        Assert.Equal(ListTabs.Tab.Favorite, ListTabs.NextTab(ListTabs.Tab.All, rightward: true));
        Assert.Equal(ListTabs.Tab.Local, ListTabs.NextTab(ListTabs.Tab.Overseas, rightward: true));
        Assert.Equal(ListTabs.Tab.All, ListTabs.NextTab(ListTabs.Tab.Local, rightward: true));
    }
}
