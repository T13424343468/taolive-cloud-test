using System.Collections.Concurrent;
using System.Net;
using System.Text;

namespace TaoAura.Station.Core;

/// <summary>
/// 本地代理（接线方案 M2）：App 内 HTTP 服务，ExoPlayer 无感，内核不改。
/// m3u8 改写：上游清单取滚动窗（末 3 片），分片地址改指本地；分片经站加工后吐出。
/// 加工流水线：新片发现即预取下载+进站加工（时钟=片长），播放沿吃加工缓存；
/// 请求未就绪的分片时等加工完成（内核侧表现为起播缓冲，架构既定 2-3 秒延迟口径）。
/// </summary>
public sealed class StationProxy : IAsyncDisposable
{
    private readonly StationEngine _engine;
    private readonly string _upstreamUrl;
    private readonly HttpClient _http = new() { Timeout = TimeSpan.FromSeconds(10) };
    private readonly ConcurrentDictionary<long, byte[]> _ready = new();
    private readonly ConcurrentDictionary<long, HlsPlaylist.Segment> _segments = new();
    private readonly ConcurrentDictionary<long, Task> _processing = new();
    private readonly object _listLock = new();
    private readonly List<long> _window = new();   // 滚动窗（末 3 片，播放沿）
    private long _nextSeq = -1;
    private HttpListener? _listener;
    private CancellationTokenSource? _cts;
    private Task? _pollTask;
    public int Port { get; private set; }
    public string LocalPlaylistUrl => $"http://127.0.0.1:{Port}/index.m3u8";

    public StationProxy(StationEngine engine, string upstreamUrl,
        IReadOnlyDictionary<string, string>? upstreamHeaders = null)
    {
        _engine = engine;
        _upstreamUrl = upstreamUrl;
        _upstreamHeaders = upstreamHeaders;
    }

    private readonly IReadOnlyDictionary<string, string>? _upstreamHeaders;

    /// <summary>弃装沿（宿主挂校准账落盘等收尾；站停只走一次）。</summary>
    public event Action? Disposed;

    /// <summary>带头的上游取流（UA 纪律同口径：nmtv 等防盗链源缺头被 CDN 拒，站取流与内核取流同身份）。</summary>
    private async Task<byte[]> FetchAsync(string url, CancellationToken ct)
    {
        if (_upstreamHeaders is not { } headers || headers.Count == 0)
            return await _http.GetByteArrayAsync(url, ct).ConfigureAwait(false);
        using var req = new HttpRequestMessage(HttpMethod.Get, url);
        foreach (var (k, v) in headers) req.Headers.TryAddWithoutValidation(k, v);
        using var resp = await _http.SendAsync(req, ct).ConfigureAwait(false);
        resp.EnsureSuccessStatusCode();
        return await resp.Content.ReadAsByteArrayAsync(ct).ConfigureAwait(false);
    }

    /// <summary>起站：监听本地端口并开始轮询上游清单。返回本地清单地址。</summary>
    public async Task<string> StartAsync(int preferredPort = 0)
    {
        _cts = new CancellationTokenSource();
        _listener = new HttpListener();
        Port = preferredPort;
        while (true)
        {
            try
            {
                _listener = new HttpListener();
                _listener.Prefixes.Add($"http://127.0.0.1:{Port}/");
                _listener.Start();
                break;
            }
            catch
            {
                Port = Port == 0 ? 47000 + Random.Shared.Next(2000) : Port + 1; // 端口被占：顺延重试
            }
        }
        _ = Task.Run(() => ServeLoopAsync(_cts.Token));
        _pollTask = Task.Run(() => PollLoopAsync(_cts.Token));
        await Task.CompletedTask;
        return LocalPlaylistUrl;
    }

    private async Task ServeLoopAsync(CancellationToken ct)
    {
        while (!ct.IsCancellationRequested)
        {
            HttpListenerContext ctx;
            try { ctx = await _listener!.GetContextAsync().WaitAsync(ct); }
            catch (OperationCanceledException) { return; }
            catch { continue; }
            _ = Task.Run(() => HandleAsync(ctx, ct), ct);
        }
    }

    private async Task HandleAsync(HttpListenerContext ctx, CancellationToken ct)
    {
        try
        {
            var path = ctx.Request.Url?.AbsolutePath ?? "";
            if (path.EndsWith("index.m3u8", StringComparison.Ordinal))
            {
                string body;
                lock (_listLock)
                {
                    var sb = new StringBuilder("#EXTM3U\n#EXT-X-VERSION:3\n#EXT-X-TARGETDURATION:3\n#EXT-X-MEDIA-SEQUENCE:");
                    sb.Append(_window.Count > 0 ? _window[0] : 0).Append('\n');
                    foreach (var seq in _window)
                    {
                        var seg = _segments.TryGetValue(seq, out var s) ? s : null;
                        sb.Append("#EXTINF:").Append(seg?.DurationSec.ToString(System.Globalization.CultureInfo.InvariantCulture) ?? "3.0")
                          .Append(",\nhttp://127.0.0.1:").Append(Port).Append("/seg/").Append(seq).Append('\n');
                    }
                    body = sb.ToString();
                }
                byte[] b = Encoding.UTF8.GetBytes(body);
                ctx.Response.ContentType = "application/vnd.apple.mpegurl";
                await ctx.Response.OutputStream.WriteAsync(b, ct);
            }
            else if (path.StartsWith("/seg/", StringComparison.Ordinal) &&
                     long.TryParse(path["/seg/".Length..], out var seq))
            {
                byte[] payload = await GetProcessedAsync(seq, ct);
                ctx.Response.ContentType = "video/mp2t";
                await ctx.Response.OutputStream.WriteAsync(payload, ct);
            }
            ctx.Response.StatusCode = 200;
        }
        catch (OperationCanceledException) { /* 站停 */ }
        catch { try { ctx.Response.StatusCode = 502; } catch { } }
        finally { try { ctx.Response.Close(); } catch { } }
    }

    /// <summary>取加工后分片：缓存命中直出；未就绪等加工完成（内核侧起播缓冲口径）。</summary>
    private async Task<byte[]> GetProcessedAsync(long seq, CancellationToken ct)
    {
        while (true)
        {
            if (_ready.TryGetValue(seq, out var done)) return done;
            if (_processing.TryGetValue(seq, out var t)) { await t.WaitAsync(ct); continue; }
            if (!_segments.TryGetValue(seq, out var seg)) throw new InvalidOperationException($"分片 {seq} 不在窗内");
            var task = Task.Run(() => ProcessOne(seg), ct);
            _processing[seq] = task;
            await task.WaitAsync(ct);
        }
    }

    private void ProcessOne(HlsPlaylist.Segment seg)
    {
        try
        {
            var bytes = FetchAsync(seg.Url, CancellationToken.None).GetAwaiter().GetResult();
            using var ms = new MemoryStream();
            var acct = _engine.ProcessSegment(seg, bytes, ms);
            _ready[seg.Seq] = ms.ToArray();
        }
        catch
        {
            // 加工失败=原片直出（播放永不被挡，账由引擎侧记）
            try { _ready[seg.Seq] = FetchAsync(seg.Url, CancellationToken.None).GetAwaiter().GetResult(); } catch { }
        }
        finally { _processing.TryRemove(seg.Seq, out _); }
    }

    private async Task PollLoopAsync(CancellationToken ct)
    {
        var uri = new Uri(_upstreamUrl);
        while (!ct.IsCancellationRequested)
        {
            try
            {
                var body = await FetchAsync(uri.ToString(), ct);
                var text = Encoding.UTF8.GetString(body);
                if (HlsPlaylist.IsMaster(text))
                {
                    var low = HlsPlaylist.PickLowestVariant(text, uri);
                    if (low is null) throw new InvalidOperationException("主清单无变体");
                    uri = new Uri(low);
                    continue;
                }
                var pl = HlsPlaylist.Parse(text, uri);
                if (pl.Segments.Count == 0) { await Task.Delay(1000, ct); continue; }

                if (_nextSeq < 0)
                {
                    // 首轮：只认最后 2 片（直播口径：不追旧账，从直播沿进站）
                    var start = Math.Max(0, pl.Segments.Count - 2);
                    _nextSeq = (pl.MediaSequence ?? 0) + start;
                    foreach (var s in pl.Segments.Skip(start)) Enqueue(s);
                }
                else
                {
                    var base0 = pl.MediaSequence ?? _nextSeq;
                    if (base0 + pl.Segments.Count > _nextSeq)
                    {
                        var skip = (int)Math.Max(0, _nextSeq - base0);
                        for (var i = skip; i < pl.Segments.Count; i++)
                        {
                            var s = pl.Segments[i];
                            s.Seq = _nextSeq;
                            Enqueue(s);
                            _nextSeq++;
                        }
                    }
                }
            }
            catch (OperationCanceledException) { return; }
            catch { /* 轮询失败静默重试，连续失败由上层超时兜底 */ }
            await Task.Delay(500, ct);
        }
    }

    private void Enqueue(HlsPlaylist.Segment s)
    {
        _segments[s.Seq] = s;
        lock (_listLock)
        {
            _window.Add(s.Seq);
            while (_window.Count > 3) _window.RemoveAt(0);
        }
        // 新片即进加工流水线（预取+加工与播放沿并行，网络与加工时间不占播放）
        if (!_processing.ContainsKey(s.Seq))
        {
            var seg = s;
            var task = Task.Run(() => ProcessOne(seg), _cts!.Token);
            _processing[s.Seq] = task;
        }
    }

    public async ValueTask DisposeAsync()
    {
        _cts?.Cancel();
        try { if (_pollTask is not null) await _pollTask.ConfigureAwait(false); } catch { }
        try { _listener?.Stop(); } catch { }
        _cts?.Dispose();
        try { Disposed?.Invoke(); } catch { }
    }
}
