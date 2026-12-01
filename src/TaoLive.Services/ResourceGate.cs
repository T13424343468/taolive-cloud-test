using System.Collections.Concurrent;
using TaoLive.Contracts;

namespace TaoLive.Services;

/// <summary>
/// 播放优先资源闸（设计书 4.2/4.3/4.9）：
/// 探活/预热/台标下载等非播放类网络动作串行化且让路播放；弱网自动收紧。
/// 弱网判定：近期探活失败率 &gt; 50% 或平均时延 &gt; 2.5s（滑动窗口 10 样本）。
/// </summary>
public sealed class ResourceGate : IResourceGate, ProbeScheduler.IProbeNetworkReporter
{
    private readonly SemaphoreSlim _slots = new(1, 1);
    private readonly ConcurrentQueue<(bool Success, int LatencyMs, DateTimeOffset At)> _samples = new();
    private readonly TimeProvider _clock;

    private const int WindowSize = 10;
    private const double WeakFailureRate = 0.5;
    private const double WeakAvgLatencyMs = 2500;

    /// <summary>播放进行中标志：播放高峰期非播放类动作让路。</summary>
    private volatile bool _playbackActive;

    public ResourceGate(TimeProvider? clock = null) => _clock = clock ?? TimeProvider.System;

    public bool IsWeakNetwork
    {
        get
        {
            TrimWindow();
            var snapshot = _samples.ToArray();
            if (snapshot.Length < 3)
                return false;   // 样本不足按正常网
            var failureRate = snapshot.Count(s => !s.Success) / (double)snapshot.Length;
            var avgLatency = snapshot.Where(s => s.Success).Select(s => (double)s.LatencyMs).DefaultIfEmpty(0).Average();
            return failureRate > WeakFailureRate || avgLatency > WeakAvgLatencyMs;
        }
    }

    public bool TryAcquire(string purpose, out IDisposable lease)
    {
        lease = NullLease.Instance;
        // 弱网或播放高峰：非播放类动作让路（探活降频、预热暂停）
        if (_playbackActive || IsWeakNetwork)
            return false;
        if (!_slots.Wait(0))
            return false;   // 已有同类动作在跑，串行化
        lease = new Lease(_slots);
        return true;
    }

    /// <summary>播放状态回报：起播置 true，停止/出错置 false（L2 会话层调用）。</summary>
    public void SetPlaybackActive(bool active) => _playbackActive = active;

    /// <summary>探活结果回报（ProbeScheduler 自动回传），驱动弱网档位。</summary>
    public void Report(bool success, int latencyMs)
    {
        _samples.Enqueue((success, latencyMs, Now()));
        TrimWindow();
    }

    private void TrimWindow()
    {
        var cutoff = Now().AddMinutes(-10);
        while (_samples.TryPeek(out var head) && head.At < cutoff && _samples.Count > WindowSize)
            _samples.TryDequeue(out _);
        while (_samples.Count > WindowSize * 4)
            _samples.TryDequeue(out _);
    }

    private DateTimeOffset Now() => _clock.GetUtcNow();

    private sealed class Lease : IDisposable
    {
        private SemaphoreSlim? _s;
        public Lease(SemaphoreSlim s) => _s = s;
        public void Dispose() => Interlocked.Exchange(ref _s, null)?.Release();
    }

    private sealed class NullLease : IDisposable
    {
        public static readonly NullLease Instance = new();
        public void Dispose() { }
    }
}
