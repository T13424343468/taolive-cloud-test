using System.Collections.ObjectModel;
using System.Globalization;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Input;
using TaoLive.Contracts;

namespace TaoLive.Win;

/// <summary>
/// Win 端主窗：v5 黑底框线沉浸式落码。
/// 界面层只调 L4 契约层接口（IChannelService/IPlaybackService/…），不碰数据层；
/// 内核实例由本壳创建并注入组合根，MediaPlayer 经内核 UnderlyingPlayer 交给 MediaPlayerElement 呈现。
/// </summary>
public sealed partial class MainWindow : Window
{
    public static MainWindow? Instance { get; private set; }

    // 内核由端壳持有（工厂注入组合根），便于音量/静音/交换链接线
    private readonly TaoLive.Kernel.Win.MediaFoundationKernel _kernel = new();

    private IChannelService? _channels;
    private IPlaybackService? _playback;
    private ISourceService? _sources;
    private IFavoriteService? _favorites;
    private IUserEpgService? _epg;
    private IUserSettingsService? _settings;

    private readonly ObservableCollection<string> _channelItems = new();
    private readonly ObservableCollection<string> _sourceItems = new();
    private readonly ObservableCollection<string> _epgItems = new();

    private IReadOnlyList<ChannelInfo> _loaded = [];
    private string? _category;
    private int _offset;
    private bool _hasMore = true;
    private bool _loadingPage;
    private long _currentChannelId;
    private bool _isFavorite;
    private bool _pipOn;
    private bool _muted;
    private DateTime _playRequestedAt;
    private string? _pendingDigits;
    private DispatcherTimer? _digitTimer;
    private DispatcherTimer? _clockTimer;
    private DispatcherTimer? _sessionTimer;
    private TaoLive.Session.SessionManager? _sessions;

    public MainWindow()
    {
        InitializeComponent();
        Instance = this;
        ExtendsContentIntoTitleBar = true;
        Title = "TaoLive";
        AppWindow.SetIcon(Path.Combine(AppContext.BaseDirectory, "TaoLive.ico"));

        ChannelList.ItemsSource = _channelItems;
        SourceList.ItemsSource = _sourceItems;
        EpgList.ItemsSource = _epgItems;

        _clockTimer = new DispatcherTimer { Interval = TimeSpan.FromSeconds(1) };
        _clockTimer.Tick += (_, _) => ClockText.Text = DateTime.Now.ToString("HH:mm:ss", CultureInfo.InvariantCulture);
        _clockTimer.Start();

        // 弱灌检测泵（静默重连极致化批，老板 2026-12-03 拍板 D）：PC 端此前未跑会话 Tick，
        // 弱灌检测/热备预热/变速追帧全空转；1 秒拍与手机/电视同口径
        _sessions = (TaoLive.Session.SessionManager)sp.GetService(typeof(TaoLive.Session.SessionManager))!;
        _sessionTimer = new DispatcherTimer { Interval = TimeSpan.FromSeconds(1) };
        _sessionTimer.Tick += (_, _) =>
        {
            try { _sessions?.Tick(); } catch { }
            PumpNetAssist(); // 双通道竞速（老板 2026-12-03 拍板）：WiFi 辅路按水位档出手/退下
        };
        _sessionTimer.Start();

        HookChannelListScroll();
    }

    /// <summary>组合根初始化失败红灯（Internal 口径），不让用户对黑屏猜。</summary>
    public void ShowHostError(string message)
    {
        NowPlayingText.Text = $"初始化失败：{message}";
        NowPlayingText.Foreground = new Microsoft.UI.Xaml.Media.SolidColorBrush(
            Microsoft.UI.Colors.IndianRed);
    }

    /// <summary>组合根就绪：解析 L4 服务、挂事件、灌首屏频道。</summary>
    public void OnHostReady()
    {
        var sp = TaoLive.App.AppHost.Services;
        _channels = (IChannelService)sp.GetService(typeof(IChannelService))!;
        _playback = (IPlaybackService)sp.GetService(typeof(IPlaybackService))!;
        _sources = (ISourceService)sp.GetService(typeof(ISourceService))!;
        _favorites = (IFavoriteService)sp.GetService(typeof(IFavoriteService))!;
        _epg = (IUserEpgService)sp.GetService(typeof(IUserEpgService))!;
        _settings = (IUserSettingsService)sp.GetService(typeof(IUserSettingsService))!;

        _playback.StateChanged += OnStateChanged;
        _playback.SourceSwitched += OnSourceSwitched;
        _playback.ErrorOccurred += OnPlaybackError;

        // 多源叠加加速总闸读档（定稿条 1，老板 2026-12-03 拍板；PC 端对齐批）：开关默认关；
        // 总闸开=主装载走共享水代理，几路进水叠着喂画面；关=回单链路
        _ = ReadBoostGateAsync();
        // 双通道竞速（老板 2026-12-03 拍板「网线主路+WiFi 辅路」）：网线走系统默认路由不动，
        // WiFi 辅路套接字绑 WiFi 网卡本地地址，两条物理通道一起拉流；进程级一份，会话泵喂水位账
        _netAssist = new NetAssist(() => _sessions?.Current?.CurrentSource, TaoLive.Session.Standby.SharedSegmentLibrary.Shared);

        BuildCategoryTabs();
        BuildSettingsDrawer();
        _ = LoadChannelsAsync(reset: true);
        if (TaoLive.Win.App.AutoplayIndex > 0) _ = RunAutoplayAsync(TaoLive.Win.App.AutoplayIndex);
    }

    // ============ 设置抽屉（原型同构：档位即选即存，跨启动记忆） ============

    /// <summary>多源叠加加速总闸读档（PC 端对齐批）：设置档跨启动记忆，读档即生效并回填开关显示。</summary>
    private async Task ReadBoostGateAsync()
    {
        if (_settings is null) return;
        try
        {
            var v = await _settings.GetSettingAsync("multisource_boost", CancellationToken.None);
            var on = v == "1";
            TaoLive.Session.Standby.SharedSegmentLibrary.MasterEnabled = on;
            SwBoost.IsOn = on;   // 回填显示（触发 Toggled 写回同值，幂等无害）
        }
        catch { /* 读档失败按默认关走 */ }
    }

    /// <summary>多源叠加加速开关（PC 端对齐批，老板 2026-12-03 拍板）：即时生效不打断播放；
    /// 关=库清账回单链路。双通道：网线主路+WiFi 辅路（NetAssist 按水位档出手/退下）。</summary>
    private async void OnBoostToggled(object sender, RoutedEventArgs args)
    {
        var on = ((ToggleSwitch)sender).IsOn;
        TaoLive.Session.Standby.SharedSegmentLibrary.MasterEnabled = on;
        if (!on) TaoLive.Session.Standby.SharedSegmentLibrary.Shared.Clear();   // 关=回单链路：库清账一点不多拉
        if (_settings is not null)
            await _settings.SetSettingAsync("multisource_boost", on ? "1" : "0", CancellationToken.None);
    }

    /// <summary>双通道竞速泵（会话泵 1 秒拍内调）：WiFi 辅路按水位档出手/退下；
    /// 网线与 WiFi 只在线一条时辅助路惰性旁路，单通道不白拉。</summary>
    private void PumpNetAssist()
    {
        if (_netAssist is null) return;
        var session = _sessions?.Current;
        var concrete = session as TaoLive.Session.PlaybackSession;
        long? water = concrete is null ? null : Math.Max(0, concrete.BufferedStockMs);
        _netAssist.OnWaterSample(water, session?.State == PlaybackState.Playing);
    }

    private NetAssist? _netAssist; // WiFi 辅路（双通道竞速；OnHostReady 建，进程级一份）

    private async void BuildSettingsDrawer()
    {
        BuildSeg(SegBufTier, new[] { "1.2s", "30s", "120s", "不限制" }, "buf_tier", "30s");
        BuildSeg(SegQuality, new[] { "智能", "流畅", "标清", "高清", "超清", "蓝光" }, "quality", "智能");
        BuildSeg(SegCap, new[] { "4", "6", "8" }, "cap_per_min", "6");
        BuildSeg(SegProbeHunger, new[] { "30s", "60s", "120s", "300s" }, "probe_hunger", "60s");
        BuildSeg(SegPreheatHunger, new[] { "60s", "120s", "300s", "600s" }, "preheat_hunger", "60s");
        if (_settings is not null)
        {
            var v = await _settings.GetSettingAsync("autostart", CancellationToken.None);
            SwAutostart.IsOn = v == "1";
        }
    }

    private void BuildSeg(StackPanel host, string[] options, string key, string fallback)
    {
        host.Children.Clear();
        foreach (var opt in options)
        {
            var b = new Button { Content = opt, Style = (Style)Application.Current.Resources["GhostButton"] };
            b.Click += async (_, _) =>
            {
                foreach (var c in host.Children.OfType<Button>()) c.Opacity = 0.5;
                b.Opacity = 1.0;
                if (_settings is not null)
                    await _settings.SetSettingAsync(key, opt, CancellationToken.None);
            };
            host.Children.Add(b);
        }
        _ = MarkSegAsync(host, key, fallback);
    }

    private async Task MarkSegAsync(StackPanel host, string key, string fallback)
    {
        var cur = fallback;
        if (_settings is not null)
        {
            var v = await _settings.GetSettingAsync(key, CancellationToken.None);
            if (!string.IsNullOrEmpty(v)) cur = v;
        }
        foreach (var c in host.Children.OfType<Button>())
            c.Opacity = (c.Content as string) == cur ? 1.0 : 0.5;
    }

    private void OnAutostartToggled(object sender, RoutedEventArgs args)
    {
        var ts = (ToggleSwitch)sender;
        var run = Microsoft.Win32.Registry.CurrentUser.OpenSubKey(
            @"Software\Microsoft\Windows\CurrentVersion\Run", writable: true);
        if (run is null) return;
        if (ts.IsOn)
        {
            var exe = Environment.ProcessPath ?? string.Empty;
            if (exe.Length > 0) run.SetValue("TaoLive", $"\"{exe}\"");
        }
        else if (run.GetValue("TaoLive") is not null) run.DeleteValue("TaoLive");
        _ = _settings?.SetSettingAsync("autostart", ts.IsOn ? "1" : "0", CancellationToken.None);
    }

    /// <summary>云测自动起播：等首屏频道灌完按序号起播，供云机真出画取证，不影响正常启动路径。</summary>
    private async Task RunAutoplayAsync(int index)
    {
        for (var i = 0; i < 300 && _loaded.Count == 0; i++) await Task.Delay(100);
        if (_loaded.Count == 0 || _playback is null) return;
        var ch = _loaded[Math.Clamp(index - 1, 0, _loaded.Count - 1)];
        await PlayAsync(ch);
    }

    // ============ 频道总览 ============

    private void BuildCategoryTabs()
    {
        CategoryTabs.Children.Clear();
        foreach (var cat in new[] { "全部", "央视", "卫视", "地方", "纪录", "少儿" })
        {
            var b = new Button
            {
                Content = cat,
                Style = (Style)Application.Current.Resources["GhostButton"],
            };
            b.Click += (_, _) =>
            {
                _category = cat == "全部" ? null : cat;
                _ = LoadChannelsAsync(reset: true);
            };
            CategoryTabs.Children.Add(b);
        }
    }

    private async Task LoadChannelsAsync(bool reset)
    {
        if (_channels is null || _loadingPage) return;
        if (reset) { _offset = 0; _hasMore = true; _loaded = new List<ChannelInfo>(); _channelItems.Clear(); }
        if (!_hasMore) return;

        _loadingPage = true;
        try
        {
            var page = await _channels.GetChannelsAsync(_category, _offset, 60, CancellationToken.None);
            foreach (var c in page)
            {
                _loaded = _loaded.Append(c).ToList();
                _channelItems.Add(c.Name);
            }
            _offset += page.Count;
            _hasMore = page.Count == 60;
        }
        finally
        {
            _loadingPage = false;
        }
    }

    private void HookChannelListScroll()
    {
        ChannelList.Loaded += (_, _) =>
        {
            var sv = FindDescendant<ScrollViewer>(ChannelList);
            if (sv is null) return;
            sv.ViewChanged += async (_, e) =>
            {
                if (e.IsIntermediate) return;
                if (sv.ScrollableHeight <= 0) return;
                if (sv.VerticalOffset >= sv.ScrollableHeight - 80) await LoadChannelsAsync(reset: false);
            };
        };
    }

    private static T? FindDescendant<T>(DependencyObject root) where T : DependencyObject
    {
        var count = Microsoft.UI.Xaml.Media.VisualTreeHelper.GetChildrenCount(root);
        for (var i = 0; i < count; i++)
        {
            var child = Microsoft.UI.Xaml.Media.VisualTreeHelper.GetChild(root, i);
            if (child is T hit) return hit;
            var deeper = FindDescendant<T>(child);
            if (deeper is not null) return deeper;
        }
        return null;
    }

    private async void OnChannelClicked(object sender, ItemClickEventArgs e)
    {
        if (e.ClickedItem is not string name) return;
        var ch = _loaded.FirstOrDefault(c => c.Name == name);
        if (ch is null) return;
        await PlayAsync(ch);
    }

    private async Task PlayAsync(ChannelInfo ch)
    {
        if (_playback is null) return;
        _currentChannelId = ch.ChannelId;
        _playRequestedAt = DateTime.UtcNow;
        KpiFirstFrame.Text = "…";
        NowPlayingText.Text = ch.Name;
        await _playback.PlayAsync(ch.ChannelId, CancellationToken.None);
        await LoadChannelDetailAsync(ch.ChannelId);
    }

    private async Task LoadChannelDetailAsync(long channelId)
    {
        try
        {
            var sources = _sources is null ? [] : await _sources.GetSourcesAsync(channelId, CancellationToken.None);
            _sourceItems.Clear();
            foreach (var s in sources)
                _sourceItems.Add($"#{s.Priority} {s.SourceType} {s.Status} 评分{s.QualityScore:0.0}");
            KpiSources.Text = sources.Count.ToString(CultureInfo.InvariantCulture);

            var fav = _favorites is null
                ? false
                : (await _favorites.GetAllFavoritesAsync(CancellationToken.None))
                    .Any(f => f.ChannelId == channelId);
            _isFavorite = fav;
            BtnFav.Content = fav ? "已收藏" : "收藏";

            if (_epg is not null)
            {
                var now = await _epg.GetCurrentProgramAsync(channelId, CancellationToken.None);
                EpgNowText.Text = now is null ? "—" : $"{now.StartTime:HH:mm}-{now.EndTime:HH:mm} {now.Title}";
                var programs = await _epg.GetProgramsAsync(channelId, CancellationToken.None);
                _epgItems.Clear();
                foreach (var p in programs.Take(24))
                    _epgItems.Add($"{p.StartTime:HH:mm}  {p.Title}");
            }
        }
        catch (Exception)
        {
            // 详情加载失败不阻塞播放：KPI 保持占位，红灯走播放错误事件口径
        }
    }

    // ============ 播放事件 → KPI ============

    private void OnStateChanged(object? sender, PlaybackStateChangedEventArgs e)
    {
        KpiHealth.Text = e.NewState switch
        {
            PlaybackState.Playing => "良好",
            PlaybackState.Loading => "起播",
            PlaybackState.Recovering => "自救",
            PlaybackState.Error => "故障",
            _ => "空闲",
        };
        if (e.NewState == PlaybackState.Playing)
        {
            KpiFirstFrame.Text = $"{(DateTime.UtcNow - _playRequestedAt).TotalMilliseconds:0}ms";
            BtnPlayPause.Content = "暂停";
            EnsureStagePlayer();
        }
        else if (e.NewState == PlaybackState.Loading)
        {
            BtnPlayPause.Content = "暂停";
        }
        else if (e.NewState is PlaybackState.Idle or PlaybackState.Error)
        {
            BtnPlayPause.Content = "播放";
        }
    }

    private void OnSourceSwitched(object? sender, SourceSwitchedEventArgs e)
    {
        KpiQuality.Text = e.NewSource.QualityScore > 0
            ? e.NewSource.QualityScore.ToString("0.0", CultureInfo.InvariantCulture)
            : "自动";
    }

    private void OnPlaybackError(object? sender, PlaybackErrorEventArgs e)
    {
        // 终态口径同步（c443458 手机/TV 同批）：全链路不可达救不回=真断联，全程无字——
        // 不写错误文案；出过画由 MediaPlayerElement 保持最后一帧，未出画舞台即素底。
        KpiHealth.Text = "故障";
    }

    /// <summary>内核 MediaPlayer 就绪后交给 MediaPlayerElement（Win 交换链口径，重复设置无害）。</summary>
    private void EnsureStagePlayer()
    {
        var p = _kernel.UnderlyingPlayer;
        if (p is not null && !ReferenceEquals(Stage.MediaPlayer, p)) Stage.SetMediaPlayer(p);
    }

    // ============ 控制条 ============

    private async void OnPlayPause(object sender, RoutedEventArgs e)
    {
        if (_playback is null) return;
        var state = await _playback.GetStateAsync(CancellationToken.None);
        if (state == PlaybackState.Playing)
        {
            await _playback.StopAsync(CancellationToken.None);
            BtnPlayPause.Content = "播放";
        }
        else if (_currentChannelId != 0)
        {
            var ch = _loaded.FirstOrDefault(c => c.ChannelId == _currentChannelId);
            if (ch is not null) await PlayAsync(ch);
        }
    }

    private void OnVolumeChanged(object sender, RoutedEventArgs e)
    {
        var p = _kernel.UnderlyingPlayer;
        if (p is not null) p.Volume = VolumeSlider.Value / 100.0;
    }

    private void OnToggleMute(object sender, RoutedEventArgs e)
    {
        var p = _kernel.UnderlyingPlayer;
        if (p is null) return;
        _muted = !_muted;
        p.IsMuted = _muted;
        BtnMute.Content = _muted ? "取消静音" : "静音 M";
    }

    private async void OnToggleFavorite(object sender, RoutedEventArgs e)
    {
        if (_favorites is null || _currentChannelId == 0) return;
        if (_isFavorite) await _favorites.RemoveFavoriteAsync(_currentChannelId, CancellationToken.None);
        else await _favorites.AddFavoriteAsync(_currentChannelId, CancellationToken.None);
        _isFavorite = !_isFavorite;
        BtnFav.Content = _isFavorite ? "已收藏" : "收藏";
    }

    private void OnToggleFullscreen(object sender, RoutedEventArgs e)
    {
        // 全屏/还原：按当前呈现器类型切换（FullScreen ↔ Overlapped）
        var kind = AppWindow.Presenter.Kind == Microsoft.UI.Windowing.AppWindowPresenterKind.FullScreen
            ? Microsoft.UI.Windowing.AppWindowPresenterKind.Overlapped
            : Microsoft.UI.Windowing.AppWindowPresenterKind.FullScreen;
        AppWindow.SetPresenter(kind);
    }

    // ============ 画中画（主播放元素重定位右下角 288px，同流续播） ============

    private void OnTogglePip(object sender, RoutedEventArgs e) => SetPip(!_pipOn);

    private void SetPip(bool on)
    {
        if (on == _pipOn) return;
        _pipOn = on;
        if (on)
        {
            Root.Children.Remove(Stage);
            PipHost.Child = Stage;
            PipHost.Visibility = Visibility.Visible;
            InfoPanel.Visibility = Visibility.Collapsed;
            BtnPip.Content = "退出画中画";
        }
        else
        {
            PipHost.Child = null;
            Root.Children.Insert(0, Stage);
            PipHost.Visibility = Visibility.Collapsed;
            InfoPanel.Visibility = Visibility.Visible;
            BtnPip.Content = "画中画 P";
        }
    }

    // ============ 抽屉与面板 ============

    private void OnToggleOverview(object sender, RoutedEventArgs e)
    {
        var open = OverviewDrawer.Visibility == Visibility.Collapsed;
        OverviewDrawer.Visibility = open ? Visibility.Visible : Visibility.Collapsed;
        if (open) SettingsDrawer.Visibility = Visibility.Collapsed;
    }

    private void OnToggleSettings(object sender, RoutedEventArgs e)
    {
        var open = SettingsDrawer.Visibility == Visibility.Collapsed;
        SettingsDrawer.Visibility = open ? Visibility.Visible : Visibility.Collapsed;
        if (open) OverviewDrawer.Visibility = Visibility.Collapsed;
    }

    private void OnCloseDrawers(object sender, RoutedEventArgs e)
    {
        OverviewDrawer.Visibility = Visibility.Collapsed;
        SettingsDrawer.Visibility = Visibility.Collapsed;
        ShortcutPanel.Visibility = Visibility.Collapsed;
    }

    private void OnShowShortcuts(object sender, RoutedEventArgs e) =>
        ShortcutPanel.Visibility = ShortcutPanel.Visibility == Visibility.Collapsed ? Visibility.Visible : Visibility.Collapsed;

    private void OnCloseShortcutPanel(object sender, RoutedEventArgs e) => ShortcutPanel.Visibility = Visibility.Collapsed;

    private async void OnSearchKeyDown(object sender, KeyRoutedEventArgs e)
    {
        if (e.Key != Windows.System.VirtualKey.Enter || _channels is null) return;
        var kw = SearchBox.Text?.Trim();
        if (string.IsNullOrEmpty(kw)) return;
        var hits = await _channels.SearchChannelsAsync(kw, CancellationToken.None);
        _channelItems.Clear();
        _loaded = hits.ToList();
        foreach (var c in hits) _channelItems.Add(c.Name);
        e.Handled = true;
    }

    private async void OnSourceClicked(object sender, ItemClickEventArgs e)
    {
        // 点源=手动选源（老板令 12-02 19:2x 展开选源，手机同批口径同步）：
        // 同台在播原地切线，否则钉住该线起播；面板按序号对应 GetSourcesAsync 结果
        if (_playback is null || _currentChannelId == 0) return;
        var idx = _sourceItems.IndexOf(e.ClickedItem as string ?? string.Empty);
        if (idx < 0) return;
        var list = await _sources!.GetSourcesAsync(_currentChannelId, CancellationToken.None);
        if (idx < list.Count) await _playback.PlaySourceAsync(_currentChannelId, list[idx].SourceId, CancellationToken.None);
    }

    private void OnGlassLoaded(object sender, RoutedEventArgs e) => Glass.Apply((Border)sender);

    // ============ 键盘快捷键（Space/↑↓/←→/数字/F/M/P///Esc/?） ============

    private void OnRootKeyDown(object sender, KeyRoutedEventArgs e)
    {
        // '/' 呼出总览（'?' 快捷键面板走标题栏按钮，云机焦点链简化不判 Shift）
        if (e.Key == (Windows.System.VirtualKey)0xBF)
        {
            OnToggleOverview(sender, e);
            e.Handled = true;
            return;
        }
        switch (e.Key)
        {
            case Windows.System.VirtualKey.Space:
                OnPlayPause(sender, e); e.Handled = true; break;
            case Windows.System.VirtualKey.Up:
                VolumeSlider.Value = Math.Min(100, VolumeSlider.Value + 5); e.Handled = true; break;
            case Windows.System.VirtualKey.Down:
                VolumeSlider.Value = Math.Max(0, VolumeSlider.Value - 5); e.Handled = true; break;
            case Windows.System.VirtualKey.Left: SwitchChannel(-1); e.Handled = true; break;
            case Windows.System.VirtualKey.Right: SwitchChannel(+1); e.Handled = true; break;
            case Windows.System.VirtualKey.F: OnToggleFullscreen(sender, e); e.Handled = true; break;
            case Windows.System.VirtualKey.M: OnToggleMute(sender, e); e.Handled = true; break;
            case Windows.System.VirtualKey.P: OnTogglePip(sender, e); e.Handled = true; break;
            case Windows.System.VirtualKey.Escape: OnCloseDrawers(sender, e); e.Handled = true; break;
            default:
                HandleDigitOrHelp(e);
                break;
        }
    }

    private void HandleDigitOrHelp(KeyRoutedEventArgs e)
    {
        var c = MapToChar(e);
        if (c == '\0') return;
        _pendingDigits = (_pendingDigits ?? string.Empty) + c;
        _digitTimer ??= new DispatcherTimer { Interval = TimeSpan.FromSeconds(1.5) };
        _digitTimer.Tick += DigitTimeout;
        _digitTimer.Stop();
        _digitTimer.Start();
        e.Handled = true;
    }

    private void DigitTimeout(object? sender, object args)
    {
        _digitTimer?.Stop();
        var digits = _pendingDigits;
        _pendingDigits = null;
        if (digits is null || _loaded.Count == 0) return;
        if (!int.TryParse(digits, out var n) || n < 1 || n > _loaded.Count) return;
        _ = PlayAsync(_loaded[n - 1]); // 数字直达：按总览列表序号
    }

    private static char MapToChar(KeyRoutedEventArgs e)
    {
        // 数字行与数字小键盘 → '0'..'9'；Shift+/ → '?'
        return e.Key switch
        {
            Windows.System.VirtualKey.Number0 or Windows.System.VirtualKey.NumberPad0 => '0',
            Windows.System.VirtualKey.Number1 or Windows.System.VirtualKey.NumberPad1 => '1',
            Windows.System.VirtualKey.Number2 or Windows.System.VirtualKey.NumberPad2 => '2',
            Windows.System.VirtualKey.Number3 or Windows.System.VirtualKey.NumberPad3 => '3',
            Windows.System.VirtualKey.Number4 or Windows.System.VirtualKey.NumberPad4 => '4',
            Windows.System.VirtualKey.Number5 or Windows.System.VirtualKey.NumberPad5 => '5',
            Windows.System.VirtualKey.Number6 or Windows.System.VirtualKey.NumberPad6 => '6',
            Windows.System.VirtualKey.Number7 or Windows.System.VirtualKey.NumberPad7 => '7',
            Windows.System.VirtualKey.Number8 or Windows.System.VirtualKey.NumberPad8 => '8',
            Windows.System.VirtualKey.Number9 or Windows.System.VirtualKey.NumberPad9 => '9',
            _ => '\0',
        };
    }

    private void SwitchChannel(int delta)
    {
        if (_loaded.Count == 0) return;
        var idx = 0;
        for (var i = 0; i < _loaded.Count; i++)
        {
            if (_loaded[i].ChannelId != _currentChannelId) continue;
            idx = i;
            break;
        }
        idx = (idx + delta + _loaded.Count) % _loaded.Count;
        _ = PlayAsync(_loaded[idx]);
    }
}
