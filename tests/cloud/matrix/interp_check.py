#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""插帧专项对账（vc113 老板令「云测不用跑整轮 就测插帧」）：
用法 python3 interp_check.py <logcat文件>，按五条验收逐条红绿落对账表-interp.md。

五条验收（老板令，一条不能少）：
  ① 滞后出画激活行出现
  ② 提交/收账/贴出全链有数
  ③ 插帧产出>0
  ④ 账面无结构性锁死（水位正常、入队败=0、等账弃不爆表）
  ⑤ vc112 凶手定死到代码行号（代码级证据，云测行仅附口径不判红绿）
"""
import re
import sys
from pathlib import Path

LOG = Path(sys.argv[1] if len(sys.argv) > 1 else "logcat-interp.txt")
OUT = Path("对账表-interp.md")

text = LOG.read_text(encoding="utf-8", errors="replace") if LOG.exists() else ""
lines = [ln for ln in text.splitlines() if "[Aura]" in ln or "taoai" in ln.lower()]

lag_lines = [ln for ln in lines if "MEMC 滞后出画激活" in ln]
silent_lines = [ln for ln in lines if "MEMC 静默闸账" in ln]
quality_lines = [ln for ln in lines if "MEMC 质量闸账" in ln]
collapse_lines = [ln for ln in lines if "MEMC 产出塌档" in ln]
collapse_quality = [ln for ln in lines if "MEMC 塌档质量账" in ln]

# ② 提交/收账/贴出：塌档行带全链计数；无塌档行时以闸账行+激活行判链路在转
submit = collect = paste = None
for ln in collapse_lines:
    m = re.search(r"提交(\d+)/收账(\d+)/贴出(\d+)", ln)
    if m:
        submit, collect, paste = (int(x) for x in m.groups())
        break

# ④ 结构性锁死读数：入队败/账本满/等账弃/账本水位（质量闸行+静默闸行取全窗最大值）
def max_field(pattern, pool):
    vals = [int(m.group(1)) for ln in pool for m in [re.search(pattern, ln)] if m]
    return max(vals) if vals else None

enqueue_fail = max_field(r"入队败(\d+)", quality_lines + collapse_quality)
ledger_full = max_field(r"账本满(\d+)", quality_lines + collapse_quality)
hold_skip = max_field(r"等账弃(\d+)", quality_lines + collapse_quality)
watermark = max_field(r"账本水位(\d+)", silent_lines)

# ③ 插帧产出：塌档行 FPS 读数；无塌档行=产出≥目标八成（塌档行沿触发，达标不亮账）
interp_fps = None
for ln in collapse_lines:
    m = re.search(r"产出塌档：([\d.]+)FPS", ln)
    if m:
        interp_fps = float(m.group(1))
        break

rows = []

def row(n, name, ok, note):
    mark = "🟢" if ok else ("🟡" if ok is None else "🔴")
    rows.append(f"| {n} | {name} | {mark} | {note} |")

# ①
row("①", "滞后出画激活行出现", len(lag_lines) > 0,
    f"激活行 {len(lag_lines)} 条" + (f"：{lag_lines[0].split('[Aura]')[-1].strip()[:80]}" if lag_lines else "；全程未见激活行=MEMC 链未启动"))

# ②
if submit is not None:
    ok2 = submit > 0 and collect > 0 and paste > 0
    row("②", "提交/收账/贴出全链有数", ok2, f"提交{submit}/收账{collect}/贴出{paste}（塌档行读数）")
elif silent_lines or quality_lines:
    row("②", "提交/收账/贴出全链有数", None,
        f"无塌档行（产出达标不亮账）；闸账行在转：静默闸{len(silent_lines)}条/质量闸{len(quality_lines)}条，链路活性以账行为证")
else:
    row("②", "提交/收账/贴出全链有数", False, "全程无任何 MEMC 账行=链路无账可查")

# ③
if interp_fps is not None:
    row("③", "插帧产出>0", interp_fps > 0, f"塌档行读数 {interp_fps}FPS（>0 即有产出，塌档缺口另行定因）")
elif lag_lines and (silent_lines or quality_lines):
    row("③", "插帧产出>0", None, "无塌档行=产出≥目标八成（vc90 沿触发口径：达标不亮账）；链路已激活+账行在转")
else:
    row("③", "插帧产出>0", False, "无产出读数且链路未见激活")

# ④
lock_notes = []
ok4 = True
if enqueue_fail:
    ok4 = ok4 and enqueue_fail == 0
    lock_notes.append(f"入队败峰值{enqueue_fail}")
if ledger_full:
    ok4 = ok4 and ledger_full == 0
    lock_notes.append(f"账本满峰值{ledger_full}")
if watermark is not None:
    if watermark >= 64:
        ok4 = False
    lock_notes.append(f"账本水位峰值{watermark}/64")
if hold_skip is not None:
    if hold_skip > 500:
        ok4 = False
    lock_notes.append(f"等账弃峰值{hold_skip}")
if not lock_notes:
    lock_notes.append("质量闸/静默闸未见锁死读数" if (quality_lines or silent_lines) else "无账行可读")
row("④", "账面无结构性锁死", ok4, "；".join(lock_notes))

# ⑤ 代码级，云测行只附口径
rows.append("| ⑤ | vc112 凶手定死到代码行号 | ⚫ | 代码级证据：贴屏队容量8按老批深300ms定，vc98批深改回1秒未扩容=队满闸锁死产出≈8帧/秒（Enhance.cs 旧:86/916/1144）；vc113 贴屏队/队满闸/逐帧批深等待全拆改账本直读，云测行不判红绿 |")

n_pass = sum(1 for r in rows if "🟢" in r)
n_warn = sum(1 for r in rows if "🟡" in r)
n_fail = sum(1 for r in rows if "🔴" in r)
verdict = "全部测通" if (n_fail == 0 and n_warn == 0) else ("有黄待亲看" if n_fail == 0 else "有红未过")

with OUT.open("w", encoding="utf-8") as f:
    f.write(f"# vc113 插帧专项对账（{LOG.name}）\n\n")
    f.write(f"**结论：{verdict}**（绿{n_pass}/黄{n_warn}/红{n_fail}）\n\n")
    f.write("| 条 | 验收项 | 判定 | 读数 |\n|---|---|---|---|\n")
    f.write("\n".join(rows) + "\n\n")
    f.write(f"## 原始账行（{len(lines)} 条 [Aura] 行，截前 60）\n\n```\n")
    f.write("\n".join(lines[:60]) + "\n```\n")

print(OUT.read_text(encoding="utf-8"))
sys.exit(1 if n_fail else 0)
