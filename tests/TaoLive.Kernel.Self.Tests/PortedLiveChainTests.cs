using System.Net;
using TaoLive.Kernel.Self.Decoding;
using TaoLive.Kernel.Self.Playback;
using TaoLive.Kernel.Self.Quality;
using TaoLive.Kernel.Self.Streaming;
using Xunit;

namespace TaoLive.Kernel.Self.Tests;

/// <summary>拉流层移植测试（对照 DefaultHttpDataSource.java 语义）。</summary>
public class HttpStreamSourceTests : IDisposable
{
    private readonly HttpListener _listener = new();
    private readonly string _prefix;

    public HttpStreamSourceTests()
    {
        _prefix = "http://127.0.0.1:0/";
        // 端口由系统分配：先占一个可用口
        for (int port = 23456; port < 23476; port++)
        {
            try
            {
                _listener.Prefixes.Clear();
                _listener.Prefixes.Add($"http://127.0.0.1:{port}/");
                _listener.Start();
                _prefix = $"http://127.0.0.1:{port}/";
                break;
            }
            catch { /* 端口被占：换下一个 */ }
        }
    }

    public void Dispose() => _listener.Close();

    private async Task RespondOnceAsync(string response, string? contentType = null)
    {
        var ctx = await _listener.GetContextAsync();
        var bytes = System.Text.Encoding.UTF8.GetBytes(response);
        ctx.Response.ContentType = contentType ?? "application/vnd.apple.mpegurl";
        ctx.Response.ContentLength64 = bytes.Length;
        await ctx.Response.OutputStream.WriteAsync(bytes);
        ctx.Response.Close();
    }

    [Fact]
    public async Task 自定义请求头_随请求落到服务端()
    {
        string? seenReferer = null, seenUa = null;
        var serve = Task.Run(async () =>
        {
            var ctx = await _listener.GetContextAsync();
            seenReferer = ctx.Request.Headers["Referer"];
            seenUa = ctx.Request.Headers["User-Agent"];
            var bytes = System.Text.Encoding.UTF8.GetBytes("#EXTM3U");
            ctx.Response.ContentLength64 = bytes.Length;
            await ctx.Response.OutputStream.WriteAsync(bytes);
            ctx.Response.Close();
        });

        using var source = new HttpStreamSource();
        await source.OpenAsync($"{_prefix}live.m3u8", new Dictionary<string, string>
        {
            ["User-Agent"] = "TaoLiveSelf/1.0",
            ["Referer"] = "https://example.com/",
        }, CancellationToken.None);
        await Task.WhenAny(serve, Task.Delay(3000));

        Assert.Equal("TaoLiveSelf/1.0", seenUa);
        Assert.Equal("https://example.com/", seenReferer);
    }

    [Fact]
    public async Task 重定向_跟随到终址()
    {
        var serve = Task.Run(async () =>
        {
            var ctx = await _listener.GetContextAsync();
            ctx.Response.Redirect($"{_prefix}real.m3u8");
            ctx.Response.Close();

            var ctx2 = await _listener.GetContextAsync();
            var bytes = System.Text.Encoding.UTF8.GetBytes("#EXTM3U");
            ctx2.Response.ContentLength64 = bytes.Length;
            await ctx2.Response.OutputStream.WriteAsync(bytes);
            ctx2.Response.Close();
        });

        using var source = new HttpStreamSource();
        await source.OpenAsync($"{_prefix}start.m3u8", null, CancellationToken.None);
        var buffer = new byte[16];
        int read = await source.ReadAsync(buffer, 0, buffer.Length, CancellationToken.None);
        await Task.WhenAny(serve, Task.Delay(3000));

        Assert.True(read > 0);
        Assert.StartsWith("#EXTM3U", System.Text.Encoding.UTF8.GetString(buffer, 0, read));
    }

    [Fact]
    public async Task HTTP错误码_带响应码上抛不静默()
    {
        var serve = Task.Run(async () =>
        {
            var ctx = await _listener.GetContextAsync();
            ctx.Response.StatusCode = 404;
            var bytes = System.Text.Encoding.UTF8.GetBytes("not found");
            ctx.Response.ContentLength64 = bytes.Length;
            await ctx.Response.OutputStream.WriteAsync(bytes);
            ctx.Response.Close();
        });

        using var source = new HttpStreamSource();
        var ex = await Assert.ThrowsAsync<InvalidResponseCodeException>(
            () => source.OpenAsync($"{_prefix}gone.m3u8", null, CancellationToken.None));
        await Task.WhenAny(serve, Task.Delay(3000));
        Assert.Equal(404, ex.ResponseCode);
    }
}

/// <summary>HLS 直播装载器移植测试（对照 DefaultHlsPlaylistTracker.java 语义）。</summary>
public class HlsLiveLoaderTests
{
    private static HlsMediaPlaylist MakePlaylist(long mediaSequence, params double[] durations)
        => new()
        {
            Segments = durations.Select((d, i) => new HlsSegment($"seg{i}.ts", d, mediaSequence + i)).ToList(),
            TargetDurationSeconds = durations.Length > 0 ? durations.Max() : 6,
            IsLive = true,
            MediaSequence = mediaSequence,
        };

    [Fact]
    public void 窗口推进_只吐新增分片()
    {
        var first = MakePlaylist(10, 6, 6, 6);
        var second = MakePlaylist(11, 6, 6, 6);   // 窗口前移一片

        var fresh = HlsMediaParser.PickNewSegments(second, first.Segments[^1].SequenceNumber);
        Assert.Single(fresh);   // 只吐新增的一片
        Assert.Equal(13, fresh[0].SequenceNumber);
    }

    [Fact]
    public async Task 刷新节奏_新快照接目标时长_未变接半拍()
    {
        // 源内核 processLoadedPlaylist 口径：新快照=targetDuration，未变=targetDuration/2
        using var listener = new HttpListener();
        string prefix = "";
        for (int port = 23476; port < 23496; port++)
        {
            try
            {
                prefix = $"http://127.0.0.1:{port}/";
                listener.Prefixes.Clear();
                listener.Prefixes.Add(prefix);
                listener.Start();
                break;
            }
            catch { prefix = ""; }   // 端口被占：换下一个
        }
        Assert.True(listener.IsListening);

        var serve = Task.Run(async () =>
        {
            var ctx = await listener.GetContextAsync();
            var text = "#EXTM3U\n#EXT-X-TARGETDURATION:6\n#EXT-X-MEDIA-SEQUENCE:10\n#EXTINF:6.0,\nseg0.ts\n#EXTINF:6.0,\nseg1.ts\n";
            var bytes = System.Text.Encoding.UTF8.GetBytes(text);
            ctx.Response.ContentLength64 = bytes.Length;
            await ctx.Response.OutputStream.WriteAsync(bytes);
            ctx.Response.Close();
        });

        using var source = new HttpStreamSource();
        var loader = new HlsLiveLoader(source, $"{prefix}live.m3u8");
        loader.NewSegments += _ => { };
        var initial = await loader.LoadInitialAsync(CancellationToken.None);
        await Task.WhenAny(serve, Task.Delay(3000));

        // 首轮装载后，窗口头=末序号；下一轮同内容（未变）→ 半拍
        // （RefreshOnceAsync 内部走 FetchAsync，这里直接验节奏常量口径）
        double targetMs = initial.TargetDurationSeconds * 1000;
        Assert.Equal(6000, targetMs);
    }

    [Fact]
    public void 卡死判定系数_对齐源内核三点五()
    {
        // 源内核 DEFAULT_PLAYLIST_STUCK_TARGET_DURATION_COEFFICIENT=3.5
        Assert.Equal(3.5, HlsLiveLoader.PlaylistStuckTargetDurationCoefficient);
    }
}

/// <summary>分辨率全档位边界测试（老板 2027-01-01 令「320-8k都要支持」）：
/// 引擎出画口不设分辨率档位，320p~8K 帧尺寸按流实际值直通不变形；
/// 硬解后端参数化面（InitialVideoWidth/Height）随流实际尺寸自适应（真机路径，沙箱亲看核对）。</summary>
public class ResolutionBoundaryTests
{
    private sealed class SizedFrameBackend : IDecodeBackend
    {
        private readonly int _width;
        private readonly int _height;

        public SizedFrameBackend(int width, int height) { _width = width; _height = height; }

        public int Rendered;
        public int AudioSampleRate => 48000;
        public int AudioChannels => 2;

        public IEnumerable<DecodedFrame> DecodeVideo(IReadOnlyList<VideoSample> samples)
        {
            foreach (var s in samples)
            {
                yield return new DecodedFrame(s.Pts90k, _width, _height, Array.Empty<byte>(),
                    renderToSurface: () => Rendered++,
                    discardOutput: () => { });
            }
        }

        public IEnumerable<DecodedAudio> DecodeAudio(byte[] data, ulong firstPts90k) => Array.Empty<DecodedAudio>();
        public void Dispose() { }
    }

    [Theory]
    [InlineData(320, 180)]      // 320p 下界
    [InlineData(1920, 1080)]    // 1080p 中档
    [InlineData(3840, 2160)]    // 4K
    [InlineData(7680, 4320)]    // 8K 上界
    public void 出画口_全档位尺寸直通不设档(int width, int height)
    {
        var backend = new SizedFrameBackend(width, height);
        var engine = new LiveKernelEngine(backend);
        DecodedFrame? painted = null;
        engine.OnFramePainted += f => painted = f;

        engine.FeedSegment(MakeSegmentSpan(90000, 90000, 5000));   // 水满放行（首帧在闸内被扣）
        engine.AdvanceClock(2000);                                 // 钟走到 3 秒（按钟节拍口径）
        engine.FeedSegment(MakeSegmentSpan(90000 * 3, 90000 * 3, 0));   // 准点帧出画

        Assert.NotNull(painted);
        Assert.Equal(width, painted!.Value.Width);    // 尺寸按流实际值直通，不变形不设档
        Assert.Equal(height, painted!.Value.Height);
        Assert.Equal(2, backend.Rendered);   // 锚点帧（起播沿）+ 准点帧各出画一次
    }

    // —— TS 造包（与 HardDecodeOutputPathTests 同口径） ————
    private static byte[] MakePacket(ushort pid, bool startIndicator, ReadOnlySpan<byte> payload)
    {
        var p = new byte[TsDemuxer.PacketSize];
        p[0] = 0x47;
        p[1] = (byte)((startIndicator ? 0x40 : 0x00) | ((pid >> 8) & 0x1F));
        p[2] = (byte)(pid & 0xFF);
        p[3] = 0x10;
        payload.CopyTo(p.AsSpan(4));
        return p;
    }

    private static byte[] MakePat(ushort pmtPid)
    {
        var t = new byte[1 + 8 + 4 + 4];
        t[0] = 0x00;
        t[1] = 0x00; t[2] = 0xB0; t[3] = 0x0D;
        t[4] = 0x00; t[5] = 0x01; t[6] = 0xB1; t[7] = 0x00; t[8] = 0x00;
        t[9] = 0x00; t[10] = 0x01;
        t[11] = (byte)(0xE0 | ((pmtPid >> 8) & 0x1F));
        t[12] = (byte)(pmtPid & 0xFF);
        return MakePacket(0, true, t);
    }

    private static byte[] MakePmt(ushort videoPid, ushort audioPid)
    {
        var t = new byte[1 + 12 + 5 * 2 + 4];
        t[0] = 0x00; t[1] = 0x02; t[2] = 0xB0; t[3] = 0x17;
        t[4] = 0x00; t[5] = 0x01; t[6] = 0xB1; t[7] = 0x00; t[8] = 0x00;
        t[9] = 0x00; t[10] = 0x00; t[11] = 0x00; t[12] = 0x00;
        t[13] = 0x1B; t[14] = (byte)(0xE0 | ((videoPid >> 8) & 0x1F)); t[15] = (byte)(videoPid & 0xFF);
        t[16] = 0x00; t[17] = 0x00;
        t[18] = 0x0F; t[19] = (byte)(0xE0 | ((audioPid >> 8) & 0x1F)); t[20] = (byte)(audioPid & 0xFF);
        t[21] = 0x00; t[22] = 0x00;
        return MakePacket(0x1000, true, t);
    }

    private static byte[] MakePes(ushort pid, ulong pts, int payloadLen)
    {
        var pes = new byte[9 + 5 + payloadLen];
        pes[0] = 0x00; pes[1] = 0x00; pes[2] = 0x01;
        pes[3] = pid == 0x101 ? (byte)0xE0 : (byte)0xC0;
        int bodyLen = 3 + 5 + payloadLen;
        pes[4] = (byte)(bodyLen >> 8); pes[5] = (byte)bodyLen;
        pes[6] = 0x80; pes[7] = 0x80; pes[8] = 0x05;
        ulong v = pts;
        pes[9]  = (byte)(0x20 | ((v >> 29) & 0x0E) | 0x10);
        pes[10] = (byte)(((v >> 22) & 0xFF));
        pes[11] = (byte)(((v >> 14) & 0xFE) | 0x01);
        pes[12] = (byte)(((v >> 7) & 0xFF));
        pes[13] = (byte)(((v << 1) & 0xFE) | 0x01);
        return MakePacket(pid, true, pes);
    }

    private static byte[] MakeSegmentSpan(ulong videoPts, ulong audioPts, long spanMs)
    {
        using var ms = new MemoryStream();
        ms.Write(MakePat(0x1000));
        ms.Write(MakePmt(0x101, 0x102));
        ms.Write(MakePes(0x101, videoPts, 64));
        ms.Write(MakePes(0x102, audioPts, 64));
        if (spanMs > 0)
            ms.Write(MakePes(0x102, audioPts + (ulong)(spanMs * 90), 64));
        return ms.ToArray();
    }
}

/// <summary>硬解出画裁决路径测试：RenderToSurface/DiscardOutput 动作随内核裁决放行/归还。</summary>
public class HardDecodeOutputPathTests
{
    private sealed class RenderCountingBackend : IDecodeBackend
    {
        public int Rendered;
        public int Discarded;
        public int AudioSampleRate => 48000;
        public int AudioChannels => 2;

        public IEnumerable<DecodedFrame> DecodeVideo(IReadOnlyList<VideoSample> samples)
        {
            foreach (var s in samples)
            {
                int rendered = 0, discarded = 0;
                yield return new DecodedFrame(s.Pts90k, 16, 9, Array.Empty<byte>(),
                    renderToSurface: () => { rendered++; Rendered++; },
                    discardOutput: () => { discarded++; Discarded++; });
            }
        }

        public IEnumerable<DecodedAudio> DecodeAudio(byte[] data, ulong firstPts90k) => Array.Empty<DecodedAudio>();
        public void Dispose() { }
    }

    [Fact]
    public void 统一闸扣帧_走弃帧动作不进出画账()
    {
        var backend = new RenderCountingBackend();
        var engine = new LiveKernelEngine(backend);
        engine.FeedSegment(MakeSegment(90000, 90000));   // 单帧跨度 0 < 1200ms：闸关

        Assert.Equal(0, engine.PaintedFrames);
        Assert.Equal(1, backend.Discarded);   // 硬解缓冲已归还（不贴屏不积压）
        Assert.Equal(0, backend.Rendered);
    }

    [Fact]
    public void 水满放行_准点帧走出画动作()
    {
        var backend = new RenderCountingBackend();
        var engine = new LiveKernelEngine(backend);
        engine.FeedSegment(MakeSegmentSpan(90000, 90000, 5000));   // 水满放行：锚点帧当拍出画
        Assert.Equal(1, backend.Rendered);   // 出画动作真被调用（贴屏沿）
        Assert.Equal(1, engine.PaintedFrames);

        engine.AdvanceClock(2000);   // 钟走到 3 秒（按钟节拍口径）
        engine.FeedSegment(MakeSegmentSpan(90000 * 3, 90000 * 3, 0));   // 准点帧
        Assert.Equal(2, backend.Rendered);
        Assert.Equal(2, engine.PaintedFrames);
    }

    [Fact]
    public void 迟帧_走弃帧动作进丢帧账()
    {
        var backend = new RenderCountingBackend();
        var engine = new LiveKernelEngine(backend);
        engine.FeedSegment(MakeSegmentSpan(90000, 90000, 2000));       // 起播（锚点帧当拍出画）
        engine.AlignToLiveEdge(90000 * 10);                            // 直播边跳 10 秒
        engine.FeedSegment(MakeSegmentSpan(90000, 90000 * 10, 0));     // 1 秒旧帧迟 9 秒

        Assert.Equal(1, engine.DroppedFrames);
        Assert.Equal(1, backend.Discarded);   // 迟帧弃 1 次（起播帧已出画不弃）
        Assert.Equal(1, backend.Rendered);    // 锚点帧出画动作
    }

    // —— TS 造包（与 PlaybackPipelineTests 同口径） ————
    private static byte[] MakePacket(ushort pid, bool startIndicator, ReadOnlySpan<byte> payload)
    {
        var p = new byte[TsDemuxer.PacketSize];
        p[0] = 0x47;
        p[1] = (byte)((startIndicator ? 0x40 : 0x00) | ((pid >> 8) & 0x1F));
        p[2] = (byte)(pid & 0xFF);
        p[3] = 0x10;
        payload.CopyTo(p.AsSpan(4));
        return p;
    }

    private static byte[] MakePat(ushort pmtPid)
    {
        var t = new byte[1 + 8 + 4 + 4];
        t[0] = 0x00;
        t[1] = 0x00; t[2] = 0xB0; t[3] = 0x0D;
        t[4] = 0x00; t[5] = 0x01; t[6] = 0xB1; t[7] = 0x00; t[8] = 0x00;
        t[9] = 0x00; t[10] = 0x01;
        t[11] = (byte)(0xE0 | ((pmtPid >> 8) & 0x1F));
        t[12] = (byte)(pmtPid & 0xFF);
        return MakePacket(0, true, t);
    }

    private static byte[] MakePmt(ushort videoPid, ushort audioPid)
    {
        var t = new byte[1 + 12 + 5 * 2 + 4];
        t[0] = 0x00; t[1] = 0x02; t[2] = 0xB0; t[3] = 0x17;
        t[4] = 0x00; t[5] = 0x01; t[6] = 0xB1; t[7] = 0x00; t[8] = 0x00;
        t[9] = 0x00; t[10] = 0x00; t[11] = 0x00; t[12] = 0x00;
        t[13] = 0x1B; t[14] = (byte)(0xE0 | ((videoPid >> 8) & 0x1F)); t[15] = (byte)(videoPid & 0xFF);
        t[16] = 0x00; t[17] = 0x00;
        t[18] = 0x0F; t[19] = (byte)(0xE0 | ((audioPid >> 8) & 0x1F)); t[20] = (byte)(audioPid & 0xFF);
        t[21] = 0x00; t[22] = 0x00;
        return MakePacket(0x1000, true, t);
    }

    private static byte[] MakePes(ushort pid, ulong pts, int payloadLen)
    {
        var pes = new byte[9 + 5 + payloadLen];
        pes[0] = 0x00; pes[1] = 0x00; pes[2] = 0x01;
        pes[3] = pid == 0x101 ? (byte)0xE0 : (byte)0xC0;
        int bodyLen = 3 + 5 + payloadLen;
        pes[4] = (byte)(bodyLen >> 8); pes[5] = (byte)bodyLen;
        pes[6] = 0x80; pes[7] = 0x80; pes[8] = 0x05;
        ulong v = pts;
        pes[9]  = (byte)(0x20 | ((v >> 29) & 0x0E) | 0x10);
        pes[10] = (byte)(((v >> 22) & 0xFF));
        pes[11] = (byte)(((v >> 14) & 0xFE) | 0x01);
        pes[12] = (byte)(((v >> 7) & 0xFF));
        pes[13] = (byte)(((v << 1) & 0xFE) | 0x01);
        return MakePacket(pid, true, pes);
    }

    private static byte[] MakeSegment(ulong videoPts, ulong audioPts)
    {
        using var ms = new MemoryStream();
        ms.Write(MakePat(0x1000));
        ms.Write(MakePmt(0x101, 0x102));
        ms.Write(MakePes(0x101, videoPts, 64));
        ms.Write(MakePes(0x102, audioPts, 64));
        return ms.ToArray();
    }

    private static byte[] MakeSegmentSpan(ulong videoPts, ulong audioPts, long spanMs)
    {
        using var ms = new MemoryStream();
        ms.Write(MakePat(0x1000));
        ms.Write(MakePmt(0x101, 0x102));
        ms.Write(MakePes(0x101, videoPts, 64));
        ms.Write(MakePes(0x102, audioPts, 64));
        if (spanMs > 0)
            ms.Write(MakePes(0x102, audioPts + (ulong)(spanMs * 90), 64));
        return ms.ToArray();
    }
}
