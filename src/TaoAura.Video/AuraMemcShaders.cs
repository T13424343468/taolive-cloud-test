namespace TaoAura.Video;

/// <summary>
/// GPU MEMC 腿着色器源（纯逻辑零平台依赖，双目标均编译）：
/// 单独成文件供着色器编译闸（AuraShaderCompileTests，net10.0 半边）直接引用，
/// GLES 挂点（AuraMemcPass）仅在 android 目标编译。
/// 根治批（2026-12-30 老板令「三个问题全部根治 不再有其它问题 更不要兼容性问题」）：
/// 全链回 50V8G 真机验证过的 r32f-only 格式族（0帧/闪黑病根=vc100 引入未验证 RGBA16F 族，
/// 本机前科 r8 imageStore 不认/rg32f 布局限定符不认，r32f 唯一验证可编译可写）——
/// ①MV/SAD 回三张 R32F 分图（NEAREST 采样），②金字塔回 R32F 计算派发（vc85 口径），
/// ③vc107 移植（老板令「以 vc87 供体为基、当前为底逐段合并」）：合成与核验链回供体 Warp 路径
/// （WarpFragSrc/ReliabilitySrc/AccountFragSrc/BlockDiffFragSrc/FixFragSrc 五源搬回），
/// 有罪推论 WarpPresentFragSrc 整体退役；ME 估计腿保留当前版（vc89 半像素精化+vc90 提速刀），
/// Warp 采 L1 精化层 MV（uGridSize=L1 网格、uMvScale=降档档位×2，与被删 present 同参）。
/// </summary>
internal static class AuraMemcShaders
{
    // —— 着色器源（GLSL ES 3.1 计算 / 3.0 片段；配方参照见 AuraMemcPass 类头）——

    /// <summary>亮度提取+对半下采样：RGBA8 捕获 → R32F 亮度半分辨率（Rec.709 系数，2×2 盒滤波）。
    /// 工作组 8×8=64 线程：真机实锤（2026-12-26 50V8G）部分电视 GPU 的
    /// GL_MAX_COMPUTE_WORK_GROUP_INVOCATIONS 不足 256，16×16 链接期被拒整链关闭。
    /// 根治批：回 vc85 真机验证版（r32f imageStore 唯一验证可写格式）。</summary>
    public const string LumaDownSrc = @"#version 310 es
precision highp float;
layout(local_size_x=8, local_size_y=8) in;
layout(binding=0) uniform highp sampler2D uSrc;
layout(binding=1, r32f) writeonly uniform highp image2D uDst;
uniform vec2 uDstSize;
void main() {
  ivec2 p = ivec2(gl_GlobalInvocationID.xy);
  if (p.x >= int(uDstSize.x) || p.y >= int(uDstSize.y)) return;
  vec2 srcSize = uDstSize * 2.0;
  float acc = 0.0;
  for (int dy = 0; dy < 2; dy++)
  for (int dx = 0; dx < 2; dx++) {
    vec2 uv = (vec2(p) * 2.0 + vec2(dx, dy) + 0.5) / srcSize;
    vec3 c = textureLod(uSrc, uv, 0.0).rgb;
    acc += dot(c, vec3(0.2126, 0.7152, 0.0722));
  }
  imageStore(uDst, p, vec4(acc * 0.25, 0.0, 0.0, 1.0));
}";

    /// <summary>R32F 对半下采样（金字塔 L1/L2，2×2 盒滤波）。工作组 8×8 同 LumaDown 真机口径。
    /// 根治批：回 vc85 真机验证版。</summary>
    public const string HalfDownSrc = @"#version 310 es
precision highp float;
layout(local_size_x=8, local_size_y=8) in;
layout(binding=0) uniform highp sampler2D uSrc;
layout(binding=1, r32f) writeonly uniform highp image2D uDst;
uniform vec2 uDstSize;
void main() {
  ivec2 p = ivec2(gl_GlobalInvocationID.xy);
  if (p.x >= int(uDstSize.x) || p.y >= int(uDstSize.y)) return;
  ivec2 s = ivec2(uDstSize) * 2;
  float acc = 0.0;
  for (int dy = 0; dy < 2; dy++)
  for (int dx = 0; dx < 2; dx++) {
    ivec2 q = clamp(p * 2 + ivec2(dx, dy), ivec2(0), s - 1);
    acc += texelFetch(uSrc, q, 0).r;
  }
  imageStore(uDst, p, vec4(acc * 0.25, 0.0, 0.0, 1.0));
}";

    /// <summary>分层块匹配：16×16 块 8 像素间距，候选按 64 线程分片（每线程串行算约 5 个候选 SAD，
    /// 8×8 亚采样 64 点/候选），共享内存树归约取最优；粗层 MV ×2 作预测子（av-denoise 金字塔口径）。
    /// vc90 刀二：SAD 部分和早停——部分和已超当前最优即弃算（SAD 逐项非负，终值不可能反超，结果逐比特不变）。
    /// vc90 刀四：粗层两段剪枝——uPrune=1（L2）时全候选先 16 点（步 4）粗筛，前 12 名上全精度 64 点终审，
    /// 终审口径与全量搜索一致；粗层本为出预测子，vc76 砍半径同路数精度损失极小。
    /// 根治批：MV/SAD 回三张 R32F 分图（真机实锤 50V8G 驱动 r32f 唯一验证可写格式），
    /// 预测子回 uPredX/uPredY 双图（vc85 真机口径）。
    /// SAD 口径：64 采样归一亮度（r32f 采样 0-1）绝对差之和 ∈ [0,64]，present 端 /64 归一。</summary>
    public const string BlockMatchSrc = @"#version 310 es
precision highp float;
layout(local_size_x=8, local_size_y=8) in;
layout(binding=0) uniform highp sampler2D uPrev;
layout(binding=1) uniform highp sampler2D uCur;
layout(binding=2) uniform highp sampler2D uPredX;  // 上层预测子 X（R32F 分图，vc85 真机口径）
layout(binding=3) uniform highp sampler2D uPredY;  // 上层预测子 Y
layout(binding=4, r32f) writeonly uniform highp image2D uMvX;
layout(binding=5, r32f) writeonly uniform highp image2D uMvY;
layout(binding=6, r32f) writeonly uniform highp image2D uSad;
uniform vec2 uGridSize;
uniform int uRadius;
uniform int uPrune;
uniform float uPredScale;
shared float sBest[64];
shared ivec2 sBestMv[64];
shared float sCoarse[81];
shared int sSel[12];
void main() {
  ivec2 gid = ivec2(gl_GlobalInvocationID.xy);
  ivec2 gsz = ivec2(uGridSize);
  // vc70 修：越界线程不得在 barrier 前 return（网格非 8 倍数时屏障分歧=规范违例，
  // 部分驱动挂死/脏账）——全线程守恒等屏障，越界账置 +∞ 永不胜出，落账加界守卫。
  bool inb = gid.x < gsz.x && gid.y < gsz.y;
  ivec2 base = gid * 8;
  ivec2 dim = textureSize(uPrev, 0);
  ivec2 pred = ivec2(0, 0);
  if (uPredScale > 0.0 && inb) {
    ivec2 pgsz = ivec2(textureSize(uPredX, 0)) - 1;
    ivec2 pc = clamp(gid / 2, ivec2(0), pgsz);
    pred = ivec2(vec2(texelFetch(uPredX, pc, 0).r, texelFetch(uPredY, pc, 0).r) * uPredScale);
  }
  int tid = int(gl_LocalInvocationIndex);
  float bestSad = 3.4e38;
  ivec2 bestMv = pred;
  int span = 2 * uRadius + 1;
  int nCand = span * span;
  bool prune = uPrune == 1 && nCand <= 81; // 刀四只上粗层（L2 半径 4=81 候选）
  if (inb) {
    if (prune) {
      // 刀四一段：全候选 16 点（步 4）粗筛，粗 SAD 只作排名
      for (int cand = tid; cand < nCand; cand += 64) {
        ivec2 mv = pred + ivec2(cand % span - uRadius, cand / span - uRadius);
        float sad = 0.0;
        for (int y = 0; y < 16; y += 4)
        for (int x = 0; x < 16; x += 4) {
          ivec2 q = clamp(base + ivec2(x, y), ivec2(0), dim - 1);
          ivec2 r = clamp(q + mv, ivec2(0), dim - 1);
          sad += abs(texelFetch(uPrev, q, 0).r - texelFetch(uCur, r, 0).r);
        }
        sCoarse[cand] = sad;
      }
    } else {
      // 全量搜索（L1）＋刀二早停
      for (int cand = tid; cand < nCand; cand += 64) {
        ivec2 mv = pred + ivec2(cand % span - uRadius, cand / span - uRadius);
        float sad = 0.0;
        for (int y = 0; y < 16 && sad < bestSad; y += 2)
        for (int x = 0; x < 16; x += 2) {
          ivec2 q = clamp(base + ivec2(x, y), ivec2(0), dim - 1);
          ivec2 r = clamp(q + mv, ivec2(0), dim - 1);
          sad += abs(texelFetch(uPrev, q, 0).r - texelFetch(uCur, r, 0).r);
          if (sad >= bestSad) break; // 刀二：部分和已超最优，弃算（结果不变）
        }
        if (sad < bestSad) { bestSad = sad; bestMv = mv; }
      }
    }
  }
  if (prune) {
    memoryBarrierShared();
    barrier();
    if (inb && tid < 12) {
      // 刀四二段：前 12 名选拔（逐秩扫最小值，严格大于前一秩=自动去重）
      float prevMin = -1.0;
      sSel[tid] = -1;
      for (int r2 = 0; r2 <= tid; r2++) {
        float m = 3.4e38; int mi = -1;
        for (int i = 0; i < nCand; i++)
          if (sCoarse[i] > prevMin && sCoarse[i] < m) { m = sCoarse[i]; mi = i; }
        prevMin = m;
        if (r2 == tid) sSel[tid] = mi;
      }
    }
    memoryBarrierShared();
    barrier();
    if (inb && tid < 12 && sSel[tid] >= 0) {
      // 刀四三段：入选候选全精度 64 点终审（口径与全量一致）＋刀二早停
      int cand = sSel[tid];
      ivec2 mv = pred + ivec2(cand % span - uRadius, cand / span - uRadius);
      float sad = 0.0;
      for (int y = 0; y < 16 && sad < bestSad; y += 2)
      for (int x = 0; x < 16; x += 2) {
        ivec2 q = clamp(base + ivec2(x, y), ivec2(0), dim - 1);
        ivec2 r = clamp(q + mv, ivec2(0), dim - 1);
        sad += abs(texelFetch(uPrev, q, 0).r - texelFetch(uCur, r, 0).r);
        if (sad >= bestSad) break;
      }
      if (sad < bestSad) { bestSad = sad; bestMv = mv; }
    }
  }
  sBest[tid] = bestSad;
  sBestMv[tid] = bestMv;
  memoryBarrierShared();
  barrier();
  for (int stride = 32; stride > 0; stride >>= 1) {
    if (tid < stride && sBest[tid + stride] < sBest[tid]) {
      sBest[tid] = sBest[tid + stride];
      sBestMv[tid] = sBestMv[tid + stride];
    }
    barrier();
  }
  if (tid == 0 && inb) {
    imageStore(uMvX, gid, vec4(float(sBestMv[0].x), 0.0, 0.0, 1.0));
    imageStore(uMvY, gid, vec4(float(sBestMv[0].y), 0.0, 0.0, 1.0));
    imageStore(uSad, gid, vec4(sBest[0], 0.0, 0.0, 1.0));
  }
}";

    /// <summary>矢量中值平滑（vc84，ANVIL med_gauss 配方移植）：3×3 邻域逐分量中值替代均值收缩——
    /// 锁错离群 MV（残影来源①）被中值直接剔除，均值会被坏块带偏（ANVIL 消融：中值+高斯比均值平滑
    /// +1.28dB，大运动段 +1.70dB）；块边界的高斯平滑角色由 present 端 mvAt 手工双线性插值承担
    /// （ANVIL 链=中值+高斯+双线性上采样，其消融证实双线性上采样是平滑链一环，等效 σ≈8 全分辨率）。
    /// 根治批：R32F 分图进出（vc85 真机口径），中心块 SAD 随第三图透传（精化跳判据与 present sad01 消费者）。</summary>
    public const string MedianSmoothSrc = @"#version 310 es
precision highp float;
layout(local_size_x=8, local_size_y=8) in;
layout(binding=0) uniform highp sampler2D uMvInX;
layout(binding=1) uniform highp sampler2D uMvInY;
layout(binding=2) uniform highp sampler2D uSadIn;
layout(binding=3, r32f) writeonly uniform highp image2D uMvOutX;
layout(binding=4, r32f) writeonly uniform highp image2D uMvOutY;
layout(binding=5, r32f) writeonly uniform highp image2D uSadOut;
uniform vec2 uGridSize;
void main() {
  ivec2 gid = ivec2(gl_GlobalInvocationID.xy);
  ivec2 gsz = ivec2(uGridSize);
  if (gid.x >= gsz.x || gid.y >= gsz.y) return;
  float xs[9];
  float ys[9];
  int n = 0;
  float sadC = texelFetch(uSadIn, gid, 0).r;   // 中心块 SAD 随平滑 MV 透传（精化跳判据与 present sad01 都读它，断链=全零账）
  for (int dy = -1; dy <= 1; dy++)
  for (int dx = -1; dx <= 1; dx++) {
    ivec2 q = clamp(gid + ivec2(dx, dy), ivec2(0), gsz - 1);
    xs[n] = texelFetch(uMvInX, q, 0).r;
    ys[n] = texelFetch(uMvInY, q, 0).r;
    n++;
  }
  for (int i = 1; i < 9; i++) {   // 插入排序升序，中值=第 4 位
    float kx = xs[i]; float ky = ys[i];
    int j = i - 1;
    while (j >= 0 && xs[j] > kx) { xs[j + 1] = xs[j]; j--; }
    xs[j + 1] = kx;
    j = i - 1;
    while (j >= 0 && ys[j] > ky) { ys[j + 1] = ys[j]; j--; }
    ys[j + 1] = ky;
  }
  imageStore(uMvOutX, gid, vec4(xs[4], 0.0, 0.0, 1.0));
  imageStore(uMvOutY, gid, vec4(ys[4], 0.0, 0.0, 1.0));
  imageStore(uSadOut, gid, vec4(sadC, 0.0, 0.0, 1.0));
}";

    /// <summary>L1 半像素精化（vc89 质量刀，老板令「尽可能提升质量，闸只做最后兜底」）：整像素块匹配的 MV 量化
    /// =1 网格像素，量化误差直进合成帧=慢速/斜向运动残影抖动。
    /// 中值平滑后按 ±0.5 网格像素九候选（原位+8 邻域，全向不偏）重排 SAD，双线性亮度采样取最优——矢量精度翻倍。
    /// 原位兜底=永不劣于平滑输出。SAD 口径与 BlockMatch 一致（16×16 步 2，整数位置双线性=精确 texel，账自洽）。
    /// vc90 刀三：近静止块跳精化——匹配 SAD 低于阈（均值小于 1/255）=块内容两帧几乎不变，精化改变不了结局，
    /// 平滑 MV 原位直出，结局与「精化后原位胜出」完全一致，质量口径不破。
    /// vc90 刀二：SAD 部分和早停（结果逐比特不变）。vc90 无损特化：半像素偏移 f∈{0,0.5} 精确，
    /// 整轴 f=0 时 4 取 2、双整轴原位直取 texel——mix 零权重项本就精确丢弃，逐比特一致省 22% 取数。
    /// 根治批：R32F 分图进出（vc85 真机口径）。</summary>
    public const string HalfPelRefineSrc = @"#version 310 es
precision highp float;
layout(local_size_x=8, local_size_y=8) in;
layout(binding=0) uniform highp sampler2D uPrev;
layout(binding=1) uniform highp sampler2D uCur;
layout(binding=2) uniform highp sampler2D uMvInX;
layout(binding=3) uniform highp sampler2D uMvInY;
layout(binding=4) uniform highp sampler2D uSadIn;
layout(binding=5, r32f) writeonly uniform highp image2D uMvOutX;
layout(binding=6, r32f) writeonly uniform highp image2D uMvOutY;
layout(binding=7, r32f) writeonly uniform highp image2D uSadOut;
uniform vec2 uGridSize;
uniform float uSadSkip;
float lumaBil(vec2 p, ivec2 dim) {
  vec2 g = p - 0.5;
  vec2 gf = floor(g);
  vec2 f = g - gf;
  ivec2 i0 = clamp(ivec2(gf), ivec2(0), dim - 1);
  float a = texelFetch(uCur, i0, 0).r;
  // 无损特化：半像素候选的 f 分量恒为 0 或 0.5（MV=整数±0.5），零权重轴的取数精确可省
  if (f.x == 0.0 && f.y == 0.0) return a;                       // 原位（c=0）：精确 texel
  if (f.x == 0.0) {                                             // 纵向半像素：2 取
    ivec2 i2 = clamp(ivec2(gf) + ivec2(0, 1), ivec2(0), dim - 1);
    return mix(a, texelFetch(uCur, i2, 0).r, f.y);
  }
  if (f.y == 0.0) {                                             // 横向半像素：2 取
    ivec2 i1 = clamp(ivec2(gf) + ivec2(1, 0), ivec2(0), dim - 1);
    return mix(a, texelFetch(uCur, i1, 0).r, f.x);
  }
  ivec2 i1 = clamp(ivec2(gf) + ivec2(1, 0), ivec2(0), dim - 1); // 对角半像素：4 取
  ivec2 i2 = clamp(ivec2(gf) + ivec2(0, 1), ivec2(0), dim - 1);
  ivec2 i3 = clamp(ivec2(gf) + ivec2(1, 1), ivec2(0), dim - 1);
  float b = texelFetch(uCur, i1, 0).r;
  float c = texelFetch(uCur, i2, 0).r;
  float d = texelFetch(uCur, i3, 0).r;
  return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}
void main() {
  ivec2 gid = ivec2(gl_GlobalInvocationID.xy);
  ivec2 gsz = ivec2(uGridSize);
  if (gid.x >= gsz.x || gid.y >= gsz.y) return;
  ivec2 dim = textureSize(uCur, 0);
  ivec2 base = gid * 8;
  vec2 mv0 = vec2(texelFetch(uMvInX, gid, 0).r, texelFetch(uMvInY, gid, 0).r);
  // 刀三：近静止块跳精化（匹配账已极小，九候选改变不了结局）
  float sad0 = texelFetch(uSadIn, gid, 0).r;
  if (sad0 < uSadSkip) {
    imageStore(uMvOutX, gid, vec4(mv0.x, 0.0, 0.0, 1.0));
    imageStore(uMvOutY, gid, vec4(mv0.y, 0.0, 0.0, 1.0));
    imageStore(uSadOut, gid, vec4(sad0, 0.0, 0.0, 1.0));
    return;
  }
  float bestSad = 3.4e38;
  vec2 bestMv = mv0;
  for (int c = 0; c < 9; c++) {   // 原位+8 半像素邻域（全向，vc89 修：初版 4 候选只往正方向偏）
    vec2 mv = mv0 + vec2(float(c % 3) - 1.0, float(c / 3) - 1.0) * 0.5;
    float sad = 0.0;
    for (int y = 0; y < 16 && sad < bestSad; y += 2)
    for (int x = 0; x < 16; x += 2) {
      ivec2 q = clamp(base + ivec2(x, y), ivec2(0), dim - 1);
      vec2 r = clamp(vec2(q) + mv, vec2(0.0), vec2(dim) - 1.0);
      sad += abs(texelFetch(uPrev, q, 0).r - lumaBil(r, dim));
      if (sad >= bestSad) break; // 刀二：部分和已超最优，弃算（结果不变）
    }
    if (sad < bestSad) { bestSad = sad; bestMv = mv; }
  }
  imageStore(uMvOutX, gid, vec4(bestMv.x, 0.0, 0.0, 1.0));
  imageStore(uMvOutY, gid, vec4(bestMv.y, 0.0, 0.0, 1.0));
  imageStore(uSadOut, gid, vec4(bestSad, 0.0, 0.0, 1.0));
}";
    /// <summary>AOBMC 块可靠度账（vc84，ANVIL prealign_v2 公式移植）：可靠度 = exp(−2×(0.7×SAD归一 + 0.3×MV离群归一))——
    /// SAD 高（匹配差）＋MV 偏离邻域中值远（空间离群）=锁错/遮挡块，可靠度趋 0；Warp 的 mvAt 按可靠度
    /// 收缩角点 MV（可靠度 0=退化为无补偿混合=宁缺勿花兜底）。邻域=3×3 去心逐分量中值（ANVIL 口径）。</summary>
    public const string ReliabilitySrc = @"#version 310 es
precision highp float;
layout(local_size_x=8, local_size_y=8) in;
layout(binding=0) uniform highp sampler2D uMvX;
layout(binding=1) uniform highp sampler2D uMvY;
layout(binding=2) uniform highp sampler2D uSad;
layout(binding=3, r32f) writeonly uniform highp image2D uRel;
uniform vec2 uGridSize;
uniform float uSadTop;   // SAD 归一顶（均值口径，与整对闸绝对顶同源）
uniform float uDevTop;   // MV 离群归一顶（ME 像素，1 块距=16）
void main() {
  ivec2 gid = ivec2(gl_GlobalInvocationID.xy);
  ivec2 gsz = ivec2(uGridSize);
  if (gid.x >= gsz.x || gid.y >= gsz.y) return;
  vec2 self = vec2(texelFetch(uMvX, gid, 0).r, texelFetch(uMvY, gid, 0).r);
  float xs[8];
  float ys[8];
  int n = 0;
  for (int dy = -1; dy <= 1; dy++)
  for (int dx = -1; dx <= 1; dx++) {
    if (dx == 0 && dy == 0) continue;
    ivec2 q = clamp(gid + ivec2(dx, dy), ivec2(0), gsz - 1);
    xs[n] = texelFetch(uMvX, q, 0).r;
    ys[n] = texelFetch(uMvY, q, 0).r;
    n++;
  }
  for (int i = 1; i < 8; i++) {   // 插入排序，偶数个中值=中间两位均值
    float kx = xs[i]; float ky = ys[i];
    int j = i - 1;
    while (j >= 0 && xs[j] > kx) { xs[j + 1] = xs[j]; j--; }
    xs[j + 1] = kx;
    j = i - 1;
    while (j >= 0 && ys[j] > ky) { ys[j + 1] = ys[j]; j--; }
    ys[j + 1] = ky;
  }
  vec2 med = vec2(0.5 * (xs[3] + xs[4]), 0.5 * (ys[3] + ys[4]));
  float dev = length(self - med);
  float sadMean = texelFetch(uSad, gid, 0).r / 64.0;   // 块 SAD 和（64 采样）→ 均值口径
  float sadN = clamp(sadMean / uSadTop, 0.0, 1.0);
  float devN = clamp(dev / uDevTop, 0.0, 1.0);
  float rel = exp(-2.0 * (0.7 * sadN + 0.3 * devN));
  imageStore(uRel, gid, vec4(rel, 0.0, 0.0, 1.0));
}";

    /// <summary>ME 账户小图（核验闸第一道）：SAD/MV 网格 → 16×16 RGBA8（R=逐采样 SAD 0-255，
    /// G=矢量幅值 |mv| 0-64 ME 像素），NEAREST 点采 256 点代表全网格——管线 PBO 短栅栏读回均值。</summary>
    public const string AccountFragSrc = @"#version 300 es
precision highp float;
in vec2 vUv;
layout(location=0) out vec4 oColor;
uniform sampler2D uSad;
uniform sampler2D uMvX;
uniform sampler2D uMvY;
uniform vec2 uGridSize;
void main() {
  vec2 g = clamp(vUv, vec2(0.0), vec2(1.0)) * (uGridSize - vec2(1.0)) + vec2(0.5);
  float sad = texture(uSad, g / uGridSize).r;
  float mvx = texture(uMvX, g / uGridSize).r;
  float mvy = texture(uMvY, g / uGridSize).r;
  float sadN = clamp(sad / 64.0, 0.0, 1.0);
  float mvN = clamp(length(vec2(mvx, mvy)) / 64.0, 0.0, 1.0);
  oColor = vec4(sadN, mvN, 0.0, 1.0);
}";

    /// <summary>双向补偿合成（片段版，渲染进源分辨率 FBO）：邻块 MV 双线性=OBMC 线性权重
    /// （minterpolate bidirectional_obmc 同意图），前帧按 MV×α、后帧按 MV×(1−α) 补偿后加权混合；
    /// vc84 AOBMC 可靠度加权（ANVIL 可抄刀二）：角点 MV 先乘该格可靠度再插值——不可靠格 MV 收缩到 0
    /// =退化为无补偿混合（宁缺勿花兜底），可靠格不受影响；采样走硬件双线性。
    /// vc107 移植口径：MV 采 L1 精化层（R32F 分图），uGridSize=L1 网格、uMvScale=降档档位×2。</summary>
    public const string WarpFragSrc = @"#version 300 es
precision highp float;
in vec2 vUv;
layout(location=0) out vec4 oColor;
uniform sampler2D uPrev;
uniform sampler2D uCur;
uniform sampler2D uMvX;
uniform sampler2D uMvY;
uniform sampler2D uRel;
uniform vec2 uSrcSize;
uniform vec2 uGridSize;
uniform float uMvScale;
uniform float uAlpha;
vec2 mvAt(vec2 srcPos) {
  vec2 mePos = srcPos * (uGridSize * 8.0) / uSrcSize;
  vec2 g = mePos / 8.0 - 0.5;
  vec2 gf = floor(g);
  vec2 f = g - gf;
  ivec2 gsz = ivec2(uGridSize) - 1;
  ivec2 qa = clamp(ivec2(gf), ivec2(0), gsz);
  ivec2 qb = clamp(ivec2(gf) + ivec2(1, 0), ivec2(0), gsz);
  ivec2 qc = clamp(ivec2(gf) + ivec2(0, 1), ivec2(0), gsz);
  ivec2 qd = clamp(ivec2(gf) + ivec2(1, 1), ivec2(0), gsz);
  float ra = texelFetch(uRel, qa, 0).r;
  float rb = texelFetch(uRel, qb, 0).r;
  float rc = texelFetch(uRel, qc, 0).r;
  float rd = texelFetch(uRel, qd, 0).r;
  vec2 ma = vec2(texelFetch(uMvX, qa, 0).r, texelFetch(uMvY, qa, 0).r) * ra;
  vec2 mb = vec2(texelFetch(uMvX, qb, 0).r, texelFetch(uMvY, qb, 0).r) * rb;
  vec2 mc = vec2(texelFetch(uMvX, qc, 0).r, texelFetch(uMvY, qc, 0).r) * rc;
  vec2 md = vec2(texelFetch(uMvX, qd, 0).r, texelFetch(uMvY, qd, 0).r) * rd;
  return mix(mix(ma, mb, f.x), mix(mc, md, f.x), f.y) * uMvScale;
}
void main() {
  vec2 srcPos = vUv * uSrcSize;
  vec2 mv = mvAt(srcPos);
  vec2 uvPrev = (srcPos - mv * uAlpha) / uSrcSize;
  vec2 uvCur = (srcPos + mv * (1.0 - uAlpha)) / uSrcSize;
  vec3 cPrev = texture(uPrev, clamp(uvPrev, vec2(0.0), vec2(1.0))).rgb;
  vec3 cCur = texture(uCur, clamp(uvCur, vec2(0.0), vec2(1.0))).rgb;
  oColor = vec4(mix(cPrev, cCur, uAlpha), 1.0);
}";

    /// <summary>块级包络核验小图（vc84，ANVIL 可抄刀三·对拍账）：合成帧 vs 两真帧的 16×16 块差
    /// （R=|synth−prev|，G=|synth−cur|，B=|prev−cur|，0-255 均值口径）——帧均匀 16×16 采样点，
    /// 每点 3×3 采样摊平单点噪声；CPU 按包络判坏块（政策 SynthBlockBad），坏块真帧块替换。</summary>
    public const string BlockDiffFragSrc = @"#version 300 es
precision highp float;
in vec2 vUv;
layout(location=0) out vec4 oColor;
uniform sampler2D uSynth;
uniform sampler2D uPrev;
uniform sampler2D uCur;
void main() {
  float dSP = 0.0;
  float dSC = 0.0;
  float dPC = 0.0;
  for (int j = -1; j <= 1; j++)
  for (int i = -1; i <= 1; i++) {
    vec2 s = clamp(vUv + vec2(i, j) / 64.0, vec2(0.0), vec2(1.0));   // 3×3 采样，间距=块宽 1/4
    vec3 a = texture(uSynth, s).rgb;
    vec3 b = texture(uPrev, s).rgb;
    vec3 c = texture(uCur, s).rgb;
    dSP += dot(abs(a - b), vec3(1.0 / 3.0));
    dSC += dot(abs(a - c), vec3(1.0 / 3.0));
    dPC += dot(abs(b - c), vec3(1.0 / 3.0));
  }
  oColor = vec4(dSP, dSC, dPC, 1.0) * (255.0 / 9.0);
}";

    /// <summary>坏块真帧块替换（vc84，ANVIL 可抄刀三）：包络超阈块用真帧块替换（α&lt;0.5 取 prev，
    /// 否则取 cur=时间最近真帧），其余块保留合成——拷贝零算力，坏块率趋 0=整帧准确率趋 100%，帧率不掉。
    /// 掩码 16×16 RGBA8（R&gt;0.5=坏块），与 BlockDiffFragSrc 的 16×16 采样点一一对应。</summary>
    public const string FixFragSrc = @"#version 300 es
precision highp float;
in vec2 vUv;
layout(location=0) out vec4 oColor;
uniform sampler2D uSynth;
uniform sampler2D uPrev;
uniform sampler2D uCur;
uniform sampler2D uMask;
uniform float uAlpha;
void main() {
  ivec2 idx = clamp(ivec2(vUv * 16.0), ivec2(0), ivec2(15));
  float bad = texelFetch(uMask, idx, 0).r;
  if (bad > 0.5) {
    oColor = uAlpha < 0.5 ? texture(uPrev, vUv) : texture(uCur, vUv);
  } else {
    oColor = texture(uSynth, vUv);
  }
}";
}
