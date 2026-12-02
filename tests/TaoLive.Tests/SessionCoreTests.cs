extern alias l3session;

using TaoLive.Contracts;
using Xunit;
using L3PlaybackSession = l3session::TaoLive.Session.PlaybackSession;

namespace TaoLive.Tests;

/// <summary>
/// L3 会话层实战口径测试（vc8 主链切换令 2026-12-02，Shim 验证过逻辑归位配套）：
/// 出画账（起播错误收口 vs 出画后换线）、防快切闸、备源补队、手动重试。
/// L3 会话程序集经 extern alias 引入（与适配层同名命名空间并存期隔离，Shim 退役后收编）。
/// </summary>
public class SessionCoreTests
{
    /// <summary>测试替身内核：手动触发首帧/错误事件，记录装载次数。</summary>
    private sealed class FakeKernel : IPlayerKernel
    {
        public int LoadCount;
        public int StopCount;
        public event EventHandler<FirstFrameEventArgs>? FirstFrameRendered;
        public event EventHandler<KernelErrorEventArgs>? ErrorOccurred;
#pragma warning disable CS0067 // 测试替身不触发：缓冲事件保契约形状
        public event EventHandler<BufferingEventArgs>? BufferingChanged;
#pragma warning restore CS0067

        public Task LoadAsync(string url, IReadOnlyDictionary<string, string>? headers, CancellationToken ct)
        { LoadCount++; return Task.CompletedTask; }
        public Task PlayAsync(CancellationToken ct) => Task.CompletedTask;
        public Task PauseAsync(CancellationToken ct) => Task.CompletedTask;
        public Task StopAsync(CancellationToken ct) { StopCount++; return Task.CompletedTask; }
        public Task<KernelState> GetStateAsync(CancellationToken ct) => Task.FromResult(KernelState.Idle);
        public Task<BufferStats> GetBufferStatsAsync(CancellationToken ct) => Task.FromResult(new BufferStats());

        public void EmitFirstFrame() => FirstFrameRendered?.Invoke(this, new FirstFrameEventArgs { RenderLatencyMs = 100 });
        public void EmitError(string message) => ErrorOccurred?.Invoke(this, new KernelErrorEventArgs { Code = ErrorCode.Internal, Message = message });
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

    private sealed class FakeWatchStats : IWatchStatsService
    {
        public Task RecordAsync(long channelId, int watchSeconds, CancellationToken ct) => Task.CompletedTask;
        public Task<IReadOnlyList<long>> GetTopHabitChannelsAsync(int topN, CancellationToken ct)
            => Task.FromResult<IReadOnlyList<long>>([]);
    }

    private static SourceInfo Src(long id, string url) =>
        new(id, url, SourceType.Hls, null, SourceStatus.Ok, 50, 0);

    private static (L3PlaybackSession Session, FakeKernel Kernel, FakeSourceService Sources) MakeSession(params string[] urls)
    {
        var kernel = new FakeKernel();
        var sources = new FakeSourceService();
        for (var i = 0; i < urls.Length; i++)
            sources.Rows.Add(Src(i + 1, urls[i]));
        var session = new L3PlaybackSession(42, kernel, sources, new FakeWatchStats(), TimeProvider.System);
        return (session, kernel, sources);
    }

    [Fact]
    public async Task 起播阶段错误_换下一线_备源试尽才收口()
    {
        var (session, kernel, _) = MakeSession("http://s.example/a", "http://s.example/b");
        await session.StartAsync(CancellationToken.None);

        kernel.EmitError("起播失败");
        await Task.Delay(50);   // 换线走后台任务，等一拍

        Assert.Equal(2, kernel.LoadCount);   // vc10 修「秒断」根子②：起播一错换下一线，不整台收口（老板 12-02 真机令「问题大概率在链接过程和判断」）
        Assert.Equal("http://s.example/b", session.CurrentSource?.Url);
    }

    [Fact]
    public async Task 起播阶段错误_无备源仍收口()
    {
        var (session, kernel, _) = MakeSession("http://s.example/a");
        await session.StartAsync(CancellationToken.None);

        kernel.EmitError("起播失败");
        await Task.Delay(50);

        Assert.Equal(PlaybackState.Error, session.State);   // 无备源：仍报错收口，不空转
        Assert.Equal(1, kernel.LoadCount);
    }

    [Fact]
    public async Task 出画后错误_升级换线不断链()
    {
        var (session, kernel, _) = MakeSession("http://s.example/a", "http://s.example/b");
        await session.StartAsync(CancellationToken.None);
        kernel.EmitFirstFrame();
        Assert.Equal(PlaybackState.Playing, session.State);

        kernel.EmitError("断流");
        await Task.Delay(50);

        Assert.Equal(2, kernel.LoadCount);   // 备源接续
        Assert.Equal("http://s.example/b", session.CurrentSource?.Url);
    }

    [Fact]
    public async Task 防快切闸_滑窗内达上限按住不切()
    {
        var (session, kernel, _) = MakeSession(
            "http://s.example/a", "http://s.example/b", "http://s.example/c",
            "http://s.example/d", "http://s.example/e", "http://s.example/f",
            "http://s.example/g", "http://s.example/h");
        session.FailoverCapPerMin = 3;   // 测试口径收紧
        await session.StartAsync(CancellationToken.None);
        kernel.EmitFirstFrame();

        for (var i = 0; i < 5; i++)
            kernel.EmitError("断流");
        await Task.Delay(100);   // 换线走后台 Task.Run，等一拍

        Assert.True(kernel.LoadCount <= 1 + 3);   // 起播 1 次 + 闸内最多 3 次真实换线
    }

    [Fact]
    public async Task 备源试尽_收口报错不冻帧假活()
    {
        var (session, kernel, _) = MakeSession("http://s.example/a");
        await session.StartAsync(CancellationToken.None);
        kernel.EmitFirstFrame();

        kernel.EmitError("断流");
        await Task.Delay(50);

        Assert.Equal(PlaybackState.Error, session.State);
    }

    [Fact]
    public async Task 手动重试_当前源原样重连不推进队列()
    {
        var (session, kernel, _) = MakeSession("http://s.example/a", "http://s.example/b");
        await session.StartAsync(CancellationToken.None);
        kernel.EmitFirstFrame();

        await session.RebuildSameSourceAsync(CancellationToken.None);

        Assert.Equal(2, kernel.LoadCount);
        Assert.Equal("http://s.example/a", session.CurrentSource?.Url);   // 队列未推进
    }
}
