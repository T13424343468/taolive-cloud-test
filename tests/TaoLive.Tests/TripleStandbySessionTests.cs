extern alias l3session;

using TaoLive.Contracts;
using Xunit;
using L3Session = l3session::TaoLive.Session;
using L3PlaybackSession = l3session::TaoLive.Session.PlaybackSession;
using L3TripleStandbyPool = l3session::TaoLive.Session.Standby.TripleStandbyPool;
using L3StandbyWaterOptions = l3session::TaoLive.Session.Standby.StandbyWaterOptions;
using L3SegmentFetcher = l3session::TaoLive.Session.Standby.SegmentFetcher;

namespace TaoLive.Tests;

/// <summary>
/// 三备热备回归（方案档八口径，2026-12-02 落码班）：起播竞速、对帧换屏、补位、保水、
/// 弱灌双触发、旧源转热备、单源台重装载、竞速超时、补位池耗尽、机型降级、切台清理、主机族选源。
/// 热备抓取走脚本化假账（不真联网）；攒水旋钮注入短窗（50ms 轮询）保测试时序稳定。
/// </summary>
public class TripleStandbySessionTests
{
    private sealed class FakeWatchStats : IWatchStatsService
    {
        public Task RecordAsync(long channelId, int watchSeconds, CancellationToken ct) => Task.CompletedTask;
        public Task<IReadOnlyList<long>> GetTopHabitChannelsAsync(int topN, CancellationToken ct)
            => Task.FromResult<IReadOnlyList<long>>([]);
    }

    private sealed class FakeSourceService : ISourceService
    {
        public List<SourceInfo> Rows = [];
        public Task<IReadOnlyList<SourceInfo>> GetSourcesAsync(long channelId, CancellationToken ct)
            => Task.FromResult<IReadOnlyList<SourceInfo>>(Rows);
        public Task<SourceInfo> AddSourceAsync(long channelId, string url, string sourceType, CancellationToken ct)
            => throw new NotImplementedException();
        public Task RemoveSourceAsync(long channelId, long sourceId, CancellationToken ct) => Task.CompletedTask;
        public Task ProbeAsync(long sourceId, CancellationToken ct) => Task.CompletedTask;
        public Task SetPriorityAsync(long channelId, long sourceId, int priority, CancellationToken ct) => Task.CompletedTask;
    }

    /// <summary>脚本化抓取账：按 URL 前缀放行/判死/断水；HLS 清单给 4 秒分片（一片即达就绪线 1200ms）。</summary>
    private sealed class ScriptedFetcher
    {
        public readonly HashSet<string> DeadPrefixes = new(StringComparer.Ordinal);
        public readonly HashSet<string> WaterlessPrefixes = new(StringComparer.Ordinal);   // 清单通但无分片：不死也不出水
        public int ManifestHits;

        public L3SegmentFetcher Delegate => Fetch;

        private Task<byte[]> Fetch(Uri url, IReadOnlyDictionary<string, string>? headers, CancellationToken ct)
        {
            var raw = url.ToString();
            if (DeadPrefixes.Any(raw.StartsWith))
                throw new IOException($"scripted dead: {raw}");
            if (raw.EndsWith(".m3u8", StringComparison.Ordinal))
            {
                Interlocked.Increment(ref ManifestHits);
                var body = WaterlessPrefixes.Any(raw.StartsWith)
                    ? "#EXTM3U\n#EXT-X-TARGETDURATION:4\n"
                    : "#EXTM3U\n#EXT-X-TARGETDURATION:4\n#EXTINF:4.0,\nseg.ts\n";
                return Task.FromResult(System.Text.Encoding.UTF8.GetBytes(body));
            }
            return Task.FromResult(new byte[] { 1, 2, 3 });
        }
    }

    private static SourceInfo Src(long id, string host) =>
        new(id, $"http://{host}/live.m3u8", SourceType.Hls, null, SourceStatus.Ok, 50, 0);

    private static L3StandbyWaterOptions FastOptions(TimeSpan? raceTimeout = null) => new()
    {
        PollIntervalMs = 50,
        ReadyWaterMs = 1_200,
        RaceTimeout = raceTimeout ?? TimeSpan.FromSeconds(15),
    };

    private static async Task WaitUntilAsync(Func<bool> condition, int timeoutMs = 5000)
    {
        var deadline = DateTime.UtcNow.AddMilliseconds(timeoutMs);
        while (!condition())
        {
            if (DateTime.UtcNow > deadline)
                return;   // 超时放行，交给断言给出实际值
            await Task.Delay(10);
        }
    }

    private static (L3PlaybackSession Session, Playback.FakeKernel Kernel, FakeSourceService Sources, ScriptedFetcher Fetcher)
        MakeSession(long channelId, FakeWatchStats stats, params SourceInfo[] sources)
    {
        var kernel = new Playback.FakeKernel();
        var sources_ = new FakeSourceService { Rows = [.. sources] };
        var fetcher = new ScriptedFetcher();
        var session = new L3PlaybackSession(channelId, kernel, sources_, stats, TimeProvider.System,
            fetcherFactory: _ => fetcher.Delegate, standbyOptions: FastOptions());
        return (session, kernel, sources_, fetcher);
    }

    private static string ReasonOf(L3PlaybackSession session, List<string> reasons) => reasons.Count > 0 ? reasons[^1] : "";

    // ============ 1. 起播竞速：冠军就绪即上屏，本地水整包喂内核 ============

    [Fact]
    public async Task 起播竞速_冠军就绪装载本地水上屏()
    {
        var (session, kernel, _, _) = MakeSession(1, new FakeWatchStats(), Src(1, "a.example"), Src(2, "b.example"));
        await session.StartAsync(CancellationToken.None);

        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing);
        Assert.Equal(PlaybackState.Playing, session.State);
        Assert.StartsWith("http://127.0.0.1:", kernel.LastLoadedUrl);   // 本地水服务整包喂入
        Assert.NotNull(session.CurrentSource);
        Assert.NotNull(session.Pool);
        Assert.Equal(2, session.Pool!.Routes.Count);                    // 两路全起跑（cap=3）
    }

    // ============ 2. 对帧换屏：弱灌触发，装载水最多就绪热备 ============

    [Fact]
    public async Task 弱灌_换屏到水最多的就绪热备()
    {
        var (session, kernel, _, _) = MakeSession(1, new FakeWatchStats(), Src(1, "a.example"), Src(2, "b.example"));
        await session.StartAsync(CancellationToken.None);
        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing);
        var before = session.CurrentSource!.SourceId;

        kernel.Stats = new BufferStats { BufferedDurationMs = 0, HasReading = true };   // 上报真实 0
        await session.CheckProactiveFailoverAsync();
        await WaitUntilAsync(() => kernel.LoadCount >= 2);

        Assert.Equal(2, kernel.LoadCount);
        Assert.StartsWith("http://127.0.0.1:", kernel.LastLoadedUrl);   // 换屏装载热备本地水
        Assert.NotEqual(before, session.CurrentSource!.SourceId);
        Assert.Equal(1, session.FailoverCount);                         // 换屏计真实换线账
    }

    // ============ 3. 热备掉线静默补位：死槽从剩余候选晋升 ============

    [Fact]
    public async Task 热备掉线_静默补位晋升剩余候选()
    {
        var (session, kernel, _, fetcher) = MakeSession(1, new FakeWatchStats(),
            Src(1, "a.example"), Src(2, "b.example"), Src(3, "c.example"), Src(4, "d.example"));
        await session.StartAsync(CancellationToken.None);
        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing);
        Assert.Equal(3, session.Pool!.Routes.Count);                    // 三路全起跑

        fetcher.DeadPrefixes.Add("http://b.example/");                  // 杀一路热备
        await WaitUntilAsync(() => session.Pool.Routes.Any(r => r.Source.SourceId == 4), 8000);

        Assert.Equal(3, session.Pool.Routes.Count);                     // 补位后池仍满编
        Assert.DoesNotContain(session.Pool.Routes, r => r.Source.SourceId == 2);
    }

    // ============ 4. 保水：在屏播放期热备持续攒水 ============

    [Fact]
    public async Task 在屏播放_热备路持续攒水()
    {
        var (session, kernel, _, _) = MakeSession(1, new FakeWatchStats(), Src(1, "a.example"), Src(2, "b.example"));
        await session.StartAsync(CancellationToken.None);
        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing);

        await WaitUntilAsync(() => session.Pool!.Routes.Any(r => r.Source.SourceId != session.CurrentSource!.SourceId && r.WaterMs > 0));
        var standby = session.Pool!.Routes.First(r => r.Source.SourceId != session.CurrentSource!.SourceId);
        Assert.True(standby.WaterMs >= 1_200);   // 就绪线以上（对齐主路起播水位）
        Assert.True(standby.IsReady);
    }

    // ============ 5. 弱灌双触发①：在屏路掉线→换屏到就绪热备 ============

    [Fact]
    public async Task 在屏路掉线_优先换屏就绪热备不冷换线()
    {
        var (session, kernel, _, _) = MakeSession(1, new FakeWatchStats(), Src(1, "a.example"), Src(2, "b.example"));
        await session.StartAsync(CancellationToken.None);
        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing);
        var before = session.CurrentSource!.SourceId;

        kernel.SimulateError("stream broken");   // 在屏路掉线（出过画）
        await WaitUntilAsync(() => kernel.LoadCount >= 2);

        Assert.StartsWith("http://127.0.0.1:", kernel.LastLoadedUrl);   // 换屏装载热备水，非冷换线原址
        Assert.NotEqual(before, session.CurrentSource!.SourceId);
        Assert.Equal(PlaybackState.Playing, session.State);
    }

    // ============ 6. 旧源转热备：手动换线后弱灌换屏，旧在屏源收编入池 ============

    [Fact]
    public async Task 换屏后_旧在屏源转热备收编入池()
    {
        var (session, kernel, _, _) = MakeSession(1, new FakeWatchStats(), Src(1, "a.example"), Src(2, "b.example"));
        await session.StartAsync(CancellationToken.None);
        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing);

        await session.SwitchLineAsync(1, CancellationToken.None);       // 手动换到线 2（直连装载，非池路）
        await WaitUntilAsync(() => kernel.LoadCount >= 2);
        Assert.Equal(2, session.CurrentSource!.SourceId);

        kernel.Stats = new BufferStats { BufferedDurationMs = 0, HasReading = true };
        await session.CheckProactiveFailoverAsync();
        await WaitUntilAsync(() => kernel.LoadCount >= 3);

        // 旧在屏源（线 2，非池路）活着→转热备收编入池（铁律 9）
        await WaitUntilAsync(() => session.Pool!.Routes.Any(r => r.Source.SourceId == 2));
        Assert.Contains(session.Pool!.Routes, r => r.Source.SourceId == 2);
    }

    // ============ 7. 单源台重装载：弱灌重装载自己兜底（铁律 2） ============

    [Fact]
    public async Task 单源台弱灌_重装载自己兜底()
    {
        var (session, kernel, _, _) = MakeSession(1, new FakeWatchStats(), Src(1, "a.example"));
        await session.StartAsync(CancellationToken.None);
        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing);
        Assert.Null(session.Pool);   // 单源台不建池

        kernel.Stats = new BufferStats { BufferedDurationMs = 0, HasReading = true };
        await session.CheckProactiveFailoverAsync();
        await WaitUntilAsync(() => kernel.LoadCount >= 2);

        Assert.Equal(2, kernel.LoadCount);                              // 重装载自己
        Assert.Equal(1, session.CurrentSource!.SourceId);               // 不推进队列
    }

    // ============ 8. 竞速超时：报「频道暂不可用」，池后台继续，补就绪仍可上屏 ============

    [Fact]
    public async Task 竞速超时_报频道暂不可用_后台补就绪仍上屏()
    {
        var kernel = new Playback.FakeKernel();
        var sources = new FakeSourceService { Rows = [Src(1, "a.example"), Src(2, "b.example")] };
        var fetcher = new ScriptedFetcher();
        fetcher.WaterlessPrefixes.Add("http://a.example/");   // 断水：三路 300ms 均未就绪→竞速超时
        fetcher.WaterlessPrefixes.Add("http://b.example/");
        var session = new L3PlaybackSession(1, kernel, sources, new FakeWatchStats(), TimeProvider.System,
            fetcherFactory: _ => fetcher.Delegate,
            standbyOptions: new L3StandbyWaterOptions { PollIntervalMs = 50, ReadyWaterMs = 1_200, RaceTimeout = TimeSpan.FromMilliseconds(300) });
        var reasons = new List<string>();
        session.StateChanged += (_, e) => reasons.Add(e.Reason);

        await session.StartAsync(CancellationToken.None);
        await WaitUntilAsync(() => session.State == PlaybackState.Error, 3000);

        Assert.Contains("race_timeout", ReasonOf(session, reasons), StringComparison.Ordinal);
        Assert.Equal(0, kernel.LoadCount);                              // 超时未装载任何冠军

        fetcher.WaterlessPrefixes.Clear();                              // 后台恢复：网络回来，水攒起来
        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing, 8000);
        Assert.StartsWith("http://127.0.0.1:", kernel.LastLoadedUrl);   // 补就绪冠军仍可上屏
    }

    // ============ 9. 补位池耗尽：竞速未出画回退顺序装载，不空转等死 ============

    [Fact]
    public async Task 补位池耗尽_竞速未出画回退顺序装载()
    {
        var kernel = new Playback.FakeKernel { DecoderInstanceCap = 1 };   // 单路档：池只装 1 路
        var sources = new FakeSourceService { Rows = [Src(1, "a.example"), Src(2, "b.example")] };
        var fetcher = new ScriptedFetcher();
        fetcher.DeadPrefixes.Add("http://a.example/");
        fetcher.DeadPrefixes.Add("http://b.example/");
        var session = new L3PlaybackSession(1, kernel, sources, new FakeWatchStats(), TimeProvider.System,
            fetcherFactory: _ => fetcher.Delegate, standbyOptions: FastOptions());

        await session.StartAsync(CancellationToken.None);
        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing, 15000);

        Assert.Equal(1, kernel.LoadCount);
        Assert.Equal("http://a.example/live.m3u8", kernel.LastLoadedUrl);   // 回退顺序装载第一线（直连原址）
        Assert.Equal(PlaybackState.Playing, session.State);
    }

    // ============ 10. 机型降级：解码实例失败自动再降一级 ============

    [Fact]
    public async Task 解码实例失败_池自动降级弃装最弱路()
    {
        var (session, kernel, _, _) = MakeSession(1, new FakeWatchStats(), Src(1, "a.example"), Src(2, "b.example"), Src(3, "c.example"));
        await session.StartAsync(CancellationToken.None);
        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing);
        Assert.Equal(3, session.Pool!.Cap);

        kernel.SimulateError("decoder init failed", decoderIssue: true);
        await WaitUntilAsync(() => session.Pool!.Cap == 2);

        Assert.Equal(2, session.Pool!.Cap);
        Assert.Equal(2, session.Pool!.Routes.Count);                    // 弃装水位最少的路
    }

    // ============ 11. 切台清理：旧会话停机幂等弃装三路 ============

    [Fact]
    public async Task 切台_旧会话弃装三路新台竞速()
    {
        var kernel = new Playback.FakeKernel();
        var sources = new FakeSourceService { Rows = [Src(1, "a.example"), Src(2, "b.example")] };
        var fetcher = new ScriptedFetcher();
        var manager = new L3Session.SessionManager(sources, kernel, new FakeWatchStats(),
            fetcherFactory: _ => fetcher.Delegate, standbyOptions: FastOptions());
        var old = await manager.StartOrSwitchAsync(1, CancellationToken.None);
        await WaitUntilAsync(() => old.State == PlaybackState.Playing);
        Assert.NotNull(((L3PlaybackSession)old).Pool);

        var next = await manager.StartOrSwitchAsync(2, CancellationToken.None);
        await WaitUntilAsync(() => next.State == PlaybackState.Playing);

        Assert.Null(((L3PlaybackSession)old).Pool);                     // 旧会话三路已弃装
        Assert.NotSame(old, next);
        Assert.StartsWith("http://127.0.0.1:", kernel.LastLoadedUrl);   // 新台竞速冠军上屏
    }

    // ============ 12. 主机族选源：同族候选只取一路（铁律 4 不同服务器） ============

    [Fact]
    public async Task 同主机族候选_池只取一路()
    {
        var (session, kernel, _, _) = MakeSession(1, new FakeWatchStats(),
            Src(1, "a.example"), Src(2, "a.example"), Src(3, "a.example"));
        await session.StartAsync(CancellationToken.None);
        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing);

        Assert.Single(session.Pool!.Routes);                    // 同族互斥：三候选只装一路
        Assert.StartsWith("http://127.0.0.1:", kernel.LastLoadedUrl);
    }

    // ============ 13. 防快切闸：滑窗内换屏达上限按住不切（方案四计换屏） ============

    [Fact]
    public async Task 防快切闸_滑窗内换屏达上限按住()
    {
        var (session, kernel, _, _) = MakeSession(1, new FakeWatchStats(), Src(1, "a.example"), Src(2, "b.example"));
        await session.StartAsync(CancellationToken.None);
        await WaitUntilAsync(() => kernel.LoadCount >= 1 && session.State == PlaybackState.Playing);

        // 闸上限 6：串行直呼换屏 6 次（两路来回换），第 7 次被按住（弱灌→换屏接线另测，此处专验闸）
        for (var i = 0; i < 6; i++)
            Assert.True(await session.SwitchToStandbyAsync("weak_fill", CancellationToken.None));
        var loadsAtCap = kernel.LoadCount;

        Assert.False(await session.SwitchToStandbyAsync("weak_fill", CancellationToken.None));   // 闸按住不切
        Assert.Equal(loadsAtCap, kernel.LoadCount);   // 第 7 次换屏被闸按住，不再装载
        Assert.Equal(6, session.FailoverCount);       // 被按住的尝试不计换线账
    }
}
