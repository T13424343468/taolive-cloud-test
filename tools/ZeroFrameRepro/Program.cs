using System.Diagnostics;
using TaoLive.Kernel.Self.Decoding;
using TaoLive.Kernel.Self.Playback;
using TaoLive.Kernel.Self.Streaming;

// 全链计时探针（真实 SelfKernel 装载口径）：新 HttpStreamSource（共享连接池）→ LoadInitialAsync
// → 泵逐段下载喂引擎 + 钟循环按墙钟推进（ClockLoopAsync 口径）→ 首帧沿计时与出画节拍。
// 对照真机 2 秒假活观察窗：修复后首帧应 <2s、painted 应随钟持续增长（不再幻灯片）。

var url = args[0];
if (url is "cctv1" or "cctv13")
{
    // 现场签新票（cKey 本地签名口径同壳层）：旧票几分钟就过期，403 不是代码病
    var (cnlid, livepid) = url == "cctv1" ? ("2024078201", "600001859") : ("2024078401", "600001859");
    var ticketUrl = TaoLive.Catalog.CkeyMinter.BuildTicketUrl(cnlid, livepid, "fhd",
        DateTimeOffset.UtcNow.ToUnixTimeSeconds(), Guid.NewGuid().ToString());
    using var http = new HttpClient();
    var body = await http.GetStringAsync(ticketUrl);
    var m = System.Text.RegularExpressions.Regex.Match(body, "\"playurl\"\\s*:\\s*\"([^\"]+)\"");
    if (!m.Success) { Console.WriteLine($"取票失败：{body[..Math.Min(200, body.Length)]}"); return; }
    url = m.Groups[1].Value.Replace("\\/", "/").Replace("\\u0026", "&");
    Console.WriteLine($"[取票] 新票到手");
}
Console.WriteLine($"URL: {url[..Math.Min(80, url.Length)]}...");

var sw = Stopwatch.StartNew();
var source = new HttpStreamSource();
var loader = new HlsLiveLoader(source, url);
var pending = new System.Collections.Concurrent.ConcurrentQueue<HlsSegment>();
loader.NewSegments += segs => { foreach (var s in segs) pending.Enqueue(s); };

var playlist = await loader.LoadInitialAsync(CancellationToken.None);
Console.WriteLine($"[{sw.ElapsedMilliseconds}ms] 清单到手: segments={playlist.Segments.Count} target={playlist.TargetDurationSeconds}s live={playlist.IsLive}");

var backend = new FFmpegDecodeBackend();
var engine = new LiveKernelEngine(backend);
engine.StartPlaybackWatermarkMs = 1200;
long firstFrameAt = -1;
ulong firstAudioPts = 0, firstPaintPts = 0;
engine.OnAudioPcm += pcm => { if (firstAudioPts == 0) { firstAudioPts = pcm.Pts90k; Console.WriteLine($"[{sw.ElapsedMilliseconds}ms] 首音频PTS={pcm.Pts90k / 90000.0:F3}s"); } };
engine.OnFramePainted += f =>
{
    if (firstPaintPts == 0)
    {
        firstPaintPts = f.Pts90k;
        firstFrameAt = sw.ElapsedMilliseconds;
        Console.WriteLine($"[{sw.ElapsedMilliseconds}ms] ★首帧出画 PTS={f.Pts90k / 90000.0:F3}s");
    }
};

// 钟循环（真机 ClockLoopAsync 口径，拍距 20ms 同真机）：每拍推钟+解码到期帧
var cts = new CancellationTokenSource();
long lastStatus = 0;
long audioBlocks = 0;
var clockTask = Task.Run(async () =>
{
    long last = sw.ElapsedMilliseconds;
    try
    {
        while (!cts.Token.IsCancellationRequested)
        {
            await Task.Delay(20, cts.Token);
            long now = sw.ElapsedMilliseconds;
            engine.AdvanceClock(now - last);
            last = now;
            if (now - lastStatus >= 1000)
            {
                lastStatus = now;
                Console.WriteLine($"[{now}ms] 钟={engine.Clock.NowPts90k / 90000.0:F3}s rendered={engine.RenderedFrames} painted={engine.PaintedFrames} dropped={engine.DroppedFrames} audio={audioBlocks}");
            }
        }
    }
    catch (OperationCanceledException)
    {
        // deadline 到点主动取消=正常收摊，不是钟循环死亡
    }
    catch (Exception clockEx)
    {
        Console.WriteLine($"[{sw.ElapsedMilliseconds}ms] !!钟循环死亡：{clockEx.GetType().Name} {clockEx.Message}");
    }
});

int fed = 0;
engine.OnAudioPcm += _ => audioBlocks++;
var deadline = sw.ElapsedMilliseconds + 15000;
while (sw.ElapsedMilliseconds < deadline)
{
    if (pending.TryDequeue(out var seg))
    {
        var t0 = sw.ElapsedMilliseconds;
        byte[] data;
        try { data = await DownloadSegAsync(source, seg.Url, CancellationToken.None); }
        catch (TaoLive.Kernel.Self.Streaming.InvalidResponseCodeException)
        {
            // 旧分片 URL 过期（直播边推进）：跳过，等装载器刷新的新分片（403 不是代码病）
            Console.WriteLine($"[{sw.ElapsedMilliseconds}ms] 分片#{fed + 1} 403 过期跳过");
            continue;
        }
        var t1 = sw.ElapsedMilliseconds;
        engine.FeedSegment(data);
        fed++;
        Console.WriteLine($"[{t1}ms] 分片#{fed} 下载{t1 - t0}ms {data.Length / 1024}KB → 喂完 rendered={engine.RenderedFrames} painted={engine.PaintedFrames} dropped={engine.DroppedFrames} audio={audioBlocks} buffered={engine.BufferedMs}ms state={engine.State}");
        continue;
    }
    await Task.Delay(30);
}
cts.Cancel();
try { await clockTask; } catch { }
Console.WriteLine($"DONE firstFrameAt={firstFrameAt}ms rendered={engine.RenderedFrames} painted={engine.PaintedFrames} dropped={engine.DroppedFrames} audio={audioBlocks}");

static async Task<byte[]> DownloadSegAsync(HttpStreamSource s, string url, CancellationToken ct)
{
    await s.OpenAsync(url, null, ct);
    using var ms = new MemoryStream();
    var chunk = new byte[64 * 1024];
    int read;
    while ((read = await s.ReadAsync(chunk, 0, chunk.Length, ct)) > 0) ms.Write(chunk, 0, read);
    s.Close();
    return ms.ToArray();
}
