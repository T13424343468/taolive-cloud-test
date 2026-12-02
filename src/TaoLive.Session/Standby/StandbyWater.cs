using System.Net;
using System.Net.Sockets;
using System.Text;
using TaoLive.Contracts;

namespace TaoLive.Session.Standby;

/// <summary>分片抓取口（测试注入）：GET 全文返回字节；失败抛异常。生产走 HTTP，测试注入假账。</summary>
public delegate Task<byte[]> SegmentFetcher(Uri url, IReadOnlyDictionary<string, string>? headers, CancellationToken ct);

/// <summary>
/// 热备攒水器（三备铁律 3「热备只攒水不解码」）：纯网络活，维持直播窗口缓冲，不占解码器。
/// - HLS：清单轮询 + 分片下载环形缓冲 + 水位账 + 追直播头 + 死亡判定（连续 3 败）；
///   本地水服务（127.0.0.1 缓存反代 + 清单改写），换屏时内核直接装载 ProxyUrl，存水整包喂入（老板令「第一时间灌」）。
/// - 非 HLS 直连流：只探活无水（ProxyUrl=null，WaterMs 恒 0）。
/// - 水位旋钮对齐主路（铁律 7）：就绪线=主路起播水位，不另设独立线（废 vc160 刀③ 7 秒线）。
/// </summary>
public sealed class StandbyWater : IAsyncDisposable
{
    /// <summary>死亡判定：连续抓取失败达此数判死（方案档：连续 3 败）。</summary>
    public const int DeathStreakCap = 3;
    /// <summary>追直播头：缓冲尾落后直播头超过此分片数即弃旧账跳边（铁律 10）。</summary>
    public const int ChaseLagSegments = 6;

    private readonly SourceInfo _source;
    private readonly SegmentFetcher _fetcher;
    private readonly TimeProvider _clock;
    private readonly StandbyWaterOptions _options;
    private readonly CancellationTokenSource _cts = new();
    private readonly object _lock = new();
    private readonly Queue<BufferedSegment> _buffer = new();
    private readonly Dictionary<string, byte[]> _segmentBytes = new(StringComparer.Ordinal);    // 环形缓冲字节账（按代理 id）
    private readonly Dictionary<string, string> _originByProxyId = new(StringComparer.Ordinal); // 代理 id → 原始分片地址
    private readonly Dictionary<string, byte[]> _keyCache = new(StringComparer.Ordinal);        // 加密流密钥按需拉取缓存
    private Task? _loop;
    private HttpListener? _listener;
    private int _port;
    private long _waterMs;
    private long _bufferedBytes;
    private int _proxySeq;
    private int _failStreak;
    private bool _ready;
    private bool _dead;
    private bool _disposed;
    private string? _lastManifestBody;

    /// <summary>热备源。</summary>
    public SourceInfo Source => _source;
    /// <summary>是否 HLS（有水）；false=直连流只探活。</summary>
    public bool IsWaterCarrier { get; }
    /// <summary>本地水服务地址（内核换屏装载口）；非 HLS 或未启动为 null。</summary>
    public string? ProxyUrl { get; private set; }
    /// <summary>当前水位（毫秒）：缓冲中已取到分片的时长和（真实已取未播口径）。</summary>
    public long WaterMs => Interlocked.Read(ref _waterMs);
    /// <summary>就绪：水位达到就绪线（对齐主路起播水位），可喂换屏。</summary>
    public bool IsReady => Volatile.Read(ref _ready);
    /// <summary>判死：连续抓取失败达上限。</summary>
    public bool IsDead => Volatile.Read(ref _dead);

    /// <summary>就绪沿（首次水位达就绪线）：竞速判据输入。</summary>
    public event EventHandler<StandbyWater>? Ready;
    /// <summary>死亡沿（连续 3 败）：补位输入。</summary>
    public event EventHandler<StandbyWater>? Died;

    public StandbyWater(SourceInfo source, SegmentFetcher fetcher, TimeProvider? clock = null,
        StandbyWaterOptions? options = null)
    {
        _source = source;
        _fetcher = fetcher;
        _clock = clock ?? TimeProvider.System;
        _options = options ?? new StandbyWaterOptions();
        IsWaterCarrier = source.SourceType.Equals(SourceType.Hls, StringComparison.OrdinalIgnoreCase);
    }

    /// <summary>启动攒水：HLS 起清单轮询循环与本地水服务；非 HLS 只探活一次（活着即就绪）。</summary>
    public async Task StartAsync(CancellationToken ct)
    {
        ObjectDisposedException.ThrowIf(_disposed, this);
        if (!IsWaterCarrier)
        {
            if (await ProbeAliveAsync(ct).ConfigureAwait(false)) MarkReady();
            else MarkDead("probe_failed");
            return;
        }
        StartProxy();
        _loop = Task.Run(() => RunLoopAsync(_cts.Token), CancellationToken.None);
    }

    // ============ 攒水主循环 ============

    private async Task RunLoopAsync(CancellationToken ct)
    {
        while (!ct.IsCancellationRequested && !_dead)
        {
            try
            {
                await PollManifestAsync(ct).ConfigureAwait(false);
                Interlocked.Exchange(ref _failStreak, 0);
            }
            catch (Exception ex) when (ex is not OperationCanceledException)
            {
                var streak = Interlocked.Increment(ref _failStreak);
                if (streak >= DeathStreakCap)
                {
                    MarkDead(ex.Message);
                    return;
                }
            }
            try { await Task.Delay(TimeSpan.FromMilliseconds(_options.PollIntervalMs), _clock, ct).ConfigureAwait(false); }
            catch (OperationCanceledException) { return; }
        }
    }

    private async Task PollManifestAsync(CancellationToken ct)
    {
        var body = await FetchTextAsync(new Uri(_source.Url), ct).ConfigureAwait(false);
        if (body.Contains("#EXT-X-ENDLIST", StringComparison.Ordinal))
            throw new InvalidOperationException("standby manifest ended (not live)");
        _lastManifestBody = body;
        var baseUri = new Uri(_source.Url);
        var segments = HlsParser.ParseSegments(body, baseUri);
        if (segments.Count == 0) return;

        lock (_lock)
        {
            // 追直播头（铁律 10）：缓冲尾已滚出最新清单或落后过多→弃旧账跳边，保证随时有新鲜料
            var lastOrigin = _buffer.Count > 0 ? _buffer.Last().OriginUrl : null;
            var lastIdx = lastOrigin is null ? -1 : segments.FindIndex(s => s.OriginUrl == lastOrigin);
            if (_buffer.Count > 0 && (lastIdx < 0 || segments.Count - 1 - lastIdx > ChaseLagSegments))
                ResetBufferLocked();
            foreach (var seg in segments)
            {
                if (_originByProxyId.ContainsValue(seg.OriginUrl)) continue;   // 已在账
                var proxyId = $"seg{Interlocked.Increment(ref _proxySeq)}";
                _originByProxyId[proxyId] = seg.OriginUrl;
                _buffer.Enqueue(new BufferedSegment(proxyId, seg.DurationMs, seg.OriginUrl));
            }
        }
        await FillBufferAsync(ct).ConfigureAwait(false);
        UpdateWater();
        CheckReady();
    }

    /// <summary>按序抓分片入环形缓冲：字节顶到上限即停（有多少灌多少，全速不设慢速档——老板令 21:52）。</summary>
    private async Task FillBufferAsync(CancellationToken ct)
    {
        List<BufferedSegment> pending;
        lock (_lock)
            pending = _buffer.Where(b => !_segmentBytes.ContainsKey(b.ProxyId)).ToList();
        foreach (var seg in pending)
        {
            long buffered;
            lock (_lock) buffered = _bufferedBytes;
            if (buffered >= _options.MaxBufferBytes) break;
            ct.ThrowIfCancellationRequested();
            var data = await _fetcher(new Uri(seg.OriginUrl), StandbyWater.ParseHeaders(_source.Headers), ct)
                .ConfigureAwait(false);
            lock (_lock)
            {
                if (!_segmentBytes.TryAdd(seg.ProxyId, data)) continue;
                _bufferedBytes += data.Length;
                EvictOldestLocked();
            }
        }
    }

    /// <summary>环形缓冲淘汰：字节超限从最旧开始逐出（逐出段内核要时走按需拉取兜底）。</summary>
    private void EvictOldestLocked()
    {
        while (_bufferedBytes > _options.MaxBufferBytes && _buffer.Count > 0)
        {
            var oldest = _buffer.Peek();
            if (!_segmentBytes.ContainsKey(oldest.ProxyId)) { _buffer.Dequeue(); continue; }
            _bufferedBytes -= _segmentBytes[oldest.ProxyId].Length;
            _segmentBytes.Remove(oldest.ProxyId);
            _buffer.Dequeue();
        }
    }

    private void UpdateWater()
    {
        lock (_lock)
        {
            var water = _buffer.Where(b => _segmentBytes.ContainsKey(b.ProxyId)).Sum(b => b.DurationMs);
            Interlocked.Exchange(ref _waterMs, water);
        }
    }

    private void CheckReady()
    {
        if (Volatile.Read(ref _ready)) return;
        if (WaterMs >= _options.ReadyWaterMs) MarkReady();
    }

    private void MarkReady()
    {
        Volatile.Write(ref _ready, true);
        try { Ready?.Invoke(this, this); } catch { /* 通知失败不拖垮攒水 */ }
    }

    private void MarkDead(string reason)
    {
        Volatile.Write(ref _dead, true);
        try { Died?.Invoke(this, this); } catch { /* 通知失败不拖垮攒水 */ }
    }

    private void ResetBufferLocked()
    {
        _buffer.Clear();
        _segmentBytes.Clear();
        _bufferedBytes = 0;
        Interlocked.Exchange(ref _waterMs, 0);
        Volatile.Write(ref _ready, false);
    }

    // ============ 本地水服务（127.0.0.1 缓存反代 + 清单改写） ============

    private void StartProxy()
    {
        _port = _options.ProxyPort ?? GetFreePort();
        _listener = new HttpListener();
        _listener.Prefixes.Add($"http://127.0.0.1:{_port}/");
        _listener.Start();
        ProxyUrl = $"http://127.0.0.1:{_port}/standby.m3u8";
        _ = Task.Run(() => AcceptLoopAsync(_cts.Token), CancellationToken.None);
    }

    private static int GetFreePort()
    {
        using var tmp = new TcpListener(IPAddress.Loopback, 0);
        tmp.Start();
        var port = ((IPEndPoint)tmp.LocalEndpoint).Port;
        tmp.Stop();
        return port;
    }

    private async Task AcceptLoopAsync(CancellationToken ct)
    {
        var listener = _listener;
        if (listener is null) return;
        while (!ct.IsCancellationRequested)
        {
            HttpListenerContext ctx;
            try { ctx = await listener.GetContextAsync().ConfigureAwait(false); }
            catch (Exception) when (ct.IsCancellationRequested) { return; }
            catch (Exception) when (!ct.IsCancellationRequested) { continue; }
            _ = Task.Run(() => ServeAsync(ctx, ct), CancellationToken.None);
        }
    }

    private async Task ServeAsync(HttpListenerContext ctx, CancellationToken ct)
    {
        try
        {
            var path = ctx.Request.Url?.AbsolutePath ?? "/";
            if (path.EndsWith("/standby.m3u8", StringComparison.Ordinal))
            {
                var manifest = BuildRewrittenManifest();
                await WriteResponseAsync(ctx, 200, "application/vnd.apple.mpegurl",
                    Encoding.UTF8.GetBytes(manifest), ct).ConfigureAwait(false);
                return;
            }
            if (path.Contains("/key/", StringComparison.Ordinal))
            {
                // 加密流密钥：按需拉取（清单改写指向本地，取到即缓存）
                var hex = Path.GetFileName(path);
                var originUrl = Encoding.UTF8.GetString(Convert.FromHexString(hex));
                byte[]? key;
                lock (_lock) _keyCache.TryGetValue(originUrl, out key);
                key ??= await _fetcher(new Uri(originUrl), StandbyWater.ParseHeaders(_source.Headers), ct)
                    .ConfigureAwait(false);
                lock (_lock) _keyCache[originUrl] = key;
                await WriteResponseAsync(ctx, 200, "application/octet-stream", key, ct).ConfigureAwait(false);
                return;
            }
            var segId = Path.GetFileNameWithoutExtension(path);
            byte[]? payload;
            lock (_lock) _segmentBytes.TryGetValue(segId, out payload);
            payload ??= await FetchOnDemandAsync(segId, ct).ConfigureAwait(false);   // 被逐出/未及抓取：按需拉取
            if (payload is null)
            {
                await WriteResponseAsync(ctx, 404, "application/octet-stream", [], ct).ConfigureAwait(false);
                return;
            }
            await WriteResponseAsync(ctx, 200, "video/mp2t", payload, ct).ConfigureAwait(false);
        }
        catch { /* 单请求失败不断服务 */ }
        finally
        {
            try { ctx.Response.Close(); } catch { /* 已断开 */ }
        }
    }

    /// <summary>清单改写：分片与密钥 URI 全部指向本地代理。</summary>
    private string BuildRewrittenManifest()
    {
        if (_lastManifestBody is null) return "";
        var baseUri = new Uri(_source.Url);
        var sb = new StringBuilder();
        foreach (var raw in _lastManifestBody.Split('\n'))
        {
            var line = raw.TrimEnd('\r');
            if (line.StartsWith("#EXT-X-KEY", StringComparison.Ordinal))
            {
                sb.AppendLine(RewriteKeyLine(line, baseUri));
                continue;
            }
            if (line.StartsWith("#", StringComparison.Ordinal) || line.Length == 0)
            {
                sb.AppendLine(line);
                continue;
            }
            var abs = new Uri(baseUri, line).ToString();
            string proxyId;
            lock (_lock)
            {
                proxyId = _originByProxyId.FirstOrDefault(kv => kv.Value == abs).Key
                          ?? $"seg{Interlocked.Increment(ref _proxySeq)}";
                _originByProxyId.TryAdd(proxyId, abs);
            }
            sb.AppendLine($"{_options.ProxyBase}{proxyId}");
        }
        return sb.ToString();
    }

    private string RewriteKeyLine(string line, Uri baseUri)
    {
        var m = System.Text.RegularExpressions.Regex.Match(line, "URI=\"(?<u>[^\"]+)\"");
        if (!m.Success) return line;
        var abs = new Uri(baseUri, m.Groups["u"].Value).ToString();
        var hex = Convert.ToHexString(Encoding.UTF8.GetBytes(abs));
        return line.Replace(m.Groups["u"].Value, $"{_options.ProxyBase}key/{hex}", StringComparison.Ordinal);
    }

    private async Task<byte[]?> FetchOnDemandAsync(string segId, CancellationToken ct)
    {
        string? origin;
        lock (_lock) _originByProxyId.TryGetValue(segId, out origin);
        if (origin is null) return null;
        var data = await _fetcher(new Uri(origin), StandbyWater.ParseHeaders(_source.Headers), ct).ConfigureAwait(false);
        lock (_lock)
        {
            _segmentBytes[segId] = data;
            _bufferedBytes += data.Length;
            EvictOldestLocked();
        }
        return data;
    }

    private async Task WriteResponseAsync(HttpListenerContext ctx, int status, string contentType,
        byte[] body, CancellationToken ct)
    {
        ctx.Response.StatusCode = status;
        ctx.Response.ContentType = contentType;
        ctx.Response.ContentLength64 = body.Length;
        if (body.Length > 0)
            await ctx.Response.OutputStream.WriteAsync(body, ct).ConfigureAwait(false);
    }

    // ============ 探活（非 HLS 直连流：只探活无水） ============

    private async Task<bool> ProbeAliveAsync(CancellationToken ct)
    {
        try
        {
            var data = await _fetcher(new Uri(_source.Url), StandbyWater.ParseHeaders(_source.Headers), ct)
                .ConfigureAwait(false);
            return data.Length > 0;
        }
        catch { return false; }
    }

    // ============ 工具 ============

    private async Task<string> FetchTextAsync(Uri url, CancellationToken ct)
    {
        var data = await _fetcher(url, StandbyWater.ParseHeaders(_source.Headers), ct).ConfigureAwait(false);
        return Encoding.UTF8.GetString(data);
    }

    internal static IReadOnlyDictionary<string, string>? ParseHeaders(string? raw)
    {
        if (string.IsNullOrWhiteSpace(raw)) return null;
        try
        {
            var parsed = System.Text.Json.JsonSerializer.Deserialize<Dictionary<string, string>>(raw);
            return parsed is null ? null : new Dictionary<string, string>(parsed);
        }
        catch { return null; }
    }

    /// <summary>换屏喂水口：交出本地水服务地址（内核装载即得全部存水）；非 HLS 或未就绪返回 null。</summary>
    public string? TakeFeedUrl() => IsReady ? ProxyUrl : null;

    public async ValueTask DisposeAsync()
    {
        if (_disposed) return;
        _disposed = true;
        await _cts.CancelAsync().ConfigureAwait(false);
        try { if (_loop is not null) await _loop.WaitAsync(TimeSpan.FromSeconds(2)).ConfigureAwait(false); }
        catch { /* 收尾超时不阻断弃装 */ }
        try { _listener?.Stop(); } catch { /* 幂等无害 */ }
        _listener?.Close();
        _cts.Dispose();
    }

    private sealed record BufferedSegment(string ProxyId, long DurationMs, string OriginUrl);
}

/// <summary>攒水器旋钮（对齐主路水位旋钮，铁律 7；端壳下发覆盖由会话层换算后传入）。</summary>
public sealed class StandbyWaterOptions
{
    /// <summary>清单轮询间隔（毫秒）。</summary>
    public int PollIntervalMs { get; init; } = 2_000;
    /// <summary>就绪水位线（毫秒）：对齐主路起播水位（出厂 1200）。</summary>
    public long ReadyWaterMs { get; init; } = 1_200;
    /// <summary>环形缓冲字节上限（热备稳态增量每秒不足 1MB，方案档七；24MB≈两路热备 30 秒窗口）。</summary>
    public long MaxBufferBytes { get; init; } = 24 * 1024 * 1024;
    /// <summary>本地水服务端口（null=系统分配）。</summary>
    public int? ProxyPort { get; init; }
    /// <summary>代理分片/密钥路径前缀。</summary>
    public string ProxyBase { get; init; } = "/standby/";
    /// <summary>竞速超时（方案档五.2，出厂 15 秒；测试注入短窗）。</summary>
    public TimeSpan RaceTimeout { get; init; } = TimeSpan.FromSeconds(15);
}

/// <summary>HLS 媒体清单极简解析（媒体清单口径，主清单另择路）。</summary>
public static class HlsParser
{
    public sealed record HlsSegment(long DurationMs, string OriginUrl);

    public static List<HlsSegment> ParseSegments(string body, Uri baseUri)
    {
        var result = new List<HlsSegment>();
        double pendingDuration = 0;
        foreach (var raw in body.Split('\n'))
        {
            var line = raw.TrimEnd('\r').Trim();
            if (line.StartsWith("#EXTINF:", StringComparison.Ordinal))
            {
                var v = line["#EXTINF:".Length..].Split(',')[0];
                double.TryParse(v, System.Globalization.CultureInfo.InvariantCulture, out pendingDuration);
                continue;
            }
            if (line.StartsWith("#EXT-X-KEY", StringComparison.Ordinal)) continue;
            if (line.StartsWith("#", StringComparison.Ordinal) || line.Length == 0) continue;
            if (pendingDuration > 0)
            {
                result.Add(new HlsSegment((long)(pendingDuration * 1000), new Uri(baseUri, line).ToString()));
                pendingDuration = 0;
            }
        }
        return result;
    }
}
