using System;
using System.Runtime.InteropServices;
using System.Threading;
using Android.Graphics;
using Android.Runtime;
using Android.Views;
using Android.Opengl;


namespace TaoAura.Video;

/// <summary>
/// TaoAura 视频管线（方案 07-1 接入点）：内核渲染输出之后、上屏之前——
/// SurfaceTexture 拿到帧、经 GPU 着色器处理再合成。与内核解耦，换内核不影响引擎。
/// 结构：解码器 → 中间面（OES 纹理）→ 统计通道（16x16 FBO，每 15 帧一次，省电）
/// → 映射着色器 → 输出面（壳层 TextureView 面，热态换面同内核口径）。
/// 功耗预算（07-1）：GPU 着色器实现；统计降频；超预算由引擎看门狗降级。
/// </summary>
internal sealed partial class AuraVideoPipeline : IAuraVideoSink
{
    // GL/EGL 原生常量（用原始值避开绑定名差异）
    private const int GlTextureExternalOes = 0x8D65;
    private const int GlFramebuffer = 0x8D40;
    private const int GlFramebufferBinding = 0x8CA6; // v22 拆分管：保存/恢复调用方目标 FBO
    private const int GlViewportConst = 0x0BA2;      // v22 拆分管：保存/恢复调用方视口
    private const int GlColorAttachment0 = 0x8CE0;
    private const int GlColorBufferBit = 0x4000;
    private const int GlTriangleStrip = 5; // vc30热修：0x0005=GL_TRIANGLE_STRIP，旧值4=GL_TRIANGLES（4顶点只出第一个三角形=真机斜裁楔形根因）
    private const int GlRgba = 0x1908;
    private const int GlUnsignedByte = 0x1401;
    private const int GlRgba16f = 0x881A;          // 升16（老板 2026-12-08 13:4x 令）：中间纹理 RGBA16F
    private const int GlHalfFloatOes = 0x8D61;     // 升16：GLES2 半浮点类型
    private const int GlFramebufferComplete = 0x8CD5; // 升16：FBO 完整性探测（不支持 16F 自动回退）
    private const int GlArrayBuffer = 0x8892;
    private const int GlRenderer = 0x1F01;
    private const int EglSurfaceType = 0x3033;
    private const int EglPbufferBit = 0x0001;
    private const int EglWindowBit = 0x0004; // vc166 刀②：窗口位——输出面是窗口面，配置必须带窗口能力
    private const int EglNone = 0x3038;
    private const int EglRedSize = 0x3024;    // ⑫10-bit：R 分量最小尺寸
    private const int EglGreenSize = 0x3023;  // ⑫10-bit：G 分量最小尺寸
    private const int EglBlueSize = 0x3022;   // ⑫10-bit：B 分量最小尺寸
    private const int EglAlphaSize = 0x3021;  // ⑫10-bit：A 分量最小尺寸（RGBA1010102）
    private const int EglExtensions = 0x3055;                       // ⑫三级择路：扩展串查询
    private const int EglColorComponentType = 0x333B;               // ⑫16F：分量类型属性（EGL_EXT_pixel_format_float）
    private const int EglColorComponentTypeFloat = 0x333D;          // ⑫16F：浮点分量类型值
    private const int EglContextClientVersion = 0x3098;
    private const int EglWidth = 0x3057;
    private const int EglHeight = 0x3056;
    private const int EglGlColorspace = 0x309D;              // ⑬真 HDR：EGL_GL_COLORSPACE
    private const int EglGlColorspaceBt2020Pq = 0x3340;      // ⑬真 HDR：BT2020_PQ 色彩空间（EGL_EXT_gl_colorspace_bt2020_pq）

    // 统计通道分辨率（变化分通道用：读回链与采样链分离，16x16 读回小图 1KB/次）
    private readonly int _statsSize;
    private const int StatsReadSize = 16;  // 全局参数读回小图（1KB/次，与采样图分辨率解耦）

    // 加工站工作尺寸（老板 2026-12-04 令「源是多少就以多少输入」）：跟源走，宿主经引擎灌入视频真实宽高，
    // 渲染线程下一帧应用并重建加工资源；源尺寸未到账前兜底 320x180（旧口径，首帧尺寸账到手即换）。
    // OES→源尺寸 FBO 全纹理映射（纵横比守恒），站吃原生分辨率不再丢源素质。
    private const int FxFallbackW = 320, FxFallbackH = 180;
    private int _fxW = FxFallbackW, _fxH = FxFallbackH;
    private int _pendingFxW, _pendingFxH;   // 宿主线程灌入，渲染线程应用
    private bool _fxSizeDirty;
    private bool _fxSourceReset;            // 换源沿账（vc87）：内核装载/预装接棒沿置真，渲染线程下一帧整链清账
    private long _fxOutBytes;               // 内核输出缓冲字节数（源×4 口径，模型固定 4 倍上采样）
    private bool _fxOversize;               // 内存保护账：源×4 输出超限不喂站（读数注明，帧直通）
    // 加工输出目标（画质读数取数口，老板 12-04 令「显示加工后画面」）：
    // 2026-12-04 六条拍板令「加工目标跟设备屏幕真实分辨率走，系统实读、无人为上限，8K 也照追」——
    // 引擎 Initialize 实读屏幕真实分辨率落账（AuraVideoEngine.DisplayW/H），此处只留兜底初值。
    public static int StageOutW = 1280, StageOutH = 720;

    private readonly SurfaceTexture _texture;
    private readonly Surface _inputSurface;
    private readonly AuraTier _tier;
    private readonly Thread _thread;
    private readonly AutoResetEvent _frameEvent = new(false);
    private readonly ManualResetEvent _initDone = new(false);
    private readonly object _disposeLock = new();

    // ③出画节拍器（2026-12-13 老板令「出画跟屏刷新锁死、每帧固定占拍严格循环」，兼容做法不挑屏不插帧）：
    // Choreographer 独立线程每 vsync 置 _vsyncTick 并记拍点；vsync 在班时渲染循环只等 vsync 拍出画
    // （帧沿只置账不唤醒渲染，出画时刻锁死到屏刷新沿），出画判据改 PTS 槽位——同槽重复帧不出画（屏保持），
    // 新槽才真出画；PTS 不可用/无 vsync 退回原帧沿直出。
    private readonly AutoResetEvent _vsyncTick = new(false);
    private long _vsyncGen;                                // 拍新鲜度账：每真拍推进一号（滞留拍不推进，防出画相位被拽离刷新沿）
    private long _lastVsyncNs;                             // 最近 vsync 拍点（Choreographer frameTimeNanos）
    private bool _vsyncSeen;                               // 收到过 vsync 才启用槽位判据
    private long _metaAnchorPts;                           // PTS 锚点（ns）
    private long _metaLastPts;                             // 上一出画帧 PTS（帧时长平滑用）
    private double _metaLastDrawnSlot = -1;                // 已出画最大槽位
    private double _metaFrameNs = 1e9 / 60.0;              // 帧时长（PTS 差 0.9/0.1 平滑）
    private double _srcFrameNs;                            // 源帧时长平滑账（整倍匹配判据用；PTS 相邻差 0.9/0.1，账随会话）
    private long _lastPtsNs;                               // 上一帧 PTS（算相邻差；0=未入账）
    private Android.OS.HandlerThread? _vsyncThread;
    private Android.OS.Handler? _vsyncHandler;
    private Android.Views.Choreographer? _choreographer;
    private MetaFrameCallback? _vsyncCallback;
    private volatile bool _metronomeWanted;   // 渲染循环判定：锁拍态才要拍（性能优化 2026-12-16：按需启停）
    private volatile bool _metronomePosted;   // 回调在班账：在班=每 vsync 一拍，停班=不占拍
    // 帧率九条（2026-12-20 老板令「全部落码」，画质效果不变铁律）：
    // 之四锁拍滞回+切换沿重锚；之五槽位账快收敛；之六 HDR面/旁路/Writer 切换去抖
    private bool _beatLockActive;             // 现行锁拍态（滞回后）：候选连续稳定 500ms 才切，防平滑账在线附近横跳
    private bool _beatLockCandidate;          // 候选锁拍态
    private long _beatLockCandidateSinceMs = -1;
    private bool _beatReanchor;               // 锁拍/直出切换沿：下个真帧强制重锚出画相位
    private int _metaFrameMismatch;           // 槽位帧时长账连续偏离计数（≥5 拍快收敛）
    private readonly bool[] _toggleWant = new bool[3];   // 切换去抖账（0=HDR面 1=旁路 2=Writer）
    private readonly long[] _toggleSinceMs = new long[3];

    // 整倍匹配判据（老板 2026-12-14 拍板）：源帧率×1–4 倍里找屏刷新率实有值，命中才锁拍匀节奏；
    // 源帧率未稳（账空）或刷新率无效=不锁，一律帧沿直出。
    // 变化分拍数分配（2026-12-21 老板令）：非整倍档（如 25帧@60Hz=2.4 拍）同样锁拍——原「2-2-3 量化
    // 顿挫」病根改由变化分账治：多出的拍给静止帧，运动帧保持紧节奏；拍比须在 1–4 拍内，超界不锁。
    private bool IsBeatLockMatched()
    {
        double frameNs = Volatile.Read(ref _srcFrameNs);
        if (frameNs <= 0) return false;
        float refresh = AuraVideoEngine.DisplayRefresh;
        if (refresh <= 0) return false;
        double fps = 1e9 / frameNs;
        for (int mult = 1; mult <= 4; mult++)
            if (System.Math.Abs(fps * mult - refresh) < 0.5) return true;
        double ratio = refresh / fps;
        return ratio >= 1.0 && ratio <= 4.0;
    }

    /// <summary>拍比整除判据（变化分旁路闸，老板令「整除时旁路」）：拍比与整数倍差 &lt;0.05 拍=整除，
    /// 原口径锁拍匀节奏（每帧固定占拍），变化分账旁路零开销。</summary>
    private bool IsBeatRatioInteger()
    {
        double frameNs = Volatile.Read(ref _srcFrameNs);
        float refresh = AuraVideoEngine.DisplayRefresh;
        if (frameNs <= 0 || refresh <= 0) return true; // 账不齐=按整除旁路（原口径，不启用占拍账）
        double ratio = refresh / (1e9 / frameNs);
        double nearest = System.Math.Round(ratio);
        return nearest >= 1 && System.Math.Abs(ratio - nearest) < 0.05;
    }

    /// <summary>锁拍滞回（之四）：候选态连续稳定 500ms 才切现行态，切换沿置重锚旗——
    /// 源帧隔抖动时平滑账在整倍线附近反复穿，原实现锁拍/直出逐帧横跳=出画相位反复跳变。</summary>
    private void UpdateBeatLock(bool rawMatched, long nowMs)
    {
        if (rawMatched != _beatLockCandidate)
        {
            _beatLockCandidate = rawMatched;
            _beatLockCandidateSinceMs = nowMs;
            return;
        }
        if (_beatLockCandidate != _beatLockActive
            && _beatLockCandidateSinceMs >= 0
            && nowMs - _beatLockCandidateSinceMs >= 500)
        {
            _beatLockActive = _beatLockCandidate;
            _beatReanchor = true; // 切换沿重锚：出画相位一次归位
        }
    }

    /// <summary>切换去抖（之六）：HDR 面/旁路/Writer 状态翻转连续稳定 500ms 才放行——
    /// 源探测抖动时反复重建窗口面=过渡期掉帧；真变化延迟 500ms 无感。</summary>
    private bool ConfirmToggle(int slot, bool want, bool current)
    {
        long nowMs = Environment.TickCount64;
        if (want == current) { _toggleSinceMs[slot] = 0; return false; }
        if (_toggleSinceMs[slot] == 0 || _toggleWant[slot] != want)
        {
            _toggleWant[slot] = want;
            _toggleSinceMs[slot] = nowMs;
            return false;
        }
        return nowMs - _toggleSinceMs[slot] >= 500;
    }

    /// <summary>变化分测算（五条之一）：每帧复用 16×16 统计小图链——OES→统计图→缩略→PBO 异步读回
    /// （1KB/帧，不强制同步），收上一拍账算帧间平均亮度差。账断（读回未就绪/换源清账）当运动帧处理，
    /// 宁可紧节奏不过占拍。渲染线程单线程调用，零分配。</summary>
    private void UpdateChangeScore()
    {
        try
        {
            if (!_changePboInit)
            {
                _changePbo = new int[1];
                GLES30.GlGenBuffers(1, _changePbo, 0);
                GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _changePbo[0]);
                GLES30.GlBufferData(GLES30.GlPixelPackBuffer, StatsPboBytes, null, GLES30.GlStreamRead);
                GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
                _changePboInit = true;
            }
            // 收上一拍账（栅栏就绪才收，未就绪沿用旧账=变化分账断一拍，可忽略）
            if (_changePboPending)
            {
                // 八刀之六：读回零等待——超时 2ms→0，未就绪沿用旧账（账断当运动帧，兜底语义已有），
                // 渲染线程不再被变化分栅栏拖住（掉帧主要可控项，实测最多 2ms/帧）
                var wait = GLES30.GlClientWaitSync(_changeFence, 0, 0);
                if (wait == GLES30.GlAlreadySignaled || wait == GLES30.GlConditionSatisfied)
                {
                    GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _changePbo![0]);
                    var mapped = GLES30.GlMapBufferRange(GLES30.GlPixelPackBuffer, 0, StatsPboBytes, GLES30.GlMapReadBit);
                    if (mapped is Java.Nio.ByteBuffer bb)
                    {
                        bb.Rewind();
                        bb.Get(_changeBuf);
                        GLES30.GlUnmapBuffer(GLES30.GlPixelPackBuffer);
                        float diff = 0;
                        int px = StatsReadSize * StatsReadSize;
                        for (int i = 0; i < px; i++)
                        {
                            float l = (0.2126f * _changeBuf[i * 4] + 0.7152f * _changeBuf[i * 4 + 1] + 0.0722f * _changeBuf[i * 4 + 2]) / 255f;
                            if (_changeHasPrev) diff += System.MathF.Abs(l - _changeLumaPrev[i]);
                            _changeLumaPrev[i] = l;
                        }
                        if (_changeHasPrev)
                        {
                            _changeScore = diff / px;               // 帧间平均亮度差（0=全静止）
                            _changeReadyMs = Environment.TickCount64;
                            // vc112 刀三：读回就绪沿补写槽位新鲜分——采集沿写入的是上一帧的分（读回滞后一拍），
                            // 切镜头帧漏拦、下一帧好帧反被拦；此处的 diff 恰为上一采集帧（stats 本拍−上拍）的分。
                            // 槽 seq 非零才补（槽已清=资源退场，不写）；补完清待补账，未就绪沿不动（下拍采集覆盖）。
                            if (_pendingScoreSlot >= 0 && _pendingScoreSlot < MemcRingSlots && _memcCapSeq[_pendingScoreSlot] != 0)
                                _memcCapScore[_pendingScoreSlot] = _changeScore;
                            _pendingScoreSlot = -1;
                        }
                        _changeHasPrev = true;
                    }
                    GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
                    GLES30.GlDeleteSync(_changeFence);
                    _changeFence = 0;
                    _changePboPending = false;
                }
                // 未就绪：沿用旧账，槽保持 pending，下拍再收
            }
            // 本拍画小图+排队读回（八刀之四重构：原始图绘制+时间混合收进 DrawRawStats，变化分/统计同帧共用一次）
            DrawRawStats();
            GLES20.GlBindFramebuffer(GlFramebuffer, _statsSmallFbo);
            GLES20.GlViewport(0, 0, StatsReadSize, StatsReadSize);
            GLES20.GlUseProgram(_copyProgram);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GLES20.GlTexture2d, _statsTex);
            GLES20.GlUniform1i(_copyLocTex, 0);
            UploadMatrix(_copyLocTexMatrix, _fxIdentity);
            DrawQuad();
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _changePbo![0]);
            GLES30.GlReadPixels(0, 0, StatsReadSize, StatsReadSize, GlRgba, GlUnsignedByte, 0);
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
            if (_changeFence != 0) GLES30.GlDeleteSync(_changeFence);
            _changeFence = GLES30.GlFenceSync(GLES30.GlSyncGpuCommandsComplete, 0);
            _changePboPending = true;
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);
        }
        catch { /* 变化分失败不挡渲染：账断当运动帧处理（紧节奏原口径） */ }
    }

    /// <summary>占拍分配（五条之一/之二；vc100 改版 老板令 2026-12-26「能拉多少拉多少」）：
    /// 锁拍态真出画沿定本帧占拍——紧节奏 floor(拍比) 拍；余拍账满 1 即多占 1 拍，运动帧同样吃余拍
    /// （变化分只作排序，不参与占拍，vc87 口径）；整除时旁路（原口径）。</summary>
    private void AllocateBeats()
    {
        if (IsBeatRatioInteger()) { _holdBeats = 0; return; } // 整除旁路：槽位判据原口径管节奏
        double frameNs = Volatile.Read(ref _srcFrameNs);
        float refresh = AuraVideoEngine.DisplayRefresh;
        if (frameNs <= 0 || refresh <= 0) { _holdBeats = 0; return; }
        double ratio = refresh / (1e9 / frameNs);
        if (ratio < 1.0 || ratio > 4.0) { _holdBeats = 0; return; }
        int baseBeats = (int)System.Math.Floor(ratio);
        _beatBudget += ratio - baseBeats;                 // 每帧零头入账
        if (_beatBudget > BeatBudgetCap) _beatBudget = BeatBudgetCap;
        int hold = baseBeats;
        if (_beatBudget >= 1.0)
        {
            hold = baseBeats + 1;                         // 余拍到点即落（运动帧不例外，出画贴满刷新率）
            _beatBudget -= 1.0;
        }
        _holdBeats = System.Math.Max(0, hold - 1);        // 出画拍本身占 1 拍，剩余为压帧账
    }

    /// <summary>换源/重锚清占拍与变化分账（PTS 回退/判据病兜底沿调用）：旧帧占拍账不挂新源。</summary>
    private void ResetBeatAccount()
    {
        _holdBeats = 0;
        _beatBudget = 0;
        _changeHasPrev = false;
        _changeScore = 1f; // 账清=当运动帧处理（紧节奏），新账就绪后再启用静止帧吸收
        _changeReadyMs = 0;
        _pendingScoreSlot = -1; // vc112 刀三：待补槽随账清（旧源槽分不挂新源）
    }


    private Surface? _pendingTarget;   // 输出面变更（渲染线程应用）
    private bool _pendingDirty;        // 换面请求旗（vc166 刀①）：区分「无请求」与「显式摘面(null)」——
                                       // 原判据把「无请求」当「摘面」，第二轮起每轮 RecreateOutSurface(null)
                                       // 自毁窗口面且永不重建（首帧后黑屏根因，真机 vc164 实锤）
    private readonly object _faceLock = new();
    private Surface? _target;          // 当前输出面
    private bool _sameFaceRebuildLogged; // vc129 一次性账：同号面强制重建首沿落账（孤儿面修复在班凭证，不刷屏）
    private volatile bool _disposed;
    private volatile bool _failed;     // 渲染线程失活旗（B15）：内核据此摘引擎真降级直出
    private bool _initOk;
    private string _initError = string.Empty;
    private readonly long _bornMs = Environment.TickCount64; // 建点时刻（首帧上屏耗时账）

    // EGL 对象（渲染线程专用，不跨线程）
    private EGLDisplay? _dpy;
    private EGLContext? _ctx;
    private EGLConfig? _config;
    private EGLSurface? _outSurface;
    private int _outW = 1, _outH = 1;
    private readonly int[] _outWq = new int[1], _outHq = new int[1]; // 出口尺寸重查缓冲（vc30横屏热修，免每帧分配）

    // GL 对象
    private int _program, _statsProgram, _oesTex, _statsTex, _statsFbo, _quadBuf;
    private int _statsSmallTex, _statsSmallFbo, _copyProgram, _copyLocTex; // 全局参数读回小图（短板补齐批五刀）
    private int _locStd, _locGamma, _locTex, _statsLocTex;
    private int _locTexMatrix, _statsLocTexMatrix; // vc167 刀④：SurfaceTexture 变换矩阵 uniform（含上下翻转）
    private int _copyLocTexMatrix; // vc30 热修 2026-12-07：拷贝通道变换矩阵（2D→2D 恒等；漏传=零矩阵 vUv 恒 0，读回单像素，全局参数乱跳）


    // 日志收口（2026-12-23 老板令「只保留必要日志，刷屏必须剔除」）：插帧链周期耗时账/慢账整组撤除，
    // 只留关键节点一次性账（预算档变化、整链关闭、桥接缺失、NEON 装载、推理失败首三次）
    private int _fxHookErrLogged;                    // 加工站插桩异常首报计数（首三次后静音）
    private int _fxWorkErrLogged;                    // 加工工作线程异常首报计数（首三次后静音）
    // 帧对判活账（三刀之一，随槽走）：采集时刻（判跨空档）与 16×16 小图变化分（判静止）


    // 读数账口（vc56 移植，vc59 精修口径）：插帧产出与输出尺寸，供引擎/壳层画质读数取数
    /// <summary>vc93 刀二（老板令「读数=正播那一秒的实际帧数」）：当前正播内容秒内实际上屏帧数
    /// （真帧出画沿＋插帧贴屏沿同账，按内容时刻分桶——滞后出画下读数跟正播内容走，不跟墙钟走）。</summary>
    public static int ContentSecFrames;
    public static long ContentSecStampMs;           // 内容秒账最近更新时刻（读数新鲜度判据）
    /// <summary>老板 2026-12-30 令「读数按分辨率显示」：超分出口实际尺寸（真帧链出画即灌），
    /// 壳层画质读数分辨率段取数口；0=本源超分未出画。</summary>
    public static int SrOutW;
    public static int SrOutH;
    public static long SrOutStampMs;                // 超分出口账最近更新时刻（读数新鲜度判据）
    private long _contentSecIndex = -1;             // 当前分桶内容秒（contentMs/1000）
    private int _contentSecFrames;                  // 当前内容秒已上屏帧数
    private int _secRealCount;                      // vc95 诊断：当前内容秒真帧出画计数
    // vc96 旧账撤（老板 2026-12-31 19:19 实锤一：收帧按解码回调到达时刻累加、翻秒沿由渲染线程在内容秒
    // 翻桶沿取走——到达窗与内容窗错位，稳定 25 帧源实读 21）。改收帧流水：回调线程只累加流水，
    // 渲染线程帧处理沿按当前内容秒分桶取走（与秒账同窗），塌缩同沿同窗记账。
    private long _recvSeq;                          // 收帧流水（解码回调线程累加）：喂帧唯一进流账
    private long _recvSeqSeen;                      // 渲染线程已分桶流水（帧处理沿推进）
    private int _secFeedCount;                      // 当前内容秒喂帧（帧处理沿分桶，与秒账同窗）
    private int _secCollapseCount;                  // vc96 诊断：当前秒采集账塌缩计数（两次处理沿间多到帧被 OES 覆写=前一帧丢失）
    private int _secCapSkip;                        // vc95 诊断：当前秒跳捕获计数（全护住=真帧未进环）
    private int _secOverwriteSkip;                  // vc95 诊断：当前秒覆写未出画真帧计数（兜底覆写=丢帧）
    private int _secLedgerFull;                     // 老板 19:19 实锤三：当前秒账本满弃真帧计数（入账败=帧未出画无账可归）
    private readonly long[] _ptsDeltaRing = new long[64]; // 老板 19:19 实锤二：PTS 相邻差环（源时间线读数用中位数抗拖尾）
    private int _ptsDeltaHead;
    private int _ptsDeltaFill;
    private long _lastCountedRealPts;               // 直出真帧出画沿 PTS 去重（同 PTS 重复出画只记一次，pacing 延后出画仍计入）
    private int _inFlightCarry;                     // vc123 在途结转（老板 19:19 实锤三「秒账行必须账平」）：在途=上一秒结转+本秒进流残差。
    // 滞后出画下真帧出画沿落后喂帧沿一个批深，按秒独立算残差=把管线排空量错记成负在途（真机 -1/-5/-10 病根）；
    // 结转后「在途」=账本在途真帧数（管线存量），守恒式逐秒闭合，<0 才是真重复记账。

    /// <summary>vc93 刀二：内容秒帧数记账（真帧出画沿/插帧贴屏沿同调，渲染线程）。</summary>
    private void CountContentSecFrame(long contentMs, bool isReal)
    {
        long sec = contentMs / 1000;
        if (sec != _contentSecIndex)
        {
            // vc94 读数刀（真机实锤：直读在数桶=半截账，秒内从低往高爬再归零）：翻秒沿把刚数完的
            // 上一秒定格为对外读数，新桶后台重数——读数永远显示上一完成秒的整数，一秒一换不跳动
            if (_contentSecIndex >= 0 && _contentSecFrames > 0)
            {
                ContentSecFrames = _contentSecFrames;
                ContentSecStampMs = Environment.TickCount64;
                EmitSecAccount();
            }
            _contentSecIndex = sec;
            _contentSecFrames = 0;
            _secRealCount = 0;
            _secFeedCount = 0;
            _secCollapseCount = 0;
            _secCapSkip = 0;
            _secOverwriteSkip = 0;
            _secLedgerFull = 0;
        }
        _contentSecFrames++;
        if (isReal) _secRealCount++;
    }

    /// <summary>源时间线读数（老板 2026-12-31 19:19 实锤二）：PTS 相邻差中位数换算帧率——滑动估计
    /// （_srcFrameNs EMA）被引擎处理时延拖尾自污染（引擎卡→帧间隔拉大→估计源帧率掉到 22，自证循环），
    /// 中位数只认多数帧的间隔，个别拖尾帧不改读数。EMA 只留给整倍匹配判据内部用，不进日志读数。</summary>
    private float DiagSrcFpsMedian()
    {
        if (_ptsDeltaFill == 0) return 0f;
        var deltas = new long[_ptsDeltaFill];
        Array.Copy(_ptsDeltaRing, deltas, _ptsDeltaFill);
        Array.Sort(deltas);
        long mid = deltas[_ptsDeltaFill / 2];
        return mid > 0 ? (float)(1e9 / mid) : 0f;
    }

    /// <summary>翻秒沿发布四本账（老板 2026-12-31 19:19 实锤三令「秒账行必须账平」）：
    /// 喂帧N/真帧出画N/插帧出画N/吞帧N（明细）/在途N（源时间线N）。进流守恒：喂帧=真帧出画+吞帧合计+在途
    /// （插帧出画是合成产出单列供产出核对，不入进流守恒——插帧帧不是收来的帧）。在途&lt;0=出画重复记账、
    /// 在途&gt;100=收帧漏账，均判账不平强制亮行；vc116 判据收敛（真机 vc115 实锤刷屏定因）：原「真帧&lt;23」
    /// 绝对阈值在低帧率源（真机源时间线 20-30、真帧 15-21）上每秒必触发=异常行刷屏失去信号价值——
    /// 改「未解释丢帧」口径：喂帧-吞帧明细-真帧出画&gt;2 才亮（丢帧没被吞帧明细解释=真异常），
    /// 账平的低帧率源不再刷屏；「插帧零产出」行口径不变（在班秒无产出=真异常）。</summary>
    private void EmitSecAccount()
    {
        float diagSrcFps = DiagSrcFpsMedian();
        int swallowed = _secCollapseCount + _secCapSkip + _secOverwriteSkip + _secLedgerFull;
        int interpOut = _contentSecFrames - _secRealCount;
        int inFlight = _inFlightCarry + _secFeedCount - _secRealCount - swallowed; // 进流守恒残差+上秒结转（vc123：在途=管线存量，插帧产出单列见 summary）
        _inFlightCarry = inFlight; // vc123：结转滚入下秒（喂过帧必有去向：真帧出画/吞帧/仍在途，跨秒守恒）
        string detail = $"（塌缩{_secCollapseCount}+跳捕获{_secCapSkip}+覆写{_secOverwriteSkip}+账满{_secLedgerFull}）";
        if (inFlight < 0 || inFlight > 100)
        {
            AuraLog.Sink?.Invoke($"[Aura] 秒账不平:喂帧{_secFeedCount}/真帧出画{_secRealCount}/插帧出画{interpOut}/吞帧{swallowed}{detail}/在途{inFlight}（源时间线{diagSrcFps:F0}）——进流守恒破，账先修平再谈归因");
            return; // 账不平=引擎账 bug，此行不可用于任何真机归因（老板 19:21 日志可信度纪律）
        }
        if (AuraMemcPolicy.SecAccountAnomaly(_secFeedCount, swallowed, _secRealCount)) // vc116：未解释丢帧才亮（吞帧明细已解释的不算异常）
            AuraLog.Sink?.Invoke($"[Aura] 秒账异常:喂帧{_secFeedCount}/真帧出画{_secRealCount}/插帧出画{interpOut}/吞帧{swallowed}{detail}/在途{inFlight}（源时间线{diagSrcFps:F0}）——未解释丢帧");
        else if (_memcLagActive && interpOut == 0)
            AuraLog.Sink?.Invoke($"[Aura] 插帧零产出:喂帧{_secFeedCount}/真帧出画{_secRealCount}/插帧出画0/吞帧{swallowed}{detail}/在途{inFlight}（源时间线{diagSrcFps:F0}）——在班秒无产出");
    }


    // ⑬真 HDR 通路：HDR 输入解码/输出编码开关 uniform（OES 版与 2D 版各一套）
    private int _locHdrIn, _locHdrOut, _fxLocHdrIn, _fxLocHdrOut;

    // HDR 输出档改道中间目标（2026-12-20 老板令「改道全链，让HDR档生效」）：直出帧经统计直通落全尺寸
    // 中间 2D，再走 Output2D 全链（SDR→PQ 编码在输出口）。RGBA8：16F 渲染目标依赖浮点配置，
    // 8 Gen3 实锤选不上（位深择路=10bit），不赌驱动；源本 SDR 8bit，中间 8bit 无精度损失。
    private int _hdrMidTex, _hdrMidFbo, _hdrMidW, _hdrMidH;
    private bool _pqExtDisp, _pqExtCli; // PQ 扩展两口落账（判档定位取证点）

    // vc127 黑屏取证与自愈（vc126 真机实锤：引擎在班、超分在跑、首帧出画沿已发，屏仍全黑——
    // 病灶锁在「GL 画到出口面」到「屏合成」之间，两嫌：①SDR→PQ 转换链真机画全黑（2026-12-20 新链，
    // 末代好版 vc26 无此链）；②PQ 面屏端合成不出。修法=出口读回小样自愈：真出画沿每 300ms 读回
    // 16x16 中心小样，连续 5 拍全黑（内容在流）→HDR 面在班即降回 SDR 面（vc26 实证路径）自愈；
    // SDR 面仍全黑=坐实 GL 产出路径病（OES 采样/栅栏），落账定病根不瞎猜。
    private bool _hdrOutBlocked;         // HDR 出口读回全黑实锤旗：真=降 SDR 面不再回 HDR
    private int _hdrBlackVotes;          // 连续全黑票数（非黑清零）
    private long _hdrCheckLastMs = -1;   // 上次读回时刻（-1=未查过，首帧即查）
    private bool _outAlphaLogged;        // vc130：出口 alpha 取证一次性账（防刷屏）

    // —— 设备自适应批（2026-12-08 老板令「所有依赖设备能力的都自适应」）——

    // ⑮ 帧率自适应 pacing：上次出画时刻（毫秒，0=未出过画）；出画间隔不足 1/刷新率×0.8 时消费帧不画
    private long _lastDrawMs;

    // ⑬ 真 HDR 通路：BT2020_PQ 扩展探测（InitGl 一次）+ 当前输出面是否 HDR（变化即重建窗口面）
    private bool _hdrOutSupported;
    // 之十一标注口路由已整体砍除（老板 2026-12-20 23:56 令「砍掉第11项所有代码，回到无 ImageWriter 走 SDR」）：
    // TCL 实锤驱动收标注不认账（SwapBuffers 连续 0x300D），属性面补位又出「只出一帧冻结」——
    // PQ 扩展全缺设备不再赌任何 HDR 补位口，SDR 源走 SDR 出画；HDR 源仍走解码直出屏（DPU 映射）。
    private volatile bool _bypassActive; // HDR 直通旁路在班旗（2026-12-20 老板令拍板）：PQ 全缺设备解码直出屏
    private bool _hdrOutActive;

    // ImageWriter 加工帧直出屏已整体砍除（老板 2026-12-20 23:56 令，见上）。
    private EGLSurface? _pbSurf;                // 统计 pbuffer（InitGl 初始挂靠）

    // ⑤呼吸感对齐（2026-12-08 老板令 21 项）：加工帧更锐/直出帧偏软的清晰度呼吸感——
    // 站开且本拍落直出帧时轻锐化补偿收窄差距；常规版无站恒零开销

    // ⑭色彩空间标记核对（2026-12-08 老板令 21 项）：传输特征与色彩空间标记配对一致性（一次性落账）
    private bool _colorPairChecked;

    // ⑰丢帧策略（2026-12-08 老板令 21 项）：pacing 连续拦截计数——达限强制出画防饿死（丢积压不丢流畅度）
    private int _pacingSkipStreak;
    private bool _dropPolicyLogged;

    // 加工站插桩（帧加工站方案 12-03，老板 17:59 令：取到帧先过站加工、出来后接音画质映射、再进内核上屏）。
    // 能力独立（老板 2026-12-04 令）：加工轨+合成轨双轨并行——读回双缓冲逐帧交替（免拷贝得 prev/cur 帧对），
    // 加工轨吃 cur 出全尺寸帧；合成轨吃 prev+cur 出中间帧二次出画（30→60 帧倍增）。
    // 渲染线程专用，懒建（首帧任一轨开或到点探测才建）；双轨全关=零建零开销，帧走原 OES 路径零差异。
    private readonly IAuraFrameStage? _frameStage;
    private int _fxProgram, _fxFbo, _fxColorTex, _fxTexOut, _fxTexFi;

    // v23 两段管（真机 P0 七修 2026-12-08，取代 v22 三趟拆分管）：Output(OES) 编译失败而 Output2D 在班时，
    // OES 路径改两段渲染——统计直通（P5 同体，真机实证可编译）拷中间 2D → Output2D 全链（VA 同体）。
    // 触发构造=采样器作函数入参（v22 台账实锤），全链已改全局采样器引用，两段管仅作编译失败后的回退。
    private bool _oesTwoStage;
    // vc41 黑屏定因修复：直出改道两段管（证据链见 DrawFrame 判据处注释）。
    // 老板 2026-12-08 18:0x 令「留啊，赶紧出包 全部销账」：两段管定版保留，临时常量闸删除，OES 直出不还原。
    // 老板令 2026-12-08 10:5x「一定没问题的放一起，可能有问题的都拆开」：直出保底通道（Tier0）——
    // 统计直通/中性拷贝两个最小程序（真机实证可编译），任何上层编译失败最终都落到这里，出画永不断。
    private bool _directOnlyMode;

    // 变化帧检测账（老板 2026-12-05 令「有变化的帧才加工」）：连续跳过帧计数（诊断留痕）

    /// <summary>变化帧判定阈值（老板 00:51 令「卡严」）：SAD 均值低于此=肉眼感知不出，复用上一加工帧。
    /// 压缩噪声典型 ≤0.3、肉眼可感 ≥1.5，取 0.8 留倍余量——宁可多加工，绝不漏肉眼可感变化。</summary>
    internal const float SrSkipDiffThreshold = 0.8f;
    private int _fxLocTex, _fxLocTexMatrix, _fxLocStd, _fxLocGamma;
    private IntPtr _fxInBufA, _fxInBufB, _fxOutBuf, _fxFiBuf;             // HGlobal：GL 读回与内核共享（零拷贝；A/B 交替=prev/cur）
    private Java.Nio.ByteBuffer? _fxInBbA, _fxInBbB, _fxOutBb, _fxFiBb;   // DirectBuffer 包装（GlReadPixels/GlTexImage2D 重载只认）
    private bool _fxReadFlip;      // 读回交替旗：false=本轮读 A（prev=B），true=本轮读 B（prev=A）
    private bool _fxPrevValid;     // 首帧无 prev，合成从第二帧起
    private bool _fxResReady;
    private readonly float[] _fxIdentity = { 1f, 0f, 0f, 0f, 0f, 1f, 0f, 0f, 0f, 0f, 1f, 0f, 0f, 0f, 0f, 1f };

    private readonly AuraRenderWatch _renderWatch = new(); // vc167 刀⑤：出口断账器（纯逻辑，控制台可模拟）
    private readonly AuraWatermark _watermark = new();     // 起播水印（2026-12-08 老板令定稿）：右下角 3 秒自动消失，纯引擎层零宿主依赖
    private readonly float[] _texMatrix = new float[16];
    private readonly int[] _prevFboScratch = new int[1];
    private Java.Nio.FloatBuffer? _texMatrixBuf; // vc167 刀④：矩阵上传缓冲（绑定只认 FloatBuffer 重载）
    private const int StatsPboBytes = StatsReadSize * StatsReadSize * 4;
    // —— 变化分拍数分配（2026-12-21 老板令五条之一/之二）——
    // 每帧测帧间变化分（复用 16×16 统计小图链，1KB PBO 异步读回，开销≈0）：拍数除不尽时多出的拍
    // 给静止帧，运动帧保持紧节奏；掉帧/迟到的停顿与补偿优先落静止帧（余拍账只花在静止帧上），
    // 运动帧节奏不打断。常开无开关（老板令「不要开关」），引擎在班档位生效，整除时旁路（原口径）。
    private int[]? _changePbo;                     // 变化分专用单槽 PBO（与统计账双槽互不干扰）
    private long _changeFence;                     // 变化分读回栅栏
    private bool _changePboPending;                // 读回账待收
    private bool _changePboInit;                   // PBO 懒建账
    private readonly byte[] _changeBuf = new byte[StatsReadSize * StatsReadSize * 4]; // 变化分读回缓冲
    private readonly float[] _changeLumaPrev = new float[StatsReadSize * StatsReadSize]; // 上一帧 16×16 亮度
    private bool _changeHasPrev;                   // 上一帧账就绪旗（首帧无分）
    private long _changeReadyMs;                   // 变化分最近就绪时刻（账断=当运动帧处理，防过占拍）
    private volatile float _changeScore;           // 帧间平均亮度差（0=全静止 … 1=全变）；账断=1
    private double _beatBudget;                    // 余拍账：拍比零头累积，只花在静止帧（封顶防长运动段无限欠账）
    private int _holdBeats;                        // 本帧剩余锁拍（>0=压帧不出画，帧保持 pending）
    private const float StaticScoreThreshold = 0.004f; // 静止帧判据：16×16 平均亮度差 <1 个灰度级≈静止
    private const double BeatBudgetCap = 4.0;      // 余拍封顶：长运动段不无限欠账（相位自校正靠帧到达）
    // 加工参数固定中性（vc55 画质档位删除令）：着色器只留转换通路，uniform 恒中性，无统计重算
    private AuraHdrUniforms _uniforms = new(1f, 1f, 1f, 0f, 0f, 0f, 2.2f);
    private bool _rawStatsDrawn;                   // 原始统计图帧内去重旗（变化分/统计同帧共用一次绘制）
    private int _frameCount;
    private volatile bool _realFramePending; // 真帧账（2026-12-08 老板令）：解码回调置位，渲染路径消费——水印时间线唯一锚点
    private volatile bool _capturePending;  // 解码帧采集账（vc80 冻面根因修）：回调置位，采集入环即清——与真帧出画账分离。
                                            // 病根：滞后激活后 outSlot 无到期帧可画→真帧旗不清→采集跟循环唤醒率（超时拍≈40-50Hz）
                                            // churn 同一帧内容→环 28 槽只装 560-700ms→帧活不到批深 1000ms 就被覆写→出画/ME 双停摆冻面
    // 帧沿/首帧沿外报（2026-12-09 病根修复）：内核帧记账与首帧出画账改吃引擎沿（IAuraVideoSink 契约）
    public event Action? FrameArrived;
    public event Action? FirstFrameOut;
    private bool _firstFrameSeenLogged; // v24 探针：解码器首次出帧落账（切分「解码器喂没喂」）
    private bool _firstOutLogged; // v24 探针：引擎首次真帧出画落账（切分「画没画、走的哪条路」）
    private long _lastHeartbeatMs = Environment.TickCount64; // 渲染线程心跳（R1）：每轮循环刷新，挂起即老化
    private int _fxBusy; // 站内在班旗（2138 班甲）：1=推理在班（忙非死，探针放宽判据；之二起由工作线程置位）
    // 帧率九条之一+二（2026-12-20 老板令「全部落码」，画质效果不变铁律）：
    // 之一读回 PBO 异步——全尺寸 GlReadPixels 落 PBO 队列下拍收（栅栏就绪才收，未就绪同步兜底保 cur 新鲜度），
    // 渲染线程不再被强制 GPU 同步拖停；之二推理挪工作线程——渲染线程只投递输入（memcpy）与贴已完成输出，
    // 结果没好按复用口径出上一加工帧（合成时间线「已就绪最高质量帧」口径不变，出画节奏不被推理耗时拖抖）。
    private int[]? _fxPbo;                       // 双槽 PBO（GlPixelPackBuffer，懒建）
    private long[]? _fxFence;                    // 每槽栅栏
    private bool[]? _fxPboPending;               // 槽内账待收旗
    private int _fxPboIdx;                       // 本拍写入槽
    private Thread? _fxWorker;                   // 推理工作线程
    private volatile bool _fxWorkQuit;
    private readonly object _fxWorkLock = new();
    private IntPtr _fxWorkIn = IntPtr.Zero;      // 待推理输入（工作线程取走清零）
    private IntPtr _fxWorkJobBuf = IntPtr.Zero;  // 在途输入缓冲（归还账用）
    private int _fxWorkInLen, _fxWorkInW, _fxWorkInH;
    private IntPtr _fxWorkOut = IntPtr.Zero;     // 已完成加工输出（渲染线程贴走清零）
    private IntPtr _fxWorkFi = IntPtr.Zero;      // 已完成合成中间帧（渲染线程贴走清零）
    private int _fxWorkOutW, _fxWorkOutH, _fxWorkFiW, _fxWorkFiH;
    private volatile bool _fxWorkHasOut, _fxWorkHasFi;
    private bool _fxWorkOutFailed;               // 工作线程加工轨失败账（渲染线程消费：本帧走原路径不复用）
    private bool _fxOutUploaded;                 // 首账前纹理未定义，复用口径以此为准
    private IntPtr _fxWorkBufA, _fxWorkBufB;     // 投递双缓冲（渲染线程 memcpy 目标）
    private bool _fxWorkBufAFree = true, _fxWorkBufBFree = true;
    private IntPtr _fxWorkerPrevBuf = IntPtr.Zero; // 工作线程自留上一输入（合成轨 prev 口径）
    private bool _fxWorkerPrevValid;
    private IntPtr _fxWorkerOutBuf = IntPtr.Zero;
    private IntPtr _fxWorkerFiBuf = IntPtr.Zero;
    private readonly AutoResetEvent _fxWorkPulse = new(false);

    public Surface InputSurface => _inputSurface;

    /// <summary>渲染线程是否已失活（B15）：内核据此摘引擎回直出，不再向死引擎出帧。</summary>
    public bool IsFailed => _failed;

    /// <summary>渲染线程心跳年龄（毫秒）（R1）：线程活着每轮 ≤100ms 刷新；EGL/Surface 阻塞挂起即持续增长，
    /// 内核探针据此识别「卡死但未抛异常」的渲染线程（IsFailed 只认异常置败，挂起期失明）。</summary>
    public long HeartbeatAgeMs => Environment.TickCount64 - Volatile.Read(ref _lastHeartbeatMs);
    public bool StageBusy => Volatile.Read(ref _fxBusy) == 1; // 2138 班甲：忙≠死，内核探针据此放宽心跳判据

    // —— 分片加工站（老板 2026-12-30 令「引擎=分片加工站」）：伸缩式片长时钟+结算账+优先图 ——
    // 无预算无档位无指标：单分片加工时钟=片长（脉冲间隔 EMA 自校准），能干下一个单元就干，
    // 时间到结算交真帧；新片新时钟不记仇（替代旧预算闸窗口降档的会话不回升口径）。
    // 引擎关=无脉冲无账零开销；任何异常只跳过不挡播放。电视编译物理剔除（vc98 剔除令口径）。
    private readonly object _stationGate = new();
    private AuraStretchClock? _stationClock;      // 当前片时钟（null=首片脉冲未到，放行口径）
    private AuraSegmentAccount? _stationAccount;  // 当前片结算账
    private int _stationSeq;                      // 片序号
    private long _lastPulseMs;                    // 上一脉冲时刻（片长自校准账）
    private double _segDurEmaMs;                  // 片长 EMA（脉冲间隔，α=0.25）

    /// <summary>分片脉冲（主线程到达）：结算上一片、开新片时钟。片长=脉冲间隔 EMA 自校准。</summary>
    private void OnSegmentPulse(object? sender, EventArgs e)
    {
        try
        {
            long now = Environment.TickCount64;
            lock (_stationGate)
            {
                if (_lastPulseMs > 0)
                {
                    double segMs = now - _lastPulseMs;
                    // 片长账防野值：单脉冲间隔夹在 [500ms, 30s] 内才进 EMA（换源/卡顿脉冲不污染片长）
                    if (segMs >= 500 && segMs <= 30000)
                        _segDurEmaMs = _segDurEmaMs <= 0 ? segMs : _segDurEmaMs + (segMs - _segDurEmaMs) * 0.25;
                }
                _lastPulseMs = now;
                _stationAccount?.Settle(); // 到点立即结算（上一片）
                _stationSeq++;
                double clockMs = _segDurEmaMs;
                _stationClock ??= new AuraStretchClock();
                _stationClock.Reset(clockMs);
                _stationAccount = new AuraSegmentAccount(_stationSeq, clockMs);
            }
        }
        catch (Exception ex)
        {
            AuraLog.Sink?.Invoke($"[Aura][站] 结算异常本片跳过：{ex.Message}"); // 打点不致命，播放永不被挡
        }
    }

    public AuraVideoPipeline(Surface target, AuraTier tier, IAuraFrameStage? frameStage = null)
    {
        _tier = tier;
        // 统计图分辨率（变化分通道用）：16×16 读回小图
        _statsSize = StatsReadSize;
        _frameStage = frameStage;
        _pendingTarget = target;
        // 沙箱仿真批（2026-12-31）：出料账本协作缝装配——账本逻辑本体在平台无关类 AuraMemcLedger（沙箱可测），
        // 管线侧只供 GPU 执行层与账目出口，行为与原内联实现逐字平移。
        _ledger.VerifyPending = i => _verifyHandle[i] >= 0 || _verifyFlight[i] >= 0;
        _ledger.TakeGateBad = i => { bool bad = _gateBad[i]; _gateBad[i] = false; return bad; };
        _ledger.FreePool = FreeMemcPool;
        _ledger.DrawInterp = idx => DrawInterpBeat(_memcPoolTex[idx]);
        _ledger.LogGate = LogGateOnce;
        _ledger.CountFrame = CountContentSecFrame;
        _ledger.OnInterpPasted = OnInterpPastedAccounting;
        _ledger.OnRealShown = slot => _memcCapDrawn[slot] = true;
        // 分片加工站脉冲（老板 2026-12-30 令）：订阅引擎分片脉冲，到点结算上一片、开新片时钟。
        // 退订在 Dispose（与渲染线程生命周期同账）。电视编译物理剔除（vc98 剔除令口径）。
        AuraVideoEngine.SegmentPulse += OnSegmentPulse;
        _pendingDirty = true; // 12-05 真机实锤（出音不出画+摘面期30秒未复挂）：构造只设目标不设请求旗，
                              // 渲染线程首轮 faceDirty=false 不建输出面且 pending 已被清空，永不复挂=黑屏。
                              // 修：构造即置换面请求旗，首轮照常 RecreateOutSurface(target) 出画。
        int[] tex = new int[1];
        GLES20.GlGenTextures(1, tex, 0);
        _oesTex = tex[0];
        // 中间面：外部 OES 纹理 + SurfaceTexture，解码器配到 _inputSurface
        _texture = new SurfaceTexture(_oesTex);
        _texture.SetOnFrameAvailableListener(new FrameListener(this));
        _inputSurface = new Surface(_texture);

        // 2026-12-16 八刀之四（老板令）：渲染线程提优先级 Normal→AboveNormal——出画线程抢调度
        // 优先于普通后台线程，降高负载下渲染拍被挤导致的出画抖动；仍 IsBackground 不阻退场。
        _thread = new Thread(RenderLoop) { Name = "AuraVideoPipeline", IsBackground = true, Priority = ThreadPriority.AboveNormal };
        _thread.Start();
        StartMetronome(); // ③出画节拍器：vsync 拍源（起不来自动退回帧沿直出）
        // 真机 P0 修（2026-12-08 04:2x 老板令「闪退+控制栏呼不起」）：挂点工厂在主线程被调（ExoPlayer 换面路径），
        // 原构造阻塞等初始化至 3 秒——v13 起着色器真编译（十来个程序含巨型 ME 着色器），真机驱动编译秒级起，
        // 主线程被卡=控制栏呼不起→ANR 闪退；且超时路径主线程 CleanupManaged 与渲染线程 InitGl 并发碰
        // SurfaceTexture/GL=原生崩溃。修：只短等 300ms 收快速失败（EGL/编译秒败仍同步降级），
        // 慢初始化立即返回挂点，成败交看门狗（B15/R1：IsFailed+心跳）收口——超时路径不再碰任何 GL/面资源。
        if (!_initDone.WaitOne(300))
        {
            return; // 慢初始化：挂点照常交付，渲染线程自会出画或置败（探针摘引擎回直出）
        }
        if (!_initOk)
        {
            _disposed = true;
            try { _thread.Join(500); } catch { }
            CleanupManaged();
            throw new InvalidOperationException($"Aura 管线初始化失败：{_initError}");
        }
    }

    public bool BypassActive => _bypassActive;

    public Action<Surface?>? BypassSwitch { get; set; }

    public void SetOutputSurface(Surface? target)
    {
        if (_disposed) return;
        lock (_faceLock) { _pendingTarget = target; _pendingDirty = true; }
        try { Interlocked.Increment(ref _vsyncGen); _frameEvent.Set(); _vsyncTick.Set(); } // 唤醒渲染线程应用换面（gen 同步推进：换面唤醒算新拍，防被新鲜度判滞留白等一拍）
        catch (ObjectDisposedException) { }
    }

    private sealed class FrameListener(AuraVideoPipeline owner) : Java.Lang.Object, SurfaceTexture.IOnFrameAvailableListener
    {
        public void OnFrameAvailable(SurfaceTexture? texture)
        {
            // 闪退收口（2026-12-09 真机实锤：出音一秒即闪退回桌面）：断流静默重连释放旧管线时，
            // SurfaceTexture 帧回调仍在途——回调线程 Set() 撞上已释放句柄=ObjectDisposedException
            // 未捕获即进程死。释放沿后退场不碰资源；Set() 竞态窗口再兜一层
            if (owner._disposed) return;
            if (!owner._firstFrameSeenLogged)
            {
                owner._firstFrameSeenLogged = true;
                // vc107 老板令：首帧探针日志撤（正常路径一次性账，不刷屏）
            }
            owner._realFramePending = true; // 真帧账（2026-12-08 老板令）：解码器真出新帧，水印时间线唯一锚点
            // 喂帧流水（老板 2026-12-31 19:19 实锤一）：回调线程只累加流水不分桶——分桶挪到渲染线程帧处理沿
            // （与秒账同窗），塌缩同沿同窗记账（原回调沿「_capturePending 即塌缩」判据平移过去，修旧双记账：
            // 跳捕获后 _capturePending 恒真，下一帧回调既记塌缩又在其处理沿记跳捕获=一帧两吞）
            Interlocked.Increment(ref owner._recvSeq);
            owner._capturePending = true;  // 采集账（vc80）：采集消费本账，出画消费真帧账，两账分离防 churn
            owner.FrameArrived?.Invoke(); // 帧到达沿（2026-12-09 病根修复）：内核帧记账改吃本沿，引擎路径不再失明
            try { owner._frameEvent.Set(); }
            catch (ObjectDisposedException) { } // 释放竞态兜底：回调在途时句柄恰好被释放，帧账已无主，静默退场
        }
    }

    // ③出画节拍器：Choreographer 须在 Looper 线程取，独立 HandlerThread 供拍，
    // DoFrame 内重排自己=每 vsync 一拍；拍点落账 + _vsyncTick 唤醒渲染循环。
    private sealed class MetaFrameCallback(AuraVideoPipeline owner) : Java.Lang.Object, Android.Views.Choreographer.IFrameCallback
    {
        public void DoFrame(long frameTimeNanos)
        {
            var c = owner._choreographer;
            if (c is null || owner._disposed) return;
            Volatile.Write(ref owner._lastVsyncNs, frameTimeNanos);
            Interlocked.Increment(ref owner._vsyncGen); // 真拍推进新鲜度账（处理期间到达的滞留拍不推进，循环据此甄别）
            owner._vsyncSeen = true;
            try { owner._vsyncTick.Set(); }
            catch (ObjectDisposedException) { } // 释放竞态兜底（同 FrameListener 口径）
            // 按需启停（性能优化 2026-12-16）：只在锁拍态续拍；直出态停班不重排，不每秒 60 次空发拍
            if (owner._metronomeWanted)
                c.PostFrameCallback(this); // 重排下一拍（严格跟屏刷新循环）
        }
    }

    private void StartMetronome()
    {
        try
        {
            _vsyncThread = new Android.OS.HandlerThread("AuraVsyncTick");
            _vsyncThread.Start();
            _vsyncHandler = new Android.OS.Handler(_vsyncThread.Looper!);
            _vsyncHandler.Post(() =>
            {
                try
                {
                    var choreographer = Android.Views.Choreographer.Instance;
                    if (choreographer is null)
                    {
                        AuraLog.Sink?.Invoke("[Aura] 节拍器：Choreographer 不可得，退回帧沿直出");
                        return;
                    }
                    _choreographer = choreographer;
                    _vsyncCallback = new MetaFrameCallback(this);
                    // 按需启停（性能优化 2026-12-16）：首拍只作探针（落 _vsyncSeen 账），不常驻重排——
                    // 渲染循环判整倍匹配后才经 UpdateMetronome 挂回调续拍，直出态零拍开销
                    choreographer.PostFrameCallback(_vsyncCallback);
                    // vc107 老板令：节拍器上线日志撤（正常路径一次性账）
                }
                catch (Exception ex)
                {
                    AuraLog.Sink?.Invoke($"[Aura] 节拍器起不来，退回帧沿直出：{ex.Message}");
                }
            });
        }
        catch (Exception ex)
        {
            AuraLog.Sink?.Invoke($"[Aura] 节拍器线程起不来，退回帧沿直出：{ex.Message}");
        }
    }

    /// <summary>节拍器按需启停（性能优化 2026-12-16）：渲染循环每拍判定——整倍匹配才挂 Choreographer
    /// 回调续拍（每 vsync 一拍），帧沿直出态摘回调停拍（原常驻每秒 60 次发拍、只有锁拍态才用=白烧）。
    /// 挂/摘经 vsync Handler 排队（Choreographer 账在其 Looper 线程），幂等：状态未变不动。</summary>
    private void UpdateMetronome(bool active)
    {
        if (_disposed) return;
        _metronomeWanted = active;
        var handler = _vsyncHandler;
        if (handler is null) return;
        if (active && !_metronomePosted)
        {
            _metronomePosted = true;
            try { handler.Post(() =>
            {
                var c = _choreographer; var cb = _vsyncCallback;
                if (c is null || cb is null || !_metronomeWanted || _disposed) return;
                try { c.PostFrameCallback(cb); } catch { /* 排队竞态无害：下一拍重判 */ }
            }); } catch { }
        }
        else if (!active && _metronomePosted)
        {
            _metronomePosted = false;
            try { handler.Post(() =>
            {
                var c = _choreographer; var cb = _vsyncCallback;
                if (c is null || cb is null) return;
                try { c.RemoveFrameCallback(cb); } catch { }
            }); } catch { }
        }
    }

    // —— 渲染线程 ——

    /// <summary>灌源视频尺寸（宿主经引擎转接内核 VideoSizeChanged；渲染线程下一帧应用并重建加工资源）。
    /// 老板 2026-12-04 令「源是多少就以多少输入」：站吃原生分辨率，不再压 320x180 丢源素质；
    /// 同令输出封顶（屏上浮半档，1.5K→2K）：源×4 超封顶时输入等比收到封顶/4，低清源仍全尺寸跟源。</summary>
    public void SetStageSourceSize(int w, int h)
    {
        if (w < 1 || h < 1) return;
        // 老板令：源是多少就以多少输入；输出封顶（屏上浮半档）——源×4 超封顶时输入等比收到封顶/4，
        // 低清源仍全尺寸跟源。真机实锤（2026-12-05 CCTV1 闪退）：1080p 源×4=7680x4320 输出缓冲
        // GPU 出口撑不住（SwapBuffers 0x300D native 崩），封顶必须在输入端成立，不能指望显示端映射。
        int capW = AuraVideoEngine.SrCapW, capH = AuraVideoEngine.SrCapH;
        if (capW > 0 && capH > 0 && ((long)w * 4 > capW || (long)h * 4 > capH))
        {
            double scale = Math.Min((double)capW / ((long)w * 4), (double)capH / ((long)h * 4));
            w = Math.Max(1, (int)(w * scale));
            h = Math.Max(1, (int)(h * scale));
        }
        lock (_faceLock)
        {
            // vc81 重建循环斩根：同尺寸不置脏——首帧沿/兜底补报重复灌同尺寸时，原写法每次都置脏
            // =ApplyStageSourceSize 整链重建（FreeStageResources+加工链清账）=真机 1-8 秒重建循环病根。
            // 尺寸真变（含启动占位 320x180→真尺寸）照旧重建。
            if (!_fxSizeDirty && _fxResReady && w == _fxW && h == _fxH) return;
            // vc83 重建检测账（老板令「检测有就处理没有就不管」）：尺寸真变才走到这（同尺寸已被上面短路），
            // 每次亮一行账带新旧尺寸——起播爬档期若频发，真机台账直接可见；尺寸没变就没有此账=爬档不重建实证。
            AuraLog.Sink?.Invoke($"[Aura] 源尺寸重建：{_fxW}x{_fxH} → {w}x{h}（加工/插帧链整链重建）");
            _pendingFxW = w;
            _pendingFxH = h;
            _fxSizeDirty = true;
        }
    }

    /// <summary>渲染线程应用源尺寸账：尺寸变化即释放旧加工资源（下一轮 EnsureStageResources 按新尺寸重建）。</summary>
    private void ApplyStageSourceSize()
    {
        bool dirty;
        lock (_faceLock)
        {
            dirty = _fxSizeDirty;
            _fxSizeDirty = false;
            if (dirty) { _fxW = _pendingFxW; _fxH = _pendingFxH; }
        }
        if (dirty)
        {
            // 12-22 老板令「批插档在班为什么是源320x180」：启动首建早于内核报尺寸，链按占位账 320x180 先建，
            // 真尺寸到账后重建但「在班」日志一次性不刷新——误导排查。本行落真尺寸到账凭证。
            AuraLog.Info($"[Aura] 源尺寸到账：加工/插帧链按 {_fxW}x{_fxH} 重建（启动首建早于内核报尺寸时先落 320x180 占位账）");
            if (_fxResReady) FreeStageResources(); // 旧尺寸资源作废，按新源尺寸重建
            ResetInterpChain(); // 批插档换源清账：环账归零、捕获/插帧纹理重建（跨源残影防污染，方案稿落点 08）
        }
    }

    /// <summary>换源沿通知（vc87，老板令「永远是用当前台正播源的水去做插帧」）：内核装载新源/预装接棒沿
    /// 经挂点转来。只置脏标记（幂等，重复通知合并为一次清账），渲染线程下一帧 ApplySourceReset 整链清账。
    /// 同尺寸换台此前被 SetStageSourceSize 短路不清账=采集环旧台帧与新台帧混配对送算+SAD 基线沿用旧台
    /// =换台马赛克病根（真机 2026-12-27 实锤），本沿补上唯一缺口。</summary>
    public void NotifySourceChanged()
    {
        lock (_faceLock)
        {
            if (_fxSourceReset) return; // 幂等：沿已挂账未应用，重复通知不叠加
            _fxSourceReset = true;
        }
        AuraLog.Sink?.Invoke("[Aura] 换源沿：插帧链整链清账（旧台的水不入新台，老板令）");
    }

    /// <summary>渲染线程应用换源沿账：环账归零、基线重立、在飞账清（加工链清账全套）。
    /// 尺寸脏同帧在班时让路尺寸路径（ApplyStageSourceSize 的清账已覆盖，避免一帧双清）。</summary>
    private void ApplySourceReset()
    {
        bool reset;
        lock (_faceLock)
        {
            reset = _fxSourceReset;
            _fxSourceReset = false;
        }
        if (!reset) return;
        bool sizeDirty;
        lock (_faceLock) { sizeDirty = _fxSizeDirty; }
        if (sizeDirty) return; // 尺寸沿同帧在班：ApplyStageSourceSize 会走同一套清账路径，不双清
        ResetInterpChain(); // 加工资源尺寸未变不重建，只清插帧链账与环/纹理（同尺寸换台唯一清账路径）
    }

    private void RenderLoop()
    {
        try
        {
            InitGl();
            _initDone.Set();
            if (!_initOk) return;

            while (!_disposed)
            {
                // 出画节奏（老板 2026-12-14 拍板「出画回帧沿直出＋节拍器只留整倍匹配一个用处」）：
                // 默认帧沿直出——帧到即出（历史版本实锤没问题的行为），渲染循环只被帧到达唤醒；
                // 节拍器锁拍只在源帧率×屏刷新率整倍匹配时启用（25帧@50Hz 每帧整 2 拍=节奏完美匀），
                // 其余一律帧沿直出（25帧@60Hz 锁拍=2-2-3 量化顿挫，正是卡帧病根）。
                int waitMs = AuraAdaptivePolicy.WaitBudgetMs(AuraVideoEngine.DisplayRefresh); // 之七：预算接线（一刷新周期+10ms），原硬编码 100ms 拍源失灵干等过久
                UpdateBeatLock(_vsyncSeen && IsBeatLockMatched(), Environment.TickCount64); // 之四：滞回后现行态
                bool beatLocked = _beatLockActive;
                UpdateMetronome(beatLocked); // 按需启停（性能优化 2026-12-16）：锁拍才续拍，直出态停拍不空烧
                if (beatLocked)
                {
                    // 锁拍态（整倍匹配）：只等 vsync 拍出画，出画锁到屏刷新沿；拍加新鲜度账（gen）——
                    // 处理期间到达的滞留拍只置信号不推进 gen，出画相位不被拽离刷新沿；拍源失灵超时兜底。
                    long gen0 = Volatile.Read(ref _vsyncGen);
                    long t0 = Environment.TickCount64;
                    while (!_disposed)
                    {
                        _vsyncTick.WaitOne(waitMs);
                        if (_disposed) break;
                        if (Volatile.Read(ref _vsyncGen) != gen0) break; // 新拍到手：出画
                        if (Environment.TickCount64 - t0 >= waitMs) break; // 超时兜底：拍源失灵按超时出画
                    }
                }
                else _frameEvent.WaitOne(waitMs); // 帧沿直出：帧到即醒即出（历史行为）
                if (_disposed) break;
                Volatile.Write(ref _lastHeartbeatMs, Environment.TickCount64); // 心跳：每轮必刷（R1）

                // 应用换面（输出面变更在渲染线程做，EGL 面与上下文同线程）
                // vc166 刀①：只认显式换面请求（_pendingDirty）——无请求不动面。
                // 原判据 Interlocked.Exchange 后拿 null 与 _target 比对，第二轮起 pending=null≠_target
                // 恒成立 → 每轮 RecreateOutSurface(null) 把窗口面销毁且永不重建（首帧后黑屏）。
                Surface? pending;
                bool faceDirty;
                lock (_faceLock)
                {
                    pending = _pendingTarget;
                    faceDirty = _pendingDirty;
                    _pendingTarget = null;
                    _pendingDirty = false;
                }
                // vc129 换面孤儿面修复（老板令）：faceDirty 即重建，同对象也重建。
                // 病根：换台沿系统重建原生窗口（真机实锤 1264x711→716），旧 EGL 窗出面成孤儿——
                // GL 内容非黑、SwapBuffers 成功、屏上黑（vc126/127/128 实锤）；同对象短路=引擎继续往死面画。
                // vc166 刀①语义不动：_pendingDirty 只在显式请求（SetOutputSurface/构造）时为真，
                // 无请求仍不动面；摘面(null)路径行为不变（RecreateOutSurface(null) 照旧销面）。
                if (faceDirty)
                {
                    if (_bypassActive)
                        BypassSwitch?.Invoke(pending); // 旁路期换面：解码器直切新面（EGL 面已让出，不重建）
                    else
                    {
                        if (ReferenceEquals(pending, _target) && !_sameFaceRebuildLogged)
                        {
                            _sameFaceRebuildLogged = true; // 一次性账：同号面强制重建在班凭证（不刷屏）
                            AuraLog.Info("[Aura] 换面沿同号面强制重建出口面（孤儿面修复在班）");
                        }
                        RecreateOutSurface(pending);
                    }
                    _target = pending;
                }

                // ⑬真 HDR 通路：源 HDR 状态变化即按 BT2020_PQ 属性重建窗口面（SDR 源/SDR 屏维持现状）
                // SDR→HDR 全源常开（2026-12-20 老板令「所有源先走SDR转HDR，再按设备能力走档位优化；包括原质也要走SDR转HDR」）：
                // 源质档同样出真 HDR 面（前提：驱动支持 PQ 输出 + 判档真 HDR 屏）；PQ 编码开关跟面走，加工照旧全关。
                bool wantHdr = _hdrOutSupported
                    && AuraVideoEngine.HdrScreenDetected
                    && !_hdrOutBlocked;   // vc127：出口读回全黑实锤=降 SDR 面自愈，不再回 HDR
                if (wantHdr != _hdrOutActive && _target is not null && ConfirmToggle(0, wantHdr, _hdrOutActive))
                {
                    _hdrOutActive = wantHdr;
                    RecreateOutSurface(_target);
                    // vc107 老板令：HDR 开关日志撤（正常路径状态切换账）
                }

                // ⑬HDR 直通旁路（2026-12-20 老板令「快点改出包」拍板）：PQ 扩展两口全缺的设备上 GL 直出
                // BT2020_PQ 无正规口（EGL 规范+高通 True HDR 文档双实锤：PQ 扩展是 GPU 直渲路径）——
                // 主流视频路径=解码直出屏，色彩映射 DPU 做（Google HDR 播放官方口径）。条件与 wantHdr
                // 同闸只换 PQ 项：HDR 源+HDR 屏+PQ 全缺（2026-12-20 老板令：源质档 HDR 源同样旁路=真 HDR 原样直出）；
                // SDR 源不旁路——解码直出无转换语义，旁路会丢 SDR→HDR（待加工帧直出屏方案接管）。
                bool wantBypass = !_hdrOutSupported
                    && AuraVideoEngine.HdrScreenDetected
                    && AuraAdaptivePolicy.IsHdrSource(AuraVideoEngine.SourceColorTransfer);
                if (wantBypass != _bypassActive && ConfirmToggle(1, wantBypass, _bypassActive))
                {
                    _bypassActive = wantBypass;
                    if (wantBypass)
                    {
                        RecreateOutSurface(null);      // 让面给解码器（EGL 面与解码器同面冲突）
                        BypassSwitch?.Invoke(_target); // 解码直出屏
                        FirstFrameOut?.Invoke();       // 直出首帧即刻上屏（防遮罩不退：GL 沿旁路期不再出）
                        AuraLog.Info("[Aura] HDR直通旁路开（PQ扩展两口全缺，解码直出屏，DPU映射）");
                    }
                    else
                    {
                        BypassSwitch?.Invoke(_inputSurface); // 解码回引擎中间面
                        RecreateOutSurface(_target);         // 重建 GL 输出面
                        AuraLog.Info("[Aura] HDR直通旁路关（解码回引擎）");
                    }
                }
                if (_bypassActive)
                    FrameArrived?.Invoke(); // 旁路期帧沿代偿：解码直出屏引擎沿失明，按循环节拍补沿保帧活账（100ms 拍≈活）

                if (_target is null)
                {
                    // 摘面（B4）：暂停上屏但继续消费帧——SurfaceTexture 缓冲队列不堆积，
                    // 解码器 dequeueOutputBuffer 不被堵死（防「退后台回来画面卡死」）
                    try { _texture.UpdateTexImage(); } catch { /* 摘面期消费失败无害 */ }
                    // vc167 刀⑤：摘面期超 30 秒未复挂=「摘了没人再挂」的冻结模式，上报定位
                    if (_renderWatch.RecordNullLoop())
                        AuraLog.Sink?.Invoke($"[Aura] 摘面期已 {AuraRenderWatch.NullReportLoops * 100 / 1000} 秒未复挂，疑似摘后无人挂回（冻结排查账）");
                    continue;
                }
                _renderWatch.RecordTargetRestored();

                _texture.UpdateTexImage();
                _texture.GetTransformMatrix(_texMatrix);
                Volatile.Write(ref _lastHeartbeatMs, Environment.TickCount64); // 出帧后补拍心跳（R1）

                // 真帧账（2026-12-08 老板令）：只认解码回调旗（换面/退场唤醒不算），本拍真出画才通知水印锚点——
                // 黑屏起播期（首帧未真出来）水印零出现，杜绝挂点重建反复重演时间线的闪烁。
                // ③节拍器：清旗延后到真出画（held 帧/pacing 拦截帧保持 pending，补画仍算真帧，保首帧账与水印锚）
                bool newFrame = _realFramePending;

                // ③出画节拍器 PTS 槽位判据：同槽重复帧不出画（屏保持），新槽才真出画；
                // PTS 不可用（0）或无 vsync（_vsyncSeen=false）=退回原帧沿直出（兼容保底）。
                // 2026-12-13 卡死定因修复（老板令「全修」）：加时间兜底——真帧压着兜底线没出画=判据病了
                // （PTS 停走/重复时间戳会把所有真帧永判同槽，加工档插旧帧冻画面且帧停判官失明），
                // 强制重锚出画，画面最坏兜底线一跳不再冻死。
                // 2026-12-16 八刀之三（老板令）：兜底 500ms→120ms——让开 pacing 压帧上限（3拍≈60–80ms，
                // 理论下限 20ms），120ms 仍远大于正常拍间隔，判据病时画面最坏 120ms 一跳。
                long ptsNs = _texture.Timestamp;
                bool metronomeActive = beatLocked && Volatile.Read(ref _lastVsyncNs) != 0 && ptsNs > 0;
                // 变化分测算（三刀配套 2026-12-23 老板令「全部落码」）：每个真新帧沿都测（复用统计小图链，
                // 1KB 读回≈0 开销）——判活账逐帧常新，锁拍占拍与插帧/加工判活两轨共用；
                // 只在真新帧沿测（空拍重复采样会把运动内容误判静止）
                _rawStatsDrawn = false; // 八刀之四：原始统计图帧内去重旗（变化分/统计同帧共用一次绘制）
                if (_capturePending) UpdateChangeScore(); // vc80：跟采集账走（每解码帧一测）——真帧出画账在滞后激活后可滞留多拍，跟它测=同内容重复采样误判静止
                // vc96 刀1（采集前置，塌缩修·老板 12-28 拍板「只存在塌缩这一个可能」）：帧到手即采——
                // 塌缩只发生在「解码器覆盖了还没采进环的帧」，原采集排在出画/ME 泵后面=上一拍重活拖多久，
                // 真帧就裸奔多久（vc95 真机实锤：循环被拖过 40ms，回调塌成一次采集，真帧只剩 14-17）。
                // 前置后采集只等取帧沿，不等任何插帧重活；PTS 顺路真值入账（原恒 0=按捕获钟兜底）
                if (_capturePending && CollectInterpCapture(ptsNs)) _capturePending = false;
                // 喂帧/塌缩同窗分桶（老板 2026-12-31 19:19 实锤一）：收帧流水在本沿取走入当前内容秒账——
                // 到达与处理间隔≤一拍，边界帧归属误差≤1 帧（偶尔24 容差内）。塌缩=两次处理沿间多到的帧被
                // OES 覆写（前一帧丢失），流水差>1 即塌缩 newRecv-1 帧；链关/采集败的帧不在此吞（前者走直出
                // 出画沿计真帧，后者由跳捕获沿记账），守恒式才平。
                int newRecv = (int)(Volatile.Read(ref _recvSeq) - _recvSeqSeen);
                if (newRecv > 0)
                {
                    _recvSeqSeen += newRecv;
                    if (_contentSecIndex < 0) _contentSecIndex = Environment.TickCount64 / 1000; // 首沿开账
                    _secFeedCount += newRecv;
                    if (newRecv > 1) _secCollapseCount += newRecv - 1;
                }
                // 五条之二：掉帧/迟到沿——上一真出画已超 1.5 帧周期=停顿已发生（落在屏保持帧上），
                // 压帧账清零让迟到帧立即出画（延迟优先）；补偿交余拍账，后续静止帧吸收
                if (beatLocked && _holdBeats > 0 && _lastDrawMs > 0
                    && Environment.TickCount64 - _lastDrawMs > _metaFrameNs / 1_000_000.0 * 1.5)
                    _holdBeats = 0;
                // 占拍压帧（五条之一）：本帧剩余锁拍>0=本拍不出画不占槽（帧保持 pending，下拍到点补画仍算真帧）——
                // vc100 改版（老板令「能拉多少拉多少」）：余拍不再只给静止帧，运动帧同样吃余拍贴满刷新率
                if (beatLocked && newFrame && _holdBeats > 0)
                {
                    _holdBeats--;
                    newFrame = false;
                }
                if (metronomeActive && newFrame)
                {
                    bool reanchor = _beatReanchor; _beatReanchor = false; // 之四：切换沿重锚消费
                    bool slotStall = Environment.TickCount64 - _lastDrawMs > 120; // 真帧压着 120ms 没出画=兜底线
                    if (_metaLastPts == 0 || ptsNs < _metaAnchorPts || slotStall || reanchor)
                    {
                        // 首帧/PTS 回退（换源、seek）/判据病兜底：重锚，本帧直接出画；
                        // 占拍与变化分账随清（旧帧占拍账不挂新源，五条之一）
                        _metaAnchorPts = ptsNs;
                        _metaLastPts = ptsNs;
                        _metaLastDrawnSlot = -1;
                        ResetBeatAccount();
                    }
                    double slot = (ptsNs - _metaAnchorPts) / _metaFrameNs;
                    if (slot > _metaLastDrawnSlot)
                    {
                        if (ptsNs > _metaLastPts)
                        {
                            long deltaNs = ptsNs - _metaLastPts;
                            // 异常值护栏：≥1s 跳变不入账——原实现 0.1 权重直接吃进跳变，
                            // 帧时长被毒化到几百 ms=槽位长时间不推进
                            if (deltaNs < 1_000_000_000)
                            {
                                // 之五：平滑账连续 5 拍偏离实测 30% 以上=账跟不上源实变，直接采用实测值
                                if (System.Math.Abs(deltaNs - _metaFrameNs) > _metaFrameNs * 0.3)
                                {
                                    if (++_metaFrameMismatch >= 5) { _metaFrameNs = deltaNs; _metaFrameMismatch = 0; }
                                }
                                else _metaFrameMismatch = 0;
                                _metaFrameNs = _metaFrameNs * 0.9 + deltaNs * 0.1; // 帧时长平滑（0.9/0.1）
                            }
                        }
                        _metaLastPts = ptsNs;
                        _metaLastDrawnSlot = slot;
                    }
                    else
                    {
                        newFrame = false; // 同槽重复帧：屏保持，不出画（pending 保持，新槽到点补画仍算真帧）
                    }
                }
                else if (!beatLocked) _beatReanchor = false; // 非锁拍态不消费重锚旗，清防陈账
                // 源帧时长账（整倍匹配判据用，老板 12-14 拍板）：PTS 相邻差 0.9/0.1 平滑；
                // 同拍重复帧（PTS 不动）与 ≥1s 跳变不入账，账稳判据才稳
                long ptsDeltaNs = _lastPtsNs > 0 ? ptsNs - _lastPtsNs : 0;
                if (ptsDeltaNs > 0 && ptsDeltaNs < 1_000_000_000)
                {
                    _srcFrameNs = _srcFrameNs * 0.9 + ptsDeltaNs * 0.1;
                    _ptsDeltaRing[_ptsDeltaHead] = ptsDeltaNs; // 源时间线读数账（中位数抗拖尾，老板 19:19 实锤二）
                    _ptsDeltaHead = (_ptsDeltaHead + 1) % _ptsDeltaRing.Length;
                    if (_ptsDeltaFill < _ptsDeltaRing.Length) _ptsDeltaFill++;
                }
                if (ptsNs > 0) _lastPtsNs = ptsNs;
                // 没新帧的拍不碰 GPU（老板 2026-12-14 拍板）：锁拍态空拍跳过重画——上一帧在屏上本来就停着，
                // 重画是纯浪费（GPU 活直接回到历史水平）；新帧照旧锁刷新沿出画，节拍器锁沿好处一点不丢。
                // 帧沿直出态唤醒即帧到照画（历史行为）。
                bool drawDue = !beatLocked || newFrame;

                _frameCount++;

                // 加工站插桩（老板 12-03 17:59 令）：取到帧先过站加工，出来后接音画质映射（杜比那套），
                // 再进内核上屏。能力独立（老板 12-04 令）：双轨各自开关——任一轨开或到点探测才做读回，
                // 双轨全关=零开销走原 OES 路径。轨内异常只关那轨，帧照常走完管线（不吞帧、不绕引擎）。
                bool fxFrame = false, blendFrame = false;
                int blendTex = 0;
                var stage = _frameStage;
                ApplySourceReset(); // 换源沿先清账（vc87，老板令「永远是用当前台正播源的水去做插帧」）
                ApplyStageSourceSize(); // 源尺寸账先应用（老板 2026-12-04 令「源是多少就以多少输入」）
                if (drawDue && stage is not null && (stage.StageActive || stage.BlendActive || stage.ProbeDue))
                {
                    // 站内在班旗（2138 班甲）：推理属「忙」非「死」——整帧直进后单帧耗时长（首帧含 Vulkan
                    // 编译+大分配，CPU 回退机更达数十秒），期间心跳不刷，看门狗按 5 秒线会误判线程挂起
                    // 摘引擎回直出，产出标记永不出现。置旗放宽判据 + 推理返回补拍心跳，双保险。
                    Volatile.Write(ref _fxBusy, 1);
                    try
                    {
                        if (!_fxResReady) EnsureStageResources();
                        if (_fxResReady) (fxFrame, blendFrame) = TryStageInsert(stage);
                    }
                    finally
                    {
                        Volatile.Write(ref _fxBusy, 0);
                        Volatile.Write(ref _lastHeartbeatMs, Environment.TickCount64); // 推理返回即补拍（与 242 行同式）
                    }
                }

                // ⑮帧率自适应 pacing：出画间隔不足 1/刷新率×0.8 时消费帧不画（OES 保留最新，下拍补上）
                long nowMs = Environment.TickCount64;
                // 之三：锁拍态出画已锁 vsync 沿（一拍至多一画），墙钟门冗余且相位不对齐=锯齿源，跳过；
                // 直出态保留原墙钟门（防超刷新率出画）
                bool pacingOk = beatLocked || AuraAdaptivePolicy.ShouldDraw(nowMs, _lastDrawMs, AuraVideoEngine.DisplayRefresh);

                // ⑰丢帧策略：pacing 连续拦截达限=渲染跟不上，强制出画防饿死（丢的是积压与插帧，不是流畅度）
                bool catchingUp = false;
                if (!pacingOk)
                {
                    _pacingSkipStreak++;
                    if (_pacingSkipStreak >= 3)
                    {
                        pacingOk = true;
                        catchingUp = true;
                        if (!_dropPolicyLogged)
                        {
                            _dropPolicyLogged = true;
                            AuraLog.Sink?.Invoke("[Aura] 丢帧策略：连续 3 拍未出画，强制出画防饿死（⑰）");
                        }
                    }
                }
                else
                {
                    _pacingSkipStreak = 0;
                }

                // ⑭色彩空间标记核对：传输特征与色彩空间标记配对一次性落账（HDR 传输配非 BT2020 空间=标记可疑）
                if (!_colorPairChecked && AuraVideoEngine.SourceColorTransfer > 0 && AuraVideoEngine.SourceColorSpace > 0)
                {
                    _colorPairChecked = true;
                    bool hdrTransfer = AuraAdaptivePolicy.IsHdrSource(AuraVideoEngine.SourceColorTransfer);
                    bool bt2020 = AuraVideoEngine.SourceColorSpace == 6; // C.ColorStandardBt2020
                    if (hdrTransfer && !bt2020)
                        AuraLog.Sink?.Invoke($"[Aura] 色彩标记核对：传输={AuraVideoEngine.SourceColorTransfer}（HDR）但空间={AuraVideoEngine.SourceColorSpace}（非 BT2020），配对可疑（⑭）");
                }

                // 批插档产出贴账：工作线程完成的插帧帧贴进 _interpTex（渲染线程 GL 操作，有账才动）
                if (_rifeWorkHasOut) UploadInterpOutput();

                // vc75 显示滞后（老板令「两条路都要走」A 案，vc68 架构缩量版）：MEMC 链开时真帧进环晚 100ms
                // 出画，ME 有整窗，插帧帧插显示进度前方的帧对——先插好再上画，永不倒退。起播环未填满前源帧
                // 直出（拷环即标已出），环填满后切滞后出画；MEMC 链关时一切照旧（零影响）。
                // vc76 修（vc75 真机实锤 AI 标不出）：拷环恒进——vc75 把拷环关进滞后激活分支内，激活前无人
                // 采集=环序号永不涨=滞后永不激活=MEMC 永不启动（vc68 架构自带死锁，真机首暴露）。
                // vc96：采集已前置到取帧沿（刀1），此处不再重复调
                bool memcLag = UseMemcBackend && MemcChainActive && !_interpChainOff;
                if (memcLag && !_memcLagActive && _memcCapSeqCounter >= _memcRingSlots)
                {
                    _memcLagMs = 0; // vc83：批深从 0 起步渐升——激活沿出画节奏平滑拉长到目标批深，不再瞬移一个批深（起播切换沿顿挫病根）
                    _memcLagActive = true; // 环填满：切滞后出画（起播源帧段结束，此后先插好再上画）
                    AuraLog.Sink?.Invoke($"[Aura] MEMC 滞后出画激活：环 {_memcRingSlots} 槽填满，批深 0→{_memcLagTargetMs}ms 渐升（先插好再上画）");
                }
                if (_memcLagActive && !memcLag)
                {
                    // vc123 链关沿（老板 19:48 令「账平」）：账本在途真帧条目不再走账本出画腿（直出接管），
                    // 逐条弃账归吞帧+PTS 去重锚跟到最新弃账帧——原实现条目残留，直出沿把同帧再记一遍=一帧两账（在途负病根之二）。
                    DrainLedgerStranded();
                    _memcLagActive = false; // 滞后出画随链关撤；链回开沿环满重新激活、批深重新渐升（vc83 口径不变）
                }
                if (memcLag && _memcLagActive)
                {
                    if (_memcLagMs < _memcLagTargetMs) _memcLagMs = Math.Min(_memcLagTargetMs, _memcLagMs + 10); // vc83：批深渐升（每拍 +10ms），切换沿防抖
                    long lagNowMs = Environment.TickCount64;
                    // vc97 修闸（老板 12-28 令「落码修闸」；定因=vc97 真机塌档行：提交3/收账5/贴出4 每5秒，
                    // ME墙钟P50 28ms 无辜，SAD/场景/跨场景/等账/整帧/坏块弃账全零）：vc96 刀2 把拍起点到
                    // 检查点的耗时算成「加工」，但轻活 GPU 指令排在上一拍 4K 出画后面——排队等待全被算进
                    // 预算，GPU 越忙 30ms 越爆，闸常关，泵饿死=插帧 4.4FPS。修法口径：预算只量插帧活自身
                    // CPU 加工（贴屏/泵的同步段），GPU 排队等待不计——那是上一拍出画的尾巴，不是插帧的活。
                    // 泵是插帧唯一进料口，每拍保底必跑；真帧优先语义不变（泵仍在真帧/贴屏出画之后调）。
                    long memcWorkMs = 0; // 本拍插帧活 CPU 加工累计（vc97 修闸口径）
                    long pasteStartMs = Environment.TickCount64;
                    if (memcWorkMs <= MemcIterBudgetMs) PasteLedgerDue(); // vc113 账本直读：读位起到期插帧先贴（一拍一帧），真帧同拍到期也让位——先贴内容更早的插帧帧再画真帧，产出不再被真帧无脑超车（vc80 口径不变）；预算只拦驱动同步阻塞类真加工，正常提交亚毫秒=闸常开
                    memcWorkMs += Environment.TickCount64 - pasteStartMs;
                    int outIdx = LedgerDueReal(); // vc113 账本直读：读位起最旧到期真帧（-1=无；出画序=账本内容序，真帧纹理仍从环直出）
                    if (outIdx >= 0 && pacingOk)
                    {
                        RenderOutput(fxFrame, blendFrame, newFrame, blendTex, _memcCapTex[_ledgerSlot[outIdx]]); // 环纹理走 2D 全链（超分/水印同吃）
                        LedgerConsumeReal(outIdx); // 环槽标已出+内容时刻跟走+真帧秒账+读位推进（vc113 收编原散装记账）
                        _lastDrawMs = lagNowMs;
                        if (newFrame) _realFramePending = false; // 真帧已出画，清真帧账（水印/首帧账照锚）
                    }
                    long pumpStartMs = Environment.TickCount64;
                    MemcPumpMe(); // vc95 七条架构刀4（真帧优先）：真帧/贴屏出画后再泵——GPU 命令队列按提交序执行，
                                  // 真帧出画永远排在 ME 泵/合成/核验前面，插帧的活全部让路（真帧 25 一帧不丢是铁律，
                                  // 读数最低就是 25）；核验账晚一拍收由等账 2 拍兜底，无竞态。
                                  // vc97 修闸：泵每拍保底必跑——vc96 预算闸把 GPU 排队算进预算=闸常关=泵饿死
                                  // （真机实锤提交3/收账5/贴出4 每5秒）；泵 CPU 侧纯查询+异步提交，拖不爆拍子，无需闸
                    memcWorkMs += Environment.TickCount64 - pumpStartMs;
                }
                else
                if ((drawDue || catchingUp) && pacingOk)
                {
                    RenderOutput(fxFrame, blendFrame, newFrame, blendTex);
                    _lastDrawMs = Environment.TickCount64; // ⑮：实际出画才记账
                    if (newFrame) _realFramePending = false; // ③节拍器：真出画才清真帧账（held/pacing 拦截帧保持，补画仍算真帧）
                    // 直出真帧出画沿补账（老板 2026-12-31 19:19 实锤三「真帧出画沿逐路径核对无漏」）：
                    // 本分支是直出段/链关/RIFE 腿共路径，原实现零记账=真帧出画无账（vc113 真机「真帧11」病根之一）。
                    // PTS 去重：同 PTS 重复出画（屏保持/补画）只记一次；pacing 拦截帧延后出画 PTS 未变未记过=仍计入。
                    // PTS 不可用（0）退回 newFrame 判据（兼容保底口径）。
                    bool countReal = ptsNs > 0 ? ptsNs != _lastCountedRealPts : newFrame;
                    if (countReal)
                    {
                        if (ptsNs > 0) _lastCountedRealPts = ptsNs;
                        CountContentSecFrame(Environment.TickCount64, true);
                    }
                    if (beatLocked && newFrame) AllocateBeats(); // 五条之一：按拍比分占拍（vc100 余拍运动帧同吃）
                }
                else if (!drawDue && beatLocked && !UseMemcBackend)
                {
                    if (_interpReady && _interpTexSeq > _interpDrawnSeq)
                    {
                        // 批插档出画（方案稿 03 节落点 09）：锁拍空拍画插帧帧替代屏保持——真帧节奏一拍不动，
                        // 插帧只落真帧间隙；插帧出画失败=跳过该空拍（屏保持原状），绝不吞真帧节奏。
                        if (DrawInterpBeat())
                        {
                            // 老板 2026-12-30 令「帧率读数按超帧后每秒总帧数」：空拍出画沿入内容秒账
                            // （与 MEMC 贴屏沿同账；漏记=读数恒显源帧率，vc116 真机实锤）。
                            CountContentSecFrame(_lastDisplayedContentMs, false);
                        }
                    }
                }
                // 批插档采集（方案稿落点 08）：vc76 拷环已恒进（上方，CollectInterpCapture 内按后端分流：
                // MEMC→捕获环，RIFE→PBO 环），此处无需重复调
            }
            TeardownGl();
            CleanupManaged(); // 退场兜底：Dispose 等不到线程时由这里清（幂等，防泄漏）
        }
        catch (Exception ex)
        {
            _initError = ex.Message;
            _initOk = false;
            _failed = true; // B15：置失活旗，内核摘引擎回直出（真降级，不再假降级）
            FreeStageResources(); // 幂等：异常退场也释放加工共享内存（GL 对象随上下文销毁，尽力删）
            FreeInterpWorker();   // 批插档托管内存退场（幂等，防泄漏）
            _initDone.Set();
            CleanupManaged(); // 异常退场同样自清（幂等）
            AuraLog.Sink?.Invoke($"[Aura] 渲染线程异常降级直出：{ex.Message}");
        }
    }

    private void InitGl()
    {
        _dpy = EGL14.EglGetDisplay(EGL14.EglDefaultDisplay);
        int[] major = new int[1], minor = new int[1];
        if (_dpy is null || !EGL14.EglInitialize(_dpy, major, 0, minor, 0))
            throw new InvalidOperationException("EGL 初始化失败");

        // vc166 刀②：配置补窗口位。原配置只选 PBUFFER_BIT，却拿它建窗口面（RecreateOutSurface）——
        // 真机驱动上窗口面创建失败/挂起（挂起=渲染线程卡死在首个窗口面，SurfaceTexture 无人消费，
        // 解码器输出队列堵死=零帧根因；模拟器 SwiftShader 宽容验不出，云测档位盲区）。
        // 统计 pbuffer 与输出窗口面共用一个双能力配置，两端都合法。
        // ⑫10-bit 输出三级择路（2026-12-08 老板令「拉到最高、设备自适应」）：逐级探测逐级验证——
        // ① RGBA16F（16bit 半浮点，需 EGL_EXT_pixel_format_float 扩展，旗舰芯片驱动暴露）→
        // ② RGBA1010102（10bit 整数，主流手机 OLED 与电视面板硬件位深）→
        // ③ RGBA8（全设备保底）。
        // EGL 分量尺寸为最小匹配条件，低级配置不满足高级下限=天然不误选；浮点配置须显式带分量类型属性，
        // 不带该属性时驱动不返回浮点配置（10bit 级天然隔离，不会误选 16F）。
        // 每级「配置→上下文→统计 pbuffer」全链验证，任一环失败销毁半成品降下一级，不挡播放。
        var configs = new EGLConfig[1];
        int[] num = new int[1];
        // 浮点扩展是 EGL 客户端扩展：正规查询口在 EGL_NO_DISPLAY 的客户扩展串，部分驱动不把它
        // 重复进显示扩展串（骁龙8 Gen3 真机实锤：显示串无此串被误判中低端档锁 8bit）。两口都查，任一命中即算。
        var extStr = EGL14.EglQueryString(_dpy, EglExtensions);
        string? clientExt = null;
        try { clientExt = EGL14.EglQueryString(EGL14.EglNoDisplay, EglExtensions); } catch { }
        bool dispHas = !string.IsNullOrEmpty(extStr) && extStr.Contains("EGL_EXT_pixel_format_float", StringComparison.Ordinal);
        bool cliHas = !string.IsNullOrEmpty(clientExt) && clientExt.Contains("EGL_EXT_pixel_format_float", StringComparison.Ordinal);
        bool floatExt = dispHas || cliHas;
        int[] tier16F = { EglSurfaceType, EglPbufferBit | EglWindowBit, EglColorComponentType, EglColorComponentTypeFloat, EglRedSize, 16, EglGreenSize, 16, EglBlueSize, 16, EglNone };
        int[] tier10 = { EglSurfaceType, EglPbufferBit | EglWindowBit, EglRedSize, 10, EglGreenSize, 10, EglBlueSize, 10, EglAlphaSize, 2, EglNone };
        int[] tier8 = { EglSurfaceType, EglPbufferBit | EglWindowBit, EglNone };
        // 2026-12-15 晚老板令「按设备档锁，性能最好口径」：GPU 单链中低端档（无浮点扩展，TCL 50V8G 档）
        // 跳过 16F/10bit 直接锁 8bit 输出（10bit 中间链带宽照翻倍，性能不划算）；
        // 旗舰（浮点扩展可用）保持三级择路现状，画质不白丢。NPU 网络超分路径落码前全设备走 GPU 链，按浮点扩展分档。
        // 骁龙8 Gen3 真机实锤（2026-12-20）：显示串/客户串都无 EGL_EXT_pixel_format_float，扩展串当档位闸
        // 会把旗舰误锁 8bit。改能力探测：三级全试，配置选不上自然降级——驱动有没有 16F/10bit 配置，
        // 试一把就知道，比扩展串旁证准。TCL 50V8G 档无此配置，照样落 8bit，12-15 按档锁令意图不变。
        var tiers = new[] { tier16F, tier10, tier8 };
        // vc41 真机崩溃修复（2026-12-20 19:49 8 Gen3 实锤 Arg_IndexOutOfRangeException）：98e7f987 改三级
        // 全试后 tiers 恒 3 项，名字数组却按 floatExt 裁成 1 项——第二级取 tierNames[1] 越界，InitGl 整体
        // 崩溃降级直出。名字必须与 tiers 恒等长（探测口径=三级全试，配置选不上自然降级，名字照实报）。
        var tierNames = new[] { "16F", "10bit", "8bit" };


        int[] ctxAttribs = { EglContextClientVersion, 3, EglNone };
        int[] pbAttribs = { EglWidth, _statsSize, EglHeight, _statsSize, EglNone };
        EGLSurface? statsSurf = null;
        string tierWon = "无";
        for (int ti = 0; ti < tiers.Length; ti++)
        {
            var tier = tiers[ti];
            if (!EGL14.EglChooseConfig(_dpy, tier, 0, configs, 0, 1, num, 0) || num[0] == 0) { AuraLog.Info($"[Aura] 位深择路 {tierNames[ti]} 无配置降级（真机取证点）"); continue; }
            var cfg = configs[0];
            var ctx = EGL14.EglCreateContext(_dpy, cfg, EGL14.EglNoContext, ctxAttribs, 0);
            if (ctx is null) { AuraLog.Info($"[Aura] 位深择路 {tierNames[ti]} 建上下文失败降级（真机取证点）"); continue; }
            var pb = EGL14.EglCreatePbufferSurface(_dpy, cfg, pbAttribs, 0);
            if (pb is null) { EGL14.EglDestroyContext(_dpy, ctx); AuraLog.Info($"[Aura] 位深择路 {tierNames[ti]} 建 pbuffer 失败降级（真机取证点）"); continue; }
            _config = cfg; _ctx = ctx; statsSurf = pb; tierWon = tierNames[ti];
            break;
        }
        _eglFloatExt = tierWon == "16F"; // 落账：中间纹理升 16F 跟实际赢的档走（CreateAbTarget 取数）
        if (_config is null || _ctx is null || statsSurf is null)
            throw new InvalidOperationException("EGL 无可用配置");
        _pbSurf = statsSurf; // 初始挂靠（InitGl makeCurrent 用）
        if (!EGL14.EglMakeCurrent(_dpy, statsSurf, statsSurf, _ctx))
            throw new InvalidOperationException("EGL makeCurrent 失败");

        // GPU 档位复核（方案 07-2：探测到不支持的项直接跳过；档位调整由看门狗管）
        _statsProgram = BuildProgram("Stats", AuraShaders.VertexSrc, AuraShaders.StatsFragSrc);
        // 老板令执行顺序令（2026-12-08 10:5x「最大效率和效果」）：Tier0 保底通道先行建齐——拷贝程序与
        // 统计直通同体量（真机实证可编译），先就位再试可能有问题的重程序，任何失败都有完整保底出口。
        _copyProgram = BuildProgram("Copy", AuraShaders.VertexSrc, AuraShaders.CopyFragSrc);
        _copyLocTex = GLES20.GlGetUniformLocation(_copyProgram, "uTex");
        _copyLocTexMatrix = GLES20.GlGetUniformLocation(_copyProgram, "uTexMatrix"); // vc30 热修：恒等矩阵必传
        // v23 两段管（真机 P0 七修 2026-12-08）：v22 台账实锤触发构造=采样器作函数入参（VA 全 2D 组合过、
        // Output(OES)/SplitPass1Oes 同炸、P5 无入参 OES 过），全链已改全局采样器引用。回退链改为：
        // Output(OES) 炸而 Output2D 在班 → OES 路径两段管（统计直通拷中间 2D → Output2D 全链，
        // 两段全为真机实证可编译体）；两者全炸 → Tier0 直出保底。组合编译成功的设备走原路零差异。
        bool oesOk = true, fxOk = true;
        try { _program = BuildProgram("Output", AuraShaders.VertexSrc, AuraShaders.OutputFragSrc); }
        catch (Exception ex)
        {
            oesOk = false;
            AuraLog.Info($"[Aura] Output 整体编译失败 → 两段管回退模式（v23）：{ex.Message}");
        }
        // 加工站程序（2D 纹理版输出片元；站关时只编译不使用，开销可忽略）
        try { _fxProgram = BuildProgram("Output2D", AuraShaders.VertexSrc, AuraShaders.OutputFragSrc2D); }
        catch (Exception ex)
        {
            fxOk = false;
            AuraLog.Info($"[Aura] Output2D 编译失败 → 2D 路径直出回退（v23）：{ex.Message}");
        }
        if (!oesOk && !fxOk)
        {
            // 老板令「一定没问题的放一起，可能有问题的都拆开」：两个全链程序都炸=连回退都不信驱动，
            // 落到 Tier0 直出保底通道（真机实证可编译的最小程序），出画永不断，画质增强全关。
            _directOnlyMode = true;
            AuraLog.Info("[Aura] 全链程序均编译失败 → 直出保底模式（v23，出画不断）");
        }
        else if (!oesOk)
        {
            _oesTwoStage = true;
            AuraLog.Info("[Aura] Output(OES) 不在班 → OES 路径两段管（统计直通→Output2D 全链，v23）");
        }
        if (oesOk && fxOk)
            AuraLog.Info("[Aura] 全链在班（OES+2D 编译过）"); // v24 探针：正常路径成功不再静默（老板 2026-12-08 令）
        if (fxOk)
        {
        _fxLocTex = GLES20.GlGetUniformLocation(_fxProgram, "uTex");
        _fxLocTexMatrix = GLES20.GlGetUniformLocation(_fxProgram, "uTexMatrix");
        _fxLocStd = GLES20.GlGetUniformLocation(_fxProgram, "uStd");
        _fxLocGamma = GLES20.GlGetUniformLocation(_fxProgram, "uGamma");
        }
        _locTex = oesOk ? GLES20.GlGetUniformLocation(_program, "uTex") : 0;
        _locTexMatrix = oesOk ? GLES20.GlGetUniformLocation(_program, "uTexMatrix") : 0;   // vc167 刀④
        _statsLocTexMatrix = GLES20.GlGetUniformLocation(_statsProgram, "uTexMatrix"); // vc167 刀④
        if (oesOk)
        {
        _locStd = GLES20.GlGetUniformLocation(_program, "uStd");
        _locGamma = GLES20.GlGetUniformLocation(_program, "uGamma");
        }
        _statsLocTex = GLES20.GlGetUniformLocation(_statsProgram, "uTex");

        // ⑬真 HDR 通路：BT2020_PQ 输出扩展探测（驱动不暴露=HDR 输出关，维持 SDR 现状）。
        // 两口都查（2026-12-20 老板令 Ace 5 实锤 HDR10+/杜比视界在班、判档落账却 HDR输出支持=False）：
        // 同机浮点扩展前科——骁龙驱动不把扩展重复进显示串，显示串+客户串任一命中即算，不再单口误判。
        string? clientExtPq = null;
        try { clientExtPq = EGL14.EglQueryString(EGL14.EglNoDisplay, EglExtensions); } catch { }
        bool pqDisp = !string.IsNullOrEmpty(extStr) && extStr.Contains("EGL_EXT_gl_colorspace_bt2020_pq", StringComparison.Ordinal);
        bool pqCli = !string.IsNullOrEmpty(clientExtPq) && clientExtPq.Contains("EGL_EXT_gl_colorspace_bt2020_pq", StringComparison.Ordinal);
        // vc127 真机实锤收口（vc126/127 黑屏定案）：出口读回账连续查得「画出去的内容非黑」（无全黑票），
        // 屏仍全黑=GL 画对了、屏不合成 PQ 面——8 Gen3（Adreno 750）显示串报 PQ 扩展、客户串没有，
        // 单凭显示串开 PQ 面屏端不认。原「任一命中即算」口径（Ace 5 单口实锤）在本机翻车，收紧为
        // 两口全有才开 HDR 面（缺口=SDR 面出画，vc26~vc47 实证路径）；Ace 5 类单口机降 SDR 画质不丢画。
        _hdrOutSupported = pqDisp && pqCli;
        _pqExtDisp = pqDisp; _pqExtCli = pqCli;
        // HDR 通路落账一行（2026-12-20 老板令「切了HDR还是直出」定位盲区）：HDR输出支持+两项探测值，
        // 启动打一次。老板 12-20 撤过未令的判档日志，本行系 HDR 档定位专项、经老板选路「补判档日志定位」批准。
        // 12-22 老板令「档位相关的日志内容也没删掉？」：判档值（通路=）整段删出日志，只留 HDR 输出支持与
        // 两项探测值；_tier 内部账保留（HDR 输出通路仍需判档选路），但不再进日志。
        AuraLog.Info($"[Aura] HDR通路落账：HDR输出支持={_hdrOutSupported}（PQ扩展 显示={_pqExtDisp}/客户={_pqExtCli}） " +
            $"HDR屏={AuraVideoEngine.HdrScreenDetected} 渲染器={GLES20.GlGetString(GLES20.GlRenderer)}（HDR定位取证点）");

        // ⑬HDR 输入/输出开关 uniform（OES 版与 2D 版；程序不在班跳过，防对 0 程序查询刷 GL 错）
        if (oesOk)
        {
            _locHdrIn = GLES20.GlGetUniformLocation(_program, "uHdrIn");
            _locHdrOut = GLES20.GlGetUniformLocation(_program, "uHdrOut");
        }
        if (fxOk)
        {
            _fxLocHdrIn = GLES20.GlGetUniformLocation(_fxProgram, "uHdrIn");
            _fxLocHdrOut = GLES20.GlGetUniformLocation(_fxProgram, "uHdrOut");
        }

        // vc167 刀④：矩阵上传缓冲（直接内存，渲染线程专用）
        _texMatrixBuf = Java.Nio.ByteBuffer.AllocateDirect(16 * 4)!.Order(Java.Nio.ByteOrder.NativeOrder()!)!.AsFloatBuffer();

        // 统计纹理 + FBO（短板补齐批：统计图兼作局部映射亮度源，GL_LINEAR=采样平滑，CLAMP_TO_EDGE 防越界）
        int[] tex = new int[1];
        GLES20.GlGenTextures(1, tex, 0);
        _statsTex = tex[0];
        GLES20.GlBindTexture(GLES20.GlTexture2d, _statsTex);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlLinear);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlLinear);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapS, GLES20.GlClampToEdge);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapT, GLES20.GlClampToEdge);
        GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, _statsSize, _statsSize, 0, GlRgba, GlUnsignedByte, null);
        int[] fbo = new int[1];
        GLES20.GlGenFramebuffers(1, fbo, 0);
        _statsFbo = fbo[0];
        GLES20.GlBindFramebuffer(GlFramebuffer, _statsFbo);
        GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, _statsTex, 0);
        GLES20.GlBindFramebuffer(GlFramebuffer, 0);

        // 全局参数读回小图（变化分通道用）：16x16 FBO（拷贝程序已按执行顺序令提前建齐）
        int[] stex = new int[1];
        GLES20.GlGenTextures(1, stex, 0);
        _statsSmallTex = stex[0];
        GLES20.GlBindTexture(GLES20.GlTexture2d, _statsSmallTex);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlLinear);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlLinear);
        GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, StatsReadSize, StatsReadSize, 0, GlRgba, GlUnsignedByte, null);
        int[] sfbo = new int[1];
        GLES20.GlGenFramebuffers(1, sfbo, 0);
        _statsSmallFbo = sfbo[0];
        GLES20.GlBindFramebuffer(GlFramebuffer, _statsSmallFbo);
        GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, _statsSmallTex, 0);
        GLES20.GlBindFramebuffer(GlFramebuffer, 0);

        InitQuadBuffer();
        _initOk = true;
    }

    // 真机 P0 四修（2026-12-08 10:3x 取证实锤）：编译失败过的片元源登记在案，不再二次送驱动编译——
    // Adreno 驱动对同一坏源第一次编译报错（可捕获降级），第二次编译可能直接段错误杀进程（真机时间线：
    // 10:34:02 首次编译失败降级直出 → 10:34:03 第二个渲染线程再编译 → 进程异常退场台账戛然而止）。
    // 全量审核 2026-12-08：多管线实例并发 BuildProgram，HashSet 无锁有竞态（漏登记=防崩失效），改并发字典。
    private static readonly System.Collections.Concurrent.ConcurrentDictionary<string, byte> _failedFragSources = new();

    private static int BuildProgram(string name, string vsrc, string fsrc)
    {
        if (_failedFragSources.ContainsKey(fsrc))
            throw new InvalidOperationException($"着色器[{name}] 编译失败过（登记在案），跳过二次编译防驱动崩溃");
        int vs = GLES20.GlCreateShader(GLES20.GlVertexShader);
        GLES20.GlShaderSource(vs, vsrc);
        GLES20.GlCompileShader(vs);
        CheckShader(vs, name, "vertex");
        int fs = GLES20.GlCreateShader(GLES20.GlFragmentShader);
        GLES20.GlShaderSource(fs, fsrc);
        GLES20.GlCompileShader(fs);
        try
        {
            CheckShader(fs, name, "fragment");
        }
        catch
        {
            _failedFragSources.TryAdd(fsrc, 1); // 登记坏源：管线重建/重试不再送驱动，防第二次编译段错误
            throw;
        }
        int prog = GLES20.GlCreateProgram();
        GLES20.GlAttachShader(prog, vs);
        GLES20.GlAttachShader(prog, fs);
        GLES20.GlLinkProgram(prog);
        int[] ok = new int[1];
        GLES20.GlGetProgramiv(prog, GLES20.GlLinkStatus, ok, 0);
        if (ok[0] == 0)
        {
            // P3 收口（2026-12-08 全量审核）：链接失败路径一并回收 shader 与程序对象，不留 GL 孤儿
            var log = GLES20.GlGetProgramInfoLog(prog);
            GLES20.GlDeleteProgram(prog);
            GLES20.GlDeleteShader(vs);
            GLES20.GlDeleteShader(fs);
            throw new InvalidOperationException($"着色器[{name}] 链接失败：{log}");
        }
        GLES20.GlDeleteShader(vs);
        GLES20.GlDeleteShader(fs);
        return prog;
    }

    private static void CheckShader(int shader, string name, string what)
    {
        int[] ok = new int[1];
        GLES20.GlGetShaderiv(shader, GLES20.GlCompileStatus, ok, 0);
        if (ok[0] == 0)
            throw new InvalidOperationException($"{what} 着色器[{name}] 编译失败：{GLES20.GlGetShaderInfoLog(shader)}");
    }

    private void RecreateOutSurface(Surface? target)
    {
        if (_dpy is null) return;
        if (_outSurface is not null)
        {
            EGL14.EglDestroySurface(_dpy, _outSurface);
            _outSurface = null;
        }
        if (target is null || _config is null) return;
        // ⑬真 HDR 通路：HDR 输出面带 BT2020_PQ 色彩空间属性（扩展探测通过且源 HDR+HDR 档才置位），
        // SDR 维持默认色彩空间（现状口径）
        // 之十一：标注口路由（HDR 面但 PQ 扩展缺）不赌 EGL 色彩空间属性（严格驱动会拒建），
        // 面按默认属性建，色彩空间经系统标注口设置
        // 之十一标注口路由与属性面兜底已砍（老板 2026-12-20 23:56 令）：HDR 面只认 PQ 扩展在的设备，
        // PQ 全缺设备一律 SDR 面出画，不再赌任何补位口。
        int[] attribs = _hdrOutActive
            ? new[] { EglGlColorspace, EglGlColorspaceBt2020Pq, EglNone }
            : new[] { EglNone };
        _outSurface = EGL14.EglCreateWindowSurface(_dpy, _config, target, attribs, 0);
        if (_outSurface is null) throw new InvalidOperationException($"EGL 窗口面创建失败（HDR面={_hdrOutActive}，真机取证点）");
        // 上下文跟面走：重建后立即挂上，防下一拍 UpdateTexImage 无当前上下文
        // （vc166「只出一帧」同族隐患：销面即失 current，UpdateTexImage 在 RenderOutput 重挂之前跑）
        if (!EGL14.EglMakeCurrent(_dpy, _outSurface, _outSurface, _ctx))
            AuraLog.Info($"[Aura] 窗口面重建后挂上下文失败 eglError=0x{EGL14.EglGetError():X}（下拍 RenderOutput 重挂）");

        // vc41 日志纠偏：先查后打——原口径打的是 QuerySurface 之前的旧账（初始值恒 1x1），
        // vc40 真机「窗口面重建 1x1」即此错位（A/B 取证同帧查得 1264x711 实证面尺寸正常）。
        int[] w = new int[1], h = new int[1];
        if (EGL14.EglQuerySurface(_dpy, _outSurface, EglWidth, w, 0)) _outW = Math.Max(1, w[0]);
        if (EGL14.EglQuerySurface(_dpy, _outSurface, EglHeight, h, 0)) _outH = Math.Max(1, h[0]);
        AuraLog.Info($"[Aura] 窗口面重建 查得 {_outW}x{_outH} HDR面={_hdrOutActive}（真机取证点）");
    }

    /// <summary>原始统计图绘制（变化分通道用）：OES → 统计图直拷（_statsSize=16 小图）。
    /// 变化分与统计两路同帧共用一次绘制（_rawStatsDrawn 帧内去重，渲染线程单线程调用）。</summary>
    private void DrawRawStats()
    {
        if (_rawStatsDrawn) return; // 本帧已画（变化分/统计同帧共用）
        _rawStatsDrawn = true;
        GLES20.GlBindFramebuffer(GlFramebuffer, _statsFbo);
        GLES20.GlViewport(0, 0, _statsSize, _statsSize);
        GLES20.GlUseProgram(_statsProgram);
        GLES20.GlActiveTexture(GLES20.GlTexture0);
        GLES20.GlBindTexture(GlTextureExternalOes, _oesTex);
        GLES20.GlUniform1i(_statsLocTex, 0);
        UploadTexMatrix(_statsLocTexMatrix); // vc167 刀④：统计通道同套变换矩阵
        DrawQuad();
        GLES20.GlBindFramebuffer(GlFramebuffer, 0);
    }

    // —— 加工站插桩（帧加工站方案 12-03，老板 17:59 令；能力独立 12-04 双轨化；合成时间线 12-05）——
    // 流程：OES 帧 →（中性 uniform）320x180 FBO → GlReadPixels（双缓冲交替=prev/cur 帧对，免拷贝）→
    // 加工轨吃 cur → 2D 纹理；合成轨吃 prev+cur 出中间帧 → 2D 纹理。
    // 出画走合成时间线（RenderOutput）：每拍取已就绪最高质量帧，不相加不重复不空拍。
    // 音画质映射（HDR uniform）→ 输出面。任何异常返回 false=本帧跳过对应轨，帧照常走原路径，不吞帧。

    /// <summary>喂加工站一帧；返回 (加工帧就绪, 合成中间帧就绪)——加工帧渲 _fxTexOut，合成帧渲 _fxTexFi。</summary>
    private (bool fxFrame, bool blendFrame) TryStageInsert(IAuraFrameStage stage)
    {
        // 内存保护账（老板令「源是多少就以多少输入」的兜底红线）：内核输出固定源×4，
        // 4K 源输出 15360x8640 RGBA≈530MB 超限——不喂站（帧直通），读数注明，播放永不被站挤爆。
        if (_fxOversize) return (false, false);
        bool fxFrame = false, blendFrame = false;
        try
        {
            // 三刀之二同治（2026-12-23 老板令「全部落码」）：静止段不搬全帧——16×16 小图变化分判活
            // （1KB 读回≈0 开销，账随渲染线程逐帧常新），账新鲜且低于阈值=肉眼无变化：
            // 全帧读回/帧差/投递全跳过，加工帧复用上一账（屏保持口径不变）；账断=当运动帧（宁紧勿漏）。
            // 弱机实锤（vc54 真机）：全帧读回拷贝一趟 240ms，静止段逐帧搬就是整机 PPT 的主凶
            bool changeFresh = Environment.TickCount64 - _changeReadyMs < 500;
            bool statsStatic = _changeHasPrev && changeFresh && _changeScore < SrSkipDiffThreshold / 255f;
            bool sceneChanged;
            IntPtr curBuf, prevBuf;
            if (statsStatic)
            {
                sceneChanged = false; // 静止：不搬不加工，复用上一加工帧（贴账/复用口径照走）
                curBuf = prevBuf = IntPtr.Zero; // 静止段不投递，缓冲不动（防编译未用告警占位）
            }
            else
            {
            // 读回交替：本轮 cur=flip?B:A，prev=另一块（首帧无 prev，合成从第二帧起）
            bool flip = _fxReadFlip;
            curBuf = flip ? _fxInBufB : _fxInBufA;
            prevBuf = flip ? _fxInBufA : _fxInBufB;
            Java.Nio.ByteBuffer curBb = flip ? _fxInBbB! : _fxInBbA!;
            _fxReadFlip = !flip;

            // 第一遍：OES → 加工 FBO（320x180，中性 uniform=恒等映射，站输入吃原始帧）
            GLES20.GlBindFramebuffer(GlFramebuffer, _fxFbo);
            GLES20.GlViewport(0, 0, _fxW, _fxH);
            if (_oesTwoStage || _directOnlyMode || _fxProgram == 0)
            {
                // v23 两段管/直出模式：Output2D 不在班或 OES 走两段管，站输入第一遍改用统计直通程序
                // （OES 中性直出，恒等映射口径比原中性 uniform 链更纯，站输入差异可忽略）
                GLES20.GlUseProgram(_statsProgram);
                GLES20.GlActiveTexture(GLES20.GlTexture0);
                GLES20.GlBindTexture(GlTextureExternalOes, _oesTex);
                GLES20.GlUniform1i(_statsLocTex, 0);
                UploadTexMatrix(_statsLocTexMatrix); // 第一遍套 SurfaceTexture 变换矩阵（翻转/裁切）
            }
            else
            {
            GLES20.GlUseProgram(_fxProgram);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GlTextureExternalOes, _oesTex);
            GLES20.GlUniform1i(_fxLocTex, 0);
            UploadTexMatrix(_fxLocTexMatrix); // 第一遍套 SurfaceTexture 变换矩阵（翻转/裁切）
            }
            DrawQuad();
            CollectFxReadback(curBb); // 之一：读回落 PBO 队列下拍收（FBO 仍在班）
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);

            // 变化帧检测（老板 2026-12-05 00:48 令「有变化的帧才加工」+ 00:51 令「卡严：肉眼感知不出的才算没变」）：
            // prev（=上次加工输入）与 cur 帧差低于阈值=画面没变，跳过加工推理直接复用上一加工帧
            // （_fxTexOut 纹理仍在，合成时间线照常占位出画）；合成轨联动跳过（静止帧中间帧≈相同画面）。
            // 检测在 320x180 缩略图上算逐字节绝对差均值（SAD，0-255 尺度），微秒级零负担。
            // 阈值口径（老板 00:51 拍板从严）：压缩噪声典型 ≤0.3，肉眼可感变化 ≥1.5，
            // 取 0.8 留倍余量——宁可多加工，绝不漏肉眼可感变化。首帧必加工（无参照）。
            sceneChanged = !_fxPrevValid
                || FrameDiffSad(prevBuf, curBuf, _fxW * _fxH * 4) > SrSkipDiffThreshold;
            }

            // 之二：贴工作线程已完成账（有新账才贴纹理；贴走即归还缓冲，工作线程背压解除）
            lock (_fxWorkLock)
            {
                if (_fxWorkHasOut)
                {
                    _fxOutBb!.Rewind();
                    GLES20.GlActiveTexture(GLES20.GlTexture0);
                    GLES20.GlBindTexture(GLES20.GlTexture2d, _fxTexOut);
                    GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, _fxWorkOutW, _fxWorkOutH, 0, GlRgba, GlUnsignedByte, _fxOutBb);
                    fxFrame = true;
                    _fxOutUploaded = true;
                    _fxWorkOut = IntPtr.Zero; _fxWorkHasOut = false;
                    Monitor.Pulse(_fxWorkLock);
                }
                if (_fxWorkHasFi)
                {
                    _fxFiBb!.Rewind();
                    GLES20.GlActiveTexture(GLES20.GlTexture0);
                    GLES20.GlBindTexture(GLES20.GlTexture2d, _fxTexFi);
                    GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, _fxWorkFiW, _fxWorkFiH, 0, GlRgba, GlUnsignedByte, _fxFiBb);
                    blendFrame = true;
                    _fxWorkFi = IntPtr.Zero; _fxWorkHasFi = false;
                    Monitor.Pulse(_fxWorkLock);
                }
                if (_fxWorkOutFailed) _fxWorkOutFailed = false; // 加工轨失败账：本帧走原路径（口径同改前 EnhanceFrame=false）
            }
            // 没新账按复用口径出上一加工帧（屏保持加工后值，不回跳原帧=无加工/原帧交替闪烁）；
            // 首账前纹理未定义不复用（口径同改前：首帧必加工后才有效）。产出账照记（NotifyFrameReused）。
            if (!fxFrame && _fxOutUploaded)
            {
                fxFrame = true;
                stage.NotifyFrameReused();
            }

            // 投递：有变化且投递双缓冲有空位才 memcpy 投递（工作线程跟不上=跳帧投递，出画节奏不受拖累）
            if (sceneChanged)
            {
                int inBytes = _fxW * _fxH * 4;
                IntPtr free = IntPtr.Zero;
                lock (_fxWorkLock)
                {
                    if (_fxWorkBufAFree) { free = _fxWorkBufA; _fxWorkBufAFree = false; }
                    else if (_fxWorkBufBFree) { free = _fxWorkBufB; _fxWorkBufBFree = false; }
                }
                if (free != IntPtr.Zero)
                {
                    unsafe { System.Buffer.MemoryCopy((void*)curBuf, (void*)free, inBytes, inBytes); }
                    lock (_fxWorkLock)
                    {
                        _fxWorkIn = free; _fxWorkJobBuf = free;
                        _fxWorkInLen = inBytes; _fxWorkInW = _fxW; _fxWorkInH = _fxH;
                        Monitor.Pulse(_fxWorkLock);
                    }
                    _fxWorkPulse.Set();
                }
            }
            _fxPrevValid = true;
        }
        catch (Exception ex)
        {
            // 红线：站挂了跳过这一站，帧照常走引擎管线（不吞帧、不置失活旗——引擎本身没坏）
            LogOnceInWindow(ref _fxHookErrLogged, $"[Aura] 加工站插桩异常本帧跳过（帧直通引擎）：{ex.Message}");
        }
        return (fxFrame, blendFrame);
    }

    /// <summary>之一：加工读回 PBO 异步收账。本拍收上一拍账（栅栏就绪才收，未就绪同步兜底保 cur 恒为最新帧），
    /// 本帧读回落 PBO 队列待下拍收——渲染线程不再被全尺寸 GlReadPixels 强制 GPU 同步拖停（帧率九条之一）。</summary>
    private void CollectFxReadback(Java.Nio.ByteBuffer curBb)
    {
        int bytes = _fxW * _fxH * 4;
        if (_fxPbo is null)
        {
            _fxPbo = new int[2]; _fxFence = new long[2]; _fxPboPending = new bool[2];
            int[] pbo = new int[2];
            GLES30.GlGenBuffers(2, pbo, 0);
            for (int i = 0; i < 2; i++)
            {
                _fxPbo[i] = pbo[i];
                GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _fxPbo[i]);
                GLES30.GlBufferData(GLES30.GlPixelPackBuffer, bytes, null, GLES30.GlStreamRead);
            }
            GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
        }
        int collectIdx = (_fxPboIdx + 1) % 2;
        bool collected = false;
        if (_fxPboPending![collectIdx])
        {
            var wait = GLES30.GlClientWaitSync(_fxFence![collectIdx], 0, 4_000_000); // 最多等 4ms
            if (wait == GLES30.GlAlreadySignaled || wait == GLES30.GlConditionSatisfied)
            {
                GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _fxPbo[collectIdx]);
                var mapped = GLES30.GlMapBufferRange(GLES30.GlPixelPackBuffer, 0, bytes, GLES30.GlMapReadBit);
                if (mapped is Java.Nio.ByteBuffer mappedBb)
                {
                    try
                    {
                        curBb.Rewind(); mappedBb.Rewind();
                        curBb.Put(mappedBb);
                        collected = true;
                    }
                    catch { collected = false; }
                    GLES30.GlUnmapBuffer(GLES30.GlPixelPackBuffer);
                }
                GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
                GLES30.GlDeleteSync(_fxFence[collectIdx]);
                _fxPboPending[collectIdx] = false;
            }
            else
            {
                GLES30.GlDeleteSync(_fxFence[collectIdx]);
                _fxPboPending[collectIdx] = false;
            }
        }
        if (!collected)
        {
            // 同步兜底（首拍/栅栏未就绪/拷贝异常）：口径与改前一致，cur 恒为最新帧
            curBb.Rewind();
            GLES20.GlReadPixels(0, 0, _fxW, _fxH, GlRgba, GlUnsignedByte, curBb);
        }
        // 本帧读回落 PBO 队列，待下拍收
        GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, _fxPbo[_fxPboIdx]);
        GLES30.GlReadPixels(0, 0, _fxW, _fxH, GlRgba, GlUnsignedByte, 0);
        GLES30.GlBindBuffer(GLES30.GlPixelPackBuffer, 0);
        if (_fxFence![_fxPboIdx] != 0) GLES30.GlDeleteSync(_fxFence[_fxPboIdx]);
        _fxFence[_fxPboIdx] = GLES30.GlFenceSync(GLES30.GlSyncGpuCommandsComplete, 0);
        _fxPboPending[_fxPboIdx] = true;
        _fxPboIdx = collectIdx;
    }

    /// <summary>之二：推理工作线程。加工轨+合成轨在此串行跑（站实例单线程占用，无并发问题）；
    /// 输出经锁交接给渲染线程贴纹理（背压：上一输出未贴走不写下一帧）。渲染线程只承担 memcpy 投递与纹理上传。</summary>
    private void FxWorkerLoop(IAuraFrameStage stage)
    {
        while (!_fxWorkQuit)
        {
            _fxWorkPulse.WaitOne(200);
            if (_fxWorkQuit) break;
            IntPtr job, buf; int len, w, h;
            lock (_fxWorkLock)
            {
                job = _fxWorkIn;
                if (job == IntPtr.Zero) continue;
                _fxWorkIn = IntPtr.Zero;
                buf = _fxWorkJobBuf; _fxWorkJobBuf = IntPtr.Zero;
                len = _fxWorkInLen; w = _fxWorkInW; h = _fxWorkInH;
            }
            Volatile.Write(ref _fxBusy, 1);
            try
            {
                // 合成轨先吃自留 prev（=上一投递帧，与渲染线程 prev/cur 对齐口径）；首投递无 prev 跳过
                if (_fxWorkerPrevValid &&
                    stage.BlendFrames(_fxWorkerPrevBuf, job, w, h, _fxWorkerFiBuf, len))
                {
                    lock (_fxWorkLock)
                    {
                        while (_fxWorkHasFi && !_fxWorkQuit) Monitor.Wait(_fxWorkLock, 100);
                        if (!_fxWorkQuit)
                        {
                            _fxWorkFi = _fxWorkerFiBuf; _fxWorkFiW = w; _fxWorkFiH = h; _fxWorkHasFi = true;
                            Monitor.Pulse(_fxWorkLock);
                        }
                    }
                }
                // 加工轨：等上一输出被贴走再写（背压）
                lock (_fxWorkLock)
                {
                    while (_fxWorkHasOut && !_fxWorkQuit) Monitor.Wait(_fxWorkLock, 100);
                }
                if (!_fxWorkQuit)
                {
                    if (stage.EnhanceFrame(job, len, w, h, _fxWorkerOutBuf, (int)_fxOutBytes, out var ow, out var oh))
                    {
                        lock (_fxWorkLock)
                        {
                            if (!_fxWorkQuit)
                            {
                                _fxWorkOut = _fxWorkerOutBuf; _fxWorkOutW = ow; _fxWorkOutH = oh; _fxWorkHasOut = true;
                                Monitor.Pulse(_fxWorkLock);
                            }
                        }
                    }
                    else _fxWorkOutFailed = true; // 站拒帧：渲染线程本帧走原路径（口径同改前）
                }
                // 留 prev（工作线程侧拷贝，不占渲染线程）
                unsafe { System.Buffer.MemoryCopy((void*)job, (void*)_fxWorkerPrevBuf, len, len); }
                _fxWorkerPrevValid = true;
            }
            catch (Exception ex)
            {
                _fxWorkOutFailed = true;
                LogOnceInWindow(ref _fxWorkErrLogged, $"[Aura] 加工工作线程异常本帧跳过（帧直通引擎）：{ex.Message}");
            }
            finally
            {
                lock (_fxWorkLock)
                {
                    if (buf == _fxWorkBufA) _fxWorkBufAFree = true;
                    else if (buf == _fxWorkBufB) _fxWorkBufBFree = true;
                    Monitor.Pulse(_fxWorkLock);
                }
                Volatile.Write(ref _fxBusy, 0);
            }
        }
    }

    /// <summary>帧差检测（老板 2026-12-05 令）：两帧 RGBA 缓冲逐字节绝对差均值（0-255 尺度）。
    /// unsafe 指针直读（320x180x4≈230KB，一次线性扫约 0.1ms）；长度不齐或空指针=按「有变化」处理（从严）。</summary>
    private static unsafe float FrameDiffSad(IntPtr a, IntPtr b, int bytes)
    {
        if (a == IntPtr.Zero || b == IntPtr.Zero || bytes <= 0) return float.MaxValue; // 从严：异常按有变化
        // vc54 无损写法：SAD 走 NEON（装机自检对答案，不过=托管回退，口径逐位一致）
        long acc = AuraArgbInterop.SadRgb(a, b, bytes);
        return (float)((double)acc / bytes);
    }

    // —— 批插档（方案稿 03/04 节落点 08/09）：采集→环账→批插节点→空拍出画 ——






    /// <summary>逐帧路径异常日志限流（2026-12-23 老板令「刷屏必须剔除」收口）：首三次必报定病根，之后永久静音。</summary>
    private void LogOnceInWindow(ref int loggedCount, string message)
    {
        if (loggedCount > 3) return;
        loggedCount++;
        AuraLog.Sink?.Invoke(message);
    }

















    /// <summary>加工资源懒建（渲染线程一次）：FBO+工作纹理+输出纹理+共享内存（HGlobal+DirectBuffer 包装）。</summary>
    private void EnsureStageResources()
    {
        try
        {
            // 加工 FBO + 320x180 颜色纹理（第一遍渲染目标）
            int[] tex = new int[1];
            GLES20.GlGenTextures(1, tex, 0);
            _fxColorTex = tex[0];
            GLES20.GlBindTexture(GLES20.GlTexture2d, _fxColorTex);
            GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, _fxW, _fxH, 0, GlRgba, GlUnsignedByte, null);
            int[] fbo = new int[1];
            GLES20.GlGenFramebuffers(1, fbo, 0);
            _fxFbo = fbo[0];
            GLES20.GlBindFramebuffer(GlFramebuffer, _fxFbo);
            GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, _fxColorTex, 0);
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);

            // 内核输出纹理（2D，尺寸按内核实际输出在 TryStageInsert 上传）
            int[] outTex = new int[1];
            GLES20.GlGenTextures(1, outTex, 0);
            _fxTexOut = outTex[0];
            GLES20.GlBindTexture(GLES20.GlTexture2d, _fxTexOut);
            GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlLinear);
            GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlLinear);

            // 合成中间帧纹理（2D，320x180 同尺寸；能力独立 12-04）
            int[] fiTex = new int[1];
            GLES20.GlGenTextures(1, fiTex, 0);
            _fxTexFi = fiTex[0];
            GLES20.GlBindTexture(GLES20.GlTexture2d, _fxTexFi);
            GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlLinear);
            GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlLinear);

            // 共享内存：GL 读回与内核共用同一块（HGlobal + DirectBuffer 包装，零拷贝）。
            // 读回双缓冲 A/B 逐帧交替=prev/cur 帧对（免拷贝，能力独立 12-04）；加工输出与合成中间帧各一块。
            // 输出缓冲按内核实际输出（源×4，模型固定 4 倍上采样）分配；超限走内存保护账不建
            long outW4 = (long)_fxW * 4, outH4 = (long)_fxH * 4;
            _fxOutBytes = outW4 * outH4 * 4;
            if (_fxOutBytes > 384L * 1024 * 1024)
            {
                _fxOversize = true;
                AuraLog.Sink?.Invoke($"[Aura] 加工站内存保护：源 {_fxW}x{_fxH} 输出 {outW4}x{outH4} 超限（{_fxOutBytes / 1024 / 1024}MB），加工/合成不喂帧直通");
                return;
            }
            _fxInBufA = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)((long)_fxW * _fxH * 4));
            _fxInBufB = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)((long)_fxW * _fxH * 4));
            _fxOutBuf = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)_fxOutBytes);
            _fxFiBuf = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)((long)_fxW * _fxH * 4));
            _fxInBbA = WrapDirectBuffer(_fxInBufA, (int)((long)_fxW * _fxH * 4));
            _fxInBbB = WrapDirectBuffer(_fxInBufB, (int)((long)_fxW * _fxH * 4));
            _fxOutBb = WrapDirectBuffer(_fxOutBuf, (int)_fxOutBytes);
            _fxFiBb = WrapDirectBuffer(_fxFiBuf, (int)((long)_fxW * _fxH * 4));
            // 之二：推理工作线程资源（投递双缓冲+自留 prev+输出/合成中转），随站资源同生命周期
            int inBytes = (int)((long)_fxW * _fxH * 4);
            _fxWorkBufA = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)inBytes);
            _fxWorkBufB = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)inBytes);
            _fxWorkerPrevBuf = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)inBytes);
            _fxWorkerOutBuf = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)_fxOutBytes);
            _fxWorkerFiBuf = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)inBytes);
            _fxWorkBufAFree = true; _fxWorkBufBFree = true;
            _fxWorkerPrevValid = false; _fxOutUploaded = false;
            if (_fxWorker is null)
            {
                var stageRef = _frameStage;
                if (stageRef is not null)
                {
                    _fxWorkQuit = false;
                    _fxWorker = new Thread(() => FxWorkerLoop(stageRef)) { Name = "aura-fx-worker", IsBackground = true };
                    _fxWorker.Start();
                }
            }
            _fxPrevValid = false;
            _fxReadFlip = false;
            _fxResReady = true;
            // 整帧预热（乙令 2026-12-04 拍板）：建站后立即空跑一帧内核，把模型首帧初始化（算子编译/内存池等）
            // 摊在这里，不落到用户第一帧。复用已分配的 _fxInBufA（内容无所谓，只为触发初始化）作输入、_fxOutBuf 作输出；
            // 计时落日志作首帧耗时基线数据点。非致命：预热失败不关站，后续真实帧照常走 TryStageInsert。
            // 本方法在渲染循环站在班旗 try 块内被调（看门狗已按站在班旗放宽），预热耗时不会误摘挂点。
            // 2026-12-05 真机实锤收口：预热改小尺寸（≤320x180 等比）——预热目的只是模型初始化，小帧同样达成；
            // 全尺寸预热在真机=首帧前先冻几秒到几十秒（Sd320 落地前 1080P 预热=几十块切块推理），出音不出画同根。
            try
            {
                int pw = Math.Min(_fxW, 320), ph = Math.Min(_fxH, Math.Max(1, _fxH * 320 / Math.Max(1, _fxW)));
                // 预热成功只计时不落账（黄2）：初始化达成即目的，失败才落日志不关站
                if (_frameStage?.EnhanceFrame(_fxInBufA, (int)((long)_fxW * _fxH * 4), pw, ph,
                        _fxOutBuf, (int)_fxOutBytes, out var ow, out var oh) != true)
                {
                    AuraLog.Sink?.Invoke("[Aura] 加工站预热未过（内核返回 false），不关站，真实帧照常尝试");
                }
            }
            catch (Exception preheatEx)
            {
                AuraLog.Sink?.Invoke($"[Aura] 加工站预热异常不致命，帧直通兜底：{preheatEx.Message}");
            }
        }
        catch (Exception ex)
        {
            FreeStageResources();
            AuraLog.Sink?.Invoke($"[Aura] 加工站资源创建失败，帧直通引擎：{ex.Message}");
        }
    }

    /// <summary>把原生内存包成 DirectBuffer（JNIEnv.NewDirectByteBuffer 返回本地引用 nint，
    /// 转托管包装交 GC 托管生命周期；包装失败抛异常交加工站关站兜底）。</summary>
    private static Java.Nio.ByteBuffer WrapDirectBuffer(IntPtr buf, int len)
    {
        nint h = JNIEnv.NewDirectByteBuffer(buf, len);
        if (h == 0) throw new InvalidOperationException("DirectBuffer 包装失败（JNIEnv.NewDirectByteBuffer 不可用）");
        return Java.Lang.Object.GetObject<Java.Nio.ByteBuffer>(h, JniHandleOwnership.TransferLocalRef)
            ?? throw new InvalidOperationException("DirectBuffer 包装转换失败");
    }

    /// <summary>释放加工站资源（GL 对象仅渲染线程调；HGlobal 幂等，异常路径与退场路径都安全）。</summary>
    private void FreeStageResources()
    {
        _fxResReady = false;
        // 之二：停推理工作线程（置退场旗+唤醒，等收尾；超时不等=缓冲不释放防悬垂写，随进程回收）
        _fxWorkQuit = true;
        try { _fxWorkPulse.Set(); } catch { }
        bool workerStopped = true;
        if (_fxWorker is { } wk && wk.IsAlive)
        {
            try { wk.Join(1500); } catch { }
            workerStopped = !(wk.IsAlive);
        }
        if (workerStopped)
        {
            foreach (var p in new[] { _fxWorkBufA, _fxWorkBufB, _fxWorkerPrevBuf, _fxWorkerOutBuf, _fxWorkerFiBuf })
            {
                if (p != IntPtr.Zero) System.Runtime.InteropServices.Marshal.FreeHGlobal(p);
            }
        }
        else AuraLog.Sink?.Invoke("[Aura] 加工工作线程收尾超时，缓冲随进程回收（防悬垂写不释放）");
        _fxWorkBufA = _fxWorkBufB = _fxWorkerPrevBuf = _fxWorkerOutBuf = _fxWorkerFiBuf = IntPtr.Zero;
        _fxWorker = null; _fxWorkQuit = false;
        _fxWorkIn = _fxWorkJobBuf = _fxWorkOut = _fxWorkFi = IntPtr.Zero;
        _fxWorkHasOut = _fxWorkHasFi = _fxWorkOutFailed = false;
        _fxWorkerPrevValid = false; _fxOutUploaded = false;
        // 之一：PBO/栅栏释放（GL 对象随上下文；栅栏句柄尽力删）
        if (_fxPbo is not null)
        {
            try
            {
                if (_fxFence is not null)
                    for (int i = 0; i < _fxFence.Length; i++)
                    {
                        if (_fxFence[i] != 0) { GLES30.GlDeleteSync(_fxFence[i]); _fxFence[i] = 0; }
                    }
                GLES30.GlDeleteBuffers(_fxPbo.Length, _fxPbo, 0);
            }
            catch { /* GL 上下文已失等边界 */ }
        }
        _fxPbo = null; _fxFence = null; _fxPboPending = null; _fxPboIdx = 0;
        try
        {
            if (_fxFbo != 0) { GLES20.GlDeleteFramebuffers(1, new[] { _fxFbo }, 0); _fxFbo = 0; }
            if (_fxColorTex != 0) { GLES20.GlDeleteTextures(1, new[] { _fxColorTex }, 0); _fxColorTex = 0; }
            if (_fxTexOut != 0) { GLES20.GlDeleteTextures(1, new[] { _fxTexOut }, 0); _fxTexOut = 0; }
            if (_fxTexFi != 0) { GLES20.GlDeleteTextures(1, new[] { _fxTexFi }, 0); _fxTexFi = 0; }
        }
        catch { /* GL 上下文已失等边界：HGlobal 释放不依赖 GL */ }
        foreach (var p in new[] { _fxInBufA, _fxInBufB, _fxOutBuf, _fxFiBuf })
        {
            if (p != IntPtr.Zero) System.Runtime.InteropServices.Marshal.FreeHGlobal(p);
        }
        _fxInBufA = IntPtr.Zero;
        _fxInBufB = IntPtr.Zero;
        _fxOutBuf = IntPtr.Zero;
        _fxFiBuf = IntPtr.Zero;
        _fxInBbA = null;
        _fxInBbB = null;
        _fxOutBb = null;
        _fxFiBb = null;
        _fxPrevValid = false;
    }

    /// <summary>把任意 4x4 矩阵灌入上传缓冲并喂给着色器（加工第二遍恒等矩阵用）。</summary>
    private void UploadMatrix(int location, float[] m)
    {
        if (location < 0 || _texMatrixBuf is null) return;
        _texMatrixBuf.Clear();
        _texMatrixBuf.Put(m);
        _texMatrixBuf.Position(0);
        GLES20.GlUniformMatrix4fv(location, 1, false, _texMatrixBuf);
    }

    private void RenderOutput(bool fxFrame = false, bool blendFrame = false, bool realFrame = false, int blendTex = 0, int overrideTex = 0)
    {
        if (_dpy is null || _ctx is null) return;
        if (_outSurface is null) return;
        // vc167 刀⑤：EGL 出口失败不再静默——MakeCurrent/SwapBuffers 任一失败连续超阈值即置失活旗，
        // 内核看门狗（B15/R1）摘引擎回直出。原实现吞掉失败：首帧后出口失效=引擎活着却永不出画，
        // 心跳照跳看门狗失明，真机 vc166 实锤「只出一帧冻住」。
        if (!EGL14.EglMakeCurrent(_dpy, _outSurface, _outSurface, _ctx))
        {
            MarkEglFailure("MakeCurrent");
            return;
        }
        // 合成时间线（老板 2026-12-05 00:2x 令「合」定稿）：加工帧与直出帧按时间戳合成同一条流——
        // 每一拍取「该时刻已就绪的最高质量帧」：加工帧就绪则占位，未就绪由合成中间帧顶上，
        // 再未就绪由直出帧顶上；不相加、不重复、不空拍（旧「加工一次+合成二次出画」相加模式退位）。
        // 已知代价：加工帧锐利/直出帧偏软的「清晰度呼吸感」，缓解=直出帧轻处理对齐 + 高算力机型直出占比趋零。
        // blendTex 非 0=合成中间帧纹理（精简版无 _fxTexFi）
        bool fxPath;
        int tex;
        if (overrideTex != 0) { fxPath = true; tex = overrideTex; } // vc75：指定纹理出画（捕获环真帧走 2D 全链）
        else if (fxFrame) { fxPath = true; tex = _fxTexOut; }        // 加工帧：最高质量，占位
        else if (blendFrame) { fxPath = true; tex = blendTex != 0 ? blendTex : _fxTexFi; }    // 加工未就绪：合成中间帧顶上
        else { fxPath = false; tex = 0; }                        // 双未就绪：直出帧顶上（不空拍）
        // vc30横屏热修 2026-12-08：出口尺寸每帧重查——转屏/布局变化时 TextureView 缓冲随视图变，
        // EGL 窗口面跟窗走，但旧口径只在挂面时查一次，视口停留旧尺寸=画面按旧尺寸画在视图左上角、
        // 其余全黑（真机横屏实锤：竖屏挂面后转横屏，画面缩成竖屏尺寸一小块）。EglQuerySurface 读
        // 驱动缓存值，每帧两查开销可忽略；查询失败沿用旧值不挡渲染。
        if (EGL14.EglQuerySurface(_dpy, _outSurface, EglWidth, _outWq, 0) && _outWq[0] > 0) _outW = _outWq[0];
        if (EGL14.EglQuerySurface(_dpy, _outSurface, EglHeight, _outHq, 0) && _outHq[0] > 0) _outH = _outHq[0];
        GLES20.GlViewport(0, 0, _outW, _outH);
        GLES20.GlDisable(GLES20.GlBlend); // vc130 出口不透明化：帧四边形禁混合整面覆写（水印自开自关不受影响），防混合态残留把 A 通道洗成 0
        DrawFrame(fxPath, tex);
        _watermark.Draw(_outW, _outH); // 起播水印叠画在正片之后、上屏之前（3 秒自动消失，异常退场不挡播放）
        VerifyOutNotBlack(); // vc127：出口读回自愈账（HDR 面全黑降 SDR；SDR 面全黑落账定病根）
        if (!EGL14.EglSwapBuffers(_dpy, _outSurface))
        {
            MarkEglFailure("SwapBuffers");
            return;
        }
        _renderWatch.RecordSuccess(); // 出口恢复：清失败账，间歇失败不误伤
        // v25 频闪探针已收摊（老板 12-08 20:1x 令「把刷屏去掉」）：5 秒一次的路径分布日志删除，
        // 频闪定案早已收口，探针历史使命完成；首帧出画与 A/B 取证为一次性打点，保留。
        if (realFrame && !_firstOutLogged)
        {
            _firstOutLogged = true;
            // v24 探针：首帧出画落账。旧标签「路径=直出」跟的是合成时间线帧源（加工/合成/直出顶上），
            // 不是 GL 走管——真机被误读成「没走转换链」（2026-12-20 老板令追问实锤）。改双口径如实报：
            // 帧源=合成时间线口径；转换链=两段（OES→中间2D→Output2D，SDR→PQ 编码在此链）/一段直出。
            string frameSrc = fxFrame ? "加工帧" : blendFrame ? "合成中间帧" : "直出帧顶上";
            bool twoPass = _hdrOutActive && _fxProgram != 0;
            AuraLog.Sink?.Invoke($"[Aura] 首帧出画（帧源={frameSrc}，转换链={(twoPass ? "两段" : "一段直出")}）");
            FirstFrameOut?.Invoke(); // 首帧出画沿（2026-12-09 病根修复）：内核进出画账、壳层撤遮罩改吃本沿
        }
        if (realFrame) _watermark.NotifyRealFrame(); // 真帧实际上屏才锚定水印时间线（2026-12-08 老板令：稳定出画 3 秒后起版）
        AuraVideoEngine.NoteFirstFrameOnScreen(); // 首帧上屏信号（12-05 音画同出令：音频闸门据此放行）
    }

    /// <summary>vc127 出口读回自愈账：真出画沿每 300ms 读回出口面中心 16x16 小样（1KB，同步读开销可忽略）。
    /// 连续 5 拍全黑（内容在流=真帧沿在推进）→HDR 面在班即降回 SDR 面（vc26 实证路径）自愈；
    /// SDR 面仍全黑=坐实 GL 产出路径病（OES 采样/栅栏/转换链），落账定病根不瞎猜。
    /// 读回读的是 GL 画出去的内容，屏端合成好坏不在此账——全黑=GL 就没画出东西，这一刀先定生死。</summary>
    private void VerifyOutNotBlack()
    {
        if (_bypassActive) return; // 旁路期解码直出屏，GL 出口不在班
        var now = Environment.TickCount64;
        if (_hdrCheckLastMs >= 0 && now - _hdrCheckLastMs < 300) return;   // ~300ms 一查
        _hdrCheckLastMs = now;
        try
        {
            const int n = 16;
            using var bb = Java.Nio.ByteBuffer.AllocateDirect(n * n * 4);
            GLES20.GlReadPixels((_outW - n) / 2, (_outH - n) / 2, n, n, GLES20.GlRgba, GLES20.GlUnsignedByte, bb);
            byte max = 0, maxA = 0;
            for (int i = 0; i < n * n * 4; i++)
            {
                byte b = (byte)(bb.Get(i) & 0xff);
                if (b > max) max = b;
                if ((i & 3) == 3 && b > maxA) maxA = b; // 每 4 字节一组的 A 通道峰值（vc130 不透明化取证）
            }
            if (!_outAlphaLogged)
            {
                _outAlphaLogged = true;
                AuraLog.Sink?.Invoke($"[Aura] 出口读回 alpha峰值={maxA}（vc130 不透明化取证，一次性账）");
                if (max > 0 && maxA == 0)
                    AuraLog.Sink?.Invoke("[Aura] 出口内容透明度=0 实锤：RGB 有内容但全透明，合成器当透明层丢弃=黑屏病根（vc130 取证）");
            }
            if (max == 0)
            {
                _hdrBlackVotes++;
                if (_hdrBlackVotes == 1)
                    AuraLog.Sink?.Invoke($"[Aura] 出口读回全黑首票：面={(_hdrOutActive ? "HDR" : "SDR")} {_outW}x{_outH}（vc127 取证点，连续 5 票降面/定病根）");
                if (_hdrBlackVotes >= 5)
                {
                    if (_hdrOutActive)
                    {
                        _hdrOutBlocked = true;   // 下拍 wantHdr=false 自动重建 SDR 面（vc26 实证路径）
                        AuraLog.Sink?.Invoke("[Aura] HDR出口连续全黑实锤 → 降回SDR面自愈（vc127：PQ转换链/合成嫌疑坐实，SDR面继续取证）");
                    }
                    else
                    {
                        _hdrBlackVotes = 0;   // SDR 面也全黑：票数清零防刷屏，病根=GL 产出路径，账已立
                        AuraLog.Sink?.Invoke("[Aura] SDR面出口仍连续全黑 → 坐实GL产出路径病（OES采样/栅栏/转换链），非面之罪（vc127 定病根账）");
                    }
                }
            }
            else _hdrBlackVotes = 0;   // 出口有内容：清票
        }
        catch { /* 读回失败不挡渲染：账断下拍再查 */ }
    }

    /// <summary>画一帧到当前出口：fxPath=true 走 2D 纹理（加工/合成输出，恒等矩阵——翻转已在第一遍处理），
    /// false 走原 OES 直渲（站关=零差异零开销）。</summary>
    private void DrawFrame(bool fxPath, int fxTex)
    {
        if (_directOnlyMode) { DrawFrameDirect(fxPath, fxTex); return; } // Tier0 直出保底（v23）
        // vc41 黑屏定因修复（老板 2026-12-08 13:3x 令「快点」）：真机 A/B 取证跨版本对表实锤——OES 全链程序
        // 直出输出黑帧（vc40 A/B 最大差 255 vs 正常版本 65-82；vc38 每 5s 40 帧 OES 直出黑=频闪真因，错记插帧；
        // vc39/40 停插帧后 100% 直出=常黑）。直出整体改走两段管（OES→统计直通中间 2D→Output2D 全链上屏），
        // 两段均在本机实证出画（vc40 B 渲染=统计直通、vc38 插值帧=2D 全链）。
        // 老板 2026-12-08 18:0x 令「留啊」：两段管定版保留，OES 直出不还原，本判据即定版路径。
        // 2026-12-13 探针定案（vc38 真机实锤）：Output(OES) 全链程序在该驱动编译过但执行输出黑，
        // 参数层四项嫌疑全豁免、离屏同黑=纯程序体病。老板令「砍掉轻锐化，全部都只一段」：
        // 直出（无映射语义）统一走统计直通一段上屏（真机反复实证出画），两段管与 OES 全链退役。
        if (!fxPath)
        {
            // vc130 插帧上场（老板死命令「插帧真出画」）：SDR 源同样走加工/插帧链——撤 12-13
            // 「SDR 面 SDR 源一段直出零开销」省算力捷径（真机实锤该捷径下插帧/超分零参与：
            // vc128/129 站账「超分0步 插帧0帧」）。老板现验收口径优先，覆盖旧令。
            // 链路与 HDR 面同构（OES→统计直通中间2D→超分→Output2D），SDR 输出编码 uHdrOut=0
            //（uniform 跟 _hdrOutActive 走，SDR 面 sRGB 电平域，不碰 PQ）。
            if (_fxProgram != 0)
            {
                if (UpscaleDue)
                {
                    // 方案稿 07 节时序 3→4：中间2D 出源分辨率 → EASU+RCAS 超分到呈现分辨率 → Output2D 在呈现分辨率执行。
                    // 真机红线（vc50 马赛克/分辨率下降教训）：超分任何一环失败都重出呈现分辨率中间2D 走原链，
                    // 绝不把源分辨率帧当最终出画（vc50 分辨率下降病根即此）。
                    // vc53 预算口径扩账：源分辨率中间遍计入预算（门槛撤后 4K 源中间遍本身是大头，
                    // 只测超分遍会漏账——整条超分链增量一起过 8ms×3 闸）。
                    _upWatch.Restart();
                    DrawFrameHdrMid(_fxW, _fxH);
                    if (_hdrMidFbo == 0) { DrawFrameDirect(fxPath, fxTex); return; } // 中间目标建失败：Tier0 直出保底
                    _upPass.EnsurePrograms();
                    // 老板 2026-12-30 令「按分辨率超分，按屏幕尺寸挂画」：出口跟真机分辨率走（源长边贴屏长边），
                    // 不被呈现窗口拖小；窗口只做挂画映射（超分通道恢复视口，Output2D 按屏挂画）。
                    (int srW, int srH) = AuraVideoEngine.SrOutSize(_fxW, _fxH);
                    _upPass.Resize(srW, srH);
                    int upTex = _upPass.Draw(_hdrMidTex, _fxW, _fxH, srW, srH,
                        AuraHdrUpscalePass.SharpnessStops(null), DrawQuad);
                    _upWatch.Stop();
                    if (upTex != 0)
                    {
                        // 分片加工站（老板 2026-12-30 令）：伸缩式片长时钟替代预算闸降档——
                        // 本单元实测耗时放不进片钟=本片剩余交原链；新片新时钟不记仇（无档位、无会话不回升）。
                        double upCostMs = _upWatch.Elapsed.TotalMilliseconds;
                        bool over;
                        lock (_stationGate)
                        {
                            // 2026-12-30 口径修正（老板令「全部落」）：超钟判定按 GPU 累计账（本片已花+本步成本），
                            // 墙钟与花销无关、结构性片尾弃步的病根就此拔除。
                            over = _stationClock is not null && !_stationClock.CanSpend(upCostMs, _stationAccount?.TotalMs ?? 0);
                            _stationAccount?.SetUpRes(srW, srH); // 读数按分辨率（老板令）：出口尺寸灌账
                            _stationAccount?.AddUp(upCostMs, !over);
                        }
                        if (over)
                        {
                            if (!_upFailLogged) { _upFailLogged = true; AuraLog.Sink?.Invoke("[Aura][站] 片时钟耗尽，超分交原链（新片重开不降档）"); }
                            upTex = 0;
                        }
                    }
                    if (upTex != 0)
                    {
                        fxPath = true;
                        fxTex = upTex;
                        SrOutW = srW; SrOutH = srH; SrOutStampMs = Environment.TickCount64; // 读数按分辨率（老板令）：出口实际尺寸灌账
                    }
                    else
                    {
                        // 回退原链：中间2D 重出呈现分辨率（vc50 分辨率下降病根的封堵）
                        if (!_upFailLogged) { _upFailLogged = true; AuraLog.Sink?.Invoke("[Aura] 超分Pass未出画，回退原链呈现分辨率（真机红线：不降分辨率）"); }
                        DrawFrameHdrMid(_outW, _outH);
                        if (_hdrMidFbo == 0) { DrawFrameDirect(fxPath, fxTex); return; }
                        fxPath = true;
                        fxTex = _hdrMidTex;
                    }
                }
                else
                {
                    DrawFrameHdrMid(_outW, _outH);
                    if (_hdrMidFbo == 0) { DrawFrameDirect(fxPath, fxTex); return; } // 中间目标建失败：Tier0 直出保底
                    fxPath = true;
                    fxTex = _hdrMidTex;
                }
            }
            else { DrawFrameDirect(fxPath, fxTex); return; }
        }
        if (fxPath && _fxProgram == 0) { DrawFrameDirect(fxPath, fxTex); return; } // Output2D 不在班：2D 路径 Tier0（v23）
        if (!fxPath && _program == 0) { DrawFrameDirect(fxPath, fxTex); return; }  // 护栏：OES 程序不在班走 Tier0
        if (fxPath)
        {
            // 加工帧路径：2D 纹理走同一套转换（OutputFragSrc2D 与 OES 版同体）。
            GLES20.GlUseProgram(_fxProgram);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GLES20.GlTexture2d, fxTex);
            GLES20.GlUniform1i(_fxLocTex, 0);
            UploadMatrix(_fxLocTexMatrix, _fxIdentity);
        }
        else
        {
            // 原路径：外部 OES 纹理直渲（站关=零差异零开销）
            GLES20.GlUseProgram(_program);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GlTextureExternalOes, _oesTex);
            GLES20.GlUniform1i(_locTex, 0);
            UploadTexMatrix(_locTexMatrix); // vc167 刀④：套变换矩阵，画面正立
        }
        int locStd = fxPath ? _fxLocStd : _locStd;
        int locGamma = fxPath ? _fxLocGamma : _locGamma;
        GLES20.GlUniform1f(locStd, _uniforms.Standard);
        GLES20.GlUniform1f(locGamma, _uniforms.Gamma);
        // ⑬真 HDR 通路：输入解码开关跟源色彩传输走（PQ/HLG=标准 EOTF），输出编码开关跟 BT2020_PQ 面走
        GLES20.GlUniform1f(fxPath ? _fxLocHdrIn : _locHdrIn, AuraAdaptivePolicy.IsHdrSource(AuraVideoEngine.SourceColorTransfer) ? 1f : 0f);
        GLES20.GlUniform1f(fxPath ? _fxLocHdrOut : _locHdrOut, _hdrOutActive ? 1f : 0f); // 编码开关跟 BT2020_PQ 面走
        // 挂画按屏幕尺寸（老板 2026-12-30 令）：最终上屏视口恒=出口面实查尺寸——超分/中间遍的视口残留一律不外溢，
        // 高清纹理在此按屏映射出画（vc115 横输入尺寸病根的根封堵）。
        GLES20.GlViewport(0, 0, _outW, _outH);
        DrawQuad();
    }

    /// <summary>直出主路径（2026-12-13 老板令「全部都只一段」）：OES 走统计直通一段上屏（真机反复实证出画），
    /// 2D 走中性拷贝。vc38 探针定案后直出不再碰全链程序，两段管退役。</summary>
    private void DrawFrameDirect(bool fxPath, int fxTex)
    {
        GLES20.GlUseProgram(fxPath ? _copyProgram : _statsProgram);
        GLES20.GlActiveTexture(GLES20.GlTexture0);
        if (fxPath)
        {
            GLES20.GlBindTexture(GLES20.GlTexture2d, fxTex);
            GLES20.GlUniform1i(_copyLocTex, 0);
            UploadMatrix(_copyLocTexMatrix, _fxIdentity);
        }
        else
        {
            GLES20.GlBindTexture(GlTextureExternalOes, _oesTex);
            GLES20.GlUniform1i(_statsLocTex, 0);
            UploadTexMatrix(_statsLocTexMatrix); // 套 SurfaceTexture 变换矩阵（画面正立）
        }
        GLES20.GlViewport(0, 0, _outW, _outH); // 挂画按屏幕尺寸（老板 2026-12-30 令）：直出保底同样按屏挂画
        DrawQuad();
    }

    /// <summary>超分是否本帧介入（2026-12-21 深夜老板令「门槛全部撤掉 只考虑性能 不考虑什么门槛屏幕」）：
    /// 原 1.25 倍长边门槛已撤——只要平台开关在班就介入，缩小场景同样过 EASU+RCAS
    /// （降采样过核=超采样抗锯齿，比单遍双线性下采样干净）。
    /// 分片加工站（2026-12-30 令）：性能唯一闸=片长时钟（逐单元 CanSpend，耗尽交原链，新片重开）。</summary>
    private bool UpscaleDue
    {
        get
        {
            return AuraVideoEngine.SrUpscaleEnabled;
        }
    }

    /// <summary>HDR 改道第一遍：OES → 全尺寸中间 2D（统计直通，真机实证可编译体），变换矩阵第一遍套完。
    /// 方案稿落码 v2：尺寸参数化——超分介入时出源分辨率（超分输入口径），原链出呈现分辨率。</summary>
    private void DrawFrameHdrMid(int w, int h)
    {
        // vc88 刀三：暂存缓冲改现成 _prevFboScratch（原每发 IntBuffer.Allocate(1) 一次堆分配+GC 压力）
        var prevFbo = _prevFboScratch;
        prevFbo[0] = 0;
        GLES20.GlGetIntegerv(GLES20.GlFramebufferBinding, prevFbo, 0);
        EnsureHdrMidTarget(w, h);
        GLES20.GlBindFramebuffer(GlFramebuffer, _hdrMidFbo);
        GLES20.GlViewport(0, 0, w, h);
        GLES20.GlUseProgram(_statsProgram);
        GLES20.GlActiveTexture(GLES20.GlTexture0);
        GLES20.GlBindTexture(GlTextureExternalOes, _oesTex);
        GLES20.GlUniform1i(_statsLocTex, 0);
        UploadTexMatrix(_statsLocTexMatrix); // 第一遍套 SurfaceTexture 变换矩阵（翻转/裁切），第二遍恒等
        DrawQuad();
        GLES20.GlBindFramebuffer(GlFramebuffer, prevFbo[0]);
    }

    private void EnsureHdrMidTarget(int w, int h)
    {
        if (_hdrMidFbo != 0 && _hdrMidW == w && _hdrMidH == h) return;
        DestroyHdrMidTarget();
        (_hdrMidTex, _hdrMidFbo) = CreateAbTarget(w, h, halfFloat: false); // RGBA8：16F 配置本机选不上，不赌驱动
        _hdrMidW = w; _hdrMidH = h;
    }

    private void DestroyHdrMidTarget()
    {
        if (_hdrMidTex != 0) { GLES20.GlDeleteTextures(1, new[] { _hdrMidTex }, 0); _hdrMidTex = 0; }
        if (_hdrMidFbo != 0) { GLES20.GlDeleteFramebuffers(1, new[] { _hdrMidFbo }, 0); _hdrMidFbo = 0; }
    }

    /// <summary>建 A/B 目标（纹理 + FBO，渲染线程一次）。老板 2026-12-08 13:4x 令「升16」：
    /// 中间纹理全链 RGBA8→RGBA16F（暗场低码率源反复过 8-bit 中间反复量化放大块纹，老板已核实方向）；
    /// 设备不支持（FBO 不完整）自动退回 RGBA8 并一次性落账，出画永不被挡。
    /// 2026-12-15 晚老板令「按设备档锁」：中低端档（无浮点扩展）中间纹理保持 RGBA8 不升 16F，
    /// 与输出 8bit 同档省一半带宽；旗舰档维持升 16 现状。
    /// halfFloat=false 供 A/B 取证目标保持 RGBA8（取证读数口径跨版本可比）。</summary>
    private (int tex, int fbo) CreateAbTarget(int w, int h, bool halfFloat = true)
    {
        if (halfFloat)
        {
            if (!_eglFloatExt)
            {
                // 中低端档锁 8bit（2026-12-15 晚老板令）：跳过升 16，一次性落账留取证。
                if (!_tierLockLogged)
                {
                    _tierLockLogged = true;
                    AuraLog.Sink?.Invoke("[Aura] 中低端档锁 8bit：中间纹理保持 RGBA8（浮点扩展=否，2026-12-15 晚老板令）");
                }
            }
            else
            {
                var (tex, fbo) = CreateAbTargetInner(w, h, halfFloat: true);
                if (tex != 0) return (tex, fbo);
                if (!_halfFloatFallbackLogged)
                {
                    _halfFloatFallbackLogged = true;
                    AuraLog.Sink?.Invoke("[Aura] 设备不支持 RGBA16F 中间纹理（FBO 不完整），全链退回 RGBA8（升16 自动回退）");
                }
            }
        }
        return CreateAbTargetInner(w, h, halfFloat: false);
    }

    private bool _halfFloatFallbackLogged; // 升16 回退一次性落账旗
    private bool _eglFloatExt; // EGL 浮点扩展在位（InitGl 择路落账）：真=旗舰档，假=中低端档锁 8bit
    private bool _tierLockLogged; // 中低端档锁 8bit 一次性落账旗

    private (int tex, int fbo) CreateAbTargetInner(int w, int h, bool halfFloat)
    {
        int[] t = new int[1];
        GLES20.GlGenTextures(1, t, 0);
        int tex = t[0];
        GLES20.GlBindTexture(GLES20.GlTexture2d, tex);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlLinear);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlLinear);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapS, GLES20.GlClampToEdge);
        GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureWrapT, GLES20.GlClampToEdge);
        if (halfFloat)
            GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GlRgba16f, w, h, 0, GlRgba, GlHalfFloatOes, null);
        else
            GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, w, h, 0, GlRgba, GlUnsignedByte, null);
        int[] f = new int[1];
        GLES20.GlGenFramebuffers(1, f, 0);
        int fbo = f[0];
        GLES20.GlBindFramebuffer(GlFramebuffer, fbo);
        GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, tex, 0);
        if (halfFloat)
        {
            GLES20.GlGetError(); // 清 16F 不支持时挂起的 GL 错误位，防污染后续调用
            if (GLES20.GlCheckFramebufferStatus(GlFramebuffer) != GlFramebufferComplete)
            {
                GLES20.GlDeleteTextures(1, new[] { tex }, 0);
                GLES20.GlDeleteFramebuffers(1, new[] { fbo }, 0);
                GLES20.GlBindFramebuffer(GlFramebuffer, 0);
                return (0, 0); // 16F 不完整：交外层退回 RGBA8 重建
            }
        }
        GLES20.GlBindFramebuffer(GlFramebuffer, 0);
        return (tex, fbo);
    }

    /// <summary>EGL 出口失败记账（vc167 刀⑤）：MakeCurrent/SwapBuffers 失败沿调——连续失败超阈值置失活旗
    /// 交看门狗回直出；首次失败单独落账留取证。</summary>
    private void MarkEglFailure(string what)
    {
        var err = EGL14.EglGetError();
        if (_renderWatch.RecordFailure())
        {
            _failed = true;
            AuraLog.Sink?.Invoke($"[Aura] EGL 出口连续失败 {_renderWatch.FailStreak} 次（{what}，eglError=0x{err:X}），置失活旗交看门狗回直出");
        }
        else if (_renderWatch.FailStreak == 1)
        {
            AuraLog.Sink?.Invoke($"[Aura] EGL 出口首次失败（{what}，eglError=0x{err:X}）");
        }
    }

    /// <summary>vc167 刀④：把 SurfaceTexture 变换矩阵灌入上传缓冲并喂给着色器（绑定只认 FloatBuffer 重载）。</summary>
    private void UploadTexMatrix(int location)
    {
        if (location < 0 || _texMatrixBuf is null) return;
        _texMatrixBuf.Clear();
        _texMatrixBuf.Put(_texMatrix);
        _texMatrixBuf.Position(0);
        GLES20.GlUniformMatrix4fv(location, 1, false, _texMatrixBuf);
    }

    private void DrawQuad()
    {
        if (_quadBuf == 0) return;
        GLES20.GlClearColor(0f, 0f, 0f, 1f);
        GLES20.GlClear(GlColorBufferBit);
        GLES20.GlBindBuffer(GlArrayBuffer, _quadBuf);
        // stride=16：pos.xy + uv.xy
        GLES20.GlVertexAttribPointer(0, 2, GLES20.GlFloat, false, 16, 0);
        GLES20.GlEnableVertexAttribArray(0);
        GLES20.GlVertexAttribPointer(1, 2, GLES20.GlFloat, false, 16, 8);
        GLES20.GlEnableVertexAttribArray(1);
        GLES20.GlDrawArrays(GlTriangleStrip, 0, 4);
        GLES20.GlBindBuffer(GlArrayBuffer, 0);
    }

    private void InitQuadBuffer()
    {
        // 全屏四边形：pos(±1) + uv(0..1)，三角带 4 顶点
        float[] verts = {
            -1f, -1f, 0f, 0f,
             1f, -1f, 1f, 0f,
            -1f,  1f, 0f, 1f,
             1f,  1f, 1f, 1f,
        };
        int[] buf = new int[1];
        GLES20.GlGenBuffers(1, buf, 0);
        _quadBuf = buf[0];
        GLES20.GlBindBuffer(GlArrayBuffer, _quadBuf);
        var bb = Java.Nio.ByteBuffer.AllocateDirect(verts.Length * 4)!.Order(Java.Nio.ByteOrder.NativeOrder()!);
        var fb = bb.AsFloatBuffer();
        fb.Put(verts);
        fb.Position(0);
        GLES20.GlBufferData(GlArrayBuffer, verts.Length * 4, fb, GLES20.GlStaticDraw);
        GLES20.GlBindBuffer(GlArrayBuffer, 0);
    }


    private void TeardownGl()
    {
        try
        {
            FreeStageResources(); // 加工共享内存与 GL 对象（幂等，异常路径已释放则空跑）
            FreeInterpWorker();   // 批插档托管内存与 RIFE 会话退场（幂等）
            _watermark.Shutdown(); // 水印 GL 对象退场（幂等）
            DestroyHdrMidTarget(); // HDR 改道中间目标退场（幂等）
            _upPass.Dispose();     // 超分 Pass 退场（方案稿落点 02：释放 program/纹理防泄漏）
            if (_dpy is null) return;
            if (_outSurface is not null) EGL14.EglDestroySurface(_dpy, _outSurface);
            if (_ctx is not null) EGL14.EglDestroyContext(_dpy, _ctx);
            EGL14.EglTerminate(_dpy);
        }
        catch { /* 退场竞态无害 */ }
        _outSurface = null;
        _ctx = null;
        _dpy = null;
    }

    public void Dispose()
    {
        lock (_disposeLock)
        {
            if (_disposed) return;
            _disposed = true;
            AuraVideoEngine.SegmentPulse -= OnSegmentPulse; // 分片脉冲退订（先摘再退线程，防在途拍摸已废账）
            _frameEvent.Set();
            _vsyncTick.Set(); // vsync 在班时渲染线程只等拍，退场须同时给拍防 Join 超时
            bool exited = false;
            try { exited = _thread.Join(1000); } catch { }
            // 真机 P0 修（同构造函数竞态）：线程没退场绝不在别的线程碰 SurfaceTexture/GL——
            // 清理交渲染线程自身退场路径（RenderLoop 尾部）兜底，双线程并发进 GL=原生崩溃。
            if (exited)
            {
                CleanupManaged();
                // P3 收口（2026-12-08 全量审核）：渲染线程已退场才释放事件句柄；
                // 未退场时渲染线程仍在 WaitOne，提前释放=句柄失效异常，交 finalizer 兜底
                _frameEvent.Dispose();
                _vsyncTick.Dispose();
            }
            // ③节拍器退场：摘回调停拍，HandlerThread 退出（回调内 _disposed 守卫已挡在途拍）
            try { if (_choreographer is not null && _vsyncCallback is not null) _choreographer.RemoveFrameCallback(_vsyncCallback); } catch { }
            try { _vsyncThread?.QuitSafely(); } catch { }
        }
    }

    private void CleanupManaged()
    {
        // 摘帧监听先行（2026-12-09 闪退收口）：先摘回调再放纹理，缩掉「纹理已放、回调在途」的竞态窗
        try { _texture.SetOnFrameAvailableListener(null); } catch { }
        try { _inputSurface.Release(); _inputSurface.Dispose(); } catch { }
        try { _texture.Release(); _texture.Dispose(); } catch { }
    }
}
