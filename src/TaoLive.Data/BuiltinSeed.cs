using System.Text.Json;
using TaoLive.Contracts;

namespace TaoLive.Data;

/// <summary>
/// 内置频道种子灌库（SeedBuiltinAsync 实现）。种子文件为 JSON：
/// { "channels": [ { "name":"CCTV-1", "category":"央视", "sources":[ {"url":"...", "type":"hls"} ] } ] }
/// 幂等口径（4.1）：按名称归一（去空格、统一大小写）合并，同名频道不重复入库；已存在频道只补源不覆盖用户处置（停用保持停用）。
/// </summary>
public static class BuiltinSeed
{
    private sealed class SeedSource
    {
        public string Url { get; set; } = "";
        public string Type { get; set; } = "hls";
        /// <summary>取票方式（vc10 修「秒断」根子①）：内置台单的 Web 取票口（央视频 cKey/浙江/贵州/…）
        /// 必须随种子落库——此前种子不带票种，库内 NULL 被当直连放行，API 地址直喂内核秒断全线路。</summary>
        public string? TicketKind { get; set; }
    }

    private sealed class SeedChannel
    {
        public string Name { get; set; } = "";
        public string Category { get; set; } = "其他";
        public string? Logo { get; set; }
        public int SortOrder { get; set; }
        public List<SeedSource> Sources { get; set; } = [];
    }

    private sealed class SeedFile
    {
        public List<SeedChannel> Channels { get; set; } = [];
    }

    public static string NormalizeName(string name)
        => name.Trim().ToUpperInvariant().Replace(" ", "");

    public static async Task ApplyAsync(Db db, string seedJson, CancellationToken ct)
    {
        var seed = JsonSerializer.Deserialize<SeedFile>(seedJson,
            new JsonSerializerOptions { PropertyNameCaseInsensitive = true });
        if (seed?.Channels is null) return;

        var channels = new ChannelRepository(db);
        var sources = new SourceRepository(db);
        var links = new ChannelSourceRepository(db);

        foreach (var sc in seed.Channels)
        {
            if (string.IsNullOrWhiteSpace(sc.Name)) continue;

            var existing = await channels.FindByNameAsync(NormalizeName(sc.Name), ct);
            long channelId;
            if (existing is not null)
            {
                channelId = existing.ChannelId;
                // 用户处置优先：已停用的内置频道不复活。
                if (!existing.Enabled) continue;
            }
            else
            {
                channelId = await channels.InsertAsync(new ChannelEntity
                {
                    Name = sc.Name,
                    Category = sc.Category,
                    LogoPath = sc.Logo,
                    Origin = ChannelOrigin.Builtin,
                    SortOrder = sc.SortOrder,
                    Enabled = true,
                }, ct);
            }

            var priority = (await links.GetByChannelAsync(channelId, ct)).Count;
            foreach (var ss in sc.Sources)
            {
                if (string.IsNullOrWhiteSpace(ss.Url)) continue;
                var src = await sources.FindByUrlAsync(ss.Url, ct);
                long sourceId;
                if (src is not null)
                {
                    sourceId = src.SourceId;
                    // 存量源票种回补（vc10 修「秒断」根子①续）：升级装机存量库的内置 Web 取票源
                    // 此前落库 ticket_kind 为空被当直连——种子带票种且库内为空才回补，不碰探活复核改判。
                    if (!string.IsNullOrWhiteSpace(ss.TicketKind)
                        && string.IsNullOrWhiteSpace(src.TicketKind))
                        await sources.SetTicketKindAsync(sourceId, ss.TicketKind, ct);
                }
                else
                {
                    sourceId = await sources.InsertAsync(new SourceEntity
                    {
                        Url = ss.Url,
                        SourceType = ss.Type,
                        Status = SourceStatus.Unknown,
                        TicketKind = string.IsNullOrWhiteSpace(ss.TicketKind) ? "direct" : ss.TicketKind,
                    }, ct);
                }
                await links.LinkAsync(channelId, sourceId, priority++, ct);
            }
        }
    }

    /// <summary>黑名单清退（vc17 修「广告清理不生效」，按老板铁令重做：只清真死源和广告源，
    /// 不搞「不在种子并集就删」的覆盖式对账——vc16 整族剔除误伤活源已实锤）。口径：仅剔除有
    /// 实测坐实证据的死源/广告源主机族，内置与订阅供给一律同口径处置；其余源一律保留，
    /// 由探活与订阅同步治理。2026-12-02 全量核验 1435 条（种子 54+订阅去重 1403）：
    /// 下列主机族全部条目实拉均返回网页而非直播流（打赏页/维护页/门户页，零一直播流实锤），
    /// 按假源/广告页坐实拉黑；仅超时/无响应的疑死源不进名单，交探活判死。</summary>
    public static readonly string[] BlockedSourceHosts =
    [
        // 真机/多轮实测坐实
        "101.35.240.114",      // live.php 族：探源班+清源双坐实全 404 死源
        "txmov2.a.kwimgs.com", // 静态 MP4 冒充直播（广东卫视假源）
        "63.141.230.178",      // 购物台广告族：vc17 真机实锤（老板截图热线购物画面，央1中招）
        // 全量核验坐实：整族返回网页非直播流（零一例外）
        "t.061899.xyz", "zby.130519.xyz", "112.27.235.94:8000", "php.jdshipin.com",
        "i.mjh.nz", "nn.7x9d.cn", "live4play.uk", "www.goodiptv.club",
        "www.cdnstv.com:6398", "cdn6.163189.xyz", "cdn8.163189.xyz", "p.ytelc.com",
        "hls.gstv.com.cn", "ali.hlspull.yximgs.com", "hls.ningxiahuangheyun.com",
        "iptv.4666888.xyz", "jmp2.uk", "tmpstream.hyrtv.cn", "bcovlive-a.akamaihd.net",
        "hsplay-360.v.btime.com", "143.244.60.30", "91.247.68.229:8000", "bxtv.3a.ink",
        "fl2.moveonjoy.com", "p8.vzan.com", "tvfile.swrmt.com:80", "webcast.hkstv.tv",
        "gcalic.v.myalicdn.com", "dikcfc9915kp8.cloudfront.net", "kbsworld-ott.akamaized.net",
        "pili-live-hls-sjxgz2024.sobeylive.com", "rt-glb.rttv.com", "test1.live.sdetv.com.cn",
        "tv-trtworld.live.trt.com.tr",
    ];

    public static async Task PurgeBlockedAsync(Db db, CancellationToken ct)
    {
        var sources = new SourceRepository(db);
        var links = new ChannelSourceRepository(db);

        const int pageSize = 200;
        for (int offset = 0; ; )
        {
            var rows = await sources.GetPageAsync(offset, pageSize, ct).ConfigureAwait(false);
            if (rows.Count == 0) break;
            int deleted = 0;
            foreach (var src in rows)
            {
                if (string.IsNullOrWhiteSpace(src.Url)) continue;
                if (!BlockedSourceHosts.Any(h => src.Url.Contains(h, StringComparison.Ordinal))) continue;
                foreach (var link in await links.GetBySourceAsync(src.SourceId, ct).ConfigureAwait(false))
                    await links.UnlinkAsync(link.ChannelId, src.SourceId, ct).ConfigureAwait(false);
                await sources.DeleteAsync(src.SourceId, ct).ConfigureAwait(false);
                deleted++;
            }
            // vc3 审查修 2026-12-02：删行使表整体前移，OFFSET 相对跳行会漏检（清退不彻底复发面）——
            // 本页有删行则原地重扫，无删行才进下一页
            if (deleted == 0) offset += pageSize;
        }
    }

    /// <summary>错挂备源清退（2026-12-02 vc17 归并回归实锤）：CGTN 西语台官方流
    /// （espanol-liveali.cgtn.com）被旧底账带回，挂到阿语/法语台当备源——主源一断就播西语画面
    /// （vc16 修过一次，归并时复发）。口径：只拆「该源 × 非西语台」的错挂链接，源本身保留
    /// （西语台在用的活源，铁令不删源）；种子同步删两条错挂，存量升级库由此清退兜底。</summary>
    public const string CgtnEspanolHost = "espanol-liveali.cgtn.com";
    public const string CgtnEspanolChannel = "CGTN西班牙语";

    public static async Task PurgeMismatchedLanguageLinksAsync(Db db, CancellationToken ct)
    {
        var channels = new ChannelRepository(db);
        var sources = new SourceRepository(db);
        var links = new ChannelSourceRepository(db);

        const int pageSize = 200;
        for (int offset = 0; ; offset += pageSize)
        {
            var rows = await sources.GetPageAsync(offset, pageSize, ct).ConfigureAwait(false);
            if (rows.Count == 0) break;
            foreach (var src in rows)
            {
                if (string.IsNullOrWhiteSpace(src.Url) ||
                    !src.Url.Contains(CgtnEspanolHost, StringComparison.Ordinal)) continue;
                foreach (var link in await links.GetBySourceAsync(src.SourceId, ct).ConfigureAwait(false))
                {
                    var ch = await channels.GetByIdAsync(link.ChannelId, ct).ConfigureAwait(false);
                    if (ch is null || NormalizeName(ch.Name) == NormalizeName(CgtnEspanolChannel)) continue;
                    await links.UnlinkAsync(link.ChannelId, src.SourceId, ct).ConfigureAwait(false); // 只拆错挂，不删源
                }
            }
            if (rows.Count < pageSize) break;
        }
    }
}
