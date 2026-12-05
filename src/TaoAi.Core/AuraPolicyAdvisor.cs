// 策略模型决策适配器（2026-12-05 接线班，老板令「模型给出的要是直接后续超分超帧模型能用的入参」）：
// 出参=AuraPolicyDecision——超分运行档（内核 ApplyLevel 直收）、插帧开关（Interpolate 调用口直收）、
// 音频开关（音频核心直收），下游零二次翻译。模型异常/未在班返回 null=回退规则机器（Governor 接管）。
// 观测口径逐字段对齐训练环境 sim_env._obs（15 维，第 15 维=gpu_ms_per_mp/15），特征顺序与归一化系数不得改动。
namespace TaoAura.Video;

/// <summary>策略模型决策出参：三项均为内核/音频核心直接可用的入参，零二次翻译。</summary>
public readonly record struct AuraPolicyDecision(
    AuraAiGovernor.RunLevel SrLevel,
    bool FiOn,
    bool AudioOn);

/// <summary>
/// 策略模型决策适配器：组装观测 → 模型前向 → argmax → 直接映射内核入参。
/// 纯逻辑无平台依赖；单实例持复用缓冲，逐帧调用零分配。
/// </summary>
public sealed class AuraPolicyAdvisor
{
    /// <summary>重决策周期（帧）：模型每 300 帧（约 10 秒@30fps）重选一次档，期间调速器兜底盯帧耗时。</summary>
    public const int ReDecideIntervalFrames = 300;

    /// <summary>设备档位（S/A/B/C，启动判档结果）。</summary>
    public AuraAiTier Tier { get; }

    /// <summary>NPU 通路类型（qnn=高通 / apu=联发科 / none=无）。</summary>
    public string Npu { get; }

    private readonly float[] _obs = new float[AuraPolicyModelNet.ObsDim];
    private readonly float[] _q = new float[AuraPolicyModelNet.ActionDim];
    private readonly double _refreshHz;
    private readonly double _memGb;
    private readonly bool _hdr;
    private readonly double _budgetMs;
    private readonly double _gpuMsPerMp;

    /// <param name="tier">启动判档结果（S/A/B/C）。</param>
    /// <param name="socModel">SoC 型号串（判 NPU 通路：高通=qnn、联发科=apu、其余=none）。</param>
    /// <param name="refreshHz">屏幕刷新率（未知传 0，按 60 计）。</param>
    /// <param name="memGb">内存 GB。</param>
    /// <param name="hdr">是否 HDR 屏。</param>
    /// <param name="budgetMs">单帧预算毫秒（1000/源帧率）。</param>
    /// <param name="gpuMsPerMp">GPU 超分每百万像素耗时（训练画像口径；0=未知，按档位默认画像取值）。</param>
    public AuraPolicyAdvisor(AuraAiTier tier, string? socModel, double refreshHz, double memGb, bool hdr, double budgetMs,
        double gpuMsPerMp = 0)
    {
        Tier = tier;
        Npu = DetectNpu(socModel);
        _refreshHz = refreshHz > 0 ? refreshHz : 60;
        _memGb = memGb;
        _hdr = hdr;
        _budgetMs = budgetMs > 0 ? budgetMs : 33;
        _gpuMsPerMp = gpuMsPerMp > 0 ? gpuMsPerMp : TierGpuDefault(tier);
    }

    /// <summary>
    /// 决策一次：喂最近帧耗时与爆帧标志，返回内核直接可用的三项入参。
    /// 模型前向任何异常返回 null（回退规则机器，不挡帧）。
    /// </summary>
    /// <param name="lastCostMs">最近一帧实际耗时（0=冷启动无账）。</param>
    /// <param name="lastBurst">最近一帧是否爆帧（超预算 20 倍口径）。</param>
    /// <param name="srcMp">源分辨率百万像素。</param>
    /// <param name="srcFps">源帧率。</param>
    public AuraPolicyDecision? Decide(double lastCostMs, bool lastBurst, double srcMp, double srcFps)
    {
        try
        {
            BuildObs(lastCostMs, lastBurst, srcMp, srcFps);
            AuraPolicyModelNet.Forward(_obs, _q);
            return MapAction(AuraPolicyModelNet.ArgMax(_q));
        }
        catch
        {
            return null; // 模型异常回退规则，不挡帧（对齐引擎红线口径）
        }
    }

    /// <summary>观测组装（逐字段对齐 sim_env._obs，顺序与归一化系数不得改动）。</summary>
    private void BuildObs(double lastCostMs, bool lastBurst, double srcMp, double srcFps)
    {
        var obs = _obs;
        obs[0] = Tier == AuraAiTier.S ? 1f : 0f;
        obs[1] = Tier == AuraAiTier.A ? 1f : 0f;
        obs[2] = Tier == AuraAiTier.B ? 1f : 0f;
        obs[3] = Tier == AuraAiTier.C ? 1f : 0f;
        obs[4] = Npu == "qnn" ? 1f : 0f;
        obs[5] = Npu == "apu" ? 1f : 0f;
        obs[6] = Npu == "none" ? 1f : 0f;
        obs[7] = (float)(_refreshHz / 120.0);
        obs[8] = (float)(_memGb / 16.0);
        obs[9] = _hdr ? 1f : 0f;
        obs[10] = (float)(srcMp / 8.0);
        obs[11] = (float)(srcFps / 60.0);
        double ratio = lastCostMs > 0 ? lastCostMs / _budgetMs : 0.0;
        obs[12] = (float)Math.Min(ratio, 5.0);
        obs[13] = lastBurst ? 1f : 0f;
        obs[14] = (float)(_gpuMsPerMp / 15.0); // 第 15 维：GPU 强度（修红重训 2026-12-05，区分同档弱机与老盒子）
    }

    /// <summary>动作解码（对齐训练 ACTION_TABLE 逐条口径）：0-3=插帧开+音频开、4-7=插帧开+音频关、
    /// 8-11=插帧关+音频开；超分档=动作对 4 取模（0=Full 1=Npu2x 2=Sd320 3=Off）。直出内核入参。</summary>
    private static AuraPolicyDecision MapAction(int action)
    {
        int sr = action % 4;
        bool fiOn = action < 8;
        bool audioOn = action < 4 || action >= 8;
        var level = sr switch
        {
            0 => AuraAiGovernor.RunLevel.Full,
            1 => AuraAiGovernor.RunLevel.Npu2x,
            2 => AuraAiGovernor.RunLevel.Sd320,
            _ => AuraAiGovernor.RunLevel.Off,
        };
        return new AuraPolicyDecision(level, fiOn, audioOn);
    }

    /// <summary>NPU 通路识别（对齐训练画像口径：高通=qnn、联发科=apu、其余=none）。</summary>
    private static string DetectNpu(string? socModel)
    {
        if (string.IsNullOrWhiteSpace(socModel)) return "none";
        if (socModel.Contains("Snapdragon", StringComparison.OrdinalIgnoreCase) ||
            socModel.Contains("骁龙", StringComparison.Ordinal)) return "qnn";
        if (socModel.Contains("Dimensity", StringComparison.OrdinalIgnoreCase) ||
            socModel.Contains("天玑", StringComparison.Ordinal) ||
            socModel.Contains("MTK", StringComparison.OrdinalIgnoreCase) ||
            socModel.Contains("MT8", StringComparison.OrdinalIgnoreCase) ||
            socModel.Contains("MT6", StringComparison.OrdinalIgnoreCase)) return "apu";
        return "none";
    }

    /// <summary>档位默认 GPU 强度（对齐训练画像表 device_profiles.py 各档中位：S≈1.0 A≈2.4 B≈5.5 C≈12.0；
    /// 宿主有实测 gpu_ms_per_mp 时经构造入参覆盖）。</summary>
    internal static double TierGpuDefault(AuraAiTier tier) => tier switch
    {
        AuraAiTier.S => 1.0,
        AuraAiTier.A => 2.4,
        AuraAiTier.B => 5.5,
        _ => 12.0,
    };
}
