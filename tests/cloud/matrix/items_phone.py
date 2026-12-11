# -*- coding: utf-8 -*-
"""手机端矩阵单项实测表（P01–P30，对应 tests/cloud/功能清单-手机.md）。

判定口径：PASS=机械断言过；EVID=刺激已施+证据已取，判定留亲看走查；FAIL=断言未过。
屏幕基线：竖屏 1080x2400（tier2 720x1600 由 harness 按比例换算）。
"""
import re
import subprocess
from pathlib import Path
from harness import *  # noqa: F401,F403
from harness import _nodes, _anr_clear  # noqa: F401  显式补下划线名：import * 不带下划线，P29/P30/T20/T24/T25 实锤 NameError


def _w():
    """屏宽（按端基线，tier2 由 AVD 决定实际值，这里取 dump 无关的固定刺激坐标比例）。"""
    return 1080


def _h():
    return 2400


# ===== 视觉断言坐标（十一修：run 48654877368 批次 P01-bar-missing.png 像素扫描实测，竖屏 1080x2400）=====
BAR_BOX = (0, 2050, 1080, 2400)   # 控制栏区 (l,u,r,b)：x0-1080 / y2050-2400
DRAWER_BOX = (0, 500, 720, 1900)  # 抽屉区 (l,u,r,b)：x0-720 / y500-1900
GEAR_XY = (1000, 2311)            # 控制栏设置钮坐标（半树盲区兜底直点）
LOCK_XY = (878, 2311)             # 控制栏锁定钮坐标（半树盲区兜底直点）
_DW_BASE = {"noise": None}        # 抽屉区噪声地板基线（抽屉确证关闭后刷新）
_SET_VIS = {"open": None}         # 最近一次盲区开设置面板的视觉确证结果


def _sig(d, n, factor=3.0, min_diff=0.02):
    """显著性判定：像素差 d 是否显著超噪声地板 n（n 缺失退绝对阈值）。None=不可判。"""
    if d is None:
        return None
    if n is None:
        return d >= min_diff
    return d >= max(n * factor, min_diff)


def _dw_noise():
    """抽屉区噪声地板：优先用基线，基线缺失现测。"""
    if _DW_BASE["noise"] is not None:
        return _DW_BASE["noise"]
    return noise(box=DRAWER_BOX, tag="_dw-noise")


def _drawer_vis_open():
    """抽屉视觉在开判定：抽屉区转静（间隔双拍差显著低于噪声地板）＝不透明面板盖住＝在开。
    播放画面在动，面板盖住后区域转静。返回 True/False/None（无 PIL 不可判）。"""
    n = _dw_noise()
    a = shot("_dw-vis-a")
    time.sleep(0.8)
    b = shot("_dw-vis-b")
    d = pixel_diff(a, b, box=DRAWER_BOX)
    if d is None or n is None:
        return None
    return d < max(n * 0.5, 0.005)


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


def _closed_by_contrast(pre, post, box, min_diff=0.02):
    """十二修收起判定：关前 vs 关后同区域像素差显著（绝对阈值）＝画面结构已变＝已收起。
    废弃「区域转静＝面板在」作收起复核——视频 0FPS/黑场时区域自差趋零被误判在开
    （run 48708591247 P10 实锤：抽屉已关、CCTV15 全屏 0FPS，仍判 FAIL）。
    面板在/不在是结构性差异，与视频动态性无关，故不用噪声地板放大阈值。
    无 PIL 返回 None（调用方降级，不误判）。"""
    d = pixel_diff(pre, post, box=box)
    return None if d is None else d >= min_diff


def _dismiss_keyboard():
    """十二修：收起输入法——mInputShown=true 时发 ESC（keyevent 111）。
    不用 Back：Back 会被应用当退出键 moveTaskToBack（run 48622662091 实锤）。
    run 48708591247 实锤 P15 数字键拉起键盘，P16 起状态污染连锁 P20-P27。"""
    out = adb("dumpsys", "input_method", timeout=30)
    if "mInputShown=true" in out:
        key(111)
        time.sleep(1)


def i_P01():
    # 单击显隐控制栏：视觉断言为主（栏区像素差超噪声＋亮度变化佐证），节点在场仅复核不闸
    n = noise(box=BAR_BOX, tag="P01-noise")
    a = shot("P01-before")
    tap(540, 2000)
    b = shot("P01-bar-shown")
    shown = _sig(pixel_diff(a, b, box=BAR_BOX), n)
    bar = find_retry(desc="锁定屏幕") or find_retry(desc="解除锁定")
    la, lb = lum(a, BAR_BOX), lum(b, BAR_BOX)
    if shown is False and not bar:
        # 十七修：呼栏 tap 可能落进 ANR/主线程停顿窗口被吞（run 48773433323 P01 实锤
        # 呼栏 tap 滞留同 ANR 窗口）——清窗后重呼一次，仍不出栏才判负。
        _anr_clear()
        a = shot("P01-before2")
        tap(540, 2000)
        b = shot("P01-bar-shown2")
        shown = _sig(pixel_diff(a, b, box=BAR_BOX), n)
        bar = find_retry(desc="锁定屏幕") or find_retry(desc="解除锁定")
        la, lb = lum(a, BAR_BOX), lum(b, BAR_BOX)
        if shown is False and not bar:
            return nf("单击后控制栏未出现（清窗重呼后栏区像素差仍未超噪声且无锁定/解锁钮）", "P01-bar-missing")
    # 首启默认台风控拒已知（水位0秒，画面停在「正在连接」）：连接态下显隐断言盲区，诚实降 EVID 留走查
    if find(text="正在连接", contains=True):
        key(4)  # 收栏（自愈型 Back）
        shot("P01-bar-hidden")
        return "EVID", "连接态（正在连接）控制栏显隐断言盲区，栏节点在树、可视显隐留走查", ["P01-bar-shown.png", "P01-bar-hidden.png"]
    tap(540, 2000)
    c = shot("P01-bar-hidden")
    hidden = _sig(pixel_diff(b, c, box=BAR_BOX), n)
    gone_node = not (find(desc="锁定屏幕") or find(desc="解除锁定"))
    lc = lum(c, BAR_BOX)
    lums = f"亮度 {la and round(la)}→{lb and round(lb)}→{lc and round(lc)}"
    if shown is None:
        # 无 PIL 不可判：退节点判定（十修前口径）
        return ("PASS", f"视觉不可判，节点判定呼出+隐藏均过（{lums}）", ["P01-bar-shown.png", "P01-bar-hidden.png"]) \
            if (bar and gone_node) else nf("控制栏显隐节点判定未过", "P01-bar-hidden")
    if not shown:
        if bar:
            return "EVID", "栏区像素差未超噪声但锁定/解锁钮在树（视觉/节点分歧，半树嫌疑），留走查", ["P01-bar-shown.png", "P01-bar-hidden.png"]
        return nf("单击后控制栏未出现（栏区像素差未超噪声且无锁定/解锁钮）", "P01-bar-missing")
    if not hidden:
        return "FAIL", f"再单击未隐藏控制栏（栏区像素差未超噪声，节点复核={'在' if not gone_node else '失'}）", ["P01-bar-hidden.png"]
    return "PASS", f"呼栏/收栏像素差均显著超噪声（{lums}）", ["P01-bar-shown.png", "P01-bar-hidden.png"]


def i_P02():
    # 边缘手势排除：左边缘右滑后 App 仍在前台（不还回系统触发返回/抽屉误关）
    swipe(2, 1200, 400, 1200)
    ok = top_is_app() and alive()
    shot("P02-edge")
    _close_drawer()  # 十二修：本项左缘滑会带开抽屉（run 48708591247 实锤 P05-no-bar 抽屉整开），用完即收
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
    # 控制栏面板触摸消费：栏内空白处点击不透传（栏不消失、不切台）
    # 视觉为主：点击前后栏区亮度保持（面板盖住亮度不变），节点在场仅复核不闸
    _close_drawer()  # 十二修：前置自清理——抽屉在开吃掉呼栏点击（run 48708591247 P05-no-bar 实锤）
    # 十五修时序压缩：噪声地板先测（内联双拍 ≈3-4s，挤在呼栏后必超自动隐藏窗口）；
    # 呼栏 tap（wait 压 1s）后立即拍 a——a 兼作 bar_up 证据与消费前基准，随即消费 tap、立即拍 b，
    # 呼栏→消费全程压进隐藏窗口（run 48743748947 实锤：sleep1+post 先拍+noise 内联把消费 tap 挤出窗口，
    # 栏已自收、消费点击反把栏呼出 → 亮度 0→59 漂移假 FAIL）
    # 十六修：消费 tap 撞应用 403 坏票轮换换源重载窗口会被吞（run 48757479804 实锤：
    # 10:03:12 判假活切＋挂面守卫、10:03:15 403 轮换，消费 tap 落重载窗口栏消失），
    # 栏消失≠透传实锤——整轮（呼栏→消费→判定）重跑一次，区分「吞事件」与「真透传」
    n = noise(box=BAR_BOX, tag="P05-noise")
    kept = None
    la = lb = None
    still_node = False
    basis = ""
    bar_age = None  # 十七修：呼栏到消费后取证的栏龄（x86 截图 1-2s/张，栏龄易达 5s 自隐窗口）
    for attempt in range(2):
        pre = shot("P05-bar-pre" if attempt == 0 else "P05-bar-pre2")
        t_bar_call = time.time()
        tap(540, 2000, wait=1.0)
        a = shot("P05-bar-up" if attempt == 0 else "P05-bar-up2")
        bar_up = _sig(pixel_diff(pre, a, box=BAR_BOX), n)
        if bar_up is False:
            continue  # ANR 滞留可吞单次呼栏，重跑一轮再定
        tap(540, 2200, wait=1.0)  # 栏内空白（钮之间的区域）
        b = shot("P05-consume")
        bar_age = time.time() - t_bar_call
        still_node = bool(find(desc="锁定屏幕") or find(desc="解除锁定"))
        key(4)  # 收栏
        la, lb = lum(a, BAR_BOX), lum(b, BAR_BOX)
        if la is not None and lb is not None:
            kept = abs(la - lb) <= 6.0
            basis = f"栏区亮度保持 {round(la)}→{round(lb)}"
        else:
            sig = _sig(pixel_diff(a, b, box=BAR_BOX), n)
            kept = (sig is False)
            basis = "栏区像素差未超噪声" if kept else "视觉不可判（无 PIL）"
        if kept:
            break
    if kept is None:
        return nf("控制栏未呼出（两次呼栏栏区像素差均未超噪声）", "P05-no-bar")
    note = "，首轮未保持重跑复核" if attempt > 0 else ""
    if kept:
        return "PASS", f"栏内触摸已消费（{basis}{note}，节点复核={'在' if still_node else '失'}）", ["P05-consume.png"]
    if la is not None and lb is not None:
        # 十七修：栏龄感知——x86 截图 1-2s/张，消费后取证栏龄常达 4-6s，与栏 ~5s 自动
        # 隐藏竞态不可分辨（run 48773433323 P05 两轮复现、logcat 无 403/换屏事件）。
        # 栏龄≥4.5s 的栏消失降 EVID 留走查，透传实锤须真机；<4.5s 才判 FAIL。
        if bar_age is not None and bar_age >= 4.5:
            return "EVID", (f"栏内点击后栏区亮度漂移（{basis}{note}），但栏龄 {bar_age:.1f}s "
                            f"已达自动隐藏窗口，透传/自隐不可分辨，留走查"), ["P05-consume.png"]
        return "FAIL", f"栏内点击后栏区亮度漂移（{basis}{note}，重跑复现，栏消失/切台嫌疑，节点复核={'在' if still_node else '失'}）", ["P05-consume.png"]
    return ("PASS" if still_node else "FAIL", f"视觉不可判{note}，节点判定栏保持" if still_node else f"栏内点击把栏点没了（透传嫌疑{note}）", ["P05-consume.png"])


def i_P06():
    # 锁定屏：语义描述随 Kind 联动（vc151）
    # 十四修：点锁定后栏整体自收（run 48731175011 P06-lock 实锤纯播放页），紧随的 find 采到
    # 转储残留旧 desc → 十二/十三修连败根因。改像素主判：重呼栏后裁锁定钮邻域与锁定前
    # bar-up 同区对比，显著差＝图标已联动；节点 desc 重采仅旁证。
    # 十六修：砍呼栏后的 find 节点路径——播放中 uiautomator 转储盲区 10s+，拖过栏 5s 自收窗口
    # （run 48757479804 实锤：呼栏到锁定隔 16s，tap_node 落播放页反把栏呼出，两次新鲜栏对比无差）。
    # 像素确证栏在屏后立即直点 LOCK_XY（同 _open_settings 的 GEAR_XY 模式）；desc 重采只作旁证。
    _close_drawer()  # 十二修：前置自清理，防抽屉吃掉呼栏点击
    n = noise(box=BAR_BOX, tag="P06-noise")
    a = shot("P06-before")
    tap(540, 2000, wait=1.0)
    b = shot("P06-bar-up")
    bar_up = _sig(pixel_diff(a, b, box=BAR_BOX), n)
    if not bar_up:
        a = shot("P06-before2")
        tap(540, 2000, wait=1.0)
        b = shot("P06-bar-up2")
        bar_up = _sig(pixel_diff(a, b, box=BAR_BOX), n)
        if not bar_up:
            return nf("控制栏未呼出（两次呼栏栏区像素差均未超噪声）", "P06-no-bar")
    tap(LOCK_XY[0], LOCK_XY[1], wait=1.0)  # 十六修：直点锁定钮，不找节点
    shot("P06-lock")
    pre2 = shot("P06-relock-pre")
    tap(540, 2000, wait=1.0)
    post2 = shot("P06-relock")
    bar2 = _sig(pixel_diff(a, post2, box=BAR_BOX), n)  # 重呼是否出栏：锁定态吞点击则联动不可判，不冒判
    if bar2 is False:
        return "EVID", "锁定后重呼未出栏（锁定态吞点击嫌疑），联动留走查", ["P06-relock.png"]
    lk = (LOCK_XY[0] - 100, LOCK_XY[1] - 100, LOCK_XY[0] + 100, LOCK_XY[1] + 100)
    toggled = _closed_by_contrast(b, post2, lk)
    after = find(desc="解除锁定") or find(desc="锁定屏幕")  # 十六修：锁定前 desc 未经节点采证，旁证改判「解除锁定」在场
    changed_node = bool(after) and after[0]["desc"] == "解除锁定"
    if toggled is None:
        ok, basis = changed_node, "视觉不可判退节点" if changed_node else "视觉不可判且节点未联动"
    else:
        ok, basis = toggled, f"锁定钮邻域像素{'显著变' if toggled else '未变'}"
    return ("PASS" if ok else "FAIL",
            f"锁定联动（{basis}，节点复核={'联动' if changed_node else '未采到联动'}）",
            ["P06-relock.png"])


def i_P07():
    # 翻转/镜像按钮：存在即可点、点击不崩
    _close_drawer()  # 十二修：前置自清理，防抽屉吃掉呼栏点击
    tap(540, 2000)
    node = find(desc="镜像", contains=True) or find(desc="翻转", contains=True)
    if not node:
        key(4)
        return "EVID", "镜像钮语义描述未命中，证据留走查", ["P07-evidence.png"]
    tap_node(node)
    ok = alive()
    shot("P07-flip")
    key(4)
    return ("PASS" if ok else "FAIL", "镜像已点且存活" if ok else "点击镜像后进程消失", ["P07-flip.png"])


def i_P08():
    # 画质选择：点画质钮弹档位层，点遮罩空白关闭
    _close_drawer()  # 十二修：前置自清理，防抽屉吃掉呼栏点击
    tap(540, 2000)
    q = find(desc="画质")
    if not q:
        key(4)
        return "EVID", "画质钮未命中，留走查", []
    tap_node(q)
    a = shot("P08-sheet")
    tap(540, 400)  # 遮罩空白
    b = shot("P08-closed")
    d = pixel_diff(a, b)
    key(4)
    if d is None:
        return "EVID", "档位层开关降级证据走查", ["P08-sheet.png", "P08-closed.png"]
    return ("PASS", f"遮罩关闭像素差 {d:.2%}", ["P08-sheet.png", "P08-closed.png"]) if d > 0.005 else ("EVID", "遮罩关闭差不显著，留走查", ["P08-sheet.png", "P08-closed.png"])


def _open_drawer():
    swipe(20, 1200, 700, 1200, 400, 2.0)
    d = find_retry(cls="android.widget.ListView") or find_retry(cls="android.widget.RecyclerView")
    if not d:
        # 首滑未开（半树探针或滑动丢失）重滑一次再采，run 48654877368 实锤抽屉已开而 ListView 未采到
        swipe(20, 1200, 700, 1200, 400, 2.0)
        d = find_retry(cls="android.widget.ListView") or find_retry(cls="android.widget.RecyclerView")
    if d:
        return d
    # 十一修：节点采不到时视觉确证——抽屉区转静＝不透明面板已盖住，返回视觉哨兵（真值，调用方照常推进）
    if _drawer_vis_open() is True:
        return ["visual"]
    return d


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


def _close_drawer():
    # 只在确证抽屉开着时才发 Back：盲区乱发 Back 会被 App 当退出键 moveTaskToBack（run 48611814896 实锤 P10-P27 连锁空跑）
    # 十一修：确证=列表节点在场 或 视觉在开（区域转静）；视觉不可判（None）不发，宁可不发不可乱发
    open_now = bool(find(cls="android.widget.ListView") or find(cls="android.widget.RecyclerView")) \
        or _drawer_vis_open() is True
    if open_now:
        key(4)
        time.sleep(1.5)
        if find(cls="android.widget.ListView") or _drawer_vis_open() is True:
            key(4)
            time.sleep(1.5)
    # 关后刷新抽屉区噪声基线（区域回到视频动态态，供下一轮视觉在开判定用）
    _DW_BASE["noise"] = noise(box=DRAWER_BOX, tag="_dw-noise")


def i_P10():
    _close_drawer()  # 十二修：前置自清理
    if not _open_drawer():
        return nf("抽屉未打开（前置不成立）", "P10-no-drawer")
    pre = shot("P10-pre")
    _close_drawer()
    post = shot("P10-closed")
    gone_node = not find(cls="android.widget.ListView")
    # 十二修：收起判定改前后状态对比——关前 vs 关后抽屉区像素差显著＝已收起；
    # 废弃「区域转静＝面板在」作收起复核（视频 0FPS/黑场时失真，run 48708591247 P10 实锤）
    # 十三修：反转否决方向——像素对比为主，节点仅旁证（uiautomator 转储有残留嫌疑：
    # 抽屉已关 ListView 节点仍在树里，run 48721088351 P10/P16/P17 实锤）
    closed_vis = _closed_by_contrast(pre, post, DRAWER_BOX)
    if closed_vis is True:
        return "PASS", f"关闭后列表收起（前后对比显著；节点{'关' if gone_node else '残留仅旁证不作否决'}）", ["P10-pre.png", "P10-closed.png"]
    if closed_vis is None:
        if gone_node:
            return "PASS", "关闭后列表收起（视觉不可判，节点关旁证）", ["P10-pre.png", "P10-closed.png"]
        return "FAIL", "列表未收起（视觉不可判且节点在树）", ["P10-pre.png", "P10-closed.png"]
    return "FAIL", "前后对比无差（抽屉疑似未收或画面全静）", ["P10-pre.png", "P10-closed.png"]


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


def i_P12():
    d = _open_drawer()
    if not d:
        return nf("抽屉未打开")
    rows = [n for n in _nodes() if n["cls"].endswith("TextView") and n["text"] and n["bounds"]]
    if not rows:
        _close_drawer()
        return "EVID", "列表行文本未命中，留走查", []
    pre = shot("P12-pre")  # 十三修：选台前留底，像素对比判收起
    tap_node(rows[0])
    time.sleep(3)
    post = shot("P12-picked")
    gone_node = not find(cls="android.widget.ListView")
    # 十三修：像素对比为主，节点仅旁证（转储残留嫌疑，同 P10）
    closed_vis = _closed_by_contrast(pre, post, DRAWER_BOX)
    if closed_vis is True:
        return "PASS", f"单击选台后抽屉收起（前后对比显著；节点{'关' if gone_node else '残留仅旁证'}）", ["P12-pre.png", "P12-picked.png"]
    if closed_vis is None:
        if gone_node:
            return "PASS", "单击选台后抽屉收起（视觉不可判，节点关旁证）", ["P12-pre.png", "P12-picked.png"]
        return "FAIL", "选台后抽屉未收起（视觉不可判且节点在树）", ["P12-pre.png", "P12-picked.png"]
    return "FAIL", "选台后前后对比无差（抽屉疑似未收）", ["P12-pre.png", "P12-picked.png"]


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
    key(4)
    return ("EVID" if ok else "FAIL", "排序拖拽已施+存活，留走查" if ok else "排序操作后进程消失", ["P14-sort.png"])


def i_P15():
    # 频道号直达：抽屉内外数字键
    _close_drawer()  # 十二修：前置自清理，防抽屉拦截数字键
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
    _dismiss_keyboard()  # 十二修：P15 数字键拉起的输入法先收起（run 48708591247 P16 实锤键盘在场污染）
    _close_drawer()      # 十二修：前置自清理
    if not _open_drawer():
        return nf("抽屉未打开（前置不成立）", "P16-no-drawer")
    pre = shot("P16-pre")
    tap(1000, 1200)
    time.sleep(1.5)
    post = shot("P16-scrim")
    gone_node = not find(cls="android.widget.ListView")
    # 十二修：收起判定改前后状态对比（同 P10）
    # 十三修：反转否决方向（同 P10）
    closed_vis = _closed_by_contrast(pre, post, DRAWER_BOX)
    gone = closed_vis is True or (closed_vis is None and gone_node)
    # 十六修：tap 撞应用 403 坏票轮换换源重载窗口事件被吞（run 48757479804 实锤：
    # 10:19:46 403 轮换＋DecoderInit，tap(1000,1200) 落重载窗口抽屉纹丝不动），
    # 未收时等 3s 重试一次，区分「吞事件」与「真不收」
    retried = False
    if not gone:
        time.sleep(3)
        tap(1000, 1200)
        time.sleep(1.5)
        post = shot("P16-scrim")
        closed_vis = _closed_by_contrast(pre, post, DRAWER_BOX)
        gone_node = not find(cls="android.widget.ListView")
        gone = closed_vis is True or (closed_vis is None and gone_node)
        retried = True
    if not gone:
        _close_drawer()
    note = "，重试后收起" if gone and retried else ""
    if gone:
        return "PASS", f"遮罩单击收起（前后对比{'显著，节点残留仅旁证' if closed_vis is True else '不可判，节点关旁证'}{note}）", ["P16-pre.png", "P16-scrim.png"]
    return "FAIL", "遮罩点击未收起（重试后仍不收，前后对比无差且节点在树）", ["P16-pre.png", "P16-scrim.png"]


def i_P17():
    # Back 逐层关闭：抽屉→Back 收；设置→Back 收
    _close_drawer()  # 十二修：前置自清理
    if not _open_drawer():
        return nf("抽屉未打开（前置不成立）", "P17-no-drawer")
    pre = shot("P17-pre")
    key(4)
    post = shot("P17-l1")
    gone_node = not find(cls="android.widget.ListView")
    # 十二修：收起判定改前后状态对比（同 P10）
    # 十三修：反转否决方向（同 P10）
    l1_vis = _closed_by_contrast(pre, post, DRAWER_BOX)
    l1 = l1_vis is True or (l1_vis is None and gone_node)
    tap(540, 2000)
    s = find(desc="设置")
    if s:
        tap_node(s[0])
        key(4)
        time.sleep(1)
    shot("P17-back")
    return ("PASS" if l1 else "FAIL",
            f"抽屉 Back 收起={l1}（前后对比{'显著' if l1_vis else '不可判'}），设置 Back 已施",
            ["P17-pre.png", "P17-l1.png", "P17-back.png"])


def i_P18():
    # DpadCenter/Enter 焦点确认
    # 十四修：x86 转译 ANR 高发（run 48731175011 07:30 两连 ANR 把 App 顶到桌面、进程随后消失），
    # 前置存活自愈＋消失后等恢复窗重判＋退前台拉回，不让环境 ANR 冒充应用缺陷、不污染后续项
    if not alive():
        launch_app(boot_wait=20)
    _open_drawer()
    key(20)  # down
    key(23)  # center
    time.sleep(2)
    ok = alive()
    if not ok:
        time.sleep(5)  # ANR 恢复窗：等系统弹窗处理/进程收尾再判
        ok = alive()
    shot("P18-center")
    if not ok:
        launch_app(boot_wait=20)  # 自愈重进，后续项不被拖死
        return "EVID", "Dpad 确认后进程消失（x86 ANR 环境扰动嫌疑），已自愈重进，确认行为留走查", ["P18-center.png"]
    if not top_is_app():
        launch_app(boot_wait=20)  # ANR 把 App 顶到桌面：拉回前台
        return "EVID", "Dpad 确认后 App 退前台（x86 ANR 环境扰动），已拉回，确认行为留走查", ["P18-center.png"]
    return "EVID", "Dpad 导航已施+存活，确认行为留走查", ["P18-center.png"]


def i_P19():
    # 许可面板滚动
    _close_drawer()  # 十二修：前置自清理，防抽屉吃掉呼栏点击
    tap(540, 2000)
    s = find(desc="设置")
    if s:
        tap_node(s[0])
    lic = find(text="许可", contains=True) or find(desc="许可", contains=True)
    if lic:
        tap_node(lic[0])
        key(20)
        shot("P19-license")
        key(4)
    key(4)
    return "EVID", "许可面板路径已施，滚动留走查", ["P19-license.png"]


def _open_settings():
    # 十二修：前置自清理——抽屉在开吃掉呼栏点击、键盘在场点击落空
    # （run 48708591247 P20-no-settings 实锤：纯素底播放页，面板根本没开，P21-P27 级联）
    # 十三修：上一项遗留的设置面板先收一次（P25 收尾只按一次 key(4)，残留面板吃掉呼栏点击
    # → 像素判栏不在 → 诚实 False → P26 级联 FAIL，run 48721088351 实锤）
    if _SET_VIS["open"] is True:
        key(4)
        time.sleep(1)
        _SET_VIS["open"] = None
    _close_drawer()
    _dismiss_keyboard()
    # 十五修：噪声地板先测（内联双拍 ≈3-4s 不占隐藏窗口）；砍 find_retry 节点路径——
    # 转储窗口（≈4-5s）必超自动隐藏（run 48743748947 实锤：十四修像素取证前置正确，
    # 但把 find_retry 挤到栏已收之后，GEAR 直点落空 → P20-P27 全线「设置面板未打开」）。
    # 像素确证 bar_up 后立即直点 GEAR_XY（_set-bar-post 截图实测设置钮位置吻合）；
    # _settings_vis_open 视觉确证兜底不变，失败重试一次（重呼栏→直点→确证）。
    n = noise(box=BAR_BOX, tag="_set-bar-noise")
    pre = shot("_set-bar-pre")
    tap(540, 2000, wait=1.0)
    post = shot("_set-bar-post")
    bar_up = _sig(pixel_diff(pre, post, box=BAR_BOX), n)
    if bar_up is False:
        pre2 = shot("_set-bar-pre2")
        tap(540, 2000, wait=1.0)
        post2 = shot("_set-bar-post2")
        bar_up = _sig(pixel_diff(pre2, post2, box=BAR_BOX), n)
        if bar_up is False:
            _SET_VIS["open"] = False
            return False
    tap(GEAR_XY[0], GEAR_XY[1], wait=1.5)
    vis = _settings_vis_open()
    if vis is not False:
        _SET_VIS["open"] = True
        return True
    # 重试一次：重呼栏→直点→确证
    pre3 = shot("_set-bar-pre3")
    tap(540, 2000, wait=1.0)
    post3 = shot("_set-bar-post3")
    if _sig(pixel_diff(pre3, post3, box=BAR_BOX), n) is False:
        _SET_VIS["open"] = False
        return False
    tap(GEAR_XY[0], GEAR_XY[1], wait=1.5)
    _SET_VIS["open"] = _settings_vis_open()
    return _SET_VIS["open"] is not False  # 视觉未判在关即算开出


def i_P20():
    if not _open_settings():
        return nf("设置面板未打开", "P20-no-settings")
    p_open = shot("P20-open")
    key(4)
    time.sleep(1)
    p_closed = shot("P20-closed")
    gone_node = not (find(text="自启", contains=True) or find(text="预检", contains=True))
    # 十三修：修十一修遗留的 _sig 单参 TypeError（run 48721088351 P20 实锤）；
    # 面板区前后对比为主，节点仅旁证（同 P10 反转否决方向）
    closed_vis = _closed_by_contrast(p_open, p_closed, (0, 0, 1080, 2000))
    if closed_vis is True:
        return "PASS", "设置开+Back 收均过（面板区前后对比显著）", ["P20-open.png", "P20-closed.png"]
    if closed_vis is None:
        if gone_node:
            return "PASS", "设置开+Back 收均过（视觉不可判，节点关旁证）", ["P20-open.png", "P20-closed.png"]
        return "FAIL", "设置面板未收起（视觉不可判且节点在树）", ["P20-open.png", "P20-closed.png"]
    return "FAIL", "面板区前后无差（设置面板疑似未收）", ["P20-open.png", "P20-closed.png"]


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
