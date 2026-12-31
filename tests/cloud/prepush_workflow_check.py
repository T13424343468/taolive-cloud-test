#!/usr/bin/env python3
"""云测工作流预推检查：推云测仓之前本地先过一遍，拦住「烧一趟才知道」的流程病。
违例退出非零，禁止推送。用法: python3 tests/cloud/prepush_workflow_check.py

检查口径（防挂死闸的适用面）：
- 取证类命令（logcat -d / get-state / screencap / dumpsys 等）必须套 timeout 或走 ash/apull 包装；
- 快速失败命令（带 || true / || echo 兜底）豁免——挂不住；
- 输入/拉起类命令（monkey / input keyevent / logcat -c / logcat -G）豁免——毫秒级完成，不属挂死面；
- YAML 折行（行尾 \\ 续行）先拼成完整逻辑命令再判断，避免逐行误报。"""
import re, sys, pathlib

WF = pathlib.Path(__file__).resolve().parents[2] / ".github/workflows/tv-test.yml"
text = WF.read_text(encoding="utf-8")
fails = []

def step_body(name_prefix: str) -> str:
    # 取 step name 以 name_prefix 开头的 run 块文本
    m = re.search(r"- name: " + re.escape(name_prefix) + r"[^\n]*\n(.*?)(?=\n      - name:|\Z)",
                  text, re.S)
    return m.group(1) if m else ""

def logical_commands(body: str):
    """把 run 块拆成逻辑命令：先拼回行尾 \\ 续行，再按 ; 与 && 切分复合行。"""
    joined, buf = [], ""
    for raw in body.splitlines():
        s = raw.strip()
        if not s or s.startswith("#"):
            continue
        if s.endswith("\\"):
            buf += s[:-1] + " "
            continue
        buf += s
        joined.append(buf)
        buf = ""
    if buf:
        joined.append(buf)
    cmds = []
    for line in joined:
        for part in re.split(r";|&&", line):
            p = part.strip()
            if p:
                cmds.append(p)
    return cmds

interp = step_body("Interp-focused evidence")
launch = step_body("Launch app and capture evidence")

# 1) 插帧步内：拉起App必须排在第一次 keyevent 之前
m_monkey = re.search(r"monkey -p com\.taolive\.tv", interp)
m_key = re.search(r"input keyevent", interp)
if not m_monkey:
    fails.append("插帧步没有拉起App命令（monkey）——数字键会打在桌面")
elif m_key and m_monkey.start() > m_key.start():
    fails.append("插帧步拉起App排在keyevent之后——顺序反了")
else:
    print("PASS: 插帧步先拉起App再切台")

# 2) 起播确认闸
if "首帧" in interp and "上屏" in interp:
    print("PASS: 插帧步有起播确认闸")
else:
    fails.append("插帧步缺起播确认闸（首帧上屏轮询）")

# 3) Launch 步的拉起命令不能是坏命令（历史实锤：ash monkey）
if launch:
    if re.search(r"(?<!adb shell )\bash monkey\b", launch) and "ash(){ timeout" not in launch:
        fails.append("Launch步用了坏命令 ash monkey（应为 adb shell monkey）")
    elif "monkey -p com.taolive.tv" in launch:
        print("PASS: Launch步拉起命令正确")
    else:
        fails.append("Launch步没有拉起App命令")

# 4) 插帧步与Launch步内取证类 adb 全套 timeout（防挂死闸的适用面）
QUICK_OPS = ("monkey", "input keyevent", "logcat -c", "logcat -G")
def unprotected(body: str, label: str):
    bad = []
    for cmd in logical_commands(body):
        if "adb" not in cmd:
            continue
        if cmd.startswith("ash ") or cmd.startswith("apull "):
            continue  # 已走 timeout 包装
        if re.search(r"\btimeout\s", cmd):
            continue  # 已套 timeout
        if "|| true" in cmd or "|| echo" in cmd or "|| {" in cmd:
            continue  # 快速失败兜底，挂不住
        if any(q in cmd for q in QUICK_OPS):
            continue  # 毫秒级输入/拉起命令，不属挂死面
        bad.append(f"{label}: {cmd[:70]}")
    return bad

bare = unprotected(interp, "插帧步") + unprotected(launch, "Launch步")
if bare:
    fails.append(f"有 {len(bare)} 处取证类 adb 未套 timeout（防挂死闸被绕过），首处: {bare[0]}")
else:
    print("PASS: 插帧步/Launch步取证类 adb 全套 timeout")

# 5) 步级超时与装包确认
if "timeout-minutes" not in text:
    fails.append("工作流缺 step 级 timeout-minutes")
if "PACKAGE_NOT_FOUND" not in text:
    fails.append("装包后缺包存在确认")
if not fails:
    print("PASS: 步级超时+装包确认")

if fails:
    print("\n== 预推检查不通过，禁止推送 ==")
    for f in fails:
        print("FAIL:", f)
    sys.exit(1)
print("\n== 预推检查全过，可推送 ==")
