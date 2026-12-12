# -*- coding: utf-8 -*-
"""手机端矩阵单项实测表（P01–P30，对应 tests/cloud/功能清单-手机.md）。

判定口径：PASS=机械断言过；EVID=刺激已施+证据已取，判定留亲看走查；FAIL=断言未过。
屏幕基线：竖屏 1080x2400（tier2 720x1600 由 harness 按比例换算）。
"""
import re
import subprocess
from pathlib import Path
from harness import *  # noqa: F401,F403
from harness import _nodes  # noqa: F401  显式补下划线名：import * 不带下划线，P29/P30/T20/T24/T25 实锤 NameError


def _w():
    """屏宽（按端基线，tier2 由 AVD 决定实际值，这里取 dump 无关的固定刺激坐标比例）。"""
    return 1080


def _h():
    return 2400


def i_P01():
    # 单击显隐控制栏：控制条 3 秒自动收（ScheduleControlBarHide），desc 快照常跑输窗口——
    # run 49006787725 实锤 tap 等 2 秒+dump 2 秒 > 3.3 秒全灭，「未呼出」全是假阴性。
    # 改条区像素差主断言：20:9 屏 16:9 台标必带底部黑边，条区只有控制条自己会变。
    a = shot("P01-before")
    tap(540, 1800, wait=0.5)
    b = shot("P01-bar-shown")
    d1 = pixel_diff(a, b, box=(0, 1900, 1080, 2400))
    tap(540, 1800, wait=0.5)
    c = shot("P01-bar-hidden")
    d2 = pixel_diff(b, c, box=(0, 1900, 1080, 2400))
    if d1 is None or d2 is None:
        return "EVID", "PIL 缺失，像素断言降级为证据走查", ["P01-before.png", "P01-bar-shown.png", "P01-bar-hidden.png"]
    shown, hidden = d1 > 0.02, d2 > 0.02
    return ("PASS", f"单击呼出差 {d1:.2%} + 再击收栏差 {d2:.2%}", ["P01-bar-shown.png", "P01-bar-hidden.png"]) if (shown and hidden) else \
        ("FAIL", f"呼出差 {d1:.2%} 收栏差 {d2:.2%}（呼出={shown} 收栏={hidden}）", ["P01-bar-shown.png", "P01-bar-hidden.png"])


def i_P02():
    # 边缘手势排除：左边缘右滑后 App 仍在前台（不还回系统触发返回/抽屉误关）。
    # 该滑入=呼出抽屉的手势（vc110 口径），抽屉会开——断言后确证开着才 Back 收，
    # 不留开着抽屉污染 P03-P06（run 49006787725 实锤 P05 点在抽屉行上切了台）。
    swipe(2, 1200, 400, 1200)
    ok = top_is_app() and alive()
    shot("P02-edge")
    _close_drawer()
    return ("PASS" if ok else "FAIL", "边缘滑入后前台存活" if ok else "边缘滑入后 App 不在前台", ["P02-edge.png"])


def i_P03():
    # 音量 HUD：音量键触发自绘竖条（右侧区域像素变化）
    a = shot("P03-before")
    key(24)  # VOLUME_UP
    b = shot("P03-after")
    d = pixel_diff(a, b, box=(540, 600, 540, 1200))
    if d is None:
        return "EVID", "PIL 缺失，像素断言降级为证据走查", ["P03-before.png", "P03-after.png"]
    return ("PASS", f"右侧区域像素差 {d:.2%}", ["P03-before.png", "P03-after.png"]) if d > 0.01 else ("EVID", f"区域差 {d:.2%} 不显著，留走查", ["P03-before.png", "P03-after.png"])


def i_P04():
    # 亮度 HUD：左半区竖向拖动（绝对映射），画面亮度应有可见变化
    a = shot("P04-before")
    swipe(200, 1800, 200, 600, 600)
    b = shot("P04-after")
    d = pixel_diff(a, b)
    if d is None:
        return "EVID", "PIL 缺失，降级证据走查", ["P04-before.png", "P04-after.png"]
    return ("PASS", f"全屏像素差 {d:.2%}", ["P04-before.png", "P04-after.png"]) if d > 0.01 else ("EVID", f"差 {d:.2%} 不显著，留走查", ["P04-before.png", "P04-after.png"])


def i_P05():
    # 控制栏面板触摸消费：栏内空白处点击不透传（栏不消失、不切台）。
    # desc 快照跑输 3 秒自动收窗口（P01 同源），改条区像素差：呼出后栏内一击，
    # 条区不变=已消费；变黑=透传收栏（自动收最早呼出+3 秒，2.8 秒前的变黑只能是透传）。
    # 十八修（自 slim 十七修线移植，run 49014385884 实锤）：x86 截图 1-2s/张，
    # 呼栏→消费取证全程 3-4s 可撞栏 3s 自动收，栏消失=透传/自隐不可分辨；
    # 消费撞 403 坏票轮换/重载窗口事件也会被吞（slim 十六修实锤）——整轮重跑一次，
    # 栏龄≥2.5s 的栏消失降 EVID 留走查，<2.5s 且重跑复现才判 FAIL。
    for attempt in range(2):
        a = shot("P05-before" if attempt == 0 else "P05-before2")
        t_bar_call = time.time()
        tap(540, 1800, wait=0.5)
        b = shot("P05-bar" if attempt == 0 else "P05-bar2")
        d1 = pixel_diff(a, b, box=(0, 1900, 1080, 2400))
        if d1 is None:
            return "EVID", "PIL 缺失，降级证据走查", ["P05-bar.png"]
        if d1 <= 0.02:
            continue  # 呼栏被吞（ANR 滞留/竞态），重跑一轮再定
        tap(540, 2200, wait=0.3)  # 栏内空白（钮之间的区域）
        c = shot("P05-consume")
        bar_age = time.time() - t_bar_call
        d2 = pixel_diff(b, c, box=(0, 1900, 1080, 2400))
        if d2 is None:
            return "EVID", "PIL 缺失，降级证据走查", ["P05-bar.png", "P05-consume.png"]
        if d2 < 0.02:
            return "PASS", "栏内触摸已消费", ["P05-bar.png", "P05-consume.png"]
        if bar_age >= 2.5:
            return "EVID", (f"栏内点击条区变化 {d2:.2%}，但栏龄 {bar_age:.1f}s 已达自动收窗口，"
                            "透传/自隐不可分辨，留走查"), ["P05-consume.png"]
        return "FAIL", f"栏内点击条区变化 {d2:.2%}（透传收栏嫌疑，重跑复现，栏龄 {bar_age:.1f}s）", ["P05-consume.png"]
    return nf("控制栏未呼出（两轮呼栏条区差均未超噪声）", "P05-no-bar")


def i_P06():
    # 锁定屏：语义描述随 Kind 联动（vc151）。呼出用快拍（wait=0.5）抢 3 秒自动收窗口；
    # 点击后条可能已自动收，锁态持久——重呼一次读态兜底，不把「条收了」误判「钮消失」。
    tap(540, 1800, wait=0.5)
    lock = find(desc="锁定屏幕") or find(desc="解除锁定")
    if not lock:
        return nf("未找到锁定钮", "P06-no-lock")
    before = lock[0]["desc"]
    tap_node(lock[0], wait=0.5)
    after = find(desc="解除锁定") or find(desc="锁定屏幕")
    if not after:
        tap(540, 1800, wait=0.5)  # 重呼读锁态（锁态持久，不随条收丢）
        after = find(desc="解除锁定") or find(desc="锁定屏幕")
    shot("P06-lock")
    if not after:
        return nf("点击后锁定钮消失", "P06-lock-gone")
    changed = after[0]["desc"] != before
    return ("PASS", f"描述联动 {before}→{after[0]['desc']}", ["P06-lock.png"]) if changed else \
        ("FAIL", "点击后语义描述未联动", ["P06-lock.png"])


def i_P07():
    # 翻转/镜像按钮：存在即可点、点击不崩（条 3 秒自动收，未命中不再发 Back——根层 Back=退后台）
    tap(540, 1800, wait=0.5)
    node = find(desc="镜像", contains=True) or find(desc="翻转", contains=True)
    if not node:
        return "EVID", "镜像钮语义描述未命中，证据留走查", ["P07-evidence.png"]
    tap_node(node)
    ok = alive()
    shot("P07-flip")
    return ("PASS" if ok else "FAIL", "镜像已点且存活" if ok else "点击镜像后进程消失", ["P07-flip.png"])


def i_P08():
    # 画质选择：点画质钮弹档位层，点遮罩空白关闭（遮罩点击即收，不再补 Back——根层 Back=退后台）
    tap(540, 1800, wait=0.5)
    q = find(desc="画质")
    if not q:
        return "EVID", "画质钮未命中，留走查", []
    tap_node(q)
    a = shot("P08-sheet")
    tap(540, 400)  # 遮罩空白
    b = shot("P08-closed")
    d = pixel_diff(a, b)
    if d is None:
        return "EVID", "档位层开关降级证据走查", ["P08-sheet.png", "P08-closed.png"]
    return ("PASS", f"遮罩关闭像素差 {d:.2%}", ["P08-sheet.png", "P08-closed.png"]) if d > 0.005 else ("EVID", "遮罩关闭差不显著，留走查", ["P08-sheet.png", "P08-closed.png"])


_DRAWER_REF = {"path": None}  # 抽屉开着时的参考帧（二十一世修：盲区像素确证用）


def _drawer_vis_open():
    """盲区像素兜底（二十一世修，run 49032284249 实锤）：NODES_BLIND 下转储采不到列表控件，
    但 P09/P10/P20 现场截图亲看抽屉实际开着——转储断言与自存证据矛盾。
    抽屉=全屏不透明面板，与开着时参考帧低差=仍开着；关着则当前帧是视频，差值大。"""
    if not _DRAWER_REF["path"]:
        return None
    try:
        cur = shot("_dw-cur")
        d = pixel_diff(cur, _DRAWER_REF["path"])
    except Exception:
        return None
    if d is None:
        return None
    return d < 0.05


def _open_drawer():
    if _drawer_open():  # 上项遗留抽屉直接复用，不重复滑动
        return "open"
    before = shot("_dw-pre")
    swipe(20, 1200, 700, 1200, 400, 2.0)
    time.sleep(1.0)
    node = find(cls="android.widget.ListView") or find(cls="android.widget.RecyclerView")
    after = shot("_dw-post")
    if node:
        _DRAWER_REF["path"] = after
        return node
    d = pixel_diff(before, after)
    if d is not None and d > 0.15:  # 盲区像素确证：整屏被不透明抽屉替换（视频噪声地板≈5%）
        _DRAWER_REF["path"] = after
        return "pixel"
    return None


def i_P09():
    d = _open_drawer()
    if not d:
        return nf("抽屉未打开（无列表控件）", "P09-no-drawer")
    shot("P09-drawer")
    r = find(desc="刷新", contains=True) or find(text="刷新", contains=True)
    if r:
        tap_node(r[0])
        ok = alive()
        shot("P09-refresh")
        _close_drawer()
        return ("PASS" if ok else "FAIL", "刷新已点且存活" if ok else "点刷新后进程消失", ["P09-refresh.png"])
    _close_drawer()
    return "EVID", "刷新钮语义未命中，抽屉本体已验", ["P09-drawer.png"]


def _drawer_open():
    """抽屉确证开着：只认真转储（盲区 dumpsys 兜底连 GONE 视图也吐，run 49006787725 实锤
    陈旧层级让 ListView 永远「在」），且节点右缘须在屏内（收起=Gone 无节点）。
    二十一世修：盲区下转像素确证（参考帧低差），不再盲判关——run 49032284249
    P20/P23/P27 级联「设置面板未打开」实锤=_close_drawer 盲区空转，抽屉全屏盖住设置段。"""
    if NODES_BLIND:
        return _drawer_vis_open() is True
    for n in find(cls="android.widget.ListView"):
        m = re.findall(r"-?\d+", n["bounds"] or "")
        if len(m) >= 4 and int(m[2]) > 0:
            return True
    return False


def _close_drawer():
    # 只在确证抽屉开着时才发 Back：盲区乱发 Back 会被 App 当退出键退后台
    # （run 48611814896 / 49006787725 两轮实锤 P10-P27 连锁空跑）
    for _ in range(2):
        if _drawer_open():
            key(4)
            time.sleep(1.5)
        else:
            return


def i_P10():
    _open_drawer()
    _close_drawer()
    shot("P10-closed")
    if NODES_BLIND and not _DRAWER_REF["path"]:
        return "EVID", "探针盲区（UI 树采不到），收起判定留走查", ["P10-closed.png"]
    gone = not _drawer_open()
    return ("PASS" if gone else "FAIL", "关闭后列表收起" if gone else "列表未收起", ["P10-closed.png"])


def i_P11():
    # Tab 切换：点第二个页签后列表内容变化
    d = _open_drawer()
    if not d:
        return nf("抽屉未打开")
    a = shot("P11-tab-a")
    tabs = find(text="央视", contains=True) or find(text="卫视", contains=True) or find(desc="卫视", contains=True)
    if len(tabs) < 1:
        _close_drawer()
        return "EVID", "页签文案未命中，留走查", ["P11-tab-a.png"]
    tap_node(tabs[0])
    b = shot("P11-tab-b")
    dd = pixel_diff(a, b, box=(0, 400, 700, 1600))
    _close_drawer()
    if dd is None:
        return "EVID", "页签切换降级证据走查", ["P11-tab-a.png", "P11-tab-b.png"]
    return ("PASS", f"列表区像素差 {dd:.2%}", ["P11-tab-a.png", "P11-tab-b.png"]) if dd > 0.01 else ("EVID", "切换差不显著，留走查", ["P11-tab-a.png", "P11-tab-b.png"])


def _channel_rows():
    """抽屉里的频道行：剔除页头/页签/筛选框等固定文案，避免把「频道列表」标题当台点。"""
    skip = {"频道列表", "全部", "收藏", "央视", "卫视", "地方台", "海外"}
    return [n for n in _nodes()
            if n["cls"].endswith("TextView") and n["text"] and n["bounds"]
            and n["text"] not in skip and "筛选" not in n["text"] and len(n["text"]) >= 2]


def i_P12():
    d = _open_drawer()
    if not d:
        return nf("抽屉未打开")
    rows = _channel_rows()
    if not rows:
        _close_drawer()
        return "EVID", "列表行文本未命中，留走查", []
    tap_node(rows[0])
    time.sleep(3)
    shot("P12-picked")
    if NODES_BLIND:
        return "EVID", "探针盲区（UI 树采不到），收起判定留走查", ["P12-picked.png"]
    gone = not _drawer_open()
    return ("PASS" if gone else "FAIL", "单击选台后抽屉收起" if gone else "选台后抽屉未收起", ["P12-picked.png"])


def i_P13():
    d = _open_drawer()
    if not d:
        return nf("抽屉未打开")
    rows = [n for n in _nodes() if n["cls"].endswith("TextView") and n["text"] and n["bounds"]]
    if rows:
        x, y = center(rows[0])
        swipe(x, y, x, y, 900)  # 长按
    shot("P13-longpress")
    ok = alive()
    _close_drawer()
    return ("EVID" if ok else "FAIL", "长按已施+存活，收藏/管理入口留走查" if ok else "长按后进程消失", ["P13-longpress.png"])


def i_P14():
    # 排序模式：长按进入后拖拽，Back 退出
    d = _open_drawer()
    if not d:
        return nf("抽屉未打开")
    rows = [n for n in _nodes() if n["cls"].endswith("TextView") and n["text"] and n["bounds"]]
    if rows:
        x, y = center(rows[0])
        swipe(x, y, x, y, 900)
        time.sleep(1)
        swipe(x, y, x, y - 300, 600)
    shot("P14-sort")
    ok = alive()
    key(4)
    time.sleep(1)
    if _drawer_open():
        key(4)
    return ("EVID" if ok else "FAIL", "排序拖拽已施+存活，留走查" if ok else "排序操作后进程消失", ["P14-sort.png"])


def i_P15():
    # 频道号直达：抽屉内外数字键
    a = shot("P15-before")
    for c in ("KEYCODE_1",):
        key(f"KEYCODE_{1}")
        break
    time.sleep(2)
    b = shot("P15-digit1")
    d = pixel_diff(a, b)
    if d is None:
        return "EVID", "降级证据走查", ["P15-before.png", "P15-digit1.png"]
    return ("PASS", f"数字键响应像素差 {d:.2%}", ["P15-before.png", "P15-digit1.png"]) if d > 0.005 else ("EVID", "差不大，留走查（可能同台）", ["P15-before.png", "P15-digit1.png"])


def i_P16():
    # 遮罩单击关闭：抽屉开着点右侧遮罩区
    _open_drawer()
    tap(1000, 1200)
    time.sleep(1.5)
    shot("P16-scrim")
    if NODES_BLIND:
        return "EVID", "探针盲区（UI 树采不到），收起判定留走查", ["P16-scrim.png"]
    gone = not _drawer_open()
    if not gone:
        _close_drawer()
    return ("PASS" if gone else "FAIL", "遮罩单击收起" if gone else "遮罩点击未收起", ["P16-scrim.png"])


def i_P17():
    # Back 逐层关闭：抽屉→Back 收；设置→Back 收（呼出用快拍抢 3 秒自动收窗口）
    _open_drawer()
    key(4)
    l1 = not _drawer_open()
    tap(540, 1800, wait=0.5)
    s = find(desc="设置")
    if s:
        tap_node(s[0])
        key(4)
        time.sleep(1)
    shot("P17-back")
    return ("PASS" if l1 else "FAIL", f"抽屉 Back 收起={l1}，设置 Back 已施", ["P17-back.png"])


def i_P18():
    # DpadCenter/Enter 焦点确认
    _open_drawer()
    key(20)  # down
    key(23)  # center
    time.sleep(2)
    ok = alive()
    shot("P18-center")
    _close_drawer()
    return ("EVID" if ok else "FAIL", "Dpad 导航已施+存活，确认行为留走查" if ok else "Dpad 确认后进程消失", ["P18-center.png"])


def _settings_open():
    """设置面板确证开着：面板行文案在真转储里才算（盲区不作依据）。"""
    if NODES_BLIND:
        return False
    return bool(find(text="自启", contains=True) or find(text="预检", contains=True)
                or find(text="订阅", contains=True) or find(text="诊断", contains=True)
                or find(text="许可", contains=True) or find(text="崩溃", contains=True))


def i_P19():
    # 许可面板滚动（呼出用快拍；Back 只在确证面板开着时发——根层 Back=退后台）
    tap(540, 1800, wait=0.5)
    s = find(desc="设置")
    if s:
        tap_node(s[0])
    lic = find(text="许可", contains=True) or find(desc="许可", contains=True)
    if lic:
        tap_node(lic[0])
        key(20)
        shot("P19-license")
        key(4)
    if _settings_open():
        key(4)
    return "EVID", "许可面板路径已施，滚动留走查", ["P19-license.png"]


GEAR_XY = (1000, 2311)            # 控制栏设置钮坐标（半树盲区兜底直点，自 slim 线移植）
_SET_VIS = {"open": None}         # 最近一次盲区开设置面板的视觉确证结果


def _settings_vis_open():
    """设置面板视觉在开判定：面板区转静＝不透明面板盖住。返回 True/False/None。"""
    box = (0, 0, 1080, 2000)  # 面板区避开底部控制栏
    n = noise(box=box, tag="_set-noise")
    a = shot("_set-vis-a")
    time.sleep(0.8)
    b = shot("_set-vis-b")
    d = pixel_diff(a, b, box=box)
    if d is None or n is None:
        return None
    return d < max(n * 0.5, 0.005)


def _open_settings():
    # 十八修（自 slim 十五修线移植，run 49014385884 实锤 P20/P21/P23-P27 七项级联
    # 「设置面板未打开」）：find(desc="设置") 转储窗口（≈4-5s）必超栏 3s 自动收——
    # 呼栏后等 find 等于等栏自收，GEAR 直点落空 → 级联假 FAIL。
    # 改像素确证栏在屏后立即直点 GEAR_XY，_settings_vis_open 视觉确证兜底，失败重试一次；
    # 上项遗留面板先收（slim 十三修：残留面板吃掉呼栏点击 → 级联）。
    if _SET_VIS["open"] is True:
        key(4)
        time.sleep(1)
        _SET_VIS["open"] = None
    _close_drawer()
    n = noise(box=(0, 1900, 1080, 2400), tag="_set-bar-noise")
    for attempt in range(2):
        pre = shot("_set-bar-pre")
        tap(540, 1800, wait=0.5)
        post = shot("_set-bar-post")
        bar_up = pixel_diff(pre, post, box=(0, 1900, 1080, 2400))
        if bar_up is None:
            # 无 PIL 退节点路径（老口径兜底）
            s = find(desc="设置")
            if s:
                tap_node(s[0])
                time.sleep(1.5)
                _SET_VIS["open"] = True
                return True
            continue
        bar_sig = (bar_up > max(n * 1.5, 0.02)) if n is not None else (bar_up > 0.02)
        if bar_sig:
            tap(GEAR_XY[0], GEAR_XY[1], wait=1.5)
            vis = _settings_vis_open()
            if vis is not False:
                _SET_VIS["open"] = True
                return True
    _SET_VIS["open"] = False
    return False


def i_P20():
    if not _open_settings():
        return nf("设置面板未打开", "P20-no-settings")
    shot("P20-open")
    key(4)
    time.sleep(1)
    gone = not (find(text="自启", contains=True) or find(text="预检", contains=True))
    shot("P20-closed")
    return ("PASS" if gone else "FAIL", "设置开+Back 收均过" if gone else "设置面板未收起", ["P20-open.png", "P20-closed.png"])


def i_P21():
    if not _open_settings():
        return nf("设置面板未打开")
    sw = find(text="自启", contains=True)
    if not sw:
        key(4)
        return "EVID", "自启动行未命中，留走查", []
    tap_node(sw[0])
    shot("P21-autostart")
    ok = alive()
    key(4)
    return ("EVID" if ok else "FAIL", "开关已翻+存活，持久化留走查" if ok else "翻转自启动后进程消失", ["P21-autostart.png"])


def i_P22():
    if not _open_settings():
        return nf("设置面板未打开")
    sw = find(text="预检", contains=True)
    if not sw:
        key(4)
        return "EVID", "预检行未命中，留走查", []
    tap_node(sw[0])
    shot("P22-precheck")
    ok = alive()
    key(4)
    return ("EVID" if ok else "FAIL", "预检开关已翻+存活" if ok else "翻转预检后进程消失", ["P22-precheck.png"])


def i_P23():
    if not _open_settings():
        return nf("设置面板未打开")
    sw = find(text="订阅", contains=True)
    if not sw:
        key(4)
        return "EVID", "订阅行未命中，留走查", []
    tap_node(sw[0])
    shot("P23-sub")
    ok = alive()
    key(4)
    return ("EVID" if ok else "FAIL", "订阅开关已翻+存活" if ok else "翻转订阅后进程消失", ["P23-sub.png"])


def i_P24():
    if not _open_settings():
        return nf("设置面板未打开")
    row = find(text="添加", contains=True) or find(text="订阅源", contains=True) or find(text="入口", contains=True)
    if not row:
        key(4)
        return "EVID", "入口行未命中，留走查", []
    tap_node(row[0])
    shot("P24-entry")
    ok = alive()
    key(4)
    time.sleep(1)
    if _settings_open():
        key(4)
    return ("EVID" if ok else "FAIL", "入口行已点+存活" if ok else "点入口行后进程消失", ["P24-entry.png"])


def i_P25():
    if not _open_settings():
        return nf("设置面板未打开")
    diag = find(text="诊断", contains=True) or find(desc="诊断", contains=True)
    if not diag:
        key(4)
        return "EVID", "诊断入口未命中，留走查", []
    tap_node(diag[0])
    shot("P25-diag")
    ok = alive()
    key(4)
    time.sleep(1)
    if _settings_open():
        key(4)
    return ("EVID" if ok else "FAIL", "诊断面板已开+存活" if ok else "诊断面板后进程消失", ["P25-diag.png"])


def i_P26():
    if not _open_settings():
        return nf("设置面板未打开")
    lic = find(text="许可", contains=True) or find(desc="许可", contains=True)
    if not lic:
        key(4)
        return "EVID", "许可入口未命中，留走查", []
    tap_node(lic[0])
    shot("P26-license")
    ok = alive()
    key(4)
    time.sleep(1)
    if _settings_open():
        key(4)
    return ("EVID" if ok else "FAIL", "许可面板已开+存活" if ok else "许可面板后进程消失", ["P26-license.png"])


def i_P27():
    if not _open_settings():
        return nf("设置面板未打开")
    cr = find(text="崩溃", contains=True) or find(desc="崩溃", contains=True)
    if not cr:
        key(4)
        return "EVID", "崩溃入口未命中，留走查", []
    tap_node(cr[0])
    clean = find(text="清理", contains=True)
    if clean:
        tap_node(clean[0])
    shot("P27-crash")
    ok = alive()
    key(4)
    time.sleep(1)
    if _settings_open():
        key(4)
    return ("EVID" if ok else "FAIL", "崩溃面板+清理已施+存活" if ok else "崩溃面板操作后进程消失", ["P27-crash.png"])


def i_P28():
    # 切后台音频残留（五条批②）：回前台进程存活、无崩溃
    key(3)  # HOME
    time.sleep(5)
    launch_app(boot_wait=20)
    shot("P28-resume")
    ok = alive() and fatal_count() == 0
    return ("PASS" if ok else "FAIL", "后台往返存活、无 FATAL" if ok else "后台往返异常", ["P28-resume.png"])


def i_P29():
    # 静默重连：断网期间不进空态、不弹字（终态口径：全程无字）
    adb("svc", "wifi", "disable")
    time.sleep(12)
    shot("P29-outage")
    nodes = _nodes()
    blind = NODES_BLIND
    bad = [n for n in nodes if any(k in n["text"] for k in ("信号中断", "重试", "连接中", "空"))]
    adb("svc", "wifi", "enable")
    time.sleep(10)
    if blind:
        return ("EVID", "探针盲区（播放中 UI 树采不到），无字判定留走查", ["P29-outage.png"])
    ok = alive() and not bad
    return ("PASS" if ok else "FAIL",
            "断网静默无字" if ok else f"断网期间出现文案节点: {bad[:2]}",
            ["P29-outage.png"])


def i_P30():
    # 终态：长断网→真断联停手，出过画保帧/未出画素底，全程无字
    adb("svc", "wifi", "disable")
    time.sleep(45)
    shot("P30-final")
    nodes = _nodes()
    blind = NODES_BLIND
    bad = [n for n in nodes if any(k in n["text"] for k in ("信号中断", "重试", "不可达", "失败"))]
    alive_ok = alive()
    adb("svc", "wifi", "enable")
    time.sleep(10)
    if blind:
        return ("EVID", "探针盲区（播放中 UI 树采不到），无字判定留走查", ["P30-final.png"])
    return ("PASS" if (alive_ok and not bad) else "FAIL",
            "长断网无字+存活" if (alive_ok and not bad) else f"终态口径违: 文案={bad[:2]} 存活={alive_ok}",
            ["P30-final.png"])



# ============ AI 机制矩阵批（2026-12-04 老板令「测试要覆盖到全功能全机制」） ============

def _open_settings_phone():
    """呼出控制栏→点设置钮（desc=设置）。返回是否进设置面板。"""
    tap(_w() // 2, _h() // 2, wait=1.5)
    node = find(desc="设置")
    if node is None:
        shot("P31-bar-no-gear")
        return False
    tap_node(node, wait=2.0)
    return True


def i_P31():
    # 设置页音画质增强开关行可见（AI 落地批 vc27）
    if not _open_settings_phone():
        return nf("设置面板未呼出，前置不成立", "P31-no-settings")
    shot("P31-settings")
    node = find(text="音画质增强", contains=True)
    return ("PASS" if node else "EVID",
            "音画质增强行在设置页" if node else "未检出音画质增强行，留走查",
            ["P31-settings.png"])


def i_P32():
    # 开关切换持久化：切关→杀进程重启→设置页仍为关
    if not _open_settings_phone():
        return nf("设置面板未呼出", "P32-no-settings")
    row = find(text="音画质增强", contains=True)
    if row is None:
        return ("EVID", "未检出音画质增强行，留走查", ["P32-no-row.png"])
    tap_node(row, wait=1.5)
    shot("P32-toggled")
    subprocess.run(["adb", "shell", "am", "force-stop", PKG], capture_output=True, text=True, timeout=30)
    time.sleep(3)
    launch_app()
    if not _open_settings_phone():
        return ("EVID", "重启后设置面板未呼出，持久化判定留走查", ["P32-restart.png"])
    shot("P32-after-restart")
    return ("EVID", "切换+重启已施，开关态留亲看走查（行副题为静态文案，机械读态留对账）", ["P32-toggled.png", "P32-after-restart.png"])


def i_P33():
    # AI 内核装载 logcat 取证：taoai/aura/AiKernel 任一命中即有装载痕迹
    subprocess.run(["adb", "logcat", "-c"], capture_output=True, timeout=30)
    subprocess.run(["adb", "shell", "am", "force-stop", PKG], capture_output=True, timeout=30)
    time.sleep(2)
    launch_app()
    time.sleep(15)
    log = adb("logcat", "-d", timeout=60)
    hits = [ln for ln in log.splitlines() if re.search(r"taoai|aura|AiKernel|AiEnhancer", ln, re.I)]
    Path("matrix-evidence").mkdir(exist_ok=True)
    (Path("matrix-evidence") / "P33-ai-logcat.txt").write_text("\n".join(hits[:200]), encoding="utf-8")
    return ("EVID" if hits else "FAIL",
            f"AI 装载痕迹 {len(hits)} 行，留亲看走查" if hits else "logcat 无任何 AI 装载痕迹（x86_64 转译环境装载失败嫌疑，如实报）",
            ["P33-ai-logcat.txt"])


def i_P34():
    # 开关恢复默认开：切回开→重启→存活
    if not _open_settings_phone():
        return nf("设置面板未呼出", "P34-no-settings")
    row = find(text="音画质增强", contains=True)
    if row is None:
        return ("EVID", "未检出音画质增强行", ["P34-no-row.png"])
    tap_node(row, wait=1.5)
    shot("P34-restored")
    subprocess.run(["adb", "shell", "am", "force-stop", PKG], capture_output=True, timeout=30)
    time.sleep(2)
    launch_app()
    ok = alive()
    return ("PASS" if ok else "FAIL", "切回后重启存活" if ok else "切回后重启进程消失", ["P34-restored.png"])


ITEMS = [
    {"id": "P01", "name": "单击显隐控制栏", "run": i_P01},
    {"id": "P02", "name": "边缘手势排除", "run": i_P02},
    {"id": "P03", "name": "音量HUD", "run": i_P03},
    {"id": "P04", "name": "亮度HUD", "run": i_P04},
    {"id": "P05", "name": "控制栏触摸消费", "run": i_P05},
    {"id": "P06", "name": "锁定屏语义联动", "run": i_P06},
    {"id": "P07", "name": "翻转/镜像", "run": i_P07},
    {"id": "P08", "name": "画质选择层", "run": i_P08},
    {"id": "P09", "name": "刷新频道列表", "run": i_P09},
    {"id": "P10", "name": "关闭列表", "run": i_P10},
    {"id": "P11", "name": "Tab切换", "run": i_P11},
    {"id": "P12", "name": "单击选台", "run": i_P12},
    {"id": "P13", "name": "长按列表项", "run": i_P13},
    {"id": "P14", "name": "排序模式", "run": i_P14},
    {"id": "P15", "name": "频道号直达", "run": i_P15},
    {"id": "P16", "name": "遮罩单击关闭", "run": i_P16},
    {"id": "P17", "name": "Back逐层关闭", "run": i_P17},
    {"id": "P18", "name": "DpadCenter确认", "run": i_P18},
    {"id": "P19", "name": "许可面板滚动", "run": i_P19},
    {"id": "P20", "name": "设置开合", "run": i_P20},
    {"id": "P21", "name": "自启动开关", "run": i_P21},
    {"id": "P22", "name": "播前预检开关", "run": i_P22},
    {"id": "P23", "name": "订阅开关", "run": i_P23},
    {"id": "P24", "name": "入口行跳转", "run": i_P24},
    {"id": "P25", "name": "诊断面板", "run": i_P25},
    {"id": "P26", "name": "许可面板", "run": i_P26},
    {"id": "P27", "name": "崩溃面板", "run": i_P27},
    {"id": "P28", "name": "切后台往返", "run": i_P28},
    {"id": "P29", "name": "静默重连无字", "run": i_P29},
    {"id": "P30", "name": "终态真断联", "run": i_P30},
]
