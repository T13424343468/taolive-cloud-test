using TaoLive.Kernel.Self.Decoding;
using TaoLive.Kernel.Self.Playback;
using TaoLive.Kernel.Self.Quality;
using TaoLive.Kernel.Self.Streaming;
using Xunit;

namespace TaoLive.Kernel.Self.Tests;

public class AvSyncClockTests
{
    [Fact]
    public void 音频未起_画面不抢跑()
    {
        var clock = new AvSyncClock();
        Assert.Equal(FrameDecision.WaitAudio, clock.Judge(90000));
    }

    [Fact]
    public void 音频起后_准点帧出画()
    {
        var clock = new AvSyncClock();
        clock.OnAudio(90000);
        Assert.Equal(FrameDecision.Paint, clock.Judge(90000));
        Assert.Equal(FrameDecision.Paint, clock.Judge(90000 + 90000 * 10 / 1000)); // +10ms 内
    }

    [Fact]
    public void 迟到帧_丢弃追实时()
    {
        var clock = new AvSyncClock();
        clock.OnAudio(90000);
        Assert.Equal(FrameDecision.DropLate, clock.Judge(90000 - 90000 * 50 / 1000)); // 落后50ms
    }

    [Fact]
    public void 早帧_挂起等待()
    {
        var clock = new AvSyncClock();
        clock.OnAudio(90000);
        Assert.Equal(FrameDecision.Wait, clock.Judge(90000 + 90000 * 20 / 1000)); // 超前20ms
    }

    [Fact]
    public void 锚定后随墙钟推进_旧沿不回拨()
    {
        // 新口径（趟 53054310905 根因修复）：音频沿只锚定不推钟——钟随墙钟走，
        // 旧口径「音频沿推钟」撞整段喂入节奏，钟被拽到片段尾，整段视频帧被判迟帧丢弃
        var clock = new AvSyncClock();
        clock.OnAudio(90000);
        clock.Advance(1000);
        Assert.Equal(2.0, clock.NowSeconds);
        clock.OnAudio(90000); // 旧沿不回拨（音频沿不再推钟）
        Assert.Equal(2.0, clock.NowSeconds);
    }

    [Fact]
    public void 未锚定_推进无效()
    {
        var clock = new AvSyncClock();
        clock.Advance(1000);
        Assert.Equal(FrameDecision.WaitAudio, clock.Judge(90000));   // 没锚就没钟（无账不放行）
    }

    [Fact]
    public void 断流重锚_钟跳最新沿只进不退()
    {
        var clock = new AvSyncClock();
        clock.OnAudio(90000);
        clock.Advance(500);
        Assert.False(clock.NeedsReanchor(90000 * 2));   // 超前 1.5 秒 < 阈值：不重锚
        Assert.True(clock.NeedsReanchor(90000 * 10));   // 沿超前 9.5 秒=内容跳变
        clock.Reanchor(90000 * 10);
        Assert.Equal(10.0, clock.NowSeconds);
        clock.Advance(1000);
        Assert.Equal(11.0, clock.NowSeconds);
    }
}

public class PassthroughQualityPassTests
{
    [Fact]
    public void 直通_原帧过手不动()
    {
        var pass = new PassthroughQualityPass();
        var frame = new DecodedFrame(90000, 16, 9, new byte[] { 1, 2, 3 });
        var outFrame = pass.Process(frame);
        Assert.Equal(frame.Pts90k, outFrame.Pts90k);
        Assert.Equal(frame.Buffer, outFrame.Buffer);
    }
}

/// <summary>假解码后端：按预置 PTS 吐帧，不碰真解码（管线逻辑单测口径）。</summary>
internal sealed class FakeDecodeBackend : IDecodeBackend
{
    public ulong[] NextVideoPts { get; set; } = Array.Empty<ulong>();
    public int AudioSampleRate => 48000;
    public int AudioChannels => 2;

    public IEnumerable<DecodedFrame> DecodeVideo(IReadOnlyList<VideoSample> samples)
    {
        var list = new List<DecodedFrame>();
        foreach (var pts in NextVideoPts)
            list.Add(new DecodedFrame(pts, 16, 9, new byte[] { 0xAA }));
        return list;
    }

    public IEnumerable<DecodedAudio> DecodeAudio(byte[] data, ulong firstPts90k) => Array.Empty<DecodedAudio>();
    public void Dispose() { }
}

public class PlaybackPipelineTests
{
    /// <summary>直出口径管线：起播水位归零（统一闸即过），专测钟/画质路径。</summary>
    private static PlaybackPipeline DirectPipe(FakeDecodeBackend backend, IQualityEnginePass? quality = null)
    {
        var pipe = new PlaybackPipeline(backend, quality);
        pipe.Engine.StartPlaybackWatermarkMs = 0;
        return pipe;
    }

    private static byte[] MakePacket(ushort pid, bool startIndicator, ReadOnlySpan<byte> payload)
    {
        var p = new byte[TsDemuxer.PacketSize];
        p[0] = 0x47;
        p[1] = (byte)((startIndicator ? 0x40 : 0x00) | ((pid >> 8) & 0x1F));
        p[2] = (byte)(pid & 0xFF);
        p[3] = 0x10;
        payload.CopyTo(p.AsSpan(4));
        return p;
    }

    private static byte[] MakePat(ushort pmtPid)
    {
        var t = new byte[1 + 8 + 4 + 4];
        t[0] = 0x00;
        t[1] = 0x00; t[2] = 0xB0; t[3] = 0x0D;
        t[4] = 0x00; t[5] = 0x01; t[6] = 0xB1; t[7] = 0x00; t[8] = 0x00;
        t[9] = 0x00; t[10] = 0x01;
        t[11] = (byte)(0xE0 | ((pmtPid >> 8) & 0x1F));
        t[12] = (byte)(pmtPid & 0xFF);
        return MakePacket(0, true, t);
    }

    private static byte[] MakePmt(ushort videoPid, ushort audioPid)
    {
        var t = new byte[1 + 12 + 5 * 2 + 4];
        t[0] = 0x00; t[1] = 0x02; t[2] = 0xB0; t[3] = 0x17;
        t[4] = 0x00; t[5] = 0x01; t[6] = 0xB1; t[7] = 0x00; t[8] = 0x00;
        t[9] = 0x00; t[10] = 0x00; t[11] = 0x00; t[12] = 0x00;
        t[13] = 0x1B; t[14] = (byte)(0xE0 | ((videoPid >> 8) & 0x1F)); t[15] = (byte)(videoPid & 0xFF);
        t[16] = 0x00; t[17] = 0x00;
        t[18] = 0x0F; t[19] = (byte)(0xE0 | ((audioPid >> 8) & 0x1F)); t[20] = (byte)(audioPid & 0xFF);
        t[21] = 0x00; t[22] = 0x00;
        return MakePacket(0x1000, true, t);
    }

    private static byte[] MakePes(ushort pid, ulong pts, int payloadLen)
    {
        // PES：头 9 字节 + PTS 5 字节 + 载荷
        var pes = new byte[9 + 5 + payloadLen];
        pes[0] = 0x00; pes[1] = 0x00; pes[2] = 0x01;
        pes[3] = pid == 0x101 ? (byte)0xE0 : (byte)0xC0;
        int bodyLen = 3 + 5 + payloadLen;
        pes[4] = (byte)(bodyLen >> 8); pes[5] = (byte)bodyLen;
        pes[6] = 0x80; pes[7] = 0x80; pes[8] = 0x05; // PTS only, header len 5
        ulong v = pts;
        pes[9]  = (byte)(0x20 | ((v >> 29) & 0x0E) | 0x10);
        pes[10] = (byte)(((v >> 22) & 0xFF));
        pes[11] = (byte)(((v >> 14) & 0xFE) | 0x01);
        pes[12] = (byte)(((v >> 7) & 0xFF));
        pes[13] = (byte)(((v << 1) & 0xFE) | 0x01);
        return MakePacket(pid, true, pes);
    }

    private static byte[] Segment(ulong videoPts, ulong audioPts)
    {
        using var ms = new MemoryStream();
        ms.Write(MakePat(0x1000));
        ms.Write(MakePmt(0x101, 0x102));
        ms.Write(MakePes(0x101, videoPts, 64));
        ms.Write(MakePes(0x102, audioPts, 64));
        return ms.ToArray();
    }

    [Fact]
    public void 音频先立钟_准点视频帧出画()
    {
        var backend = new FakeDecodeBackend { NextVideoPts = new ulong[] { 90000 } };
        var pipe = DirectPipe(backend);
        var painted = new List<ulong>();
        pipe.OnFramePainted = f => painted.Add(f.Pts90k);

        int n = pipe.FeedSegment(Segment(videoPts: 90000, audioPts: 90000));
        Assert.Equal(1, n);
        Assert.Equal(1, pipe.PaintedFrames);
        Assert.Equal(0, pipe.DroppedFrames);
        Assert.Equal(new ulong[] { 90000 }, painted);
    }

    [Fact]
    public void 迟帧丢弃_账随内核走()
    {
        // 音频在 3 秒，视频帧在 1 秒 → 迟 2 秒 → 丢
        var backend = new FakeDecodeBackend { NextVideoPts = new ulong[] { 90000 * 1 } };
        var pipe = DirectPipe(backend);
        pipe.FeedSegment(Segment(videoPts: 90000, audioPts: 90000 * 3));
        Assert.Equal(0, pipe.PaintedFrames);
        Assert.Equal(1, pipe.DroppedFrames);
    }

    [Fact]
    public void 画质直通_帧过手内容不变()
    {
        var backend = new FakeDecodeBackend { NextVideoPts = new ulong[] { 90000 } };
        var pipe = DirectPipe(backend, new PassthroughQualityPass());
        DecodedFrame? seen = null;
        pipe.OnFramePainted = f => seen = f;
        pipe.FeedSegment(Segment(90000, 90000));
        Assert.NotNull(seen);
        Assert.Equal(0xAA, seen!.Value.Buffer[0]);
    }
}

/// <summary>直播机制账测试（按源内核 ExoPlayerKernel.cs 直播逻辑移植口径逐条对齐）。</summary>
public class LiveKernelEngineTests
{
    private static byte[] MakePacket(ushort pid, bool startIndicator, ReadOnlySpan<byte> payload)
    {
        var p = new byte[TsDemuxer.PacketSize];
        p[0] = 0x47;
        p[1] = (byte)((startIndicator ? 0x40 : 0x00) | ((pid >> 8) & 0x1F));
        p[2] = (byte)(pid & 0xFF);
        p[3] = 0x10;
        payload.CopyTo(p.AsSpan(4));
        return p;
    }

    private static byte[] MakePat(ushort pmtPid)
    {
        var t = new byte[1 + 8 + 4 + 4];
        t[0] = 0x00;
        t[1] = 0x00; t[2] = 0xB0; t[3] = 0x0D;
        t[4] = 0x00; t[5] = 0x01; t[6] = 0xB1; t[7] = 0x00; t[8] = 0x00;
        t[9] = 0x00; t[10] = 0x01;
        t[11] = (byte)(0xE0 | ((pmtPid >> 8) & 0x1F));
        t[12] = (byte)(pmtPid & 0xFF);
        return MakePacket(0, true, t);
    }

    private static byte[] MakePmt(ushort videoPid, ushort audioPid)
    {
        var t = new byte[1 + 12 + 5 * 2 + 4];
        t[0] = 0x00; t[1] = 0x02; t[2] = 0xB0; t[3] = 0x17;
        t[4] = 0x00; t[5] = 0x01; t[6] = 0xB1; t[7] = 0x00; t[8] = 0x00;
        t[9] = 0x00; t[10] = 0x00; t[11] = 0x00; t[12] = 0x00;
        t[13] = 0x1B; t[14] = (byte)(0xE0 | ((videoPid >> 8) & 0x1F)); t[15] = (byte)(videoPid & 0xFF);
        t[16] = 0x00; t[17] = 0x00;
        t[18] = 0x0F; t[19] = (byte)(0xE0 | ((audioPid >> 8) & 0x1F)); t[20] = (byte)(audioPid & 0xFF);
        t[21] = 0x00; t[22] = 0x00;
        return MakePacket(0x1000, true, t);
    }

    private static byte[] MakePes(ushort pid, ulong pts, int payloadLen)
    {
        var pes = new byte[9 + 5 + payloadLen];
        pes[0] = 0x00; pes[1] = 0x00; pes[2] = 0x01;
        pes[3] = pid == 0x101 ? (byte)0xE0 : (byte)0xC0;
        int bodyLen = 3 + 5 + payloadLen;
        pes[4] = (byte)(bodyLen >> 8); pes[5] = (byte)bodyLen;
        pes[6] = 0x80; pes[7] = 0x80; pes[8] = 0x05;
        ulong v = pts;
        pes[9]  = (byte)(0x20 | ((v >> 29) & 0x0E) | 0x10);
        pes[10] = (byte)(((v >> 22) & 0xFF));
        pes[11] = (byte)(((v >> 14) & 0xFE) | 0x01);
        pes[12] = (byte)(((v >> 7) & 0xFF));
        pes[13] = (byte)(((v << 1) & 0xFE) | 0x01);
        return MakePacket(pid, true, pes);
    }

    private static byte[] Segment(ulong videoPts, ulong audioPts)
    {
        using var ms = new MemoryStream();
        ms.Write(MakePat(0x1000));
        ms.Write(MakePmt(0x101, 0x102));
        ms.Write(MakePes(0x101, videoPts, 64));
        ms.Write(MakePes(0x102, audioPts, 64));
        return ms.ToArray();
    }

    /// <summary>带跨度的分片：音频写首尾两个 PTS（跨度=存货毫秒，撑水位用）。</summary>
    private static byte[] SegmentSpan(ulong videoPts, ulong audioPts, long spanMs)
    {
        using var ms = new MemoryStream();
        ms.Write(MakePat(0x1000));
        ms.Write(MakePmt(0x101, 0x102));
        ms.Write(MakePes(0x101, videoPts, 64));
        ms.Write(MakePes(0x102, audioPts, 64));
        if (spanMs > 0)
            ms.Write(MakePes(0x102, audioPts + (ulong)(spanMs * 90), 64));
        return ms.ToArray();
    }

    private static LiveKernelEngine MakeEngine()
        => new(new RequestPtsDecodeBackend());

    [Fact]
    public void 统一闸_水未满帧不出画()
    {
        // 源内核口径：装载期不出画，水位过起播闸（默认 1200ms）才出画
        var engine = MakeEngine();
        var painted = new List<ulong>();
        engine.OnFramePainted = f => painted.Add(f.Pts90k);

        engine.FeedSegment(Segment(90000, 90000));   // 单帧跨度 0ms < 1200ms：闸关
        Assert.Equal(0, engine.PaintedFrames);
        Assert.Equal(LiveKernelState.Buffering, engine.State);
        Assert.Empty(painted);
    }

    [Fact]
    public void 统一闸_水满放行_首帧沿出画()
    {
        // 分片跨度 5 秒 ≥ 起播闸 1200ms：Ready 沿放行；钟走到 3 秒后准点帧出画，首帧沿+音频闸门开
        var engine = MakeEngine();
        int firstFrames = 0;
        engine.FirstFramePainted += () => firstFrames++;
        engine.FeedSegment(SegmentSpan(90000, 90000, 5000));
        Assert.Equal(LiveKernelState.Playing, engine.State);   // 水满放行
        Assert.True(engine.AudioGateOpen);                     // 闸放行当拍锚点帧即出画（按钟节拍口径）
        Assert.Equal(1, engine.PaintedFrames);

        engine.AdvanceClock(2000);                             // 钟走到 3 秒（水位 5000-2000 仍 Playing）
        engine.FeedSegment(Segment(90000 * 3, 90000 * 3));     // 准点帧
        Assert.Equal(2, engine.PaintedFrames);
        Assert.True(engine.AudioGateOpen);
        Assert.Equal(1, firstFrames);
    }

    [Fact]
    public void 重缓冲恢复_接起播档不放播放中水位()
    {
        // 源内核 232 行口径：恢复闸改接起播档（1200ms），不再复用播放中水位（30000ms）
        var engine = MakeEngine();
        engine.FeedSegment(SegmentSpan(90000, 90000, 2000));
        Assert.Equal(LiveKernelState.Playing, engine.State);

        engine.AdvanceClock(10_000);   // 存货耗尽→重缓冲
        Assert.Equal(LiveKernelState.Buffering, engine.State);

        engine.FeedSegment(SegmentSpan(90000 * 3, 90000 * 3, 500));    // 500ms < 起播档：不放行
        Assert.Equal(LiveKernelState.Buffering, engine.State);
        engine.FeedSegment(SegmentSpan(90000 * 4, 90000 * 4, 2000));   // 补到 ≥1200ms：放行
        Assert.Equal(LiveKernelState.Playing, engine.State);
    }

    [Fact]
    public void 换源清账_钟账寻位账水位账随清()
    {
        var engine = MakeEngine();
        engine.SeekToWindowOffsetMs(5000);   // 挂账
        engine.FeedSegment(Segment(90000, 90000));
        engine.NotifySourceChanged();        // 换源沿：旧台的水不入新台

        Assert.Equal(0, engine.BufferedMs);
        Assert.False(engine.HasReading);
        Assert.Equal(LiveKernelState.Buffering, engine.State);
        Assert.Equal(FrameDecision.WaitAudio, engine.Clock.Judge(90000));   // 钟账已清：音频未起
    }

    [Fact]
    public void 静音过渡_先哑后恢复_重试封顶不空转()
    {
        var engine = MakeEngine();
        engine.ArmAudioRestore();
        engine.MuteForHandoff();                    // 旧源退场先哑
        Assert.Equal(0f, engine.AudioVolume);
        Assert.True(engine.RestoreAudioVolume());   // 出声沿恢复坐实
        Assert.Equal(1f, engine.AudioVolume);
        Assert.True(engine.RestoreAudioVolume());   // 无挂账：幂等
    }

    [Fact]
    public void 对帧寻位_挂账就绪沿落位即清账()
    {
        var engine = MakeEngine();
        engine.SeekToWindowOffsetMs(5000);   // 未就绪挂账
        engine.FeedSegment(SegmentSpan(90000, 90000, 2000));   // Ready 沿落位
        Assert.Equal(LiveKernelState.Playing, engine.State);   // 落位不致命，落位即清账
    }

    [Fact]
    public void 错误分家_解码类归内部渲染_网络类归断联()
    {
        Assert.True(LiveKernelEngine.IsInternalRenderError("ERROR_CODE_DECODING_FAILED"));
        Assert.True(LiveKernelEngine.IsInternalRenderError("ERROR_CODE_AUDIO_TRACK_WRITE_FAILED"));
        Assert.True(LiveKernelEngine.IsInternalRenderError("ERROR_CODE_DRM_SCHEME_UNSUPPORTED"));
        Assert.False(LiveKernelEngine.IsInternalRenderError("ERROR_CODE_IO_NETWORK_CONNECTION_FAILED"));
        Assert.False(LiveKernelEngine.IsInternalRenderError("ERROR_CODE_TIMEOUT"));
    }

    [Fact]
    public void 帧脉冲_全量账每帧记_事件十赫兹节流()
    {
        var engine = MakeEngine();
        int ticks = 0;
        engine.FrameTick += () => ticks++;
        for (int i = 1; i <= 4; i++)
        {
            engine.FeedSegment(Segment((ulong)(90000 * i), (ulong)(90000 * i)));
            engine.AdvanceClock(1000);   // 按钟节拍：钟走到哪帧解到哪帧（新口径）
        }
        Assert.Equal(4, engine.RenderedFrames);   // 全量账每帧都记
        Assert.InRange(ticks, 1, 4);              // 事件按 10Hz 拍合并
    }

    [Fact]
    public void 按钟节拍_整段喂入逐帧出画不再幻灯片()
    {
        // 趟 53054310905 根因回归：整段喂入（音频先立钟）后，帧按钟节拍持续出画，
        // 不再「整段只出最后 1 帧」的幻灯片（旧口径钟被拽到片段尾，整段帧全判迟帧丢弃）
        var engine = MakeEngine();
        var painted = new List<ulong>();
        engine.OnFramePainted = f => painted.Add(f.Pts90k);

        engine.FeedSegment(SegmentSpan(90000, 90000, 5000));   // 整段喂入：音频先立钟（锚 1 秒），水位 5 秒闸放行
        Assert.Equal(1, engine.PaintedFrames);   // 锚点帧准点出画（旧口径钟被拽到片段尾，整段帧全判迟帧丢弃=幻灯片）
        Assert.Equal(0, engine.DroppedFrames);

        engine.AdvanceClock(2000);   // 钟走到 3 秒
        engine.FeedSegment(SegmentSpan(90000 * 3, 90000 * 3, 0));   // 3 秒帧准点
        Assert.Equal(2, engine.PaintedFrames);
        Assert.Equal(0, engine.DroppedFrames);   // 全程零迟帧：钟不再跳变
    }

    [Fact]
    public void 断流重锚_队头远超主钟钟追到队头()
    {
        // 断流恢复口径：内容跳变（队头沿远超主钟）→钟追到队头，旧帧交迟帧丢弃
        var engine = MakeEngine();
        engine.FeedSegment(SegmentSpan(90000, 90000, 5000));   // 起播（钟锚 1 秒）
        Assert.Equal(LiveKernelState.Playing, engine.State);

        engine.FeedSegment(SegmentSpan(90000 * 30, 90000 * 30, 0));   // 断流后内容跳到 30 秒
        Assert.Equal(6.0, engine.Clock.NowSeconds);   // 先重锚到缓冲沿（最旧待解内容=6 秒缓冲音频）
        engine.AdvanceClock(1000);                    // 钟走过缓冲沿：队头 30 秒远超主钟 → 追到队头
        Assert.Equal(30.0, engine.Clock.NowSeconds);
        Assert.Equal(LiveKernelState.Playing, engine.State);
    }

    [Fact]
    public void 起播对齐_首解帧沿远超音频锚_钟重锚到首帧沿()
    {
        // 趟 vc123 探针实锤：GOP 中段起播，首解帧（IDR）沿=音频锚+5.36s——按钟喂 IDR 要等 ~5 秒，
        // 真机 2 秒假活窗必死。起播抢喂找 IDR，首解帧沿重锚（对齐下一关键帧，沿前旧音频丢弃）
        var backend = new MidJoinDecodeBackend { IdrPts90k = 90000 * 8 };
        var engine = new LiveKernelEngine(backend);
        engine.StartPlaybackWatermarkMs = 0;
        var painted = new List<ulong>();
        engine.OnFramePainted = f => painted.Add(f.Pts90k);

        // 音频锚 1 秒；视频队头 1 秒（GOP 中段 P 帧，解不出），IDR 在 8 秒；音频拖到 9 秒撑水位
        using var ms = new MemoryStream();
        ms.Write(MakePat(0x1000));
        ms.Write(MakePmt(0x101, 0x102));
        ms.Write(MakePes(0x101, 90000, 64));            // 视频 1 秒：中段帧
        ms.Write(MakePes(0x101, 90000 * 8, 64));        // 视频 8 秒：IDR
        ms.Write(MakePes(0x102, 90000, 64));            // 音频 1 秒：锚
        ms.Write(MakePes(0x102, 90000 * 9, 64));        // 音频 9 秒：撑水位
        engine.FeedSegment(ms.ToArray());

        engine.AdvanceClock(1000);   // 抢喂第二块（队头 8 秒+2 秒窗）：IDR 解出，钟重锚到 8 秒沿
        Assert.Equal(8.0, engine.Clock.NowSeconds);   // 旧口径钟停在 2 秒等 IDR（真机 2 秒窗必死）
        Assert.Equal(1, engine.PaintedFrames);        // IDR 帧当拍出画
        Assert.Equal(90000L * 8, (long)painted[0]);
    }

    [Fact]
    public void 变速追帧_速度账生效_音调固定口径()
    {
        var engine = MakeEngine();
        engine.Speed = 2.0f;
        Assert.Equal(2.0f, engine.Speed);
        engine.Speed = 0f;   // 非法值兜底回 1.0
        Assert.Equal(1.0f, engine.Speed);
    }

    [Fact]
    public void 对准直播边_钟跳最新沿_旧帧按迟帧丢弃()
    {
        var engine = MakeEngine();
        engine.FeedSegment(SegmentSpan(90000, 90000, 2000));   // 先起播（闸开，锚点帧当拍出画）
        engine.AlignToLiveEdge(90000 * 10);                    // 直播边在 10 秒
        engine.FeedSegment(Segment(90000, 90000 * 10));        // 1 秒的旧帧迟 9 秒
        Assert.Equal(1, engine.DroppedFrames);
        Assert.Equal(1, engine.PaintedFrames);   // 锚点帧已在起播沿出画
    }

    [Fact]
    public void 水位读数_无读数与真实零分家()
    {
        var engine = MakeEngine();
        Assert.False(engine.HasReading);   // 未上报不判
        engine.FeedSegment(Segment(90000, 90000));
        Assert.True(engine.HasReading);    // 上报后真读数（哪怕跨度 0）
    }
}

/// <summary>中段起播假解码后端：只解 IDR 沿（队头样本 ≥ IDR 沿才吐帧），中段样本零帧
/// （真机 MediaCodec 中段切片口径，起播对齐回归用）。</summary>
internal sealed class MidJoinDecodeBackend : IDecodeBackend
{
    public ulong IdrPts90k { get; set; }
    public int AudioSampleRate => 48000;
    public int AudioChannels => 2;

    public IEnumerable<DecodedFrame> DecodeVideo(IReadOnlyList<VideoSample> samples)
    {
        if (samples.Count > 0 && samples[0].Pts90k >= IdrPts90k)
            yield return new DecodedFrame(samples[0].Pts90k, 16, 9, new byte[] { 0xAA });
    }

    public IEnumerable<DecodedAudio> DecodeAudio(byte[] data, ulong firstPts90k) => Array.Empty<DecodedAudio>();
    public void Dispose() { }
}

/// <summary>按请求 PTS 吐帧的假解码后端：喂哪段的 PTS 就吐哪帧（机制账单测口径）。</summary>
internal sealed class RequestPtsDecodeBackend : IDecodeBackend
{
    public int AudioSampleRate => 48000;
    public int AudioChannels => 2;

    public IEnumerable<DecodedFrame> DecodeVideo(IReadOnlyList<VideoSample> samples)
    {
        yield return new DecodedFrame(samples.Count > 0 ? samples[0].Pts90k : 0, 16, 9, new byte[] { 0xAA });
    }

    public IEnumerable<DecodedAudio> DecodeAudio(byte[] data, ulong firstPts90k) => Array.Empty<DecodedAudio>();
    public void Dispose() { }
}
