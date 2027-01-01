#!/usr/bin/env bash
# 模拟器死亡取证：留 OOM/内核证据，判死因（宿主 OOM 还是 qemu 崩）
{
  echo "=== emulator postmortem $(date -u +%FT%TZ) ==="
  echo "--- free ---"; free -m
  echo "--- meminfo ---"; head -5 /proc/meminfo
  echo "--- swap ---"; swapon --show
  echo "--- qemu processes ---"; ps aux | grep -i qemu | grep -v grep
  echo "--- kernel OOM (dmesg) ---"
  (sudo dmesg 2>/dev/null || dmesg 2>/dev/null) | grep -i -E "oom|out of memory|killed process" | tail -30
  echo "--- kernel OOM (journal) ---"
  (sudo journalctl -k --no-pager 2>/dev/null || journalctl -k --no-pager 2>/dev/null) | grep -i -E "oom|killed process" | tail -30
  echo "--- emulator stderr (last 60) ---"
  for f in /home/runner/work/_temp/avd*.log /tmp/avd*.log; do
    [ -f "$f" ] && { echo "## $f"; tail -60 "$f"; }
  done
  # 作业目录的 emulator.log 才是主日志（上版 glob 落空，stderr 段全空）
  echo "--- job-dir emulator.log (last 80) ---"
  [ -f emulator.log ] && tail -80 emulator.log
} > emulator-postmortem.txt 2>&1 || true
echo "postmortem written: emulator-postmortem.txt"
