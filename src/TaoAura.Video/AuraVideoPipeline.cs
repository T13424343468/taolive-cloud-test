using System;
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
internal sealed class AuraVideoPipeline : IAuraVideoSink
{
    // GL/EGL 原生常量（用原始值避开绑定名差异）
    private const int GlTextureExternalOes = 0x8D65;
    private const int GlFramebuffer = 0x8D40;
    private const int GlColorAttachment0 = 0x8CE0;
    private const int GlColorBufferBit = 0x4000;
    private const int GlTriangleStrip = 4;
    private const int GlRgba = 0x1908;
    private const int GlUnsignedByte = 0x1401;
    private const int GlArrayBuffer = 0x8892;
    private const int GlRenderer = 0x1F01;
    private const int EglSurfaceType = 0x3033;
    private const int EglPbufferBit = 0x0001;
    private const int EglWindowBit = 0x0004; // vc166 刀②：窗口位——输出面是窗口面，配置必须带窗口能力
    private const int EglNone = 0x3038;
    private const int EglContextClientVersion = 0x3098;
    private const int EglWidth = 0x3057;
    private const int EglHeight = 0x3056;

    private const int StatsSize = 16;      // 统计通道分辨率（16x16=1KB 读回）
    private const int StatsEveryN = 15;    // 每 15 帧统计一次（省电）

    // AI 站工作尺寸（老板 2026-12-04 令「源是多少就以多少输入」）：跟源走，宿主经引擎灌入视频真实宽高，
    // 渲染线程下一帧应用并重建 AI 资源；源尺寸未到账前兜底 320x180（旧口径，首帧尺寸账到手即换）。
    // OES→源尺寸 FBO 全纹理映射（纵横比守恒），AI 吃原生分辨率不再丢源素质。
    private const int AiFallbackW = 320, AiFallbackH = 180;
    private int _aiW = AiFallbackW, _aiH = AiFallbackH;
    private int _pendingAiW, _pendingAiH;   // 宿主线程灌入，渲染线程应用
    private bool _aiSizeDirty;
    private long _aiOutBytes;               // 内核输出缓冲字节数（源×4 口径，模型固定 4 倍上采样）
    private bool _aiOversize;               // 内存保护账：源×4 输出超限不喂 AI（读数注明，帧直通）
    // 超分输出目标（画质读数取数口，老板 12-04 令「显示 AI 优化后画面」）：
    // 2026-12-04 六条拍板令「超分目标跟设备屏幕真实分辨率走，系统实读、无人为上限，8K 也照追」——
    // 引擎 Initialize 实读屏幕真实分辨率落账（AuraVideoEngine.DisplayW/H），此处只留兜底初值。
    public static int AiOutW = 1280, AiOutH = 720;

    private readonly SurfaceTexture _texture;
    private readonly Surface _inputSurface;
    private readonly AuraTier _tier;
    private readonly Thread _thread;
    private readonly AutoResetEvent _frameEvent = new(false);
    private readonly ManualResetEvent _initDone = new(false);
    private readonly object _disposeLock = new();

    private Surface? _pendingTarget;   // 输出面变更（渲染线程应用）
    private bool _pendingDirty;        // 换面请求旗（vc166 刀①）：区分「无请求」与「显式摘面(null)」——
                                       // 原判据把「无请求」当「摘面」，第二轮起每轮 RecreateOutSurface(null)
                                       // 自毁窗口面且永不重建（首帧后黑屏根因，真机 vc164 实锤）
    private readonly object _faceLock = new();
    private Surface? _target;          // 当前输出面
    private volatile bool _disposed;
    private volatile bool _failed;     // 渲染线程失活旗（B15）：内核据此摘引擎真降级直出
    private bool _initOk;
    private string _initError = string.Empty;

    // EGL 对象（渲染线程专用，不跨线程）
    private EGLDisplay? _dpy;
    private EGLContext? _ctx;
    private EGLConfig? _config;
    private EGLSurface? _outSurface;
    private int _outW = 1, _outH = 1;

    // GL 对象
    private int _program, _statsProgram, _oesTex, _statsTex, _statsFbo, _quadBuf;
    private int _locExposure, _locContrast, _locSaturation, _locPeak, _locLocal, _locStd, _locGamma, _locTex, _statsLocTex;
    private int _locTexMatrix, _statsLocTexMatrix; // vc167 刀④：SurfaceTexture 变换矩阵 uniform（含上下翻转）

    // AI 站插桩（AI增强内置方案 12-03，老板 17:59 令：取到帧先走 AI 优化、出来后接音画质映射、再进内核上屏）。
    // 能力独立（老板 2026-12-04 令）：超分轨+插帧轨双轨并行——读回双缓冲逐帧交替（免拷贝得 prev/cur 帧对），
    // 超分吃 cur 出全尺寸帧；插帧吃 prev+cur 出中间帧二次出画（30→60 帧倍增）。
    // 渲染线程专用，懒建（首帧任一轨开或到点探测才建）；双轨全关=零建零开销，帧走原 OES 路径零差异。
    private readonly AuraAiEnhancer? _aiEnhancer;
    private int _aiProgram, _aiFbo, _aiColorTex, _aiTexOut, _aiTexFi;
    private int _aiLocTex, _aiLocTexMatrix, _aiLocExposure, _aiLocContrast, _aiLocSaturation, _aiLocPeak, _aiLocLocal, _aiLocStd, _aiLocGamma;
    private IntPtr _aiInBufA, _aiInBufB, _aiOutBuf, _aiFiBuf;             // HGlobal：GL 读回与内核共享（零拷贝；A/B 交替=prev/cur）
    private Java.Nio.ByteBuffer? _aiInBbA, _aiInBbB, _aiOutBb, _aiFiBb;   // DirectBuffer 包装（GlReadPixels/GlTexImage2D 重载只认）
    private bool _aiReadFlip;      // 读回交替旗：false=本轮读 A（prev=B），true=本轮读 B（prev=A）
    private bool _aiPrevValid;     // 首帧无 prev，插帧从第二帧起
    private bool _aiResReady;
    private readonly float[] _aiIdentity = { 1f, 0f, 0f, 0f, 0f, 1f, 0f, 0f, 0f, 0f, 1f, 0f, 0f, 0f, 0f, 1f };

    private readonly AuraRenderWatch _renderWatch = new(); // vc167 刀⑤：出口断账器（纯逻辑，控制台可模拟）
    private readonly float[] _texMatrix = new float[16];
    private Java.Nio.FloatBuffer? _texMatrixBuf; // vc167 刀④：矩阵上传缓冲（绑定只认 FloatBuffer 重载）
    private readonly byte[] _statsBuf = new byte[StatsSize * StatsSize * 4];
    private readonly Java.Nio.ByteBuffer _statsBb = Java.Nio.ByteBuffer.AllocateDirect(StatsSize * StatsSize * 4)!;
    private AuraHdrUniforms _uniforms = new(1f, 1.15f, 1.1f, 0f, 0f, 0f, 2.2f);
    private int _frameCount;
    private long _lastHeartbeatMs = Environment.TickCount64; // 渲染线程心跳（R1）：每轮循环刷新，挂起即老化
    private int _aiBusy; // AI 推理在班旗（2138 班甲）：1=渲染线程正跑 AI 推理（忙非死，探针放宽判据）

    public Surface InputSurface => _inputSurface;

    /// <summary>渲染线程是否已失活（B15）：内核据此摘引擎回直出，不再向死引擎出帧。</summary>
    public bool IsFailed => _failed;

    /// <summary>渲染线程心跳年龄（毫秒）（R1）：线程活着每轮 ≤100ms 刷新；EGL/Surface 阻塞挂起即持续增长，
    /// 内核探针据此识别「卡死但未抛异常」的渲染线程（IsFailed 只认异常置败，挂起期失明）。</summary>
    public long HeartbeatAgeMs => Environment.TickCount64 - Volatile.Read(ref _lastHeartbeatMs);
    public bool AiBusy => Volatile.Read(ref _aiBusy) == 1; // 2138 班甲：忙≠死，内核探针据此放宽心跳判据

    public AuraVideoPipeline(Surface target, AuraTier tier, AuraAiEnhancer? aiEnhancer = null)
    {
        _tier = tier;
        _aiEnhancer = aiEnhancer;
        _pendingTarget = target;
        int[] tex = new int[1];
        GLES20.GlGenTextures(1, tex, 0);
        _oesTex = tex[0];
        // 中间面：外部 OES 纹理 + SurfaceTexture，解码器配到 _inputSurface
        _texture = new SurfaceTexture(_oesTex);
        _texture.SetOnFrameAvailableListener(new FrameListener(this));
        _inputSurface = new Surface(_texture);

        _thread = new Thread(RenderLoop) { Name = "AuraVideoPipeline", IsBackground = true };
        _thread.Start();
        if (!_initDone.WaitOne(3000))
        {
            _disposed = true;
            try { _thread.Join(500); } catch { }
            CleanupManaged();
            throw new InvalidOperationException($"Aura 管线初始化超时：{_initError}");
        }
        if (!_initOk)
        {
            _disposed = true;
            try { _thread.Join(500); } catch { }
            CleanupManaged();
            throw new InvalidOperationException($"Aura 管线初始化失败：{_initError}");
        }
    }

    public void SetOutputSurface(Surface? target)
    {
        if (_disposed) return;
        lock (_faceLock) { _pendingTarget = target; _pendingDirty = true; }
        _frameEvent.Set(); // 唤醒渲染线程应用换面
    }

    private static int CreateOesTexture() => 0; // 兼容占位（构造内联生成）

    private sealed class FrameListener(AuraVideoPipeline owner) : Java.Lang.Object, SurfaceTexture.IOnFrameAvailableListener
    {
        public void OnFrameAvailable(SurfaceTexture? texture) => owner._frameEvent.Set();
    }

    // —— 渲染线程 ——

    /// <summary>灌源视频尺寸（宿主经引擎转接内核 VideoSizeChanged；渲染线程下一帧应用并重建 AI 资源）。
    /// 老板 2026-12-04 令「源是多少就以多少输入」：AI 吃原生分辨率，不再压 320x180 丢源素质；
    /// 同令输出封顶（屏上浮半档，1.5K→2K）：源×4 超封顶时输入等比收到封顶/4，低清源仍全尺寸跟源。</summary>
    public void SetAiSourceSize(int w, int h)
    {
        if (w < 1 || h < 1) return;
        // 老板令：源是多少就以多少输入，不因输出封顶缩输入——封顶在显示端天然成立
        // （内核输出=源×4，上屏时 GPU 按屏视口映射，SrCapW/H 仅作读数口径）。
        // 内存保护线在 EnsureAiResources：源×4 输出缓冲超 384MB 触发保护直通。
        lock (_faceLock)
        {
            _pendingAiW = w;
            _pendingAiH = h;
            _aiSizeDirty = true;
        }
    }

    /// <summary>渲染线程应用源尺寸账：尺寸变化即释放旧 AI 资源（下一轮 EnsureAiResources 按新尺寸重建）。</summary>
    private void ApplyAiSourceSize()
    {
        bool dirty;
        lock (_faceLock)
        {
            dirty = _aiSizeDirty;
            _aiSizeDirty = false;
            if (dirty) { _aiW = _pendingAiW; _aiH = _pendingAiH; }
        }
        if (dirty && _aiResReady) FreeAiResources(); // 旧尺寸资源作废，按新源尺寸重建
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
                _frameEvent.WaitOne(100);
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
                if (faceDirty && !ReferenceEquals(pending, _target))
                {
                    RecreateOutSurface(pending);
                    _target = pending;
                }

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

                _frameCount++;
                if (_frameCount % StatsEveryN == 0) UpdateStats();

                // AI 站插桩（老板 12-03 17:59 令）：取到帧先走 AI 优化，出来后接音画质映射（杜比那套），
                // 再进内核上屏。能力独立（老板 12-04 令）：双轨各自开关——任一轨开或到点探测才做读回，
                // 双轨全关=零开销走原 OES 路径。轨内异常只关那轨，帧照常走完管线（不吞帧、不绕引擎）。
                bool aiFrame = false, fiFrame = false;
                var enhancer = _aiEnhancer;
                ApplyAiSourceSize(); // 源尺寸账先应用（老板 2026-12-04 令「源是多少就以多少输入」）
                if (enhancer is not null && (enhancer.SrActive || enhancer.FiActive || enhancer.ProbeDue))
                {
                    // AI 在班旗（2138 班甲）：推理属「忙」非「死」——整帧直进后单帧耗时长（首帧含 Vulkan
                    // 编译+大分配，CPU 回退机更达数十秒），期间心跳不刷，看门狗按 5 秒线会误判线程挂起
                    // 摘引擎回直出，AI 标永不出现。置旗放宽判据 + 推理返回补拍心跳，双保险。
                    Volatile.Write(ref _aiBusy, 1);
                    try
                    {
                        if (!_aiResReady) EnsureAiResources();
                        if (_aiResReady) (aiFrame, fiFrame) = TryAiInsert(enhancer);
                    }
                    finally
                    {
                        Volatile.Write(ref _aiBusy, 0);
                        Volatile.Write(ref _lastHeartbeatMs, Environment.TickCount64); // 推理返回即补拍（与 242 行同式）
                    }
                }

                RenderOutput(aiFrame, fiFrame);
            }
            TeardownGl();
        }
        catch (Exception ex)
        {
            _initError = ex.Message;
            _initOk = false;
            _failed = true; // B15：置失活旗，内核摘引擎回直出（真降级，不再假降级）
            FreeAiResources(); // 幂等：异常退场也释放 AI 共享内存（GL 对象随上下文销毁，尽力删）
            _initDone.Set();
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
        int[] cfgAttribs = { EglSurfaceType, EglPbufferBit | EglWindowBit, EglNone };
        var configs = new EGLConfig[1];
        int[] num = new int[1];
        if (!EGL14.EglChooseConfig(_dpy, cfgAttribs, 0, configs, 0, 1, num, 0) || num[0] == 0)
            throw new InvalidOperationException("EGL 无可用配置");
        _config = configs[0];

        int[] ctxAttribs = { EglContextClientVersion, 3, EglNone };
        _ctx = EGL14.EglCreateContext(_dpy, _config, EGL14.EglNoContext, ctxAttribs, 0);
        if (_ctx is null) throw new InvalidOperationException("EGL 上下文创建失败");

        // 统计通道：16x16 pbuffer
        int[] pbAttribs = { EglWidth, StatsSize, EglHeight, StatsSize, EglNone };
        var statsSurf = EGL14.EglCreatePbufferSurface(_dpy, _config, pbAttribs, 0);
        if (statsSurf is null) throw new InvalidOperationException("EGL pbuffer 创建失败");
        if (!EGL14.EglMakeCurrent(_dpy, statsSurf, statsSurf, _ctx))
            throw new InvalidOperationException("EGL makeCurrent 失败");

        // GPU 档位复核（方案 07-2：探测到不支持的项直接跳过；仅落台账，档位调整由看门狗管）
        string renderer = GLES10.GlGetString(GlRenderer) ?? string.Empty;
        AuraLog.Sink?.Invoke($"[Aura] GPU={renderer}");

        _statsProgram = BuildProgram(AuraShaders.VertexSrc, AuraShaders.StatsFragSrc);
        _program = BuildProgram(AuraShaders.VertexSrc, AuraShaders.OutputFragSrc);
        // AI 站程序（2D 纹理版输出片元；AI 关时只编译不使用，开销可忽略）
        _aiProgram = BuildProgram(AuraShaders.VertexSrc, AuraShaders.OutputFragSrc2D);
        _aiLocTex = GLES20.GlGetUniformLocation(_aiProgram, "uTex");
        _aiLocTexMatrix = GLES20.GlGetUniformLocation(_aiProgram, "uTexMatrix");
        _aiLocExposure = GLES20.GlGetUniformLocation(_aiProgram, "uExposure");
        _aiLocContrast = GLES20.GlGetUniformLocation(_aiProgram, "uContrast");
        _aiLocSaturation = GLES20.GlGetUniformLocation(_aiProgram, "uSaturation");
        _aiLocPeak = GLES20.GlGetUniformLocation(_aiProgram, "uPeak");
        _aiLocLocal = GLES20.GlGetUniformLocation(_aiProgram, "uLocal");
        _aiLocStd = GLES20.GlGetUniformLocation(_aiProgram, "uStd");
        _aiLocGamma = GLES20.GlGetUniformLocation(_aiProgram, "uGamma");
        _locTex = GLES20.GlGetUniformLocation(_program, "uTex");
        _locTexMatrix = GLES20.GlGetUniformLocation(_program, "uTexMatrix");          // vc167 刀④
        _statsLocTexMatrix = GLES20.GlGetUniformLocation(_statsProgram, "uTexMatrix"); // vc167 刀④
        _locExposure = GLES20.GlGetUniformLocation(_program, "uExposure");
        _locContrast = GLES20.GlGetUniformLocation(_program, "uContrast");
        _locSaturation = GLES20.GlGetUniformLocation(_program, "uSaturation");
        _locPeak = GLES20.GlGetUniformLocation(_program, "uPeak");
        _locLocal = GLES20.GlGetUniformLocation(_program, "uLocal");
        _locStd = GLES20.GlGetUniformLocation(_program, "uStd");
        _locGamma = GLES20.GlGetUniformLocation(_program, "uGamma");
        _statsLocTex = GLES20.GlGetUniformLocation(_statsProgram, "uTex");

        // vc167 刀④：矩阵上传缓冲（直接内存，渲染线程专用）
        _texMatrixBuf = Java.Nio.ByteBuffer.AllocateDirect(16 * 4)!.Order(Java.Nio.ByteOrder.NativeOrder()!)!.AsFloatBuffer();

        // 统计纹理 + FBO
        int[] tex = new int[1];
        GLES20.GlGenTextures(1, tex, 0);
        _statsTex = tex[0];
        GLES20.GlBindTexture(GLES20.GlTexture2d, _statsTex);
        GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, StatsSize, StatsSize, 0, GlRgba, GlUnsignedByte, null);
        int[] fbo = new int[1];
        GLES20.GlGenFramebuffers(1, fbo, 0);
        _statsFbo = fbo[0];
        GLES20.GlBindFramebuffer(GlFramebuffer, _statsFbo);
        GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, _statsTex, 0);
        GLES20.GlBindFramebuffer(GlFramebuffer, 0);

        InitQuadBuffer();
        _initOk = true;
    }

    private static int BuildProgram(string vsrc, string fsrc)
    {
        int vs = GLES20.GlCreateShader(GLES20.GlVertexShader);
        GLES20.GlShaderSource(vs, vsrc);
        GLES20.GlCompileShader(vs);
        CheckShader(vs, "vertex");
        int fs = GLES20.GlCreateShader(GLES20.GlFragmentShader);
        GLES20.GlShaderSource(fs, fsrc);
        GLES20.GlCompileShader(fs);
        CheckShader(fs, "fragment");
        int prog = GLES20.GlCreateProgram();
        GLES20.GlAttachShader(prog, vs);
        GLES20.GlAttachShader(prog, fs);
        GLES20.GlLinkProgram(prog);
        int[] ok = new int[1];
        GLES20.GlGetProgramiv(prog, GLES20.GlLinkStatus, ok, 0);
        if (ok[0] == 0)
            throw new InvalidOperationException($"着色器链接失败：{GLES20.GlGetProgramInfoLog(prog)}");
        GLES20.GlDeleteShader(vs);
        GLES20.GlDeleteShader(fs);
        return prog;
    }

    private static void CheckShader(int shader, string what)
    {
        int[] ok = new int[1];
        GLES20.GlGetShaderiv(shader, GLES20.GlCompileStatus, ok, 0);
        if (ok[0] == 0)
            throw new InvalidOperationException($"{what} 着色器编译失败：{GLES20.GlGetShaderInfoLog(shader)}");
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
        _outSurface = EGL14.EglCreateWindowSurface(_dpy, _config, target, new int[] { EglNone }, 0);
        if (_outSurface is null) throw new InvalidOperationException("EGL 窗口面创建失败");
        int[] w = new int[1], h = new int[1];
        if (EGL14.EglQuerySurface(_dpy, _outSurface, EglWidth, w, 0)) _outW = Math.Max(1, w[0]);
        if (EGL14.EglQuerySurface(_dpy, _outSurface, EglHeight, h, 0)) _outH = Math.Max(1, h[0]);
    }

    /// <summary>统计通道：缩到 16x16 读回，CPU 算亮度分布 → 映射参数（AuraHdrModel 纯逻辑）。</summary>
    private void UpdateStats()
    {
        try
        {
            GLES20.GlBindFramebuffer(GlFramebuffer, _statsFbo);
            GLES20.GlViewport(0, 0, StatsSize, StatsSize);
            GLES20.GlUseProgram(_statsProgram);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GlTextureExternalOes, _oesTex);
            GLES20.GlUniform1i(_statsLocTex, 0);
            UploadTexMatrix(_statsLocTexMatrix); // vc167 刀④：统计通道同套变换矩阵
            DrawQuad();
            GLES20.GlReadPixels(0, 0, StatsSize, StatsSize, GlRgba, GlUnsignedByte, _statsBb);
            _statsBb.Rewind();
            _statsBb.Get(_statsBuf);
            _statsBb.Rewind();
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);

            // 亮度分布统计（RGBA8 → 亮度）
            int px = StatsSize * StatsSize;
            float sum = 0, max = 0;
            var luma = new float[px];
            for (int i = 0; i < px; i++)
            {
                float l = (0.2126f * _statsBuf[i * 4] + 0.7152f * _statsBuf[i * 4 + 1] + 0.0722f * _statsBuf[i * 4 + 2]) / 255f;
                luma[i] = l;
                sum += l;
                max = MathF.Max(max, l);
            }
            Array.Sort(luma);
            var stats = new AuraFrameStats(sum / px, max, luma[Math.Min(px - 1, (int)(px * 0.95))]);
            var std = _uniforms.Standard < 0.5f ? AuraHdrStandard.Hlg : AuraHdrStandard.Pq;
            var u = AuraHdrModel.Compute(_tier, std, stats);
            if (u is not null) _uniforms = u.Value;
        }
        catch { /* 统计失败沿用上一次参数，不挡渲染 */ }
    }

    // —— AI 站插桩（AI增强内置方案 12-03，老板 17:59 令；能力独立 12-04 双轨化）——
    // 流程：OES 帧 →（中性 uniform）320x180 FBO → GlReadPixels（双缓冲交替=prev/cur 帧对，免拷贝）→
    // 超分轨吃 cur → 2D 纹理；插帧轨吃 prev+cur → RIFE 中间帧 → 2D 纹理二次出画。
    // 音画质映射（HDR uniform）→ 输出面。任何异常返回 false=本帧跳过对应轨，帧照常走原路径，不吞帧。

    /// <summary>喂 AI 站一帧；返回 (超分帧就绪, 插帧中间帧就绪)——超分帧渲 _aiTexOut，插帧帧渲 _aiTexFi。</summary>
    private (bool aiFrame, bool fiFrame) TryAiInsert(AuraAiEnhancer enhancer)
    {
        // 内存保护账（老板令「源是多少就以多少输入」的兜底红线）：内核输出固定源×4，
        // 4K 源输出 15360x8640 RGBA≈530MB 超限——不喂 AI（帧直通），读数注明，播放永不被 AI 挤爆。
        if (_aiOversize) return (false, false);
        bool aiFrame = false, fiFrame = false;
        try
        {
            // 读回交替：本轮 cur=flip?B:A，prev=另一块（首帧无 prev，插帧从第二帧起）
            bool flip = _aiReadFlip;
            IntPtr curBuf = flip ? _aiInBufB : _aiInBufA;
            IntPtr prevBuf = flip ? _aiInBufA : _aiInBufB;
            Java.Nio.ByteBuffer curBb = flip ? _aiInBbB! : _aiInBbA!;
            _aiReadFlip = !flip;

            // 第一遍：OES → AI FBO（320x180，中性 uniform=恒等映射，AI 输入吃原始帧）
            GLES20.GlBindFramebuffer(GlFramebuffer, _aiFbo);
            GLES20.GlViewport(0, 0, _aiW, _aiH);
            GLES20.GlUseProgram(_aiProgram);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GlTextureExternalOes, _oesTex);
            GLES20.GlUniform1i(_aiLocTex, 0);
            UploadTexMatrix(_aiLocTexMatrix); // 第一遍套 SurfaceTexture 变换矩阵（翻转/裁切）
            GLES20.GlUniform1f(_aiLocExposure, 1f);   // 中性 uniform：AI 输入不做音画质加工
            GLES20.GlUniform1f(_aiLocContrast, 1f);
            GLES20.GlUniform1f(_aiLocSaturation, 1f);
            GLES20.GlUniform1f(_aiLocPeak, 0f);
            GLES20.GlUniform1f(_aiLocLocal, 0f);
            GLES20.GlUniform1f(_aiLocStd, 0f);
            GLES20.GlUniform1f(_aiLocGamma, 1f);
            DrawQuad();
            curBb.Rewind();
            GLES20.GlReadPixels(0, 0, _aiW, _aiH, GlRgba, GlUnsignedByte, curBb);
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);

            // 超分轨（独立开关：轨关且未到探测点时站内快速返回，帧走原路径）
            if (enhancer.TryProcessFrame(curBuf, _aiW * _aiH * 4, _aiW, _aiH,
                    _aiOutBuf, (int)_aiOutBytes, out var outW, out var outH))
            {
                if (outW > 0 && outH > 0)
                {
                    // 超分输出 → 2D 纹理（按内核实际输出尺寸上传）
                    _aiOutBb!.Rewind();
                    GLES20.GlActiveTexture(GLES20.GlTexture0);
                    GLES20.GlBindTexture(GLES20.GlTexture2d, _aiTexOut);
                    GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, outW, outH, 0, GlRgba, GlUnsignedByte, _aiOutBb);
                    aiFrame = true;
                }
            }

            // 插帧轨（独立开关：prev+cur 帧对喂 RIFE，中间帧二次出画）
            if (_aiPrevValid && enhancer.TryInterpolate(prevBuf, curBuf, _aiW, _aiH,
                    _aiFiBuf, _aiW * _aiH * 4))
            {
                _aiFiBb!.Rewind();
                GLES20.GlActiveTexture(GLES20.GlTexture0);
                GLES20.GlBindTexture(GLES20.GlTexture2d, _aiTexFi);
                GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, _aiW, _aiH, 0, GlRgba, GlUnsignedByte, _aiFiBb);
                fiFrame = true;
            }
            _aiPrevValid = true;
        }
        catch (Exception ex)
        {
            // 红线：AI 挂了跳过这一站，帧照常走引擎管线（不吞帧、不置失活旗——引擎本身没坏）
            AuraLog.Sink?.Invoke($"[Aura] AI 站插桩异常本帧跳过（帧直通引擎）：{ex.Message}");
        }
        return (aiFrame, fiFrame);
    }

    /// <summary>AI 资源懒建（渲染线程一次）：FBO+工作纹理+输出纹理+共享内存（HGlobal+DirectBuffer 包装）。</summary>
    private void EnsureAiResources()
    {
        try
        {
            // AI FBO + 320x180 颜色纹理（第一遍渲染目标）
            int[] tex = new int[1];
            GLES20.GlGenTextures(1, tex, 0);
            _aiColorTex = tex[0];
            GLES20.GlBindTexture(GLES20.GlTexture2d, _aiColorTex);
            GLES20.GlTexImage2D(GLES20.GlTexture2d, 0, GLES20.GlRgba, _aiW, _aiH, 0, GlRgba, GlUnsignedByte, null);
            int[] fbo = new int[1];
            GLES20.GlGenFramebuffers(1, fbo, 0);
            _aiFbo = fbo[0];
            GLES20.GlBindFramebuffer(GlFramebuffer, _aiFbo);
            GLES20.GlFramebufferTexture2D(GlFramebuffer, GlColorAttachment0, GLES20.GlTexture2d, _aiColorTex, 0);
            GLES20.GlBindFramebuffer(GlFramebuffer, 0);

            // 内核输出纹理（2D，尺寸按内核实际输出在 TryAiInsert 上传）
            int[] outTex = new int[1];
            GLES20.GlGenTextures(1, outTex, 0);
            _aiTexOut = outTex[0];
            GLES20.GlBindTexture(GLES20.GlTexture2d, _aiTexOut);
            GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlLinear);
            GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlLinear);

            // 插帧中间帧纹理（2D，320x180 同尺寸；能力独立 12-04）
            int[] fiTex = new int[1];
            GLES20.GlGenTextures(1, fiTex, 0);
            _aiTexFi = fiTex[0];
            GLES20.GlBindTexture(GLES20.GlTexture2d, _aiTexFi);
            GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMinFilter, GLES20.GlLinear);
            GLES20.GlTexParameteri(GLES20.GlTexture2d, GLES20.GlTextureMagFilter, GLES20.GlLinear);

            // 共享内存：GL 读回与内核共用同一块（HGlobal + DirectBuffer 包装，零拷贝）。
            // 读回双缓冲 A/B 逐帧交替=prev/cur 帧对（免拷贝，能力独立 12-04）；超分输出与插帧中间帧各一块。
            // 输出缓冲按内核实际输出（源×4，模型固定 4 倍上采样）分配；超限走内存保护账不建
            long outW4 = (long)_aiW * 4, outH4 = (long)_aiH * 4;
            _aiOutBytes = outW4 * outH4 * 4;
            if (_aiOutBytes > 384L * 1024 * 1024)
            {
                _aiOversize = true;
                AuraLog.Sink?.Invoke($"[Aura] AI 站内存保护：源 {_aiW}x{_aiH} 输出 {outW4}x{outH4} 超限（{_aiOutBytes / 1024 / 1024}MB），超分/插帧不喂帧直通");
                return;
            }
            _aiInBufA = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)((long)_aiW * _aiH * 4));
            _aiInBufB = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)((long)_aiW * _aiH * 4));
            _aiOutBuf = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)_aiOutBytes);
            _aiFiBuf = System.Runtime.InteropServices.Marshal.AllocHGlobal((nint)((long)_aiW * _aiH * 4));
            _aiInBbA = WrapDirectBuffer(_aiInBufA, (int)((long)_aiW * _aiH * 4));
            _aiInBbB = WrapDirectBuffer(_aiInBufB, (int)((long)_aiW * _aiH * 4));
            _aiOutBb = WrapDirectBuffer(_aiOutBuf, (int)_aiOutBytes);
            _aiFiBb = WrapDirectBuffer(_aiFiBuf, (int)((long)_aiW * _aiH * 4));
            _aiPrevValid = false;
            _aiReadFlip = false;
            _aiResReady = true;
            // 整帧预热（乙令 2026-12-04 拍板）：建站后立即空跑一帧内核，把模型首帧初始化（算子编译/内存池等）
            // 摊在这里，不落到用户第一帧。复用已分配的 _aiInBufA（内容无所谓，只为触发初始化）作输入、_aiOutBuf 作输出；
            // 计时落日志作首帧耗时基线数据点。非致命：预热失败不关站，后续真实帧照常走 TryAiInsert。
            // 本方法在渲染循环 AiBusy try 块内被调（看门狗已按 AiBusy 放宽），预热耗时不会误摘挂点。
            try
            {
                var sw = System.Diagnostics.Stopwatch.StartNew();
                if (_aiEnhancer?.TryProcessFrame(_aiInBufA, (int)((long)_aiW * _aiH * 4), _aiW, _aiH,
                        _aiOutBuf, (int)_aiOutBytes, out var pw, out var ph) == true)
                {
                    sw.Stop();
                    AuraLog.Sink?.Invoke($"[Aura] AI 站预热完成：首帧内核耗时 {sw.ElapsedMilliseconds}ms（{_aiW}x{_aiH} → {pw}x{ph}，乙令整帧预热）");
                }
                else
                {
                    AuraLog.Sink?.Invoke("[Aura] AI 站预热未过（内核返回 false），不关站，真实帧照常尝试");
                }
            }
            catch (Exception preheatEx)
            {
                AuraLog.Sink?.Invoke($"[Aura] AI 站预热异常不致命，帧直通兜底：{preheatEx.Message}");
            }
            AuraLog.Sink?.Invoke($"[Aura] AI 站资源就绪（输入跟源 {_aiW}x{_aiH} → 输出 {_aiW * 4}x{_aiH * 4}，封顶 {AuraVideoEngine.SrCapW}x{AuraVideoEngine.SrCapH}，双轨读回双缓冲）");
        }
        catch (Exception ex)
        {
            FreeAiResources();
            AuraLog.Sink?.Invoke($"[Aura] AI 站资源创建失败，帧直通引擎：{ex.Message}");
        }
    }

    /// <summary>把原生内存包成 DirectBuffer（JNIEnv.NewDirectByteBuffer 返回本地引用 nint，
    /// 转托管包装交 GC 托管生命周期；包装失败抛异常交 AI 站关站兜底）。</summary>
    private static Java.Nio.ByteBuffer WrapDirectBuffer(IntPtr buf, int len)
    {
        nint h = JNIEnv.NewDirectByteBuffer(buf, len);
        if (h == 0) throw new InvalidOperationException("DirectBuffer 包装失败（JNIEnv.NewDirectByteBuffer 不可用）");
        return Java.Lang.Object.GetObject<Java.Nio.ByteBuffer>(h, JniHandleOwnership.TransferLocalRef)
            ?? throw new InvalidOperationException("DirectBuffer 包装转换失败");
    }

    /// <summary>释放 AI 站资源（GL 对象仅渲染线程调；HGlobal 幂等，异常路径与退场路径都安全）。</summary>
    private void FreeAiResources()
    {
        _aiResReady = false;
        try
        {
            if (_aiFbo != 0) { GLES20.GlDeleteFramebuffers(1, new[] { _aiFbo }, 0); _aiFbo = 0; }
            if (_aiColorTex != 0) { GLES20.GlDeleteTextures(1, new[] { _aiColorTex }, 0); _aiColorTex = 0; }
            if (_aiTexOut != 0) { GLES20.GlDeleteTextures(1, new[] { _aiTexOut }, 0); _aiTexOut = 0; }
            if (_aiTexFi != 0) { GLES20.GlDeleteTextures(1, new[] { _aiTexFi }, 0); _aiTexFi = 0; }
        }
        catch { /* GL 上下文已失等边界：HGlobal 释放不依赖 GL */ }
        foreach (var p in new[] { _aiInBufA, _aiInBufB, _aiOutBuf, _aiFiBuf })
        {
            if (p != IntPtr.Zero) System.Runtime.InteropServices.Marshal.FreeHGlobal(p);
        }
        _aiInBufA = IntPtr.Zero;
        _aiInBufB = IntPtr.Zero;
        _aiOutBuf = IntPtr.Zero;
        _aiFiBuf = IntPtr.Zero;
        _aiInBbA = null;
        _aiInBbB = null;
        _aiOutBb = null;
        _aiFiBb = null;
        _aiPrevValid = false;
    }

    /// <summary>把任意 4x4 矩阵灌入上传缓冲并喂给着色器（AI 第二遍恒等矩阵用）。</summary>
    private void UploadMatrix(int location, float[] m)
    {
        if (location < 0 || _texMatrixBuf is null) return;
        _texMatrixBuf.Clear();
        _texMatrixBuf.Put(m);
        _texMatrixBuf.Position(0);
        GLES20.GlUniformMatrix4fv(location, 1, false, _texMatrixBuf);
    }

    private void RenderOutput(bool aiFrame = false, bool fiFrame = false)
    {
        if (_dpy is null || _ctx is null || _outSurface is null) return;
        // vc167 刀⑤：EGL 出口失败不再静默——MakeCurrent/SwapBuffers 任一失败连续超阈值即置失活旗，
        // 内核看门狗（B15/R1）摘引擎回直出。原实现吞掉失败：首帧后出口失效=引擎活着却永不出画，
        // 心跳照跳看门狗失明，真机 vc166 实锤「只出一帧冻住」。
        if (!EGL14.EglMakeCurrent(_dpy, _outSurface, _outSurface, _ctx))
        {
            MarkEglFailure("MakeCurrent");
            return;
        }
        GLES20.GlViewport(0, 0, _outW, _outH);
        DrawFrame(aiFrame, _aiTexOut);
        if (!EGL14.EglSwapBuffers(_dpy, _outSurface))
        {
            MarkEglFailure("SwapBuffers");
            return;
        }
        _renderWatch.RecordSuccess(); // 出口恢复：清失败账，间歇失败不误伤

        // 插帧中间帧二次出画（能力独立 12-04：30→60 帧倍增；同一套音画质映射，同一出口账）
        if (fiFrame)
        {
            DrawFrame(aiPath: true, _aiTexFi);
            if (!EGL14.EglSwapBuffers(_dpy, _outSurface))
            {
                MarkEglFailure("SwapBuffers");
                return;
            }
            _renderWatch.RecordSuccess();
        }
    }

    /// <summary>画一帧到当前出口：aiPath=true 走 2D 纹理（超分/插帧输出，恒等矩阵——翻转已在第一遍处理），
    /// false 走原 OES 直渲（AI 关=零差异零开销）。</summary>
    private void DrawFrame(bool aiPath, int aiTex)
    {
        if (aiPath)
        {
            // AI 加工帧路径：2D 纹理走同一套音画质映射（OutputFragSrc2D 与 OES 版逐字一致）。
            GLES20.GlUseProgram(_aiProgram);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GLES20.GlTexture2d, aiTex);
            GLES20.GlUniform1i(_aiLocTex, 0);
            UploadMatrix(_aiLocTexMatrix, _aiIdentity);
        }
        else
        {
            // 原路径：外部 OES 纹理直渲（AI 关=零差异零开销）
            GLES20.GlUseProgram(_program);
            GLES20.GlActiveTexture(GLES20.GlTexture0);
            GLES20.GlBindTexture(GlTextureExternalOes, _oesTex);
            GLES20.GlUniform1i(_locTex, 0);
            UploadTexMatrix(_locTexMatrix); // vc167 刀④：套变换矩阵，画面正立
        }
        int locExposure = aiPath ? _aiLocExposure : _locExposure;
        int locContrast = aiPath ? _aiLocContrast : _locContrast;
        int locSaturation = aiPath ? _aiLocSaturation : _locSaturation;
        int locPeak = aiPath ? _aiLocPeak : _locPeak;
        int locLocal = aiPath ? _aiLocLocal : _locLocal;
        int locStd = aiPath ? _aiLocStd : _locStd;
        int locGamma = aiPath ? _aiLocGamma : _locGamma;
        GLES20.GlUniform1f(locExposure, _uniforms.Exposure);
        GLES20.GlUniform1f(locContrast, _uniforms.Contrast);
        GLES20.GlUniform1f(locSaturation, _uniforms.Saturation);
        GLES20.GlUniform1f(locPeak, _uniforms.PeakNits);
        GLES20.GlUniform1f(locLocal, _uniforms.LocalStrength);
        GLES20.GlUniform1f(locStd, _uniforms.Standard);
        GLES20.GlUniform1f(locGamma, _uniforms.Gamma);
        DrawQuad();
    }

    /// <summary>vc167 刀⑤：EGL 出口失败计账（断账器纯逻辑见 AuraRenderWatch，控制台可模拟）。
    /// 首败与达限都上报并带 eglGetError 错误码——真机日志据此定位断因（窗口面失效/分配失败/上下文丢失各不同码）。</summary>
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
            FreeAiResources(); // AI 共享内存与 GL 对象（幂等，异常路径已释放则空跑）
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
            _frameEvent.Set();
            try { _thread.Join(1000); } catch { }
            CleanupManaged();
        }
    }

    private void CleanupManaged()
    {
        try { _inputSurface.Release(); _inputSurface.Dispose(); } catch { }
        try { _texture.Release(); _texture.Dispose(); } catch { }
    }
}
