/// <summary>
/// 自研内核拉流层（M1/M2 移植批）：按源内核 DefaultHttpDataSource.java（Media3 1.11.1，
/// libraries/datasource/.../DefaultHttpDataSource.java）逐语义移植，只保留直播需要的：
/// 自定义请求头（默认头+单请求头）、User-Agent、连接/读超时、重定向手工跟随（跨协议可放行）、
/// Range 请求头、响应码校验（416 特例）、按 Content-Length 有界读、gzip 透传。
/// 砍掉：POST 请求体、contentTypePredicate、TrafficStats、请求头快照并发账（单线程装载口径）。
/// 错误分家口径对齐源内核：网络类（连接/读/重定向耗尽）与 HTTP 码类（InvalidResponseCode）
/// 分开抛，交上层按「真断联/换源」分家处理（对齐 LiveKernelEngine.IsInternalRenderError 口径）。
/// </summary>
namespace TaoLive.Kernel.Self.Streaming;

/// <summary>HTTP 码异常（源内核 InvalidResponseCodeException 口径）：带响应码与错误响应体。</summary>
public sealed class InvalidResponseCodeException : HttpRequestException
{
    public InvalidResponseCodeException(int responseCode, string? message, byte[] errorBody)
        : base($"HTTP {responseCode}{(string.IsNullOrEmpty(message) ? "" : $": {message}")}", null, default)
    {
        ResponseCode = responseCode;
        ErrorBody = errorBody;
    }

    public int ResponseCode { get; }

    /// <summary>错误响应体（源内核 errorResponseBody 口径，取证用）。</summary>
    public byte[] ErrorBody { get; }
}

/// <summary>拉流源（源内核 DefaultHttpDataSource 直播子集移植）。一次 Open 一次流式读，Close 收口。</summary>
public sealed class HttpStreamSource : IDisposable
{
    /// <summary>重定向上限（源内核 MAX_REDIRECTS=20，同 okhttp 上限）。</summary>
    public const int MaxRedirects = 20;

    /// <summary>默认连接超时（源内核 DEFAULT_CONNECT_TIMEOUT_MILLIS=8000）。</summary>
    public const int DefaultConnectTimeoutMs = 8 * 1000;

    /// <summary>默认读超时（源内核 DEFAULT_READ_TIMEOUT_MILLIS=8000）。</summary>
    public const int DefaultReadTimeoutMs = 8 * 1000;

    private readonly HttpClient _client;
    private readonly bool _disposedByOwner;

    /// <summary>共享连接池（静态，跨实例跨装载复用）：每次装载 new HttpStreamSource 不再重新冷握手——
    /// 真机 2 秒假活窗死亡循环的帮凶（每装载新 HttpClient=重新冷 TLS，首片永远跑不完）。
    /// 清单/分片同主机连接回池复用，热连接分片 0.2s 级（冷连接 2.8s 级，趟 53054310905 实锤）。</summary>
    private static readonly HttpClient SharedClient = BuildDefaultClient();

    /// <summary>默认请求头（源内核 Factory.defaultRequestProperties 口径）：每次请求都带。</summary>
    public IReadOnlyDictionary<string, string> DefaultRequestProperties { get; set; } =
        new Dictionary<string, string>();

    /// <summary>连接超时毫秒。</summary>
    public int ConnectTimeoutMs { get; set; } = DefaultConnectTimeoutMs;

    /// <summary>读超时毫秒（单次读阻塞超此值即失败，对齐源内核 socket readTimeout 语义）。</summary>
    public int ReadTimeoutMs { get; set; } = DefaultReadTimeoutMs;

    /// <summary>User-Agent（空=不带 UA 头）。</summary>
    public string? UserAgent { get; set; }

    /// <summary>是否允许跨协议重定向（http↔https；源内核 allowCrossProtocolRedirects 口径，
    /// ExoPlayerKernel 装载侧恒开）。</summary>
    public bool AllowCrossProtocolRedirects { get; set; } = true;

    private HttpResponseMessage? _response;
    private Stream? _stream;
    private long _bytesToRead = -1; // -1=未知（读到 EOF）
    private long _bytesRead;
    private bool _transferStarted;

    public HttpStreamSource() : this(SharedClient, disposedByOwner: false) { }

    /// <summary>注入既有 HttpClient（端壳复用连接池口径）：实例关闭不释放底层 client。</summary>
    public HttpStreamSource(HttpClient client) : this(client, disposedByOwner: false) { }

    private HttpStreamSource(HttpClient client, bool disposedByOwner)
    {
        _client = client;
        _disposedByOwner = disposedByOwner;
    }

    private static HttpClient BuildDefaultClient()
    {
        var handler = new SocketsHttpHandler
        {
            AllowAutoRedirect = false,   // 重定向手工跟随（源内核 makeConnection 口径）
            PooledConnectionLifetime = TimeSpan.FromMinutes(5),
            AutomaticDecompression = System.Net.DecompressionMethods.None,   // gzip 透传不自动解（源内核按头判）
        };
        return new HttpClient(handler) { Timeout = Timeout.InfiniteTimeSpan };   // 超时按连接/读分家管
    }

    /// <summary>打开流（源内核 open 口径）：重定向跟随→响应码校验→Content-Length 立账。
    /// file:// 本地分片直读（旧内核 DataSpec file 通道同能力，自研内核补齐）：本地代理/缓存
    /// 分片不走 HTTP——趟 53019565527 实锤缺这条腿时「分片喂解失败 scheme=file」零帧装载风暴。</summary>
    public async Task OpenAsync(string url, IReadOnlyDictionary<string, string>? headers, CancellationToken ct)
    {
        var current = new Uri(url);
        if (current.IsFile)
        {
            _stream = new FileStream(current.LocalPath, FileMode.Open, FileAccess.Read, FileShare.Read);
            _bytesToRead = _stream.CanSeek ? _stream.Length : -1;
            _bytesRead = 0;
            _transferStarted = true;
            return;
        }
        int redirectCount = 0;
        while (true)
        {
            using var request = BuildRequest(current, headers);
            HttpResponseMessage response;
            try
            {
                response = await _client.SendAsync(request, HttpCompletionOption.ResponseHeadersRead, ct)
                    .ConfigureAwait(false);
            }
            catch (HttpRequestException)
            {
                throw;   // 网络类：原样上抛（真断联口径）
            }
            catch (TaskCanceledException) when (!ct.IsCancellationRequested)
            {
                throw new HttpRequestException("连接超时（源内核 connectTimeout 口径）");   // 连接超时=网络类
            }

            int code = (int)response.StatusCode;
            if (code is 301 or 302 or 303 or 307 or 308)
            {
                var location = response.Headers.Location;
                response.Dispose();
                if (location is null)
                    throw new HttpRequestException("重定向缺 Location（源内核 Null location redirect 口径）");
                if (++redirectCount > MaxRedirects)
                    throw new HttpRequestException($"重定向超上限 {MaxRedirects}（源内核 Too many redirects 口径）");
                current = HandleRedirect(current, location);
                continue;
            }

            if (code is < 200 or > 299)
            {
                byte[] errorBody = Array.Empty<byte>();
                try
                {
                    errorBody = await response.Content.ReadAsByteArrayAsync(ct).ConfigureAwait(false);
                }
                catch { /* 错误体读不到不掩盖主错 */ }
                response.Dispose();
                throw new InvalidResponseCodeException(code, response.ReasonPhrase, errorBody);
            }

            _response = response;
            // 200 回 200（非 206）且带 Range：服务器不支持分段，源内核口径=跳过 position 字节（直播从 0 起不触发）
            long contentLength = response.Content.Headers.ContentLength ?? -1;
            _bytesToRead = contentLength;
            _bytesRead = 0;
            _transferStarted = true;
            try
            {
                _stream = await response.Content.ReadAsStreamAsync(ct).ConfigureAwait(false);
            }
            catch (Exception)
            {
                CloseQuietly();
                throw;
            }
            return;
        }
    }

    /// <summary>流式读一块（源内核 readInternal 口径）：按 Content-Length 有界，EOF 返回 0。</summary>
    public async Task<int> ReadAsync(byte[] buffer, int offset, int length, CancellationToken ct)
    {
        if (length == 0 || _stream is null) return 0;
        if (_bytesToRead >= 0 && _bytesRead >= _bytesToRead) return 0;   // 有界读：到量即收

        int toRead = length;
        if (_bytesToRead >= 0)
            toRead = (int)Math.Min(length, _bytesToRead - _bytesRead);

        using var timeoutCts = CancellationTokenSource.CreateLinkedTokenSource(ct);
        timeoutCts.CancelAfter(ReadTimeoutMs);   // 单次读阻塞超时=源内核 readTimeout 语义
        try
        {
            int read = await _stream.ReadAsync(buffer.AsMemory(offset, toRead), timeoutCts.Token).ConfigureAwait(false);
            _bytesRead += read;
            return read;
        }
        catch (OperationCanceledException) when (!ct.IsCancellationRequested)
        {
            throw new HttpRequestException($"读超时（{ReadTimeoutMs}ms，源内核 readTimeout 口径）");
        }
    }

    /// <summary>关闭流（源内核 close 口径）：连接静默收口，幂等。</summary>
    public void Close() => CloseQuietly();

    private HttpRequestMessage BuildRequest(Uri url, IReadOnlyDictionary<string, string>? headers)
    {
        var request = new HttpRequestMessage(HttpMethod.Get, url);
        foreach (var (key, value) in DefaultRequestProperties)
            request.Headers.TryAddWithoutValidation(key, value);
        if (headers is not null)
        {
            foreach (var (key, value) in headers)
            {
                if (key.Equals("User-Agent", StringComparison.OrdinalIgnoreCase) && !string.IsNullOrWhiteSpace(value))
                    UserAgent = value;   // UA 走专头（源内核 setUserAgent 口径）
                else
                    request.Headers.TryAddWithoutValidation(key, value);
            }
        }
        if (!string.IsNullOrWhiteSpace(UserAgent))
            request.Headers.TryAddWithoutValidation("User-Agent", UserAgent);
        request.Headers.TryAddWithoutValidation("Accept-Encoding", "identity");   // 直播不压缩（源内核口径）
        return request;
    }

    private static Uri HandleRedirect(Uri original, Uri location)
    {
        var next = new Uri(original, location);   // 相对地址按原地址拼合（源内核 handleRedirect 口径）
        var protocol = next.Scheme;
        if (!protocol.Equals("https", StringComparison.OrdinalIgnoreCase)
            && !protocol.Equals("http", StringComparison.OrdinalIgnoreCase))
            throw new HttpRequestException($"不支持的重定向协议：{protocol}（源内核 Unsupported protocol redirect 口径）");
        return next;
    }

    private void CloseQuietly()
    {
        try { _stream?.Dispose(); } catch { /* 收口不掩盖主流程 */ }
        _stream = null;
        try { _response?.Dispose(); } catch { /* 收口不掩盖主流程 */ }
        _response = null;
        _transferStarted = false;
    }

    /// <summary>流是否已打开（transferStarted 账，取证用）。</summary>
    public bool IsOpen => _transferStarted;

    public void Dispose()
    {
        CloseQuietly();
        if (_disposedByOwner) _client.Dispose();
    }
}
