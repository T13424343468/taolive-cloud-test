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
}
