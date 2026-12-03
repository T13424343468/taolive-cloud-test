# TaoAura AI 内核模型素材账（2026-12-03 整理，正源 aibench 实测批次）

| 文件 | 用途 | 大小 | 来源与实测 |
|---|---|---|---|
| realesr-animevideov3-x4-int8.param/.bin | 超分 4×（Sd320 档，修正口径 int8） | 0.6MB | aibench/models_i8fix；dump_i8fix.cpp 验证 MAE 3.91（vs 双三次参考），通道均值 92.9/83.1/81.0 vs 参考 92.3/83.5/79.8 |
| realesr-animevideov3-x4.param/.bin | 超分 4×（Full 档，fp32 通用款） | 1.2MB | aibench/models；bench_real_result.txt 实测链路 |
| RealESRGAN_General_x4_v3-int8.param/.bin | 超分 4×（通用场景备选，修正口径 int8） | 1.2MB | aibench/models_i8fix；同 dump_i8fix 链路 |
| flownet.param/.bin | RIFE 插帧（光流网，320×192） | 10MB | aibench/models；stab.cpp 实测 50 次抖动 33.7%，约 23 帧/秒（x86 2 核，待真机） |
| anime.table / general.table | int8 量化表（对应两个 int8 模型） | 12KB/23KB | aibench/models_i8fix |

合计约 13MB。方案口径「模型资产约 12MB 按需下载」以此为准（fp32 通用款按需，C/B 档不下载）。

口径铁律：int8 模型输入为归一化 [0,1]（/255），输出 ×255 反归一化——与旧口径（0-255 直入）不兼容，勿混用。
