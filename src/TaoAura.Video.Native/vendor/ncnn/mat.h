// mat.h — 最小 ncnn::Mat 垫片，仅供原样嵌入的 mat_pixel 函数编译使用。
// 嵌入函数（from_rgba2rgb / to_rgb2rgba）逐字保留 ncnn 官方实现（BSD-3-Clause，
// Copyright 2017 Tencent，https://github.com/Tencent/ncnn src/mat_pixel.cpp）；
// 本垫片只补齐它们用到的 Mat 面：create/empty/channel/w/h/c/cstep/elemsize/data。
// 通道平面步长 cstep = w*h（与 TaoAura 插帧链 CHW 缓冲布局一致，无对齐填充）。
#ifndef AURARGB_NCNN_SHIM_MAT_H
#define AURARGB_NCNN_SHIM_MAT_H

#include <cstddef>
#include <cstdlib>
#include <algorithm>

// 强制走 intrinsics 路径，避开 armv7 的 GNU 内联汇编（嵌入函数原样保留该条件块）。
#ifndef NCNN_GNU_INLINE_ASM
#define NCNN_GNU_INLINE_ASM 0
#endif

#if defined(__ARM_NEON)
#include <arm_neon.h>
#endif

namespace ncnn {

struct Allocator; // 仅作指针透传，垫片内不使用分配器

class Mat
{
public:
    Mat()
        : data(nullptr), capacity(0), w(0), h(0), c(0), cstep(0), elemsize(4)
    {
    }

    ~Mat()
    {
        if (capacity != 0)
            std::free(data);
        data = nullptr;
        capacity = 0;
    }

    Mat(const Mat&) = delete;
    Mat& operator=(const Mat&) = delete;

    // 与 ncnn 同名接口：分配/复用 w*h*c 个 elemsize 元素，平面步长 = w*h。
    void create(int _w, int _h, int _c, size_t _elemsize, Allocator* /*allocator*/)
    {
        w = _w;
        h = _h;
        c = _c;
        elemsize = _elemsize;
        cstep = (size_t)w * h;
        const size_t bytes = cstep * c * elemsize;
        if (bytes == 0)
            return;
        if (capacity >= bytes)
            return; // 容量够用直接复用，避免逐帧大块分配
        void* p = std::realloc(capacity != 0 ? data : nullptr, bytes);
        if (p != nullptr)
        {
            data = p;
            capacity = bytes;
        }
    }

    bool empty() const
    {
        return data == nullptr || (w == 0 || h == 0 || c == 0);
    }

    float* channel(int i)
    {
        return (float*)((unsigned char*)data + (size_t)i * cstep * elemsize);
    }

    const float* channel(int i) const
    {
        return (const float*)((const unsigned char*)data + (size_t)i * cstep * elemsize);
    }

public:
    void* data;
    size_t capacity; // 非 0 = 本对象持有并负责释放；0 = 外部内存视图
    int w;
    int h;
    int c;
    size_t cstep;
    size_t elemsize;
};

} // namespace ncnn

#endif // AURARGB_NCNN_SHIM_MAT_H
