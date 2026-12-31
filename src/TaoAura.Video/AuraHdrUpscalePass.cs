using System;
using Android.Opengl;

namespace TaoAura.Video;

/// <summary>
/// L1 GPU 着色器档超分 Pass（方案稿 04 节落点 02，2026-12-21 老板令「严格按照方案重做」）：
/// FSR1 真 EASU（边缘自适应上采样）+ RCAS（锐化）两遍，官方 ffx_fsr1.h（MIT）逐行移植为 GLSL ES。
/// 输入=中间2D 输出纹理（源分辨率），输出=呈现分辨率目标 FBO；挂在 DrawFrameHdrMid 之后、Output2D 之前，
/// 与现有 Pass 同线程、同一 GL 上下文。绑定纪律沿用 vc49 修复后口径：进遍保存绑定、出遍恢复。
/// 失败语义：程序编译失败或 Draw 异常返回 false，调用方回退原链（呈现分辨率直渲），绝不降分辨率出画。
/// </summary>
public sealed class AuraHdrUpscalePass : IDisposable
{
    private int _easuProgram, _rcasProgram;
    private int _easuLocTex, _easuLocCon0, _easuLocCon1, _easuLocCon2, _easuLocCon3, _easuLocSrcSize;
    private int _rcasLocTex, _rcasLocSharp, _rcasLocSrcSize;
    private int _midTex, _midFbo;        // EASU 中间目标（RCAS 输入，呈现分辨率）
    private int _outTex, _outFbo;        // RCAS 输出目标（呈现分辨率，返回给管线作 fxTex）
    private int _midW, _midH, _outW, _outH;
    private readonly int[] _fboQuery = new int[1];
    private readonly int[] _viewportQuery = new int[4];
    private const int GlViewportConst = 0x0BA2; // GL_VIEWPORT（与管线侧同口径常量）

    // —— 超帧超分方案稿重做（2026-12-21 晚老板令「严格按照方案重做 不要用原来的超帧超分旧代码」）——
    // L1=FSR1 式 EASU+RCAS 移植为 GLSL（方案稿 01 节/落点 02）。以下两段为 AMD FidelityFX-FSR 官方
    // ffx_fsr1.h v1.20210629（MIT）逐行移植，算法忠实度以官方源为准（官方源存 runs/fsr1/ffx_fsr1.h）。
    // 与旧删除刀代码零关系：旧链是 Catmull-Rom 负三瓣+旧 RCAS 拼装（真机马赛克定罪），本移植是官方
    // 边缘自适应 12-tap 算法，采样用显式 12 次 texel 中心取样替代 gather4（数学等价，规避驱动 gather
    // 顺序差异=真机花屏防线）。

    /// <summary>L1 超分·EASU 边缘自适应空间上采样（AMD FSR1 官方算法逐行移植，MIT）。
    /// 输入=中间2D（源分辨率），输出=呈现分辨率。uCon0..3=FsrEasuCon 常量（C# 侧按官方公式算）。</summary>
    private const string UpscaleEasuFragSrc = @"#version 300 es
precision highp float;
// AMD FidelityFX SUPER RESOLUTION [FSR 1] EASU — 官方 ffx_fsr1.h v1.20210629 逐行移植（MIT License）
in vec2 vUv;
uniform sampler2D uTex;
uniform vec4 uCon0;
uniform vec4 uCon1;
uniform vec4 uCon2;
uniform vec4 uCon3;
out vec4 oColor;

// 官方近似函数（ffx_a.h 1843-1845 行逐字）：位运算倒数/倒数平方根近似
float APrxLoRcpF1(float a) { return uintBitsToFloat(0x7ef07ebbu - floatBitsToUint(a)); }
float APrxMedRcpF1(float a) { float b = uintBitsToFloat(0x7ef19fffu - floatBitsToUint(a)); return b * (-b * a + 2.0); }
float APrxLoRsqF1(float a) { return uintBitsToFloat(0x5f347d74u - (floatBitsToUint(a) >> 1u)); }

// 官方 FsrEasuTapF（ffx_fsr1.h 239 行起逐行）：单 tap 负瓣滤波累积
void FsrEasuTapF(inout vec3 aC, inout float aW, vec2 off, vec2 dir, vec2 len, float lob, float clp, vec3 c) {
    vec2 v;
    v.x = (off.x * dir.x) + (off.y * dir.y);
    v.y = (off.x * (-dir.y)) + (off.y * dir.x);
    v *= len;
    float d2 = v.x * v.x + v.y * v.y;
    d2 = min(d2, clp);
    float wB = (2.0 / 5.0) * d2 + (-1.0);
    float wA = lob * d2 + (-1.0);
    wB *= wB;
    wA *= wA;
    wB = (25.0 / 16.0) * wB + (-(25.0 / 16.0 - 1.0));
    float w = wB * wA;
    aC += c * w;
    aW += w;
}

// 官方 FsrEasuSetF（ffx_fsr1.h 275 行起逐行）：方向与长度累积
void FsrEasuSetF(inout vec2 dir, inout float len, vec2 pp, bool biS, bool biT, bool biU, bool biV, float lA, float lB, float lC, float lD, float lE) {
    float w = 0.0;
    if (biS) w = (1.0 - pp.x) * (1.0 - pp.y);
    if (biT) w = pp.x * (1.0 - pp.y);
    if (biU) w = (1.0 - pp.x) * pp.y;
    if (biV) w = pp.x * pp.y;
    float dc = lD - lC;
    float cb = lC - lB;
    float lenX = max(abs(dc), abs(cb));
    lenX = APrxLoRcpF1(lenX);
    float dirX = lD - lB;
    dir.x += dirX * w;
    lenX = clamp(abs(dirX) * lenX, 0.0, 1.0);
    lenX *= lenX;
    len += lenX * w;
    float ec = lE - lC;
    float ca = lC - lA;
    float lenY = max(abs(ec), abs(ca));
    lenY = APrxLoRcpF1(lenY);
    float dirY = lE - lA;
    dir.y += dirY * w;
    lenY = clamp(abs(dirY) * lenY, 0.0, 1.0);
    lenY *= lenY;
    len += lenY * w;
}

// texel 中心取样（替代官方 gather4：12 tap 显式取，数学等价，规避驱动 gather 顺序差异）
vec3 FsrTapAt(vec2 texelIdx, vec2 srcTexel) {
    return texture(uTex, (texelIdx + 0.5) * srcTexel).rgb;
}

void main() {
    // 官方 FsrEasuF（ffx_fsr1.h 315 行起逐行），ip=输出像素位（gl_FragCoord 中心）
    vec2 ip = gl_FragCoord.xy;
    vec2 pp = ip * uCon0.xy + uCon0.zw;
    vec2 fp = floor(pp);
    pp -= fp;
    vec2 srcTexel = uCon1.xy; // 1/源宽高（官方 con1[0..1]）
    // 12-tap 核采样位（与官方 gather4 物理位置逐位对齐，ffx_fsr1.h 315 行 p0..p3 推导）：
    // f 在 fp；b/c 在 f 上方一行（纹理 y 负向）、i..l 在 f 下方一行、n/o 在下二行——
    // 与官方 tap 偏移（b=(0,-1) 等）同帧一致，采样位=偏移位，零坐标歧义
    vec3 bC = FsrTapAt(fp + vec2(0.0, -1.0), srcTexel);
    vec3 cC = FsrTapAt(fp + vec2(1.0, -1.0), srcTexel);
    vec3 eC = FsrTapAt(fp + vec2(-1.0, 0.0), srcTexel);
    vec3 fC = FsrTapAt(fp + vec2(0.0, 0.0), srcTexel);
    vec3 gC = FsrTapAt(fp + vec2(1.0, 0.0), srcTexel);
    vec3 hC = FsrTapAt(fp + vec2(2.0, 0.0), srcTexel);
    vec3 iC = FsrTapAt(fp + vec2(-1.0, 1.0), srcTexel);
    vec3 jC = FsrTapAt(fp + vec2(0.0, 1.0), srcTexel);
    vec3 kC = FsrTapAt(fp + vec2(1.0, 1.0), srcTexel);
    vec3 lC = FsrTapAt(fp + vec2(2.0, 1.0), srcTexel);
    vec3 nC = FsrTapAt(fp + vec2(0.0, 2.0), srcTexel);
    vec3 oC = FsrTapAt(fp + vec2(1.0, 2.0), srcTexel);
    // 官方简化亮度（luma×2，两条 MAD）
    float bL = bC.b * 0.5 + (bC.r * 0.5 + bC.g);
    float cL = cC.b * 0.5 + (cC.r * 0.5 + cC.g);
    float iL = iC.b * 0.5 + (iC.r * 0.5 + iC.g);
    float jL = jC.b * 0.5 + (jC.r * 0.5 + jC.g);
    float fL = fC.b * 0.5 + (fC.r * 0.5 + fC.g);
    float eL = eC.b * 0.5 + (eC.r * 0.5 + eC.g);
    float kL = kC.b * 0.5 + (kC.r * 0.5 + kC.g);
    float lL = lC.b * 0.5 + (lC.r * 0.5 + lC.g);
    float hL = hC.b * 0.5 + (hC.r * 0.5 + hC.g);
    float gL = gC.b * 0.5 + (gC.r * 0.5 + gC.g);
    float oL = oC.b * 0.5 + (oC.r * 0.5 + oC.g);
    float nL = nC.b * 0.5 + (nC.r * 0.5 + nC.g);
    // 官方方向/长度累积（四组双线性权重）
    vec2 dir = vec2(0.0);
    float len = 0.0;
    FsrEasuSetF(dir, len, pp, true, false, false, false, bL, eL, fL, gL, jL);
    FsrEasuSetF(dir, len, pp, false, true, false, false, cL, fL, gL, hL, kL);
    FsrEasuSetF(dir, len, pp, false, false, true, false, fL, iL, jL, kL, nL);
    FsrEasuSetF(dir, len, pp, false, false, false, true, gL, jL, kL, lL, oL);
    // 官方归一化与近零清理
    vec2 dir2 = dir * dir;
    float dirR = dir2.x + dir2.y;
    bool zro = dirR < (1.0 / 32768.0);
    dirR = APrxLoRsqF1(dirR);
    dirR = zro ? 1.0 : dirR;
    dir.x = zro ? 1.0 : dir.x;
    dir *= dirR;
    // 官方核形变：{0..2}→{0..1}、平方整形、对角拉伸、负瓣窗
    len = len * 0.5;
    len *= len;
    float stretch = (dir.x * dir.x + dir.y * dir.y) * APrxLoRcpF1(max(abs(dir.x), abs(dir.y)));
    vec2 len2 = vec2(1.0 + (stretch - 1.0) * len, 1.0 + (-0.5) * len);
    float lob = 0.5 + ((1.0 / 4.0 - 0.04) - 0.5) * len;
    float clp = APrxLoRcpF1(lob);
    // 官方 4 近邻 min/max 包络（防过冲=防振铃/马赛克的关键收口）
    vec3 min4 = min(min(fC, gC), min(jC, kC));
    vec3 max4 = max(max(fC, gC), max(jC, kC));
    // 官方 12-tap 累积（tap 位=核图位）
    vec3 aC = vec3(0.0);
    float aW = 0.0;
    FsrEasuTapF(aC, aW, vec2(0.0, -1.0) - pp, dir, len2, lob, clp, bC);
    FsrEasuTapF(aC, aW, vec2(1.0, -1.0) - pp, dir, len2, lob, clp, cC);
    FsrEasuTapF(aC, aW, vec2(-1.0, 1.0) - pp, dir, len2, lob, clp, iC);
    FsrEasuTapF(aC, aW, vec2(0.0, 1.0) - pp, dir, len2, lob, clp, jC);
    FsrEasuTapF(aC, aW, vec2(0.0, 0.0) - pp, dir, len2, lob, clp, fC);
    FsrEasuTapF(aC, aW, vec2(-1.0, 0.0) - pp, dir, len2, lob, clp, eC);
    FsrEasuTapF(aC, aW, vec2(1.0, 1.0) - pp, dir, len2, lob, clp, kC);
    FsrEasuTapF(aC, aW, vec2(2.0, 1.0) - pp, dir, len2, lob, clp, lC);
    FsrEasuTapF(aC, aW, vec2(2.0, 0.0) - pp, dir, len2, lob, clp, hC);
    FsrEasuTapF(aC, aW, vec2(1.0, 0.0) - pp, dir, len2, lob, clp, gC);
    FsrEasuTapF(aC, aW, vec2(1.0, 2.0) - pp, dir, len2, lob, clp, oC);
    FsrEasuTapF(aC, aW, vec2(0.0, 2.0) - pp, dir, len2, lob, clp, nC);
    // 官方归一化+去振铃（min/max 包络钳制）
    vec3 pix = min(max4, max(min4, aC * (1.0 / aW)));
    oColor = vec4(pix, 1.0);
}";

    /// <summary>L1 超分·RCAS 锐化（AMD FSR1 官方算法逐行移植，MIT）。输入=EASU 输出（呈现分辨率），
    /// 就地锐化。uSharpness=stops（0=最锐，N=减半 N 次；低码率源按方案稿风险②分档降锐）。</summary>
    private const string UpscaleRcasFragSrc = @"#version 300 es
precision highp float;
// AMD FidelityFX SUPER RESOLUTION [FSR 1] RCAS — 官方 ffx_fsr1.h 684 行起逐行移植（MIT License）
in vec2 vUv;
uniform sampler2D uTex;
uniform float uSharpness;   // stops：0=最锐，N>0=锐度减半 N 次（官方 FsrRcasCon 的 exp2(-sharpness)）
uniform vec2 uSrcSize;      // 输入纹理尺寸（EASU 输出=呈现分辨率）
out vec4 oColor;

// 官方 FSR_RCAS_LIMIT（ffx_fsr1.h 660 行）：锐化自然度上限
const float FSR_RCAS_LIMIT = 0.25 - (1.0 / 16.0);
// 官方 APrxMedRcpF1（ffx_a.h 1844 行逐字）
float APrxMedRcpF1(float a) { float b = uintBitsToFloat(0x7ef19fffu - floatBitsToUint(a)); return b * (-b * a + 2.0); }

vec3 RcasLoadAt(vec2 px) {
    return texture(uTex, (px + 0.5) / uSrcSize).rgb;
}

void main() {
    vec2 sp = floor(gl_FragCoord.xy);
    // 官方 3x3 邻域（算法最少邻域）：b 上、d 左、e 中、f 右、h 下
    vec3 bC = RcasLoadAt(sp + vec2(0.0, -1.0));
    vec3 dC = RcasLoadAt(sp + vec2(-1.0, 0.0));
    vec3 eC = RcasLoadAt(sp);
    vec3 fC = RcasLoadAt(sp + vec2(1.0, 0.0));
    vec3 hC = RcasLoadAt(sp + vec2(0.0, 1.0));
    // 官方 luma×2
    float bL = bC.b * 0.5 + (bC.r * 0.5 + bC.g);
    float dL = dC.b * 0.5 + (dC.r * 0.5 + dC.g);
    float eL = eC.b * 0.5 + (eC.r * 0.5 + eC.g);
    float fL = fC.b * 0.5 + (fC.r * 0.5 + fC.g);
    float hL = hC.b * 0.5 + (hC.r * 0.5 + hC.g);
    // 官方噪声检测
    float nz = 0.25 * bL + 0.25 * dL + 0.25 * fL + 0.25 * hL - eL;
    nz = clamp(abs(nz) * APrxMedRcpF1(max(max(bL, dL), max(eL, max(fL, hL))) - min(min(bL, dL), min(eL, min(fL, hL)))), 0.0, 1.0);
    nz = (-0.5) * nz + 1.0;
    // 官方环 min/max
    float mn4R = min(min(bC.r, dC.r), min(fC.r, hC.r));
    float mn4G = min(min(bC.g, dC.g), min(fC.g, hC.g));
    float mn4B = min(min(bC.b, dC.b), min(fC.b, hC.b));
    float mx4R = max(max(bC.r, dC.r), max(fC.r, hC.r));
    float mx4G = max(max(bC.g, dC.g), max(fC.g, hC.g));
    float mx4B = max(max(bC.b, dC.b), max(fC.b, hC.b));
    // 官方限位器常量
    vec2 peakC = vec2(1.0, -4.0);
    // 官方 hitMin/hitMax 限位（高精度 RCP）
    float hitMinR = min(mn4R, eC.r) * (1.0 / (4.0 * mx4R));
    float hitMinG = min(mn4G, eC.g) * (1.0 / (4.0 * mx4G));
    float hitMinB = min(mn4B, eC.b) * (1.0 / (4.0 * mx4B));
    float hitMaxR = (peakC.x - max(mx4R, eC.r)) * (1.0 / (4.0 * mn4R + peakC.y));
    float hitMaxG = (peakC.x - max(mx4G, eC.g)) * (1.0 / (4.0 * mn4G + peakC.y));
    float hitMaxB = (peakC.x - max(mx4B, eC.b)) * (1.0 / (4.0 * mn4B + peakC.y));
    float lobeR = max(-hitMinR, hitMaxR);
    float lobeG = max(-hitMinG, hitMaxG);
    float lobeB = max(-hitMinB, hitMaxB);
    float lobe = max(-FSR_RCAS_LIMIT, min(max(lobeR, max(lobeG, lobeB)), 0.0)) * exp2(-uSharpness);
    // 官方收口（中精度 RCP 防色调突变）
    float rcpL = APrxMedRcpF1(4.0 * lobe + 1.0);
    float pixR = (lobe * bC.r + lobe * dC.r + lobe * hC.r + lobe * fC.r + eC.r) * rcpL;
    float pixG = (lobe * bC.g + lobe * dC.g + lobe * hC.g + lobe * fC.g + eC.g) * rcpL;
    float pixB = (lobe * bC.b + lobe * dC.b + lobe * hC.b + lobe * fC.b + eC.b) * rcpL;
    oColor = vec4(pixR, pixG, pixB, 1.0);
}";

    /// <summary>两遍程序是否都在班（编译失败=恒 false，调用方走原链）。</summary>
    public bool Ready => _easuProgram != 0 && _rcasProgram != 0;

    /// <summary>RCAS 锐度按源码率分档（方案稿 11 节风险②：低码率源锐化偏「干」，锐度须分档）。
    /// stops 越大越柔：0=最锐。低码率压缩块多，锐化会勾块边（真机 1.9M 源实锤），收敛力度加大。</summary>
    public static float SharpnessStops(float? sourceBitrateMbps)
    {
        if (sourceBitrateMbps is < 1.5f) return 1.7f;  // 极低码率：重收敛
        if (sourceBitrateMbps is < 3.5f) return 1.0f;  // 低码率：中收敛
        return 0.2f;                                    // 中高码率：轻锐
    }

    /// <summary>编译两遍程序（渲染线程，surface 就绪后调一次；失败置 Ready=false 不再重试本会话）。</summary>
    public void EnsurePrograms()
    {
        if (Ready) return;
        if (_easuProgram == 0)
        {
            _easuProgram = BuildProgram("EASU", UpscaleEasuFragSrc, out _easuLocTex);
            if (_easuProgram == 0) return;
            _easuLocCon0 = GLES20.GlGetUniformLocation(_easuProgram, "uCon0");
            _easuLocCon1 = GLES20.GlGetUniformLocation(_easuProgram, "uCon1");
            _easuLocCon2 = GLES20.GlGetUniformLocation(_easuProgram, "uCon2");
            _easuLocCon3 = GLES20.GlGetUniformLocation(_easuProgram, "uCon3");
            _easuLocSrcSize = GLES20.GlGetUniformLocation(_easuProgram, "uSrcSize");
        }
        if (_rcasProgram == 0)
        {
            _rcasProgram = BuildProgram("RCAS", UpscaleRcasFragSrc, out _rcasLocTex);
            if (_rcasProgram == 0) { DisposePrograms(); return; }
            _rcasLocSharp = GLES20.GlGetUniformLocation(_rcasProgram, "uSharpness");
            _rcasLocSrcSize = GLES20.GlGetUniformLocation(_rcasProgram, "uSrcSize");
        }
    }

    /// <summary>呈现分辨率变化时重建中间/输出目标（幂等；首调即建）。</summary>
    public void Resize(int w, int h)
    {
        if (_midFbo != 0 && _midW == w && _midH == h && _outFbo != 0 && _outW == w && _outH == h) return;
        DestroyTargets();
        (_midTex, _midFbo) = CreateRgba8Target(w, h);
        (_outTex, _outFbo) = CreateRgba8Target(w, h);
        _midW = w; _midH = h; _outW = w; _outH = h;
    }

    /// <summary>
    /// 两遍出画：EASU 源分辨率→呈现分辨率，RCAS 锐化写入内部呈现分辨率纹理并返回其纹理 id。
    /// 返回 0=本帧回退原链（调用方重出呈现分辨率中间2D，绝不降分辨率出画）。
    /// drawQuad=管线画四边形委托（顶点/属性纪律归管线）。
    /// </summary>
    public int Draw(int inTex, int srcW, int srcH, int dstW, int dstH,
                    float sharpnessStops, Action drawQuad)
    {
        if (!Ready || _midFbo == 0 || _outFbo == 0 || srcW <= 0 || srcH <= 0 || dstW <= 0 || dstH <= 0) return 0;
        // 视口保存（vc115 尺寸病根封堵）：两遍把视口改成超分出口尺寸，画完必须还原调用方视口——
        // 否则最终 Output2D 吃残留视口，出口≠窗口时画面被裁切放大（横输入实锤）。
        // 声明在 try 外：异常沿同样要还原，不带病视口出画。
        GLES20.GlGetIntegerv(GlViewportConst, _viewportQuery, 0);
        int savedVpX = _viewportQuery[0], savedVpY = _viewportQuery[1];
        int savedVpW = _viewportQuery[2], savedVpH = _viewportQuery[3];
        try
        {
            GLES20.GlGetIntegerv(GLES20.GlFramebufferBinding, _fboQuery, 0);
            int savedFbo = _fboQuery[0];

            // 第一遍 EASU：源 → 呈现分辨率（中间目标）
            float sx = (float)srcW / dstW, sy = (float)srcH / dstH;
            GLES20.GlBindFramebuffer(GLES20.GlFramebuffer, _midFbo);
            GLES20.GlViewport(0, 0, dstW, dstH);
            GLES20.GlUseProgram(_easuProgram);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GLES20.GlTexture2d, inTex);
            GLES20.GlUniform1i(_easuLocTex, 0);
            // FsrEasuCon 官方常量公式（ffx_fsr1.h 156 行起）
            GLES20.GlUniform4f(_easuLocCon0, sx, sy, 0.5f * sx - 0.5f, 0.5f * sy - 0.5f);
            float ix = 1f / srcW, iy = 1f / srcH;
            GLES20.GlUniform4f(_easuLocCon1, ix, iy, ix, -iy);
            GLES20.GlUniform4f(_easuLocCon2, -ix, 2f * iy, ix, 2f * iy);
            GLES20.GlUniform4f(_easuLocCon3, 0f, 4f * iy, 0f, 0f);
            GLES20.GlUniform2f(_easuLocSrcSize, srcW, srcH);
            drawQuad();

            // 第二遍 RCAS：锐化 → 内部呈现分辨率纹理（exp2(-stops) 在着色器内按官方 FsrRcasCon 口径）
            GLES20.GlBindFramebuffer(GLES20.GlFramebuffer, _outFbo);
            GLES20.GlViewport(0, 0, dstW, dstH);
            GLES20.GlUseProgram(_rcasProgram);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _midTex);
            GLES20.GlUniform1i(_rcasLocTex, 0);
            GLES20.GlUniform1f(_rcasLocSharp, sharpnessStops);
            GLES20.GlUniform2f(_rcasLocSrcSize, dstW, dstH);
            drawQuad();

            GLES20.GlBindFramebuffer(GLES20.GlFramebuffer, savedFbo);
            GLES20.GlViewport(savedVpX, savedVpY, savedVpW, savedVpH); // 还原调用方视口（尺寸病根封堵）
            return _outTex;
        }
        catch (Exception)
        {
            GLES20.GlViewport(savedVpX, savedVpY, savedVpW, savedVpH); // 异常沿同样还原，不带病视口出画
            return 0; // 任何异常=本帧回退原链，绝不带病出画
        }
    }

    /// <summary>独立程序构建（2D 采样器简体版；编译/链接失败返回 0 不抛——Pass 失败=回退原链）。</summary>
    private static int BuildProgram(string name, string fsrc, out int locTex)
    {
        locTex = 0;
        try
        {
            int vs = GLES20.GlCreateShader(GLES20.GlVertexShader);
            GLES20.GlShaderSource(vs, AuraShaders.VertexSrc);
            GLES20.GlCompileShader(vs);
            int fs = GLES20.GlCreateShader(GLES20.GlFragmentShader);
            GLES20.GlShaderSource(fs, fsrc);
            GLES20.GlCompileShader(fs);
            int prog = GLES20.GlCreateProgram();
            GLES20.GlAttachShader(prog, vs);
            GLES20.GlAttachShader(prog, fs);
            GLES20.GlLinkProgram(prog);
            int[] ok = new int[1];
            GLES20.GlGetProgramiv(prog, GLES20.GlLinkStatus, ok, 0);
            GLES20.GlDeleteShader(vs);
            GLES20.GlDeleteShader(fs);
            if (ok[0] == 0)
            {
                var log = GLES20.GlGetProgramInfoLog(prog);
                GLES20.GlDeleteProgram(prog);
                AuraLog.Sink?.Invoke($"[Aura] 超分Pass[{name}] 编译失败（回退原链）：{log}");
                return 0;
            }
            locTex = GLES20.GlGetUniformLocation(prog, "uTex");
            return prog;
        }
        catch (Exception ex)
        {
            AuraLog.Sink?.Invoke($"[Aura] 超分Pass[{name}] 构建异常（回退原链）：{ex.Message}");
            return 0;
        }
    }

    private static (int tex, int fbo) CreateRgba8Target(int w, int h)
    {
        int[] t = new int[1], f = new int[1];
        GLES20.GlGenTextures(1, t, 0);
        GLES20.GlGenFramebuffers(1, f, 0);
        GLES20.GlBindTexture(GLES20.GlTexture2d, t[0]);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlLinear);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlLinear);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapS, GLES20.GlClampToEdge);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapT, GLES20.GlClampToEdge);
        GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, w, h, 0, GLES20.GlRgba, GLES20.GlUnsignedByte, null);
        GLES20.GlBindFramebuffer(GLES20.GlFramebuffer, f[0]);
        GLES20.GlFramebufferTexture2D(GLES20.GlFramebuffer, GLES20.GlColorAttachment0, GLES20.GlTexture2d, t[0], 0);
        GLES20.GlBindFramebuffer(GLES20.GlFramebuffer, 0);
        return (t[0], f[0]);
    }

    private void DisposePrograms()
    {
        if (_easuProgram != 0) { GLES20.GlDeleteProgram(_easuProgram); _easuProgram = 0; }
        if (_rcasProgram != 0) { GLES20.GlDeleteProgram(_rcasProgram); _rcasProgram = 0; }
    }

    private void DestroyTargets()
    {
        if (_midTex != 0) { GLES20.GlDeleteTextures(1, new[] { _midTex }, 0); _midTex = 0; }
        if (_midFbo != 0) { GLES20.GlDeleteFramebuffers(1, new[] { _midFbo }, 0); _midFbo = 0; }
        if (_outTex != 0) { GLES20.GlDeleteTextures(1, new[] { _outTex }, 0); _outTex = 0; }
        if (_outFbo != 0) { GLES20.GlDeleteFramebuffers(1, new[] { _outFbo }, 0); _outFbo = 0; }
    }

    public void Dispose()
    {
        DisposePrograms();
        DestroyTargets();
    }
}
