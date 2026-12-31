/// <summary>
/// HLS 直播列表解析（自研内核拉流层第一块）。
/// 只保留直播需要的：媒体列表解析、直播滑动窗口、分片序号推进。
/// 砍掉：点播 VOD 语义、离线、加密（DRM）、字幕轨、广告标记。
/// 口径对齐 vc183 纪律：HLS 显式 MIME；自定义请求头由拉流器统一落。
/// </summary>
namespace TaoLive.Kernel.Self.Streaming;

/// <summary>解析后的一个分片。</summary>
public readonly record struct HlsSegment(
    string Url,
    double DurationSeconds,
    long SequenceNumber);

/// <summary>媒体列表解析结果。</summary>
public sealed class HlsMediaPlaylist
{
    /// <summary>分片按播放顺序排列。</summary>
    public required IReadOnlyList<HlsSegment> Segments { get; init; }

    /// <summary>列表目标时长（EXT-X-TARGETDURATION，秒）。</summary>
    public double TargetDurationSeconds { get; init; }

    /// <summary>是否直播流（无 EXT-X-ENDLIST）。</summary>
    public bool IsLive { get; init; }

    /// <summary>直播起点：首个分片的全局序号（EXT-X-MEDIA-SEQUENCE，缺省 0）。</summary>
    public long MediaSequence { get; init; }
}

/// <summary>HLS 列表解析器。纯函数、无 IO，便于全测覆盖。</summary>
public static class HlsMediaParser
{
    /// <summary>
    /// 解析 m3u8 媒体列表文本。
    /// 相对地址按 <paramref name="playlistUrl"/> 所在目录拼合。
    /// 解析失败抛 <see cref="InvalidDataException"/>（坏列表不静默，交上层换源）。
    /// </summary>
    public static HlsMediaPlaylist Parse(string playlistUrl, string playlistText)
    {
        if (string.IsNullOrWhiteSpace(playlistText))
            throw new InvalidDataException("HLS 列表为空");

        // 非 HLS 文本（如 HTML 错误页、乱码）必须在门口拦下，不静默返回空列表。
        if (!playlistText.Contains("#EXTM3U", StringComparison.Ordinal))
            throw new InvalidDataException("HLS 列表缺少 #EXTM3U 头，疑似非列表内容");

        var lines = playlistText.Split('\n');
        bool isLive = true;
        double targetDuration = 0;
        long mediaSequence = 0;
        double pendingDuration = 0;
        var segments = new List<HlsSegment>();
        long nextSequence = mediaSequence;

        foreach (var rawLine in lines)
        {
            var line = rawLine.TrimEnd('\r').Trim();
            if (line.Length == 0)
                continue;

            if (line.StartsWith("#EXT-X-ENDLIST", StringComparison.Ordinal))
            {
                isLive = false;
                continue;
            }

            if (line.StartsWith("#EXT-X-TARGETDURATION:", StringComparison.Ordinal))
            {
                targetDuration = ParseDouble(line.AsSpan("#EXT-X-TARGETDURATION:".Length));
                continue;
            }

            if (line.StartsWith("#EXT-X-MEDIA-SEQUENCE:", StringComparison.Ordinal))
            {
                mediaSequence = ParseLong(line.AsSpan("#EXT-X-MEDIA-SEQUENCE:".Length));
                nextSequence = mediaSequence;
                continue;
            }

            if (line.StartsWith("#EXTINF:", StringComparison.Ordinal))
            {
                // #EXTINF:<duration>,[title] —— 取逗号前时长
                var body = line.AsSpan("#EXTINF:".Length);
                var comma = body.IndexOf(',');
                pendingDuration = ParseDouble(comma >= 0 ? body[..comma] : body);
                continue;
            }

            if (line.StartsWith("#", StringComparison.Ordinal))
                continue; // 其余标签直播不需要，砍

            // 非注释行 = 分片地址
            var url = ResolveUrl(playlistUrl, line);
            segments.Add(new HlsSegment(url, pendingDuration, nextSequence));
            nextSequence++;
            pendingDuration = 0;
        }

        if (segments.Count == 0)
            throw new InvalidDataException("HLS 列表无分片");

        return new HlsMediaPlaylist
        {
            Segments = segments,
            TargetDurationSeconds = targetDuration,
            IsLive = isLive,
            MediaSequence = mediaSequence,
        };
    }

    /// <summary>按上一轮列表的末序号，从新一轮列表里挑出新增分片（直播滑动窗口推进）。</summary>
    public static IReadOnlyList<HlsSegment> PickNewSegments(HlsMediaPlaylist latest, long lastSequence)
    {
        if (lastSequence < 0)
            return latest.Segments; // 首轮全要
        return latest.Segments.Where(s => s.SequenceNumber > lastSequence).ToList();
    }

    internal static string ResolveUrl(string playlistUrl, string segmentRef)
    {
        // 坑（趟53026617754实锤）：Unix/Mono 下 Uri.TryCreate("/standby/seg5", UriKind.Absolute)
        // 会把根相对路径误判成绝对地址 file:///standby/seg5（Unix口径：绝对路径=文件URI），
        // 本地代理分片（/seg/、/standby/ 前缀）全被打成 file:// 打不开→零帧装载风暴。
        // 口径：只有带 scheme（含 ://）的才算绝对地址；/ 开头按根相对按主机拼合。
        if (segmentRef.Contains("://", StringComparison.Ordinal) &&
            Uri.TryCreate(segmentRef, UriKind.Absolute, out var abs))
            return abs.ToString();
        var baseUri = new Uri(playlistUrl, UriKind.Absolute);
        return new Uri(baseUri, segmentRef).ToString();
    }

    private static double ParseDouble(ReadOnlySpan<char> text)
    {
        var s = text.Trim();
        if (!double.TryParse(s, System.Globalization.CultureInfo.InvariantCulture, out var v))
            throw new InvalidDataException($"HLS 数值解析失败：{s.ToString()}");
        return v;
    }

    private static long ParseLong(ReadOnlySpan<char> text)
    {
        var s = text.Trim();
        if (!long.TryParse(s, System.Globalization.CultureInfo.InvariantCulture, out var v))
            throw new InvalidDataException($"HLS 序号解析失败：{s.ToString()}");
        return v;
    }
}
