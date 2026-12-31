using System;

namespace TaoAura.Video;

/// <summary>
/// GPU 运动补偿插帧（MEMC）纯逻辑账（引擎侧选路落码 2026-12-26，老板令「要跟手机版做兼容落在引擎侧
/// 根据真机类型能力选择不同的执行路径」）：电视（无 NPU、桥接库不在包）走 GLES31 计算腿，
/// 手机（ANVIL/RIFE 在册）走现有腿——选路判据在 AuraVideoEngine.InterpBackend，本类只放可单测的纯逻辑。
/// 配方参照：mvtools（分层块匹配）、av-denoise（GPU 金字塔/线程划分）、FFmpeg minterpolate（双向补偿）
/// ——详见《电视GPU运动补偿插帧技术方案》。
/// vc107 移植（2026-12-30 老板令「以 vc87 供体为基、当前为底逐段合并」）：核验闸纯逻辑从供体搬回
/// （PairAccountsOk/SynthBlockBad/ClassifyBlock/SynthFrameBad/BlockEnvTop 系/BlockReliability 系），
/// 合成与核验链回 Warp 路径；有罪推论批的坏像素判据（BadLo/BadHi/PresentBlendWeight）保留为
/// 纯逻辑对拍账（单测在班，着色器消费点随 WarpPresent 退役）。
/// </summary>
public static class AuraMemcPolicy
{
    /// <summary>场景切换阈值（变化分口径，0-1 帧间平均亮度差）：超过=切换帧直通不插帧（minterpolate
    /// detect_scene_change 同意图；复用管线 16×16 统计小图现成账，免独立 SAD 直方图内核）。
    /// vc112 校准（2026-12-30 真机实锤）：0.15 按切镜头设计，动画+摇镜内容快摇帧差 0.1-0.3 常态误击
    /// （CCTV 5 秒窗 80 帧被误判≈16/秒，占源 8 成=插帧归零主凶）；提到 0.30 直击误击，
    /// 质量闸（SAD/整帧/等账）原样兜底，宁缺勿花不破。</summary>
    public const float SceneChangeThreshold = 0.30f;

    /// <summary>拍比闸门（与 RIFE 腿 vc103 同口径）：拍比在 1–6 内才做多帧变步长，防幻灯片源跑出荒唐拍比。</summary>
    public const double BeatRatioMax = 6.0;

    // —— 核验闸纯逻辑（vc107 自供体搬回；2026-12-26 老板令「算力不够能插多少算多少不降分辨率；合成帧必须核验再插」）——

    /// <summary>核验闸第一道（ME 健康度）：矢量场死账（画面在动而平均幅值近零=ME 跑在死纹理上，
    /// vc63 马赛克病根同类）或匹配误差较滑动均值突增（遮挡/切换残留误匹配）=本对不插。</summary>
    public static bool PairAccountsOk(float meanSad, float sadEma, float meanMv, float changeScore)
    {
        if (meanMv < 0.02f && changeScore > 0.02f) return false;          // 死矢量场：画面动而矢量全零
        if (sadEma > 0f && meanSad > 3f * sadEma + 8f) return false;      // SAD 突增：自校准，不写死阈值
        return true;
    }

    // —— 有罪推论 present 阈值（WarpPresent 着色器逐像素判据，CPU 侧常数对拍用；着色器消费点随 vc107 退役，单测保留）——

    /// <summary>坏像素下阈（信号=max(块SAD归一, 双帧差)，0-1 口径）：低于此值=好像素，合成原样出。
    /// 保守值硬口径（2026-12-30）：可疑像素全退真帧，最坏=插帧率降、画质永不破。</summary>
    public const float BadLo = 0.04f;

    /// <summary>坏像素上阈：高于此值=全坏，整像素退最近真帧（α&lt;0.5 取 prev，否则 cur）。
    /// 保守值硬口径（2026-12-30）：可疑像素全退真帧，最坏=插帧率降、画质永不破。</summary>
    public const float BadHi = 0.12f;

    /// <summary>present 混合权重（与 WarpPresent 着色器 smoothstep 同公式，CPU 侧单测对拍账）：
    /// 信号 0-1 归一，BadLo 以下=0（合成原样）、BadHi 以上=1（全退真帧），中间 smoothstep 软过渡。</summary>
    public static float PresentBlendWeight(float signal)
    {
        float t = Math.Clamp((signal - BadLo) / (BadHi - BadLo), 0f, 1f);
        return t * t * (3f - 2f * t);
    }

    /// <summary>
    /// 本对帧对插帧数（vc100 多帧变步长同口径，渲染线程版）：零头累加账定本对帧数——
    /// 25帧@50Hz 拍比 2 → 每对 1 帧；25帧@60Hz 拍比 2.4 → 1,1,2 循环贴满刷新率。
    /// carry 为调用方持有的零头账（随对累加、随对扣减）；账不齐（帧时长/刷新率无效）=保底 1 帧。
    /// </summary>
    public static int ComputeInsertCount(ref double carry, double srcFrameNs, float refreshHz)
    {
        if (srcFrameNs <= 0 || refreshHz <= 0) return 1;
        double beatRatio = refreshHz / (1e9 / srcFrameNs);
        if (beatRatio < 1.0 || beatRatio > BeatRatioMax) return 1;
        carry += beatRatio - 1.0;
        int nIns = (int)carry;
        carry -= nIns;
        return Math.Max(1, nIns);
    }

    /// <summary>插帧时间位表（α∈(0,1)，本对第 i 帧位置）：1→[0.5]，3→[.25,.5,.75]，
    /// 更多按 (i+1)/(n+1) 现算（与 RIFE 腿 T1–T3 同口径）。
    /// vc83 两层落位（老板令「第二轮的帧 需要在50的基础上去重评重排 不然第二轮和第一轮的帧可能是倒的」）：
    /// 2 帧不再均铺 [1/3,2/3]（基准帧被挤离 50 基准位=两轮帧序倒挂）——第 1 轮基准帧钉死 1/2，
    /// 第 2 轮帧落半格空档：frontExtra=true 落前半格 [1/4,1/2]，false 落后半格 [1/2,3/4]，按 α 升序出画。</summary>
    public static float[] StepsFor(int nIns, bool frontExtra = true)
    {
        if (nIns <= 0) nIns = 1;
        return nIns switch
        {
            1 => new[] { 0.5f },
            2 => frontExtra ? new[] { 0.25f, 0.5f } : new[] { 0.5f, 0.75f },
            3 => new[] { 0.25f, 0.5f, 0.75f },
            _ => Enumerable(nIns),
        };
    }

    /// <summary>vc83 两层落位换边账：每对拿第 2 帧时调一次，前/后半格轮流落（秒内摊匀节奏）。</summary>
    public static bool Layer2FrontTick(ref int tick) => (tick++ & 1) == 0;

    // —— vc84 块级包络核验+坏块真帧替换（ANVIL 可抄刀三，老板令「MEMC质量闸必须真拦——宁缺勿花」；vc107 自供体搬回）——

    /// <summary>坏块分类账：拖尾（合成帧更像 prev，MV 落后）/过冲（更像 cur）/鬼影（两侧双超包络）。</summary>
    public const int BlockTrail = 0, BlockOver = 1, BlockGhost = 2;

    /// <summary>块级包络常数顶（vc111 恢复 vc93 刀D/vc95 收紧口径；vc100 重设计拆除、vc107 供体搬回时遗失，
    /// vc110 走查漏核——长播马赛克根因封堵刀必须回位）：高运动段限值随 dPC 无界放宽，坏帧窗口开在最需严闸的时段
    /// （12-27 晚审计实锤「长时间播放后才出现」的根子）。vc94 真机重启后马赛克复发实锤：均值 25-40 的成片坏块
    /// 在旧顶 48 下成批过闸。收至 28——超顶块走 FixSynth 真帧内容替换（视觉安全、产量无损），宁多换不漏放；
    /// 与老板令质量闸顶 16 同一宁缺勿花口径。</summary>
    public const float BlockEnvTop = 28f;

    /// <summary>块级包络判坏（dSP/dSC/dPC=合成帧对 prev、合成帧对 cur、prev 对 cur 的 16×16 块差，
    /// 0-255 均值口径；alpha=合成帧时间位 0-1）。vc94 拖影刀（真机实锤「偶尔拖影」）：包络改 alpha 感知——
    /// 线性运动下合成帧对 prev 期望差 ≈ alpha×dPC、对 cur ≈ (1−alpha)×dPC，旧对称限 1.5×dPC+8 对时间位
    /// 两侧一视同仁=时间位靠 prev 侧的帧对 cur 侧限值松出 4 倍空间，MV 落后的拖尾块成批过闸（拖影根子）。
    /// 改限值随时间位收放：dSP ≤ min(1.5×alpha×dPC + 0.3×dPC + 8, 顶)，dSC 对称（0.3×dPC=非线性运动/
    /// 遮挡余量）；超限块走 FixSynth 真帧内容替换（视觉安全，产量无损），常数顶 28 封死（vc93 刀D 立、vc95 收紧）。
    /// NaN=坏（账断宁枉勿纵）。</summary>
    public static bool SynthBlockBad(float dSP, float dSC, float dPC, float alpha)
    {
        if (float.IsNaN(dSP) || float.IsNaN(dSC) || float.IsNaN(dPC)) return true;
        if (float.IsNaN(alpha)) return true;
        float limitSP = MathF.Min(1.5f * alpha * dPC + 0.3f * dPC + 8f, BlockEnvTop);
        float limitSC = MathF.Min(1.5f * (1f - alpha) * dPC + 0.3f * dPC + 8f, BlockEnvTop);
        return dSP > limitSP || dSC > limitSC;
    }

    /// <summary>坏块分类（诊断账口径）：双超包络=鬼影；否则 dSC&gt;dSP=拖尾（MV 落后，合成帧滞留 prev 侧），
    /// 否则过冲（合成帧越过 cur 侧）。分类与判坏同限（vc93 刀D 同步加顶）。</summary>
    public static int ClassifyBlock(float dSP, float dSC, float dPC)
    {
        float limit = MathF.Min(1.5f * dPC + 8f, BlockEnvTop);
        if (dSP > limit && dSC > limit) return BlockGhost;
        return dSC > dSP ? BlockTrail : BlockOver;
    }

    /// <summary>整帧包络常数顶（vc93 刀D 立顶，vc95 收紧 40→20；vc111 随块级顶一并恢复）：
    /// 高运动段均值化限值随动放宽无界，顶值封死。vc94 真机重启后马赛克复发实锤：均值 25-40 的满屏坏帧
    /// 在旧顶 40 下整帧过闸（高运动段 1.2×dPC+8 随动到顶）。20/255≈8% 帧间差，正常合成帧
    /// （落在插值线上，偏差≈alpha×dPC）在 dPC≤26 时不受影响；dPC&gt;26 的快运动段宁缺勿花整对交真帧——
    /// 与老板令质量闸顶 16 同口径从严。</summary>
    public const float FrameEnvTop = 20f;

    /// <summary>整帧对画闸（vc87，老板令「贴上屏之前拿补出来的帧跟当前真帧对一遍画」）：
    /// 256 块差均值口径的整帧包络——合成帧应落在 prev→cur 插值线上，对两真帧的偏差均值都不得超过
    /// 帧间差异均值加底噪（1.2×dPC均值+8，比块级 1.5× 更严：均值化后雪地/细纹理噪声不再抬限，
    /// 块级漏判的成片坏内容在整帧均值上必现），常数顶 20 封死。超限=整对弃插交真帧（宁缺勿花）。
    /// NaN=坏（账断宁枉勿纵，与块级同口径）。</summary>
    public static bool SynthFrameBad(float dSPMean, float dSCMean, float dPCMean)
    {
        if (float.IsNaN(dSPMean) || float.IsNaN(dSCMean) || float.IsNaN(dPCMean)) return true;
        float limit = MathF.Min(1.2f * dPCMean + 8f, FrameEnvTop);
        return dSPMean > limit || dSCMean > limit;
    }

    /// <summary>AOBMC 块可靠度（ANVIL prealign_v2 公式，与着色器 ReliabilitySrc 同参数同口径）：
    /// rel = exp(−2×(0.7×SAD归一 + 0.3×MV离群归一))，归一顶 16（SAD 均值口径与整对闸绝对顶同源、
    /// MV 离群 1 块距=16 ME 像素）。供 CPU 侧单测对拍着色器账。</summary>
    public const float RelSadTop = 16f, RelDevTop = 16f;

    /// <summary>可靠度账（与着色器同公式）：SAD 均值/MV 离群双归一后 exp 收缩，0=不可靠（无补偿兜底）、1=完全可靠。</summary>
    public static float BlockReliability(float sadMean, float devMv)
    {
        float sadN = Math.Clamp(sadMean / RelSadTop, 0f, 1f);
        float devN = Math.Clamp(devMv / RelDevTop, 0f, 1f);
        return MathF.Exp(-2f * (0.7f * sadN + 0.3f * devN));
    }

    /// <summary>贴屏队按序插入位（vc83 严格按序出画，老板令「整体排序后再灌给内核」吸收刀，纯逻辑供单测）：
    /// 内容时刻升序插入——从队尾向前找第一个内容时刻 ≤ 新条目的位置；返回值即插入下标，
    /// 出画序恒等于内容序，任何意外（ME 收账乱序/池槽错位）都不再可能倒序上屏。</summary>
    public static int PasteQueueInsertPos(long[] contentMs, int count, long content)
    {
        int pos = count;
        while (pos > 0 && contentMs[pos - 1] > content) pos--;
        return pos;
    }

    /// <summary>秒账异常判据（vc116 收敛，纯逻辑供单测）：喂帧−吞帧明细−真帧出画&gt;2=未解释丢帧。
    /// 原口径「真帧&lt;23」绝对阈值在低帧率源（真机 vc115 源时间线 20-30、真帧 15-21）上账平也每秒
    /// 必触发=异常行刷屏失去信号价值；丢帧已被吞帧明细解释的不算异常，只有账面解释不了的丢帧才亮行。</summary>
    public static bool SecAccountAnomaly(int feedCount, int swallowed, int realCount)
        => feedCount - swallowed - realCount > 2;

    private static float[] Enumerable(int n)
    {
        var steps = new float[n];
        for (int i = 0; i < n; i++) steps[i] = (i + 1) / (float)(n + 1);
        return steps;
    }
}
