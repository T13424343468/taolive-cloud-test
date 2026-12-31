#if ANDROID
using Android.Media;
using Stream = System.IO.Stream;   // Android.Media.Stream 与 System.IO.Stream 歧义消解（本文件 Stream 全指 IO 流）

namespace TaoAura.Station.Core;

/// <summary>设备端临时目录（宿主装配期注入；未注入用系统临时目录）。</summary>
public static class AndroidTemp
{
    public static string Dir { get; set; } = System.IO.Path.GetTempPath();
}

/// <summary>
/// 设备端编解码腿（接线方案 M2）：MediaExtractor/MediaCodec 硬解硬编，出片走托管 TS 复用器。
/// 帧口径与沙箱一致：yuv420p byte[]（w*h*3/2）。
/// 音频口径：设备端 v1 音频透传（源响度原样）；-23 LUFS 归一待设备端响度腿落地（沙箱口径不变）。
/// </summary>
public sealed class AndroidSegmentCodec : ISegmentCodec
{
    private const int ColorYuv420Planar = 19;

    public StreamInfo Probe(byte[] tsBytes)
    {
        var path = WriteTemp(tsBytes);
        try
        {
            using var ex = new MediaExtractor();
            ex.SetDataSource(path);
            for (int i = 0; i < ex.TrackCount; i++)
            {
                var fmt = ex.GetTrackFormat(i)!;
                if (fmt.GetString(MediaFormat.KeyMime)?.StartsWith("video/", StringComparison.Ordinal) != true) continue;
                ex.SelectTrack(i);
                int w = fmt.GetInteger(MediaFormat.KeyWidth);
                int h = fmt.GetInteger(MediaFormat.KeyHeight);
                double fps = 25;
                if (fmt.ContainsKey(MediaFormat.KeyFrameRate))
                    fps = fmt.GetInteger(MediaFormat.KeyFrameRate);
                double dur = 0;
                if (fmt.ContainsKey(MediaFormat.KeyDuration))
                    dur = fmt.GetLong(MediaFormat.KeyDuration) / 1_000_000.0;
                int nf = dur > 0 && fps > 0 ? (int)Math.Round(dur * fps) : 0;
                return new StreamInfo(w, h, fps, dur, nf);
            }
            throw new InvalidOperationException("探流失败：无视频轨");
        }
        finally { TryDelete(path); }
    }

    public List<byte[]> DecodeFrames(byte[] tsBytes, int w, int h)
    {
        var path = WriteTemp(tsBytes);
        var frames = new List<byte[]>();
        try
        {
            using var ex = new MediaExtractor();
            ex.SetDataSource(path);
            var (trackIdx, mime) = FindTrack(ex, "video/");
            if (trackIdx < 0) return frames;
            ex.SelectTrack(trackIdx);
            var fmt = ex.GetTrackFormat(trackIdx)!;
            if (!fmt.ContainsKey(MediaFormat.KeyFrameRate))
                fmt.SetInteger(MediaFormat.KeyFrameRate, 25);

            using var dec = MediaCodec.CreateDecoderByType(mime!);
            dec.Configure(fmt, null, null, MediaCodecConfigFlags.None);
            dec.Start();
            var info = new MediaCodec.BufferInfo();
            long lastPts = 0;
            int idleOutputs = 0;
            while (true)
            {
                // 喂输入
                int inIdx = dec.DequeueInputBuffer(10_000);
                if (inIdx >= 0)
                {
                    var buf = dec.GetInputBuffer(inIdx)!;
                    buf.Clear();
                    int n = ex.ReadSampleData(buf, 0);
                    if (n >= 0)
                    {
                        dec.QueueInputBuffer(inIdx, 0, n, ex.SampleTime, ex.SampleFlags.HasFlag(MediaExtractorSampleFlags.Sync) ? MediaCodecBufferFlags.KeyFrame : MediaCodecBufferFlags.None);
                        lastPts = ex.SampleTime;
                    }
                    else
                    {
                        dec.QueueInputBuffer(inIdx, 0, 0, 0, MediaCodecBufferFlags.EndOfStream);
                    }
                }
                // 收输出
                int outIdx = dec.DequeueOutputBuffer(info, 10_000);
                if (outIdx >= 0)
                {
                    if ((info.Flags & MediaCodecBufferFlags.EndOfStream) != 0) { dec.ReleaseOutputBuffer(outIdx, false); break; }
                    var img = dec.GetOutputImage(outIdx);
                    if (img is not null)
                    {
                        frames.Add(ImageToYuv420p(img));
                        img.Close();
                    }
                    dec.ReleaseOutputBuffer(outIdx, false);
                }
                else if (outIdx == (int)MediaCodecInfoState.TryAgainLater && (info.Flags & MediaCodecBufferFlags.EndOfStream) != 0) break;
                // 解码看门狗（异常路径推演）：坏流无 EOS 时空转=挂死，连续 15 秒无产出即断（已出帧照常返回）
                if (outIdx == (int)MediaCodecInfoState.TryAgainLater)
                {
                    if (++idleOutputs > 1500) break;
                }
                else idleOutputs = 0;
                if (frames.Count > 2000) break; // 防呆上限
            }
            dec.Stop();
        }
        finally { TryDelete(path); }
        return frames;
    }

    public bool EncodeFrames(IReadOnlyList<byte[]> frames, int w, int h, double fps,
        byte[] audioSrcTs, Stream outTs, bool loudnormAudio, int budgetMs)
    {
        var sw = System.Diagnostics.Stopwatch.StartNew();
        var mux = new TsMuxer(outTs);
        var path = WriteTemp(audioSrcTs);
        try
        {
            // 视频编码器（H.264 硬编）
            var encFmt = new MediaFormat()!; // 用 MediaFormat.CreateVideoFormat
            var vfmt = MediaFormat.CreateVideoFormat("video/avc", w, h)!;
            vfmt.SetInteger(MediaFormat.KeyColorFormat, ColorYuv420Planar); // 19=COLOR_FormatYUV420Planar（绑定常量已标废弃，值锚定）
            vfmt.SetInteger(MediaFormat.KeyFrameRate, Math.Max(1, (int)Math.Round(fps)));
            vfmt.SetInteger(MediaFormat.KeyIFrameInterval, 1);
            vfmt.SetInteger(MediaFormat.KeyBitRate, Math.Max(1_000_000, w * h * 4));
            using var enc = MediaCodec.CreateEncoderByType("video/avc")!;
            enc.Configure(vfmt, null, null, MediaCodecConfigFlags.Encode);
            enc.Start();
            var info = new MediaCodec.BufferInfo();
            long ptsPerFrame = (long)(90_000.0 / Math.Max(1, fps));
            bool spsPpsSent = false;
            byte[]? cfg = null;

            for (int i = 0; i < frames.Count; i++)
            {
                // 输入缓冲等待带预算（异常路径推演）：编码器卡死不再 -1 无限阻塞，到点熔断交透传兜底
                int inIdx = enc.DequeueInputBuffer(10_000);
                if (inIdx < 0)
                {
                    if (budgetMs > 0 && sw.ElapsedMilliseconds > budgetMs) return false;
                    i--;
                    continue;
                }
                var img = enc.GetInputImage(inIdx)!;
                FillImageFromYuv420p(img, frames[i], w, h);
                enc.QueueInputBuffer(inIdx, 0, w * h * 3 / 2, i * ptsPerFrame, i == 0 ? MediaCodecBufferFlags.KeyFrame : MediaCodecBufferFlags.None);
                while (true)
                {
                    int outIdx = enc.DequeueOutputBuffer(info, 10_000);
                    if (outIdx < 0)
                    {
                        if (budgetMs > 0 && sw.ElapsedMilliseconds > budgetMs) return false;
                        break;
                    }
                    if ((info.Flags & MediaCodecBufferFlags.CodecConfig) != 0)
                    {
                        cfg = new byte[info.Size];
                        var ob = enc.GetOutputBuffer(outIdx)!;
                        ob.Position(info.Offset);
                        ob.Get(cfg, 0, info.Size);
                        enc.ReleaseOutputBuffer(outIdx, false);
                        continue;
                    }
                    if (info.Size > 0)
                    {
                        var ob2 = enc.GetOutputBuffer(outIdx)!;
                        ob2.Position(info.Offset);
                        var annexB = new byte[info.Size];
                        ob2.Get(annexB, 0, info.Size);
                        if (!spsPpsSent && cfg is not null) { mux.WriteVideo(cfg, info.PresentationTimeUs * 9 / 10, true); spsPpsSent = true; }
                        mux.WriteVideo(annexB, info.PresentationTimeUs * 9 / 10, (info.Flags & MediaCodecBufferFlags.KeyFrame) != 0);
                    }
                    enc.ReleaseOutputBuffer(outIdx, false);
                }
            }
            // 冲尾
            enc.SignalEndOfInputStream();
            while (true)
            {
                int outIdx = enc.DequeueOutputBuffer(info, 10_000);
                if (outIdx < 0)
                {
                    if (budgetMs > 0 && sw.ElapsedMilliseconds > budgetMs) return false;
                    break;
                }
                if ((info.Flags & MediaCodecBufferFlags.EndOfStream) != 0) { enc.ReleaseOutputBuffer(outIdx, false); break; }
                if (info.Size > 0)
                {
                    var ob2 = enc.GetOutputBuffer(outIdx)!;
                    ob2.Position(info.Offset);
                    var annexB = new byte[info.Size];
                    ob2.Get(annexB, 0, info.Size);
                    mux.WriteVideo(annexB, info.PresentationTimeUs * 9 / 10, (info.Flags & MediaCodecBufferFlags.KeyFrame) != 0);
                }
                enc.ReleaseOutputBuffer(outIdx, false);
            }
            enc.Stop();

            // 音频透传（源响度原样）：AAC 样本逐个补 ADTS 入复用器
            CopyAudio(path, mux);
            return sw.ElapsedMilliseconds <= Math.Max(budgetMs, 0) || budgetMs <= 0;
        }
        finally { TryDelete(path); }
    }

    public void CopyPassthrough(byte[] srcTs, Stream outTs) => outTs.Write(srcTs, 0, srcTs.Length);

    // ───────────────────────── 内部件 ─────────────────────────

    private void CopyAudio(string srcPath, TsMuxer mux)
    {
        try
        {
            using var ex = new MediaExtractor();
            ex.SetDataSource(srcPath);
            var (trackIdx, _) = FindTrack(ex, "audio/");
            if (trackIdx < 0) return;
            ex.SelectTrack(trackIdx);
            var fmt = ex.GetTrackFormat(trackIdx)!;
            int sampleRate = fmt.ContainsKey(MediaFormat.KeySampleRate) ? fmt.GetInteger(MediaFormat.KeySampleRate) : 44100;
            int channels = fmt.ContainsKey(MediaFormat.KeyChannelCount) ? fmt.GetInteger(MediaFormat.KeyChannelCount) : 2;
            int profile = 2; // AAC LC
            var buf = Java.Nio.ByteBuffer.Allocate(1 << 16)!;
            while (true)
            {
                buf.Clear();
                int n = ex.ReadSampleData(buf, 0);
                if (n < 0) break;
                var sample = new byte[n];
                buf.Get(sample, 0, n);
                long pts = ex.SampleTime * 9 / 10; // us → 90kHz
                mux.WriteAudio(sample, pts, sampleRate, channels, profile);
            }
        }
        catch { /* 音频腿失败不挡视频出片（账由上层记） */ }
    }

    private static (int idx, string? mime) FindTrack(MediaExtractor ex, string prefix)
    {
        for (int i = 0; i < ex.TrackCount; i++)
        {
            var fmt = ex.GetTrackFormat(i)!;
            var mime = fmt.GetString(MediaFormat.KeyMime);
            if (mime?.StartsWith(prefix, StringComparison.Ordinal) == true) return (i, mime);
        }
        return (-1, null);
    }

    private static string WriteTemp(byte[] bytes)
    {
        var p = System.IO.Path.Combine(AndroidTemp.Dir, $"station_{Guid.NewGuid():N}.ts");
        System.IO.File.WriteAllBytes(p, bytes);
        return p;
    }

    private static void TryDelete(string p) { try { System.IO.File.Delete(p); } catch { } }

    /// <summary>Image(YUV_420_888) → yuv420p 打包（处理行距）。</summary>
    private static byte[] ImageToYuv420p(Image img)
    {
        int w = img.Width, h = img.Height;
        var outBuf = new byte[w * h * 3 / 2];
        var planes = img.GetPlanes()!;
        CopyPlane(planes[0], outBuf, 0, w, h);
        CopyPlane(planes[1], outBuf, w * h, w / 2, h / 2);
        CopyPlane(planes[2], outBuf, w * h + w / 2 * h / 2, w / 2, h / 2);
        return outBuf;
    }

    private static void CopyPlane(Image.Plane p, byte[] dst, int dstOff, int w, int h)
    {
        var buf = p.Buffer!;
        int rowStride = p.RowStride;
        int pixStride = p.PixelStride;
        int pos = 0;
        if (pixStride == 1 && rowStride == w)
        {
            buf.Get(dst, dstOff, w * h);
            return;
        }
        for (int y = 0; y < h; y++)
        {
            buf.Position(pos);
            for (int x = 0; x < w; x++) dst[dstOff + y * w + x] = (byte)buf.Get();
            pos += rowStride;
        }
    }

    /// <summary>yuv420p 打包 → 编码器输入 Image（处理行距）。</summary>
    private static void FillImageFromYuv420p(Image img, byte[] src, int w, int h)
    {
        var planes = img.GetPlanes()!;
        FillPlane(planes[0], src, 0, w, h);
        FillPlane(planes[1], src, w * h, w / 2, h / 2);
        FillPlane(planes[2], src, w * h + w / 2 * h / 2, w / 2, h / 2);
    }

    private static void FillPlane(Image.Plane p, byte[] src, int srcOff, int w, int h)
    {
        var buf = p.Buffer!;
        int rowStride = p.RowStride;
        int pixStride = p.PixelStride;
        buf.Position(0);
        if (pixStride == 1 && rowStride == w)
        {
            buf.Put(src, srcOff, w * h);
            return;
        }
        for (int y = 0; y < h; y++)
        {
            buf.Position(y * rowStride);
            for (int x = 0; x < w; x++) buf.Put((sbyte)src[srcOff + y * w + x]);
        }
    }
}
#endif
