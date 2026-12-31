// aurargb_conv.cpp — RGBA8↔CHW float 转换的 C 包装，内部调 ncnn 官方逐字嵌入实现
// （vendor/ncnn/mat_pixel_embed.cpp：from_rgba2rgb 入帧 / to_rgb2rgba 出帧）。
// 口径：入帧 ncnn 产出 0-255 float，包装层乘 1/255 得 0-1（同 rife-ncnn-vulkan norm）；
// 出帧包装层先乘回 255，ncnn 官方 SATURATE_CAST_UCHAR 截断落字节（以官方口径为准）。
// 两向 Mat 均线程内缓存复用（同 ncnn create 复用语义），避免逐帧大块分配。
// 编译：NDK clang++ -O3 -fPIC -shared。
#include <stdint.h>

#include "../vendor/ncnn/mat_pixel_embed.h"

extern "C" {

int aurargb_rgba_to_chw(const uint8_t *rgba, float *chw, int w, int h)
{
    if (!rgba || !chw || w <= 0 || h <= 0) return -1;

    // 线程内缓存复用：RIFE 工作线程单线程调用，create 内部容量够即复用。
    static thread_local ncnn::Mat m;
    if (ncnn::from_rgba2rgb(rgba, w, h, w * 4, m, nullptr) != 0)
        return -2;

    const size_t np = (size_t)w * (size_t)h;
    const float inv = 1.0f / 255.0f;
    for (int c = 0; c < 3; c++)
    {
        const float *src = m.channel(c);
        float *dst = chw + (size_t)c * np;
        for (size_t i = 0; i < np; i++)
            dst[i] = src[i] * inv;
    }
    return 0;
}

int aurargb_chw_to_rgba(float *chw, uint8_t *rgba, int w, int h)
{
    if (!chw || !rgba || w <= 0 || h <= 0) return -1;

    // 0-1 乘回 255 后交官方 to_rgb2rgba（SATURATE_CAST_UCHAR 截断落字节）。
    // 线程内缓存复用 Mat（同 ncnn create 复用语义），避免逐帧大块分配。
    static thread_local ncnn::Mat m;
    m.create(w, h, 3, 4u, nullptr);

    const size_t np = (size_t)w * (size_t)h;
    for (int c = 0; c < 3; c++)
    {
        const float *src = chw + (size_t)c * np;
        float *dst = m.channel(c);
        for (size_t i = 0; i < np; i++)
            dst[i] = src[i] * 255.0f;
    }

    ncnn::to_rgb2rgba(m, rgba, w * 4);
    return 0;
}

} // extern "C"
