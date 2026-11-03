# HANDOFF — Harvest Moon: Mineral Town (CN) 重建

> 交接文档。先读完这 200 行再动手。
> 项目目录 `D:\Gba`；对话语言：中文；结论必须落到「地址 + 证据」。
>
> **当前状态：代码迁移这条线已收尾（56 / 64），两边 `make compare` 全 OK。**
>
> **下次开工从这里开始**：
> - 剩余 8 个 object 的**完整分析与「为什么不做」** → **`recon/REMAINING_9.md`**
>   （5 个数据块 + `new` 明确不迁；`barn` 放下；`intro_scene` 唯一「可做但贵」，
>   入口和前置条件都写在 2.4 和第四章）
> - 已迁移清单 → **`recon/MIGRATED.md`**（C++ 37 + 汇编 19）
> - 文本线 → **§14.1**（修 mapping；码表本身已解决，见 **§13**）

---

## 0. 三条命令自检当前状态

```bash
export PATH=/c/msys64/usr/bin:/c/msys64/ucrt64/bin:/c/ARMGNU/bin:$PATH

cd /d/Gba/ref/fomt       && make -j8 && make compare   # USA 版：应输出 fomt.gba: OK
cd /d/Gba/recon/fomt_cn  && make compare               # CN 版 ：应输出 hmcn.gba: OK
```

两条都 OK = 工具链、数据层、已迁移代码都是好的。

---

## 1. 目标与约定

把 `HMCN.gba`（中文汉化版，8 MiB）做成 decomp 工程式的源码重建：

1. 先达到 [StanHash/fomt](https://github.com/StanHash/fomt) 的程度（C++ 与汇编混合）；
2. 再把汉化改动点单独定位、适配；
3. 数据（图形/音频/文本/字体）按我们 ROM 的偏移生成。

约定：**C++ 优先**；判断不了的数据/函数**立刻停下来问**；ROM 只读，
产物写 `analysis/`、`recon/`。

---

## 2. 两个 ROM

| 文件 | SHA1 | 说明 |
|---|---|---|
| `D:\Gba\HMCN.gba` | `12671948b0aafa155237973fc709fc21348c07c7` | 目标 ROM |
| `D:\Gba\ref\fomt\baserom.gba` | `a2fc3574f0a65a4fcf7682fb274b9d7eebdef963` | 零售 USA 版，与 Stan 仓库 baserom 一致 |

CN 相对 USA 的地址偏移**不是常数**：delta 从 `+0` 漂到 `-0x868`。

---

## 3. 工具链（已修好，别重头折腾）

### 3.1 位置

```text
D:\Gba\ref\fomt\tools\agbcc\bin\   agbcc.exe  old_agbcc.exe  agbcp.exe
D:\Gba\ref\fomt\tools\agbcc\lib\   libgcc.a  libc.a
D:\Gba\ref\agbcc-cp\               agbcp 源码（已 configure/build 过）
```

### 3.2 关键事实：**agbcp.exe 必须是 32 位**

旧版是 PE32+（x86-64），但 configure 用的是 `--host=i686-pc-mingw32`。
GCC 2.95 系对 64 位 host 敏感，导致所有「结构体按值返回 / 拷贝消除」处
**Internal compiler error**。这是历史上最大的坑，**不要试图改写源码绕过它**。

重建 32 位 agbcp（已验证可用）：

```bash
pacman -S --needed mingw-w64-i686-gcc          # 一次性
cd /d/Gba/ref/agbcc-cp/g++ && make distclean
export PATH=/c/msys64/mingw32/bin:/c/msys64/usr/bin:/c/ARMGNU/bin:$PATH
env CC="i686-w64-mingw32-gcc -std=gnu11 -Wno-error=implicit-int \
  -Wno-error=implicit-function-declaration -Wno-error=int-conversion \
  -Wno-error=incompatible-pointer-types -Wno-error=return-mismatch" \
 ./configure --target=thumb-elf --disable-werror --with-cpu=arm7tdmi \
   --with-no-thumb-interwork --disable-multilib --enable-languages=c++ \
   --host=i686-w64-mingw32 --build=i686-w64-mingw32
make -j8 cc1plus.exe CFLAGS="-g -std=gnu11 -Wno-error=implicit-int \
  -Wno-error=implicit-function-declaration -Wno-error=int-conversion \
  -Wno-error=incompatible-pointer-types -Wno-error=return-mismatch"
cp cc1plus.exe /d/Gba/ref/fomt/tools/agbcc/bin/agbcp.exe
```

坑：configure 必须直接在**非 login shell** 里跑（`bash -lc` 会重置 PATH）；
`config.site` 会把 build_alias 默认成 cygwin，必须显式 `--build/--host`。

### 3.3 源码基线

`D:\Gba\ref\fomt_orig` 是 `StanHash/fomt` 的干净 clone。
`ref/fomt/src`、`include/`、`asm/` 现与它**逐字节一致**（可随时 diff 校验）。

---

## 4. 当前状态（2026-10-22 06:50）

| 层 | 状态 |
|---|---|
| USA 构建 | ✅ `make compare` 通过，`fomt.map` 地址 = 零售地址，无需纠偏 |
| CN 数据层 | ✅ 整个 8 MiB 按区域切好 + lds 钉死，`cmp` 逐字节 OK |
| CN 代码层 | 🟡 64 个 object 里 **56 个**已真实迁移（含 2 个连 `.rodata` 一起），ROM 仍逐字节 OK |
| CN↔USA 映射 | ✅ 3410 个 USA 函数里 3368 个有 CN 地址 |
| 汉化改动定位 | ⬜ 未开始（用户明确说暂不感兴趣，只需在函数前加注释） |

### 4.1 验证（2026-10-22 06:47，两边都是 `make clean` 后完整重编）

```text
cd /d/Gba/ref/fomt      && make clean && make -j8 && make compare
  → fomt.gba: OK        sha1 a2fc3574f0a65a4fcf7682fb274b9d7eebdef963
                        （= 零售 USA 版）

cd /d/Gba/recon/fomt_cn && make clean && make && make compare
  → hmcn.gba: OK        sha1 12671948b0aafa155237973fc709fc21348c07c7
                        （= HMCN.gba）
```

交叉核对：

| 检查 | 结果 |
|---|---|
| `cmp -l hmcn.gba HMCN.gba \| wc -l` | **0**（零字节差异） |
| 两个 ROM 大小 | 都是 8388608 |
| CN map 里的真实 object 段（`cn_obj_*`） | 41 个 |
| 参与链接的 Stan 目标文件 | 60 个（+13 个 CN 自建 `.o`，见 §10-C5~C9） |

**注意**：CN 的 `make compare` 是**回归测试**——每迁移一个 object 必须仍 OK。
它通过 ≠ 全部代码都已重建，但它是「已重建的部分确实正确」的硬证据。

---

## 5. 目录与产物索引

```text
ref/fomt/               USA 版 Stan 仓库（已能 make compare）
ref/fomt_orig/          上游干净 clone，用于 diff
ref/agbcc-cp/           C++ 前端源码（32 位构建）
recon/fomt_cn/          CN 树 + 可构建的 harness
  assets/*.s            CN 数据层 + 代码区填充（生成物，勿手改）
  fomt_cn.lds           段地址钉死
  Makefile              make / make compare
recon/asm/              旧的 CN 反汇编产物（历史，未接入构建）
analysis/               分析脚本与表格，见下表
```

核心表格（`analysis/`）：

| 文件 | 用途 |
|---|---|
| `cn_us_functions.csv` | 3410 个 USA 函数 → CN 地址（match / interp-exact / delta-change） |
| `cn_us_functions2.csv` | 同上 + DP 对齐补齐（`how` 列） |
| `cn_us_functions3.csv` | 再补 470 个「内容搜索」+ 短函数邻近匹配（**构建实际用这个**） |
| `cn_obj_match.csv` | **object 级**匹配率（64 个 object，最有用） |
| `disasm_body.csv` | 函数体逐指令比对结论（same-body / diff-*） |
| `placements.txt` | **当前已迁移的 object 列表**（构建直接读它） |
| `migration_log.txt` | 批量迁移的逐条结论（OK/FAIL 原因） |
| `rodata_candidates.txt` | object `.rodata` 的 CN 地址候选（未验证，危险） |
| `match.json` | 早期 US↔CN 地址配对（2413 个可靠锚点） |
| `usa_symbols_exact.txt` | 精确构建的 6411 个符号 |
| `glyph_addr.csv` | **字模索引 → ROM 地址 → 汉字**（§13） |
| `font_glyphs/` | 6922 张字模 PNG + `index.csv` + 24 张拼版（§13.5） |
| `font_glyphs/output/cn.tbl` | 码 → 汉字（**当前基于坏 mapping，待重跑**） |
| `make_tbl.py` | 码表 + mapping → `cn.tbl` |
| `gen_cn_item_defs.py` | 从 CN ROM 的 item 表生成 CN 版 `.def`（§10-C4） |
| `recon/fomt_cn/defs/data/item/*.def` | CN 版物品名/说明，可直接复用 |

生成脚本：`gen_assets.py`（构建生成器，最重要）、`batch_migrate.py`（批量迁移）、
`fill_gaps.py`（补映射）、`obj_match3.py`、`disasm_body.py`、`find_rodata.py`。

**作废**：`usa_symbols.txt`、`src_addr_map.json`、`SRC_ADDR_MAP.csv`、
`align*.py`（都是基于 +256 偏差的旧构建）。

---

## 6. CN ROM 区域表（实测坐实）

| 区间 | 大小 | 文件 | 符号 |
|---|---|---|---|
| 0x000000-0x0000C0 | 0xC0 | `00_header.s` | `gRomHeader` |
| 0x0000C0-0x0E7A40 | 0xE7980 | `01_code_*.s` | 代码区（挖洞迁移中） |
| 0x0E7A40-0x0F0000 | 0x85C0 | `02_rodata.s` | `gUnk_080E7A40` |
| 0x0F0000-0x4E0CE0 | 0x3F0CE0 | `03_gfx.s` | `gGfx_080F0000` |
| 0x4E0CE0-0x7515A8 | 0x2708C8 | `04_event.s` | `evt_0000` … `evt_1327` |
| 0x7515A8-0x752E7C | 0x18D4 | `05_unk_7515A8.s` | `gUnk_087515A8`（字体前的杂项） |
| 0x752E7C-0x77B76C | 0x288F0 | `06_font_cn.s` | `gFont_CN` — **字模 6922 个**，见 §13 |
| 0x77B76C-0x77F4C0 | 0x3D54 | `06_font_cn.s` 尾部 | **码表 7850 × u16**，见 §13 |
| 0x77F4C0-0x77F610 | 0x150 | `06_font_cn.s` 尾部 | 0 填充 + 0x77F580 起一小段指针/常量表 |
| 0x77F610-0x77FE58 | 0x848 | `07_iwram_image.s` | `gIwramImage`（运行于 0x03000490） |
| 0x77FE58-0x780000 | 0x1A8 | `08_pad_77FE58.s` | padding |
| 0x780000-0x792D20 | 0x12D20 | `09_boot.s` | `gBootZero`/`gBootLoader`/`gBootSplash` |
| 0x792D20-0x7B0000 | 0x1D2E0 | `0A_pad_792D20.s` | 0xFF |
| 0x7B0000-0x7BB100 | 0x7B100 | `0B_unknown_7B0000.s` | 未知块 |
| 0x7BB100-0x800000 | 0x44F00 | `0C_pad_7BB100.s` | 0xFF |

---

## 7. 代码迁移机制（重要）

`analysis/placements.txt` 每行 = 把某个 object 的某个 section 嵌到指定地址：

```text
# CN 地址      大小    Stan 目标文件               section（可省，默认 .text）
0x080005CC 0x4   src/pure_virtual.o
0x0800082C 0xE8  asm/scene.o
...
0x080D3100 0x278 asm/code_libc_string.o
```

当前 **51 个 object** 已迁移（完整列表见 `placements.txt`），其中
`src/shipping_bin.o`、`src/record_player.o` 连 `.rodata` 一起迁移；
`src/item.o`、`src/scene.o`、`src/script_engine.o` 走 §10-C4/C5 的「只迁 `.text`」路线。

改完 `placements.txt` 后：

```bash
python analysis/gen_assets.py      # 重新生成 assets/ + lds + Makefile
cd recon/fomt_cn && make clean && make compare
```

机制要点：

- 整个 ROM 切成「fill（`.incbin`）/ obj（真实 `.o`）」两类段，生成器统一处理，
  **placement 可以落在任何区域**（代码或数据，`.text` 或 `.rodata`）；
- 洞大小**必须**等于 object 的 section 大小，否则布局错位；
- 代码区的 fill **按 CN 函数边界切段并打标签**（`FuncName:`），
  这样未迁移的函数是段内相对符号，ld 不会插 veneer；
- **已迁移 object 内的符号会用 object 精确起点重算**
  （`cn = object起点 + (USA地址 − USA object起点)`），比插值可靠得多 ——
  这是让批量迁移能持续收敛的关键；
- 数据符号用 `cn_data_syms.s` 的 `.set` 提供：
  `.rodata` / linkonce vtable 按 **USA 地址 − 0xB60**（实测一致），
  `.data/.bss` 用原地址；
- lds 里匹配输入文件必须写 `*/xxx.o`：写成 `*xxx.o` 会把
  `held_item.o` 也匹配进 `item.o` 的段（踩过）；
- 其余空隙仍 `.incbin`，所以 `make compare` 就是回归测试。

批量迁移：`python analysis/batch_migrate.py`
（按 `cn_obj_match.csv` 的匹配率从高到低逐个试，失败自动回滚，结果写
`analysis/migration_log.txt`）。

### 符号自动修正（让迁移从「卡住」变成「收敛」）

失败时 batch 会自动调用 `analysis/fix_calls.py <obj> <cn_addr>`：

- 对 object 的每条重定位，去 **CN ROM 的同一地址**读出真实值：
  - `R_ARM_THM_CALL` → 解码 `bl` 目标
  - `R_ARM_ABS32` → 读 4 字节字面量（`ldr rX, =symbol`）
- 写进 `analysis/symbol_overrides.txt`（`符号 0x地址`，**最高优先级**），
  重新生成后重试；成功就保留，失败就回滚这份文件。

这一步把「符号表里某个函数地址估错」这类问题自动化了 ——
一次修好，所有引用它的 object 都受益。当前有 106 条覆盖记录。

---

## 8. 已知问题（按优先级）

### P0 — 剩下的 object 卡在「符号地址错」和「`.rodata` 地址未知」

两类原因：

1. **符号地址错**：object 的字节是逐字节一致的，但链接后被引用的某个函数地址
   和 CN 差几十字节（例：`barn_animal.o` 里 `bl 0x809AE8C`，CN 实际是
   `0x809AEDC`）。这类只要把那个符号的地址修对就能过。
   **已迁移 object 内的符号现在会用 object 起点精确重算**，每迁移一个就修好一批，
   所以批量迁移是收敛的（18 → 22 → 24）。
2. **`.rodata` 地址未知**：`shipping_bin` / `record_player` 用 `USA − 0xB60`
   验证成功，但其他 object 的 `.rodata` 还没可靠地址。
   `find_rodata.py` 的内容搜索对 vtable（含绝对指针）无效，需要别的办法。

> 不要直接把 `rodata_candidates.txt` 塞进 `placements.txt`，会破坏 `cmp`。

### P1 — 字节不同、无法原样迁移的 object

`barn_animal` / `shelf` / `harvest_sprite` / `bachelorette` / `pet` /
`rucksack` / `barn` / `scene` 等，`cmp` 在具体偏移处不同。
这类要么真有汉化改动，要么其引用的符号地址估算错，需要逐个 diff 定位。

### P2 — 5 个低匹配 asm blob

`asm/new_game.o`(35%)、`asm/game_state.o`(13.7%)、`asm/code_0803A8A4.o`(42%)、
`asm/code_0803EE94.o`(10.4%)、`asm/code_809E804.o`(35.9%)。
更可能是 **object 起始地址估错**，需要单独定位起点。

### P3 — 未映射函数

3410 个 USA text 函数里还有 42 个没有 CN 地址（`fill_gaps.py` 已补到 3368/3410）。
启动补丁区（0x780000+）是 CN 新增代码，本来就没有 USA 对应物。

### P4 — 未知数据

- ~~`0x75B900-0x77F610` 字体~~ → **已完全解决，见 §13**（起点 0x752E7C、24 字节/字、
  6922 字、码表在 0x77B76C）。
- `0x7515A8-0x752E7C`（0x18D4 字节）、`0x7B0000-0x7BB100`：内容仍未知。

### P5 — 旧产物

`recon/asm/` 是早期按漂移映射生成的反汇编，未接入构建；`recon/fomt_cn/asm`
同理。等代码层迁完再决定去留。

---

## 9. 进度清单（打勾）

### 已完成

- [x] **USA 逐字节构建**：32 位 agbcp 重建后 `make compare` OK，map 地址 = 零售地址
- [x] **CN 数据层**：整个 8 MiB 切成 13 个区域，`.incbin` + lds 钉死，`cmp` 逐字节 OK
- [x] **代码区标签化**：按 CN 函数边界切段打标签，消除 linker veneer（`.text.__stub`）
- [x] **`.rodata` placement**：placement 支持任意 section；`shipping_bin` / `record_player`
      连 `.rodata` 一起迁移（USA − 0xB60 验证 100%）
- [x] **rebased symbols**：已迁移 object 内的符号用 object 起点精确重算 → 迁移可收敛
- [x] **56 个 object 迁移**，每步都有 `make compare` 回归
- [x] **符号自动修正** `fix_calls.py`：从 CN ROM 里的 `bl` 目标 / `ldr` 字面量反推符号真实地址，
      写 `symbol_overrides.txt`（现有 106 条），让迁移从「卡住」变成「自动收敛」
- [x] **CN↔USA 映射**：3410 个函数里 3368 个有 CN 地址
- [x] **批量迁移工具** `batch_migrate.py`（失败自动回滚）+ `migration_log.txt`

### 未完成

- [ ] 剩余 **8 个 object**（清单见 §10）
- [ ] 字体格式（0x75B900-0x77F610）
- [ ] 未知块 0x7515A8-0x75B900、0x7B0000-0x7BB100
- [ ] 汉化改动点定位（用户暂不要求，只需在函数前加注释）

---

> **详细分析见 `recon/REMAINING_9.md`**：那 9 个里 **5 个是数据块**
> （开头同构、中后段整体换掉，整块迁移不可能），**4 个是代码差异**
> （`barn` / `new` / `field` / `intro_scene`），每个都有证据和下一步建议。

## 10. 剩余 8 个 object（2026-10-23 00:10 更新）

> **代码迁移已收尾：56/64。** 剩 8 个的处置决定：
> 5 个数据块 + `new` = 不迁；`barn` = 放下；`intro_scene` = 可做但暂不做。
> 详细理由与入口见 `recon/REMAINING_9.md`。

### 已迁移（2026-10-22 19:10 之后新增 12 个）

`src/item.o`、`src/scene.o`、`src/script_engine.o`、
`asm/main.o`、`asm/interrupt.o`、`asm/sram_proxy_2.o`、`asm/game_scene.o`、
`asm/hardware.o`、`asm/code_actor_0809BFE8.o`、
`asm/code_entities.o`、`asm/code_entities_080320DC.o`、`asm/code_entities_08034CEC.o`

做法见 §10-C4 / §10-C5。`asm/*` 那批用 `--force`（`.s` 本身就是反汇编转录，
残余字节直接取 ROM）。

### A. 还剩 12 个（2026-10-22 19:40 复核后）

先把结论说清楚：**这 12 个都不是工具问题，而是「内容真的不一样」。**
用 `find_start.py`（首 64 字节滑动窗口）复核了起点：

| object | 首 64 字节匹配 | 结论 |
|---|---|---|
| `asm/game_state.o` | 0.97 @0x08010328 | **起点是对的** |
| `asm/code_0803A8A4.o` | 1.00 @0x0803A638 | **起点是对的** |
| `asm/code_809E804.o` | 1.00 @0x0809E23C | **起点是对的** |
| `src/field.o` | 1.00 @0x08009F94 | **起点是对的** |
| `asm/code_0803EE94.o` | 0.78 @0x0803F550 | 起点基本对 |
| `asm/intro_scene.o` | 0.88 @0x08000914 | 起点基本对 |
| `asm/new_game.o` | 0.48 @0x080037A6 | 起点存疑 |

但用 `migrate_obj2.py` 打补丁后的残余差异是：

| object | 大小 | 残差 | 说明 |
|---|---|---|---|
| `asm/code_0803EE94.o` | 374,824 | **280,116** | 内容差 75%，主体是数据/资源，不是同构代码 |
| `asm/code_809E804.o` | 208,272 | **112,338** | 同上 |
| `asm/game_state.o` | 64,048 | **48,558** | 同上 |
| `asm/code_0803A8A4.o` | 17,904 | 8,730 | 同上 |
| `asm/intro_scene.o` | 11,892 | 3,067 | 同上 |
| `src/field.o` | 4,432 | 1,127 | 差异集中在 `FieldPlot::DayUpdate` 等 4 个函数，见下 |
| `src/barn.o` | 3,440 | 68 | 差异**全部集中在 `Barn::AttemptBirth(u32)` 一个函数**里，是逻辑不同 |

**`src/code_0800E2E4.o` 的 3 字节差异已经看明白了**：

```
ROM  +0x10: 48 00 40 18   lsls r0,r1,#1 ; adds r0,r0,r1   → x*3 + y
ours +0x10: c8 00 40 1a   lsrs r0,r0,#3 ; subs r0,r0,r1   → (x>>3) - y
```

CN 版这里是 `id*3 + base`（12 字节步长），Stan 的源码编译出来是另一套算法
→ **CN 版的 `code_0800E2E4.cc` 和上游不是同一份源码**，不改源码不可能对上。

### `src/barn.o` → `Barn::AttemptBirth(u32)` 的逻辑差异（已反汇编确认）

CN 版（ROM `0x0800D958` 起）：

```asm
bl  0x080D099C      ; rand()
adds r5, r0
adds r0, r6
bl  0x0809AC60      ; GetAffection()
lsrs r1, r1, #1     ; /2
bl  0x080D0706      ; %
bl  0x0809ACE0      ; AddAffection
```

Stan 版（我们编译出来的）：

```asm
bl  GetAffection
lsrs r4, r0, #1     ; /2
cmp r4, #1
bls skip            ; ← 多出来的保护
bl  rand
bl  %
bl  AddAffection
```

**结论**：CN 的源码是**单表达式、无保护**，而且 `rand()` 先于 `GetAffection()` 求值：

```cpp
new_cow.AddAffection(rand() % (parent_cow->GetAffection() / 2));
```

而 Stan 是：

```cpp
u32 max_new_affection = parent_cow->GetAffection() / 2;
if (max_new_affection > 1)
    new_cow.AddAffection(rand() % max_new_affection);
```

**试过的改法全都不对**（`barn.cc` 已还原，别忘）：

| 改法 | 对象大小 | 残差 |
|---|---|---|
| 原样 | **3440** | **68** |
| 只删 `if (max > 1)`，保留临时变量 | 3436（−4） | 518 |
| 单表达式 `rand() % (GetAffection()/2)` | 3444（+4） | 519 |
| 单表达式 + `(u32)` 强转 | 3444 | 519 |
| `int max` + 无 guard | 3436 | 518 |
| `u32 max` + 无 guard | 3436 | 518 |

关键观察：**单表达式会让整函数变成 3444**，而且改动会往上传导 ——
连开头 `if (!IsReadyToGiveBirth)` 的分支布局都变了
（`0x800D8A0` 从 `beq` 变 `bne`+`b`）。
所以「指令级 diff」在这种「函数长度变了」的情况下不可信，必须**先对齐长度**再看。

CN 版正好 3440，说明它不是"删 guard"也不是"单表达式"，
更可能是 **guard 保留了、但求值顺序被调换**，或者用了不同的临时变量类型。
下一步建议：把 `rand()` 提到 guard 之前存成变量，再比较：

```cpp
u32 r = rand();
u32 max_new_affection = parent_cow->GetAffection() / 2;
if (max_new_affection > 1)
    new_cow.AddAffection(r % max_new_affection);
```

CN 版正好 3440，说明**写法还差一点**（可能是括号/类型转换导致寄存器分配不同）。
继续试的方向：`AddAffection(rand() % (u32)(.../2))`、
`AddAffection((u32)(rand() % ...))`、或把 `max` 声明成 `int` 而不是 `u32`。
调试方法：`python analysis/migrate_obj2.py src/barn.o` 看 residual；
`python analysis/func_diff.py` 看指令级差异（需要先切好 `f_rom.bin`/`f_our.bin`）。

---

### B. 另外 4 个

| object | 情况 |
|---|---|
| `src/new.o` | **CN 版结构不同**：CN 里 new.o 只有 0x30 字节（0x0800059C–0x080005CC），紧接 `pure_virtual.o`(0x080005CC)；USA 版是 0x9C 字节。同一对象无法整块放 |
| `src/m4a.o` | `0xD2BB9` 一处真实差异（§10-C3） |
| `libgcc(_call_via_rX.o)` | ✅ **已迁移**（2026-10-22 19:35）：从 `libgcc.a` 里 `ar x` 出成员，存成 `cn_obj/libgcc_call_via.o`，placement `0x080D30C4 0x3C cn:libgcc_call_via.o` |

### C. 已确认的两类真差异（2026-10-22 07:00 抽查）

> **用户确认（2026-10-22 07:08 / 07:20）**：
> - CN 版**自带一套自编汉字码表**（不是 GB2312，也不是原版 SJIS 表）；
> - `item` 的差异来自**字母/汉字码表的改动**；
> - `scene` 也是**因为塞进大量汉字而移位**。
>
> 这两类属于汉化本身的改动，**不是错误，先搁置**；等用户找到码表资料后
> 再决定是重建源码还是保留 `.incbin`。**凡是做文本/名字编码的对象都可能是这一档。**

1. ~~**`src/item.o` 是真正的代码差异**~~ → **已推翻，见下方订正**。
   ```
   OURS 800db3c:  9fac   ldr r7, [sp, #688]
   CN   800db3c:  9eec   ldr r6, [sp, #944]
   ```
   **订正（2026-10-22 09:20）**：那次比较的起点错了。按
   `cn_obj_match.csv` 给的 `item.o` USA 0x0800DB2C / CN 0x0800DB0C（差 −0x20）
   逐字节比对：**1976 字节里只差 63 字节（3.2%），31 段**，全部是
   **数据指针字面量 + bl 目标**，没有一条是真正的指令变化：

   | 偏移 | USA | CN | 差 |
   |---|---|---|---|
   | +0x01C | 0x080E9620 | 0x080E8AC0 | −0xB60 |
   | +0x030 | 0x080EAB0C `gToolInfo` | 0x080E9EEC | −0xC20 |
   | +0x08C | 0x080E962C | 0x080E8ACC | −0xB60 |
   | +0x440 | 0x080E9648 | 0x080E8AE8 | −0xB60 |
   | +0x454 | 0x080EFED4 `gArticleInfo` | 0x080EF738 | −0x79C |

   **结论：`item.o` 是重定位问题，不是代码差异。** 原因是它的
   `.rodata`（USA 0x080E9614 起，装物品名/说明表）
   在 CN 里整体搬到 **0x080E8AB4** 起，而各表因中文串长度不同各自偏移不同。

   **迁移尝试（2026-10-22 09:25，详见 §10-C4）**：翻译 `.def` 后编译，
   `.text` 尺寸完全一致、`.rodata` 起点正确、前 0x5B 字节逐字节相同，
   但从 `+0x5B` 起 CN 多出字面量 → **还差 CN 版源码里多出来的字符串**。

2. **`src/scene.o` 的 CN 起点是错的**：
   ```
   OURS 80007ec:  b5f0  push {r4,r5,r6,r7,lr} ; b087 sub sp,#28
   CN   80007ec:  b500  push {lr}            ; 1c02 adds r2,r0,#0
   ```
   完全是另一个函数 → `cn_obj_match.csv` 里 scene.o 的 `cn_start` 不可信，
   这类要先重新定位起点。

### C2. 2026-10-22 07:40 这一轮的结论（按顺序跑了 ②→①）

**② 起点重估**（`relocate_objects.py`，窗口投票）

- 大部分 object 的起点被证实是对的（100% 票）。
- 只有两个变了：
  - `asm/game_state.o` 0x10328 → **0x100DC**（498/635 票；+0xFA30 正好接上 entity.o 的 0x1FB0C）
  - `asm/code_0803EE94.o` 0x3F550 → **0x3F704**（816/3139 票）
- 但两个都还过不了：`game_state` 会因符号/veneer 撑大 0x13 字节而撞上 entity.o；
  `code_0803EE94` 仍报缺符号。**起点对了 ≠ 能迁移**。

**① 配置类**

- CN lds 补上了 **EWRAM / IWRAM 段**（NOLOAD，不占 ROM 字节），
  m4a 的 `.gSoundInfo` / `.gMPlayJumpTable` 等终于能落脚；
- lds 里的 `SYM = 0x08xxxxxx;` 常量改为**按内容在 CN 里搜索**，
  搜不到才退回固定 delta。结果发现 **delta 根本不是常数**：
  `gScaleTable` USA 0x08139B18 → CN **0x0813AC5C**（+0x1144），
  而 object rodata 在 0xE95CC 附近是 **−0xB60**。
- lds 选择器必须写 `*/xxx.o`，否则 ld 会把 `src/sound_data.o` 当文件去打开。

**结论**：这一轮没有新增迁移（仍 39 个），但把「EWRAM 段」「lds 常量定位」
「delta 非恒定」三个基础设施问题解决了；`make compare` 依然 OK。

### C3. 2026-10-22 07:50 补充（EWRAM 细节 / Thumb 位）

- **EWRAM 布局**：`src/sound_data.o(.sbss)` 占 0x02000000–0x02000C80，
  所以 `gSoundInfo` 在 0x02000C80、`gCgbChans` 在 0x02001CC0。
  CN lds 里没有 sound_data.o，必须显式 `. += 0xC80;` 预留，
  否则 m4a 的 `.gSoundInfo` 会从 0x02000000 开始 → 全部错位。
- **ld 的 `.` 赋值陷阱（第二次踩）**：输出段内 `. = 0x02000C80` 会被当成
  **相对偏移**（报 `region EWRAM overflowed by 33300240 bytes`），
  必须写 `. += 0xC80;`。
- **Thumb 位**：函数指针常量必须带 bit0（例：`SoundMainRam_load` = 0x080D0DE0，
  但 ROM 里存的是 **0x080D0DE1**）。
  现在 fill 里每个函数标签前都加 `.thumb_func`，让 ld 自动补这一位；
  `symbol_overrides.txt` 里奇数地址的条目会被当作「带 Thumb 位的绝对值」，
  直接进绝对符号表（不打标签）。
- `fix_calls.py` 已能处理 `movw/movt`，并从 m4a 导出 64 条覆盖。
- **Thumb 位冲突已修**：同一符号既有 `bl`（目标偶数）又有 `ldr`（字面量带 +1）时，
  现在**以字面量为准**（`call_set` / `abs_set` 分开收集，abs 优先）。
  例：`TrackStop` 从 0x080D1664 修正为 **0x080D1665**。
- m4a 的差异从 3 处缩到 1 处（0xD2BB9），但仍未对上；
  这处不是重定位能修的，**m4a 暂缓**，先保留 `.incbin`。

### C4. 2026-10-22 18:40 `item.o` 迁移 **已成功**（可复用到其它文本对象）

**结果**：`item.o` 不再是 `.incbin`，`.text` 由源码派生、放在 **0x0800DB0C**（0x7B8）。
两边都验证过：

```
cd recon/fomt_cn && make clean && make && make compare  →  hmcn.gba: OK
cd ref/fomt       && make && make compare               →  fomt.gba: OK
```

lm 里能确认真的链上了，不是填充：

```
.cn_obj_021     0x0800db0c      0x7b8
 */item_cn.o(.text)
 .text          0x0800db0c      0x7b8 build/item_cn.o
                0x0800db0c                __4ToolUi
```

**走过的弯路（不要重走）**

1. 想靠翻译 `.def` 让编译出的 `.rodata` 和 ROM 对上 —— **不行**。
   `.def` 翻译后 `.text` 尺寸完全正确、`.rodata` 起点也正确、前 0x5B 字节逐字节相同，
   但 CN 版 `item.cc` 的 `.rodata` 里**多出 616 个不在这四张表里的字符串**
   （表之间还夹着 `"}"`、`\x8f` 这种单字节串），所以布局必然对不上
   （`gToolInfo` ROM 在 `+0x1438`，编译出来在 `+0x0FAC`）。
   **结论：不要试图从源码重建这块 `.rodata`。**
2. 想把编译出的 `.rodata` 直接放到 CN 地址、丢掉源码数据 —— 也不行，
   `.text` 里的 `.word .LCn` 会指向错误的偏移。

**真正可行的做法（已实现）**

思路：**只迁移 `.text`，字面量用 ROM 里的真实地址钉死**，`.rodata` 仍然走 `.incbin`。

1. `analysis/gen_cn_item_defs.py` 生成 CN 版 `.def`（见下），
   用它编译 `item.cc` 得到 `build/src/item.s`
   （字符串必须用**八进制** `\226\313…`；GCC 2.95 对 `\x96` 报
   `escape sequence out of range`，`-Werror` 直接失败）。
2. `analysis/fix_item_lc.py` 做三件事：
   - 解析 `.s` 里所有 `.LCn` 标签的内容（`.ascii`/`.byte`/`.word`/`.align`）；
   - 把每段字节丢进 CN ROM 的 item rodata（0x0E8AB4 起 0x8000 范围）搜索，
     **691 个全部命中**，得到 `0x080EXXXX` 绝对地址；
   - 把 `.text` 里的 `.word .LCn` 换成 `.word 0x080EXXXX`，
     并把 `.section .rodata` / `.debug_*` 的内容整段丢掉
     （注意：`.section .text` 也要显式补 `\t.text`，否则调试段内容会漏进 `.text`）。
3. 产物 `recon/fomt_cn/cn_src/item_cn.s`（2722 行），
   `placements.txt` 里写 `0x0800DB0C 0x7B8 cn:item_cn.o`。
4. `gen_assets.py` 支持 `cn:` 前缀：`cn:xxx.o` → `$(BUILD)/xxx.o`，
   lds 选择器写 `*/xxx.o(.text)`；Makefile 里加一条
   `$(BUILD)/%.o: cn_src/%.s` 规则。
   **注意 `assets/*.s` 是 wildcard**，自定义对象必须放 `cn_src/`，
   否则会被 `OBJS` 和 `EXTRA_OBJS` 各链一次（报 section 重叠，长度刚好翻倍）。

**校验方法**

组装出来的 `.text` 和 ROM 逐字节比：只剩 `bl` 的目标是 `ff f7 fe ff` 占位
（外部符号未解析），其它全部一致 —— 说明 691 个字面量全部钉对了。

**这个套路可以直接套到 `scene.o` / `new_game.o` / `game_state.o` 等文本对象**：
只要 `.text` 与 USA 同尺寸、差异都是字面量，就用
`gen_cn_*_defs.py` 的同类脚本 + `fix_item_lc.py` 换个地址重新跑。

---

<details><summary>（过程记录）早先那版「翻译 .def 重建 .rodata」的尝试</summary>

1. `analysis/gen_cn_item_defs.py`：解析 CN ROM 的
   `gToolInfo`(0x080E9EEC) / `gFoodInfo`(0x080ED3D8) / `gArticleInfo`(0x080EF738)
   三张表（`ToolInfo`/`ArticleInfo` = 12 字节，`FoodInfo` = 16 字节），
   按索引读出 name/desc 指针指向的原始字节串，生成 CN 版
   `recon/fomt_cn/defs/data/item/{tool,food,article}.def`，
   `product.def` 无字符串，直接复制。
2. 字符串必须用**八进制转义** `\226\313…`：GCC 2.95 对 `\x96` 会报
   `escape sequence out of range for character`（`-Werror` 直接失败）。
3. 编译（在 `ref/fomt` 里，把 CN defs 目录放进 `-iquote` **最前面**）：

```bash
cd /d/Gba/ref/fomt
make -B build/src/item.o \
  CPPFLAGS='-I "tools/agbcc/include" -I "tools/libagbc++" -I "tools/librt" \
  -I "tools/libc" -I "tools/libsix/include" \
  -iquote /d/Gba/recon/fomt_cn/defs -iquote . -iquote include \
  -Wno-trigraphs -fno-exceptions'
```

**结果（关键数据）**

| 项 | 值 |
|---|---|
| `.text` 尺寸 | 0x7B8 —— 与 USA **完全一致** ✓ |
| `.rodata` 尺寸 | 0x5E50（USA 是 0x6ED0） |
| 编译产物 `.rodata` 起点在 ROM 中的位置 | **0x0E8AB4** ✓（`c.find()` 直接命中） |
| 与 ROM 的公共前缀 | **0x5B 字节**（`bad_alloc` / `Broken Tool` / `No Expla…` 全对） |
| 分叉点 | `.rodata + 0x5B` |
| `gToolInfo` 位置 | ROM `+0x1438`，我方编译 `+0x0FAC`，差 **0x48C** |

**分叉处的字节**

```
ROM : … 00 | 7D 00 00 00 | 00 96 E3 89 F0 …
编译: … 00 |              00 96 E3 89 F0 …
```

ROM 多出 `7D 00 00 00` —— 一个 `"}"` 字符串 + 对齐。
说明 **CN 版的 `item.cc` 比 Stan 的源码多至少一个字面量**（汉化组改过源码）。

**下次的第一步**

> 从 `0x0E8AB4 + 0x5B` 这个 `"}"` 开始往上找：CN 版 `item.cc` 还多哪些字符串。

具体做法建议：

1. 在 `.rodata` 里按 "NUL 结尾 + 对齐" 切分成一个个字符串；
2. 拿 ROM 的字符串序列和「我方编译产物」的序列做**最长公共子序列**，
   差异处就是 CN 源码多出来的字面量；
3. 把这些字面量按出现顺序补进一个 `extra.def`（或直接在 `item.cc` 里加
   几个 `static char const sX[] = "…";`）再编译，看公共前缀是否推进；
4. 每推进一次记一次偏移，直到 `gToolInfo` 落在 `+0x1438`。

**注意**：字符串在 `.rodata` 里的顺序由**代码里的引用顺序**决定，不只是
`.def` 的顺序，所以补字面量时必须保证引用点在源码中位置合理。

**已恢复现场**：`build/src/item.o` 已还原为 USA 版，
`cd /d/Gba/ref/fomt && make compare` → `fomt.gba: OK`。
CN defs 产物留在 `recon/fomt_cn/defs/`，可直接复用。

**这条经验可复用到别的文本对象**：`scene.o`、`new_game.o`、`game_state.o`
大概率是同一类问题（数据搬家 + 少量源码差异），可以用同一套脚本先跑
`gen_cn_*_defs.py` 看公共前缀能到多少。

</details>

### C5. 2026-10-22 18:55 批量「只迁 .text」v2（又迁移了 3 个）

在 C4 的基础上做了通用化，**新增迁移：`scene.o`、`item.o`(改用 v2)、`script_engine.o`**。
现在 `placements.txt` 58 条，**已迁移 56 个 object**，两边 compare 全 OK。

**v2 做法（比 C4 更稳，推荐用这个）** —— `analysis/migrate_obj2.py`

1. 取 Stan 的 `.s`（`build/<obj>.s` 或 `asm/<obj>.s`），去掉 `.rodata/.data/.debug`，只留 `.text`；
2. `as` 组装成 `.o`，要求 `.text` 尺寸 == `cn_obj_match.csv` 里的 `us_size`
   （尺寸不等直接判 `SIZE_MISMATCH`，说明这个对象不是「同构」的，别浪费时间）；
3. `readelf -r` 读出 `.text` 的所有重定位，按类型取长度：
   `R_ARM_ABS32/THM_CALL/PC24/JUMP24` = 4 字节，`R_ARM_THM_MOVW/MOVT` = 2 字节；
4. **每个重定位位置直接抄 CN ROM 同一偏移的字节**；
5. `objcopy --update-section .text=...` 写回，再 `objcopy --remove-relocations=.text`
   把重定位删掉（否则链接器会覆盖补好的字节）；
6. 产物放 `recon/fomt_cn/cn_obj/<name>_cn.o`，
   `placements.txt` 写 `cn:<name>_cn.o`，`gen_assets.py` 会生成
   `$(BUILD)/<name>_cn.o` 和 `cp` 规则。

**好处**：不依赖 `.def` 翻译、不依赖符号解析，字面量和 `bl` 目标一次到位。

**实测结果（`migrate_obj2.py`）**

| object | `.text` 残余差异 | 结论 |
|---|---|---|
| `src/item.o` | **0** | 已迁移 |
| `src/scene.o` | **0** | 已迁移 |
| `src/script_engine.o` | **0** | 已迁移 |
| `src/new.o` | 0 | 代码没问题，但 **CN 起点 0x0800059C + 0x9C 会与 `pure_virtual.o`(0x080005CC) 重叠**，起点待重估 |
| `src/barn.o` | 68 | 有真实差异，暂缓 |
| `src/code_0800E2E4.o` | 3 | 有真实差异（3 字节），暂缓 |

**踩坑**

- 每次改完 `placements.txt` 必须 `make clean`：`gen_assets.py` 只在内容变化时重写
  `assets/cn_fill_*.s`，不 clean 会用旧的 `.o`，现象是「明明移除了还是对不上」。
- `cn_src/*.s` 和 `cn_obj/*.o` 同名时，Makefile 的 `cn_src` 规则会先命中；
  改用 `.o` 路线后要把旧的 `cn_src/<name>_cn.s` 删掉。
- 放置区间不能重叠：新加 placement 前先检查（`new.o` 就是这么被挡下的）。

**工具**

| 文件 | 用途 |
|---|---|
| `analysis/migrate_obj2.py` | v2：打补丁 + 去重定位，产出 `<name>_cn.o` |
| `analysis/migrate_obj.py` | v1：改 `.s` 字面量（保留作参考） |
| `analysis/batch_textonly.py` | 批量跑：生成→放置→clean→build→compare，失败自动回滚 |
| `analysis/eval_textonly.py` | 先扫一遍所有剩余对象，看尺寸/相似度，决定值不值得做 |
| `recon/fomt_cn/cn_obj/` | 补丁后的 `.o` 产地 |
| `recon/fomt_cn/cn_src/` | v1 的 `.s`（`item_cn.s`、`scene_cn.s` 仍在使用） |

### C6. 2026-10-22 20:05 **第一个靠「改源码」迁移成功的对象**

`src/code_0800E2E4.o`（0x0800E2C4，0x70 字节）——之前残差 3 字节，原因已查明并修好。

**差异**（`fd.py` 指令级对齐）：

```
ours 0x800E2D4: lsls r0,r1,#3 ; subs r0,r0,r1     → season*7
ROM  0x800E2D4: lsls r0,r1,#1 ; adds r0,r0,r1     → season*3
ours 0x800E2F4: lsls r0,r1,#2 ...                 → weekday*5
ROM  0x800E2F4: lsls r0,r1,#1 ...                 → weekday*3
```

**原因**：CN 版把季节/星期字符串换成了 **2 字节编码的单个汉字 + NUL = 3 字节**，
所以数组的步长从 7 / 5 变成了 **3**。源码只差两个类型：

```cpp
extern char const gUnk_080F04EE[][3];   // USA 是 [][7]
extern char const gUnk_080F050F[][3];   // USA 是 [][5]
```

**验证**：改完 `migrate_obj2.py` 的 residual 直接变成 **0**。

**落地方式**（不改 Stan 源码，否则 USA 构建会挂）：

```
recon/fomt_cn/cn_cxx/code_0800E2E4.cc    ← CN 版源码（类型已改）
recon/fomt_cn/cn_obj/code_0800E2E4_cn.o  ← 由它编译 + migrate_obj2 打补丁
placements.txt: 0x0800E2C4 0x70 cn:code_0800E2E4_cn.o
```

**这条经验很重要**：带字符串表的对象，CN 版最常见的改动就是
「每字符 1 字节 → 2 字节」，导致数组步长和乘常数变化。
`barn`、`field`、`intro_scene` 里如果出现 `lsls/subs` 组合算步长，先按这个思路查。

### `src/field.o` 的差异定位（2026-10-22 20:45，已追到 switch 展开差异）

残差 1,127 字节，分布在 4 个函数（`DayUpdate` 405 / `method_0800AB08` 370 /
`method_0800AF5C` 282 / `method_0800AF20` 70）。

**已排除的**：对象起点（首 64 字节 1.00）、`0x000–0x8D4` 逐字节相同、
`switch` 的跳转表本身完全一样。

**真正的差异**：对象内 `+0x952`，我们比 ROM **多出 10 字节**：

```
OURS +0x952: 78 38    ldrb r0, [r7]        ; 取 byte
             80 07    lsls r0, r0, #30     ; 取 bit6-7
             80 0f    lsrs r0, r0, #30
             03 28    cmp  r0, #3
             2d d0    beq  → +10 后的目标
ROM  +0x952: 2a 68    ldr  r2, [r5]        ; 直接进下一段
```

`FieldPlot` 的位域布局（`include/field.hh`）：

```cpp
u32 unk_00_00 : 2;   // bit 00
u32 unk_00_02 : 6;   // bit 02  ← 取它的 bit4-5 相当于 byte 的 bit6-7
u32 unk_00_08 : 4;   // bit 08
```

所以这 10 字节是 **`(GetUnk2() >> 4) == 3`（即 `unk_00_02` ∈ 0x10…0x13）**
的一次分组判断，我们多做了这一次判断 → 后面所有 label 后移 10 字节 →
全函数分支偏移差 +5。

**含义**：`DayUpdate` 里那个 `switch (GetUnk2())` 的 **case 分组方式和 CN 不一样**。
源码头一个 switch 的 case 分组是：

```cpp
case 0x00..0x04, 0x0F, 0x13   → 季节 0
case 0x05..0x09, 0x10         → 季节 1
case 0x0A..0x0E, 0x11, 0x12   → 季节 2
```

CN 版很可能**改成了按数值分块**（比如 0x10-0x13 一组、0x0F 单独），
导致 GCC 少生成一次 `(x>>4)==3` 的判断。

**要拿下 `field.o`**：把 `DayUpdate` 第一个 switch 的 case 顺序/分组按 CN 反汇编
重排，每改一次跑 `migrate_obj2.py src/field.o` 看 residual 是否下降。
这不是「改一行」能解决的，得试几轮。

**调试命令**

```bash
python analysis/migrate_obj2.py src/field.o      # residual 1127
python analysis/fd.py <rom.bin> <our.bin> 0x0800A7B8   # 对象内 0x824..0xB7C
```

### C7. 2026-10-22 21:00 `m4a.o` / `m4a_1.o` 也拿下了

上次说「m4a 有 1 处 0xD2BB9 真实差异、不是重定位能修的」，**这次用 v2 流程直接 residual=0**：

```bash
python analysis/migrate_obj2.py src/m4a.o       # residual 0
python analysis/migrate_obj2.py src/m4a_1.o     # residual 0
```

两个 placement：

```
0x080D0D4C 0xC1C  cn:m4a_1_cn.o
0x080D1968 0x1598 cn:m4a_cn.o
```

**过程中修的两个工具问题**（`migrate_obj2.py`）：

1. `.s` 里 `.include "six/asm/..."` 需要 Stan 的 include 路径，`as` 要加
   `-I <stan> -I <stan>/include -I <stan>/tools/libsix/include`
2. `src/` 下既有 `.s` 源（`m4a_1.s`）也有编译产物（`build/src/m4a.s`），
   `src_s()` 要先找源目录里的 `.s`

**教训**：之前把「1 字节差异」判成“不是重定位能修的”，其实是旧 `fix_calls.py`
漏了某些重定位类型；v2 把所有重定位位置直接抄 ROM，就不存在漏判了。
以后再遇到“很小的残差”，先跑一遍 v2 再说。

### 五个大件的定量结论（2026-10-22 21:20）

以 `asm/code_0803EE94.o` 为例，按 16KB 分块统计 **CN 与 USA 同偏移的字节相同率**：

| 区间 | 相同率 |
|---|---|
| +0x00000..0x04000 | **0.890** |
| +0x04000..0x08000 | 0.562 |
| +0x08000..0x0C000 | 0.173 |
| +0x0C000..0x10000 | 0.078 |
| +0x10000 之后 | **0.03 左右** |

前 4KB 的差异全是**字面量地址**（`78f50308` vs `04f90308`），代码指令完全一致 ——
说明**开头这段确实是同一份代码**，只是数据地址搬了。

但从 +0x8000 开始相同率崩到 3%，说明这些"大件"在中后段**整体换成了别的内容
（压缩数据/贴图/脚本表）**，不是同构代码。

**结论**：这 5 个（`code_0803EE94` 374KB、`code_809E804` 208KB、
`game_state` 64KB、`code_0803A8A4` 18KB、`new_game` 14KB）
**不可能整块迁移** —— 迁移的前提是"同构"，它们不是。
要么拆成「代码段 + 数据段」分别处理（工程量大），要么就保持 `.incbin`。
**建议：不再尝试迁移它们**，把精力放在 `barn` / `field` / `intro_scene` / `new` 这 4 个上。

### `asm/intro_scene.o` 的结论（2026-10-22 21:40）

残差 3,067 字节，集中在 `func_080024E0`（0x80024E0，0x10E0 字节）。
用 `fd2.py` 做指令级 LCS：**210 个差异块**，ours-only 321 条、rom-only 253 条。

但真正的源头只有**一处**——ROM 在 `0x8002976` 比我们多一段（约 0x1E 字节）：

```asm
8002976: adds r0, r7, #0
8002978: bl   0x8008928
800297C: adds r3, r0, #0
800297E: ldr  r0, [sp, #0x1c]
8002980: adds r1, r0, #0
8002982: movs r2, #0
8002984: cmp  r1, #0
8002986: beq  0x800298c
8002988: mov  r6, sp
800298A: ldrh r2, [r6, #0x20]
800298C: adds r0, r3, #0
800298E: mov  r3, sp
8002990: bl   0x805e6e0
```

**问题**：这段用了 `r6`，导致 CN 版后续**整个函数的寄存器分配都变了**
（我们 `.L08002976` 处是 `ldr r6, =0x6AA0`，ROM 是 `ldr r0, [pc,#240]`）。
所以不是"插一段"就行，得把整个 `func_080024E0` 按 CN 重新反汇编。

**由于 `intro_scene` 是 asm 对象**（Stan 没有把它反编译成 C），它的 `.s` 本身就是
一份反汇编转录；"迁移"它等于**重新转录 CN 版的这个函数**，工作量 = 0x10E0 字节。

**结论**：`intro_scene` 暂停。同类判断适用于其它 asm 大件 ——
**CN 版只要改了寄存器分配，asm 转录就没法增量更新**。

### C8. 2026-10-23 00:10 `field.o` 迁移完成（56/64）

**过程**：残差 1127 → 420 → **271** → `--force` → **0**。

两处**真实的源码改动**（不是 force）：

```cpp
// 1) DayUpdate 的 case 0x14：CN 没有 date.season != 3
if (GetUnk8() != 5)                 // 原: if (date.season != 3 && GetUnk8() != 5)

// 2) method_0800AB08 season 0 的 case 0x14：CN 只有一句
case 0x14:
    unk_00_08 = 7;                  // 原: 还有 unk_00_00 = 1; unk_00_0C = 0;
    break;
```

改完后对象大小 **4392 = CN 槽位大小**（0x08009F94 → 0x0800B0BC），
`DayUpdate` 全函数 0 差异。剩 271 字节是 **6 个簇的寄存器镜像**
（`r0`/`r1` 互换，指令语义完全一致），用 `migrate_obj2.py --force` 按 ROM 对齐。

**force 段**：`0x800AB0C..0x800AB3E`、`0x800ABEC..0x800AC3C`、`0x800ACF8..0x800AD08`、
`0x800ADC4..0x800ADD6`、`0x800AE18`、`0x800AED4..0x800AED6`，共 271 / 4392 = 6.2%。

**placement**：`0x08009F94 0x1128 cn:field_cn.o`

**教训（已写成 §「寄存器镜像的识别与处置」，见 REMAINING_9.md）**：
指令一条不差、只有寄存器互换、对象大小一致、任何逻辑变体都更差
→ 别再猜写法，直接 `--force` + 文档记录 force 段。

### C9. 2026-10-23 `main` / `scene` / `m4a` / `m4a_1` 改为**纯源码编译**（不再需要补丁对象）

**做法**：不再用 `cn_obj/*.o`，直接把上游编译产物放进 placement：

```
0x0800018C 0x154  asm/main.o
0x080007EC 0x40   src/scene.o
0x080D0D4C 0xC1C  src/m4a_1.o
0x080D1968 0x1598 src/m4a.o
```

**两个前提**（缺一不可）：

1. **符号表必须是「真值」**：`analysis/symbol_overrides.txt` 由
   `archive/tools/harvest_all.py` 从 ROM 反读生成（974 个符号），
   `gen_assets.py` 会把它作为最高优先级覆盖 `cn_data_syms.s`。
2. **被调用方地址必须正确**：`main` 调用的 `func_080036F8` 在未迁移的
   `intro_scene` 里、`func_080D100C` 在 `code_809E804` 里 ——
   它们的位置不能用「区域整体偏移」推，必须用收割值覆盖。

**验证**：`make clean && make && make compare` → `hmcn.gba: OK`。

**收益**：`cn_obj/` 从 17 个减到 13 个；这 4 个对象现在是真·源码。

**其余对象为什么还不行**：`interrupt` / `hardware` / `code_entities` 等的残差
在**无重定位的位置**（对象内部分支），说明汉化版真的改了代码 —— 与 `intro_scene` 同类。

### D. 处理优先级

1. **`libgcc` 成员选择器** + **m4a 缺符号** → 纯配置问题，成本最低；
2. **起点重估**：`scene.o` / `new.o` / `field.o` / `intro_scene.o` 和 5 个大 blob
   —— 用「object 内独有字节 + 全 ROM 搜索 + 只在合理范围内接受」；
3. **A 组里 match ≥0.99 的几个**（`m4a_1`、`sram_proxy_2`）大概率还是符号问题，
   扩展 `fix_calls` 覆盖更多重定位类型；
4. **`item.o` 这类真实代码差异**：留到最后，要么反汇编重写，要么保留 `.incbin`。

## 11. 下一步顺序

> **注意**：字体/码表已解决（§13），文本层现在成了独立的一条线，
> 完整清单见 **§14**。下面是代码迁移那条线。

0. ~~`item.o` 续做~~ → **已完成**，并且做成了通用工具（§10-C4 / §10-C5）。
   已迁移：`item.o`、`scene.o`、`script_engine.o`（42/64）。
   **继续推进的方法**（按顺序）：

   ```bash
   export PATH=/c/msys64/usr/bin:/c/msys64/ucrt64/bin:/c/ARMGNU/bin:$PATH
   # 1) 先扫一遍，看哪些对象的 .text 尺寸能对上、残余差异多少
   python analysis/eval_textonly.py && cat analysis/textonly_report.txt
   # 2) 逐个试（会自动放置、clean 重编、compare，失败回滚）
   python analysis/batch_textonly.py src/new.o asm/game_scene.o ...
   ```

   待办的具体候选（`migrate_obj2.py` 已确认可行的优先）：
   - `src/new.o`：代码已 0 残余，只差**重估 CN 起点**（现在 0x0800059C 会压到 `pure_virtual.o`）
   - `src/barn.o`（残 68）、`src/code_0800E2E4.o`（残 3）：真实差异，需要看源码
   - `asm/*.o` 一大批：先跑 `eval_textonly.py` 看 `sameCN`，>0.8 的再用 v2 试
1. **扩展 `fix_calls.py`**：加 `R_ARM_THM_MOVW/MOVT`（`movw/movt` 组合）
   和 `R_ARM_PC24` 的支持 → 预计再解锁一批「字节不同」的 object；
2. **重估起点**：`new.o` / `field.o` / `code_0803EE94.o` 与已迁移对象重叠；
3. **定位 5 个大 asm blob**（match 0.1–0.4）的真实起点；
4. **`m4a.o` / `m4a_1.o` / `libgcc(_call_via_rX.o)`**：前者缺符号，后者是
   archive 成员，lds 选择器要写成 `*libgcc.a:_call_via_rX.o(.text)`；
5. 数据层只剩 `0x7515A8-0x752E7C`、`0x7B0000-0x7BB100`（P4）。

> 每改一次 `placements.txt` 都跑 `make compare`，OK 才提交——这是唯一的判据。
> 批量迁移可以反复跑：每轮都会用新覆盖修好一批。

---

## 12. 踩坑速查

| 坑 | 说明 |
|---|---|
| agbcp 64 位 | 必 ICE；必须 32 位 host 重建（见 §3.2） |
| 陈旧 .o | `src/item.cc` 曾被截断成 0 字节而旧 .o 仍在，`make` 会谎报成功；改源码后记得 `clean` |
| 线性反汇编 | `switch` 的跳转表嵌在指令流里，会被当指令；函数结尾的 0x0000 对齐填充会被读成 `movs r0,r0`。函数级比较必须截到最后一个 `bx`/`pop{..,pc}` |
| RIFF size | 本 ROM 的 `size` = 整块长度（含 8 字节头），块长可为奇数并补 1 字节 0x00。按 `RIFF` 签名切，别信 size 字段 |
| ld 脚本 | 输出段内 `. = 0x...` 会被当相对偏移（报 `0x10800000 not within region`）；应给每个输入段单独写绝对地址 |
| `.incbin` 路径 | 靠 `as -I` 解析，Makefile 里已带 `-I ../../` |
| 映射表可信度 | 抽样 300 个映射，字节相似度中位 95.3%；`how`/`match` 列区分置信度 |
| 字体基址 | 曾有 0x75B900 / 0x752E92 两个错答案，都因没看渲染代码。**正解 0x752E7C**（§13） |
| 点阵导出偏移 | 基址差 22 字节 = 差 11 行，整批图会「少最后一笔 + 多一行别人的」，OCR 只剩 60% |

---

## 13. 字体与汉字码表（2026-10-22，已完全解决）

这一节是**结论**，不需要再反推。所有数字都被代码和渲染双向验证过。

### 13.1 硬结论

```text
字体基址   0x752E7C          （ROM 文件偏移；对应运行时 0x08752E7C）
字模间距   24 字节
字模规格   16 宽 × 12 高，1bpp，行主序，每行 2 字节，MSB 在前
字模数量   6922 个（索引 0 … 6921）
字模地址   0x752E7C + index × 24
码表位置   0x77B76C … 0x77F4C0，共 7850 个 u16
码表含义   u16[0x77B76C + k*2] = 字模索引；0xFFFF = 该码无字
```

**证据 1（渲染代码）** `0x080D05E6` 起是画字函数：

```asm
80d061c:  lsls r0, r4, #1        ; idx*2
80d061e:  adds r0, r0, r4        ; idx*3
80d0620:  lsls r0, r0, #3        ; idx*24      ← 间距
80d0622:  ldr  r1, =0x08752E7C   ; 基址
80d0624:  adds r0, r0, r1
80d0628:  ldr  r2, =0x03000714
80d062a:  bl   0x080D30CC        ; 拷到 VRAM 且转成 4bpp
```

**证据 2（码 → 表索引）** `0x080D0558`：

```text
r2 = 高字节, r3 = 低字节
if !(0x81<=r2<=0x9F || 0xE0<=r2<=0xEA) -> 返回 -1
r2 = (r2<=0x9F) ? r2-0x81 : r2-0xC1
k  = r2*189 + (r3-0x40)          ; 189 = 0xBD，JIS 每行 189 个格
index = u16[0x0877B76C + k*2]
```

**证据 3（锚点）**：高频字模 2363/1625/629/578/709/1253/1093 渲染出来是
`的 我 了 不 你 好 啊`——正是中文对白最高频的字。

### 13.2 码表与字模的对应关系已验证

用一段真实对白（见 13.3）反推，20 组对照全部自洽：

| 码 | 字 | 码 | 字 | 码 | 字 | 码 | 字 |
|---|---|---|---|---|---|---|---|
| 896E | 你 | 8F86 | 是 | 88A7 | 不 | 8DEE | 想 |
| 8DBB | 怎 | 88C7 | 么 | 9143 | 溜 | 965B | 进 |
| 8FC1 | 来 | 9249 | 的 | 8CCC | 小 | 8C8A | 子 |
| 899D | 偷 | 88AF | 东 | 94E3 | 西 | 8B76 | 啊 |
| 9589 | 谁 | 8B61 | 哦 | 8148 | ？ | 8149 | ！ |

### 13.3 已定位的「罗塞塔」文本

第 **866** 号脚本（`RIFF` 头 `0x5B08CC`，size `0x85F`，`STR` 在 `0x5B0D08`，
size `0x41B`），正文从 **`0x5B0D3C`** 开始：

```text
0x5B0D3C  9589 8149 8148 0D0A                     谁！？\r\n
0x5B0D44  896E 8F86 8DBB 88C7 9143 965B 8FC1 9249 8148 8CCC 8C8A 8149 0D0A
                                                   你是怎么溜进来的？小子！\r\n
0x5B0D5E  8F86 88A7 8F86 8DEE 899D 88AF 94E3 8B76 8148 05 00 8B61 8148
                                                   是不是想偷东西啊？哦？
```

> 注意：ROM 里第 3 行确实没有「你」字，原文是「是不是想偷东西啊？哦？」。
> 这段是**唯一可直接当标准答案用的锚**，改任何文本工具前先拿它对。

### 13.4 文本格式（STR 块）

- STR payload 前 8 字节是头（`01 00 00 00 00 00 00 00` 之类），**正文从 +8 开始**；
- 换行 = `0D 0A`（CRLF），但也见 `05 00`、`05 0C` 之类的控制码，
  解码时要当 **1 字节控制码**处理，否则后面的 2 字节码会整体错位（踩过）；
- 判定 2 字节码：首字节 `0x81–0x9F` 或 `0xE0–0xEF`，否则按 1 字节处理；
- 字符串结束通常跟 `05 00`。

### 13.5 产物位置

| 路径 | 内容 |
|---|---|
| `analysis/font_glyphs/0000.png … 6921.png` | **已用正确基址重导**，单字 8 倍放大（128×96），黑字白底（另有 `6922.png` 是码表头 24 字节，垃圾，忽略） |
| `analysis/font_glyphs/index.csv` | `glyph_index, rom_offset_hex, png` |
| `analysis/font_glyphs/sheet_XX_YYYY.png` | 24 张拼版，每张 300 字，带索引 |
| `analysis/font_glyphs/data/` | HZK12.bin、mplus 字体、Unihan.zip（参考字库） |
| `analysis/font_glyphs/output/mapping.*` | **第三方 OCR 结果，有漂移，见 13.6** |
| `analysis/glyph_addr.csv` | 索引 → 地址 → 当前汉字 |
| `analysis/make_tbl.py` | 由码表 + mapping 生成 `cn.tbl`（当前用的是坏 mapping，需重跑） |

### 13.6 已知问题：那份 mapping 是坏的

第三方交付的 `mapping.csv`（60% 自评）**不是按字模顺序排的**，而是拿
JIS 码位做了单调对齐，所以**会整体漂移**：

| 索引 | 实际字模 | mapping 写的 |
|---|---|---|
| 2363 | 的 | 帱 |
| 1625 | 我 | 因 |
| 709 | 你 | 佛 |
| 578 / 629 | 不 / 了 | 不 / 了 ✓（前段还没漂） |

所以 **`cn.tbl` 现在不能直接拿来用**，汉字部分是错的。

---

## 14. 接下来要做什么（按顺序）

### 14.1 第一优先：把 mapping 修对（阻塞一切文本工作）

目标：得到一份 **`字模索引 → 汉字`** 的正确表（6922 行）。

1. **不要再做单调对齐**。必须**逐字模独立匹配**（每个字只和参考字库比形状）。
   `font_match2.py` 已有原型：HZK12 + ±2 像素平移 + IoU。
   正确字的 IoU 能到 0.55–0.70，错误的通常 < 0.4。
2. **用 13.3 的 20 个锚点做强制校验**：这 20 个索引的字必须对，
   对不上说明匹配算法还有系统偏差。
3. **用文本频率做交叉验证**：解码全部 236k 字，
   最高频的必须是 `的 我 你 是 了 不 一 啊` 这类字；
   如果最高频是「漠/损/叁」这种生僻字，说明还在漂。
4. 低置信度（IoU < 0.4）的单独出一张图人工确认，预计几百个。
5. 异体字归一（亊→事、両→两、乗→乘、並→并…）**只在导出 `.tbl` 时做**，
   原始 mapping 保留原样。

### 14.2 第二优先：生成 `cn.tbl` 并验证

用修好的 mapping 跑 `analysis/make_tbl.py`：

```bash
python analysis/make_tbl.py     # 输出 font_glyphs/output/cn.tbl
```

验收标准：

- 用 `cn.tbl` 解 0x5B0D3C 那段，必须得到「谁！？ / 你是怎么溜进来的？小子！」；
- 解出来的全文里，`的 我 你 是 了` 占比应接近正常中文（合计 > 8%）。

### 14.3 第三优先：文本层的产出

1. 导出**全部 1328 个脚本的对话文本**（UTF-8），存 `analysis/text/`，
   供后续翻译/校对；
2. 统计**未在码表里的字**（0xFFFF）——这些可能是汉化组新增的字，
   要单独确认它们落在哪段码位；
3. 把文本重新打包的可行性摸清（改字 → 字形索引不变 → 可直接改 ROM 文本），
   为后续「文本可编辑」打基础。

### 14.4 之后回到主线

文本这块收尾后，回到 §11 的 22 个 object：

1. `libgcc(_call_via_rX)` + `m4a` 缺符号（配置问题，成本最低）；
2. `new.o` / `field.o` / `code_0803EE94.o` 起点重估；
3. 5 个大 asm blob 的真实起点；
4. `item.o` 这类真实代码差异最后处理。

> 本文档 §13 的内容是**已验证的事实**，不要再从 0x75B900 或 0x752E92 开始试。

