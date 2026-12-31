/// <summary>
/// 自研内核 HLS 直播装载器（M1/M2 移植批）：按源内核 DefaultHlsPlaylistTracker.java（Media3 1.11.1，
/// libraries/exoplayer_hls/.../playlist/DefaultHlsPlaylistTracker.java）直播相关语义移植：
/// 首轮装载→直播窗口推进（PickNewSegments）→列表刷新节奏（新快照=targetDuration、
/// 未变=targetDuration/2，源内核 processLoadedPlaylist 1195~1213 行口径）→
/// 卡死判定（超 targetDuration×3.5 无变化=PlaylistStuck，源内核 1177~1182 行口径）→
/// 序号回退判定（mediaSequence 倒退=服务端重置，源内核 1170~1176 行口径）→
/// 刷新失败秒级重试（源内核 DefaultLoadErrorHandlingPolicy：min((errorCount-1)×1000, 5000)ms）。
/// 砍掉：多变体清单/冗余组/内容引导/低延迟 PART 语义（直播 IPTV 用不上，与 HlsMediaParser 砍法一致）。
/// </summary>
namespace TaoLive.Kernel.Self.Streaming;

/// <summary>列表卡死异常（源内核 PlaylistStuckException 口径）：超时无新分片，交上层换源。</summary>
public sealed class PlaylistStuckException : InvalidOperationException
{
    public PlaylistStuckException(string url) : base($"HLS 列表卡死（超 targetDuration×3.5 无新分片）：{url}") { }
}

/// <summary>列表重置异常（源内核 PlaylistResetException 口径）：mediaSequence 倒退，服务端已重置。</summary>
public sealed class PlaylistResetException : InvalidOperationException
{
    public PlaylistResetException(string url) : base($"HLS 列表序号倒退（服务端疑似重置）：{url}") { }
}

/// <summary>HLS 直播装载器：拉流→解析→窗口推进的循环账。刷新节奏与卡死判定按源内核口径。</summary>
public sealed class HlsLiveLoader
{
    /// <summary>卡死判定系数（源内核 DEFAULT_PLAYLIST_STUCK_TARGET_DURATION_COEFFICIENT=3.5）。</summary>
    public const double PlaylistStuckTargetDurationCoefficient = 3.5;

    /// <summary>刷新失败重试封顶（源内核 DefaultLoadErrorHandlingPolicy 上限 5000ms）。</summary>
    public const int MaxRetryDelayMs = 5000;

    /// <summary>清单最小可重试次数（源内核 DEFAULT_MIN_LOADABLE_RETRY_COUNT=3）。</summary>
    public const int MinLoadableRetryCount = 3;

    private readonly HttpStreamSource _source;
    private readonly string _playlistUrl;

    private long _lastSequence = -1;          // 上一轮末序号（-1=首轮全要）
    private long _lastSnapshotChangeMs;       // 最近一次列表变化时刻（卡死判定账）
    private double _targetDurationSeconds;    // 最近快照的 targetDuration
    private int _refreshErrorCount;           // 刷新连败账（重试延迟按此递增）

    /// <summary>新分片沿（窗口推进）：每轮刷新解出的新增分片按序回调。</summary>
    public event Action<IReadOnlyList<HlsSegment>>? NewSegments;

    /// <summary>列表重置沿（mediaSequence 倒退）：上层按换源/重装处理。</summary>
    public event Action? PlaylistReset;

    public HlsLiveLoader(HttpStreamSource source, string playlistUrl)
    {
        _source = source;
        _playlistUrl = playlistUrl;
    }

    /// <summary>当前直播窗口头序号（对帧寻位·窗口偏移的锚点）。</summary>
    public long LastSequence => Volatile.Read(ref _lastSequence);

    /// <summary>首轮装载：取列表、解析、全量分片回调。失败原样上抛（坏票不静默，交上层换源）。</summary>
    public async Task<HlsMediaPlaylist> LoadInitialAsync(CancellationToken ct)
    {
        var playlist = await FetchAsync(ct).ConfigureAwait(false);
        _lastSnapshotChangeMs = Environment.TickCount64;
        _targetDurationSeconds = playlist.TargetDurationSeconds;
        _lastSequence = playlist.Segments.Count > 0 ? playlist.Segments[^1].SequenceNumber : -1;
        NewSegments?.Invoke(playlist.Segments);
        return playlist;
    }

    /// <summary>单轮刷新（源内核 processLoadedPlaylist 口径）：取列表→窗口推进→按变化与否定下次刷新间隔；
    /// 卡死/重置按沿上报。返回距下次刷新的毫秒数（≤0=立即）。</summary>
    public async Task<long> RefreshOnceAsync(CancellationToken ct)
    {
        long nowMs = Environment.TickCount64;
        HlsMediaPlaylist playlist;
        try
        {
            playlist = await FetchAsync(ct).ConfigureAwait(false);
        }
        catch (Exception)
        {
            // 刷新失败秒级重试（源内核 DefaultLoadErrorHandlingPolicy 口径）：min((n-1)×1000, 5000)ms
            _refreshErrorCount++;
            return Math.Min((_refreshErrorCount - 1) * 1000, MaxRetryDelayMs);
        }
        _refreshErrorCount = 0;

        bool changed = playlist.Segments.Count > 0
            && playlist.Segments[^1].SequenceNumber != _lastSequence;
        if (changed)
        {
            _lastSnapshotChangeMs = nowMs;
            _targetDurationSeconds = playlist.TargetDurationSeconds;
            var fresh = HlsMediaParser.PickNewSegments(playlist, _lastSequence);
            if (fresh.Count > 0)
            {
                _lastSequence = playlist.Segments[^1].SequenceNumber;
                NewSegments?.Invoke(fresh);
            }
        }
        else if (!playlist.IsLive)
        {
            return -1;   // 点播化（ENDLIST）：直播装载器收工，交上层定夺
        }
        else
        {
            // 未变化：卡死/重置判定（源内核 1170~1182 行口径）
            if (playlist.MediaSequence + playlist.Segments.Count < _lastSequence - playlist.Segments.Count)
            {
                // mediaSequence 倒退（本轮头序号低于上轮头）：服务端重置，沿上报交上层
                PlaylistReset?.Invoke();
            }
            double targetMs = _targetDurationSeconds * 1000;
            if (targetMs > 0 && nowMs - _lastSnapshotChangeMs > targetMs * PlaylistStuckTargetDurationCoefficient)
                throw new PlaylistStuckException(_playlistUrl);   // 卡死不静默：交上层换源
        }

        // 下次刷新间隔（源内核 1195~1213 行口径）：新快照=targetDuration，未变=targetDuration/2
        double intervalMs = changed
            ? _targetDurationSeconds * 1000
            : _targetDurationSeconds * 500;
        return intervalMs <= 0 ? 1000 : (long)intervalMs;   // 无 targetDuration 兜底 1 秒（直播最短节奏）
    }

    private async Task<HlsMediaPlaylist> FetchAsync(CancellationToken ct)
    {
        await _source.OpenAsync(_playlistUrl, headers: null, ct).ConfigureAwait(false);
        var buffer = new MemoryStream();
        var chunk = new byte[16 * 1024];
        int read;
        while ((read = await _source.ReadAsync(chunk, 0, chunk.Length, ct).ConfigureAwait(false)) > 0)
            buffer.Write(chunk, 0, read);
        _source.Close();
        return HlsMediaParser.Parse(_playlistUrl, System.Text.Encoding.UTF8.GetString(buffer.ToArray()));
    }
}
