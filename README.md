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

### 代码区按地址分布（逐段）

代码区里**由源码生成**的段，按地址顺序列出。✅ = 已反编译成 C/C++，⬜ = 仍是汇编，「混合」= 同一文件里两种都有（点开展开）。

| 起始地址 | 大小 | 来源 | 状态 |
|---|---:|---|:---:|
| `0x0800018C` | 340 | `src/main.cc` | C++ |
| `0x080002E0` | 484 | `src/sram_proxy_1.cc` | C++ |
| `0x080004C4` | 216 | `src/interrupt.cc` | C++ |
| `0x0800059C` | 156 | `src/new.cc` | C++ |
| `0x0800063C` | 432 | `src/sram_proxy_2.cc` | C++ |
| `0x080007EC` | 64 | `src/scene.cc` | C++ |
| `0x0800082C` | 232 | `src/scene_main.cc` | C++ |
| `0x08000914` | 1104 | `cn_src/intro_scene_08000914.s` | 汇编 |
| `0x08000D64` | 184 | `cn_src/intro_scene_08000D64.s` | 汇编 |
| `0x08000E1C` | 320 | `cn_src/intro_scene_08000E1C.s` | 汇编 |
| `0x08000F5C` | 156 | `cn_src/intro_scene_08000F5C.s` | 汇编 |
| `0x08000FF8` | 2528 | `cn_src/intro_scene_08000FF8.s` | 汇编 |
| `0x080019D8` | 2824 | `cn_src/intro_scene_080019D8.s` | 汇编 |
| `0x080024E0` | 4352 | `cn_src/intro_scene_080024E0.s` | 汇编 |
| `0x080035E0` | 312 | `cn_src/intro_scene_080035E0.s` | 汇编 |
| `0x08003718` | 36 | `cn_src/intro_scene_08003718.s` | 汇编 |
| `0x0800373C` | 48 | `cn_src/intro_scene_0800373C.s` | 汇编 |
| `0x0800376C` | 60 | `cn_src/intro_scene_0800376C.s` | 汇编 |
| `0x08007130` | 580 | `asm/hw_08007130.s` | 汇编 |
| `0x08007374` | 9948 | `asm/hardware_cn.s` | 汇编 |
| `0x08009A50` | 1348 | `src/farm.cc` | C++ |
| `0x08009F94` | 4392 | `src/field.cc` | C++ |
| `0x0800B0BC` | 528 | `src/shipping_bin.cc` | C++ |
| `0x0800B2CC` | 884 | `src/tool_chest.cc` | C++ |
| `0x0800B640` | 644 | `src/fridge.cc` | C++ |
| `0x0800B8C4` | 636 | `src/shelf.cc` | C++ |
| `0x0800BB40` | 248 | `src/record_player.cc` | C++ |
| `0x0800BC38` | 536 | `src/code_0800BC58.cc` | C++ |
| `0x0800BE50` | 1504 | `src/farm_house.cc` | C++ |
| `0x0800C430` | 2412 | `src/coop.cc` | C++ |
| `0x0800CD9C` | 3440 | `src/barn.cc` | C++ |
| `0x0800DB0C` | 1976 | `src/item.cc` | C++ |
| `0x0800E2C4` | 112 | `src/code_0800E2E4.cc` | C++ |
| `0x0800E334` | 3224 | `src/farmer.cc` | C++ |
| `0x0800EFCC` | 388 | `src/rucksack_item.cc` | C++ |
| `0x0800F150` | 1028 | `src/held_item.cc` | C++ |
| `0x0800F554` | 2584 | `src/rucksack.cc` | C++ |
| `0x0800FF6C` | 192 | `asm/more_items.s` | 汇编 |
| `0x0801002C` | 764 | `asm/game_scene_cn.s` | 汇编 |
| `0x0801FB0C` | 672 | `src/entity.cc` | C++ |
| `0x0801FDAC` | 72 | `src/code_entity_08020018.cc` | C++ |
| `0x0801FDF4` | 576 | `src/code_entities/code_entities.cc` | C++ |
| `0x08020034` | 36 | `src/code_entities/code_entities.cc` | C++ |
| `0x08020058` | 520 | `src/code_entities/code_entities.cc` | C++ |
| `0x08020260` | 3136 | `src/code_entities/ce_08020260.s` | 汇编 |
| `0x08020EA0` | 5080 | `src/code_entities/code_entities.cc` | C++ |
| `0x08022278` | 976 | `src/code_entities/ce_08022278.s` | 汇编 |
| `0x08022648` | 2892 | `src/code_entities/code_entities.cc` | C++ |
| `0x08023194` | 368 | `src/code_entities/ce_08023194.s` | 汇编 |
| `0x08023304` | 660 | `src/code_entities/code_entities.cc` | C++ |
| `0x08023598` | 164 | `src/code_entities/ce_08023598.s` | 汇编 |
| `0x0802363C` | 2068 | `src/code_entities/code_entities.cc` | C++ |
| `0x08023E50` | 360 | `src/code_entities/ce_08023E50.s` | 汇编 |
| `0x08023FB8` | 1280 | `src/code_entities/code_entities.cc` | C++ |
| `0x080244B8` | 592 | `src/code_entities/ce_080244B8.s` | 汇编 |
| `0x08024708` | 860 | `src/code_entities/code_entities.cc` | C++ |
| `0x08024A64` | 840 | `src/code_entities/ce_08024A64.s` | 汇编 |
| `0x08024DAC` | 852 | `src/code_entities/code_entities.cc` | C++ |
| `0x08025100` | 1124 | `src/code_entities/ce_08025100.s` | 汇编 |
| `0x08025564` | 832 | `src/code_entities/code_entities.cc` | C++ |
| `0x080258A4` | 808 | `src/code_entities/ce_080258A4.s` | 汇编 |
| `0x08025BCC` | 1300 | `src/code_entities/code_entities.cc` | C++ |
| `0x080260E0` | 11568 | `src/code_entities/ce_080260E0.s` | 汇编 |
| `0x08028E10` | 88 | `src/code_entities/code_entities.cc` | C++ |
| `0x08028E68` | 2300 | `src/code_entities/ce_08028E68.s` | 汇编 |
| `0x08029764` | 28 | `src/code_entities/code_entities.cc` | C++ |
| `0x08029780` | 2580 | `src/code_entities/ce_08029780.s` | 汇编 |
| `0x0802A194` | 392 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802A31C` | 592 | `src/code_entities/ce_0802A31C.s` | 汇编 |
| `0x0802A56C` | 8 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802A574` | 676 | `src/code_entities/ce_0802A574.s` | 汇编 |
| `0x0802A818` | 424 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802A9C0` | 340 | `src/code_entities/ce_0802A9C0.s` | 汇编 |
| `0x0802AB14` | 292 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802AC38` | 432 | `src/code_entities/ce_0802AC38.s` | 汇编 |
| `0x0802ADE8` | 524 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802AFF4` | 340 | `src/code_entities/ce_0802AFF4.s` | 汇编 |
| `0x0802B148` | 184 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802B200` | 1152 | `src/code_entities/ce_0802B200.s` | 汇编 |
| `0x0802B680` | 392 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802B808` | 468 | `src/code_entities/ce_0802B808.s` | 汇编 |
| `0x0802B9DC` | 924 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802BD78` | 760 | `src/code_entities/ce_0802BD78.s` | 汇编 |
| `0x0802C070` | 4 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802C074` | 1408 | `src/code_entities/ce_0802C074.s` | 汇编 |
| `0x0802C5F4` | 292 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802C718` | 3776 | `src/code_entities/ce_0802C718.s` | 汇编 |
| `0x0802D5D8` | 360 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802D740` | 1256 | `src/code_entities/ce_0802D740.s` | 汇编 |
| `0x0802DC28` | 616 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802DE90` | 16352 | `src/code_entities/code_entities.cc` | C++ |
| `0x080321C0` | 10432 | `src/code_entities_080320DC/ce320DC.s` | 汇编 |
| `0x08034A80` | 1684 | `src/npc_entity.cc` | C++ |
| `0x08035114` | 21796 | `src/code_entities_08034CEC.cc` | 混合 0/1 |
| `0x0803EB08` | 2632 | `src/script_engine.cc` | C++ |
| `0x08050AE8` | 48 | `src/window_a.cc` | C++ |
| `0x08050BDC` | 12 | `src/window.cc` | C++ |
| `0x08050BE8` | 60 | `src/window_b.cc` | C++ |
| `0x080939E4` | 8 | `src/code_080939E4.cc` | C++ |
| `0x08093E80` | 8 | `src/code_08093E80.cc` | C++ |
| `0x08094180` | 8 | `src/code_08094180.cc` | C++ |
| `0x080943C0` | 24 | `src/code_080943C0.cc` | C++ |
| `0x0809AB3C` | 40 | `src/actor.cc` | C++ |
| `0x0809AB64` | 512 | `src/animal.cc` | C++ |
| `0x0809AD64` | 296 | `src/pet.cc` | C++ |
| `0x0809AE8C` | 980 | `src/livestock.cc` | C++ |
| `0x0809B260` | 428 | `src/barn_animal.cc` | C++ |
| `0x0809B40C` | 508 | `src/dog.cc` | C++ |
| `0x0809B608` | 148 | `src/horse.cc` | C++ |
| `0x0809B69C` | 228 | `src/chicken.cc` | C++ |
| `0x0809B780` | 332 | `src/cow.cc` | C++ |
| `0x0809B8CC` | 340 | `src/sheep.cc` | C++ |
| `0x0809BA20` | 184 | `src/code_actor_0809BFE8.cc` | C++ |
| `0x0809BAD8` | 8756 | `asm/code_actor_0809BFE8_cn.s` | 汇编 |
| `0x0809DD0C` | 388 | `src/npc.cc` | C++ |
| `0x0809DE90` | 464 | `src/bachelorette.cc` | C++ |
| `0x0809E060` | 476 | `src/harvest_sprite.cc` | C++ |
| `0x080D0D4C` | 3100 | `src/m4a_1.cc` | C++ |
| `0x080D1968` | 5528 | `src/m4a.cc` | C++ |
| `0x080D2F00` | 48 | `asm/code_lib_syscall.s` | 汇编 |
| `0x080D2F30` | 404 | `asm/code_lib_sram.s` | 汇编 |
| `0x080D30C4` | 60 | `asm/call_via.s` | 汇编 |
| `0x080D3100` | 632 | `asm/code_libc_string.s` | 汇编 |


<details>
<summary><code>src/code_entities.cc</code> —— 按函数切分（51 段）</summary>

| 起始地址 | 大小 | 状态 |
|---|---:|:---:|

</details>

<details>
<summary><code>src/code_entities_080320DC.cc</code> —— 按函数切分（1 段）</summary>

| 起始地址 | 大小 | 状态 |
|---|---:|:---:|
| `0x080321C0` | 10432 | ⬜ 汇编 |

</details>

<details>
<summary><code>src/code_entities_08034CEC.cc</code> —— 按函数切分（1 段）</summary>

| 起始地址 | 大小 | 状态 |
|---|---:|:---:|
| `0x08035114` | 21796 | ⬜ 汇编 |

</details>

> 上表只覆盖**由源码生成**的部分（合计 **187,224 字节 = 代码区的 20.0%**）。其余 **732.8 KB（80.0%）** 是整块 `.incbin` 从原版搬运，不出现在链接映射里。

**在「由源码生成」的 187,224 字节里**：

- 已反编译成 C/C++：**78,724 字节（42.0%）**
- 仍是汇编：**108,500 字节（58.0%）**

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
| C++ 反编译 | **78,868** | **8.4%** |
| 手写汇编（源码生成） | 108,356 | 11.6% |
| 原始二进制 incbin | 750,376 | **80.0%** |

其中「由源码生成」的部分合计 187,224 字节，**42.0% 已反编译成 C++**，
其余 58.0% 仍是汇编（详见上一节的逐段分布）。

### `code_entities` 区域：按地址拆分成 50 个对象

原来 `0x0801FDF4..0x08032070` 是**一个** 73,852 字节的汇编对象（`asm/code_entities.o`，
与参考工程 `StanHash/fomt` 的 `asm/code_entities.o` 大小完全一致 —— 那边也是纯汇编，从未反编译）。

现在按「连续同类段」拆成 **50 个对象**，`make compare` 仍逐字节一致：

| 类别 | 数量 | 说明 |
|---|---:|---|
| C++ 段 | **25** | 仍在 `src/code_entities/code_entities.cc` **一个文件**里，用 `SECTION(".ce_<地址>")` 分节 |
| 汇编段 | **24** | 独立到 `src/code_entities/ce_<地址>.s` |
| 尾部 | 1 | `0x0802DE90` 之后整体保留为 `.text`（该处 nm 边界不可靠，不能按符号切）|
| **lds 条目** | **50** | |

**为什么 C++ 不能按语义分文件**：同类函数在内存里是分散的（例如 25 个 `Entity_080E64C8`
相关函数横跨 18 KB），而一个 `.cc` 只能编成一个对象、占据一段连续地址。按语义重组会
**改变所有地址**，`make compare` 立刻失败。原版本身就是一个编译单元，语义交错是原始结构。

**拆分踩到的三个坑**（都已解决，记在 `decSkill.md` §8.4）：

1. **gcc 2.95 的 `.section` 会「粘住」** —— 没有显式标注的函数会继承上一个 `.section`，
   不会回到 `.text`。所以 214 个函数必须**一个不漏**地标注，错一个就整段错位。
2. **nm 的符号边界不可靠** —— `func_0802DE90` 的实际代码一直延伸到 `0x0802FCxx`，
   把后面两个「函数」包住了。
3. **汇编块不移除会污染节** —— `asm()` 块落在当前节里，`.ce_08025BCC` 一度因此多出 11,568 字节。

**验证方法**：先只加标注 → 单独编译对象 → **逐个核对 25 个节的字节数**（全部精确吻合）→
确认无误后才改 lds。这样一次通过。

### `intro_scene` 区域：按函数拆分

原来 `0x08000914..0x080037A8` 是**一个** 11,924 字节的汇编对象。实测它是一个**场景类**，
共 **11 个函数**，已拆成独立文件（每个都能单独替换成 C++）：

| 地址 | 字节 | 指令 | 循环 | 函数 | 说明 |
|---|---:|---:|---:|---|---|
| `0x08000914` | 1104 | 483 | 0 | `func_08000914` | 构造函数（纯直线，69 次调用）|
| `0x08000D64` | 184 | 86 | 3 | `func_08000D64` | `Run()` 的步进主体 |
| `0x08000E1C` | 320 | 143 | 4 | `func_08000E1C` | 子步骤 |
| `0x08000F5C` | 156 | 69 | 0 | `func_08000F5C` | 子步骤 |
| `0x08000FF8` | 2528 | 1202 | 40 | `func_08000FF8` | 含内部入口 `sub_080010BE`（非对齐，2330 B）|
| `0x080019D8` | 2824 | 1316 | 3 | `func_080019D8` | 大函数，96 次调用 |
| `0x080024E0` | 4352 | 2053 | 28 | `func_080024E0` | 最大的一块，123 次调用 |
| `0x080035E0` | 312 | 147 | 4 | `func_080035E0` | 被 `func_080024E0` 调 7 次 |
| `0x08003718` | 36 | 16 | 0 | `func_08003718` | 工厂（`AgbMain` 调它创建首个场景）|
| `0x0800373C` | 48 | 22 | 0 | `func_0800373C` | 析构（虚表槽位 +8）|
| `0x0800376C` | 60 | 28 | 0 | `func_0800376C` | `Run()`（虚表槽位 +0xC）|

**类结构已确认**：虚表在 `0x080E4E58`

```
[0] 0
[1] 0
[2] 0x0800373D  →  func_0800373C   析构（槽位 +8）
[3] 0x0800376D  →  func_0800376C   Run（槽位 +0xC）
```

与 `SceneMain` 的调用约定一致（`vtable[2]` 释放、`vtable[3]` 运行）。

**调用树**

```
func_08003718  工厂：8 字节对象 = {虚表, 场景指针}
  └─ func_08000914  构造函数
func_0800373C  析构
func_0800376C  Run
  └─ func_08000D64  每帧步进
       ├─ func_08000E1C ── func_08000F5C
       └─ func_08000FF8 ── func_080019D8
                                ├─ func_080024E0 ──7×── func_080035E0
                                └─ sub_080010BE
```

> 注意：`sub_080010BE` 是 `func_08000FF8` **内部的入口标签**（它的字面量池在它之后），
> 不能作为拆分边界 —— 单独切开会让汇编器报 `invalid offset`。

#### 语义命名（置信度）

| 地址 | 建议名 | 置信度 | 依据 |
|---|---|---|---|
| `0x08003718` | `IntroScene_Create` | 高 | 工厂：设虚表 + 构造上下文；`AgbMain` 调它 ✅已实现 |
| `0x0800373C` | `IntroScene_Destructor` | 高 | 虚表槽 +8；释放 ctx 后调 `func_080007EC` ✅已实现 |
| `0x0800376C` | `IntroScene_Run` | 高 | 虚表槽 +0xC；返回 `SmartPtr` ✅已实现 |
| `0x08000914` | `IntroScene_Constructor` | 高 | 工厂里调用；设 `ctx->vtable = 0x080E4E4C` |
| `0x08000D64` | `IntroScene_Step` | 高 | `Run` 唯一调用者；状态机，状态字在 `ctx+0x6D34` |
| `0x08000E1C` | `IntroScene_StepLoad` | 中高 | `Step` 的 `case 0`：装载 |
| `0x08000FF8` | `IntroScene_StepPlay` | 中高 | `Step` 的 `case 1`：演出，返回 1 = 结束 |
| `0x08000F5C` | `IntroScene_LoadGraphics` | 中 | 被 `StepLoad` 调；`Unpack` 2 次 |
| `0x080019D8` | `IntroScene_ExecutePhase` | 中 | 被 `StepPlay` 调；`memcpy` 14 次 |
| `0x080024E0` | `IntroScene_RunSegment` | 中 | 被 `ExecutePhase` 调；`memcpy` 12 次 |
| `0x080035E0` | `IntroScene_DrawPart` | 低（推测）| 被 `RunSegment` 调 7 次 |

`IntroScene_Constructor` 的 **`ctx` 字段表已完全还原**（27,444 字节：0x6A00 解包缓冲 +
3×0x30 SprRes + 14×0x20 Anim + 22×8 精灵槽），字面池 45 个字与 ROM 逐字同序；
但字节匹配卡在编译器常量代价（见 `decSkill.md` §8.2），暂保持汇编。

**拆分方式**：`asm/intro_scene_cn.s` → `cn_src/intro_scene_<地址>.s` × 11，
Makefile 与链接脚本各改成 11 条，`make compare` 仍逐字节一致。

### 已从汇编转为 C++ 的文件

| 状态 | 文件 | 字节 | 内容 |
|:---:|---|---:|---|
| ✅ | `src/main.cc` | 340 | `AgbMain`、软复位处理 |
| ✅ | `src/sram_proxy_1.cc` | 484 | 存档槽校验 / 读写 / 标志位（8 函数）|
| ✅ | `src/sram_proxy_2.cc` | 432 | SRAM 底层读写 / 擦除 / 中断注册（7 函数）|
| ✅ | `src/scene_main.cc` | 232 | `SceneMain` 场景主循环 |
| ✅ | `src/intro_scene_iface.cc` | 144 | `IntroScene` 的 Create / Destructor / Run |
| ⬜ | `asm/more_items.s` | 192 | 位域结构已解出，卡在寄存器分配 |

### 对 `include/` 的改动

`include/smart_ptr.hh` 增加了 **宏门控**（`#ifdef SMART_PTR_AUTO_PTR_REF`）的 SGI
`auto_ptr_ref` 风格转换（+35 行）：

- 用途：让 `SmartPtr<X> y = f();`（从右值 copy-init）既能编译，又产生 ROM 里那种
  **2 字隐藏返回槽**（8 字节快照）
- 作用域：**只有 `src/scene_main.cc` 定义该宏**。其它翻译单元字节完全不变 ——
  已用 `make compare`（整颗 ROM 逐字节）验证
- 保留 `Get()` / `Move()` / `operator=` / 析构的原有语义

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
