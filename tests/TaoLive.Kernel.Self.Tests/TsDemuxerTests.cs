using TaoLive.Kernel.Self.Streaming;
using Xunit;

namespace TaoLive.Kernel.Self.Tests;

public class TsDemuxerTests
{
    /// <summary>造一个最小合法 TS 包：同步字节 + PUSI + 载荷。</summary>
    private static byte[] MakePacket(ushort pid, bool startIndicator, ReadOnlySpan<byte> payload)
    {
        var p = new byte[TsDemuxer.PacketSize];
        p[0] = 0x47;
        p[1] = (byte)((startIndicator ? 0x40 : 0x00) | ((pid >> 8) & 0x1F));
        p[2] = (byte)(pid & 0xFF);
        p[3] = 0x10; // 无自适应，载荷存在
        payload.CopyTo(p.AsSpan(4));
        return p;
    }

    private static byte[] MakePat(ushort pmtPid)
    {
        // 指针0 + 表头8字节 + 1条节目 + CRC4字节
        var t = new byte[1 + 8 + 4 + 4];
        t[0] = 0x00; // 指针字段
        t[1] = 0x00; // PAT table_id
        t[2] = 0xB0; // section_syntax + length 高4位
        t[3] = 0x0D; // section_length=13
        t[4] = 0x00; t[5] = 0x01; // transport_stream_id
        t[6] = 0xB1; // version/current_next
        t[7] = 0x00; t[8] = 0x00; // section_number/last
        t[9] = 0x00; t[10] = 0x01; // program_number=1
        t[11] = (byte)(0xE0 | ((pmtPid >> 8) & 0x1F));
        t[12] = (byte)(pmtPid & 0xFF);
        // CRC 4 字节占位（本解复用器不校验 CRC）
        return MakePacket(0, startIndicator: true, t);
    }

    private static byte[] MakePmt(ushort videoPid, ushort audioPid)
    {
        // 指针0 + 表头12字节 + 2条ES + CRC4
        var t = new byte[1 + 12 + 5 * 2 + 4];
        t[0] = 0x00; // 指针字段
        t[1] = 0x02; // PMT table_id
        t[2] = 0xB0;
        t[3] = 0x17; // section_length=23
        t[4] = 0x00; t[5] = 0x01; // program_number=1
        t[6] = 0xB1;
        t[7] = 0x00; t[8] = 0x00;
        t[9] = 0x00; t[10] = 0x00; // PCR PID 无
        t[11] = 0x00; t[12] = 0x00; // program_info_length=0
        t[13] = 0x1B; // H.264
        t[14] = (byte)(0xE0 | ((videoPid >> 8) & 0x1F));
        t[15] = (byte)(videoPid & 0xFF);
        t[16] = 0x00; t[17] = 0x00; // ES info len=0
        t[18] = 0x0F; // AAC
        t[19] = (byte)(0xE0 | ((audioPid >> 8) & 0x1F));
        t[20] = (byte)(audioPid & 0xFF);
        t[21] = 0x00; t[22] = 0x00;
        return MakePacket(0x1000, startIndicator: true, t);
    }

    [Fact]
    public void 喂包_PAT加PMT后_登记音视频两路()
    {
        var demux = new TsDemuxer();
        demux.Feed(MakePat(0x1000));
        demux.Feed(MakePmt(0x101, 0x102));

        Assert.Equal(2, demux.Streams.Count);
        Assert.Equal(TsStreamKind.Video, demux.Streams[0x101].Kind);
        Assert.Equal(TsStreamKind.Audio, demux.Streams[0x102].Kind);
        Assert.Equal(0x1B, demux.Streams[0x101].StreamType);
    }

    [Fact]
    public void 失步包_抛错不静默()
    {
        var demux = new TsDemuxer();
        Assert.Throws<InvalidDataException>(() => demux.Feed(new byte[187]));
        var bad = new byte[188];
        bad[0] = 0x00;
        Assert.Throws<InvalidDataException>(() => demux.Feed(bad));
    }

    [Fact]
    public void 未识别的流_不吐载荷()
    {
        var demux = new TsDemuxer();
        var out1 = demux.Feed(MakePacket(0x555, startIndicator: true, new byte[20]));
        Assert.Empty(out1);
    }

    [Fact]
    public void PES跨包_起始到下一起始_冲出完整一帧()
    {
        var demux = new TsDemuxer();
        demux.Feed(MakePat(0x1000));
        demux.Feed(MakePmt(0x101, 0x102));

        // 第一包：PES 头（00 00 01 E0 len=0x009E 84 80 05）+ PTS 5 字节 + 数据
        // len=158 = 头(9+5) + 数据(150) - 6
        var pesHead = new byte[] { 0x00, 0x00, 0x01, 0xE0, 0x00, 0x9E, 0x84, 0x80, 0x05, 0x21, 0x00, 0x01, 0x00, 0x01 };
        var data1 = new byte[100];
        data1.AsSpan().Fill(0xAA);
        var first = new byte[pesHead.Length + data1.Length];
        pesHead.CopyTo(first, 0);
        data1.CopyTo(first, pesHead.Length);
        var out1 = demux.Feed(MakePacket(0x101, startIndicator: true, first));
        // 包内 PES 长度字段已凑齐（尾部是填充字节）→ 立即冲出完整一帧并按长度裁掉填充
        Assert.Single(out1);
        var frame = out1[0];
        Assert.Equal(0x101, frame.Pid);
        Assert.Equal(150, frame.Data.Length);
        Assert.Equal(0xAA, frame.Data[0]);
        Assert.Equal(0xAA, frame.Data[99]);
        Assert.NotNull(frame.Pts);

        // 第二包：上一帧已冲掉，续包无主不吐
        var data2 = new byte[50];
        data2.AsSpan().Fill(0xBB);
        var out2 = demux.Feed(MakePacket(0x101, startIndicator: false, data2));
        Assert.Empty(out2);

        // 第三包：新帧起始，长度字段为 0（不限长，视频常见）→ 等下一帧起始才冲，不吐
        var pesHeadNoLen = (byte[])pesHead.Clone();
        pesHeadNoLen[4] = 0x00;
        pesHeadNoLen[5] = 0x00;
        var out3 = demux.Feed(MakePacket(0x101, startIndicator: true, pesHeadNoLen));
        Assert.Empty(out3);
    }
}
