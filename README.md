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

### ⚠ 先准备这三样（都不在仓库里）

仓库只放**源码**。执行 `make` 之前，下面三样必须自备：

| 需要 | 放哪里 | 为什么 |
|---|---|---|
| ARM GNU Toolchain + GNU Make | 加进 `PATH` | `arm-none-eabi-as / ld / objcopy` |
| agbcc 工具链（约 21 MB） | `vendor/` | Makefile 里 `TOOLS := ../../vendor`，C/C++ 编译器在这 |
| **中文版原版 ROM** | `recon/fomt_cn/rom/HMCN_original.gba` | **构建输入，不是只用来比对**（见下） |

**ROM 为什么是必需输入，而不是可选的对拍样本**

`recon/fomt_cn/assets/*.s` 里有 **4,235 条**
`.incbin "rom/HMCN_original.gba", <offset>, <length>`，合计从 ROM 直接拷入
**8,316,472 字节 —— 占整颗 ROM 的 99.1%**。

也就是说：这个仓库目前只有约 **72 KB** 是由源码（C++ / 汇编）真正生成并链接出来的，
其余全部是从原版逐块搬运。**没有 ROM，汇编器连 assets 都过不了。**

`make compare` 只是顺带用它校验产物（`check-rom` 先比 SHA1，构建后再比一次）。
所以它同时承担两个角色：**输入** 和 **基准**。

```bash
# 1) 把 ROM 放好（SHA1 必须是 12671948b0aafa155237973fc709fc21348c07c7）
sha1sum recon/fomt_cn/rom/HMCN_original.gba

# 2) 把工具链放到 vendor/，并确保 arm-none-eabi-* 在 PATH 里

# 3) 构建
cd recon/fomt_cn
make compare          # 期望输出: hmcn.gba: OK
```

任何一步缺失，`make` 会在 `check-rom` 或汇编阶段直接报错退出，不会产出错误的 ROM。

---

## 仓库边界

这个仓库**只放能构建出 ROM 的东西**（171 个文件）：

```
src/  asm/  include/                    参与编译的源码
recon/fomt_cn/{Makefile,fomt_cn.lds}    构建入口
recon/fomt_cn/assets/                   4,235 条 incbin 原始字节块
analysis/{splice_cn_blobs.py,field_cn_blobs.bin,barn_cn_blobs.bin}   混编依赖
README.md  .gitignore
```

**不在仓库里**（本地保留 / 需自备）：

| 内容 | 原因 |
|---|---|
| `vendor/` | agbcc 工具链，21 MB 第三方 |
| `recon/fomt_cn/rom/HMCN_original.gba` | 版权 ROM，构建输入 |
| `analysis/` 的其余部分 | hm 工具链、数据表、逆向笔记 |
| `map_editor/` | 独立的地图编辑器工程 |
| `SKILL.md`、`workingon.md`、`TODO/` | 工具手册与工作记录 |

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
| `0x080ED3D8` | 物品表 kind 0：171 项 × 16 B | 由本项目逆向确定 |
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
src/                         参与编译的 C/C++ 源码（60）
asm/                         参与编译的汇编（26，含 asm/data/）
include/                     头文件（47，含 utility/ 与 asm/）
recon/fomt_cn/
  Makefile                   构建入口（TOOLS := ../../vendor）
  fomt_cn.lds                链接脚本，按地址固定每个 .o
  assets/*.s                 4,235 条 incbin 原始字节块（30）
analysis/
  splice_cn_blobs.py         混编脚本（Makefile 会调用）
  {field,barn}_cn_blobs.bin  混编用的 CN 原始字节块
README.md  .gitignore
```

本地开发还有一批**不入库**的东西：`analysis/` 的其余部分（`hm` 工具链、
`data/curated`、`data/generated`、逆向笔记）、`map_editor/`、`SKILL.md`、
`workingon.md`。它们不属于「构建出 ROM」的最小组，所以没有推上去。

### 当前进度

代码区 937,600 字节中：

| 生产方式 | 字节 | 占比 |
|---|---:|---:|
| C++ 反编译 | 43,360 | **4.6%** |
| 手写汇编 | 142,620 | 15.2% |
| 原始二进制 incbin | 751,668 | **80.2%** |

这与上文「只有约 72 KB 由源码生成」是一致的两种口径：
前者按代码区（`0x08000000..0x080E4E80`）统计，后者按整颗 ROM 统计。

---

## 构建依赖

| 依赖 | 说明 |
|---|---|
| ARM GNU Toolchain | `arm-none-eabi-as` / `ld` / `objcopy`，需在 `PATH` |
| GNU Make | |
| agbcc（GCC 2.95 系） | 放在 `vendor/`，约 21 MB，**不入库** |
| 中文版原版 ROM | 放在 `recon/fomt_cn/rom/HMCN_original.gba`，**不入库** |

构建会先校验 ROM 的 SHA1，不符即拒绝构建（`Makefile: check-rom`）。
