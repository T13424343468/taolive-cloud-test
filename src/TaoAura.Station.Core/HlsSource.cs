using System.Collections.Concurrent;

namespace TaoAura.Station.Core;

/// <summary>
/// 直播源进料口：轮询媒体清单，MEDIA-SEQUENCE 防回退（清单倒退=CDN 滞后节点，沿用旧账不喂旧段），
/// 新段按序入队。队即「源分片进站口」——加工站从这领片。
/// </summary>
public sealed class HlsSource : IAsyncDisposable
{
    private readonly HttpClient _http;
    private readonly string _playlistUrl;
    private readonly ConcurrentQueue<HlsPlaylist.Segment> _queue = new();
    private readonly SemaphoreSlim _signal = new(0);
    private long _nextSeq = -1;
    private CancellationTokenSource? _cts;
    private Task? _pollTask;
    private long _droppedStale;

    public int QueueDepth => _queue.Count;
    public long DroppedStale => Interlocked.Read(ref _droppedStale);

    public HlsSource(HttpClient http, string playlistUrl)
    {
        _http = http;
        _playlistUrl = playlistUrl;
    }

    public void Start(CancellationToken ct)
    {
        _cts = CancellationTokenSource.CreateLinkedTokenSource(ct);
        _pollTask = Task.Run(() => PollLoopAsync(_cts.Token));
    }

    /// <summary>领下一片（阻塞直到有片或取消）。返回 null=源终止。</summary>
    public async Task<HlsPlaylist.Segment?> DequeueAsync(CancellationToken ct)
    {
        while (true)
        {
            if (_queue.TryDequeue(out var seg)) return seg;
            try { await _signal.WaitAsync(TimeSpan.FromSeconds(2), ct).ConfigureAwait(false); }
            catch (OperationCanceledException) { return null; }
        }
    }

    private async Task PollLoopAsync(CancellationToken ct)
    {
        var uri = new Uri(_playlistUrl);
        while (!ct.IsCancellationRequested)
        {
            try
            {
                var body = await _http.GetStringAsync(uri, ct).ConfigureAwait(false);
                if (HlsPlaylist.IsMaster(body))
                {
                    var low = HlsPlaylist.PickLowestVariant(body, uri);
                    if (low is null) throw new InvalidOperationException("主清单无变体");
                    uri = new Uri(low);
                    continue;
                }
                var pl = HlsPlaylist.Parse(body, uri);
                if (pl.Segments.Count == 0) { await Task.Delay(1000, ct).ConfigureAwait(false); continue; }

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
                    if (base0 + pl.Segments.Count <= _nextSeq)
                    {
                        // 清单整体滚过期望序号=段已错过（站内积压掉队），如实记账
                        Interlocked.Increment(ref _droppedStale);
                    }
                    else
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
            catch (Exception)
            {
                // 只留非正常关键写入：轮询失败静默重试（网络抖动常态），连续失败由上层超时兜底
            }
            await Task.Delay(500, ct).ConfigureAwait(false);
        }
    }

    private void Enqueue(HlsPlaylist.Segment s)
    {
        _queue.Enqueue(s);
        _signal.Release();
    }

    public async ValueTask DisposeAsync()
    {
        _cts?.Cancel();
        try { if (_pollTask is not null) await _pollTask.ConfigureAwait(false); } catch { }
        _cts?.Dispose();
    }
}
