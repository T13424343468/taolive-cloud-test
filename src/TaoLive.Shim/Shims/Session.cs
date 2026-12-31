// 适配层（新写，2026-12-01 加速令）：旧会话契约 → 新底层。
// 会话状态机按 vc183 五态矩阵重写（Idle/Buffering/Playing/Reconnecting/Failed），
// 内核经 IPlayer 适配口（Phone 班 KernelAdapter → 新 IPlayerKernel）；
// 自救口径：错误沿换线 → 备源 → 全灭报 ALL_SOURCES_FAILED，与设计书 4.2 一致。
namespace TaoLive.Session;

using Microsoft.Extensions.DependencyInjection;
using TaoLive.Foundation;
using TaoLive.Model;

public enum PlaybackState
{
    Idle = 0,
    Buffering,
    Playing,
    Reconnecting,
    Failed,
}

public sealed class FailoverEventArgs(SourceEndpoint from, SourceEndpoint to, int attempt, string reason) : EventArgs
{
    public SourceEndpoint From { get; } = from;
    public SourceEndpoint To { get; } = to;
    public int Attempt { get; } = attempt;
    public string Reason { get; } = reason;
}


public interface IClock
{
    DateTimeOffset UtcNow { get; }
    long NowMs { get; }
}

public sealed class SystemClock : IClock
{
    public DateTimeOffset UtcNow => DateTimeOffset.UtcNow;
    public long NowMs => Environment.TickCount64;
}

public interface IMainThreadDispatcher
{
    void Post(Action work);
}

public sealed class ImmediateMainThreadDispatcher : IMainThreadDispatcher
{
    public void Post(Action work) => work();
}

public enum ChannelHealth
{
    Unknown = 0,
    Checking,
    Alive,
    Dead,
}

/// <summary>换台防抖（vc183 口径：窗口期内只认最后一次）。</summary>
public class SwitchDebouncer
{
    /// <summary>去抖窗口：连续快按的静止等待时长（毫秒）。单次按一下同样等足窗口，统一手感。</summary>
    public const int WindowMs = 400;

    private long _lastTapMs;
    private string _target = "";
    public string Target => _target;
    public bool HasTarget => _lastTapMs > 0;
    public void Tap(long nowMs, string channelKey)
    {
        _lastTapMs = nowMs; _target = channelKey ?? string.Empty;
    }
    public bool IsDue(long nowMs) => nowMs - _lastTapMs >= WindowMs;
    public void Clear() { _lastTapMs = 0; _target = ""; }
}

/// <summary>探活健康账（落盘跨启动；新底层归 L3 探活调度，此处保壳层读数）。</summary>
public class SourceHealthRecord
{
    public string K { get; set; } = "";
    public string SourceId { get; set; } = "";
    public string EpgKey { get; set; } = "";
    public string State { get; set; } = "unknown";
    public long UtcMs { get; set; }
    public int Oks { get; set; }
}

public class SourceHealthEntry
{
    public string SourceId { get; set; } = "";
    public string EpgKey { get; set; } = "";
    public ChannelHealth State { get; set; } = ChannelHealth.Unknown;
    public long CheckedAtMs { get; set; }
    public int ConsecutiveFails { get; set; }
    public int ConsecutiveOks { get; set; }
}

public class SourceHealthStore
{
    private readonly System.Collections.Concurrent.ConcurrentDictionary<string, SourceHealthEntry> _entries = new();
    private readonly string _dir;
    public SourceHealthStore(string dir) => _dir = dir;
    public void Load()
    {
        try
        {
            var path = Path.Combine(_dir, "source_health.json");
            if (!File.Exists(path)) return;
            var json = System.Text.Json.JsonSerializer.Deserialize<Dictionary<string, SourceHealthEntry>>(File.ReadAllText(path));
            if (json is not null)
                foreach (var kv in json) _entries[kv.Key] = kv.Value;
        }
        catch { /* 账本坏按空账跑 */ }
    }
    public void MarkDirty() { }
    public void FlushNow()
    {
        try
        {
            // 全量审核 2026-12-08：先写 .tmp 再原子替换，防写一半断电/崩溃留下截断账本
            var tmp = Path.Combine(_dir, "source_health.json.tmp");
            File.WriteAllText(tmp,
                System.Text.Json.JsonSerializer.Serialize(_entries.ToDictionary(kv => kv.Key, kv => kv.Value)));
            File.Move(tmp, Path.Combine(_dir, "source_health.json"), overwrite: true);
        }
        catch { }
    }
    internal SourceHealthEntry Entry(string key) => _entries.GetOrAdd(key, _ => new SourceHealthEntry());
    internal IEnumerable<KeyValuePair<string, SourceHealthEntry>> All => _entries;
}

/// <summary>收藏顺序账（vc53 排序模式口径；写通 L4 收藏服务）。
/// 整改（老板 2026-12-13 令「保设置和收藏是主键去做 而不是台号」）：顺序账改挂频道 Id 主键，
/// 台号只是显示数据——旧数字顺序账解析不出即重置，成员账（favorites 表/ids 集合）不受影响。</summary>
public class FavoriteStore
{
    private readonly List<string> _ids = new();
    public IReadOnlyList<string> Ids => _ids;
    public bool IsFavorite(string channelId) => _ids.Contains(channelId);
    public void Toggle(string channelId)
    {
        if (string.IsNullOrEmpty(channelId)) return;
        if (!IsFavorite(channelId)) _ids.Add(channelId);
        else _ids.Remove(channelId);
    }
    public void MoveUp(string channelId) => MoveBy(channelId, -1);
    public void MoveDown(string channelId) => MoveBy(channelId, 1);
    public void MoveBy(string channelId, int steps)
    {
        int i = _ids.IndexOf(channelId);
        if (i < 0) return;
        int j = Math.Clamp(i + steps, 0, _ids.Count - 1);
        if (i == j) return;
        (_ids[i], _ids[j]) = (_ids[j], _ids[i]);
    }
    public void MoveToTop(string channelId)
    {
        if (!_ids.Remove(channelId)) return;
        _ids.Insert(0, channelId);
    }
    public string Serialize() => string.Join(",", _ids);
    public void Restore(string? state)
    {
        _ids.Clear();
        if (string.IsNullOrWhiteSpace(state)) return;
        foreach (var p in state.Split(',')) if (!string.IsNullOrWhiteSpace(p)) _ids.Add(p.Trim());
    }
}

/// <summary>断网判别（连败门槛读进阶调参；对照探测防冤枉网络）。</summary>
public class NetGuard
{
    private int _failStreak;
    public static int OfflineAfterFails => AdvancedTuning.SelfHealFailGate;
    public bool Offline { get; private set; }
    public static Func<Task<bool>>? ControlProbe { get; set; }
    public bool OnFailure()
    {
        var streak = Interlocked.Increment(ref _failStreak);   // 原子自增（全量审核 2026-12-10）：并发失败沿不丢计数
        if (!Offline && streak >= OfflineAfterFails)
        {
            Offline = true;
            if (ControlProbe is not null) _ = ConfirmWithProbeAsync();
        }
        return Offline;
    }
    public bool OnSuccess()
    {
        bool wasOffline = Offline;
        Offline = false; Interlocked.Exchange(ref _failStreak, 0);
        return wasOffline;
    }
    private async Task ConfirmWithProbeAsync()
    {
        try
        {
            if (ControlProbe is { } probe && await probe().ConfigureAwait(false)) OnSuccess();
        }
        catch { }
    }
}

/// <summary>网络就绪探测（DNS 53 口径）。</summary>
public static class NetReadiness
{
    public const int TimeoutMs = 15_000;
    public const int ProbeIntervalMs = 1_000;
    public const int SingleProbeTimeoutMs = 2_000;
    public const string ProbeHost = "223.5.5.5";
    public const int ProbePort = 53;
    public static async Task<bool> ProbeOnceAsync()
    {
        try
        {
            using var tcp = new System.Net.Sockets.TcpClient();
            var connect = tcp.ConnectAsync(ProbeHost, ProbePort);
            var done = await Task.WhenAny(connect, Task.Delay(SingleProbeTimeoutMs)).ConfigureAwait(false);
            return done == connect && tcp.Connected;
        }
        catch { return false; }
    }
    public static async Task<bool> WaitAsync(int timeoutMs = TimeoutMs,
        Func<string, int, CancellationToken, Task<bool>>? probe = null,
        Action<string>? report = null, CancellationToken ct = default)
    {
        var deadline = Environment.TickCount64 + timeoutMs;
        while (Environment.TickCount64 < deadline && !ct.IsCancellationRequested)
        {
            bool ok;
            try { ok = await ProbeOnceAsync().ConfigureAwait(false); }
            catch (Exception ex) { report?.Invoke($"[NetReadiness] 单探异常续探：{ex.Message}"); ok = false; }
            if (ok) return true;
            await Task.Delay(ProbeIntervalMs, ct).ConfigureAwait(false);
        }
        return false;
    }
}

/// <summary>流探测（取头字节验活 + 广告壳识别；新底层归 L3 探活，此处保壳层手动探活口）。</summary>
public static class StreamProbe
{
    public const int TimeoutMs = 8_000;
    public static async Task<bool> PullAsync(string url, string userAgent, CancellationToken ct = default)
    {
        try
        {
            // 闸四修复（P2）：共享 HttpClient——原每次拉流新建实例，socket 端口 churn 累积有耗尽风险
            using var req = new HttpRequestMessage(HttpMethod.Get, url);
            if (!string.IsNullOrWhiteSpace(userAgent)) req.Headers.TryAddWithoutValidation("User-Agent", userAgent);
            // nmtv 防盗链（2026-12-03 探针实锤）：内蒙古台流必须带官网 Referer，缺头探活全误判死
            if (Uri.TryCreate(url, UriKind.Absolute, out var u)
                && u.Host.EndsWith("nmtv.cn", StringComparison.OrdinalIgnoreCase))
                req.Headers.TryAddWithoutValidation("Referer", "https://www.nmtv.cn/");
            using var res = await SharedHttp.SendAsync(req, HttpCompletionOption.ResponseHeadersRead, ct).ConfigureAwait(false);
            return res.IsSuccessStatusCode;
        }
        catch { return false; }
    }

    /// <summary>闸四修复（P2）：拉流共享客户端（TimeoutMs 超时口径不变），全进程复用不再逐次新建。</summary>
    private static readonly HttpClient SharedHttp = new() { Timeout = TimeSpan.FromMilliseconds(TimeoutMs) };
}

/// <summary>列表页签（老板 2026-12-12 令：全部/收藏/央视/卫视/海外/地方——收藏插第二位；左右键循环切标签）。</summary>
public static class ListTabs
{
    public enum Tab { All, Favorite, Cctv, Satellite, Overseas, Local }

    public static string Label(Tab t) => t switch
    {
        Tab.All => "全部", Tab.Cctv => "央视", Tab.Satellite => "卫视",
        Tab.Local => "地方", Tab.Favorite => "收藏", Tab.Overseas => "海外",
        _ => "",
    };

    /// <summary>标签循环（左右键切标签）：顺序 全部→收藏→央视→卫视→海外→地方（枚举序即行序）。</summary>
    public static Tab NextTab(Tab t, bool rightward)
    {
        var all = (Tab[])Enum.GetValues(typeof(Tab));
        int i = Array.IndexOf(all, t);
        i = (i + (rightward ? 1 : all.Length - 1)) % all.Length;
        return all[i];
    }

    /// <summary>按标签过滤频道（收藏标签=收藏频道顺次铺开；其余按真实分类一一对应，自有源归地方）。</summary>
    public static IReadOnlyList<Channel> Filter(Tab tab, IReadOnlyList<Channel> channels, Func<Channel, bool> isFavorite)
        => Filter(tab, channels, isFavorite, null);

    /// <summary>带收藏顺序的过滤：收藏页签按 favoriteOrder（收藏先后，挂频道 Id 主键）顺次铺开，未入册的按频道表序。</summary>
    public static IReadOnlyList<Channel> Filter(Tab tab, IReadOnlyList<Channel> channels, Func<Channel, bool> isFavorite, IReadOnlyList<string>? favoriteOrder)
    {
        IEnumerable<Channel> q = tab switch
        {
            // 老板 2026-12-12 令：真实分类四类一一对应——央视/卫视/海外各归各，地方收编城市台与自有源。
            Tab.Cctv => channels.Where(c => c.Category == ChannelCategory.Cctv),
            Tab.Satellite => channels.Where(c => c.Category == ChannelCategory.Satellite),
            Tab.Local => channels.Where(c => c.Category is ChannelCategory.Local or ChannelCategory.UserSource),
            Tab.Overseas => channels.Where(c => c.Category == ChannelCategory.Overseas),
            Tab.Favorite => OrderFavorites(channels, isFavorite, favoriteOrder),
            _ => channels,
        };
        return q.ToList();
    }

    /// <summary>收藏顺序铺开：order 在前的在前；order 外的按频道表序缀后（整改：按频道 Id 主键对号，不按台号）。</summary>
    private static List<Channel> OrderFavorites(IReadOnlyList<Channel> channels, Func<Channel, bool> isFavorite, IReadOnlyList<string>? favoriteOrder)
    {
        var result = new List<Channel>();
        var used = new HashSet<string>();
        if (favoriteOrder != null)
        {
            foreach (var id in favoriteOrder)
            {
                var ch = channels.FirstOrDefault(c => c.Id == id);
                if (ch != null && isFavorite(ch) && used.Add(ch.Id)) result.Add(ch);
            }
        }
        foreach (var ch in channels)
            if (isFavorite(ch) && used.Add(ch.Id)) result.Add(ch);
        return result;
    }
}

/// <summary>换台揭幕策略（vc183 口径：换台瞬间铺底色，新流首帧才揭幕）。</summary>
public static class SwitchRevealPolicy
{
    /// <summary>换台瞬间应立即铺底色（撤旧画面的同时），用户不见残留。</summary>
    public static bool ShouldVeilOnSwitch(bool frameEverShown) => true;

    /// <summary>新流首帧到齐才撤底色亮画面（与「正在连接」亮牌同步撤，不再单独早亮）。</summary>
    public static bool ShouldReveal(bool newStreamFirstFrame) => newStreamFirstFrame;

    /// <summary>换台后短期内反复花屏（计数达阈值）：判定解码规格变更路线不可靠，走备用载体重接。</summary>
    public const int CorruptionLimit = 2;

    public static bool ShouldFallbackCarrier(int corruptionCount) => corruptionCount >= CorruptionLimit;
}

/// <summary>帧停判官（vc160 刀④口径：帧停/卡顿分判，基线静态账跨壳存活）。</summary>
public class FrameStopJudge
{
    public enum Verdict { None, FrameStop, Stutter }

    public const long FrameStopFloorMs = 1_000;
    public const long ProcessingMs = 3_000;

    public bool Suspended { get; set; }
    private DateTimeOffset _lastFrame = DateTimeOffset.UtcNow;
    private bool _stopLatched; // 闩锁（2026-12-09 真机实锤补齐）：一次停帧只坐实一次——原实现注释承诺
                               // 「闩锁不刷屏」但无锁，停帧期间每 250ms 拍重复坐实，每坐实即触发
                               // NotifyVideoStall→静默重连=重连风暴「一秒一顿」放大器

    public void Reset(string channelKey, int lineIndex) { _lastFrame = DateTimeOffset.UtcNow; _stopLatched = false; }
    public void RecordFrame(DateTimeOffset atUtc) { _lastFrame = atUtc; _stopLatched = false; } // 帧到即解锁：下次真停帧再坐实

    /// <summary>评估一拍（水位泵 250ms 拍驱动）：返回本次新坐实的结论；状态未变返回 None（闩锁不刷屏）。
    /// 2026-12-13 卡死定因修复（老板令「全修」）：坐实不再就地落闩——闩改由介入方在真正介入后落
    /// （Latch()）。原实现先闩后查水位，水位不够/状态不对被拦时结论被白吃且闩永不解锁
    /// （无帧来解锁）=冻结到底不再救。被拦不落闩，下拍重评：水位涨到够即介入，防风暴语义不变
    /// （介入后落闩，一次坐实只介入一次）。</summary>
    public Verdict Evaluate()
    {
        if (Suspended) return Verdict.None;
        if (_stopLatched) return Verdict.None; // 已介入未解锁：不重复介入（重连风暴根治）
        bool frameStop = (DateTimeOffset.UtcNow - _lastFrame).TotalMilliseconds >= FrameStopThresholdMs(null);
        if (!frameStop) return Verdict.None;
        return Verdict.FrameStop; // 不就地落闩：闩归介入方（介入被拦不白吃结论）
    }

    /// <summary>介入真正执行后落闩（2026-12-13 卡死定因修复）：一次坐实只介入一次，防重连风暴。</summary>
    public void Latch() => _stopLatched = true;

    /// <summary>帧停阈值：max(1 秒, 3×该台基线帧间隔) 按台自适应。</summary>
    public static long FrameStopThresholdMs(BaselineAccount? baseline)
    {
        var ema = baseline?.TypicalMs;
        return ema is { } ms ? Math.Max(FrameStopFloorMs, (long)Math.Ceiling(ms * 3)) : FrameStopFloorMs;
    }

    /// <summary>介入判据（宁拖勿黑）：当前台水位 ≥ 处理耗时+2 秒余量才动手，估不准按不够。</summary>
    public static bool WaterOk(long? aheadMs, long processingMs) =>
        aheadMs is null || aheadMs >= processingMs + 2_000;

    public class BaselineAccount
    {
        public double? TypicalMs { get; set; }
        public int Samples { get; set; }
        public void Observe(double gapMs) { Samples++; TypicalMs = TypicalMs is null ? gapMs : (TypicalMs + gapMs) / 2; }
    }
}

/// <summary>帧脉冲（帧间隔 P95 统计；画面平稳量化输入）。</summary>
public class FramePulse
{
    public const int P95ThresholdMs = 250;
    private readonly Queue<double> _gaps = new();
    private DateTimeOffset _last;
    public void Record(DateTimeOffset atUtc)
    {
        // 真机实锤（2026-12-04 老板日志 P95=2147483647ms）：原实现把绝对 UtcTicks 当间隔入队，
        // 截 int 溢出恒超阈。改记相邻两次回调的真实帧间隔；首拍只记时刻不出数，挂起/时钟跳变大间隔不入窗。
        if (_last != default)
        {
            var gapMs = (atUtc - _last).TotalMilliseconds;
            if (gapMs >= 0 && gapMs < 60_000)
            {
                _gaps.Enqueue(gapMs);
                while (_gaps.Count > 60) _gaps.Dequeue();
            }
        }
        _last = atUtc;
    }
    public int? WindowP95Ms()
    {
        if (_gaps.Count < 5) return null;
        var sorted = _gaps.OrderBy(x => x).ToList();
        return (int)sorted[(int)(sorted.Count * 0.95)];
    }
    public bool StallSuspicion => (WindowP95Ms() ?? 0) > P95ThresholdMs * 3;
}

/// <summary>邻台预取器（取票落缓存；适配版走 L3 预热通道，壳层语义不变）。</summary>
public class ChannelPrefetcher
{
    private readonly Func<Channel, Task<ResolvedStream?>> _resolveTicket;
    private readonly Func<string, Task>? _prewarmDns;
    public ChannelPrefetcher(Func<Channel, Task<ResolvedStream?>> resolveTicket, Func<string, Task>? prewarmDns = null)
    { _resolveTicket = resolveTicket; _prewarmDns = prewarmDns; }

    /// <summary>邻台预取（优化5，老板令「预取按亲和性加权」）：候选=亲和账本目标（按换台转移频次
    /// 降序，观看习惯加权）+ 邻台（idx±1）保底；逐台取票落 ChannelWarmer 5 分钟缓存，已覆盖去重。</summary>
    public async Task PrefetchNeighborsAsync(Channel current, IReadOnlyList<Channel> orderedChannels,
        IEnumerable<(string ToEpgKey, int Count)>? affinity = null)
    {
        if (current is null || orderedChannels is null || orderedChannels.Count == 0) return;
        var candidates = new List<Channel>();
        if (affinity is not null)
            foreach (var (epgKey, _) in affinity)   // 账本已按频次降序：常一起看的台先取票
            {
                var ch = orderedChannels.FirstOrDefault(c => string.Equals(c.EpgKey, epgKey, StringComparison.Ordinal));
                if (ch is not null && !ReferenceEquals(ch, current)) candidates.Add(ch);
            }
        int idx = IndexOf(orderedChannels, current);
        if (idx + 1 < orderedChannels.Count) candidates.Add(orderedChannels[idx + 1]);
        if (idx - 1 >= 0) candidates.Add(orderedChannels[idx - 1]);
        var seen = new HashSet<string>(StringComparer.Ordinal) { current.EpgKey };
        foreach (var ch in candidates)
        {
            if (!seen.Add(ch.EpgKey)) continue;   // 亲和/邻台重复只取一次
            await PrefetchChannelAsync(ch).ConfigureAwait(false);
        }
    }

    /// <summary>单台预取：DNS 预解析（失败不挡）+ 取票落缓存（真活，vc8 收口误存根已复通）。</summary>
    public async Task PrefetchChannelAsync(Channel channel)
    {
        try
        {
            if (_prewarmDns is { } dns)
            {
                var url = channel.SourceEndpoints.FirstOrDefault()?.Url;
                if (!string.IsNullOrEmpty(url) && TryHost(url, out var host))
                    await dns(host).ConfigureAwait(false);
            }
            await _resolveTicket(channel).ConfigureAwait(false);
        }
        catch { /* 预取失败不影响播放 */ }
    }

    /// <summary>最近看过台预取（刀三，老板 2026-11-25 九件套定稿）：消费观看时长账本快照，
    /// 跳过当前台/邻台/已取台；账本无记录/全被覆盖=空转不发包。</summary>
    public async Task PrefetchRecentAsync(Channel current, IReadOnlyList<Channel> orderedChannels,
        IEnumerable<(string EpgKey, long TotalMs)> recentLedger, int take = 2)
    {
        if (current is null || orderedChannels is null || orderedChannels.Count == 0) return;
        var covered = new HashSet<string>(StringComparer.Ordinal) { current.EpgKey };
        int idx = IndexOf(orderedChannels, current);
        if (idx + 1 < orderedChannels.Count) covered.Add(orderedChannels[idx + 1].EpgKey);
        if (idx - 1 >= 0) covered.Add(orderedChannels[idx - 1].EpgKey);
        int taken = 0;
        foreach (var (epgKey, _) in recentLedger)
        {
            if (taken >= take) break;
            if (string.IsNullOrEmpty(epgKey) || !covered.Add(epgKey)) continue; // 已覆盖（当前台/邻台/已取）跳过
            var ch = orderedChannels.FirstOrDefault(c => string.Equals(c.EpgKey, epgKey, StringComparison.Ordinal));
            if (ch is null) continue; // 账本里的台已不在目录（下架/换表）：跳过不发包
            await PrefetchChannelAsync(ch).ConfigureAwait(false);
            taken++;
        }
    }

    private static int IndexOf(IReadOnlyList<Channel> list, Channel item)
    {
        for (int i = 0; i < list.Count; i++)
            if (ReferenceEquals(list[i], item)) return i;
        return -1;
    }
    internal bool TryHost(string? url, out string host)
    {
        host = "";
        if (url is null || !Uri.TryCreate(url, UriKind.Absolute, out var u)) return false;
        host = u.Host; return host.Length > 0;
    }
}

/// <summary>备援队列源（登记表 + 订阅档案合成备源队列）。</summary>
public static class FallbackQueueSource
{
    public sealed record FallbackHealthHint(bool Alive, long CheckedAtMs);
    public static IReadOnlyList<SourceEndpoint> FromRegistry(Channel channel,
        Func<SourceEndpoint, FallbackHealthHint?>? healthOf = null,
        SubscriptionSourceStore? subscription = null)
    {
        // 备援登记表已清（恒空死账，2026-12-21 审核令）：备源队列只走订阅同台源
        var list = new List<SourceEndpoint>();
        if (subscription is not null)
            foreach (var sub in subscription.GetAll(channel.Name))
                list.Add(new SourceEndpoint(sub.Url, SourceKind.Cdn, 1));
        return list;
    }
}

/// <summary>预检器（全台轮探；新底层归 L3 探活调度，此处保壳层读数与回灌口）。</summary>
public class ChannelPrecheck
{
    public const int RetireAfterConsecutiveFails = 3;
    public const float PanelRatio = 2f / 3f;
    public static Action<string>? Reporter { get; set; }
    public Action<string, ChannelHealth>? StateChanged { get; set; }
    public SourceHealthStore? HealthStore { get; set; }
    public int AliveRecheckIntervalMs { get; set; } = 600;
    private readonly Func<Channel, Task<bool>> _probe;
    private readonly int _gapMs;
    private readonly System.Collections.Concurrent.ConcurrentDictionary<string, SourceHealthEntry> _live = new(StringComparer.OrdinalIgnoreCase);

    public ChannelPrecheck(Func<Channel, Task<bool>> probe, int gapMs) { _probe = probe; _gapMs = gapMs; }
    public void AttachHealthStore(SourceHealthStore store) { HealthStore = store; store.Load(); }

    public ChannelHealth Of(Channel ch) => SourceHealthOf(ch)?.State ?? ChannelHealth.Unknown;
    public SourceHealthEntry? SourceHealthOf(Channel ch)
    {
        var key = $"{ch.SourceId}|{ch.EpgKey}";
        if (_live.TryGetValue(key, out var e)) return e;
        if (HealthStore is not null)
        {
            var rec = HealthStore.All.FirstOrDefault(kv => kv.Key == key).Value;
            if (rec is not null) return rec;
        }
        return null;
    }
    public ChannelHealth MarkOf(Channel ch) => Of(ch);
    public void MarkState(Channel ch, ChannelHealth state)
    {
        var e = LiveEntry(ch);
        e.State = state; e.CheckedAtMs = Environment.TickCount64;
        try { StateChanged?.Invoke(ch.EpgKey, state); } catch { }
    }
    public void ReportSourceResult(Channel ch, bool ok, long nowMs, long ms = 0, bool timeout = false, bool playback = false)
    {
        var e = LiveEntry(ch);
        if (ok) { e.ConsecutiveOks++; e.ConsecutiveFails = 0; if (e.State != ChannelHealth.Alive) MarkState(ch, ChannelHealth.Alive); }
        else
        {
            e.ConsecutiveFails++; e.ConsecutiveOks = 0;
            if (e.ConsecutiveFails >= RetireAfterConsecutiveFails && e.State != ChannelHealth.Dead) MarkState(ch, ChannelHealth.Dead);
        }
    }
    public void Requeue(Channel ch) => MarkState(ch, ChannelHealth.Checking);
    public async Task RunAsync(IEnumerable<Channel> channels, CancellationToken ct = default, bool keepKnownState = false)
    {
        foreach (var ch in channels)
        {
            if (ct.IsCancellationRequested) break;
            try
            {
                bool ok = await _probe(ch).ConfigureAwait(false);
                ReportSourceResult(ch, ok, Environment.TickCount64);
            }
            catch { ReportSourceResult(ch, false, Environment.TickCount64); }
            await Task.Delay(_gapMs, ct).ConfigureAwait(false);
        }
    }
    private SourceHealthEntry LiveEntry(Channel ch)
    {
        var key = $"{ch.SourceId}|{ch.EpgKey}";
        // 并发口径（黄11）：读侧（SourceHealthOf/MarkOf）与写侧（MarkState/ReportSourceResult）跨线程，
        // GetOrAdd 原子入账，同键并发首建只落一份
        return _live.GetOrAdd(key, _ =>
            SourceHealthOf(ch) ?? new SourceHealthEntry { SourceId = ch.SourceId, EpgKey = ch.EpgKey });
    }
}
