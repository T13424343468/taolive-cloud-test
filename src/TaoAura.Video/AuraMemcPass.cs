using System;
using Android.Opengl;

namespace TaoAura.Video;

/// <summary>
/// GPU 运动补偿插帧通道（引擎侧落码 2026-12-26，老板令「开干 要跟手机版做兼容落在引擎侧
/// 根据真机类型能力选择不同的执行路径」）：电视（Mali G52 档，无 NPU）专用插帧腿。
/// 算法骨架照 mvtools（分层块匹配）+ ANVIL med_gauss（3×3 中值平滑），搜索结构照 av-denoise
/// （GPU 友好金字塔、64 线程/workgroup 候选分片）——内核自写。
/// 根治批（2026-12-30 老板令「三个问题全部根治 不再有其它问题 更不要兼容性问题」）：
/// ①0帧/闪黑根治——全链回 50V8G 真机验证过的 r32f-only 格式族：MV/SAD 三张 R32F 分图
/// （NEAREST 采样）、金字塔回 R32F 计算派发（vc85 口径）；本机前科 r8 imageStore 不认/
/// rg32f 布局限定符不认，r32f 唯一验证可编译可写，vc100 引入的未验证 RGBA16F 族整族拆除。
/// ②兼容性根治——格式族择优探针：r32f 图像写读回对拍（先探后编），探测靠行为不靠机型，
/// 任何一项不过=整链关闭回直出（失败语义既有：播放永不被挡）。
/// vc107 移植（2026-12-30 老板令「以 vc87 供体为基、当前为底逐段合并」）：合成与核验链回供体
/// Warp 路径（Warp/BeginPairAccounts/PollPairAccounts/BeginSynthCheck/PollSynthCheck/FixSynth
/// 整链搬回，vc85 异步核验+vc84 块级包络+vc87 整帧对画闸全数在班）；有罪推论 present 路径
/// （PresentToTex/WarpPresentFragSrc）整体退役——vc105 真机实锤 present 出池 GlGetError 连败
/// 关链，供体 Warp 是唯一真机验证过的合成路径。ME 估计腿保留当前版（五派发级联 L2→L1、
/// vc89 半像素精化、vc90 提速刀、格式族择优、vc88 uniform 缓存），Warp 采 L1 精化层 MV
/// （uGridSize=L1 网格、uMvScale=降档档位×2，与被删 present 同参），可靠度网格派发随行到 L1。
/// 后端选 GLES31 计算着色器（非方案稿 Vulkan 主选）：管线既有 EGL/GLES 上下文零新增驱动面，
/// 且捕获纹理全程 GPU 流转真零拷贝。执行层判断按 12-14 老板令自行决定不上报。
/// 线程口径：全部 GL 操作在管线渲染线程（与 AuraHdrUpscalePass 同上下文同纪律），无独立工作线程。
/// 失败语义：编译失败/自检不过/派发异常由调用方关链回直出，播放永不被挡。
/// </summary>
public sealed class AuraMemcPass
{
    // —— GLES31 计算可用性（上下文 ES 3.1+ 才有计算着色器；Mali G52=ES 3.2 在班）——
    private static bool? _gles31Ok;
    public static bool Gles31ComputeAvailable
    {
        get
        {
            if (_gles31Ok.HasValue) return _gles31Ok.Value;
            try
            {
                var v = GLES31.GlGetString(GLES31.GlVersion) ?? string.Empty;
                // 「OpenGL ES 3.2 …」口径解析主次版本；3.0 上下文无计算着色器=不可用
                _gles31Ok = v.Contains("ES 3.2") || v.Contains("ES 3.1");
            }
            catch { _gles31Ok = false; }
            return _gles31Ok.Value;
        }
    }

    /// <summary>设备工作组线程上限（GL_MAX_COMPUTE_WORK_GROUP_INVOCATIONS，0x91EB；查询失败=0）。
    /// 真机实锤（2026-12-26 50V8G）：部分电视 GPU 上限 &lt; 256，16×16 工作组链接期被拒——
    /// 计算腿统一 8×8=64 线程，闸放这里一次查清，不够 64 直接关链不白编译。</summary>
    public static int WorkGroupLimit
    {
        get
        {
            try
            {
                int[] lim = new int[1];
                GLES31.GlGetIntegerv(0x91EB, lim, 0);
                return lim[0];
            }
            catch { return 0; }
        }
    }

    private readonly double[] _lastMeMs = new double[Flights];
    /// <summary>ME 实测耗时（毫秒，指定飞最近一次收账；含栅栏等待，管线回灌预算账用）。</summary>
    public double LastMeMs(int flight) => _lastMeMs[flight];
    // vc75 B 案分段账：金字塔/匹配/平滑三段 EMA（0.2 权重），ME 提速第二批读数用。
    // 有罪推论批级联 10→5 派发，段界随级联重划：匹配=L2 匹配+L2 平滑+L1 匹配，平滑=L1 平滑+L1 精化。
    public double LastPyramidMs { get; private set; }
    public double LastMatchMs { get; private set; }
    public double LastSmoothMs { get; private set; }

    /// <summary>合成实测耗时（毫秒，最近一次 Warp；vc107 自供体搬回）。</summary>
    public double LastWarpMs { get; private set; }

    private int _scaleDiv = 4; // ME 降档档位（vc78：4=源/4，8=源/8；墙钟超预算自动降档）

    /// <summary>vc78 自适配降档：调整 ME 底稿档位（4→8），下一发 SubmitMe 删净重建生效。</summary>
    public void SetMeScale(int div)
    {
        if (div == _scaleDiv) return;
        _scaleDiv = div;
        _meW = 0; _meH = 0; // 强制下次 Ensure 重建
    }

    private int _srcW, _srcH;              // 源分辨率（捕获纹理口径）
    private int _meW, _meH;                // L0 ME 分辨率（源×meScale/2）
    // vc85 双飞（老板令「不是要最稳 是要根治」）：吞吐公式从 1/墙钟 改 N/墙钟——两发 ME 在飞排队重叠，
    // GPU 总量不变纯流水线化，理论吞吐 30-50 对/秒结构性越过源帧率。完成乱序由管线严格按序出画兜底。
    internal const int Flights = 2;
    // 金字塔三套轮换（提交序 mod 3：submit k 用 prev=套 k%3、cur=套 (k+1)%3）。FIFO 执行序下套 k 在
    // submit k+3 重建时，其上次读者 ME(k+1) 早已完成（submit k+3 前提是两飞之一空闲=较旧 ME 完成），
    // 读写永不相撞，无需额外栅栏。
    private const int PyramidSets = 3;
    private readonly int[] _luma = new int[PyramidSets * 3];  // [套 0..2][层 0..2] R32F 亮度金字塔（vc85 真机口径：计算派发写 r32f）
    private int _pyramidSeq;               // 金字塔轮换序（submit 计数，Reset 归零）
    // MV 家族按飞双份（f*3+层，根治批：R32F 分图 X/Y/SAD 三张，vc85 真机口径）。
    // 数组保持 Flights*3 索引，l=0 不分配（L0 亮度层仅作 L1 下采样跳板，L0 级 MV/SAD 无消费者）。
    private readonly int[] _mvMatchX = new int[Flights * 3];   // 块匹配输出 X（R32F，块网格）
    private readonly int[] _mvMatchY = new int[Flights * 3];   // 块匹配输出 Y
    private readonly int[] _mvMatchSad = new int[Flights * 3]; // 块匹配 SAD 和
    private readonly int[] _mvSmoothX = new int[Flights * 3];  // 中值平滑输出 X（上层预测子/精化输入用）
    private readonly int[] _mvSmoothY = new int[Flights * 3];
    private readonly int[] _mvSmoothSad = new int[Flights * 3];
    private readonly int[] _mvRefX = new int[Flights * 3];     // 半像素精化输出 X（Warp/present 采 L1 精化层）
    private readonly int[] _mvRefY = new int[Flights * 3];
    private readonly int[] _mvRefSad = new int[Flights * 3];
    private int _progLuma, _progHalf, _progMatch, _progMedian, _progHalfPel, _progRel, _progWarp, _progAccount, _progBlockDiff, _progFix;
    // vc88 无损优化刀一：计算派发 uniform 位置编译期缓存一次（此前每对 ME 约 20+ 次字符串查表×双飞）
    private int _lumaLocSrc, _lumaLocDstSize;
    private int _halfLocSrc, _halfLocDstSize;
    private int _matchLocPrev, _matchLocCur, _matchLocPredX, _matchLocPredY, _matchLocGrid, _matchLocRadius, _matchLocPredScale;
    private int _matchLocPrune; // vc90 刀四：粗层两段剪枝开关
    private int _medianLocMvInX, _medianLocMvInY, _medianLocSadIn, _medianLocGrid;
    private int _hpLocPrev, _hpLocCur, _hpLocMvInX, _hpLocMvInY, _hpLocSadIn, _hpLocGrid, _hpLocSadSkip; // vc90 刀三：按需跳精化（近静止 SAD 阈）
    // —— Warp/核验链 uniform 位置（vc107 自供体搬回）——
    private int _warpLocTexMatrix, _warpLocPrev, _warpLocCur, _warpLocMvX, _warpLocMvY, _warpLocRel;
    private int _warpLocSrcSize, _warpLocGridSize, _warpLocMvScale, _warpLocAlpha;
    private int _acctLocSad, _acctLocMvX, _acctLocMvY, _acctLocGrid, _acctLocTexMatrix;
    private int _bdLocSynth, _bdLocPrev, _bdLocCur, _bdLocTexMatrix;          // 块级包络核验（vc84 刀三）
    private int _fixLocSynth, _fixLocPrev, _fixLocCur, _fixLocMask, _fixLocAlpha, _fixLocTexMatrix; // 坏块替换（vc84 刀三）
    private readonly int[] _rel0 = new int[Flights]; // 可靠度网格（R32F，L1 网格；按飞双份，Warp 角点 MV 收缩用，vc84 刀二；vc107 随 MV 层级随行到 L1）
    private int _maskTex;                  // 坏块掩码（16×16 RGBA8，R>0.5=坏块，与 BlockDiff 采样点一一对应）
    private int _fixTex, _fixFbo;          // 坏块替换输出（源分辨率 RGBA8，管线恒等拷回池纹理）
    // vc85 异步核验读回（老板令「根治」；vc107 自供体搬回）：账户/块级读回改「Begin 挂栅栏就走、
    // 下一拍 Poll 收账」——砍掉每对两次 CPU-GPU 全管线同步点（vc82 排队税的续刀），且闸在队列
    // 繁忙期照常生效（旧 2ms 短等超时=降级放行，闸形同虚设）。账户记录按飞双份，块级记录环形复用。
    private readonly int[] _acctRecTex = new int[Flights];
    private readonly int[] _acctRecFbo = new int[Flights];
    private readonly int[] _acctRecPbo = new int[Flights];
    private readonly long[] _acctRecFence = new long[Flights];
    private readonly bool[] _acctRecPending = new bool[Flights];
    internal const int BlockRecords = 8;    // 块级读回记录环（同时未收账的合成帧数上限；超出=该帧核验降级放行）
    private readonly int[] _blkRecTex = new int[BlockRecords];
    private readonly int[] _blkRecFbo = new int[BlockRecords];
    private readonly int[] _blkRecPbo = new int[BlockRecords];
    private readonly long[] _blkRecFence = new long[BlockRecords];
    private readonly bool[] _blkRecPending = new bool[BlockRecords];
    private int _blkRecNext;               // 环分配指针
    private readonly byte[] _acctBuf = new byte[AcctSize * AcctSize * 4];
    private readonly byte[] _blkBuf = new byte[AcctSize * AcctSize * 4];
    internal const int AcctSize = 16;
    private readonly long[] _meFence = new long[Flights];     // ME 在飞栅栏（按飞）
    private readonly long[] _meSubmitMs = new long[Flights];  // ME 提交时刻（实测账）
    private bool _programsTried;           // 编译一次性判（失败不再重试本会话）

    private const int BlockSize = 16;      // 块尺寸（各层同）
    private const int BlockPitch = 8;      // 块间距（50% 重叠=OBMC 权重基础）
    private static readonly int[] SearchRadius = { 2, 2, 4 };  // L0/L1/L2 搜索半径（vc76 提速刀：粗层 8→4，采样 81→25，粗层只出预测子精度损失极小——手机版「先砍自家开销」路数，分段账读数回来再定下一刀）

    private readonly int[] _prevBind = new int[Flights]; // Warp 采样账（按飞，SubmitMe 时由管线登记）
    private readonly int[] _curBind = new int[Flights];
    private readonly Java.Nio.FloatBuffer _identityBuf = Java.Nio.FloatBuffer.Wrap(IdentityMatrix)!;
    private Action _drawQuad = static () => { };

    private static readonly float[] IdentityMatrix =
    {
        1f, 0f, 0f, 0f,
        0f, 1f, 0f, 0f,
        0f, 0f, 1f, 0f,
        0f, 0f, 0f, 1f,
    };

    /// <summary>资源是否在班（源尺寸账就绪且程序编译过；格式族择优先探后编，全挂交 RIFE 腿）。</summary>
    public bool Ready => _progWarp != 0 && _meW > 0;

    /// <summary>ME 在飞栅栏是否还在（vc78 审查修正：WaitMe 异常清栅栏后调用方须能分辨"还在算"与"已丢失"，防在飞账永久卡死；vc85 按飞）。</summary>
    public bool MeFenceAlive(int flight) => _meFence[flight] != 0;

    /// <summary>
    /// 提交运动估计（渲染线程，选对后调，vc85 双飞：flight=飞位 0/1）：prev/cur 为源分辨率 RGBA8 捕获纹理。
    /// 金字塔三套按提交序轮换（submit k：prev=套 k%3、cur=套 (k+1)%3），prevPyramidValid=true 时 prev 套
    /// 即上一发 cur 套（轮换复用，省 3 个内核）；false=跨对跳帧，prev 套按真实 prev 帧现建（防错账）。
    /// FIFO 执行序保证套复用读写不相撞（见 PyramidSets 注）。五派发级联：L2 匹配→L2 平滑→
    /// L1 匹配（预测子显式采 _mvSmooth[2]）→L1 平滑→L1 精化；L0 匹配/平滑/精化三派发删
    /// （L0 亮度层仅作下采样跳板）。全部 GPU 异步派发，不阻塞渲染线程。返回 false=资源/编译失败（调用方关链）。
    /// </summary>
    public bool SubmitMe(int prevTex, int curTex, int srcW, int srcH, int flight, bool prevPyramidValid = true)
    {
        // vc81：入口不再清 LastMeMs——诊断行在提交后同拍读取，清零=「ME实测 0ms」假读数（上一发真实墙钟保留到下次收账刷新）
        if (!Ensure(srcW, srcH)) return false;
        try
        {
            int prevSet = _pyramidSeq % PyramidSets, curSet = (_pyramidSeq + 1) % PyramidSets;
            _pyramidSeq++;
            if (!prevPyramidValid)
            {
                BuildPyramid(prevTex, prevSet * 3); // 跨对跳帧：prev 金字塔按真实 prev 帧现建（防错账）
            }
            long segT0 = Environment.TickCount64;
            BuildPyramid(curTex, curSet * 3); // 只建本对 cur 金字塔（L0 亮度提取→L1→L2）
            long segT1 = Environment.TickCount64;
            // 五派发级联（有罪推论批 ME 提速第一批）：粗到细两层，L1 匹配预测子显式采 L2 平滑层
            MatchLevel(flight, prevSet, curSet, 2, 0f);
            MedianLevel(flight, 2);
            MatchLevel(flight, prevSet, curSet, 1, 2f);
            long segT2 = Environment.TickCount64;
            MedianLevel(flight, 1);
            RefineLevel(flight, 1, prevSet, curSet);
            long segT3 = Environment.TickCount64;
            // vc75 分段 EMA（0.2 权重，与 ME 实测账同口径）
            LastPyramidMs = LastPyramidMs * 0.8 + (segT1 - segT0) * 0.2;
            LastMatchMs = LastMatchMs * 0.8 + (segT2 - segT1) * 0.2;
            LastSmoothMs = LastSmoothMs * 0.8 + (segT3 - segT2) * 0.2;
            DispatchReliability(flight); // vc84 刀二：L1 可靠度网格（Warp 角点 MV 收缩用；vc107 随 MV 层级随行 L1）
            GLES31.GlMemoryBarrier(GLES31.GlShaderImageAccessBarrierBit | GLES31.GlTextureFetchBarrierBit);
            // ME 在飞栅栏（按飞；该飞上一发未收栅栏作废重挂）
            if (_meFence[flight] != 0) { try { GLES30.GlDeleteSync(_meFence[flight]); } catch { } }
            _meFence[flight] = GLES30.GlFenceSync(GLES30.GlSyncGpuCommandsComplete, 0);
            _meSubmitMs[flight] = Environment.TickCount64;
            return true;
        }
        catch (Exception ex)
        {
            AuraLog.Sink?.Invoke($"[Aura] MEMC 运动估计异常：{ex.Message}");
            return false;
        }
    }

    /// <summary>
    /// ME 收账（渲染线程，vc85 按飞）：栅栏短等，就绪=true 并落该飞 ME 实测账；未就绪=false（GPU 还在算，
    /// 本拍跳过屏保持）。timeoutMs=0 纯查询。
    /// </summary>
    public bool WaitMe(int flight, int timeoutMs)
    {
        if (_meFence[flight] == 0) return false;
        try
        {
            var wait = GLES30.GlClientWaitSync(_meFence[flight], 0, timeoutMs * 1_000_000L);
            if (wait != GLES30.GlAlreadySignaled && wait != GLES30.GlConditionSatisfied) return false;
            GLES30.GlDeleteSync(_meFence[flight]);
            _meFence[flight] = 0;
            _lastMeMs[flight] = Environment.TickCount64 - _meSubmitMs[flight];
            return true;
        }
        catch (Exception ex)
        {
            _meFence[flight] = 0;
            AuraLog.Sink?.Invoke($"[Aura] MEMC 收账异常：{ex.Message}");
            return false;
        }
    }

    /// <summary>
    /// 合成插值帧（渲染线程，空拍调，vc85 按飞采 MV 账；vc107 自供体搬回）：双向补偿+邻块 MV 双线性
    /// （OBMC 线性权重）+硬件双线性采样，渲染进 fbo（源分辨率 RGBA8，管线侧挂池槽纹理）。
    /// alpha=插值帧时间位（0=prev，1=cur）。返回 false=异常（调用方跳本拍）。
    /// vc107 适配：MV 采本飞 L1 精化层（R32F 分图 NEAREST+手工双线性=隐式 OBMC，vc85 真机口径），
    /// uGridSize=L1 网格、uMvScale=降档档位×2（与被删 present 同参）。
    /// vc118 刀3 保留：出池错误码落账（清历史错误位→只认本次出画的新错），非零=池帧内容不可信，弃本帧。
    /// </summary>
    public bool Warp(int fbo, int outW, int outH, float alpha, int flight)
    {
        LastWarpMs = 0;
        if (!Ready) return false;
        long start = Environment.TickCount64;
        try
        {
            GLES20.GlBindFramebuffer(GlFramebuffer, fbo);
            GLES20.GlViewport(0, 0, outW, outH);
            GLES20.GlUseProgram(_progWarp);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _prevBind[flight]);
            GLES20.GlUniform1i(_warpLocPrev, 0);
            GLES20.GlActiveTexture(GLES20.GlTexture1);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _curBind[flight]);
            GLES20.GlUniform1i(_warpLocCur, 1);
            GLES20.GlActiveTexture(GLES20.GlTexture2);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _mvRefX[flight * 3 + 1]); // Warp 采 L1 精化层（分图）
            GLES20.GlUniform1i(_warpLocMvX, 2);
            GLES20.GlActiveTexture(GLES20.GlTexture3);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _mvRefY[flight * 3 + 1]);
            GLES20.GlUniform1i(_warpLocMvY, 3);
            GLES20.GlActiveTexture(GLES20.GlTexture4);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _rel0[flight]);
            GLES20.GlUniform1i(_warpLocRel, 4); // vc84 刀二：可靠度网格（角点 MV 乘 rel，0=无补偿混合兜底）
            GLES20.GlUniform2f(_warpLocSrcSize, _srcW, _srcH);
            GLES20.GlUniform2f(_warpLocGridSize, GridW(1), GridH(1));
            GLES20.GlUniform1f(_warpLocMvScale, _scaleDiv * 2f); // L1 texel → 源像素（=ME 降档档位×2，动态）
            GLES20.GlUniform1f(_warpLocAlpha, alpha);
            // 顶点着色器 uTexMatrix 恒等（捕获纹理已正立，warp 直采 UV；vc70 修：漏设=零矩阵病）
            _identityBuf.Clear();
            _identityBuf.Put(IdentityMatrix);
            _identityBuf.Position(0);
            GLES20.GlUniformMatrix4fv(_warpLocTexMatrix, 1, false, _identityBuf);
            GLES20.GlGetError(); // vc118 刀3：清历史错误位，只认本次出画的新错
            _drawQuad();
            int err = GLES20.GlGetError();
            if (err != 0)
            {
                // vc118 刀3（闪黑保底）：出池 GL 错误=池帧内容不可信（黑池帧上屏=闪黑病源之一），
                // 弃本帧回执 false，调用方不贴出——宁少一拍插帧，不放黑帧上屏。
                AuraLog.Sink?.Invoke($"[Aura] MEMC warp 出池 GlGetError=0x{err:X}，弃本帧（防黑池帧上屏）");
                GLES20.GlBindFramebuffer(GlFramebuffer, 0);
                return false;
            }
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);
            GLES31.GlMemoryBarrier(GLES31.GlTextureFetchBarrierBit);
            LastWarpMs = Environment.TickCount64 - start;
            return true;
        }
        catch (Exception ex)
        {
            AuraLog.Sink?.Invoke($"[Aura] MEMC 合成异常：{ex.Message}");
            try { GLES20.GlBindFramebuffer(GlFramebuffer, 0); } catch { }
            return false;
        }
    }

    /// <summary>登记捕获纹理绑定（管线 ping-pong 后调，按飞登记，Warp 采样用；vc107 自供体搬回）。</summary>
    public void BindCapture(int flight, int prevTex, int curTex, Action drawQuad)
    {
        _prevBind[flight] = prevTex;
        _curBind[flight] = curTex;
        _drawQuad = drawQuad;
    }

    /// <summary>
    /// ME 账户读回·提交腿（渲染线程，vc85 异步核验链，WaitMe 收账后调；vc107 自供体搬回）：
    /// SAD/MV 网格 → 16×16 账户小图 → PBO ReadPixels → 挂栅栏立即返回（不等）——砍掉每对一次
    /// CPU-GPU 全管线同步点。返回 false=账户链不在班（闸降级放行，第二道合成帧核验仍守）。
    /// vc107 适配：账源采 L1 层（_mvMatchSad/_mvSmoothX/Y[flight*3+1]，L1 网格）。
    /// </summary>
    public bool BeginPairAccounts(int flight)
    {
        if (_progAccount == 0 || _acctRecFbo[flight] == 0 || _mvMatchSad[flight * 3 + 1] == 0) return false;
        try
        {
            GLES20.GlBindFramebuffer(GlFramebuffer, _acctRecFbo[flight]);
            GLES20.GlViewport(0, 0, AcctSize, AcctSize);
            GLES20.GlUseProgram(_progAccount);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _mvMatchSad[flight * 3 + 1]);
            GLES20.GlUniform1i(_acctLocSad, 0);
            GLES20.GlActiveTexture(GLES20.GlTexture1);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _mvSmoothX[flight * 3 + 1]);
            GLES20.GlUniform1i(_acctLocMvX, 1);
            GLES20.GlActiveTexture(GLES20.GlTexture2);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _mvSmoothY[flight * 3 + 1]);
            GLES20.GlUniform1i(_acctLocMvY, 2);
            GLES20.GlUniform2f(_acctLocGrid, GridW(1), GridH(1));
            // 顶点着色器 uTexMatrix 恒等（vc70 修：漏设=零矩阵，vUv 恒 (0,0)，256 点全采网格 (0,0) 块→账户恒零→闸全拦）
            _identityBuf.Clear();
            _identityBuf.Put(IdentityMatrix);
            _identityBuf.Position(0);
            GLES20.GlUniformMatrix4fv(_acctLocTexMatrix, 1, false, _identityBuf);
            _drawQuad();
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);
            // 读回入 PBO + 挂栅栏就走（vc85：不等，下一拍 Poll 收账）
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _acctRecPbo[flight]);
            GLES30.GlReadPixels(0, 0, AcctSize, AcctSize, GlRgba, GlUnsignedByte, 0);
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
            if (_acctRecFence[flight] != 0) { try { GLES30.GlDeleteSync(_acctRecFence[flight]); } catch { } }
            _acctRecFence[flight] = GLES30.GlFenceSync(GLES30.GlSyncGpuCommandsComplete, 0);
            _acctRecPending[flight] = true;
            return true;
        }
        catch
        {
            try { GLES20.GlBindFramebuffer(GlFramebuffer, 0); } catch { }
            return false; // 账户断=第一道闸降级放行，不挡插帧（第二道合成帧核验仍守）
        }
    }

    /// <summary>
    /// ME 账户读回·收账腿（渲染线程，vc85 异步核验链；vc107 自供体搬回）：0 超时查栅栏，已 signal 才
    /// MapBufferRange 读账算逐对匹配误差（0-255 亮度口径/采样）与平均矢量幅值（ME 像素）——核验闸第一道
    /// （ME 健康度）。未 signal 返回 false 保留 pending（GPU 还在算，下一拍再来）——闸在队列繁忙期照常生效，
    /// 不再 2ms 超时即放行。返回 false=未就绪/账断（闸降级放行，第二道合成帧核验仍守）。
    /// </summary>
    public bool PollPairAccounts(int flight, out float meanSad, out float meanMv)
    {
        meanSad = 0; meanMv = 0;
        if (!_acctRecPending[flight] || _acctRecFence[flight] == 0) return false;
        try
        {
            var wait = GLES30.GlClientWaitSync(_acctRecFence[flight], 0, 0);
            if (wait != GLES30.GlAlreadySignaled && wait != GLES30.GlConditionSatisfied) return false;
            GLES30.GlDeleteSync(_acctRecFence[flight]);
            _acctRecFence[flight] = 0;
            _acctRecPending[flight] = false;
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _acctRecPbo[flight]);
            var mapped = GLES30.GlMapBufferRange(GLES30.GlPixelPackBuffer, 0, _acctBuf.Length, GLES30.GlMapReadBit);
            if (mapped is Java.Nio.ByteBuffer bb)
            {
                bb.Rewind();
                bb.Get(_acctBuf);
                GLES30.GlUnmapBuffer(GLES30.GlPixelPackBuffer);
                int px = AcctSize * AcctSize;
                float accSad = 0, accMv = 0;
                for (int i = 0; i < px; i++)
                {
                    accSad += _acctBuf[i * 4] / 255f * 64f;  // 账户着色器口径：逐采样 SAD（块 SAD/64）0-255 → 还原
                    accMv += _acctBuf[i * 4 + 1] / 255f * 64f; // 矢量幅值 |mv| 0-64 ME 像素 → 还原
                }
                meanSad = accSad / px;
                meanMv = accMv / px;
            }
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
            return true;
        }
        catch
        {
            try { GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0); } catch { }
            _acctRecPending[flight] = false;
            if (_acctRecFence[flight] != 0) { try { GLES30.GlDeleteSync(_acctRecFence[flight]); } catch { } _acctRecFence[flight] = 0; }
            return false; // 账断=第一道闸降级放行，不挡插帧（第二道合成帧核验仍守）
        }
    }

    /// <summary>
    /// 块级包络核验·提交腿（vc84 刀三异步化，vc85；渲染线程，Warp 成功后调；vc107 自供体搬回）：
    /// 合成帧 vs 两真帧的 16×16 块差渲染进环槽记录 → PBO ReadPixels → 挂栅栏立即返回（不等）。
    /// 返回环槽句柄（PollSynthCheck 用）；环满（8 槽全 pending）=-1=该帧核验降级放行（fail-open，不挡产出）。
    /// </summary>
    public int BeginSynthCheck(int synthTex, int prevTex, int curTex)
    {
        if (_progBlockDiff == 0) return -1;
        try
        {
            int r = -1;
            for (int i = 0; i < BlockRecords; i++)
            {
                int slot = (_blkRecNext + i) % BlockRecords;
                if (!_blkRecPending[slot]) { r = slot; break; }
            }
            if (r < 0) return -1; // 环满=fail-open（同时未收账的合成帧数超上限）
            _blkRecNext = (r + 1) % BlockRecords;
            GLES20.GlBindFramebuffer(GlFramebuffer, _blkRecFbo[r]);
            GLES20.GlViewport(0, 0, AcctSize, AcctSize);
            GLES20.GlUseProgram(_progBlockDiff);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GLES20.GlTexture2d, synthTex);
            GLES20.GlUniform1i(_bdLocSynth, 0);
            GLES20.GlActiveTexture(GLES20.GlTexture1);
            GLES20.GlBindTexture(GLES20.GlTexture2d, prevTex);
            GLES20.GlUniform1i(_bdLocPrev, 1);
            GLES20.GlActiveTexture(GLES20.GlTexture2);
            GLES20.GlBindTexture(GLES20.GlTexture2d, curTex);
            GLES20.GlUniform1i(_bdLocCur, 2);
            _identityBuf.Clear();
            _identityBuf.Put(IdentityMatrix);
            _identityBuf.Position(0);
            GLES20.GlUniformMatrix4fv(_bdLocTexMatrix, 1, false, _identityBuf);
            _drawQuad();
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);
            // 读回入 PBO + 挂栅栏就走（vc85：不等，下一拍 Poll 收账）
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _blkRecPbo[r]);
            GLES30.GlReadPixels(0, 0, AcctSize, AcctSize, GlRgba, GlUnsignedByte, 0);
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
            if (_blkRecFence[r] != 0) { try { GLES30.GlDeleteSync(_blkRecFence[r]); } catch { } }
            _blkRecFence[r] = GLES30.GlFenceSync(GLES30.GlSyncGpuCommandsComplete, 0);
            _blkRecPending[r] = true;
            return r;
        }
        catch
        {
            try { GLES20.GlBindFramebuffer(GlFramebuffer, 0); } catch { }
            return -1; // 账断=块级闸降级放行，不挡产出（整对闸仍守）
        }
    }

    /// <summary>
    /// 块级包络核验·收账腿（vc85 异步核验链；vc107 自供体搬回）：0 超时查栅栏，已 signal 才读账，
    /// 逐块调政策 SynthBlockBad 填掩码（R=255=坏块）。返回 false=未就绪/账断（fail-open，整对闸仍守）。
    /// bad/trail/over/ghost=坏块分类账。
    /// </summary>
    public bool PollSynthCheck(int handle, byte[] mask, float alpha, out int bad, out int trail, out int over, out int ghost,
        out float dSPMean, out float dSCMean, out float dPCMean)
    {
        bad = 0; trail = 0; over = 0; ghost = 0; dSPMean = 0; dSCMean = 0; dPCMean = 0;
        Array.Clear(mask, 0, mask.Length);
        if (handle < 0 || handle >= BlockRecords || !_blkRecPending[handle] || _blkRecFence[handle] == 0) return false;
        try
        {
            var wait = GLES30.GlClientWaitSync(_blkRecFence[handle], 0, 0);
            if (wait != GLES30.GlAlreadySignaled && wait != GLES30.GlConditionSatisfied) return false;
            GLES30.GlDeleteSync(_blkRecFence[handle]);
            _blkRecFence[handle] = 0;
            _blkRecPending[handle] = false;
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _blkRecPbo[handle]);
            var mapped = GLES30.GlMapBufferRange(GLES30.GlPixelPackBuffer, 0, _blkBuf.Length, GLES30.GlMapReadBit);
            if (mapped is Java.Nio.ByteBuffer bb)
            {
                bb.Rewind();
                bb.Get(_blkBuf);
                GLES30.GlUnmapBuffer(GLES30.GlPixelPackBuffer);
                float sumSP = 0, sumSC = 0, sumPC = 0; // vc87 整帧对画闸：256 块差均值聚合（算力零增量，读回账顺手算）
                for (int i = 0; i < AcctSize * AcctSize; i++)
                {
                    float dSP = _blkBuf[i * 4];     // 0-255 均值口径（着色器已折算）
                    float dSC = _blkBuf[i * 4 + 1];
                    float dPC = _blkBuf[i * 4 + 2];
                    sumSP += dSP; sumSC += dSC; sumPC += dPC;
                    if (!AuraMemcPolicy.SynthBlockBad(dSP, dSC, dPC, alpha)) continue;
                    mask[i * 4] = 255; // R>0.5=坏块（FixFrag 掩码口径）
                    bad++;
                    switch (AuraMemcPolicy.ClassifyBlock(dSP, dSC, dPC))
                    {
                        case AuraMemcPolicy.BlockTrail: trail++; break;
                        case AuraMemcPolicy.BlockOver: over++; break;
                        default: ghost++; break;
                    }
                }
                int n = AcctSize * AcctSize;
                dSPMean = sumSP / n; dSCMean = sumSC / n; dPCMean = sumPC / n;
            }
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
            return true;
        }
        catch
        {
            try { GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0); } catch { }
            _blkRecPending[handle] = false;
            if (_blkRecFence[handle] != 0) { try { GLES30.GlDeleteSync(_blkRecFence[handle]); } catch { } _blkRecFence[handle] = 0; }
            return false; // 账断=块级闸降级放行，不挡产出（整对闸仍守）
        }
    }

    /// <summary>
    /// 坏块真帧块替换（vc84 刀三；渲染线程，PollSynthCheck 收账后调；vc107 自供体搬回）：掩码上传 →
    /// FixFrag 渲染进源分辨率 FBO——坏块取真帧（α&lt;0.5 取 prev，否则 cur=时间最近真帧），好块保留合成。
    /// vc85：prev/cur 显式传参（不依赖 _prevBind/_curBind——双飞下 Warp 位与核验位可错位，防飞位复用错账）。
    /// 返回替换结果纹理（0=替换腿不在班，调用方合成帧原样出）。
    /// </summary>
    public int FixSynth(int synthTex, int prevTex, int curTex, float alpha, byte[] mask)
    {
        if (_progFix == 0 || _fixFbo == 0 || _maskTex == 0) return 0;
        try
        {
            GLES20.GlBindTexture(GLES20.GlTexture2d, _maskTex);
            GLES20.GlTexSubImage2D(GLES20.GlTexture2d, 0, 0, 0, AcctSize, AcctSize, GlRgba, GlUnsignedByte, Java.Nio.ByteBuffer.Wrap(mask));
            GLES20.GlBindTexture(GLES20.GlTexture2d, 0);
            GLES20.GlBindFramebuffer(GlFramebuffer, _fixFbo);
            GLES20.GlViewport(0, 0, _srcW, _srcH);
            GLES20.GlUseProgram(_progFix);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GLES20.GlTexture2d, synthTex);
            GLES20.GlUniform1i(_fixLocSynth, 0);
            GLES20.GlActiveTexture(GLES20.GlTexture1);
            GLES20.GlBindTexture(GLES20.GlTexture2d, prevTex);
            GLES20.GlUniform1i(_fixLocPrev, 1);
            GLES20.GlActiveTexture(GLES20.GlTexture2);
            GLES20.GlBindTexture(GLES20.GlTexture2d, curTex);
            GLES20.GlUniform1i(_fixLocCur, 2);
            GLES20.GlActiveTexture(GLES20.GlTexture3);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _maskTex);
            GLES20.GlUniform1i(_fixLocMask, 3);
            GLES20.GlUniform1f(_fixLocAlpha, alpha);
            _identityBuf.Clear();
            _identityBuf.Put(IdentityMatrix);
            _identityBuf.Position(0);
            GLES20.GlUniformMatrix4fv(_fixLocTexMatrix, 1, false, _identityBuf);
            _drawQuad();
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);
            return _fixTex;
        }
        catch (Exception ex)
        {
            AuraLog.Sink?.Invoke($"[Aura] MEMC 坏块替换异常：{ex.Message}");
            try { GLES20.GlBindFramebuffer(GlFramebuffer, 0); } catch { }
            return 0;
        }
    }

    /// <summary>换源/降档清账（渲染线程）：纹理删净重建，程序保留（编译一次性）。</summary>
    public void Reset()
    {
        FreeTextures();
        _meW = _meH = 0;
        _pyramidSeq = 0;
        for (int f = 0; f < Flights; f++)
        {
            if (_meFence[f] != 0) { try { GLES30.GlDeleteSync(_meFence[f]); } catch { } _meFence[f] = 0; }
            DropAcctRecord(f);
        }
        for (int r = 0; r < BlockRecords; r++) DropBlkRecord(r);
    }

    private void DropAcctRecord(int f)
    {
        if (_acctRecFence[f] != 0) { try { GLES30.GlDeleteSync(_acctRecFence[f]); } catch { } _acctRecFence[f] = 0; }
        _acctRecPending[f] = false;
    }

    private void DropBlkRecord(int r)
    {
        if (_blkRecFence[r] != 0) { try { GLES30.GlDeleteSync(_blkRecFence[r]); } catch { } _blkRecFence[r] = 0; }
        _blkRecPending[r] = false;
    }

    private void FreeTextures()
    {
        try
        {
            for (int i = 0; i < _luma.Length; i++) if (_luma[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _luma[i] }, 0); _luma[i] = 0; }
            for (int i = 0; i < _mvMatchX.Length; i++)
            {
                if (_mvMatchX[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _mvMatchX[i] }, 0); _mvMatchX[i] = 0; }
                if (_mvMatchY[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _mvMatchY[i] }, 0); _mvMatchY[i] = 0; }
                if (_mvMatchSad[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _mvMatchSad[i] }, 0); _mvMatchSad[i] = 0; }
                if (_mvSmoothX[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _mvSmoothX[i] }, 0); _mvSmoothX[i] = 0; }
                if (_mvSmoothY[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _mvSmoothY[i] }, 0); _mvSmoothY[i] = 0; }
                if (_mvSmoothSad[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _mvSmoothSad[i] }, 0); _mvSmoothSad[i] = 0; }
                if (_mvRefX[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _mvRefX[i] }, 0); _mvRefX[i] = 0; }
                if (_mvRefY[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _mvRefY[i] }, 0); _mvRefY[i] = 0; }
                if (_mvRefSad[i] != 0) { GLES20.GlDeleteTextures(1, new int[] { _mvRefSad[i] }, 0); _mvRefSad[i] = 0; }
            }
            for (int f = 0; f < Flights; f++)
            {
                if (_rel0[f] != 0) { GLES20.GlDeleteTextures(1, new int[] { _rel0[f] }, 0); _rel0[f] = 0; }
                if (_acctRecTex[f] != 0) { GLES20.GlDeleteTextures(1, new int[] { _acctRecTex[f] }, 0); _acctRecTex[f] = 0; }
                if (_acctRecFbo[f] != 0) { GLES20.GlDeleteFramebuffers(1, new int[] { _acctRecFbo[f] }, 0); _acctRecFbo[f] = 0; }
                if (_acctRecPbo[f] != 0) { GLES30.GlDeleteBuffers(1, new int[] { _acctRecPbo[f] }, 0); _acctRecPbo[f] = 0; }
            }
            for (int r = 0; r < BlockRecords; r++)
            {
                if (_blkRecTex[r] != 0) { GLES20.GlDeleteTextures(1, new int[] { _blkRecTex[r] }, 0); _blkRecTex[r] = 0; }
                if (_blkRecFbo[r] != 0) { GLES20.GlDeleteFramebuffers(1, new int[] { _blkRecFbo[r] }, 0); _blkRecFbo[r] = 0; }
                if (_blkRecPbo[r] != 0) { GLES30.GlDeleteBuffers(1, new int[] { _blkRecPbo[r] }, 0); _blkRecPbo[r] = 0; }
            }
            if (_maskTex != 0) { GLES20.GlDeleteTextures(1, new int[] { _maskTex }, 0); _maskTex = 0; }
            if (_fixTex != 0) { GLES20.GlDeleteTextures(1, new int[] { _fixTex }, 0); _fixTex = 0; }
            if (_fixFbo != 0) { GLES20.GlDeleteFramebuffers(1, new int[] { _fixFbo }, 0); _fixFbo = 0; }
        }
        catch { /* GL 上下文已失等边界：随进程回收 */ }
    }

    private int GridW(int level) => Math.Max(1, (LevelW(level) + BlockPitch - 1) / BlockPitch);
    private int GridH(int level) => Math.Max(1, (LevelH(level) + BlockPitch - 1) / BlockPitch);
    private int LevelW(int level) => Math.Max(BlockSize, _meW >> level);
    private int LevelH(int level) => Math.Max(BlockSize, _meH >> level);

    /// <summary>预暖（vc118 刀4）：链建立沿先把程序编译到位——编译停顿从激活爬坡段挪到链起点，
    /// 激活沿不再吃编译重活（真机实锤：切换秒重活拖拍回调塌缩=真帧丢失病源之一）。</summary>
    public bool Prewarm(int srcW, int srcH) => Ensure(srcW, srcH);

    /// <summary>资源懒建（渲染线程）：程序编译一次、纹理按源尺寸建；尺寸账变=删净重建。
    /// 根治批：编译后追加格式族择优（先探后编）——编译过≠写得进（vc92 r8 imageStore 前科），
    /// 行为对拍实锤，不过=整链关闭回直出，兼容性问题在链外终结。</summary>
    private bool Ensure(int srcW, int srcH)
    {
        if (!_programsTried)
        {
            _programsTried = true;
            // 设备上限闸（真机实锤 2026-12-26 50V8G）：工作组线程 <64=计算腿跑不了，明确落账关链，
            // 不靠链接失败猜病根（链接错误只报「invocations exceeded」，查不出设备实际值）
            int wgLimit = WorkGroupLimit;
            if (wgLimit > 0 && wgLimit < 64)
            {
                AuraLog.Sink?.Invoke($"[Aura] MEMC 计算腿让位：设备工作组上限 {wgLimit} < 64（计算腿 8×8=64 线程），交回退腿");
                return false;
            }
            // 格式族探测（vc110 令 2026-12-30：探针只记账、不拦路）——
            // 实锤：探针自写小着色器+自建纹理与真链路不同路径，探针全挂≠真链路挂
            // （vc105~vc109 五版冤拦：真机 R32F 真链路实证约 18 对/秒，探针从未通过过=假闸）。
            // 探测矩阵只落诊断账；全挂时按 vc85 真机验证口径走 r32f 默认在班
            // （_fmtToken/_fmtInternal/_fmtFmt/_fmtType/_fmtBind 声明处默认即 r32f 一套），
            // 继续走下方真编译——真编译失败仍有 catch 兜底关链，闸只兜底不冤拦。
            if (!ProbeFormatMatrix(out string matrixLog))
            {
                AuraLog.Sink?.Invoke($"[Aura] 格式族探测全挂（只记账不拦路，按 r32f 默认在班继续真编译）：{matrixLog}");
            }
            try
            {
                _progLuma = BuildCompute(LumaDownSrc, "LumaDown", _fmtToken);   // 格式族择优后编译（限定符替换）
                _progHalf = BuildCompute(HalfDownSrc, "HalfDown", _fmtToken);
                _progMatch = BuildCompute(BlockMatchSrc, "BlockMatch", _fmtToken);
                _progMedian = BuildCompute(MedianSmoothSrc, "MedianSmooth", _fmtToken);
                _progHalfPel = BuildCompute(HalfPelRefineSrc, "HalfPelRefine", _fmtToken);
                _progRel = BuildCompute(ReliabilitySrc, "Reliability", _fmtToken);
                _progWarp = BuildRenderProgram(WarpFragSrc, "MemcWarp");
                _progAccount = BuildRenderProgram(AccountFragSrc, "MemcAccount");
                _progBlockDiff = BuildRenderProgram(BlockDiffFragSrc, "MemcBlockDiff");
                _progFix = BuildRenderProgram(FixFragSrc, "MemcFix");
                AuraLog.Sink?.Invoke($"[Aura] MEMC 计算腿编译过：十程序在班（格式={_fmtToken}），设备工作组上限 {(wgLimit > 0 ? wgLimit.ToString() : "查询失败（按 8×8=64 默认布局，未实测；链接不过=关链回直出）")}");
            }
            catch (Exception ex)
            {
                AuraLog.Sink?.Invoke($"[Aura] MEMC 程序编译失败让位回退腿：{ex.Message}");
                return false;
            }
            _lumaLocSrc = GLES20.GlGetUniformLocation(_progLuma, "uSrc");
            _lumaLocDstSize = GLES20.GlGetUniformLocation(_progLuma, "uDstSize");
            _halfLocSrc = GLES20.GlGetUniformLocation(_progHalf, "uSrc");
            _halfLocDstSize = GLES20.GlGetUniformLocation(_progHalf, "uDstSize");
            _matchLocPrev = GLES20.GlGetUniformLocation(_progMatch, "uPrev");
            _matchLocCur = GLES20.GlGetUniformLocation(_progMatch, "uCur");
            _matchLocPredX = GLES20.GlGetUniformLocation(_progMatch, "uPredX");
            _matchLocPredY = GLES20.GlGetUniformLocation(_progMatch, "uPredY");
            _matchLocGrid = GLES20.GlGetUniformLocation(_progMatch, "uGridSize");
            _matchLocRadius = GLES20.GlGetUniformLocation(_progMatch, "uRadius");
            _matchLocPrune = GLES20.GlGetUniformLocation(_progMatch, "uPrune"); // vc90 刀四
            _matchLocPredScale = GLES20.GlGetUniformLocation(_progMatch, "uPredScale");
            _medianLocMvInX = GLES20.GlGetUniformLocation(_progMedian, "uMvInX");
            _medianLocMvInY = GLES20.GlGetUniformLocation(_progMedian, "uMvInY");
            _medianLocSadIn = GLES20.GlGetUniformLocation(_progMedian, "uSadIn");
            _medianLocGrid = GLES20.GlGetUniformLocation(_progMedian, "uGridSize");
            _hpLocPrev = GLES20.GlGetUniformLocation(_progHalfPel, "uPrev");
            _hpLocCur = GLES20.GlGetUniformLocation(_progHalfPel, "uCur");
            _hpLocMvInX = GLES20.GlGetUniformLocation(_progHalfPel, "uMvInX");
            _hpLocMvInY = GLES20.GlGetUniformLocation(_progHalfPel, "uMvInY");
            _hpLocSadIn = GLES20.GlGetUniformLocation(_progHalfPel, "uSadIn");
            _hpLocGrid = GLES20.GlGetUniformLocation(_progHalfPel, "uGridSize");
            _hpLocSadSkip = GLES20.GlGetUniformLocation(_progHalfPel, "uSadSkip"); // vc90 刀三
            _warpLocTexMatrix = GLES20.GlGetUniformLocation(_progWarp, "uTexMatrix");
            _warpLocPrev = GLES20.GlGetUniformLocation(_progWarp, "uPrev");
            _warpLocCur = GLES20.GlGetUniformLocation(_progWarp, "uCur");
            _warpLocMvX = GLES20.GlGetUniformLocation(_progWarp, "uMvX");
            _warpLocMvY = GLES20.GlGetUniformLocation(_progWarp, "uMvY");
            _warpLocSrcSize = GLES20.GlGetUniformLocation(_progWarp, "uSrcSize");
            _warpLocGridSize = GLES20.GlGetUniformLocation(_progWarp, "uGridSize");
            _warpLocMvScale = GLES20.GlGetUniformLocation(_progWarp, "uMvScale");
            _warpLocAlpha = GLES20.GlGetUniformLocation(_progWarp, "uAlpha");
            _warpLocRel = GLES20.GlGetUniformLocation(_progWarp, "uRel");
            _acctLocSad = GLES20.GlGetUniformLocation(_progAccount, "uSad");
            _acctLocMvX = GLES20.GlGetUniformLocation(_progAccount, "uMvX");
            _acctLocMvY = GLES20.GlGetUniformLocation(_progAccount, "uMvY");
            _acctLocGrid = GLES20.GlGetUniformLocation(_progAccount, "uGridSize");
            _acctLocTexMatrix = GLES20.GlGetUniformLocation(_progAccount, "uTexMatrix");
            _bdLocSynth = GLES20.GlGetUniformLocation(_progBlockDiff, "uSynth");
            _bdLocPrev = GLES20.GlGetUniformLocation(_progBlockDiff, "uPrev");
            _bdLocCur = GLES20.GlGetUniformLocation(_progBlockDiff, "uCur");
            _bdLocTexMatrix = GLES20.GlGetUniformLocation(_progBlockDiff, "uTexMatrix");
            _fixLocSynth = GLES20.GlGetUniformLocation(_progFix, "uSynth");
            _fixLocPrev = GLES20.GlGetUniformLocation(_progFix, "uPrev");
            _fixLocCur = GLES20.GlGetUniformLocation(_progFix, "uCur");
            _fixLocMask = GLES20.GlGetUniformLocation(_progFix, "uMask");
            _fixLocAlpha = GLES20.GlGetUniformLocation(_progFix, "uAlpha");
            _fixLocTexMatrix = GLES20.GlGetUniformLocation(_progFix, "uTexMatrix");
        }
        if (_progWarp == 0) return false;
        // vc85 异步核验读回链懒建（尺寸无关，一次即够；vc107 自供体搬回）：账户记录按飞双份 + 块级记录环
        if (_progAccount != 0 && _acctRecFbo[0] == 0)
        {
            try
            {
                for (int f = 0; f < Flights; f++)
                    MakeAcctRecord(f, _acctRecTex, _acctRecFbo, _acctRecPbo);
                for (int r = 0; r < BlockRecords; r++)
                    MakeAcctRecord(r, _blkRecTex, _blkRecFbo, _blkRecPbo);
            }
            catch (Exception ex)
            {
                AuraLog.Sink?.Invoke($"[Aura] MEMC 账户链创建失败（核验闸降级放行）：{ex.Message}");
                _progAccount = 0;
            }
        }
        if (_meW > 0 && _srcW == srcW && _srcH == srcH) return true;
        // 尺寸账变（换源/降档）：删净重建
        FreeTextures();
        _srcW = srcW; _srcH = srcH;
        // vc78 定深管线：ME 降档档位可调（4→8），墙钟超预算自动降档自适配弱 GPU——
        // ME 本体实测 5ms（vc77 真机分段账），排队才是敌人；降档减本体+减显存双收益
        _meW = Math.Max(BlockSize * 2, srcW / _scaleDiv);
        _meH = Math.Max(BlockSize * 2, srcH / _scaleDiv);
        try
        {
            for (int s = 0; s < PyramidSets; s++)
                for (int l = 0; l < 3; l++)
                {
                    // 根治批：金字塔回 R32F（vc85 真机验证口径：计算派发写 r32f，NEAREST 采样）
                    _luma[s * 3 + l] = MakeR32fTex(LevelW(l), LevelH(l));
                }
            for (int f = 0; f < Flights; f++)
            {
                // MV 纹理仅 l=1..2 分配（L0 级无消费者），R32F 分图 X/Y/SAD 三张（vc85 真机口径）
                for (int l = 1; l < 3; l++)
                {
                    _mvMatchX[f * 3 + l] = MakeR32fTex(GridW(l), GridH(l));
                    _mvMatchY[f * 3 + l] = MakeR32fTex(GridW(l), GridH(l));
                    _mvMatchSad[f * 3 + l] = MakeR32fTex(GridW(l), GridH(l));
                    _mvSmoothX[f * 3 + l] = MakeR32fTex(GridW(l), GridH(l));
                    _mvSmoothY[f * 3 + l] = MakeR32fTex(GridW(l), GridH(l));
                    _mvSmoothSad[f * 3 + l] = MakeR32fTex(GridW(l), GridH(l));
                    _mvRefX[f * 3 + l] = MakeR32fTex(GridW(l), GridH(l));
                    _mvRefY[f * 3 + l] = MakeR32fTex(GridW(l), GridH(l));
                    _mvRefSad[f * 3 + l] = MakeR32fTex(GridW(l), GridH(l));
                }
                _rel0[f] = MakeR32fTex(GridW(1), GridH(1)); // vc84 刀二：可靠度网格（L1，按飞；vc107 随 MV 层级随行）
            }
            _maskTex = MakeByteTex(AcctSize, AcctSize);                            // vc84 刀三：坏块掩码（16×16）
            _fixTex = MakeByteTex(_srcW, _srcH);                                   // vc84 刀三：替换输出（源分辨率）
            int[] ffbo = new int[1];
            GLES20.GlGenFramebuffers(1, ffbo, 0);
            _fixFbo = ffbo[0];
            GLES20.GlBindFramebuffer(GlFramebuffer, _fixFbo);
            GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, _fixTex, 0);
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);
            return true;
        }
        catch (Exception ex)
        {
            AuraLog.Sink?.Invoke($"[Aura] MEMC 资源创建失败整链关闭：{ex.Message}");
            FreeTextures();
            _meW = 0; _meH = 0; // 黄5：失败账回滚——尺寸账已立新值，不清则下轮 Ensure 误判「尺寸未变已就绪」带残链放行
            return false;
        }
    }

    /// <summary>格式族择优探针（2026-12-30 老板令「全格式探测然后择优选路 保证能用好用 而不是直接挂」）：
    /// 按精度优先级逐格式跑行为对拍（一级=计算派发 imageStore 写常量 0.5；二级=imageLoad 读回转写 RGBA8
    /// 挂 FBO 读回对拍），取第一个全过的格式整链在班；矩阵结果一行账（过/不过+错误码），全挂返 false
    ///（调用方交回退腿 RIFE 桥，不直接摆烂）。</summary>
    private bool ProbeFormatMatrix(out string matrixLog)
    {
        var parts = new List<string>();
        foreach (var (token, internal_, fmt, type, name) in FmtFamily)
        {
            bool ok = ProbeFormat(token, internal_, fmt, type, out string detail);
            parts.Add($"{name} {(ok ? "过" : $"挂({detail})")}");
            if (ok)
            {
                _fmtToken = token; _fmtInternal = internal_; _fmtFmt = fmt; _fmtType = type; _fmtBind = internal_;
                matrixLog = $"格式族探测：{string.Join(" ", parts)}" +
                    (Array.IndexOf(FmtFamily, (token, internal_, fmt, type, name)) < FmtFamily.Length - 1
                        ? " " + string.Join(" ", FmtFamily.Skip(Array.IndexOf(FmtFamily, (token, internal_, fmt, type, name)) + 1).Select(f => f.Name + " 未试"))
                        : "") +
                    $" → 整链在班={name}";
                return true;
            }
        }
        matrixLog = $"格式族探测：{string.Join(" ", parts)} → 无可用格式";
        return false;
    }

    /// <summary>单格式行为对拍（两级探针口径不变，格式参数化）：编译过≠写得进（vc92 r8 imageStore 前科），
    /// 写读回对拍才是实锤。返回 ok=false 时 detail 带挂点与错误码。</summary>
    private static bool ProbeFormat(string token, int internalFmt, int dataFmt, int dataType, out string detail)
    {
        detail = "";
        const string ProbeWriteSrc = @"#version 310 es
precision highp float;
layout(local_size_x=4, local_size_y=4) in;
layout(binding=0, r32f) writeonly uniform highp image2D uDst;
void main() {
  imageStore(uDst, ivec2(gl_GlobalInvocationID.xy), vec4(0.5, 0.0, 0.0, 1.0));
}";
        // 二级转写：imageLoad 探所选格式读能力（主链 ME 分图读同能力），落 RGBA8 的值取自读回值
        const string ProbeReadSrc = @"#version 310 es
precision highp float;
layout(local_size_x=4, local_size_y=4) in;
layout(binding=0, r32f) readonly uniform highp image2D uSrc;
layout(binding=1, rgba8) writeonly uniform highp image2D uDst;
void main() {
  ivec2 p = ivec2(gl_GlobalInvocationID.xy);
  vec4 v = imageLoad(uSrc, p);
  imageStore(uDst, p, v);
}";
        int meTex = 0, rgba8Tex = 0, probeFbo = 0, writeProg = 0, readProg = 0;
        try
        {
            // vc109 令（2026-12-30）：探针第一道检查前先清 GL 错误管——渲染线程遗留的陈账（如 0x500）
            // 会被第一道 GlGetError 继承，R32F/RGBA8 两种不同格式同报 0x500 即冤判实锤（真失败各报各的）。
            // 探针先清管再判，隔离遗留账；guard 上限 32 防驱动异常时死循环。
            for (int drained = 0; drained < 32; drained++)
            {
                if (GLES20.GlGetError() == 0) break;
            }
            meTex = MakeProbeTex(4, 4, internalFmt, dataFmt, dataType);
            // —— 一级：计算派发写（不挂 FBO）——
            writeProg = BuildCompute(ProbeWriteSrc, "FmtProbeWrite", token);
            GLES31.GlUseProgram(writeProg);
            GLES31.GlBindImageTexture(0, meTex, 0, false, 0, GLES31.GlWriteOnly, internalFmt);
            GLES31.GlDispatchCompute(1, 1, 1);
            GLES31.GlMemoryBarrier(GLES31.GlShaderImageAccessBarrierBit | GLES31.GlTextureFetchBarrierBit);
            int err = GLES20.GlGetError();
            if (err != 0) { detail = $"一级派发写 GlGetError=0x{err:X}"; return false; }

            // —— 二级：RGBA8 挂 FBO 查完整性 + imageLoad 转写 RGBA8 + 读回对拍 ——
            int[] tex = new int[1];
            GLES20.GlGenTextures(1, tex, 0);
            rgba8Tex = tex[0];
            GLES20.GlBindTexture(GLES20.GlTexture2d, rgba8Tex);
            GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GlRgba8, 4, 4, 0, GLES20.GlRgba, GLES20.GlUnsignedByte, null);
            GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlNearest);
            GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlNearest);
            int[] fbo = new int[1];
            GLES20.GlGenFramebuffers(1, fbo, 0);
            probeFbo = fbo[0];
            GLES20.GlBindFramebuffer(GlFramebuffer, probeFbo);
            GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, rgba8Tex, 0);
            if (GLES20.GlCheckFramebufferStatus(GlFramebuffer) != GLES20.GlFramebufferComplete)
            {
                detail = "二级 RGBA8 FBO 不完整";
                return false;
            }
            readProg = BuildCompute(ProbeReadSrc, "FmtProbeRead", token);
            GLES31.GlUseProgram(readProg);
            GLES31.GlBindImageTexture(0, meTex, 0, false, 0, GLES31.GlReadOnly, internalFmt);
            GLES31.GlBindImageTexture(1, rgba8Tex, 0, false, 0, GLES31.GlWriteOnly, GlRgba8);
            GLES31.GlDispatchCompute(1, 1, 1);
            GLES31.GlMemoryBarrier(GLES31.GlShaderImageAccessBarrierBit | GLES31.GlTextureFetchBarrierBit);
            err = GLES20.GlGetError();
            if (err != 0) { detail = $"二级转写派发 GlGetError=0x{err:X}"; return false; }
            var pxBuf = Java.Nio.ByteBuffer.AllocateDirect(16)!.Order(Java.Nio.ByteOrder.NativeOrder()!); // GlReadPixels 重载只认 Buffer（vc100 同款教训）
            GLES20.GlReadPixels(0, 0, 4, 4, GLES20.GlRgba, GLES20.GlUnsignedByte, pxBuf);
            err = GLES20.GlGetError();
            if (err != 0) { detail = $"读回 GlGetError=0x{err:X}"; return false; }
            for (int i = 0; i < 16; i += 4)
            {
                float r = pxBuf.Get(i) & 0xFF, a = pxBuf.Get(i + 3) & 0xFF; // RGBA8 unorm：0.5→127.5 附近（±2 容差），α=1→255
                if (Math.Abs(r - 127.5f) > 2f || Math.Abs(a - 255f) > 2f)
                {
                    detail = $"读回值 R={r:F0} A={a:F0} ≠ 期望 128/255（imageStore/imageLoad 链路未生效）";
                    return false;
                }
            }
            return true;
        }
        catch (Exception ex)
        {
            detail = $"探针异常 {ex.Message}";
            return false;
        }
        finally
        {
            if (writeProg != 0) { try { GLES20.GlDeleteProgram(writeProg); } catch { } }
            if (readProg != 0) { try { GLES20.GlDeleteProgram(readProg); } catch { } }
            if (probeFbo != 0)
            {
                try
                {
                    GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, 0, 0);
                    GLES20.GlBindFramebuffer(GlFramebuffer, 0);
                    GLES20.GlDeleteFramebuffers(1, new int[] { probeFbo }, 0);
                }
                catch { }
            }
            if (meTex != 0) { try { GLES20.GlDeleteTextures(1, new int[] { meTex }, 0); } catch { } }
            if (rgba8Tex != 0) { try { GLES20.GlDeleteTextures(1, new int[] { rgba8Tex }, 0); } catch { } }
        }
    }

    /// <summary>探针用格式参数化纹理（主链 MakeR32fTex 走择优后账，探针按候选格式现建现删）。</summary>
    private static int MakeProbeTex(int w, int h, int internalFmt, int dataFmt, int dataType)
    {
        int[] tex = new int[1];
        GLES20.GlGenTextures(1, tex, 0);
        GLES20.GlBindTexture(GLES20.GlTexture2d, tex[0]);
        GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, internalFmt, w, h, 0, dataFmt, dataType, null);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlNearest);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlNearest);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapS, GLES20.GlClampToEdge);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapT, GLES20.GlClampToEdge);
        GLES20.GlBindTexture(GLES20.GlTexture2d, 0);
        return tex[0];
    }

    /// <summary>ME 计算纹理（格式族择优后落定：R32F 真机验证口径，RGBA16F/RG16F 半浮点降档同语义；
    /// NEAREST 采样口径不变）。</summary>
    private static int MakeR32fTex(int w, int h)
    {
        int[] tex = new int[1];
        GLES20.GlGenTextures(1, tex, 0);
        GLES20.GlBindTexture(GLES20.GlTexture2d, tex[0]);
        GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, _fmtInternal, w, h, 0, _fmtFmt, _fmtType, null);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlNearest);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlNearest);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapS, GLES20.GlClampToEdge);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapT, GLES20.GlClampToEdge);
        GLES20.GlBindTexture(GLES20.GlTexture2d, 0);
        return tex[0];
    }

    /// <summary>RGBA8 字节纹理（vc84 刀三：掩码/替换输出；NEAREST 采样——掩码逐块查表，替换输出恒等拷贝）。</summary>
    private static int MakeByteTex(int w, int h)
    {
        int[] tex = new int[1];
        GLES20.GlGenTextures(1, tex, 0);
        GLES20.GlBindTexture(GLES20.GlTexture2d, tex[0]);
        GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, w, h, 0, GlRgba, GlUnsignedByte, null);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlNearest);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlNearest);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapS, GLES20.GlClampToEdge);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapT, GLES20.GlClampToEdge);
        GLES20.GlBindTexture(GLES20.GlTexture2d, 0);
        return tex[0];
    }

    /// <summary>建一套核验读回记录（vc85 异步核验链；vc107 自供体搬回）：16×16 RGBA8 纹理
    /// （NEAREST+ClampToEdge，MakeByteTex 口径）+ FBO 挂接 + PBO GlStreamRead 读回缓冲。
    /// 账户记录按飞、块级记录按环槽，共用此配方。</summary>
    private static void MakeAcctRecord(int idx, int[] texArr, int[] fboArr, int[] pboArr)
    {
        texArr[idx] = MakeByteTex(AcctSize, AcctSize);
        int[] fbo = new int[1];
        GLES20.GlGenFramebuffers(1, fbo, 0);
        fboArr[idx] = fbo[0];
        GLES20.GlBindFramebuffer(GlFramebuffer, fboArr[idx]);
        GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, texArr[idx], 0);
        GLES20.GlBindFramebuffer(GlFramebuffer, 0);
        int[] pbo = new int[1];
        GLES30.GlGenBuffers(1, pbo, 0);
        pboArr[idx] = pbo[0];
        GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, pboArr[idx]);
        GLES30.GlBufferData(GLES30.GlPixelPackBuffer, AcctSize * AcctSize * 4, null, GLES30.GlStreamRead);
        GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
    }

    /// <summary>建单帧金字塔（L0 亮度提取自 RGBA8 捕获，L1/L2 逐层对半；baseIdx=套基址：套 s 的层组基址=s*3）。
    /// 根治批：L0/L1/L2 全走计算派发写 R32F（vc85 真机验证口径）。</summary>
    private void BuildPyramid(int captureTex, int baseIdx)
    {
        DispatchLuma(captureTex, baseIdx, LevelW(0), LevelH(0));
        DispatchHalf(_luma[baseIdx], baseIdx + 1, LevelW(1), LevelH(1));
        DispatchHalf(_luma[baseIdx + 1], baseIdx + 2, LevelW(2), LevelH(2));
    }

    private void DispatchLuma(int srcTex, int dstIdx, int dstW, int dstH)
    {
        GLES20.GlUseProgram(_progLuma); // 派发前显式绑程序：uniform 与派发都作用于当前程序（残留程序=静默错账）
        int gw = (dstW + 7) / 8, gh = (dstH + 7) / 8;
        GLES20.GlActiveTexture(GLES20.GlTexture0);
        GLES20.GlBindTexture(GLES20.GlTexture2d, srcTex);
        GLES20.GlUniform1i(_lumaLocSrc, 0);
        GLES20.GlUniform2f(_lumaLocDstSize, dstW, dstH);
        GLES31.GlBindImageTexture(1, _luma[dstIdx], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        GLES31.GlDispatchCompute(gw, gh, 1);
        GLES31.GlMemoryBarrier(GLES31.GlShaderImageAccessBarrierBit | GLES31.GlTextureFetchBarrierBit); // 后续计算腿采样本层
    }

    private void DispatchHalf(int srcTex, int dstIdx, int dstW, int dstH)
    {
        GLES20.GlUseProgram(_progHalf);
        int gw = (dstW + 7) / 8, gh = (dstH + 7) / 8;
        GLES20.GlActiveTexture(GLES20.GlTexture0);
        GLES20.GlBindTexture(GLES20.GlTexture2d, srcTex);
        GLES20.GlUniform1i(_halfLocSrc, 0);
        GLES20.GlUniform2f(_halfLocDstSize, dstW, dstH);
        GLES31.GlBindImageTexture(1, _luma[dstIdx], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        GLES31.GlDispatchCompute(gw, gh, 1);
        GLES31.GlMemoryBarrier(GLES31.GlShaderImageAccessBarrierBit | GLES31.GlTextureFetchBarrierBit);
    }

    /// <summary>单层块匹配（粗层预测子上采样 ×2，候选按 64 线程分片，共享内存归约取最优；vc85 按飞+按套）。
    /// 根治批：预测子显式采 _mvSmoothX/Y[上层]（R32F 分图），输出 X/Y/SAD 三张 R32F。</summary>
    private void MatchLevel(int flight, int prevSet, int curSet, int level, float predScale)
    {
        GLES20.GlUseProgram(_progMatch); // 派发前显式绑程序（同 DispatchLuma 口径）
        int gw = GridW(level), gh = GridH(level);
        GLES20.GlActiveTexture(GLES20.GlTexture0);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _luma[prevSet * 3 + level]); // prev 层
        GLES20.GlUniform1i(_matchLocPrev, 0);
        GLES20.GlActiveTexture(GLES20.GlTexture1);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _luma[curSet * 3 + level]); // cur 层
        GLES20.GlUniform1i(_matchLocCur, 1);
        if (predScale > 0f)
        {
            // 预测子显式采平滑层（精化层仅 L1 有且 Warp 直采，级联内不再回退分支）
            GLES20.GlActiveTexture(GLES20.GlTexture2);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _mvSmoothX[flight * 3 + level + 1]); // 上层平滑输出
            GLES20.GlUniform1i(_matchLocPredX, 2);
            GLES20.GlActiveTexture(GLES20.GlTexture3);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _mvSmoothY[flight * 3 + level + 1]);
            GLES20.GlUniform1i(_matchLocPredY, 3);
        }
        GLES31.GlBindImageTexture(4, _mvMatchX[flight * 3 + level], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        GLES31.GlBindImageTexture(5, _mvMatchY[flight * 3 + level], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        GLES31.GlBindImageTexture(6, _mvMatchSad[flight * 3 + level], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        GLES20.GlUniform2f(_matchLocGrid, gw, gh);
        GLES20.GlUniform1i(_matchLocRadius, SearchRadius[level]);
        GLES20.GlUniform1i(_matchLocPrune, level == 2 ? 1 : 0); // vc90 刀四：粗层两段剪枝
        GLES20.GlUniform1f(_matchLocPredScale, predScale);
        GLES31.GlDispatchCompute((gw + 7) / 8, (gh + 7) / 8, 1);
        GLES31.GlMemoryBarrier(GLES31.GlShaderImageAccessBarrierBit | GLES31.GlTextureFetchBarrierBit);
    }

    /// <summary>单层矢量中值平滑（vc84 刀一，ANVIL med_gauss 配方）：3×3 邻域逐分量中值替代
    /// 均值+lambda 收缩——锁错离群 MV 被中值直接剔除；块边界的高斯平滑角色由 Warp 端 mvAt
    /// 手工双线性插值承担（ANVIL 链同构）。根治批：R32F 分图进出，中心块 SAD 随第三图透传。</summary>
    private void MedianLevel(int flight, int level)
    {
        GLES20.GlUseProgram(_progMedian); // 派发前显式绑程序（同 DispatchLuma 口径）
        int gw = GridW(level), gh = GridH(level);
        GLES20.GlActiveTexture(GLES20.GlTexture0);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _mvMatchX[flight * 3 + level]);
        GLES20.GlUniform1i(_medianLocMvInX, 0);
        GLES20.GlActiveTexture(GLES20.GlTexture1);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _mvMatchY[flight * 3 + level]);
        GLES20.GlUniform1i(_medianLocMvInY, 1);
        GLES20.GlActiveTexture(GLES20.GlTexture2);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _mvMatchSad[flight * 3 + level]);
        GLES20.GlUniform1i(_medianLocSadIn, 2);
        GLES31.GlBindImageTexture(3, _mvSmoothX[flight * 3 + level], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        GLES31.GlBindImageTexture(4, _mvSmoothY[flight * 3 + level], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        GLES31.GlBindImageTexture(5, _mvSmoothSad[flight * 3 + level], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        GLES20.GlUniform2f(_medianLocGrid, gw, gh);
        GLES31.GlDispatchCompute((gw + 7) / 8, (gh + 7) / 8, 1);
        GLES31.GlMemoryBarrier(GLES31.GlShaderImageAccessBarrierBit | GLES31.GlTextureFetchBarrierBit);
    }

    /// <summary>单层半像素精化（vc89 质量刀）：中值平滑 MV ±0.5 ME 像素九候选重排 SAD（双线性亮度采样），
    /// 精化输出 _mvRef[level]；Warp 采 L1 精化层（手工双线性兑现半像素）。
    /// 根治批：R32F 分图进出（X/Y/SAD）。</summary>
    private void RefineLevel(int flight, int level, int prevSet, int curSet)
    {
        GLES20.GlUseProgram(_progHalfPel);
        int gw = GridW(level), gh = GridH(level);
        GLES20.GlActiveTexture(GLES20.GlTexture0);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _luma[prevSet * 3 + level]); // prev 层
        GLES20.GlUniform1i(_hpLocPrev, 0);
        GLES20.GlActiveTexture(GLES20.GlTexture1);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _luma[curSet * 3 + level]); // cur 层
        GLES20.GlUniform1i(_hpLocCur, 1);
        GLES20.GlActiveTexture(GLES20.GlTexture2);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _mvSmoothX[flight * 3 + level]);
        GLES20.GlUniform1i(_hpLocMvInX, 2);
        GLES20.GlActiveTexture(GLES20.GlTexture3);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _mvSmoothY[flight * 3 + level]);
        GLES20.GlUniform1i(_hpLocMvInY, 3);
        GLES20.GlActiveTexture(GLES20.GlTexture4);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _mvSmoothSad[flight * 3 + level]);
        GLES20.GlUniform1i(_hpLocSadIn, 4);
        GLES31.GlBindImageTexture(5, _mvRefX[flight * 3 + level], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        GLES31.GlBindImageTexture(6, _mvRefY[flight * 3 + level], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        GLES31.GlBindImageTexture(7, _mvRefSad[flight * 3 + level], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        // vc90 刀三：按需跳精化——匹配 SAD 近静止阈（均值 <1/255）=块内容两帧几乎不变，精化改变不了结局
        GLES20.GlUniform1f(_hpLocSadSkip, 0.25f);            // 64 采样和 <0.25 = 均值 <1/255，近静止
        GLES20.GlUniform2f(_hpLocGrid, gw, gh);
        GLES31.GlDispatchCompute((gw + 7) / 8, (gh + 7) / 8, 1);
        GLES31.GlMemoryBarrier(GLES31.GlShaderImageAccessBarrierBit | GLES31.GlTextureFetchBarrierBit);
    }

    /// <summary>L1 可靠度网格派发（vc84 刀二，ANVIL prealign_v2 公式；vc107 随 MV 层级随行 L1）：
    /// rel=exp(−2×(0.7×SAD归一+0.3×MV离群归一))，SAD 归一顶 16（与整对闸绝对顶同源）、
    /// MV 离群归一顶 16 ME 像素（1 块距）——Warp 采样收缩角点 MV。</summary>
    private void DispatchReliability(int flight)
    {
        GLES20.GlUseProgram(_progRel); // 派发前显式绑程序（同 DispatchLuma 口径）
        int gw = GridW(1), gh = GridH(1);
        GLES20.GlActiveTexture(GLES20.GlTexture0);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _mvSmoothX[flight * 3 + 1]);
        GLES20.GlUniform1i(GLES20.GlGetUniformLocation(_progRel, "uMvX"), 0);
        GLES20.GlActiveTexture(GLES20.GlTexture1);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _mvSmoothY[flight * 3 + 1]);
        GLES20.GlUniform1i(GLES20.GlGetUniformLocation(_progRel, "uMvY"), 1);
        GLES20.GlActiveTexture(GLES20.GlTexture2);
        GLES20.GlBindTexture(GLES20.GlTexture2d, _mvMatchSad[flight * 3 + 1]);
        GLES20.GlUniform1i(GLES20.GlGetUniformLocation(_progRel, "uSad"), 2);
        GLES31.GlBindImageTexture(3, _rel0[flight], 0, false, 0, GLES31.GlWriteOnly, _fmtBind);
        GLES20.GlUniform2f(GLES20.GlGetUniformLocation(_progRel, "uGridSize"), gw, gh);
        GLES20.GlUniform1f(GLES20.GlGetUniformLocation(_progRel, "uSadTop"), 16f);
        GLES20.GlUniform1f(GLES20.GlGetUniformLocation(_progRel, "uDevTop"), 16f);
        GLES31.GlDispatchCompute((gw + 7) / 8, (gh + 7) / 8, 1);
        GLES31.GlMemoryBarrier(GLES31.GlShaderImageAccessBarrierBit | GLES31.GlTextureFetchBarrierBit);
    }

    /// <summary>计算程序编译（格式族参数化：源串 r32f 限定符编译期替换为所选格式——
    /// 探针按候选格式替换，主链按择优结果替换；语义口径见 FmtFamily 低格式精度重核注）。</summary>
    private static int BuildCompute(string src, string name, string? fmtToken = null)
    {
        if (fmtToken is not null) src = src.Replace(", r32f)", $", {fmtToken})");
        int shader = GLES20.GlCreateShader(GLES31.GlComputeShader);
        GLES20.GlShaderSource(shader, src);
        GLES20.GlCompileShader(shader);
        int[] ok = new int[1];
        GLES20.GlGetShaderiv(shader, GLES20.GlCompileStatus, ok, 0);
        if (ok[0] == 0)
        {
            var log = GLES20.GlGetShaderInfoLog(shader);
            GLES20.GlDeleteShader(shader);
            throw new InvalidOperationException($"{name} 编译失败：{log}");
        }
        int prog = GLES20.GlCreateProgram();
        GLES20.GlAttachShader(prog, shader);
        GLES20.GlLinkProgram(prog);
        int[] linked = new int[1];
        GLES20.GlGetProgramiv(prog, GLES20.GlLinkStatus, linked, 0);
        if (linked[0] == 0)
        {
            var log = GLES20.GlGetProgramInfoLog(prog);
            GLES20.GlDeleteProgram(prog);
            throw new InvalidOperationException($"{name} 链接失败：{log}");
        }
        GLES20.GlDeleteShader(shader);
        return prog;
    }

    private static int BuildRenderProgram(string fragSrc, string name)
    {
        int vs = GLES20.GlCreateShader(GLES20.GlVertexShader);
        GLES20.GlShaderSource(vs, AuraShaders.VertexSrc);
        GLES20.GlCompileShader(vs);
        int fs = GLES20.GlCreateShader(GLES20.GlFragmentShader);
        GLES20.GlShaderSource(fs, fragSrc);
        GLES20.GlCompileShader(fs);
        int[] ok = new int[1];
        GLES20.GlGetShaderiv(vs, GLES20.GlCompileStatus, ok, 0);
        bool vsOk = ok[0] != 0;
        GLES20.GlGetShaderiv(fs, GLES20.GlCompileStatus, ok, 0);
        bool fsOk = ok[0] != 0;
        if (!vsOk || !fsOk)
        {
            var log = (vsOk ? string.Empty : "VS:" + GLES20.GlGetShaderInfoLog(vs)) + (fsOk ? string.Empty : "FS:" + GLES20.GlGetShaderInfoLog(fs));
            GLES20.GlDeleteShader(vs);
            GLES20.GlDeleteShader(fs);
            throw new InvalidOperationException($"{name} 编译失败：{log}");
        }
        int prog = GLES20.GlCreateProgram();
        GLES20.GlAttachShader(prog, vs);
        GLES20.GlAttachShader(prog, fs);
        GLES20.GlLinkProgram(prog);
        int[] linked = new int[1];
        GLES20.GlGetProgramiv(prog, GLES20.GlLinkStatus, linked, 0);
        if (linked[0] == 0)
        {
            var log = GLES20.GlGetProgramInfoLog(prog);
            GLES20.GlDeleteProgram(prog);
            throw new InvalidOperationException($"{name} 链接失败：{log}");
        }
        GLES20.GlDeleteShader(vs);
        GLES20.GlDeleteShader(fs);
        return prog;
    }

    private const int GlFramebuffer = 0x8D40;
    private const int GlColorAttachment0 = 0x1909; // GL_COLOR_ATTACHMENT0
    private const int GlRgba = 0x1908;             // GL_RGBA
    private const int GlUnsignedByte = 0x1401;     // GL_UNSIGNED_BYTE
    private const int GlR32f = 0x822E;             // GL_R32F（vc85 真机验证口径）
    private const int GlRgba8 = 0x8051;            // GL_RGBA8（探针落地格式；绑定无 GlRgba8，本地常量同口径）
    private const int GlRed = 0x1903;              // GL_RED
    private const int GlFloat = 0x1406;            // GL_FLOAT
    private const int GlRgba16f = 0x881A;          // GL_RGBA16F
    private const int GlHalfFloat = 0x8D61;        // GL_HALF_FLOAT

    // —— 格式族择优（2026-12-30 老板令「全格式探测然后择优选路 保证能用好用 而不是直接挂」）——
    // 精度优先级排序，逐个跑行为对拍（写读回对拍实锤，编译过≠写得进），取第一个全过的格式整链在班；
    // 探测矩阵结果一行账（每个格式过/不过+错误码），全挂且 RIFE 桥也不可用才关链，关链账写清各格式挂在哪。
    private static readonly (string Token, int Internal, int Fmt, int Type, string Name)[] FmtFamily =
    {
        ("r32f",    GlR32f,    GlRed,           GlFloat,                 "R32F"),
        ("rgba16f", GlRgba16f, GLES20.GlRgba,   GlHalfFloat,             "RGBA16F"),
        ("rg16f",   GLES30.GlRg16f, GLES30.GlRg, GlHalfFloat,            "RG16F"),
        ("rgba8",   GlRgba8,   GLES20.GlRgba,   GLES20.GlUnsignedByte,   "RGBA8"),
        ("r8",      GLES30.GlR8, GlRed,         GLES20.GlUnsignedByte,   "R8"),
    };

    // 所选格式账（探测后落定；默认 R32F=vc85 真机验证口径）
    private static string _fmtToken = "r32f";  // GLSL image format 限定符（着色器源编译期替换）
    private static int _fmtInternal = GlR32f;  // glTexImage2D internalformat
    private static int _fmtFmt = GlRed;        // glTexImage2D format
    private static int _fmtType = GlFloat;     // glTexImage2D type
    private static int _fmtBind = GlR32f;      // BindImageTexture format

    /// <summary>低格式精度重核（老板令「好用」硬口径，宁降插帧率不降画质）：
    /// RGBA16F/RG16F 半浮点——Luma[0,1] ulp≤2^-11（SAD 64 采样和噪声≤0.016≪跳精化阈 0.25）；
    /// MV 半径≤4 像素 ulp≤0.0078≪半像素口径 0.5；SAD 和≤256 ulp=0.25 仅落大 SAD 区（该区本就退真帧），
    /// 质量闸口径不变。RGBA8/R8 8-bit unorm——SAD 和值域 [0,256] 与 MV 负值无法按既有质量闸精度承载
    ///（SAD 量化 ±1 ≫ 可靠性阈），硬套=质量闸全瞎=降画质，违反「宁降插帧率不降画质」——
    /// 8-bit 只探测落账不选路，浮点族全挂时回退腿交 RIFE 桥（本批补进电视包）。</summary>

    // —— 着色器源别名（源串在纯逻辑半边 AuraMemcShaders.cs，供编译闸引用；android 目标经此装配）——

    private const string LumaDownSrc = AuraMemcShaders.LumaDownSrc;
    private const string HalfDownSrc = AuraMemcShaders.HalfDownSrc;
    private const string BlockMatchSrc = AuraMemcShaders.BlockMatchSrc;
    private const string MedianSmoothSrc = AuraMemcShaders.MedianSmoothSrc;
    private const string HalfPelRefineSrc = AuraMemcShaders.HalfPelRefineSrc;
    private const string ReliabilitySrc = AuraMemcShaders.ReliabilitySrc;
    private const string WarpFragSrc = AuraMemcShaders.WarpFragSrc;
    private const string AccountFragSrc = AuraMemcShaders.AccountFragSrc;
    private const string BlockDiffFragSrc = AuraMemcShaders.BlockDiffFragSrc;
    private const string FixFragSrc = AuraMemcShaders.FixFragSrc;
}
