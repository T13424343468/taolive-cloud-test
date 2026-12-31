using TaoLive.Kernel.Self.Streaming;
using Xunit;

namespace TaoLive.Kernel.Self.Tests;

public class HlsMediaParserTests
{
    private const string BaseUrl = "https://example.com/live/stream.m3u8";

    private static string LivePlaylist(params string[] segmentNames) =>
        "#EXTM3U\n#EXT-X-VERSION:3\n#EXT-X-TARGETDURATION:2\n#EXT-X-MEDIA-SEQUENCE:100\n"
        + string.Join("\n", segmentNames.Select((s, i) => $"#EXTINF:2.0,\n{s}"))
        + "\n";

    [Fact]
    public void 解析_直播列表_分片序号从媒体序列起推()
    {
        var playlist = HlsMediaParser.Parse(BaseUrl, LivePlaylist("seg100.ts", "seg101.ts", "seg102.ts"));

        Assert.True(playlist.IsLive);
        Assert.Equal(100, playlist.MediaSequence);
        Assert.Equal(2.0, playlist.TargetDurationSeconds);
        Assert.Equal(3, playlist.Segments.Count);
        Assert.Equal(100, playlist.Segments[0].SequenceNumber);
        Assert.Equal(102, playlist.Segments[2].SequenceNumber);
        Assert.All(playlist.Segments, s => Assert.StartsWith("https://example.com/live/", s.Url));
    }

    [Fact]
    public void 解析_相对地址_按列表目录拼合()
    {
        var playlist = HlsMediaParser.Parse(BaseUrl, LivePlaylist("seg/a.ts", "../other/b.ts"));

        Assert.Equal("https://example.com/live/seg/a.ts", playlist.Segments[0].Url);
        Assert.Equal("https://example.com/other/b.ts", playlist.Segments[1].Url);
    }

    [Fact]
    public void 解析_带结束标签_判为非直播()
    {
        var text = LivePlaylist("seg0.ts") + "#EXT-X-ENDLIST\n";
        var playlist = HlsMediaParser.Parse(BaseUrl, text);
        Assert.False(playlist.IsLive);
    }

    [Fact]
    public void 解析_空列表_抛错不静默()
    {
        Assert.Throws<InvalidDataException>(() => HlsMediaParser.Parse(BaseUrl, ""));
        Assert.Throws<InvalidDataException>(() => HlsMediaParser.Parse(BaseUrl, "#EXTM3U\n"));
    }

    [Fact]
    public void 解析_坏数值_抛错()
    {
        Assert.Throws<InvalidDataException>(() =>
            HlsMediaParser.Parse(BaseUrl, "#EXTM3U\n#EXT-X-TARGETDURATION:abc\n"));
    }

    [Fact]
    public void 滑窗推进_只挑新增分片()
    {
        var playlist = HlsMediaParser.Parse(BaseUrl, LivePlaylist("seg100.ts", "seg101.ts", "seg102.ts"));

        var fresh = HlsMediaParser.PickNewSegments(playlist, lastSequence: 101);
        var first = HlsMediaParser.PickNewSegments(playlist, lastSequence: -1);

        Assert.Single(fresh);
        Assert.Equal(102, fresh[0].SequenceNumber);
        Assert.Equal(3, first.Count);
    }

    [Fact]
    public void 解析_根相对地址_按主机拼合不误判file()
    {
        // 坑（趟53026617754实锤）：Unix/Mono 下 Uri.TryCreate("/x", Absolute) 误判为 file:///x，
        // 本地代理分片（/seg/、/standby/ 前缀）被打成 file:// 打不开→零帧。
        var proxyBase = "http://127.0.0.1:33893/shared.m3u8";
        var playlist = HlsMediaParser.Parse(proxyBase, LivePlaylist("/seg/68747470", "/standby/seg5"));

        Assert.Equal("http://127.0.0.1:33893/seg/68747470", playlist.Segments[0].Url);
        Assert.Equal("http://127.0.0.1:33893/standby/seg5", playlist.Segments[1].Url);
    }

    [Fact]
    public void 解析_带协议的绝对地址_原样保留()
    {
        var playlist = HlsMediaParser.Parse(BaseUrl, LivePlaylist("https://cdn.example.org/x/a.ts", "file:///cache/seg/b.ts"));

        Assert.Equal("https://cdn.example.org/x/a.ts", playlist.Segments[0].Url);
        Assert.Equal("file:///cache/seg/b.ts", playlist.Segments[1].Url);
    }
}
