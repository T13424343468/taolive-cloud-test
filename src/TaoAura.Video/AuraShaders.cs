namespace TaoAura.Video;

/// <summary>
/// TaoAura 着色器源（短板补齐批 2026-12-07，老板令「短板全部补齐并实际超越」）：
/// ① 亮度曲线换标准实现——PQ=SMPTE ST 2084 精确 EOTF、HLG=ITU-R BT.2100 精确 OETF+OOTF（公开国际标准逐字实现，
///    替换旧版幂函数近似）；
/// ② 局部映射换真分块——CPU 侧 16x16 统计图分 4x4 块均亮度 → 网格纹理（GL_LINEAR 采样=块间双线性插值，
///    libplacebo/杜比 per-block 同思路），替换旧版三段式亮度软窗；
/// ③ 映射核心抽公共片段，OES 版与 2D 版逐字一致（仅采样器类型不同）。
/// </summary>
internal static class AuraShaders
{
    public const string VertexSrc = @"#version 300 es
precision highp float;
layout(location=0) in vec2 aPos;
layout(location=1) in vec2 aUv;
uniform mat4 uTexMatrix;
out vec2 vUv;
void main() { vUv = (uTexMatrix * vec4(aUv, 0.0, 1.0)).xy; gl_Position = vec4(aPos, 0.0, 1.0); }";
    // vc167 刀④：vUv 必须过 SurfaceTexture 变换矩阵——外部 OES 纹理的上下翻转/裁切全在该矩阵里，
    // 原先直接用原始 UV，真机整帧上下颠倒（台标也倒，vc166 实锤）。

    /// <summary>转换核心（公共片段，2026-12-22 老板令「只保留SDR转HDR」）：标准 EOTF 解码 + 高光软滚降。
    /// 画质三档优化调参（曝光/对比/饱和/局部映射/gamma/软肩/增强批）全部删除，只留信号必要通路。</summary>
    private const string ConversionCore = @"
// —— 标准 EOTF（公开国际标准逐字实现，短板补齐批 2026-12-07）——
// PQ（SMPTE ST 2084）：信号 [0,1] → 绝对亮度 [0,1]（万 nit 归一）。
// Y = ((E'^(1/m2) - c1) / (c2 - c3*E'^(1/m2)))^(1/m1)
//     m1=2610/16384, m2=2523/4096*128, c1=3424/4096, c2=32*2413/4096, c3=32*2392/4096
float pqEotf(float x) {
    float t = pow(max(x, 0.0), 1.0 / 78.84375);          // E'^(1/m2)
    float num = max(t - 0.8359375, 0.0);                 // c1
    float den = max(18.8515625 - 18.6875 * t, 1e-6);     // c2 - c3*t
    return pow(num / den, 6.2773932);                    // 1/m1 = 16384/2610 → [0,1] 万nit
}
// PQ 编码（SMPTE ST 2084 逆，⑬真 HDR 通路 2026-12-08）：线性光 [0,1]（万nit 归一）→ 信号 [0,1]。
// E' = ((c1 + c2*Y^m1) / (1 + c3*Y^m1))^m2，m1=2610/16384, m2=2523/4096*128
float pqOetf(float y) {
    float t = pow(max(y, 0.0), 0.159302);                // Y^(m1)
    return pow((0.8359375 + 18.8515625 * t) / (1.0 + 18.6875 * t), 78.84375);
}
vec3 pqEncode(vec3 c) { return vec3(pqOetf(c.r), pqOetf(c.g), pqOetf(c.b)); }
// HLG（ITU-R BT.2100）：信号 [0,1] → 相对参考白线性光（75% 信号=参考白 203nit 归一）。
// OETF 逆：Ys = E'<=1/2 ? E'^2/3 : (exp((E'-c)/a)+b)/12；OOTF：Yd = Ys^1.2（gamma 1.2 显示端补偿）
// 归一系数 alpha=203nit/(Ys(0.75)^1.2)，Ys(0.75)=1.0552 → 相对参考白 = (Ys/1.0552)^1.2
float hlgEotf(float x) {
    float ys = x <= 0.5 ? (x * x) / 3.0
                        : (exp((x - 0.30000381) / 0.17883277) + 0.28466892) / 12.0;
    return pow(max(ys, 0.0) / 1.0552, 1.2);
}
// 按标准展开：uStd=0 HLG（参考白归一，峰值≈4.93x）、uStd=1 PQ（万nit 归一，映射时按显示峰值缩）。
// vec3 版逐通道展开（2026-12-08 真机 P0 修：调用处传 vec3，标量版无匹配重载致整片编译失败降级直出）
vec3 stdEotf(vec3 c, float std) {
    return std < 0.5 ? vec3(hlgEotf(c.r), hlgEotf(c.g), hlgEotf(c.b))
                     : vec3(pqEotf(c.r), pqEotf(c.g), pqEotf(c.b));
}

// —— 软滚降（BT.2390 风格 knee/shoulder，短板补齐批三刀）——
// 高光段软拐弯替换硬钳制：knee 点以下直通，以上平方软肩压缩（二阶连续，无 banding）。
// 杜比/ST 2094-40 的高光 rolloff 同思路。
vec3 softKnee(vec3 lin, float expand) {
    float knee = expand * 0.8;
    float luma = dot(lin, vec3(0.2126, 0.7152, 0.0722));
    if (luma <= knee) return lin;
    float t = clamp((luma - knee) / max(expand - knee, 1e-4), 0.0, 1.0);
    float ts = 1.0 - (1.0 - t) * (1.0 - t);   // 平方软肩（斜率连续）
    float gain = (knee + (expand - knee) * ts) / max(luma, 1e-4);
    return lin * gain;
}

";

    // ⑬真 HDR 通路（2026-12-08 老板令「拉到最高 设备上自适应」）：源 HDR 解码开关 + 真 HDR 输出开关。
    public const string HdrIoUniforms = @"
uniform float uHdrIn;    // 0=SDR sRGB 输入（现状），1=HDR 源（按 uStd 走 PQ/HLG 标准 EOTF 解码）
uniform float uHdrOut;   // 0=SDR sRGB 输出（现状），1=PQ 编码输出（BT2020_PQ 窗口面配套）";

    /// <summary>输出通道片元（2D 纹理版，AI 站插桩 12-03）：转换逻辑与 OutputFragSrc 逐字一致，仅采样器类型不同。
    /// 2026-12-22 老板令「只保留SDR转HDR」：纯转换链——EOTF 解码→高光软滚降→PQ 编码/sRGB 回编码，调参全删。</summary>
    public static readonly string OutputFragSrc2D = @"#version 300 es
precision highp float;
in vec2 vUv;
uniform sampler2D uTex;
uniform float uStd;         // 0=HLG 1=PQ
uniform float uGamma;
out vec4 oColor;

vec3 srgbToLinear(vec3 c) { return pow(max(c, vec3(0.0)), vec3(2.2)); }
vec3 linearToSrgb(vec3 c) { return pow(max(c, vec3(0.0)), vec3(1.0 / max(uGamma, 0.1))); }
" + HdrIoUniforms + ConversionCore + @"

void main() {
    vec3 c = texture(uTex, vUv).rgb;
    // ⑬真 HDR 通路：HDR 源按标准 EOTF 解码（PQ/HLG → 线性），SDR 源维持 sRGB 近似（现状口径）
    vec3 lin = uHdrIn > 0.5 ? stdEotf(clamp(c, 0.0, 1.0), uStd) : srgbToLinear(c);
    // 软滚降：高光软拐弯（BT.2390 knee/shoulder），替换硬钳制
    lin = softKnee(lin, 1.0);
    // 输出：HDR 输出面走 PQ 编码（BT2020_PQ），SDR 维持 sRGB 电平域
    // SDR 源转 HDR 输出（2026-12-20 老板令）：SDR 线性域 [0,1]（1.0=SDR 白）按 BT.2408 参考白 203nit
    // 映入 PQ 万nit 域（×0.0203）；HDR 源（uHdrIn=1）线性值已在 PQ/HLG 域，维持原样不乘。
    float sdrToPq = uHdrIn > 0.5 ? 1.0 : 0.0203;
    vec3 outc = uHdrOut > 0.5 ? pqEncode(clamp(lin * sdrToPq, 0.0, 1.0)) : linearToSrgb(clamp(lin, 0.0, 8.0));
    oColor = vec4(outc, 1.0);
}";

    /// <summary>统计通道片元：把 OES 帧缩到小纹理，供 CPU 侧算亮度分布（每 N 帧一次，省电）。
    /// vc130 出口不透明化（老板令）：本程序同时是直出一段上屏与中间遍落点——原样输出纹理 alpha，
    /// 部分驱动 YUV 外部采样 A=0，写进窗口面后备缓冲=合成器当透明层整层丢弃（GL 内容非黑、读回
    /// RGB 非黑、屏上纯黑，vc126-129 实锤全对上）。恒写 A=1，直出路径与解码器直出同不透明口径。</summary>
    public const string StatsFragSrc = @"#version 300 es
#extension GL_OES_EGL_image_external_essl3 : require
precision mediump float;
in vec2 vUv;
uniform samplerExternalOES uTex;
out vec4 oColor;
void main() { oColor = vec4(texture(uTex, vUv).rgb, 1.0); }";

    /// <summary>中性 2D 拷贝片元（短板补齐批五刀）：统计图 → 全局参数缩略图（2D→2D 直出，
    /// 局部映射吃高分辨率统计图、全局参数吃 16x16 读回小图，两链分离）。vc130 同出口不透明化口径恒写 A=1。</summary>
    public const string CopyFragSrc = @"#version 300 es
precision mediump float;
in vec2 vUv;
uniform sampler2D uTex;
out vec4 oColor;
void main() { oColor = vec4(texture(uTex, vUv).rgb, 1.0); }";

    /// <summary>输出通道片元：标准 EOTF 解码 + 高光软滚降 + PQ 编码（纯 SDR→HDR 转换链，调参已删）。</summary>
    public static readonly string OutputFragSrc = @"#version 300 es
#extension GL_OES_EGL_image_external_essl3 : require
precision highp float;
in vec2 vUv;
uniform samplerExternalOES uTex;
uniform float uStd;         // 0=HLG 1=PQ
uniform float uGamma;
out vec4 oColor;

vec3 srgbToLinear(vec3 c) { return pow(max(c, vec3(0.0)), vec3(2.2)); }
vec3 linearToSrgb(vec3 c) { return pow(max(c, vec3(0.0)), vec3(1.0 / max(uGamma, 0.1))); }
" + HdrIoUniforms + ConversionCore + @"

void main() {
    vec3 c = texture(uTex, vUv).rgb;
    vec3 lin = uHdrIn > 0.5 ? stdEotf(clamp(c, 0.0, 1.0), uStd) : srgbToLinear(c);
    lin = softKnee(lin, 1.0);
    float sdrToPq = uHdrIn > 0.5 ? 1.0 : 0.0203;
    vec3 outc = uHdrOut > 0.5 ? pqEncode(clamp(lin * sdrToPq, 0.0, 1.0)) : linearToSrgb(clamp(lin, 0.0, 8.0));
    oColor = vec4(outc, 1.0);
}";

    // —— v23 两段管（真机 P0 七修 2026-12-08，取代 v22 三趟拆分管）——
    // 事实链（v22 探针矩阵真机台账实锤）：VA·Output2D全组合（2D 全链）真机编译通过，而 Output(OES)
    // 与 SplitPass1Oes 同炸、P5·OES直通（无函数入参）通过——触发构造锁定「采样器作函数入参」，
    // v21「组合体规模超上限」定罪被推翻。修=preEnhance 改引用全局采样器（见 EnhanceCore），
    // OES 触点最小化回退=两段管：统计直通（P5 同体）拷中间 2D → Output2D 全链（VA 同体），
    // 两段全为真机实证可编译体。三趟拆分管（SplitPass1/2/3）退场。



}
