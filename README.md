# HMcn — 牧场物语：矿石镇的伙伴们（中文版）匹配重建

对 **Harvest Moon: Friends of Mineral Town** 中文版的**字节级匹配重建**：
用 agbcc 编译 C/C++ 源码 + 逐段原始字节，产出与发行 ROM **SHA1 完全一致**的镜像。

```
目标 ROM   HMCN_original.gba   8 MiB
SHA1       12671948b0aafa155237973fc709fc21348c07c7
构建产物   hmcn.gba（与原版逐字节相同）
```

参考工程：[StanHash/fomt](https://github.com/StanHash/fomt)（美版反编译）。
两版代码几乎相同但**不是常量偏移**——函数大小有差异，偏移逐区漂移。

---

## 快速开始

```bash
cd recon/fomt_cn
make compare          # 期望输出: hmcn.gba: OK
```

只跑账本校验（不需要 ROM）：

```bash
cd analysis
hm verify             # calls.json 锚点校验
hm gen --only scripts --check
```

工具手册见 [`SKILL.md`](SKILL.md)；反编译操作手册见 [`analysis/METHODOLOGY.md`](analysis/METHODOLOGY.md)。

---

## ROM 布局

代码 / 数据分界在 **`0x080E4E80`**。

```
0x08000000 ─────────────────────────────► 0x080E4E80   代码区  937,600 B (915.6 KB)
0x080E4E80 ─────────────────────────────► 0x08800000   数据区  7,451,008 B (7.1 MB)
```

**分界的判定依据**（可复现）：统计每个 4 KB 窗口里 Thumb 函数标记
（`push {…,lr}` = `0xB5xx` 且 bit8 置位，`bx lr` = `0x4770`）的出现次数。

| 窗口 | 函数标记数 / 2048 半字 |
|---|---:|
| `0x080E3000` | 43 |
| `0x080E4000` | 15 |
| `0x080E5000` | 13 |
| `0x080E6000` | 2 |

密度在 `0x080E4E80` 前后塌陷，之后基本归零 —— 与分界吻合。

> ⚠ **不是绝对边界**：`0x080E4E80` 之上仍有零星代码与只读表，
> 例如函数 `0x080E6BA0`、脚本 VM 的虚表 `0x080E6C58`。
> 说「主体代码到此结束」是准确的，说「此地址之上没有代码」则不准确。

**当前构建尚未按此分界切开**：`0x080D3378..0x080E7A40` 仍是一个整块
incbin（`.cn_fill_066`），分界暂时只是 ROM 事实，没有反映到链接脚本。

### 代码区细分

| 区间 | 大小 | 内容 |
|---|---|---|
| `0x08000000–0x080000C0` | 192 B | ROM 头 + ARM 启动 |
| `0x080000C0–0x080D4000` | ~848 KB | 主程序（游戏逻辑 / 地图引擎 / 脚本 VM / 声音） |
| `0x080D4000–0x080D5000` | 4 KB | **不是零填充**（见下），按 Thumb 解码是合理的位运算代码 |
| `0x080D5000–0x080E4E80` | ~63 KB | 第二段代码（库函数 / 图形例程），**未逐段核实** |

### 数据区主要表（已核对）

| 地址 | 内容 | 核对方式 |
|---|---|---|
| `0x080E4E80` | 指针表（指向 `0x080D37xx` 等代码） | 8 个字里 4 个是指向代码区的指针，其余为 0 |
| `0x080E7A50` | 第一段 ≥8 字符 ASCII | 实测为 `"bad_alloc"`（C++ 运行库串） |
| `0x080E8AE0` | 英文串区 | 实测含 `"Broken Article"` 等 |
| `0x080EA2B8` | **物品名区**（kind 0 表第 0 项指向此处） | 解出 `羌普 / 马铃薯 / 黄瓜 / …` |
| `0x080ED3D8` | 物品表 kind 0：171 项 × 16 B | 代码常量，见 `hm/gen.py` 与 `workingon.md §8.11` |
| `0x080EF738` | 物品表 kind 1：95 项 × 12 B | 同上 |
| `0x080F8230` | 脚本指针表，1329 项 | 代码常量 `hm/gen.py: SCRIPT_TABLE` |
| `0x08105A24` | 地图表，66 项 × 0x28 | 代码常量 `hm/gen.py: MAP_TABLE` |
| `0x0813AEA4` | 音色表（128 条），条目指向采样区 | 首项第 2 个字 = `0x0813C3D0` |
| `0x0813C3D0` | 采样 / 波形数据，≈1.38 MB | 到 `0x0829E678` 的差值 |
| `0x0829E678` | 歌曲表（144 首），条目引用音色表 | 首项第 2 个字 = `0x0813AEA4` |
| `0x08300000+` | 压缩图形 / 其余数据 | 未核实 |

**已否掉的几个「疑似代码块」**（逐个十六进制核对过）：

| 地址 | 判据 | 结论 |
|---|---|---|
| `0x080F9000` | `d0 3f 5b 08 …` → `0x085B3FD0…` | 指针表 → 数据 |
| `0x08108000` | `8c cc 92 7a …` | 文本/图形 → 数据 |
| `0x0813C000` | `00 00 00 00 cc c3 13 08` → 指向采样 | 指针 → 数据 |
| `0x080E9000` | `8f e4 8f cd …` | Shift-JIS 文本 → 数据 |
| `0x080D5000` | `40 00 08 40 21 88 …` → `lsls/ands/ldrh` | 真代码 ✓ |

### 早期笔记的更正

以下是整理前记录里与实测不符的地方，已按实测改正：

| 早期记录 | 实测 |
|---|---|
| `0x080D4000–0x080D5000` 是「4 KB 空隙（0 填充）」 | **不是零填充**：该窗口 2048 个半字里只有 2 个为 0，且按 Thumb 解码得到 `ldrb/ands/orrs` 等合理代码 |
| `0x080E8A6B` 是「ASCII 字符串（物品名 / 品质前缀）」 | 该处是字节索引表（`00 00 01 02 03 05 06 07…`）；**物品名在 `0x080EA2B8`** |
| 数据区「从 0x080E4E80 开始依次是…」 | 大方向成立，但 `0x080E4E80` 之上仍有零星代码（见上），且 `0x080E9000` 之前已存在 ASCII 串（`0x080E7A50`） |

---

## 仓库结构

```
analysis/          hm 工具链 + 人工数据 + 逆向笔记
  tools/hm.py      CLI: disasm / show / anchor / diff / stuck / verify / gen
  hm/              库：rom / disasm / arm / show / diff / gen / text / verify
  data/curated/    人工维护并带证据的数据（calls.json）
  data/generated/  由 ROM 重新生成的数据（scripts / maps / glyphs / syscalls）
  METHODOLOGY.md   反编译操作手册（先读这个）
recon/fomt_cn/     构建树（Makefile / lds / assets / 编译产物）
  rom/             构建硬依赖 HMCN_original.gba（不入库）
src/ include/      参与编译的 C/C++ 源码与头文件
SKILL.md           工具手册
```

### 当前进度

代码区 937,600 字节中：

| 生产方式 | 字节 | 占比 |
|---|---:|---:|
| C++ 反编译 | 43,360 | **4.6%** |
| 手写汇编 | 142,620 | 15.2% |
| 原始二进制 incbin | 751,668 | **80.2%** |

统计方法与口径见 [`analysis/METHODOLOGY.md`](analysis/METHODOLOGY.md) 与
`workingon.md §8.15`。

---

## 构建依赖

- ARM GNU Toolchain（`arm-none-eabi-as` / `ld` / `objcopy`）
- GNU Make
- `vendor/agbcc/`（agbcc，GCC 2.95 系）
- 合法持有的中文版 ROM，放在 `recon/fomt_cn/rom/HMCN_original.gba`

构建会先校验 ROM 的 SHA1，不符即拒绝构建（`makefile: check-rom`）。
