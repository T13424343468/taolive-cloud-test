using TaoLive.Foundation;
using TaoLive.Model;
using TaoLive.Session;
using Xunit;

namespace TaoLive.Tests;

/// <summary>
/// 会话层封顶换线测试（vc187 落码配套）：
/// 坏票轮换封顶错误 + 出过画账 → 强制换线不断链（12:47:43 云测实锤 Failed 态收口断链的修复）；
/// 从未出画 → 维持老板 2026-12-01 令「起播阶段报错收口」；普通错误既有口径不变。
/// </summary>
public class SessionFailoverTests
{
    /// <summary>测试替身播放器：手动触发首帧/错误事件，记录 Play 次数。</summary>
    private sealed class FakePlayer : IPlayer
    {
        public int PlayCount;
        public event EventHandler<PlayerFirstFrameEventArgs>? OnFirstFrame;
        public event EventHandler<PlayerErrorEventArgs>? OnError;
#pragma warning disable CS0067 // 测试替身不触发：缓冲/帧脉冲/画面故障事件保契约形状
        public event EventHandler<PlayerBufferingEventArgs>? OnBufferingStart;
        public event EventHandler<PlayerBufferingEventArgs>? OnBufferingEnd;
        public event EventHandler<PlayerFrameTickEventArgs>? OnFrameTick;
        public event EventHandler<string>? OnVideoFault;
        public event EventHandler<PlayerVideoSizeEventArgs>? OnVideoSizeChanged;
#pragma warning restore CS0067
        public long BufferedMs => 0;

        public void Play(PlaybackParams params_) => PlayCount++;
        public void Pause() { }
        public void Resume() { }
        public void Stop() { }
        public void AttachSurface(IntPtr surfaceHandle) { }
        public void DetachSurface() { }
        public void Dispose() { }

        public void EmitFirstFrame() => OnFirstFrame?.Invoke(this, new PlayerFirstFrameEventArgs { AtUtc = DateTimeOffset.UtcNow });
        public void EmitError(string code, string message) => OnError?.Invoke(this, new PlayerErrorEventArgs { Code = code, Message = message });
    }

    private sealed class FixedClock : IClock
    {
        public DateTimeOffset UtcNow => DateTimeOffset.UtcNow;
        public long NowMs => Environment.TickCount64;
    }

    private static (PlaybackSession Session, FakePlayer Player) MakeSession(params string[] urls)
    {
        var channel = new Channel("cctv1", "CCTV1综合", "央视",
            urls.Select(u => new SourceEndpoint(u, SourceKind.Cdn, 1)).ToList());
        var player = new FakePlayer();
        var session = new PlaybackSession(player, new FixedClock());
        session.ChangeChannel(channel); // 换台装载全部线路（Start 只装单端点，多线换线场景走换台口径）
        return (session, player);
    }

    private const string CapMessage = "坏票轮换封顶（ExoPlayer error: 403）@ https://example.com/live.m3u8";

    [Fact]
    public void 封顶错误_出过画_强制换线不断链()
    {
        var (session, player) = MakeSession("https://a.example/1.m3u8", "https://b.example/2.m3u8");
        player.EmitFirstFrame(); // 出过画账
        var failed = false;
        session.AllSourcesFailed += (_, _) => failed = true;

        player.EmitError("Internal", CapMessage);

        Assert.NotEqual(PlaybackState.Failed, session.State); // 不断链：换线重起播而非收口
        Assert.Equal(1, session.CurrentLineIndex); // 已切到第二路
        Assert.Equal(2, player.PlayCount); // 换线后 PlayCurrent 重起播
        Assert.False(failed);
    }

    [Fact]
    public void 封顶错误_从未出画_报错收口()
    {
        var (session, player) = MakeSession("https://a.example/1.m3u8", "https://b.example/2.m3u8");
        var allFailed = false;
        session.AllSourcesFailed += (_, _) => allFailed = true;

        player.EmitError("Internal", CapMessage);

        Assert.Equal(PlaybackState.Failed, session.State); // 起播阶段维持收口（防同秒连环换线死循环）
        Assert.Equal(0, session.CurrentLineIndex); // 不换线
        Assert.True(allFailed);
    }

    [Fact]
    public void 普通错误_播放态_换线口径不变()
    {
        var (session, player) = MakeSession("https://a.example/1.m3u8", "https://b.example/2.m3u8");
        player.EmitFirstFrame();

        player.EmitError("Internal", "BAD_HTTP_STATUS: 403");

        Assert.NotEqual(PlaybackState.Failed, session.State);
        Assert.Equal(1, session.CurrentLineIndex);
    }

    [Fact]
    public void 普通错误_起播阶段_收口口径不变()
    {
        var (session, player) = MakeSession("https://a.example/1.m3u8", "https://b.example/2.m3u8");

        player.EmitError("Internal", "起播失败：超时");

        Assert.Equal(PlaybackState.Failed, session.State);
        Assert.Equal(0, session.CurrentLineIndex);
    }

    [Fact]
    public void 封顶错误_队列耗尽_全灭收口()
    {
        var (session, player) = MakeSession("https://a.example/1.m3u8"); // 单路无备源
        player.EmitFirstFrame();
        var allFailed = false;
        session.AllSourcesFailed += (_, _) => allFailed = true;

        player.EmitError("Internal", CapMessage);

        Assert.Equal(PlaybackState.Failed, session.State); // 换线机制现成：队列耗尽才收口
        Assert.True(allFailed);
    }

    [Fact]
    public void 换台后出画账重置_封顶错误按新会话算()
    {
        var (session, player) = MakeSession("https://a.example/1.m3u8", "https://b.example/2.m3u8");
        player.EmitFirstFrame(); // 旧会话出过画
        var channel2 = new Channel("cctv2", "CCTV2财经", "央视",
            new[] { "https://c.example/3.m3u8", "https://d.example/4.m3u8" }
                .Select(u => new SourceEndpoint(u, SourceKind.Cdn, 1)).ToList());
        session.ChangeChannel(channel2);
        var allFailed = false;
        session.AllSourcesFailed += (_, _) => allFailed = true;

        player.EmitError("Internal", CapMessage); // 新会话从未出画

        Assert.Equal(PlaybackState.Failed, session.State); // 出画账已重置：维持起播收口
        Assert.True(allFailed);
    }

    [Fact]
    public void 换台停旧内核_旧会话摘表不再漏播()
    {
        // vc188 真机「出音不出画」实锤：换台新建会话但旧会话不停机，旧内核音频漏播
        var players = new List<FakePlayer>();
        var manager = new PlaybackSessionManager(() =>
        {
            var p = new FakePlayer();
            players.Add(p);
            return new PlaybackSession(p, new FixedClock());
        });
        var ch1 = new Channel("cctv1", "CCTV1综合", "央视",
            new[] { "https://a.example/1.m3u8" }.Select(u => new SourceEndpoint(u, SourceKind.Cdn, 1)).ToList());
        var ch2 = new Channel("cctv2", "CCTV2财经", "央视",
            new[] { "https://b.example/2.m3u8" }.Select(u => new SourceEndpoint(u, SourceKind.Cdn, 1)).ToList());

        var s1 = manager.SwitchTo(ch1);
        var s2 = manager.SwitchTo(ch2);

        Assert.NotSame(s1, s2); // 换台新建会话
        Assert.Null(manager.TryGet("cctv1")); // 旧会话已摘表（单会话口径不留僵尸）
        Assert.Same(s2, manager.TryGet("cctv2"));
        Assert.True(players.Count == 2, $"工厂应发两个内核，实发 {players.Count}"); // 旧会话一个、新会话一个
        Assert.Equal(1, players[0].PlayCount); // 旧会话起播过一次
        Assert.Equal(1, players[1].PlayCount); // 新会话起播
    }
}
