# HMcn — 牧场物语：矿石镇的伙伴们（中文版）匹配重建

用 agbcc 编译 C/C++ 源码 + 逐段原始字节，产出与发行 ROM **SHA1 完全一致**的镜像。

```
目标 ROM   HMCN_original.gba   8 MiB
SHA1       12671948b0aafa155237973fc709fc21348c07c7
构建产物   hmcn.gba（与原版逐字节相同）
```

参考工程 [StanHash/fomt](https://github.com/StanHash/fomt)（美版反编译）。
两版代码几乎相同，但**不是常量偏移** —— 函数大小有差异，偏移逐区漂移。

---

## 快速开始

仓库只放**源码**。执行 `make` 前，下面三样必须自备：

| 需要 | 放哪里 | 用途 |
|---|---|---|
| ARM GNU Toolchain + GNU Make | 加进 `PATH` | `arm-none-eabi-as / ld / objcopy` |
| agbcc 工具链（约 21 MB） | `vendor/` | Makefile 里 `TOOLS := ../../vendor` |
| **中文版原版 ROM** | `recon/fomt_cn/rom/HMCN_original.gba` | **构建输入**，不是可选样本 |

**ROM 是必需输入，不是只用来比对。** `recon/fomt_cn/assets/*.s` 里有 4,235 条
`.incbin`，合计从 ROM 直接拷入 8,316,472 字节（占整颗 ROM 的 99.1%）。
没有它，汇编器连 assets 都过不了。`make compare` 只是顺带用它校验产物。

```bash
# 1) 放好 ROM（SHA1 必须匹配）
sha1sum recon/fomt_cn/rom/HMCN_original.gba

# 2) 工具链放进 vendor/，arm-none-eabi-* 加进 PATH

# 3) 构建
cd recon/fomt_cn
make compare          # 期望输出: hmcn.gba: OK
```

任一步缺失，`make` 会在 `check-rom` 或汇编阶段直接失败，不会产出错误的 ROM。

---

## 仓库边界

**只放能构建出 ROM 的东西**：

```
src/  asm/  include/                     参与编译的源码
recon/fomt_cn/{Makefile,fomt_cn.lds}     构建入口
recon/fomt_cn/assets/                    4,235 条 incbin 原始字节块
analysis/{splice_cn_blobs.py,*.bin}      混编依赖
README.md  .gitignore
```

**不入库**：`vendor/`（21 MB 第三方工具链）、`recon/fomt_cn/rom/`（版权 ROM）、
`analysis/` 的其余部分（工具链与逆向笔记）、`map_editor/`、`Tool/`。

---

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

**构建尚未按此分界切开**：`0x080D3378..0x080E7A40` 仍是一个整块 incbin（`.cn_fill_066`），
分界暂时只是 ROM 事实，没有反映到链接脚本。

### 代码区细分

| 区间 | 大小 | 内容 |
|---|---|---|
| `0x08000000–0x080000C0` | 192 B | ROM 头 + ARM 启动 |
| `0x080000C0–0x080D4000` | ~848 KB | 主程序（游戏逻辑 / 地图引擎 / 脚本 VM / 声音） |
| `0x080D4000–0x080D5000` | 4 KB | **不是零填充**，Thumb 解码为合理的位域操作代码 |
| `0x080D5000–0x080E4E80` | ~63 KB | 第二段代码（C++ 游戏逻辑，含虚调用），**未逐段拆分** |

---

## 当前进度

代码区 937,600 字节：

| 生产方式 | 字节 | 占比 |
|---|---:|---:|
| C++ 反编译 | 42,216 | 4.5% |
| 汇编（源码生成） | 120,196 | 12.8% |
| 原始二进制 incbin | **775,188** | **82.7%** |

**由源码生成的合计 162,412 字节**，其中 **26.0% 已反编译成 C++**，其余仍是汇编。

### 已反编译并逐字节匹配

| 文件 | 函数 | 字节 |
|---|---:|---:|
| `src/main.cc` | 2 | 340 |
| `src/sram_proxy_1.cc` | 8 | 484 |
| `src/sram_proxy_2.cc` | 7 | 432 |
| `src/scene_main.cc` | 1 | 232 |
| `src/intro_scene_iface.cc` | 3 | 144 |
| `src/code_entities/code_entities.cc` | 175 | 21,484 |
| `src/intro_scene_08000D64.cc` | 1 | 184 |
| `src/intro_scene_08000F5C.cc` | 1 | 156 |
| `src/intro_scene_08000E1C.cc` | 1 | 320 |
| `src/code_entities_08034CEC/f_*.cc` | 151 | 7,260 |

逐文件说明：

| 文件 | 内容 |
|---|---|
| `src/main.cc` | `AgbMain`、软复位处理 |
| `src/sram_proxy_1.cc` | 存档槽校验 / 读写 / 标志位（8 函数）|
| `src/sram_proxy_2.cc` | SRAM 底层读写 / 擦除 / 中断注册（7 函数）|
| `src/scene_main.cc` | `SceneMain` 场景主循环 |
| `src/intro_scene_iface.cc` | `IntroScene` 的 Create / Destructor / Run |
| `src/code_entities/code_entities.cc` | `code_entities` 区域的全部 C++ 函数（含 14×14 包围盒 `GetBox`）|
| `src/intro_scene_08000D64.cc` | `IntroScene_Step`：`switch (ctx->unk_6D28)` 状态机，返回 `SmartPtr` 命令对象 |
| `src/intro_scene_08000F5C.cc` | `IntroScene_LoadGraphics`：2 次 DMA 填充 + 2 次 LZ 解压 + 4 次写 LCD 影子寄存器 |
| `src/intro_scene_08000E1C.cc` | `IntroScene_StepLoad`：复位引擎 → 装载图形 → 建子节点挂链表 → 启动 BGM → 每帧 tick 循环 |

另有 `asm/more_items.s`（192 B）位域结构已解出，卡在寄存器分配。

### 已反编译但**未匹配** —— 源码以注释附在对应 `.s` 末尾

| 函数 | 地址 | 字节 | 完成度 | 草稿位置 |
|---|---|---:|---|---|
| `IntroScene_Constructor` | `0x08000914` | 1,104 | 结构已完整还原；卡在 agbcc 的常量代价（`CONST_COSTS`），需改编译器 | `asm/intro_scene_08000914.s` |
| `Dog::Update`（狗逐帧 AI） | `0x08020260` | 3,136 | shape **59/1440（0.959）**、size 3140/3136 | `src/code_entities/ce_08020260.s` |

两份草稿都能独立编译，展开在 `.s` 末尾的注释里（`@` 开头），改回源码即可继续迭代。

### 仍是纯汇编（无候选）

| 区域 | 文件 | 函数 | 说明 |
|---|---:|---:|---|
| `src/code_entities/` | 23 | 38 | 已按段拆开，逐个可替换 |
| `src/code_entities_080320DC/` | 1 | 31 | 整段一个对象 |
| `src/code_entities_08034CEC/` | 50 | 50 | 已切成 201 块，**151 块已转 C++** |
| `asm/` | 17 | 15 | hardware / code_actor / intro_scene 等 |

**汇编剩余合计 134 个函数。**

## 区域拆分

把大块汇编拆成可独立操作的单元，是渐进反编译的前提。三处已完成，`make compare` 均逐字节一致。

| 区域 | 原状 | 现状 | 对象数 |
|---|---|---|---:|
| `0x0801FDF4..0x08031E70` | 一个 73,852 B 汇编对象 | 25 个 C++ 分节 + 23 个 `.s` | **49** |
| `0x08035114..0x0803A638` | 一个 21,796 B 汇编对象 | 201 个按函数切分的 `.byte` 块 | **201** |
| `0x08000914..0x080037A8` | 一个 11,924 B 汇编对象 | 11 个按函数切分的 `.s` | **11** |

### `code_entities`：按连续同类段切

C++ 段仍在 `src/code_entities/code_entities.cc` **一个文件**里，用 `SECTION(".ce_<地址>")` 分节；
汇编段独立到 `src/code_entities/ce_<地址>.s`。

**为什么 C++ 不能按语义分文件**：同类函数在内存里是分散的（25 个 `Entity_080E64C8`
相关函数横跨 18 KB），而一个 `.cc` 只能编成一个对象、占据一段连续地址。按语义重组会
**改变所有地址**，`make compare` 立刻失败。原版本身就是一个编译单元，语义交错是原始结构。

三个已解决的坑（详见 `analysis/decSkill.md`）：

1. **gcc 2.95 的 `.section` 会「粘住」** —— 未显式标注的函数继承上一个 `.section`，不回到 `.text`。
2. **nm 的符号边界不可靠** —— `func_0802DE90` 的实际代码延伸至 `0x0802FCxx`，包住了后面两个「函数」。
3. **`asm()` 块不移除会污染节** —— 它落在当前节里，`.ce_08025BCC` 一度因此多出 11,568 字节。

### `code_entities_08034CEC`：按 ROM 字节切

该文件是**一条** `asm()` 块内含 **201 个函数**（不是 201 个独立块），按文本切分必然
断裂跨函数引用与字面量池 —— 实测 201 个里 164 个失败。

改用**按 nm 符号边界切 ROM 字节**：每个函数一个 `.byte` 块。

```asm
    .thumb_func
    .globl func_08035114
func_08035114:
    .byte 0x10, 0xb5, 0x1f, 0x48, ...
```

`.byte` 精确复制字节，与指令对齐、标签引用无关，因此 201/201 精确。
每个 `.s` 是**占位脚手架**：反编译好一个函数，就用同名 `.cc` 替换一个。

### `intro_scene`：按函数切

11 个函数，其中 3 个（工厂 / 析构 / `Run`）已转为 C++。

| 地址 | 字节 | 说明 |
|---|---:|---|
| `0x08000914` | 1104 | 构造函数（纯直线，69 次调用）|
| `0x08000D64` | 184 | 步进主体 |
| `0x08000E1C` | 320 | ✅ 装载（`StepLoad`）|
| `0x08000F5C` | 156 | 子步骤 |
| `0x08000FF8` | 2528 | 含内部入口 `sub_080010BE`（非对齐）|
| `0x080019D8` | 2824 | 大函数，96 次调用 |
| `0x080024E0` | 4352 | 最大的一块，123 次调用 |
| `0x080035E0` | 312 | 被 `0x080024E0` 调 7 次 |
| `0x08003718` | 36 | ✅ 工厂 |
| `0x0800373C` | 48 | ✅ 析构 |
| `0x0800376C` | 60 | ✅ `Run()` |

> `sub_080010BE` 是 `func_08000FF8` **内部的入口标签**（字面量池在其后），
> 不能作为拆分边界 —— 单独切开会让汇编器报 `invalid offset`。

---

## 对 `include/` 的改动

`include/smart_ptr.hh` 增加**宏门控**（`#ifdef SMART_PTR_AUTO_PTR_REF`）的 SGI
`auto_ptr_ref` 风格转换（+35 行）：

- 让 `SmartPtr<X> y = f();`（右值 copy-init）既能编译，又产生 ROM 里那种 **2 字隐藏返回槽**
- 作用域：**只有 `src/scene_main.cc` 定义该宏**，其它翻译单元字节完全不变
- 保留 `Get()` / `Move()` / `operator=` / 析构的原有语义

---

## 附录

<details>
<summary><b>代码区按地址分布（逐段，163 行）</b></summary>

代码区里**由源码生成**的段，按地址顺序列出。「状态」列：C++ = 已反编译，汇编 = 仍是汇编。

| 起始地址 | 大小 | 来源 | 状态 |
|---|---:|---|:---:|
| `0x0800018C` | 340 | `src/main.cc` | C++ |
| `0x080002E0` | 484 | `src/sram_proxy_1.cc` | C++ |
| `0x080004C4` | 216 | `src/interrupt.cc` | C++ |
| `0x0800059C` | 156 | `src/new.cc` | C++ |
| `0x0800063C` | 432 | `src/sram_proxy_2.cc` | C++ |
| `0x080007EC` | 64 | `src/scene.cc` | C++ |
| `0x0800082C` | 232 | `src/scene_main.cc` | C++ |
| `0x08000914` | 1104 | `asm/intro_scene_08000914.s` | 汇编（完成度 99%）|
| `0x08000D64` | 184 | `src/intro_scene_08000D64.cc` | C++ |
| `0x08000E1C` | 320 | `src/intro_scene_08000E1C.cc` | C++ |
| `0x08000F5C` | 156 | `src/intro_scene_08000F5C.cc` | C++ |
| `0x08000FF8` | 2528 | `asm/intro_scene_08000FF8.s` | 汇编 |
| `0x080019D8` | 2824 | `asm/intro_scene_080019D8.s` | 汇编 |
| `0x080024E0` | 4352 | `asm/intro_scene_080024E0.s` | 汇编 |
| `0x080035E0` | 312 | `asm/intro_scene_080035E0.s` | 汇编 |
| `0x08003718` | 36 | `src/intro_scene_iface.cc` | C++ |
| `0x0800373C` | 48 | `src/intro_scene_iface.cc` | C++ |
| `0x0800376C` | 60 | `src/intro_scene_iface.cc` | C++ |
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
| `0x08020260` | 3136 | `src/code_entities/ce_08020260.s` | 汇编（完成度 96%）|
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
| `0x08035114` | 21796 | `src/code_entities_08034CEC/` | 混合（151 C++ / 50 汇编）|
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
<summary><code>src/code_entities_080320DC/ce320DC.s</code> —— 整段一个对象（31 函数）</summary>

| 起始地址 | 大小 | 状态 |
|---|---:|:---:|
| `0x080321C0` | 10432 | ⬜ 汇编 |

</details>

<details>
<summary><code>src/code_entities_08034CEC/f_*.s</code> —— 201 个函数块</summary>

| 起始地址 | 大小 | 状态 |
|---|---:|:---:|
| `0x08035114` | 21796 | ⬜ 汇编（已切成 201 个函数块）|

</details>

> 上表只覆盖**由源码生成**的部分（合计 **162,412 字节 = 代码区的 17.3%**）。其余 **757.0 KB（82.7%）** 是整块 `.incbin` 从原版搬运。不出现在链接映射里。

**在「由源码生成」的 162,412 字节里**：

- 已反编译成 C/C++：**34,296 字节（21.1%）**
- 仍是汇编：**128,116 字节（78.9%）**
</details>

<details>
<summary><b>数据区主要表（已核对，26 行）</b></summary>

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
</details>

---

## 构建依赖

| 依赖 | 说明 |
|---|---|
| ARM GNU Toolchain | `arm-none-eabi-as` / `ld` / `objcopy`，需在 `PATH` |
| GNU Make | |
| agbcc（GCC 2.95 系） | 放在 `vendor/`，约 21 MB，**不入库** |
| 中文版原版 ROM | 放在 `recon/fomt_cn/rom/HMCN_original.gba`，**不入库** |

构建会先校验 ROM 的 SHA1，不符即拒绝构建（`Makefile: check-rom`）。
