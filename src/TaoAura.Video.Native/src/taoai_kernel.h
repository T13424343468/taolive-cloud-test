// TaoAura AI 原生内核 C 接口（供 JNI 桥与沙箱冒烟共用）
// 语义对齐 C# AuraAiEnhancer.INativeAiKernel（ProcessFrame/ApplyLevel/Dispose）
#ifndef TAOAI_KERNEL_H
#define TAOAI_KERNEL_H

#include <mutex>

namespace taoai {

extern const struct { } TaoWarp_layer_creator_stub; // 占位（实际由 DEFINE_LAYER_CREATOR 生成）

} // namespace taoai

#include "net.h"

namespace taoai {

// ncnn 自定义层创建器（DEFINE_LAYER_CREATOR 展开为 TaoWarp_layer_creator 函数）
ncnn::Layer* TaoWarp_layer_creator_func(void* userdata);
#define TaoWarp_layer_creator TaoWarp_layer_creator_func

class TaoAiKernel
{
public:
    // 运行口径（对齐 AuraAiGovernor.RunLevel）
    enum class Level { Full, Sd320, Off };

    TaoAiKernel();
    ~TaoAiKernel();

    /// <summary>装载模型资产（asset_dir 含 int8fix/fp32/flownet 六件套+量化表）；成功后 inited()=true。</summary>
    bool init(const char* asset_dir, int num_threads);
    bool inited() const;

    /// <summary>超分一帧：RGBA 输入（0-255），修正口径归一化链路；输出 4× RGBA。失败返回 false（不吞帧，调用方直通引擎）。</summary>
    bool process_frame(const unsigned char* rgba, int stride, int src_w, int src_h,
                       unsigned char* out_rgba, int out_stride, int* out_w, int* out_h, Level level);

    /// <summary>RIFE 插帧：两帧 [0,1] 归一化输入，t∈[0,1]，输出中间帧 RGBA。</summary>
    bool interpolate(const unsigned char* rgba_a, int stride_a,
                     const unsigned char* rgba_b, int stride_b,
                     int w, int h, float t,
                     unsigned char* out_rgba, int out_stride);

    /// <summary>切换运行口径（记账；2026-12-04 起超分全档 fp32，档位暂不参与选网，保留供恢复分档与诊断）。</summary>
    bool apply_level(Level level);

    void dispose();

private:
    int sr_once_norm2(ncnn::Net& net, const ncnn::Mat& in, int tile, ncnn::Mat* out_store);
    void dispose_nets();

    ncnn::Net* _sr_net = nullptr;      // 修正口径 int8（备选，2026-12-04 起全档切 fp32 暂不选网）
    ncnn::Net* _sr_fp32_net = nullptr; // fp32 通用款（全档位超分正选）
    ncnn::Net* _rife_net = nullptr;    // RIFE 插帧
    Level _level = Level::Full;        // 初始档对齐 AuraAiGovernor（Full），此前 Sd320 与 C# 初始档不一致
    int _threads = 2;
    bool _inited = false;
    std::string _asset_dir;
    mutable std::mutex _mtx;
};

} // namespace taoai

#endif // TAOAI_KERNEL_H
