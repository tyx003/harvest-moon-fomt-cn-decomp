# HMcn — 牧场物语：矿石镇的伙伴们（中文版）匹配重建

用 agbcc 编译 C/C++ 源码 + 逐段原始字节，产出与发行 ROM **SHA1 完全一致**的镜像。
参考 [StanHash/fomt](https://github.com/StanHash/fomt) 与美版完整反编译工程
**harvest-moon-fomt-decomp**（3,839/3,839 函数匹配）；

## **DeepSeek 迁移/应用修正代码，或有缺陷。**

## 状态

代码区 `0x08000000–0x080E7A40`，948,800 B / 344 段，逐段闭合：

| 生产方式 | 字节 | 占比 |
|---|---:|---:|
| C++ 反编译 | 317,104 | 33.42% |
| C 反编译 | 608,988 | 64.19% |
| 汇编（源码生成） | 504 | 0.05% |
| old_agbcc（`src/m4a.c` / `src/m4a_1.s` / 5 个特例） | 9,168 | 0.97% |
| **incbin（原始字节，待反编译）** | **13,036** | **1.37%** |

## 构建与验证

仓库包含源码、固定工具链输入和 Python 构建驱动；

| 需要 | 位置 |
|---|---|
| Python 3.12+ | `PATH` |
| Arm GNU Toolchain 15.2.Rel1（`arm-none-eabi-as/ld/objcopy/cpp` 与 `cc1`） | `PATH` 或 `ARM_GNU_BIN` |
| agbcc / old_agbcc / agbcp 与头文件/支持树 | `toolchain/`（构建启动时按 `SHA256SUMS` 校验） |
| **中文版原版 ROM** | `recon/fomt_cn/rom/HMCN_original.gba` |

```bash
cd recon/fomt_cn
python build.py check      # 校验 Python、工具链输入与 ROM
python build.py compare    # 全量构建并比对；期望输出: hmcn.gba: OK
python build.py clean      # 清理构建产物
python build.py warnings   # 只读扫描编译 warning，输出 build/warnings.json
python build.py warnings --check  # CI 用：对未登记的 warning 返回非零
```

ROM 是**构建输入**而不只是比对样本——assets 里 2,296 条 `.incbin`（约 7.45 MB，
占整颗 ROM 88.8%）都从它取材；SHA1 不符会在开始编译前直接失败。

## 待办
仍有8个源码使用asm内嵌调用特定寄存器
---

## 附录

<details>
<summary><b>数据区主要表（已核对，26 行）</b></summary>

| 地址 | 内容 | 核对方式 |
|---|---|---|
| `0x080E4E80` | 指针表（指向 `0x080D37xx` 等代码） | 8 个字里 4 个是指向代码区的指针，其余为 0 |
| `0x080E6C58` | 脚本 VM 虚表（vtable） | 代码/数据引用确认 |
| `0x080E6F8C` | `__vt_13ResourceCache` 虚表 | 由 `src/` 的 C++ 源码提供 |
| `0x080E7A50` | 第一段 ≥8 字符 ASCII | 实测为 `"bad_alloc"`（C++ 运行库串） |
| `0x080E8AE0` | 英文串区 | 实测含 `"Broken Article"` 等 |
| `0x080EA2B8` | **物品名区**（kind 0 表第 0 项指向此处） | 解出 `羌普 / 马铃薯 / 黄瓜 / …` |
| `0x080ED3D8` | 物品表 kind 0：171 项 × 16 B | 由本项目逆向确定 |
| `0x080EF738` | 物品表 kind 1：95 项 × 12 B | 同上 |
| `0x080F8230` | 脚本指针表，1329 项 | 代码常量 `hm/gen.py: SCRIPT_TABLE` |
| `0x08105A24` | 地图表，66 项 × 0x28 | 代码常量 `hm/gen.py: MAP_TABLE` |
| `0x0813AEA4` | 音色表（128 条），条目指向采样区 | 首项第 2 个字 = `0x0813C3D0` |
| `0x0813C3D0` | 采样 / 波形数据，≈1.38 MB | 到 `0x0829E678` 的差值 |
| `0x0829E678` | 歌曲表（144 首），条目引用音色表 | 首项第 2 个字 = `0x0813AEA4` |
| `0x08300000+` | 压缩图形 / 其余数据 | 未核实 |

<details>
<summary><b>ROM 布局分析</b></summary>

## ROM 布局

代码 / 数据分界在 **`0x080E4E80`**。

```
0x08000000 ────────────────────────────► 0x080E4E80   代码区  937,600 B
0x080E4E80 ────────────────────────────► 0x08800000   数据区  7,451,008 B
```

判定依据（可复现）：统计每个 4 KB 窗口里 Thumb 函数标记
（`push {…,lr}` 即 `0xB5xx` 且 bit8 置位）的密度，在 `0x080E4E80` 前后塌陷。

| 窗口 | 标记数 / 2048 半字 |
|---|---:|
| `0x080E3000` | 43 |
| `0x080E4000` | 15 |
| `0x080E5000` | 13 |
| `0x080E6000` | 2 |

> ⚠ **不是绝对边界**：`0x080E4E80` 之上仍有零星代码与只读表
> （如函数 `0x080E6BA0`、脚本 VM 虚表 `0x080E6C58`）。
> 说「主体代码到此结束」准确，说「此地址之上没有代码」不准确。

**代码区拆分现状**：`0x080D3378..0x080E4E0C` 的 482 个函数已由
`src/` 的 C/C++ 源码生成；`0x080E4E0C..0x080E6F8C` 的 8,576 B 与
`0x080E6F98..0x080E7A40` 的 2,728 B 仍为 raw 数据/vtable（合计 11,304 B），
`0x080E6F8C` 的 `__vt_13ResourceCache` 仍由 `src/` 提供。


</details>
