#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Win 端矩阵驱动（pywinauto UIA）：自起 app→逐项刺激→取证→断言→对账表落行。

用法: python3 run_matrix.py <TaoLive.Win.exe 路径> win
产出: 对账表-win.md、win-matrix-results.json、matrix-evidence-win/
退出码: 0=无 FAIL（EVID 允许），1=存在 FAIL
"""
import json
import os
import subprocess
import sys
import time
from pathlib import Path

# 云端控制台 cp1252 打中文直接崩溃吞整轮结果——入口强制 UTF-8（2026-12-04 对账单第 2 步）
try:
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    sys.stderr.reconfigure(encoding="utf-8", errors="replace")
except Exception:
    pass

from PIL import ImageGrab

EXE = sys.argv[1] if len(sys.argv) > 1 else ""
OUT = Path("matrix-evidence-win")
OUT.mkdir(exist_ok=True)

_app = None
_win = None


def _find_window(timeout=5):
    from pywinauto import Desktop
    try:
        w = Desktop(backend="uia").window(title="TaoLive")
        w.wait("exists visible", timeout=timeout)
        return w
    except Exception:
        return None


def ensure_app(timeout=60):
    """自起 app（矩阵作业无 launch 步）：已在跑则直连，否则拉起并等窗口。"""
    global _app, _win
    if _win is not None:
        try:
            if _win.exists():
                return _win
        except Exception:
            pass
    w = _find_window(2)
    if w is None:
        if not EXE or not os.path.exists(EXE):
            raise RuntimeError(f"EXE 不存在: {EXE}")
        subprocess.Popen([EXE, "--autoplay", "1"], cwd=os.path.dirname(EXE) or ".",
                         stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        w = _find_window(timeout)
        if w is None:
            raise RuntimeError("拉起后未见到 TaoLive 窗口")
    from pywinauto.application import Application
    _app = Application(backend="uia").connect(title="TaoLive", timeout=10)
    _win = _app.window(title="TaoLive")
    _win.set_focus()
    return _win


def win():
    return ensure_app()


def alive():
    try:
        return _win is not None and _win.exists()
    except Exception:
        return False


def shot(name):
    try:
        ImageGrab.grab().save(OUT / f"{name}.png")
        return f"matrix-evidence-win/{name}.png"
    except Exception as e:
        print(f"shot {name} 失败: {e}")
        return None


def by_id(aid, ctype=None):
    w = win()
    kw = {"auto_id": aid}
    if ctype:
        kw["ControlType"] = ctype
    try:
        c = w.child_window(**kw)
        if c.exists(timeout=2):
            return c
    except Exception:
        pass
    for c in w.descendants():
        try:
            if c.element_info.automation_id == aid:
                return c
        except Exception:
            pass
    return None


def text_of(aid):
    c = by_id(aid)
    if c is None:
        return None
    try:
        return c.window_text()
    except Exception:
        return None


def click(aid, wait=1.5):
    c = by_id(aid)
    if c is None:
        return False
    try:
        c.click_input()
    except Exception:
        try:
            c.invoke()
        except Exception:
            return False
    time.sleep(wait)
    return True


def keys(s, wait=1.0):
    try:
        w = win()
        w.set_focus()
        w.type_keys(s)
        time.sleep(wait)
        return True
    except Exception:
        return False


def list_items(list_id=None):
    """取列表项：优先按 auto_id 定位列表，否则扫全部 List 控件。"""
    w = win()
    lists = []
    if list_id:
        c = by_id(list_id)
        if c is not None:
            lists.append(c)
    if not lists:
        try:
            lists = w.descendants(control_type="List")
        except Exception:
            lists = []
    items = []
    for c in lists:
        try:
            items += c.children(control_type="ListItem")
        except Exception:
            pass
    return items


def center_diff(a, b, box=(400, 300), thr=30):
    """中央区域像素差（出画量化），口径同 smoke-launch CenterDiff。"""
    from PIL import Image
    ia = Image.open(OUT / f"{a}.png")
    ib = Image.open(OUT / f"{b}.png")
    w, h = ia.size
    x0, y0 = (w - box[0]) // 2, (h - box[1]) // 2
    pa = ia.load()
    pb = ib.load()
    diff = 0
    for y in range(y0, y0 + box[1], 3):
        for x in range(x0, x0 + box[0], 3):
            ra = pa[x, y]
            rb = pb[x, y]
            d = abs(ra[0] - rb[0]) + abs(ra[1] - rb[1]) + abs(ra[2] - rb[2])
            if d > thr:
                diff += 1
    return diff


def run_items(items):
    fails = 0
    rows = []
    for it in items:
        iid = it["id"]
        name = it.get("name", iid)
        fn = it["fn"]
        t0 = time.time()
        try:
            status, note, ev = fn()
        except Exception as e:
            status, note, ev = "FAIL", f"异常: {type(e).__name__}: {e}", []
        dt = time.time() - t0
        if status == "FAIL":
            fails += 1
        ev = [e for e in ev if e]
        rows.append({"id": iid, "name": name, "status": status, "note": note,
                     "evidence": ev, "seconds": round(dt, 1)})
        print(f"[{status}] {iid} {name} — {note} ({dt:.1f}s)")
    lines = ["# TaoLive Win 端全功能矩阵对账表", "",
             f"运行时间: {time.strftime('%Y-%m-%d %H:%M:%S')}  EXE: `{EXE}`", "",
             "判定口径：PASS=机械断言过；EVID=刺激已施+证据已取，判定留亲看走查；FAIL=断言未过。", "",
             "| 项 | 名称 | 判定 | 说明 | 耗时 | 证据 |",
             "| --- | --- | --- | --- | --- | --- |"]
    for r in rows:
        ev = "、".join(f"`{e}`" for e in r["evidence"]) if r["evidence"] else "—"
        lines.append(f"| {r['id']} | {r['name']} | {r['status']} | {r['note']} | {r['seconds']}s | {ev} |")
    npass = sum(1 for r in rows if r["status"] == "PASS")
    nevid = sum(1 for r in rows if r["status"] == "EVID")
    lines += ["", f"**汇总：{npass} PASS / {nevid} EVID / {fails} FAIL（共 {len(rows)} 项）**", ""]
    Path("对账表-win.md").write_text("\n".join(lines), encoding="utf-8")
    Path("win-matrix-results.json").write_text(
        json.dumps({"exe": EXE, "time": time.strftime("%Y-%m-%d %H:%M:%S"),
                    "summary": {"pass": npass, "evid": nevid, "fail": fails},
                    "items": rows}, ensure_ascii=False, indent=2),
        encoding="utf-8")
    return fails
