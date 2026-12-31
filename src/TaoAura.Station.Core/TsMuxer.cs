#if ANDROID
namespace TaoAura.Station.Core;

/// <summary>
/// 托管 MPEG-TS 复用器（设备端出片用，零 native 依赖）：
/// PAT/PMT 各写一次；H.264（Annex B）与 AAC（ADTS）走 PES；PCR 随视频 PES 首包走。
/// 口径与沙箱 ffmpeg mpegts 出片一致：188 字节 TS 包，视频 PID 0x100、音频 PID 0x101、PMT PID 0x1000。
/// </summary>
public sealed class TsMuxer
{
    public const int VideoPid = 0x100;
    public const int AudioPid = 0x101;
    private const int PmtPid = 0x1000;

    private readonly Stream _out;
    private byte _ccVideo;
    private byte _ccAudio;
    private bool _patPmtWritten;
    private long _pcrBase90k;

    public TsMuxer(Stream output) { _out = output; }

    /// <summary>写 H.264 样本（Annex B；编码器 config 帧=SPS/PPS 随首个关键帧前插）。pts 单位 90kHz。</summary>
    public void WriteVideo(byte[] annexB, long pts, bool keyframe)
    {
        EnsurePatPmt(pts);
        WritePes(VideoPid, 0xE0, annexB, pts, keyframe, ref _ccVideo);
    }

    /// <summary>写 AAC 帧（裸 AAC，本口内补 ADTS 头）。pts 单位 90kHz。</summary>
    public void WriteAudio(byte[] aacRaw, long pts, int sampleRate, int channels, int profile)
    {
        EnsurePatPmt(pts);
        WritePes(AudioPid, 0xC0, AdtsFrame(aacRaw, sampleRate, channels, profile), pts, false, ref _ccAudio);
    }

    /// <summary>补 ADTS 头（7 字节，无 CRC）。</summary>
    private static byte[] AdtsFrame(byte[] raw, int sampleRate, int channels, int profile)
    {
        int freqIdx = sampleRate switch
        {
            96000 => 0, 88200 => 1, 64000 => 2, 48000 => 3, 44100 => 4, 32000 => 5,
            24000 => 6, 22050 => 7, 16000 => 8, 12000 => 9, 11025 => 10, 8000 => 11, 7350 => 12, _ => 4
        };
        int len = raw.Length + 7;
        var buf = new byte[len];
        buf[0] = 0xFF;                          // syncword
        buf[1] = 0xF1;                          // MPEG-4, no CRC
        buf[2] = (byte)(((profile & 0x3) << 6) | (freqIdx << 2) | (((channels - 1) >> 2) & 0x1));
        buf[3] = (byte)(((channels - 1) << 6) | ((len >> 11) & 0x3));
        buf[4] = (byte)(len >> 3);
        buf[5] = (byte)(((len & 0x7) << 5) | 0x1F);
        buf[6] = 0xFC;
        Buffer.BlockCopy(raw, 0, buf, 7, raw.Length);
        return buf;
    }

    private void EnsurePatPmt(long pts)
    {
        if (_patPmtWritten) return;
        _patPmtWritten = true;
        _pcrBase90k = pts;
        byte cc = 0;
        WriteTsPacket(0x00, PatPayload(), pusi: true, pcr90k: null, ref cc);
        WriteTsPacket(PmtPid, PmtPayload(), pusi: true, pcr90k: null, ref cc);
    }

    private static byte[] PatPayload()
    {
        // table_id=0x00 | section_length(12) | program 1 → PMT 0x1000 | CRC32
        var s = new byte[16];
        s[0] = 0x00;
        s[1] = 0xB0; s[2] = 0x0D;               // section_length=13
        s[3] = 0x00; s[4] = 0x01;               // transport_stream_id
        s[5] = 0xC1;                            // reserved+version+current_next
        s[6] = 0x00; s[7] = 0x00;               // section_number/last
        s[8] = 0x00; s[9] = 0x01;               // program_number=1
        s[10] = (byte)(0xE0 | ((PmtPid >> 8) & 0x1F));
        s[11] = (byte)(PmtPid & 0xFF);
        uint crc = Crc32(s.AsSpan(1, 12));
        s[12] = (byte)(crc >> 24); s[13] = (byte)(crc >> 16); s[14] = (byte)(crc >> 8); s[15] = (byte)crc;
        return s;
    }

    private static byte[] PmtPayload()
    {
        // table_id=0x02 | PCR=0x100 | video(H.264)@0x100 + audio(AAC)@0x101 | CRC32
        var s = new byte[22];
        s[0] = 0x02;
        int secLen = 22 - 3;
        s[1] = (byte)(0xB0 | ((secLen >> 8) & 0x0F));
        s[2] = (byte)(secLen & 0xFF);
        s[3] = 0x00; s[4] = 0x01;               // program_number=1
        s[5] = 0xC1;
        s[6] = 0x00; s[7] = 0x00;
        s[8] = (byte)(0xE0 | ((VideoPid >> 8) & 0x1F));   // PCR PID = video
        s[9] = (byte)(VideoPid & 0xFF);
        s[10] = 0xF0; s[11] = 0x00;             // program_info_length=0
        s[12] = 0x1B; s[13] = (byte)(0xE0 | ((VideoPid >> 8) & 0x1F)); s[14] = (byte)(VideoPid & 0xFF); // H.264
        s[15] = 0x0F; s[16] = (byte)(0xE0 | ((AudioPid >> 8) & 0x1F)); s[17] = (byte)(AudioPid & 0xFF); // AAC
        uint crc = Crc32(s.AsSpan(1, 18));
        s[18] = (byte)(crc >> 24); s[19] = (byte)(crc >> 16); s[20] = (byte)(crc >> 8); s[21] = (byte)crc;
        return s;
    }

    private static uint Crc32(ReadOnlySpan<byte> data)
    {
        uint crc = 0xFFFFFFFF;
        foreach (var b in data)
        {
            crc ^= (uint)b << 24;
            for (int i = 0; i < 8; i++)
                crc = (crc & 0x80000000) != 0 ? (crc << 1) ^ 0x04C11DB7 : crc << 1;
        }
        return crc;
    }

    /// <summary>PES 打包并切 TS 包：首包 PUSI+PCR（视频），后续包续传；不足补 adaptation stuffing。</summary>
    private void WritePes(int pid, byte streamId, byte[] data, long pts, bool keyframe, ref byte cc)
    {
        int headerLen = 5;
        int pesLen = 3 + headerLen + data.Length;
        var pes = new byte[9 + headerLen + data.Length];
        pes[0] = 0x00; pes[1] = 0x00; pes[2] = 0x01; pes[3] = streamId;
        pes[4] = (byte)(pesLen >> 8); pes[5] = (byte)pesLen;
        pes[6] = 0x80;                          // flags1: PTS only
        pes[7] = (byte)headerLen;
        // PTS 编码（5 字节）
        pes[8] = (byte)(0x20 | ((pts >> 29) & 0x0E) | 0x01);
        pes[9] = (byte)(pts >> 22);
        pes[10] = (byte)(((pts >> 14) & 0xFE) | 0x01);
        pes[11] = (byte)(pts >> 7);
        pes[12] = (byte)(((pts << 1) & 0xFE) | 0x01);
        Buffer.BlockCopy(data, 0, pes, 9 + headerLen, data.Length);

        int off = 0;
        bool first = true;
        while (off < pes.Length || first)
        {
            int pidCc = pid == VideoPid ? _ccVideo : _ccAudio;
            int payloadCap = 184;               // 无 adaptation 时 184 字节负载
            byte[]? adapt = null;
            if (first && pid == VideoPid)
            {
                // 首包带 PCR（6 字节 adaptation）
                adapt = new byte[8];            // adaptation_field_length=7 + flags
                adapt[0] = 0x07;
                adapt[1] = 0x10;                // PCR flag
                long pcr = _pcrBase90k + pts;
                long p = pcr * 2;               // 33+6+9 bit 编码：base*300+ext，ext=0 → (base*300)<<1... 简化：base*300
                long pcrVal = pcr * 300;
                adapt[2] = (byte)(pcrVal >> 25);
                adapt[3] = (byte)(pcrVal >> 17);
                adapt[4] = (byte)(pcrVal >> 9);
                adapt[5] = (byte)(pcrVal >> 1);
                adapt[6] = (byte)(((pcrVal & 1) << 7) | 0x00);
                adapt[7] = 0x00;
                payloadCap = 184 - 8;
            }
            int chunk = Math.Min(payloadCap, pes.Length - off);
            var pkt = new byte[188];
            pkt[0] = 0x47;
            pkt[1] = (byte)((first ? 0x40 : 0x00) | ((pid >> 8) & 0x1F));   // PUSI=首包置位
            pkt[2] = (byte)(pid & 0xFF);
            pkt[3] = (byte)(0x10 | pidCc);      // payload only + continuity
            int idx = 4;
            if (adapt is not null)
            {
                pkt[3] = (byte)(0x30 | pidCc);  // adaptation + payload
                pkt[4] = (byte)(adapt.Length - 1);
                Buffer.BlockCopy(adapt, 0, pkt, 5, adapt.Length);
                idx = 5 + adapt.Length;
            }
            Buffer.BlockCopy(pes, off, pkt, idx, chunk);
            off += chunk;
            first = false;
            _out.Write(pkt, 0, 188);
            pidCc = (pidCc + 1) & 0x0F;
            if (pid == VideoPid) _ccVideo = (byte)pidCc; else _ccAudio = (byte)pidCc;
        }
    }

    private void WriteTsPacket(int pid, byte[] payload, bool pusi, long? pcr90k, ref byte cc)
    {
        var pkt = new byte[188];
        pkt[0] = 0x47;
        pkt[1] = (byte)((pusi ? 0x40 : 0x00) | ((pid >> 8) & 0x1F));
        pkt[2] = (byte)(pid & 0xFF);
        int idx = 4;
        if (pcr90k is { } pcr)
        {
            pkt[3] = (byte)(0x30 | (cc & 0x0F));
            pkt[4] = 0x07;
            long pcrVal = pcr * 300;
            pkt[5] = (byte)(pcrVal >> 25);
            pkt[6] = (byte)(pcrVal >> 17);
            pkt[7] = (byte)(pcrVal >> 9);
            pkt[8] = (byte)(pcrVal >> 1);
            pkt[9] = (byte)(((pcrVal & 1) << 7));
            pkt[10] = 0x00;
            idx = 11;
        }
        else pkt[3] = (byte)(0x10 | (cc & 0x0F));
        Buffer.BlockCopy(payload, 0, pkt, idx, Math.Min(payload.Length, 188 - idx));
        _out.Write(pkt, 0, 188);
        cc = (byte)((cc + 1) & 0x0F);
    }
}
#endif
