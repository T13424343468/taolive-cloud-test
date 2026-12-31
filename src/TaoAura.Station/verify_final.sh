#!/bin/bash
# 成片逐帧逐像素对拍：透传账（偶数位帧 vs 源全帧）+ 插帧账（奇数位帧 vs 源中点）+ 音频账
cd /root/workspace/taolive-src/src/TaoAura.Station/out || exit 1
SUM=verify_final_summary.txt
: > "$SUM"
for src in src_*.ts; do
  seq=${src#src_}; seq=${seq%.ts}
  seg=seg_${seq}.ts
  [ -f "$seg" ] || continue
  n=$(ffprobe -v error -count_frames -select_streams v -show_entries stream=nb_read_frames -of csv=p=0 "$src" | head -1)
  M=$(ffprobe -v error -count_frames -select_streams v -show_entries stream=nb_read_frames -of csv=p=0 "$seg" | head -1)
  dims=$(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 "$src" | head -1); w=${dims%,*}; h=${dims#*,}
  fs=$(( w*h*3/2 ))

  # A/B 素材：透传=源全帧 vs 成片偶数位帧（缩回源分辨率）；插帧=源中点(tblend) vs 成片奇数位帧
  ffmpeg -v error -i "$src" -f rawvideo -pix_fmt yuv420p pt_A.raw -y 2>/dev/null
  ffmpeg -v error -i "$seg" -vf "scale=${w}:${h}:flags=lanczos,select=not(mod(n\,2))" -vsync 0 -f rawvideo -pix_fmt yuv420p pt_B.raw -y 2>/dev/null
  ffmpeg -v error -i "$src" -vf "tblend=all_mode=average" -vsync 0 -f rawvideo -pix_fmt yuv420p it_A.raw -y 2>/dev/null
  ffmpeg -v error -i "$seg" -vf "scale=${w}:${h}:flags=lanczos,select=mod(n\,2)" -vsync 0 -f rawvideo -pix_fmt yuv420p it_B.raw -y 2>/dev/null

  nA=$(( $(stat -c%s pt_A.raw) / fs )); nB=$(( $(stat -c%s pt_B.raw) / fs ))
  mA=$(( $(stat -c%s it_A.raw) / fs )); mB=$(( $(stat -c%s it_B.raw) / fs ))
  ptN=$(( nA<nB ? nA : nB )); itN=$(( mA<mB ? mA : mB ))

  # 透传账：psnr 逐帧落盘 + ssim
  ffmpeg -v info -f rawvideo -pix_fmt yuv420p -s ${w}x${h} -i pt_A.raw -f rawvideo -pix_fmt yuv420p -s ${w}x${h} -i pt_B.raw \
    -lavfi "[0:v][1:v]psnr=stats_file=verify_${seq}_pt_psnr.log" -frames:v $ptN -f null - 2> pt_psnr.err
  ffmpeg -v info -f rawvideo -pix_fmt yuv420p -s ${w}x${h} -i pt_A.raw -f rawvideo -pix_fmt yuv420p -s ${w}x${h} -i pt_B.raw \
    -lavfi "[0:v][1:v]ssim" -frames:v $ptN -f null - 2> pt_ssim.err
  # 插帧账
  ffmpeg -v info -f rawvideo -pix_fmt yuv420p -s ${w}x${h} -i it_A.raw -f rawvideo -pix_fmt yuv420p -s ${w}x${h} -i it_B.raw \
    -lavfi "[0:v][1:v]psnr=stats_file=verify_${seq}_it_psnr.log" -frames:v $itN -f null - 2> it_psnr.err
  ffmpeg -v info -f rawvideo -pix_fmt yuv420p -s ${w}x${h} -i it_A.raw -f rawvideo -pix_fmt yuv420p -s ${w}x${h} -i it_B.raw \
    -lavfi "[0:v][1:v]ssim" -frames:v $itN -f null - 2> it_ssim.err

  ptP=$(grep -o 'PSNR y:[0-9.]*' pt_psnr.err | tail -1 | cut -d: -f2)
  ptS=$(grep -o 'SSIM Y:[0-9.]*' pt_ssim.err | tail -1 | cut -d: -f2)
  itP=$(grep -o 'PSNR y:[0-9.]*' it_psnr.err | tail -1 | cut -d: -f2)
  itS=$(grep -o 'SSIM Y:[0-9.]*' it_ssim.err | tail -1 | cut -d: -f2)
  ptWorst=$(sed -n 's/.*psnr_y:\([0-9.]*\|inf\).*/\1/p' verify_${seq}_pt_psnr.log | sort -n | head -1)
  itWorst=$(sed -n 's/.*psnr_y:\([0-9.]*\|inf\).*/\1/p' verify_${seq}_it_psnr.log | sort -n | head -1)
  ptLines=$(wc -l < verify_${seq}_pt_psnr.log); itLines=$(wc -l < verify_${seq}_it_psnr.log)

  # 音频账：源 vs 成片 LUFS
  aSrc=$(ffmpeg -v info -i "$src" -af ebur128 -f null - 2>&1 | grep -A8 'Summary:' | grep 'I:' | head -1 | awk '{print $2}')
  aOut=$(ffmpeg -v info -i "$seg" -af ebur128 -f null - 2>&1 | grep -A8 'Summary:' | grep 'I:' | head -1 | awk '{print $2}')

  echo "片$seq 源${w}x${h}x${n}帧 成片${M}帧 | 透传${ptN}帧(账${ptLines}行) PSNR=${ptP} SSIM=${ptS} 最差=${ptWorst} | 插帧${itN}帧(账${itLines}行) PSNR=${itP} SSIM=${itS} 最差=${itWorst} | 音频 ${aSrc}→${aOut} LUFS" >> "$SUM"
  rm -f pt_A.raw pt_B.raw it_A.raw it_B.raw pt_psnr.err pt_ssim.err it_psnr.err it_ssim.err
done
cat "$SUM"
