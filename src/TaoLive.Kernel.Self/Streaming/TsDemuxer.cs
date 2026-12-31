/// <summary>
/// MPEG-TS 解复用（自研内核拉流层第二块）。
/// 只保留直播需要的：188 字节包同步、PAT/PMT 跟踪、音视频 PES 载荷提取。
/// 砍掉：字幕/数据广播/条件接收表（直播 IPTV 用不上）。
/// </summary>
namespace TaoLive.Kernel.Self.Streaming;

/// <summary>流类型（直播只关心音视频）。</summary>
public enum TsStreamKind { Video, Audio, Other }

/// <summary>一路解出的流。</summary>
public sealed class TsStreamInfo
{
    public required ushort Pid { get; init; }
    public required TsStreamKind Kind { get; init; }
    /// <summary>流类型字节（0x1B=H.264，0x24=HEVC，0x0F=AAC 等）。</summary>
    public byte StreamType { get; init; }
}

/// <summary>解出的一帧载荷（完整 PES）。</summary>
public sealed class TsPayload
{
    public required ushort Pid { get; init; }
    public required byte[] Data { get; init; }
    /// <summary>PTS（90kHz 时钟），无则 null。</summary>
    public ulong? Pts { get; init; }
}

/// <summary>TS 解复用器。喂 188 字节包，吐完整 PES 载荷。</summary>
public sealed class TsDemuxer
{
    public const int PacketSize = 188;
    private const byte SyncByte = 0x47;

    private readonly Dictionary<ushort, List<byte>> _pesBuffer = new();
    private readonly Dictionary<ushort, TsStreamInfo> _streams = new();
    private readonly HashSet<ushort> _pmtPids = new();
    private ushort? _videoPid;
    private ushort? _audioPid;

    /// <summary>已识别的流（PAT/PMT 到位后填充）。</summary>
    public IReadOnlyDictionary<ushort, TsStreamInfo> Streams => _streams;

    /// <summary>喂一个 188 字节 TS 包，返回解出的完整 PES 载荷（可能 0 个或 1 个）。</summary>
    public IReadOnlyList<TsPayload> Feed(ReadOnlySpan<byte> packet)
    {
        if (packet.Length != PacketSize || packet[0] != SyncByte)
            throw new InvalidDataException("TS 包失步（长度或同步字节不对）");

        var payload = ReadPacket(packet, out ushort pid, out bool payloadFlag, out bool startIndicator, out int adaptationLen);
        if (!payloadFlag)
            return Array.Empty<TsPayload>();

        // PAT/PMT：跟表，挑出音视频 PID
        if (pid == 0 || _pmtPids.Contains(pid))
        {
            ParsePatOrPmt(pid, payload);
        }

        if (!_streams.ContainsKey(pid))
            return Array.Empty<TsPayload>(); // 还没认出的流不吐

        return AccumulatePes(pid, payload, startIndicator, adaptationLen);
    }

    private static ReadOnlySpan<byte> ReadPacket(ReadOnlySpan<byte> packet, out ushort pid, out bool payloadFlag, out bool startIndicator, out int adaptationLen)
    {
        pid = (ushort)(((packet[1] & 0x1F) << 8) | packet[2]);
        payloadFlag = (packet[3] & 0x10) != 0;
        startIndicator = (packet[1] & 0x40) != 0;
        adaptationLen = 0;
        var payload = packet.Slice(4);
        if ((packet[3] & 0x20) != 0) // 自适应字段存在
        {
            adaptationLen = payload[0];
            payload = payload.Slice(1 + adaptationLen);
        }
        return payload;
    }

    private void ParsePatOrPmt(ushort pid, ReadOnlySpan<byte> payload)
    {
        // 指针字段
        if (payload.Length == 0)
            return;
        var pointer = payload[0];
        if (1 + pointer >= payload.Length)
            return;
        var table = payload.Slice(1 + pointer);
        if (table.Length < 8)
            return;

        byte tableId = table[0];
        ushort sectionLength = (ushort)(((table[1] & 0x0F) << 8) | table[2]);
        if (tableId == 0x00)
        {
            // PAT：遍历节目 → PMT PID
            int entries = (sectionLength - 5 - 4) / 4;
            for (int i = 0; i < entries; i++)
            {
                int off = 8 + i * 4;
                if (off + 4 > table.Length)
                    break;
                ushort programNumber = (ushort)((table[off] << 8) | table[off + 1]);
                ushort pmtPid = (ushort)(((table[off + 2] & 0x1F) << 8) | table[off + 3]);
                if (programNumber != 0)
                {
                    _pmtPids.Add(pmtPid);
                }
            }
        }
        else if (tableId == 0x02 && pid != 0)
        {
            // PMT：登记音视频流
            int esOff = 12;
            int esEnd = 3 + sectionLength - 4; // 去 CRC32
            while (esOff + 5 <= esEnd && esOff < table.Length)
            {
                byte streamType = table[esOff];
                ushort esPid = (ushort)(((table[esOff + 1] & 0x1F) << 8) | table[esOff + 2]);
                int esInfoLen = (ushort)(((table[esOff + 3] & 0x0F) << 8) | table[esOff + 4]);
                var kind = streamType switch
                {
                    0x1B or 0x24 or 0x10 or 0x21 => TsStreamKind.Video,
                    0x0F or 0x11 or 0x1C or 0x2C => TsStreamKind.Audio,
                    _ => TsStreamKind.Other,
                };
                if (kind != TsStreamKind.Other)
                {
                    _streams[esPid] = new TsStreamInfo { Pid = esPid, Kind = kind, StreamType = streamType };
                    if (kind == TsStreamKind.Video && _videoPid is null)
                        _videoPid = esPid;
                    if (kind == TsStreamKind.Audio && _audioPid is null)
                        _audioPid = esPid;
                }
                esOff += 5 + esInfoLen;
            }
        }
    }

    private IReadOnlyList<TsPayload> AccumulatePes(ushort pid, ReadOnlySpan<byte> payload, bool startIndicator, int adaptationLen)
    {
        var result = new List<TsPayload>(1);

        if (startIndicator)
        {
            // 冲刷上一帧
            if (_pesBuffer.Remove(pid, out var prev) && prev.Count > 9)
                result.Add(BuildPayload(pid, prev));

            var buf = new List<byte>(payload.Length + 1024);
            buf.AddRange(payload.ToArray());
            _pesBuffer[pid] = buf;
        }
        else if (_pesBuffer.TryGetValue(pid, out var buf2))
        {
            buf2.AddRange(payload.ToArray());
        }
        else
        {
            return result;
        }

        // PES 长度字段非 0 时，攒够即冲（不拖到下一帧起始）
        var cur = _pesBuffer[pid];
        if (cur.Count > 6)
        {
            int pesLen = (cur[4] << 8) | cur[5];
            if (pesLen > 0 && cur.Count >= 6 + pesLen)
            {
                _pesBuffer.Remove(pid);
                result.Add(BuildPayload(pid, cur));
            }
        }

        return result;
    }

    private static TsPayload BuildPayload(ushort pid, List<byte> pes)
    {
        // PES 头：00 00 01 sid len(2) [10xxxxxx flags(2) headerLen dataLen]
        if (pes.Count < 9 || pes[0] != 0 || pes[1] != 0 || pes[2] != 1)
            return new TsPayload { Pid = pid, Data = pes.ToArray(), Pts = null };

        int headerLen = pes[8];
        int bodyStart = 9 + headerLen;
        int pesLen = (pes[4] << 8) | pes[5];
        int end = pesLen > 0 ? Math.Min(6 + pesLen, pes.Count) : pes.Count;
        ulong? pts = null;
        if ((pes[7] & 0x80) != 0 && pes.Count >= bodyStart + 5)
        {
            // PTS：5 字节，33 位
            ulong p = ((ulong)(pes[9] >> 1 & 0x07) << 30)
                    | ((ulong)pes[10] << 22)
                    | ((ulong)(pes[11] >> 1) << 15)
                    | ((ulong)pes[12] << 7)
                    | (ulong)(uint)(pes[13] >> 1);
            pts = p;
        }
        var data = end > bodyStart ? pes.ToArray()[bodyStart..end] : Array.Empty<byte>();
        return new TsPayload { Pid = pid, Data = data, Pts = pts };
    }
}
