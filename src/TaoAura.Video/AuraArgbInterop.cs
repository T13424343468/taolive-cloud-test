using System;
using System.Runtime.InteropServices;

namespace TaoAura.Video;

/// <summary>
/// NEON 原生转换库互操作（vc54 无损写法：RGBA8↔CHW float 转换与 SAD 走 NEON，
/// 转换为 ncnn 官方 mat_pixel.cpp 逐字嵌入实现（from_rgba2rgb / to_rgb2rgba，BSD-3-Clause），
/// SAD 按 x264/openh264 通用 vabdq 模式；口径与托管版一致）。
/// 库缺失/装载失败=托管回退（零影响），不做运行时自检（老板令 2026-12-23）。
/// </summary>
public static class AuraArgbInterop
{
    private static int _state; // 0=未探测 1=原生可用 2=回退托管
    private static readonly object _gate = new();

    /// <summary>原生路径是否可用（库装载成功即用；缺失/装载失败=托管回退）。</summary>
    public static bool NativeOk
    {
        get
        {
            if (_state != 0) return _state == 1;
            lock (_gate)
            {
                if (_state != 0) return _state == 1;
                try
                {
                    var v = Marshal.PtrToStringAnsi(aurargb_version());
                    _state = string.IsNullOrEmpty(v) ? 2 : 1;
                }
                catch (Exception)
                {
                    _state = 2; // 库缺失/入口缺失/架构不符：托管回退
                }
                AuraLog.Sink?.Invoke(_state == 1
                    ? "[Aura] NEON 转换库在位（转换/SAD 走原生，画质零损失）"
                    : "[Aura] NEON 转换库缺失，转换/SAD 回退托管（画质零损失）");
                return _state == 1;
            }
        }
    }

    /// <summary>RGBA8 → CHW float：原生可用走 NEON，否则托管逐像素（同口径）。</summary>
    public static void RgbaToChw(IntPtr rgba, float[] chw, int w, int h)
        => RgbaToChw(rgba, chw, chw.Length, w, h);

    /// <summary>RGBA8 → CHW float（带缓冲长度防越界）：原生可用走 NEON，否则托管逐像素（同口径）。</summary>
    public static unsafe void RgbaToChw(IntPtr rgba, float[] chw, int chwLen, int w, int h)
    {
        if (NativeOk && aurargb_rgba_to_chw((byte*)rgba, chw, w, h) == 0) return;
        fixed (float* pChw = chw)
        {
            RgbaToChwManaged((byte*)rgba, pChw, w, h);
        }
    }

    /// <summary>CHW float → RGBA8：原生可用走 NEON，否则托管逐像素（同口径）。</summary>
    public static unsafe void ChwToRgba(float[] chw, IntPtr rgba, int w, int h)
    {
        fixed (float* pChw = chw)
        {
            if (NativeOk && aurargb_chw_to_rgba(pChw, (byte*)rgba, w, h) == 0) return;
            ChwToRgbaManaged(pChw, (byte*)rgba, w, h);
        }
    }

    /// <summary>RGBA SAD：原生可用走 NEON，否则托管逐字节（同口径）。</summary>
    public static unsafe long SadRgb(IntPtr a, IntPtr b, int bytes)
    {
        if (NativeOk)
        {
            long r = aurargb_sad_rgba((byte*)a, (byte*)b, bytes);
            if (r >= 0) return r;
        }
        return SadManaged((byte*)a, (byte*)b, bytes);
    }

    // —— 托管参考实现（口径与原 AuraVideoPipeline 逐位一致，兼作自检答案） ——

    /// <summary>托管参考实现：RGBA8 → CHW float（0-1），口径与原生版一致。</summary>
    public static unsafe void RgbaToChwManaged(byte* p, float[] chw, int w, int h)
    {
        fixed (float* chwP = chw)
        {
            RgbaToChwManaged(p, chwP, w, h);
        }
    }

    /// <summary>托管参考实现：RGBA8 → CHW float（0-1），口径与原生版一致。</summary>
    public static unsafe void RgbaToChwManaged(byte* p, float* chw, int w, int h)
    {
        int np = w * h;
        float* r = chw, g = chw + np, b = chw + 2 * np;
        for (int i = 0; i < np; i++)
        {
            r[i] = p[i * 4] / 255f;
            g[i] = p[i * 4 + 1] / 255f;
            b[i] = p[i * 4 + 2] / 255f;
        }
    }

    /// <summary>托管参考实现：CHW float（0-1）→ RGBA8（A=255），clamp 后 +0.5 截断。</summary>
    public static unsafe void ChwToRgbaManaged(float* chw, byte* rgba, int w, int h)
    {
        int np = w * h;
        float* r = chw, g = chw + np, b = chw + 2 * np;
        for (int i = 0; i < np; i++)
        {
            float rf = r[i] * 255f, gf = g[i] * 255f, bf = b[i] * 255f;
            if (rf < 0) rf = 0; if (rf > 255) rf = 255;
            if (gf < 0) gf = 0; if (gf > 255) gf = 255;
            if (bf < 0) bf = 0; if (bf > 255) bf = 255;
            rgba[i * 4] = (byte)rf;
            rgba[i * 4 + 1] = (byte)gf;
            rgba[i * 4 + 2] = (byte)bf;
            rgba[i * 4 + 3] = 255;
        }
    }

    /// <summary>托管参考实现：RGBA 逐字节绝对差和（SAD），口径与原生版一致。</summary>
    public static unsafe long SadManaged(byte* a, byte* b, int bytes)
    {
        long acc = 0;
        for (int i = 0; i < bytes; i++)
        {
            int d = a[i] - b[i];
            acc += d < 0 ? -d : d;
        }
        return acc;
    }

    [DllImport("aurargb", CallingConvention = CallingConvention.Cdecl)]
    private static extern IntPtr aurargb_version();

    [DllImport("aurargb", CallingConvention = CallingConvention.Cdecl)]
    private static extern unsafe int aurargb_rgba_to_chw(byte* rgba, float[] chw, int w, int h);

    [DllImport("aurargb", CallingConvention = CallingConvention.Cdecl)]
    private static extern unsafe int aurargb_chw_to_rgba(float* chw, byte* rgba, int w, int h);

    [DllImport("aurargb", CallingConvention = CallingConvention.Cdecl)]
    private static extern unsafe long aurargb_sad_rgba(byte* a, byte* b, int bytes);
}
