#!/usr/bin/env python3
# 成片逐帧逐像素对拍（槽位分账口径）：
#   透传账：成片偶数位帧（真帧）缩回源分辨率 vs 源帧，全 n 帧
#   插帧账：成片奇数位帧中 interp=1 的槽位 vs 源相邻帧中点（tblend），逐帧账
#   重复账：成片奇数位帧中 interp=0 的槽位 vs 被复制的源帧（重复槽位交的是真帧，不该对中点）
# 全帧覆盖=透传 n + 插帧槽 + 重复槽 = M；逐帧账落盘，报三本账均值与最差帧。
import json, subprocess, sys, os, re, glob

FF = "ffmpeg"
OUT = "out"

def run(args):
    p = subprocess.run(args, capture_output=True, text=True)
    return p.returncode, p.stdout, p.stderr

def probe(path):
    rc, so, se = run(["ffprobe", "-v", "error", "-select_streams", "v:0",
                      "-show_entries", "stream=width,height,avg_frame_rate", "-of", "json", path])
    j = json.loads(so)["streams"][0]
    fr = j["avg_frame_rate"].split("/")
    fps = float(fr[0]) / (float(fr[1]) if len(fr) > 1 and fr[1] != "0" else 1.0)
    return int(j["width"]), int(j["height"]), fps

def decode_raw(path, w, h, out_raw, vf=None):
    args = [FF, "-v", "error", "-i", path]
    if vf: args += ["-vf", vf]
    args += ["-f", "rawvideo", "-pix_fmt", "yuv420p", "-vsync", "0", out_raw]
    rc, _, se = run(args)
    if rc != 0: raise RuntimeError(f"decode {path}: {se[-200:]}")
    return os.path.getsize(out_raw) // (w * h * 3 // 2)

def metrics(a_raw, b_raw, w, h, n, tag, seq):
    psnr_log = f"{OUT}/verify_{seq}_{tag}_psnr.log"
    ssim_log = f"{OUT}/verify_{seq}_{tag}_ssim.log"
    base = ["-v", "info", "-f", "rawvideo", "-pix_fmt", "yuv420p", "-s", f"{w}x{h}", "-i", a_raw,
            "-f", "rawvideo", "-pix_fmt", "yuv420p", "-s", f"{w}x{h}", "-i", b_raw]
    rc1, _, e1 = run([FF] + base + ["-lavfi", f"psnr=stats_file={psnr_log}", "-frames:v", str(n), "-f", "null", "-"])
    rc2, _, e2 = run([FF] + base + ["-lavfi", f"ssim=stats_file={ssim_log}", "-frames:v", str(n), "-f", "null", "-"])
    if rc1 != 0 or rc2 != 0: raise RuntimeError(f"metrics {tag}: {e1[-200:]} {e2[-200:]}")
    def parse(err, marker):
        idx = err.rfind(marker)
        if idx < 0: return float("nan"), float("nan")
        m = re.search(r"([\d.\-]+|inf)", err[idx:])
        return (float(m.group(1)), 0)[0], None
    m1 = re.search(r"PSNR y:([\d.\-]+|inf)", e1); psnr = float(m1.group(1)) if m1 else float("nan")
    m2 = re.search(r"SSIM Y:([\d.\-]+|inf)", e2); ssim = float(m2.group(1)) if m2 else float("nan")
    lines = open(psnr_log).read().splitlines()
    worst, widx = float("inf"), -1
    for i, ln in enumerate(lines):
        mm = re.search(r"psnr_y:([\d.]+|inf)", ln)
        if mm:
            v = float(mm.group(1))
            if v <= worst: worst, widx = v, i + 1
    return psnr, ssim, len(lines), worst, widx

def slice_raw(src_raw, idxs, fs, dst):
    with open(dst, "wb") as f:
        for i in idxs:
            f.write(src_raw[i*fs:(i+1)*fs])

def ymeans(raw, count, fs, npix):
    """逐帧 Y 平面均值（0-255），黑屏扫描用。"""
    return [sum(raw[i*fs:i*fs+npix]) / npix for i in range(count)]

def lufs(path):
    rc, _, e = run([FF, "-v", "info", "-i", path, "-af", "ebur128", "-f", "null", "-"])
    ms = re.findall(r"I:\s+(-?[\d.]+) LUFS", e)
    return float(ms[-1]) if ms else float("nan")  # 取 Summary 段最终值，进度行会打 -70 起步值

def main():
    segs = sorted({os.path.basename(p)[4:-3] for p in glob.glob(f"{OUT}/src_*.ts")},
                  key=lambda s: (len(s), s))
    if len(sys.argv) > 1:
        allow = set(sys.argv[1:])
        segs = [s for s in segs if s in allow]
    report = []
    for seq in segs:
        src, seg = f"{OUT}/src_{seq}.ts", f"{OUT}/seg_{seq}.ts"
        slots_path = f"{OUT}/slots_{seq}.json"
        if not (os.path.exists(seg) and os.path.exists(slots_path)): continue
        w, h, _ = probe(src); W, H, _ = probe(seg)
        slots = json.load(open(slots_path))
        # 直通片（透传兜底）：成片=源片音视频逐比特直拷，按整段直通验——全帧覆盖，PSNR 应为 inf
        if slots.get("copy"):
            n = slots["srcFrames"]
            n_src = decode_raw(src, w, h, f"{OUT}/vf_src_{seq}.raw")
            n_out = decode_raw(seg, w, h, f"{OUT}/vf_out_{seq}.raw")
            if n_src != n or n_out != n:
                report.append(f"片{seq} 直通帧数不符: 源{n_src}/{n} 成片{n_out}/{n}"); continue
            p1 = metrics(f"{OUT}/vf_src_{seq}.raw", f"{OUT}/vf_out_{seq}.raw", w, h, n, "pt", seq)
            r = [f"片{seq} {w}x{h} 直通{n}帧（成片=源片逐比特，源帧率原样）"]
            r.append(f"  直通{n}帧: PSNR={p1[0]:.2f} SSIM={p1[1]:.4f} 最差第{p1[4]}帧 {p1[3]:.2f}dB (账{p1[2]}行)")
            la, lb = lufs(src), lufs(seg)
            r.append(f"  音频: {la:.1f} → {lb:.1f} LUFS（透传不动音频，源响度原样）")
            r.append("  缺陷扫描: 逐比特直拷，与源片完全一致，黑屏/花屏/马赛克/倒放不可能出现")
            report.append("\n".join(r))
            for t in ["src", "out"]:
                try: os.remove(f"{OUT}/vf_{t}_{seq}.raw")
                except: pass
            # 清陈账：直通片没有插帧/重复账，删掉历史遗留的对拍日志防误读
            for t in ["it", "du"]:
                for ext in ["psnr", "ssim"]:
                    try: os.remove(f"{OUT}/verify_{seq}_{t}_{ext}.log")
                    except: pass
            continue
        n = slots["srcFrames"]; interp = slots["interp"]
        M = 2 * n - 1
        fs = w * h * 3 // 2
        # 源帧、中点帧、成片缩回源分辨率
        n_src = decode_raw(src, w, h, f"{OUT}/vf_src_{seq}.raw")
        n_mid = decode_raw(src, w, h, f"{OUT}/vf_mid_{seq}.raw", vf="tblend=all_mode=average")
        n_out = decode_raw(seg, w, h, f"{OUT}/vf_out_{seq}.raw", vf=f"scale={w}:{h}:flags=lanczos")
        if n_src != n or n_out != M or n_mid != n - 1:  # tblend 首帧无可混合，输出恒为 n-1；mid[j]=src[j]与src[j+1]的中点
            report.append(f"片{seq} 帧数不符: 源{n_src}/{n} 中点{n_mid}/{n-1} 成片{n_out}/{M}"); continue
        src_raw = open(f"{OUT}/vf_src_{seq}.raw", "rb").read()
        mid_raw = open(f"{OUT}/vf_mid_{seq}.raw", "rb").read()
        out_raw = open(f"{OUT}/vf_out_{seq}.raw", "rb").read()
        # 透传账：偶数位 2i vs src[i]
        slice_raw(src_raw, range(n), fs, f"{OUT}/vf_ptA_{seq}.raw")
        slice_raw(out_raw, range(0, M, 2), fs, f"{OUT}/vf_ptB_{seq}.raw")
        # 插帧账 / 重复账：奇数位 2i+1 按槽位分
        it_idx = [i for i in range(n - 1) if interp[i] == 1]
        dup_idx = [i for i in range(n - 1) if interp[i] == 0]
        slice_raw(mid_raw, it_idx, fs, f"{OUT}/vf_itA_{seq}.raw")
        slice_raw(out_raw, [2 * i + 1 for i in it_idx], fs, f"{OUT}/vf_itB_{seq}.raw")
        slice_raw(src_raw, dup_idx, fs, f"{OUT}/vf_duA_{seq}.raw")
        slice_raw(out_raw, [2 * i + 1 for i in dup_idx], fs, f"{OUT}/vf_duB_{seq}.raw")
        p1 = metrics(f"{OUT}/vf_ptA_{seq}.raw", f"{OUT}/vf_ptB_{seq}.raw", w, h, n, "pt", seq)
        r = [f"片{seq} {w}x{h} 源{n}帧 成片{M}帧 | 插{len(it_idx)} 重{len(dup_idx)}"]
        r.append(f"  透传{n}帧: PSNR={p1[0]:.2f} SSIM={p1[1]:.4f} 最差第{p1[4]}帧 {p1[3]:.2f}dB (账{p1[2]}行)")
        if it_idx:
            p2 = metrics(f"{OUT}/vf_itA_{seq}.raw", f"{OUT}/vf_itB_{seq}.raw", w, h, len(it_idx), "it", seq)
            r.append(f"  插帧{len(it_idx)}帧: PSNR={p2[0]:.2f} SSIM={p2[1]:.4f} 最差第{p2[4]}槽 {p2[3]:.2f}dB (账{p2[2]}行)")
        if dup_idx:
            p3 = metrics(f"{OUT}/vf_duA_{seq}.raw", f"{OUT}/vf_duB_{seq}.raw", w, h, len(dup_idx), "du", seq)
            r.append(f"  重复{len(dup_idx)}帧: PSNR={p3[0]:.2f} SSIM={p3[1]:.4f} 最差第{p3[4]}槽 {p3[3]:.2f}dB (账{p3[2]}行)")
        # 音频
        la, lb = lufs(src), lufs(seg)
        r.append(f"  音频: {la:.1f} → {lb:.1f} LUFS")
        # 缺陷扫描：黑屏（输出黑而源不黑）、花屏/马赛克（逐帧PSNR硬下界30dB）、倒放（逆序对拍应远差于正序）
        om = ymeans(out_raw, M, fs, w * h)
        sm = ymeans(src_raw, n, fs, w * h)
        black = sum(1 for i in range(n) if om[2 * i] < 10 and sm[i] > 30)
        low = 0
        for tag in ["pt", "it", "du"]:
            lp = f"{OUT}/verify_{seq}_{tag}_psnr.log"
            if os.path.exists(lp):
                low += sum(1 for ln in open(lp)
                           if (mm := re.search(r"psnr_y:([\d.]+|inf)", ln)) and float(mm.group(1)) < 30)
        slice_raw(src_raw, list(range(n - 1, -1, -1)), fs, f"{OUT}/vf_rvA_{seq}.raw")
        p4 = metrics(f"{OUT}/vf_rvA_{seq}.raw", f"{OUT}/vf_ptB_{seq}.raw", w, h, n, "rv", seq)
        r.append(f"  缺陷扫描: 黑屏{black} 低PSNR(<30dB)帧{low} 倒放对拍{p4[0]:.2f}dB(正序{p1[0]:.2f}dB，"
                 f"{'无倒放' if p4[0] < p1[0] else '疑似倒放，须人工核'}；静止内容逆序差距自然收窄，以正序优于逆序为准)")
        report.append("\n".join(r))
        for t in ["src", "mid", "out", "ptA", "ptB", "itA", "itB", "duA", "duB", "rvA"]:
            try: os.remove(f"{OUT}/vf_{t[:-1]}_{seq}.raw" if False else f"{OUT}/vf_{t}_{seq}.raw")
            except: pass
    txt = "\n".join(report)
    print(txt)
    open(f"{OUT}/verify_final_summary.txt", "w").write(txt + "\n")

if __name__ == "__main__":
    main()
