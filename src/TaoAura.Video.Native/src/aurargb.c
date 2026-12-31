// aurargb.c — TaoAura 插帧链无损写法优化（vc54，2026-12-23 老板令「不要直接引用，直接抄源码嵌入」）：
// RGBA8↔CHW float 转换改为调用 ncnn 官方 mat_pixel.cpp 逐字嵌入实现（见
// vendor/ncnn/mat_pixel_embed.cpp，BSD-3-Clause，Copyright 2017 Tencent），
// 本文件只保留版本号与 SAD（x264/openh264 通用的 vabdq 逐组累加模式）。
// 数学口径：入帧 0-255 → 0-1（包装层乘 1/255，同 rife-ncnn-vulkan 的 norm 口径）；
// 出帧 0-1 → 0-255（ncnn 官方 SATURATE_CAST_UCHAR 截断口径，以官方为准）。
// 编译：NDK clang -O2 -fPIC -shared（arm64 自带 NEON；armv7 需 -mfpu=neon）。
#include <stdint.h>
#include <string.h>

#if defined(__ARM_NEON) || defined(__aarch64__) || defined(__ARM_ARCH_7A__)
#include <arm_neon.h>
#define AURARGB_NEON 1
#endif

const char *aurargb_version(void)
{
    return "aurargb/2.0 ncnn-matpixel-verbatim";
}

// RGBA 逐字节绝对差和（SAD）：x264/openh264 通用 vabdq 逐组累加模式。
// 与托管版同口径（各通道同权，返回字节和；负数入参返回 -1 由调用方回退）。
long long aurargb_sad_rgba(const uint8_t *a, const uint8_t *b, int bytes)
{
    if (!a || !b || bytes <= 0) return -1;
    long long acc = 0;
    int i = 0;
#ifdef AURARGB_NEON
    uint32_t lane[4];
    for (; i + 16 <= bytes; i += 16)
    {
        uint8x16_t va = vld1q_u8(a + i);
        uint8x16_t vb = vld1q_u8(b + i);
        uint8x16_t d = vabdq_u8(va, vb);
        uint32x4_t s = vpaddlq_u16(vpaddlq_u8(d)); // 16 路绝对差求和进 4 通道
        vst1q_u32(lane, s);
        acc += (long long)lane[0] + lane[1] + lane[2] + lane[3];
    }
#endif
    for (; i < bytes; i++)
    {
        int d = a[i] - b[i];
        acc += d < 0 ? -d : d;
    }
    return acc;
}
