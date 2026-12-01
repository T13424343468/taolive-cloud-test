using System.Net.Http.Headers;
using TaoLive.Contracts;

namespace TaoLive.Services;

/// <summary>
/// 探活调度（设计书 4.2/4.3 供血）。
/// 判死：连续 N 次失败且永久类（404/format）→ 拉黑；可自愈类降频重探；慢源降权不拉黑；
/// 拉黑源 7 天低频复活重探，活了自动解黑。全部经播放优先资源闸让路。
/// </summary>
public sealed class ProbeScheduler : IProbeScheduler
{
    /// <summary>判死阈值：连续失败次数（起步值，可配）。</summary>
    public int DeathStreak { get; set; } = 3;
    /// <summary>慢源阈值（毫秒）。</summary>
    public int SlowLatencyMs { get; set; } = 3000;
    /// <summary>拉黑源复活重探周期。</summary>
    public TimeSpan ResurrectInterval { get; set; } = TimeSpan.FromDays(7);
    /// <summary>单轮处理上限。</summary>
    public int BatchLimit { get; set; } = 50;

    private readonly ISourceRepository _sources;
    private readonly ISourceProbeQueueRepository _queue;
    private readonly ISourceStatsRepository _stats;
    private readonly IResourceGate _gate;
    private readonly HttpClient _http;
    private readonly IProbeNetworkReporter? _reporter;
    private readonly TimeProvider _clock;

    /// <summary>探活结果回报（资源闸弱网检测的数据来源）。</summary>
    public interface IProbeNetworkReporter
    {
        void Report(bool success, int latencyMs);
    }

    public ProbeScheduler(
        ISourceRepository sources,
        ISourceProbeQueueRepository queue,
        ISourceStatsRepository stats,
        IResourceGate gate,
        HttpClient http,
        IProbeNetworkReporter? reporter = null,
        TimeProvider? clock = null)
    {
        _sources = sources;
        _queue = queue;
        _stats = stats;
        _gate = gate;
        _http = http;
        _reporter = reporter;
        _clock = clock ?? TimeProvider.System;
    }

    public async Task RunDueAsync(CancellationToken ct)
    {
        var due = await _queue.GetDueAsync(Now().UtcDateTime, BatchLimit, ct);
        foreach (var item in due)
        {
            ct.ThrowIfCancellationRequested();
            // 播放优先：拿不到闸就整轮退出，队列原样保留（下轮再探）
            if (!_gate.TryAcquire("probe", out var lease))
                return;
            using (lease)
            {
                await ProbeOneAsync(item.SourceId, item.FailStreak, ct);
            }
        }
    }

    public async Task EnqueueAsync(long sourceId, bool priority, CancellationToken ct)
    {
        var due = priority ? Now() : Now().AddMinutes(5);
        await _queue.EnqueueAsync(sourceId, due.ToString("O"), priority ? 1 : 0, ct);
    }

    public async Task ResurrectAsync(long sourceId, CancellationToken ct)
    {
        // 拉黑源低频复活重探；探活成功后自动解黑（ProbeOneAsync 内）
        await _queue.EnqueueAsync(sourceId, Now().Add(ResurrectInterval).ToString("O"), 0, ct);
    }

    private async Task ProbeOneAsync(long sourceId, int failStreak, CancellationToken ct)
    {
        var source = await _sources.GetByIdAsync(sourceId, ct);
        if (source is null)
        {
            await _queue.DequeueAsync(sourceId, ct);
            return;
        }

        var (success, latencyMs, failReason, contentType) = await ProbeHttpAsync(source, ct);
        _reporter?.Report(success, latencyMs ?? SlowLatencyMs);

        var stat = new SourceStatsEntity
        {
            SourceId = sourceId,
            CheckAt = NowText(),
            Success = success,
            LatencyMs = latencyMs,
            FailReason = failReason,
            NetClass = _gate.IsWeakNetwork ? NetClass.Weak : NetClass.Normal,
        };
        await _stats.InsertAsync(stat, ct);
        await _stats.TrimAsync(sourceId, 100, ct);

        var recent = await _stats.GetRecentAsync(sourceId, 10, ct);
        var score = ComputeQualityScore(recent);

        if (success)
        {
            // 行为复核改判（2026-12-01 落码）：按响应内容类型复核取票方式，不把 API 地址当死源拉黑
            await ReclassifyByBehaviorAsync(source, contentType, ct);
            var slow = IsConsistentlySlow(recent);
            await _sources.UpdateStatusAsync(sourceId, slow ? SourceStatus.Slow : SourceStatus.Ok, score, ct);
            if (source.Blacklisted)
                await _sources.SetBlacklistedAsync(sourceId, false, ct);   // 复活成功自动解黑
            await _queue.DequeueAsync(sourceId, ct);
            return;
        }

        // 失败路径：永久类连续 N 次判死拉黑；可自愈类降频重探不轻易拉黑
        var newStreak = failStreak + 1;
        await _sources.UpdateStatusAsync(sourceId, SourceStatus.Dead, score, ct);
        var permanent = failReason is not null && FailReason.IsPermanent(failReason);
        if (permanent && newStreak >= DeathStreak)
        {
            await _sources.SetBlacklistedAsync(sourceId, true, ct);
            await _queue.DequeueAsync(sourceId, ct);
            await _queue.EnqueueAsync(sourceId, Now().Add(ResurrectInterval).ToString("O"), 0, ct);
            return;
        }

        // 失败源插队重探：首次失败 priority=1 尽快确认死活，其后指数退避
        var backoff = TimeSpan.FromMinutes(Math.Min(5 * Math.Pow(2, newStreak - 1), 24 * 60));
        await _queue.DequeueAsync(sourceId, ct);
        await _queue.EnqueueAsync(sourceId, Now().Add(backoff).ToString("O"), newStreak == 1 ? 1 : 0, ct);
        await _queue.SetFailStreakAsync(sourceId, newStreak, ct);
    }

    private async Task<(bool Success, int? LatencyMs, string? FailReason, string? ContentType)> ProbeHttpAsync(SourceEntity source, CancellationToken ct)
    {
        using var cts = CancellationTokenSource.CreateLinkedTokenSource(ct);
        cts.CancelAfter(TimeSpan.FromSeconds(5));
        try
        {
            var sw = System.Diagnostics.Stopwatch.StartNew();
            using var req = new HttpRequestMessage(HttpMethod.Head, source.Url);
            if (!string.IsNullOrWhiteSpace(source.Headers))
                ApplyHeaders(req, source.Headers);
            using var resp = await _http.SendAsync(req, HttpCompletionOption.ResponseHeadersRead, cts.Token);
            if (resp.StatusCode == System.Net.HttpStatusCode.MethodNotAllowed ||
                resp.StatusCode == System.Net.HttpStatusCode.NotImplemented)
            {
                // HEAD 不支持则改用短 GET（Range 0-1）
                using var getReq = new HttpRequestMessage(HttpMethod.Get, source.Url);
                getReq.Headers.Range = new RangeHeaderValue(0, 1);
                if (!string.IsNullOrWhiteSpace(source.Headers))
                    ApplyHeaders(getReq, source.Headers);
                using var getResp = await _http.SendAsync(getReq, HttpCompletionOption.ResponseHeadersRead, cts.Token);
                sw.Stop();
                return (IsSuccess(getResp.StatusCode), (int)sw.ElapsedMilliseconds, null, getResp.Content.Headers.ContentType?.ToString());
            }
            sw.Stop();
            if (resp.StatusCode == System.Net.HttpStatusCode.NotFound)
                return (false, (int)sw.ElapsedMilliseconds, FailReason.NotFound, resp.Content.Headers.ContentType?.ToString());
            return (IsSuccess(resp.StatusCode), (int)sw.ElapsedMilliseconds, null, resp.Content.Headers.ContentType?.ToString());
        }
        catch (OperationCanceledException) when (!ct.IsCancellationRequested)
        {
            return (false, null, FailReason.Timeout, null);
        }
        catch (HttpRequestException ex)
        {
            var reason = ex.Message.Contains("404") ? FailReason.NotFound : FailReason.Other;
            return (false, null, reason, null);
        }
    }

    /// <summary>
    /// 行为复核改判（2026-12-01 落码）：探活拿到 2xx 后按响应内容类型复核取票方式——
    /// 流类型（mpegurl/video/mp2t/octet-stream）= 直连实锤，纠正误判的家族归类；
    /// JSON/HTML = API/页面地址：已知主机族改判对应取票方式，未知家族改判 pending_fix
    /// （不放行取票也不直喂内核，更不当死源拉黑）。
    /// </summary>
    private async Task ReclassifyByBehaviorAsync(SourceEntity source, string? contentType, CancellationToken ct)
    {
        if (string.IsNullOrWhiteSpace(contentType))
            return;
        var ctLower = contentType.ToLowerInvariant();
        string kind;
        if (ctLower.Contains("mpegurl") || ctLower.Contains("video/") ||
            ctLower.Contains("mp2t") || ctLower.Contains("octet-stream"))
        {
            if (source.TicketKind == "direct")
                return; // 已按直连放行，无需改判
            kind = "direct"; // 流内容=直连实锤
        }
        else if (ctLower.Contains("json") || ctLower.Contains("html") ||
                 ctLower.Contains("xml"))
        {
            var byHost = TicketKindClassifier.Classify(source.Url);
            if (byHost != "direct")
                kind = byHost; // 已知主机族：改判对应取票方式
            else if (source.TicketKind == "pending_fix")
                return; // 已是待修，不动
            else
                kind = "pending_fix"; // 未知家族的 API/页面：待修，不直喂内核
        }
        else
        {
            return; // 其他内容类型不妄判，维持原归类
        }
        if (kind != source.TicketKind)
            await _sources.SetTicketKindAsync(source.SourceId, kind, ct);
    }

    private static void ApplyHeaders(HttpRequestMessage req, string headersJson)
    {
        try
        {
            using var doc = System.Text.Json.JsonDocument.Parse(headersJson);
            foreach (var p in doc.RootElement.EnumerateObject())
            {
                var value = p.Value.GetString();
                if (value is null)
                    continue;
                if (p.Name.Equals("Referer", StringComparison.OrdinalIgnoreCase))
                    req.Headers.Referrer = new Uri(value);
                else if (p.Name.Equals("User-Agent", StringComparison.OrdinalIgnoreCase))
                    req.Headers.UserAgent.ParseAdd(value);
                else
                    req.Headers.TryAddWithoutValidation(p.Name, value);
            }
        }
        catch (System.Text.Json.JsonException)
        {
            // 头配置损坏按无头处理，不阻塞探活
        }
    }

    private static bool IsSuccess(System.Net.HttpStatusCode code) =>
        (int)code is >= 200 and < 400;

    /// <summary>质量分：近 N 次滑动窗口 = 成功率 60 分 + 时延分 40 分（0ms 满分，≥3s 零分）。</summary>
    public static double ComputeQualityScore(IReadOnlyList<SourceStatsEntity> recent)
    {
        if (recent.Count == 0)
            return 0;
        var successes = recent.Count(s => s.Success);
        var successRate = (double)successes / recent.Count;
        var latencies = recent.Where(s => s.Success && s.LatencyMs.HasValue)
            .Select(s => s.LatencyMs!.Value).ToList();
        var avgLatency = latencies.Count > 0 ? latencies.Average() : SlowLatencyMsDefault;
        var speedScore = Math.Clamp(1 - avgLatency / 3000.0, 0, 1);
        return Math.Clamp(successRate * 60 + speedScore * 40, 0, 100);
    }

    private const double SlowLatencyMsDefault = 3000;

    /// <summary>慢源判定：最近 3 次全部成功且时延持续超阈 → slow 降权不拉黑。</summary>
    private static bool IsConsistentlySlow(IReadOnlyList<SourceStatsEntity> recent)
    {
        var last3 = recent.Take(3).ToList();
        return last3.Count == 3 && last3.All(s => s.Success && (s.LatencyMs ?? 0) > 3000);
    }

    private DateTimeOffset Now() => _clock.GetUtcNow();
    private string NowText() => Now().ToString("O");
}
