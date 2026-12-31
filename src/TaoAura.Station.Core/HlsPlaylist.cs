namespace TaoAura.Station.Core;

/// <summary>HLS 清单解析（自含件）。媒体清单直读；主清单取最低带宽变体（备路一律最低码率口径）。</summary>
public static class HlsPlaylist
{
    /// <summary>分片账：Seq=站内连续序号（防回退后的本地账），DurationSec=EXTINF 标称时长。</summary>
    public sealed class Segment
    {
        public long Seq;
        public string Url = "";
        public double DurationSec;
    }

    public sealed record MediaPlaylist(long? MediaSequence, double TargetDurationSec, IReadOnlyList<Segment> Segments);

    /// <summary>解析媒体清单：非注释行即分片 URI（不按后缀过滤——TS/fMP4 都按清单口径走）。</summary>
    public static MediaPlaylist Parse(string body, Uri baseUri)
    {
        long? mediaSeq = null;
        double targetDur = 0;
        double pendingDur = 0;
        var segments = new List<Segment>();
        foreach (var raw in body.Split('\n'))
        {
            var line = raw.TrimEnd('\r').Trim();
            if (line.StartsWith("#EXT-X-MEDIA-SEQUENCE:", StringComparison.Ordinal))
            {
                if (long.TryParse(line["#EXT-X-MEDIA-SEQUENCE:".Length..].Trim(), out var s)) mediaSeq = s;
                continue;
            }
            if (line.StartsWith("#EXT-X-TARGETDURATION:", StringComparison.Ordinal))
            {
                double.TryParse(line["#EXT-X-TARGETDURATION:".Length..].Trim(),
                    System.Globalization.CultureInfo.InvariantCulture, out targetDur);
                continue;
            }
            if (line.StartsWith("#EXTINF:", StringComparison.Ordinal))
            {
                var v = line["#EXTINF:".Length..].Split(',')[0];
                double.TryParse(v, System.Globalization.CultureInfo.InvariantCulture, out pendingDur);
                continue;
            }
            if (line.StartsWith("#", StringComparison.Ordinal) || line.Length == 0) continue;
            if (pendingDur > 0)
            {
                segments.Add(new Segment { Url = new Uri(baseUri, line).ToString(), DurationSec = pendingDur });
                pendingDur = 0;
            }
        }
        return new MediaPlaylist(mediaSeq, targetDur, segments);
    }

    public static bool IsMaster(string body) => body.Contains("#EXT-X-STREAM-INF", StringComparison.Ordinal);

    /// <summary>主清单取最低带宽变体地址（备路一律最低码率口径）。</summary>
    public static string? PickLowestVariant(string body, Uri baseUri)
    {
        long best = long.MaxValue;
        string? bestUrl = null;
        long pendingBw = -1;
        foreach (var raw in body.Split('\n'))
        {
            var line = raw.TrimEnd('\r').Trim();
            if (line.StartsWith("#EXT-X-STREAM-INF", StringComparison.Ordinal))
            {
                var m = System.Text.RegularExpressions.Regex.Match(line, @"BANDWIDTH=(?<b>\d+)");
                pendingBw = m.Success && long.TryParse(m.Groups["b"].Value, out var b) ? b : long.MaxValue;
                continue;
            }
            if (line.StartsWith("#", StringComparison.Ordinal) || line.Length == 0) continue;
            if (pendingBw >= 0)
            {
                if (pendingBw < best)
                {
                    best = pendingBw;
                    bestUrl = new Uri(baseUri, line).ToString();
                }
                pendingBw = -1;
            }
        }
        return bestUrl;
    }
}
