# Harvest Moon: Friends of Mineral Town (中文汉化版) — Decomp 重建

把 2003 年 GBA 游戏《牧场物语：矿石镇的伙伴们》的中文汉化版（`HMCN.gba`，8 MiB）
按 decomp 工程的方式重建：**逐字节可复现**，代码用 C++/汇编源码，
数据用 `.incbin`，链接脚本钉死每个区域的地址。

以 [StanHash/fomt](https://github.com/StanHash/fomt)（美版反编译工程）为基线，
把汉化版相对美版的差异全部定位并适配。

---

## 当前状态（2026-10-23）

```
cd recon/fomt_cn && make clean && make && make compare   →  hmcn.gba: OK
cd ref/fomt       && make && make compare                →  fomt.gba: OK
```

| 项目 | 状态 |
|---|---|
| 数据层（整个 8 MiB 切 13 段） | ✅ 完成，逐字节一致 |
| 代码对象迁移 | 🟡 **56 / 64** |
| 字体与汉字码表 | ✅ 格式、基址、码表全部坐实（见 `notes/FONT_AND_CODETABLE.md`） |
| 文本解码 | 🟡 码表已通，汉字识别表仍不准 |

两个 ROM 的 `make compare` 都是逐字节 `cmp` 级别的一致，**ROM 可完整重建**。

### 已迁移的 56 个对象

- C++ 源 37 个（`src/*.cc` 编译）
- 汇编源 19 个（`asm/*.s`，含 1 个从 `libgcc.a` 提取的成员）
- 完整清单见 [`docs/MIGRATED.md`](docs/MIGRATED.md)

其中 17 个是**汉化版特有**的：代码与美版同构、只有数据地址不同，
用「`.text` 从源码来、地址类字面量和 `bl` 目标从汉化 ROM 取」的方式重建
（方法见 `docs/HANDOFF.md` §10-C4/C5）。

### 未迁移的 8 个

| 对象 | 结论 |
|---|---|
| 5 个数据块（`code_0803EE94` 等，671 KB） | 中后段内容是压缩数据/贴图/脚本表，非同构代码 → 只能 `.incbin` |
| `src/new.o` | 汉化版把该对象切成两处，收益仅 156 字节 → 不迁 |
| `src/barn.o` | 真实逻辑差异（汉化版删了一个边界保护），试过 9 种写法都不对 → 放下 |
| `asm/intro_scene.o` | 需整函数重新反汇编（3,067 字节差异），收益只是符号化 → 暂不做 |

详细证据与「为什么不做」见 [`docs/REMAINING_9.md`](docs/REMAINING_9.md)。

---

## 目录结构

```
docs/
  HANDOFF.md          主交接文档（1,150+ 行）：工具链、区域表、迁移机制、踩坑
  REMAINING_9.md      剩余对象分析：数据块 vs 代码差异，证据与处置
  MIGRATED.md         已迁移 56 个对象的清单（C++ / 汇编分类、地址、大小）
notes/
  FONT_AND_CODETABLE.md   字体格式与汉字码表（已完全坐实）
analysis/
  *.py                85 个分析/生成脚本
  data/               符号表、函数映射、对象匹配等 CSV/JSON
tools/
  rebuild_cn_artifacts.py  从 ROM 重建 cn_obj/*.o 与 cn_src/*.s
recon/fomt_cn/
  Makefile            构建入口（由 analysis/gen_assets.py 生成）
  fomt_cn.lds         链接脚本：每个区域的地址钉死
  assets/*.s          数据层：`.incbin` 引用 + 代码区填充
  cn_cxx/             汉化版专用源码（如 code_0800E2E4.cc 的数组步长）
  cn_src/             汉化版专用汇编（item_cn.s、scene_cn.s）
  cn_obj/             打补丁后的对象（由 analysis/migrate_obj2.py 生成）
  defs/               汉化版物品名/说明的表定义
  MAPPING.csv         字符码映射（校对中）
```

**不在仓库里的东西**（见 `.gitignore`）：

- `*.gba` — ROM，版权物，请自备
- `ref/fomt/` — 上游公开工程，按下方步骤自行 clone
- 构建产物（`build/`、`*.o`、`*.elf`、`*.map`）
- 字体图集（6,921 张 PNG）、参考字库等大文件

---

## 源码 vs 生成物（为什么仓库里有 `.o`）

这是最容易被误解的一点，先说清楚：

### 37 个 C++ 对象：**仓库里没有 `.o`**

它们由上游 `ref/fomt/src/*.cc` 在构建时现编，本仓库只保留引用。
你把 ROM 和上游工程放好，`make` 就会编出来。

### 17 个汉化版专用产物：**必须带 `.o` / `.s`**

| 目录 | 数量 | 为什么不能只存源码 |
|---|---|---|
| `recon/fomt_cn/cn_obj/*.o` | 15 | 由「上游对象」+「汉化 ROM 里的地址/字节」**合成**，合成需要 ROM |
| `recon/fomt_cn/cn_src/*.s` | 2 | 同上，只是产出汇编（`item_cn.s`、`scene_cn.s`） |
| `recon/fomt_cn/cn_cxx/*.cc` | 2 | 汉化版**真实源码差异**（数组步长、删掉的分支），是源码 |

也就是说：

- `cn_cxx/*.cc` 是**真源码**（汉化版相对美版改了逻辑）；
- `cn_obj/*.o` / `cn_src/*.s` 是**生成物**（地址类字面量、`bl` 目标从汉化 ROM 取），
  它们不是"手写源码"，也不该手工修改。

### 想自己从 ROM 重建这些产物

```bash
python tools/rebuild_cn_artifacts.py            # 全部重建
python tools/rebuild_cn_artifacts.py field m4a  # 只重建指定项
```

脚本会临时借用 `ref/fomt` 的构建目录（用汉化版 `.def` 编译 `item`、
用 `cn_cxx/` 的源码替换 `field` / `code_0800E2E4`），**跑完自动还原**，
不会破坏美版构建。

重建完照常验证：

```bash
cd recon/fomt_cn && make clean && make && make compare   # hmcn.gba: OK
```

> 如果哪天发现仓库里的 `.o` 和源码/ROM 对不上，跑一遍这个脚本即可；
> 这也是把 `.o` 放进仓库的前提——**它随时可以被重新推导出来**。

## 如何搭建环境

### 1. 需要的 ROM

| 文件 | SHA1 | 说明 |
|---|---|---|
| `HMCN.gba` | `12671948b0aafa155237973fc709fc21348c07c7` | 汉化版（目标） |
| `ref/fomt/baserom.gba` | `a2fc3574f0a65a4fcf7682fb274b9d7eebdef963` | 美版零售 ROM |

放成：

```
D:\Gba\
  HMCN.gba
  ref\fomt\baserom.gba
```

### 2. 上游工程

```bash
git clone https://github.com/StanHash/fomt ref/fomt
```

### 3. 工具链

- `arm-none-eabi-` 系列（binutils + gcc）
- agbcc / agbcp（GCC 2.95 派生的 ARM 交叉编译器）
- **`agbcp.exe` 必须是 32 位构建**，64 位版会在结构体拷贝时 ICE
  （重建方法见 `docs/HANDOFF.md` §3.2）

---

## 如何构建与验证

```bash
export PATH=/c/msys64/usr/bin:/c/msys64/ucrt64/bin:/c/ARMGNU/bin:$PATH

# 美版基线
cd ref/fomt && make -j8 && make compare          # fomt.gba: OK

# 汉化版
cd recon/fomt_cn && make clean && make && make compare   # hmcn.gba: OK
```

两个都必须 OK。`make compare` 是逐字节 `cmp`，不是哈希抽查。

### 数据层的生成

`recon/fomt_cn/` 下的 `assets/`、`Makefile`、`fomt_cn.lds` 都是生成物：

```bash
python analysis/gen_assets.py
```

它按 `analysis/placements.txt` 决定「哪些地址用源码对象、哪些用 `.incbin`」，
然后重写 Makefile / lds / assets。

**改完 `placements.txt` 必须 `make clean`** —— 有些填充文件内容不变时不会重写，
不 clean 会用旧的 `.o`。

---

## 关键发现（想快速了解这个汉化版）

### 字体与汉字码表

```
字体基址   0x752E7C          21 字节头 + 字模
字模间距   24 字节
规格       16 宽 × 12 高，1bpp，行主序，每行 2 字节，MSB 在前
数量       6,922 个
码表       0x77B76C .. 0x77F4C0，7,850 × u16，0xFFFF = 无字
```

**码 → 字模索引**：

```
k = (hi - 0x81 或 0xC1) × 189 + (lo - 0x40)
index = u16[0x0877B76C + k*2]
```

细节、证据链、锚点字符见 `notes/FONT_AND_CODETABLE.md`。

### ROM 区域

| 区间 | 内容 |
|---|---|
| `0x0000C0–0x0E7A40` | 代码 |
| `0x0E7A40–0x0F0000` | `.rodata`（物品名、菜单等短串） |
| `0x0F0000–0x4E0CE0` | 图形 |
| `0x4E0CE0–0x7515A8` | 事件脚本（1,328 个 RIFF `SCR ` 块，对白在这里） |
| `0x7515A8–0x752E7C` | 杂项 |
| `0x752E7C–0x77B76C` | **字模** |
| `0x77B76C–0x77F4C0` | **码表** |
| `0x77F610–0x77FE58` | IWRAM 镜像（运行于 `0x03000490`） |
| `0x780000–0x792D20` | 引导代码/开机画面 |

---

## 许可与声明

- 本仓库**不包含任何 ROM 或 ROM 片段本体**，只包含构建描述（`.incbin` 引用）、
  源码与工具脚本。使用者必须自行拥有合法的 ROM。
- 上游反编译工程 `StanHash/fomt` 遵循其自身许可。
- 本仓库的脚本与文档可自由参考；游戏内容版权归原权利人所有。
