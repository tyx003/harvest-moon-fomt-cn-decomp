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

## 反编译进度

链接脚本覆盖的代码区 `0x08000000–0x080E7A40` 共 **948,800 字节 / 344 段**，
逐段全部闭合（无空洞、无重叠）。启发式代码/数据分界 `0x080E4E80` 之下的
`cn_fill_066` 仍按整块 incbin 链接（见上）。

| 生产方式 | 字节 | 占比 |
|---|---:|---:|
| C++ 反编译 | 94,828 | 10.0% |
| 汇编（源码生成） | 92,100 | 9.7% |
| **incbin · 代码** | **685,076** | **72.2%** |
| incbin · 代码/数据混合 | 71,268 | 7.5% |
| C（old_agbcc，`src/m4a.c`） | 5,528 | 0.6% |

**已由源码生成 186,928 字节（19.7%）**，其中 **50.7% 已反编译成 C++**，其余仍是汇编。
**仍是原始 incbin 756,344 字节（79.7%）。**

### incbin 明细（11 个 ≥256 字节的块，合计 755,748 字节）

代码/数据判定用**指针密度**：段内 4 字节对齐处落在 `0x08000000–0x08800000` 的比例。
实测校准值：已知代码区 3.4–5.3%，已知数据区 17.6–22.4%。阈值取 8% / 15%。

| 地址 | 大小 | 段名 | 指针密度 | 判定 |
|---|---:|---|---:|---|
| `0x080037A8`–`0x08007130` | 14,728 | `cn_fill_011` | 3.3% | 代码 |
| `0x08010328`–`0x0801FB0C` | 63,460 | `cn_fill_033` | 4.9% | 代码 |
| `0x0803A638`–`0x0803D698` | 12,384 | `cn_fill_041` | 4.4% | 代码 |
| `0x0803F550`–`0x08050AE8` | 71,064 | `cn_fill_043a1` | 13.0% | **代码/数据混合** |
| `0x08050C24`–`0x080939E4` | **273,856** | `cn_fill_043b` | 3.5% | 代码 |
| `0x080939EC`–`0x08093E80` | 1,172 | `cn_fill_043b_b` | 7.8% | 代码 |
| `0x08093E88`–`0x08094180` | 760 | `cn_fill_043b_c` | 8.9% | 混合 |
| `0x08094188`–`0x080943C0` | 568 | `cn_fill_043b_d` | 2.8% | 代码 |
| `0x080943D8`–`0x0809AB3C` | 26,468 | `cn_fill_043b2` | 2.5% | 代码 |
| `0x0809E23C`–`0x080D0D4C` | **207,632** | `cn_fill_059` | 3.7% | 代码 |
| `0x080D3378`–`0x080E7A40` | 83,656 | `cn_fill_066` | 4.2% | 代码（第二段代码）|

另有 4 个 <256 字节的小段，合计 596 字节（`cn_fill_000/001/006/043a2`）。

**最大两块占未反编译量的 64%**：

```
0x08050C24..0x080939E4   273,856 字节   ← 待切分
0x0809E23C..0x080D0D4C   207,632 字节   ← 待切分
```

两块开头都是真正的函数序言（`push {…,lr}` + 栈帧），已确认是代码而非数据。

### 已反编译并逐字节匹配

按目录汇总（.text 字节，来自 `hmcn.map`，可与附录逐段核对）：

| 目录 | .cc 文件 | .text 字节 | 内容 |
|---|---:|---:|---|
| `src/`（根） | 55 | 41,116 | `AgbMain` / 中断 / SRAM 存档 / 场景循环 / 农场 / 牧场建筑 / 物品 / 主角等 |
| `src/code_entities/` | 1 | 37,836 | `code_entities` 区域 C++ 函数（含 14×14 包围盒 `GetBox`）|
| `src/code_entities_080320DC/` | 0 | — | 31 个函数仍是汇编 |
| `src/code_entities_08034CEC/` | 178 | 10,644 | 已切成 201 块，178 块已转 C++ |
| `src/code_entities_0803D698/` | 1 | 5,232 | **32 个角色状态函数**（`state_all.cc`，单一编译单元）|
| `asm/` | — | — | 16 个 `.s`（hardware / intro_scene / code_actor 等）|

`src/code_entities_0803D698/state_all.cc` —— `0x0803D698–0x0803EB08` 里的
**32 个角色状态函数**（每个 NPC 一个，返回状态编号 0–4，描述符在 `0x080Fxxxx`
的表里 `+0` 指向它们）**全部逐字节匹配**。其中最后完成的
**BB（`0x0803D928`，308 字节）** 用了两个手法（详见 `analysis/fix_state_bb_tail.py`
与 `notes/bh4/NOTES.md`）：

1. 源码形状：各 case 的 `return 2` / `return 1` 用 `goto ret1/ret2` 显式共享，
   `ret2` 标签锚在 case 12 内部、`ret1` 标签放在 switch 之后（复现 ROM 的块序）；
   case 3 写成 `if (c == 0) goto ret2; goto ret1;` —— 写成 `c != 0` 形状会被
   agbcc 与 case 19 的相同尾序列 crossjump 合并（省 4 字节），ROM 编译器却保留两份。
2. 机械后处理：case 3 第二个测试的分支极性（`beq`/`b` vs `bne`/`b`）由
   `analysis/fix_state_bb_tail.py` 翻转（等价变换，同 `fix_end_pool.py` 机制，
   **不改编译器**）。

24 个状态函数已按笔记身份命名（`StateFn_Rick` / `StateFn_Elli` /
`StateFn_Gray` …），符号名用 `asm("func_080XXXXX")` 保留，外部引用不受影响。

### 已反编译但**未匹配** —— 源码以注释附在对应 `.s` 末尾

| 函数 | 地址 | 字节 | 完成度 | 草稿位置 |
|---|---|---:|---|---|
| `Dog::Update`（狗逐帧 AI） | `0x08020260` | 3,136 | shape **59/1440（0.959）**、size 3140/3136 | `src/code_entities/ce_08020260.s` |

> 原「未匹配」的 `IntroScene_Constructor`（`0x08000914`，1,104 B）已于 2026-11-09
> **源码级解决并接入构建**：u4 §6.4 的「常量代价」根因用实参寄存器钉桩绕开，
> 字面池位置用 `analysis/fix_end_pool.py` 机械重排（未改编译器）。
> 见 `src/intro_scene_08000914.cc` 与 `notes/u4/NOTES.md` §6.6。

草稿能独立编译，展开在 `.s` 末尾的注释里（`@` 开头），改回源码即可继续迭代。

### 仍是纯汇编（无候选）

| 区域 | 文件 | 说明 |
|---|---:|---|
| `src/code_entities/` | 23 | 已按段拆开，逐个可替换 |
| `src/code_entities_080320DC/` | 1 | 31 个函数整段一个对象 |
| `src/code_entities_08034CEC/` | 30 | 201 块中 178 块已转 C++，其余 23 块分布在这 30 个 `.s` |
| `asm/` | 13 | hardware / code_actor / intro_scene 等 |
| `src/`（根） | 3 | `crt0.s` / `m4a_1.s` / `sound_data.s` |

---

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
| `0x08000914` | 1104 | ✅ 构造函数（纯直线，69 次调用）|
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


## 待办

### 待反编译

仍以 `.s`（原始字节占位）形式存在的函数：

| 区域 | 数量 | 说明 |
|---|---:|---|
| `src/code_entities_08034CEC/` | 23 块 | 已切成 201 块，178 块已转 C++；剩余多为大函数（见下） |
| `src/code_entities/` | 23 | 整段汇编，未切分 |
| `asm/` | 13 | 各段汇编（`intro_scene_*`、`hardware_cn` 等） |
| `src/code_entities_080320DC/` | 1 | 31 个函数挤在一个 `.s` 里 |
| `src/`（根） | 3 | `crt0.s` / `m4a_1.s` / `sound_data.s` |
| `recon/fomt_cn/assets/cn_fill_*` | 11 块 | **755,748 字节**整体 incbin，最大两块 273,856 / 207,632 字节 |

### 已知的编译期死锁（源码层面无解）

| 类型 | 例子 | 原因 |
|---|---|---|
| 寄存器拷贝下沉 | c34b 那 10 个 | ROM `bl;lsls;adds;adds r7,r0,#0`，agbcc 一律先搬 r7 |
| 常数 CSE | `0x08036694` | ROM 对 `0x216B/0x216C` 各取一次池，agbcc 折叠成 `adds r2,#1` |
| 取址方式 | `0x0803570C` | 表指针/移位先后不同 |

**结论**：这些不是源码能表达的，需要换编译器或打补丁。
（原表中的「字面池位置」「共享块落点」两条——BB `0x0803D928`——已分别用
`fix_end_pool.py` / `fix_state_bb_tail.py` 式的机械后处理解决，见上。）

### 暂缓：`code_entities_08034CEC` 的大函数

这些是单函数切片，**每个已经独立成一个 `.s`**，不急于处理，留待以后。

| 地址 | 字节 | 地址 | 字节 |
|---|---:|---|---:|
| `0x08035114` | 1416 | `0x08037000` | 452 |
| `0x0803A128` | 1028 | `0x08039D24` | 436 |
| `0x08038804` | 896 | `0x08039F14` | 416 |
| `0x080397F4` | 748 | `0x0803949C` | 412 |
| `0x080390A4` | 588 | `0x080392F0` | 408 |
| `0x08037EA4` | 496 | `0x08038344` | 400 |
| `0x08038C74` | 496 | `0x080386BC` | 328 |

（合计 14 个 / 8,348 字节；另有 6 个 200~330 字节的同样暂缓）

**为什么暂缓**：这个区域当初是按尺寸从小到大分派的，`0-64` 字节的 135 个做了 133 个、
`400+` 字节的 14 个一个都没动。剩下的都是大函数，没法套模板，需要逐个读结构。

### 待合并

| 区域 | 现在 | 可合并到 | 状态 |
|---|---:|---:|---|
| `src/code_entities_0803D698/` | 1 个 `.cc` | 1 个 | ✅ **已合并**（state_a + BB + state_b → `state_all.cc`，32 个函数单一编译单元，`make compare` 逐字节一致）|
| `src/code_entities_08034CEC/` | 178 个 `.cc` | 约 10 个 | ⬜ 待合并 |

合并方法与踩过的坑：

1. **按不连续区间切分**——被 incbin 隔断的两段不能放同一个 `.o`
2. **同名声明去重**（保第一条）——例如 `func_0803D2B8` 在不同文件里被声明成 `u8(...)` 和 `bool(...)`，合并后只能留一个（返回值宽度不影响寄存器级调用）
3. **`struct` 定义要提到文件头**——否则合并后定义可能排在使用它的函数之后
4. **合并后必须重跑 `make compare`**——块序/字面池可能随编译单元变化

> `code_entities_08034CEC` 的文件里存在**真实的声明冲突**
> （同一个被调函数在一个调用点需要 `bool` 返回值、另一个需要 `u32`），
> 合并时需要逐个处理，不能机械合并。

---

## 附录

<details>
<summary><b>代码区按地址分布（逐段，344 行）</b></summary>

代码区 `0x08000000–0x080E7A40` 全部 344 段，按地址顺序（与 `hmcn.map` 一致，
合计 948,800 字节，无空洞无重叠）。

- **push** = 段内 `push {…,lr}`（`0xB5xx` 且 bit8 置位）的数量
- 小函数为主的代码段 6~17 个/KB；大函数块会低到 1.8 个/KB（函数大、序言少）；已知数据区 0.7~0.9 个/KB
- **状态**：C++ = 已反编译，汇编 = 仍是汇编，incbin = 原样搬运

| 起始地址 | 大小 | push | 来源 | 状态 |
|---|---:|---:|---|:---:|
| `0x08000000` | 192 | 0 | `cn_fill_000` | incbin |
| `0x080000C0` | 204 | 0 | `cn_fill_001` | incbin·混合 |
| `0x0800018C` | 340 | 2 | `src/main.cc` | C++ |
| `0x080002E0` | 484 | 7 | `src/sram_proxy_1.cc` | C++ |
| `0x080004C4` | 216 | 9 | `src/interrupt.cc` | C++ |
| `0x0800059C` | 156 | 9 | `src/new.cc` | C++ |
| `0x08000638` | 4 | 0 | `cn_fill_006` | incbin |
| `0x0800063C` | 432 | 6 | `src/sram_proxy_2.cc` | C++ |
| `0x080007EC` | 64 | 2 | `src/scene.cc` | C++ |
| `0x0800082C` | 232 | 1 | `src/scene_main.cc` | C++ |
| `0x08000914` | 1104 | 1 | `src/intro_scene_08000914.cc` | C++ |
| `0x08000D64` | 184 | 1 | `src/intro_scene_08000D64.cc` | C++ |
| `0x08000E1C` | 320 | 1 | `src/intro_scene_08000E1C.cc` | C++ |
| `0x08000F5C` | 156 | 1 | `src/intro_scene_08000F5C.cc` | C++ |
| `0x08000FF8` | 2528 | 1 | `asm/intro_scene_08000FF8.s` | 汇编 |
| `0x080019D8` | 2824 | 1 | `asm/intro_scene_080019D8.s` | 汇编 |
| `0x080024E0` | 4352 | 1 | `asm/intro_scene_080024E0.s` | 汇编 |
| `0x080035E0` | 312 | 1 | `asm/intro_scene_080035E0.s` | 汇编 |
| `0x08003718` | 144 | 3 | `src/intro_scene_iface.cc` | C++ |
| `0x080037A8` | 14728 | 45 | `cn_fill_011` | incbin |
| `0x08007130` | 580 | 3 | `asm/hw_08007130.s` | 汇编 |
| `0x08007374` | 9948 | 134 | `asm/hardware.s` | 汇编 |
| `0x08009A50` | 1348 | 8 | `src/farm.cc` | C++ |
| `0x08009F94` | 4392 | 20 | `src/field.cc` | C++ |
| `0x0800B0BC` | 528 | 11 | `src/shipping_bin.cc` | C++ |
| `0x0800B2CC` | 884 | 7 | `src/tool_chest.cc` | C++ |
| `0x0800B640` | 644 | 7 | `src/fridge.cc` | C++ |
| `0x0800B8C4` | 636 | 7 | `src/shelf.cc` | C++ |
| `0x0800BB40` | 248 | 3 | `src/record_player.cc` | C++ |
| `0x0800BC38` | 536 | 7 | `src/code_0800BC58.cc` | C++ |
| `0x0800BE50` | 1504 | 29 | `src/farm_house.cc` | C++ |
| `0x0800C430` | 2412 | 33 | `src/coop.cc` | C++ |
| `0x0800CD9C` | 3440 | 46 | `src/barn.cc` | C++ |
| `0x0800DB0C` | 1976 | 45 | `src/item.cc` | C++ |
| `0x0800E2C4` | 112 | 3 | `src/code_0800E2E4.cc` | C++ |
| `0x0800E334` | 3224 | 23 | `src/farmer.cc` | C++ |
| `0x0800EFCC` | 388 | 6 | `src/rucksack_item.cc` | C++ |
| `0x0800F150` | 1028 | 10 | `src/held_item.cc` | C++ |
| `0x0800F554` | 2584 | 26 | `src/rucksack.cc` | C++ |
| `0x0800FF6C` | 192 | 5 | `asm/more_items.s` | 汇编 |
| `0x0801002C` | 764 | 4 | `asm/game_scene.s` | 汇编 |
| `0x08010328` | 63460 | 295 | `cn_fill_033` | incbin |
| `0x0801FB0C` | 672 | 12 | `src/entity.cc` | C++ |
| `0x0801FDAC` | 72 | 2 | `src/code_entity_08020018.cc` | C++ |
| `0x0801FDF4` | 612 | 6 | `src/code_entities/code_entities.cc` | C++ |
| `0x08020058` | 520 | 6 | `src/code_entities/code_entities.cc` | C++ |
| `0x08020260` | 3136 | 1 | `src/code_entities/ce_08020260.s` | 汇编 |
| `0x08020EA0` | 5080 | 37 | `src/code_entities/code_entities.cc` | C++ |
| `0x08022278` | 976 | 1 | `src/code_entities/ce_08022278.s` | 汇编 |
| `0x08022648` | 2892 | 19 | `src/code_entities/code_entities.cc` | C++ |
| `0x08023194` | 368 | 4 | `src/code_entities/ce_08023194.s` | 汇编 |
| `0x08023304` | 660 | 12 | `src/code_entities/code_entities.cc` | C++ |
| `0x08023598` | 164 | 2 | `src/code_entities/ce_08023598.s` | 汇编 |
| `0x0802363C` | 2068 | 7 | `src/code_entities/code_entities.cc` | C++ |
| `0x08023E50` | 360 | 4 | `src/code_entities/ce_08023E50.s` | 汇编 |
| `0x08023FB8` | 1280 | 17 | `src/code_entities/code_entities.cc` | C++ |
| `0x080244B8` | 592 | 1 | `src/code_entities/ce_080244B8.s` | 汇编 |
| `0x08024708` | 860 | 8 | `src/code_entities/code_entities.cc` | C++ |
| `0x08024A64` | 840 | 1 | `src/code_entities/ce_08024A64.s` | 汇编 |
| `0x08024DAC` | 852 | 5 | `src/code_entities/code_entities.cc` | C++ |
| `0x08025100` | 1124 | 1 | `src/code_entities/ce_08025100.s` | 汇编 |
| `0x08025564` | 832 | 6 | `src/code_entities/code_entities.cc` | C++ |
| `0x080258A4` | 808 | 2 | `src/code_entities/ce_080258A4.s` | 汇编 |
| `0x08025BCC` | 1300 | 6 | `src/code_entities/code_entities.cc` | C++ |
| `0x080260E0` | 11568 | 8 | `src/code_entities/ce_080260E0.s` | 汇编 |
| `0x08028E10` | 88 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x08028E68` | 2300 | 2 | `src/code_entities/ce_08028E68.s` | 汇编 |
| `0x08029764` | 28 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x08029780` | 2580 | 2 | `src/code_entities/ce_08029780.s` | 汇编 |
| `0x0802A194` | 392 | 3 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802A31C` | 592 | 1 | `src/code_entities/ce_0802A31C.s` | 汇编 |
| `0x0802A56C` | 8 | 0 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802A574` | 676 | 1 | `src/code_entities/ce_0802A574.s` | 汇编 |
| `0x0802A818` | 424 | 2 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802A9C0` | 340 | 1 | `src/code_entities/ce_0802A9C0.s` | 汇编 |
| `0x0802AB14` | 292 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802AC38` | 432 | 1 | `src/code_entities/ce_0802AC38.s` | 汇编 |
| `0x0802ADE8` | 524 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802AFF4` | 340 | 1 | `src/code_entities/ce_0802AFF4.s` | 汇编 |
| `0x0802B148` | 184 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802B200` | 1152 | 2 | `src/code_entities/ce_0802B200.s` | 汇编 |
| `0x0802B680` | 392 | 6 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802B808` | 468 | 2 | `src/code_entities/ce_0802B808.s` | 汇编 |
| `0x0802B9DC` | 924 | 7 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802BD78` | 760 | 5 | `src/code_entities/ce_0802BD78.s` | 汇编 |
| `0x0802C070` | 4 | 0 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802C074` | 1408 | 1 | `src/code_entities/ce_0802C074.s` | 汇编 |
| `0x0802C5F4` | 292 | 2 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802C718` | 3776 | 4 | `src/code_entities/ce_0802C718.s` | 汇编 |
| `0x0802D5D8` | 360 | 2 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802D740` | 1256 | 2 | `src/code_entities/ce_0802D740.s` | 汇编 |
| `0x0802DC28` | 616 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802DE90` | 16352 | 11 | `src/code_entities/code_entities.cc` | C++ |
| `0x08031E70` | 848 | 15 | `src/entity_actor.cc` | C++ |
| `0x080321C0` | 10432 | 45 | `src/code_entities_080320DC/ce320DC.s` | 汇编 |
| `0x08034A80` | 1684 | 7 | `src/npc_entity.cc` | C++ |
| `0x08035114` | 1416 | 1 | `src/code_entities_08034CEC/f_08035114.s` | 汇编 |
| `0x0803569C` | 56 | 1 | `src/code_entities_08034CEC/f_0803569C.cc` | C++ |
| `0x080356D4` | 56 | 1 | `src/code_entities_08034CEC/f_080356D4.cc` | C++ |
| `0x0803570C` | 208 | 1 | `src/code_entities_08034CEC/f_0803570C.s` | 汇编 |
| `0x080357DC` | 152 | 1 | `src/code_entities_08034CEC/f_080357DC.s` | 汇编 |
| `0x08035874` | 28 | 1 | `src/code_entities_08034CEC/f_08035874.cc` | C++ |
| `0x08035890` | 60 | 1 | `src/code_entities_08034CEC/f_08035890.cc` | C++ |
| `0x080358CC` | 44 | 1 | `src/code_entities_08034CEC/f_080358CC.cc` | C++ |
| `0x080358F8` | 56 | 1 | `src/code_entities_08034CEC/f_080358F8.cc` | C++ |
| `0x08035930` | 44 | 1 | `src/code_entities_08034CEC/f_08035930.cc` | C++ |
| `0x0803595C` | 60 | 1 | `src/code_entities_08034CEC/f_0803595C.cc` | C++ |
| `0x08035998` | 180 | 1 | `src/code_entities_08034CEC/f_08035998.cc` | C++ |
| `0x08035A4C` | 28 | 1 | `src/code_entities_08034CEC/f_08035A4C.cc` | C++ |
| `0x08035A68` | 48 | 1 | `src/code_entities_08034CEC/f_08035A68.cc` | C++ |
| `0x08035A98` | 60 | 1 | `src/code_entities_08034CEC/f_08035A98.cc` | C++ |
| `0x08035AD4` | 48 | 1 | `src/code_entities_08034CEC/f_08035AD4.cc` | C++ |
| `0x08035B04` | 60 | 1 | `src/code_entities_08034CEC/f_08035B04.cc` | C++ |
| `0x08035B40` | 44 | 1 | `src/code_entities_08034CEC/f_08035B40.cc` | C++ |
| `0x08035B6C` | 60 | 1 | `src/code_entities_08034CEC/f_08035B6C.cc` | C++ |
| `0x08035BA8` | 44 | 1 | `src/code_entities_08034CEC/f_08035BA8.cc` | C++ |
| `0x08035BD4` | 60 | 1 | `src/code_entities_08034CEC/f_08035BD4.cc` | C++ |
| `0x08035C10` | 48 | 1 | `src/code_entities_08034CEC/f_08035C10.cc` | C++ |
| `0x08035C40` | 56 | 1 | `src/code_entities_08034CEC/f_08035C40.cc` | C++ |
| `0x08035C78` | 44 | 1 | `src/code_entities_08034CEC/f_08035C78.cc` | C++ |
| `0x08035CA4` | 56 | 1 | `src/code_entities_08034CEC/f_08035CA4.cc` | C++ |
| `0x08035CDC` | 44 | 1 | `src/code_entities_08034CEC/f_08035CDC.cc` | C++ |
| `0x08035D08` | 60 | 1 | `src/code_entities_08034CEC/f_08035D08.cc` | C++ |
| `0x08035D44` | 48 | 1 | `src/code_entities_08034CEC/f_08035D44.cc` | C++ |
| `0x08035D74` | 60 | 1 | `src/code_entities_08034CEC/f_08035D74.cc` | C++ |
| `0x08035DB0` | 44 | 1 | `src/code_entities_08034CEC/f_08035DB0.cc` | C++ |
| `0x08035DDC` | 60 | 1 | `src/code_entities_08034CEC/f_08035DDC.cc` | C++ |
| `0x08035E18` | 180 | 1 | `src/code_entities_08034CEC/f_08035E18.cc` | C++ |
| `0x08035ECC` | 28 | 1 | `src/code_entities_08034CEC/f_08035ECC.cc` | C++ |
| `0x08035EE8` | 48 | 1 | `src/code_entities_08034CEC/f_08035EE8.cc` | C++ |
| `0x08035F18` | 60 | 1 | `src/code_entities_08034CEC/f_08035F18.cc` | C++ |
| `0x08035F54` | 44 | 1 | `src/code_entities_08034CEC/f_08035F54.cc` | C++ |
| `0x08035F80` | 60 | 1 | `src/code_entities_08034CEC/f_08035F80.cc` | C++ |
| `0x08035FBC` | 48 | 1 | `src/code_entities_08034CEC/f_08035FBC.cc` | C++ |
| `0x08035FEC` | 56 | 1 | `src/code_entities_08034CEC/f_08035FEC.cc` | C++ |
| `0x08036024` | 48 | 1 | `src/code_entities_08034CEC/f_08036024.cc` | C++ |
| `0x08036054` | 60 | 1 | `src/code_entities_08034CEC/f_08036054.cc` | C++ |
| `0x08036090` | 44 | 1 | `src/code_entities_08034CEC/f_08036090.cc` | C++ |
| `0x080360BC` | 60 | 1 | `src/code_entities_08034CEC/f_080360BC.cc` | C++ |
| `0x080360F8` | 44 | 1 | `src/code_entities_08034CEC/f_080360F8.cc` | C++ |
| `0x08036124` | 60 | 1 | `src/code_entities_08034CEC/f_08036124.cc` | C++ |
| `0x08036160` | 44 | 1 | `src/code_entities_08034CEC/f_08036160.cc` | C++ |
| `0x0803618C` | 56 | 1 | `src/code_entities_08034CEC/f_0803618C.cc` | C++ |
| `0x080361C4` | 180 | 1 | `src/code_entities_08034CEC/f_080361C4.cc` | C++ |
| `0x08036278` | 28 | 1 | `src/code_entities_08034CEC/f_08036278.cc` | C++ |
| `0x08036294` | 48 | 1 | `src/code_entities_08034CEC/f_08036294.cc` | C++ |
| `0x080362C4` | 52 | 1 | `src/code_entities_08034CEC/f_080362C4.cc` | C++ |
| `0x080362F8` | 44 | 1 | `src/code_entities_08034CEC/f_080362F8.cc` | C++ |
| `0x08036324` | 60 | 1 | `src/code_entities_08034CEC/f_08036324.cc` | C++ |
| `0x08036360` | 180 | 1 | `src/code_entities_08034CEC/f_08036360.cc` | C++ |
| `0x08036414` | 28 | 1 | `src/code_entities_08034CEC/f_08036414.cc` | C++ |
| `0x08036430` | 48 | 1 | `src/code_entities_08034CEC/f_08036430.cc` | C++ |
| `0x08036460` | 56 | 1 | `src/code_entities_08034CEC/f_08036460.cc` | C++ |
| `0x08036498` | 44 | 1 | `src/code_entities_08034CEC/f_08036498.cc` | C++ |
| `0x080364C4` | 56 | 1 | `src/code_entities_08034CEC/f_080364C4.cc` | C++ |
| `0x080364FC` | 68 | 1 | `src/code_entities_08034CEC/f_080364FC.cc` | C++ |
| `0x08036540` | 28 | 1 | `src/code_entities_08034CEC/f_08036540.cc` | C++ |
| `0x0803655C` | 48 | 1 | `src/code_entities_08034CEC/f_0803655C.cc` | C++ |
| `0x0803658C` | 60 | 1 | `src/code_entities_08034CEC/f_0803658C.cc` | C++ |
| `0x080365C8` | 44 | 1 | `src/code_entities_08034CEC/f_080365C8.cc` | C++ |
| `0x080365F4` | 56 | 1 | `src/code_entities_08034CEC/f_080365F4.cc` | C++ |
| `0x0803662C` | 44 | 1 | `src/code_entities_08034CEC/f_0803662C.cc` | C++ |
| `0x08036658` | 60 | 1 | `src/code_entities_08034CEC/f_08036658.cc` | C++ |
| `0x08036694` | 196 | 1 | `src/code_entities_08034CEC/f_08036694.cc` | C++ |
| `0x08036758` | 28 | 1 | `src/code_entities_08034CEC/f_08036758.cc` | C++ |
| `0x08036774` | 48 | 1 | `src/code_entities_08034CEC/f_08036774.cc` | C++ |
| `0x080367A4` | 60 | 1 | `src/code_entities_08034CEC/f_080367A4.cc` | C++ |
| `0x080367E0` | 44 | 1 | `src/code_entities_08034CEC/f_080367E0.cc` | C++ |
| `0x0803680C` | 60 | 1 | `src/code_entities_08034CEC/f_0803680C.cc` | C++ |
| `0x08036848` | 76 | 1 | `src/code_entities_08034CEC/f_08036848.cc` | C++ |
| `0x08036894` | 28 | 1 | `src/code_entities_08034CEC/f_08036894.cc` | C++ |
| `0x080368B0` | 48 | 1 | `src/code_entities_08034CEC/f_080368B0.cc` | C++ |
| `0x080368E0` | 52 | 1 | `src/code_entities_08034CEC/f_080368E0.cc` | C++ |
| `0x08036914` | 48 | 1 | `src/code_entities_08034CEC/f_08036914.cc` | C++ |
| `0x08036944` | 72 | 1 | `src/code_entities_08034CEC/f_08036944.cc` | C++ |
| `0x0803698C` | 80 | 1 | `src/code_entities_08034CEC/f_0803698C.cc` | C++ |
| `0x080369DC` | 56 | 1 | `src/code_entities_08034CEC/f_080369DC.cc` | C++ |
| `0x08036A14` | 44 | 1 | `src/code_entities_08034CEC/f_08036A14.cc` | C++ |
| `0x08036A40` | 48 | 1 | `src/code_entities_08034CEC/f_08036A40.cc` | C++ |
| `0x08036A70` | 48 | 1 | `src/code_entities_08034CEC/f_08036A70.cc` | C++ |
| `0x08036AA0` | 48 | 1 | `src/code_entities_08034CEC/f_08036AA0.cc` | C++ |
| `0x08036AD0` | 44 | 1 | `src/code_entities_08034CEC/f_08036AD0.cc` | C++ |
| `0x08036AFC` | 48 | 1 | `src/code_entities_08034CEC/f_08036AFC.cc` | C++ |
| `0x08036B2C` | 44 | 1 | `src/code_entities_08034CEC/f_08036B2C.cc` | C++ |
| `0x08036B58` | 104 | 2 | `src/code_entities_08034CEC/f_08036B58.cc` | C++ |
| `0x08036BC0` | 68 | 1 | `src/code_entities_08034CEC/f_08036BC0.cc` | C++ |
| `0x08036C04` | 128 | 1 | `src/code_entities_08034CEC/f_08036C04.s` | 汇编 |
| `0x08036C84` | 28 | 1 | `src/code_entities_08034CEC/f_08036C84.cc` | C++ |
| `0x08036CA0` | 92 | 1 | `src/code_entities_08034CEC/f_08036CA0.cc` | C++ |
| `0x08036CFC` | 160 | 1 | `src/code_entities_08034CEC/f_08036CFC.cc` | C++ |
| `0x08036D9C` | 64 | 1 | `src/code_entities_08034CEC/f_08036D9C.cc` | C++ |
| `0x08036DDC` | 80 | 1 | `src/code_entities_08034CEC/f_08036DDC.cc` | C++ |
| `0x08036E2C` | 128 | 2 | `src/code_entities_08034CEC/f_08036E2C.cc` | C++ |
| `0x08036EAC` | 300 | 1 | `src/code_entities_08034CEC/f_08036EAC.cc` | C++ |
| `0x08036FD8` | 40 | 0 | `src/code_entities_08034CEC/f_08036FD8.cc` | C++ |
| `0x08037000` | 452 | 1 | `src/code_entities_08034CEC/f_08037000.s` | 汇编 |
| `0x080371C4` | 4 | 0 | `src/code_entities_08034CEC/f_080371C4.cc` | C++ |
| `0x080371C8` | 40 | 1 | `src/code_entities_08034CEC/f_080371C8.cc` | C++ |
| `0x080371F0` | 20 | 1 | `src/code_entities_08034CEC/f_080371F0.cc` | C++ |
| `0x08037204` | 36 | 1 | `src/code_entities_08034CEC/f_08037204.cc` | C++ |
| `0x08037228` | 168 | 1 | `src/code_entities_08034CEC/f_08037228.cc` | C++ |
| `0x080372D0` | 44 | 1 | `src/code_entities_08034CEC/f_080372D0.cc` | C++ |
| `0x080372FC` | 176 | 1 | `src/code_entities_08034CEC/f_080372FC.s` | 汇编 |
| `0x080373AC` | 16 | 0 | `src/code_entities_08034CEC/f_080373AC.cc` | C++ |
| `0x080373BC` | 20 | 1 | `src/code_entities_08034CEC/f_080373BC.cc` | C++ |
| `0x080373D0` | 168 | 1 | `src/code_entities_08034CEC/f_080373D0.cc` | C++ |
| `0x08037478` | 48 | 1 | `src/code_entities_08034CEC/f_08037478.cc` | C++ |
| `0x080374A8` | 176 | 1 | `src/code_entities_08034CEC/f_080374A8.s` | 汇编 |
| `0x08037558` | 16 | 0 | `src/code_entities_08034CEC/f_08037558.cc` | C++ |
| `0x08037568` | 20 | 1 | `src/code_entities_08034CEC/f_08037568.cc` | C++ |
| `0x0803757C` | 164 | 1 | `src/code_entities_08034CEC/f_0803757C.cc` | C++ |
| `0x08037620` | 44 | 1 | `src/code_entities_08034CEC/f_08037620.cc` | C++ |
| `0x0803764C` | 52 | 1 | `src/code_entities_08034CEC/f_0803764C.cc` | C++ |
| `0x08037680` | 16 | 0 | `src/code_entities_08034CEC/f_08037680.cc` | C++ |
| `0x08037690` | 92 | 1 | `src/code_entities_08034CEC/f_08037690.cc` | C++ |
| `0x080376EC` | 128 | 1 | `src/code_entities_08034CEC/f_080376EC.cc` | C++ |
| `0x0803776C` | 44 | 1 | `src/code_entities_08034CEC/f_0803776C.cc` | C++ |
| `0x08037798` | 52 | 1 | `src/code_entities_08034CEC/f_08037798.cc` | C++ |
| `0x080377CC` | 16 | 0 | `src/code_entities_08034CEC/f_080377CC.cc` | C++ |
| `0x080377DC` | 20 | 1 | `src/code_entities_08034CEC/f_080377DC.cc` | C++ |
| `0x080377F0` | 116 | 1 | `src/code_entities_08034CEC/f_080377F0.s` | 汇编 |
| `0x08037864` | 120 | 1 | `src/code_entities_08034CEC/f_08037864.s` | 汇编 |
| `0x080378DC` | 56 | 1 | `src/code_entities_08034CEC/f_080378DC.s` | 汇编 |
| `0x08037914` | 56 | 1 | `src/code_entities_08034CEC/f_08037914.s` | 汇编 |
| `0x0803794C` | 40 | 1 | `src/code_entities_08034CEC/f_0803794C.cc` | C++ |
| `0x08037974` | 40 | 1 | `src/code_entities_08034CEC/f_08037974.cc` | C++ |
| `0x0803799C` | 96 | 1 | `src/code_entities_08034CEC/f_0803799C.cc` | C++ |
| `0x080379FC` | 92 | 1 | `src/code_entities_08034CEC/f_080379FC.cc` | C++ |
| `0x08037A58` | 44 | 1 | `src/code_entities_08034CEC/f_08037A58.cc` | C++ |
| `0x08037A84` | 24 | 1 | `src/code_entities_08034CEC/f_08037A84.cc` | C++ |
| `0x08037A9C` | 108 | 1 | `src/code_entities_08034CEC/f_08037A9C.cc` | C++ |
| `0x08037B08` | 164 | 1 | `src/code_entities_08034CEC/f_08037B08.s` | 汇编 |
| `0x08037BAC` | 48 | 1 | `src/code_entities_08034CEC/f_08037BAC.cc` | C++ |
| `0x08037BDC` | 84 | 1 | `src/code_entities_08034CEC/f_08037BDC.cc` | C++ |
| `0x08037C30` | 24 | 1 | `src/code_entities_08034CEC/f_08037C30.cc` | C++ |
| `0x08037C48` | 28 | 1 | `src/code_entities_08034CEC/f_08037C48.cc` | C++ |
| `0x08037C64` | 32 | 1 | `src/code_entities_08034CEC/f_08037C64.cc` | C++ |
| `0x08037C84` | 112 | 1 | `src/code_entities_08034CEC/f_08037C84.cc` | C++ |
| `0x08037CF4` | 20 | 1 | `src/code_entities_08034CEC/f_08037CF4.cc` | C++ |
| `0x08037D08` | 8 | 0 | `src/code_entities_08034CEC/f_08037D08.cc` | C++ |
| `0x08037D10` | 172 | 1 | `src/code_entities_08034CEC/f_08037D10.s` | 汇编 |
| `0x08037DBC` | 112 | 1 | `src/code_entities_08034CEC/f_08037DBC.cc` | C++ |
| `0x08037E2C` | 84 | 1 | `src/code_entities_08034CEC/f_08037E2C.cc` | C++ |
| `0x08037E80` | 28 | 0 | `src/code_entities_08034CEC/f_08037E80.cc` | C++ |
| `0x08037E9C` | 8 | 0 | `src/code_entities_08034CEC/f_08037E9C.cc` | C++ |
| `0x08037EA4` | 496 | 1 | `src/code_entities_08034CEC/f_08037EA4.s` | 汇编 |
| `0x08038094` | 32 | 1 | `src/code_entities_08034CEC/f_08038094.cc` | C++ |
| `0x080380B4` | 20 | 1 | `src/code_entities_08034CEC/f_080380B4.cc` | C++ |
| `0x080380C8` | 24 | 1 | `src/code_entities_08034CEC/f_080380C8.cc` | C++ |
| `0x080380E0` | 32 | 1 | `src/code_entities_08034CEC/f_080380E0.cc` | C++ |
| `0x08038100` | 8 | 0 | `src/code_entities_08034CEC/f_08038100.cc` | C++ |
| `0x08038108` | 36 | 1 | `src/code_entities_08034CEC/f_08038108.cc` | C++ |
| `0x0803812C` | 356 | 1 | `src/code_entities_08034CEC/f_0803812C.cc` | C++ |
| `0x08038290` | 64 | 1 | `src/code_entities_08034CEC/f_08038290.cc` | C++ |
| `0x080382D0` | 68 | 1 | `src/code_entities_08034CEC/f_080382D0.cc` | C++ |
| `0x08038314` | 48 | 1 | `src/code_entities_08034CEC/f_08038314.cc` | C++ |
| `0x08038344` | 400 | 1 | `src/code_entities_08034CEC/f_08038344.s` | 汇编 |
| `0x080384D4` | 96 | 1 | `src/code_entities_08034CEC/f_080384D4.cc` | C++ |
| `0x08038534` | 24 | 1 | `src/code_entities_08034CEC/f_08038534.cc` | C++ |
| `0x0803854C` | 16 | 1 | `src/code_entities_08034CEC/f_0803854C.cc` | C++ |
| `0x0803855C` | 16 | 1 | `src/code_entities_08034CEC/f_0803855C.cc` | C++ |
| `0x0803856C` | 20 | 1 | `src/code_entities_08034CEC/f_0803856C.cc` | C++ |
| `0x08038580` | 16 | 1 | `src/code_entities_08034CEC/f_08038580.cc` | C++ |
| `0x08038590` | 16 | 1 | `src/code_entities_08034CEC/f_08038590.cc` | C++ |
| `0x080385A0` | 20 | 1 | `src/code_entities_08034CEC/f_080385A0.cc` | C++ |
| `0x080385B4` | 264 | 1 | `src/code_entities_08034CEC/f_080385B4.s` | 汇编 |
| `0x080386BC` | 328 | 1 | `src/code_entities_08034CEC/f_080386BC.s` | 汇编 |
| `0x08038804` | 896 | 1 | `src/code_entities_08034CEC/f_08038804.s` | 汇编 |
| `0x08038B84` | 160 | 1 | `src/code_entities_08034CEC/f_08038B84.cc` | C++ |
| `0x08038C24` | 16 | 0 | `src/code_entities_08034CEC/f_08038C24.cc` | C++ |
| `0x08038C34` | 24 | 1 | `src/code_entities_08034CEC/f_08038C34.cc` | C++ |
| `0x08038C4C` | 40 | 1 | `src/code_entities_08034CEC/f_08038C4C.cc` | C++ |
| `0x08038C74` | 496 | 1 | `src/code_entities_08034CEC/f_08038C74.s` | 汇编 |
| `0x08038E64` | 100 | 2 | `src/code_entities_08034CEC/f_08038E64.cc` | C++ |
| `0x08038EC8` | 140 | 1 | `src/code_entities_08034CEC/f_08038EC8.cc` | C++ |
| `0x08038F54` | 60 | 1 | `src/code_entities_08034CEC/f_08038F54.cc` | C++ |
| `0x08038F90` | 4 | 0 | `src/code_entities_08034CEC/f_08038F90.cc` | C++ |
| `0x08038F94` | 4 | 0 | `src/code_entities_08034CEC/f_08038F94.cc` | C++ |
| `0x08038F98` | 264 | 1 | `src/code_entities_08034CEC/f_08038F98.s` | 汇编 |
| `0x080390A0` | 4 | 0 | `src/code_entities_08034CEC/f_080390A0.cc` | C++ |
| `0x080390A4` | 588 | 1 | `src/code_entities_08034CEC/f_080390A4.s` | 汇编 |
| `0x080392F0` | 408 | 1 | `src/code_entities_08034CEC/f_080392F0.s` | 汇编 |
| `0x08039488` | 20 | 1 | `src/code_entities_08034CEC/f_08039488.cc` | C++ |
| `0x0803949C` | 412 | 1 | `src/code_entities_08034CEC/f_0803949C.s` | 汇编 |
| `0x08039638` | 284 | 1 | `src/code_entities_08034CEC/f_08039638.s` | 汇编 |
| `0x08039754` | 112 | 1 | `src/code_entities_08034CEC/f_08039754.s` | 汇编 |
| `0x080397C4` | 44 | 1 | `src/code_entities_08034CEC/f_080397C4.cc` | C++ |
| `0x080397F0` | 4 | 0 | `src/code_entities_08034CEC/f_080397F0.cc` | C++ |
| `0x080397F4` | 748 | 1 | `src/code_entities_08034CEC/f_080397F4.s` | 汇编 |
| `0x08039AE0` | 16 | 0 | `src/code_entities_08034CEC/f_08039AE0.cc` | C++ |
| `0x08039AF0` | 60 | 1 | `src/code_entities_08034CEC/f_08039AF0.cc` | C++ |
| `0x08039B2C` | 16 | 0 | `src/code_entities_08034CEC/f_08039B2C.cc` | C++ |
| `0x08039B3C` | 112 | 1 | `src/code_entities_08034CEC/f_08039B3C.cc` | C++ |
| `0x08039BAC` | 128 | 1 | `src/code_entities_08034CEC/f_08039BAC.cc` | C++ |
| `0x08039C2C` | 184 | 1 | `src/code_entities_08034CEC/f_08039C2C.s` | 汇编 |
| `0x08039CE4` | 64 | 1 | `src/code_entities_08034CEC/f_08039CE4.cc` | C++ |
| `0x08039D24` | 436 | 1 | `src/code_entities_08034CEC/f_08039D24.s` | 汇编 |
| `0x08039ED8` | 60 | 1 | `src/code_entities_08034CEC/f_08039ED8.cc` | C++ |
| `0x08039F14` | 416 | 1 | `src/code_entities_08034CEC/f_08039F14.s` | 汇编 |
| `0x0803A0B4` | 20 | 0 | `src/code_entities_08034CEC/f_0803A0B4.cc` | C++ |
| `0x0803A0C8` | 28 | 0 | `src/code_entities_08034CEC/f_0803A0C8.cc` | C++ |
| `0x0803A0E4` | 68 | 1 | `src/code_entities_08034CEC/f_0803A0E4.cc` | C++ |
| `0x0803A128` | 1028 | 1 | `src/code_entities_08034CEC/f_0803A128.s` | 汇编 |
| `0x0803A52C` | 268 | 5 | `src/code_entities_08034CEC/f_0803A52C.cc` | C++ |
| `0x0803A638` | 12384 | 69 | `cn_fill_041` | incbin |
| `0x0803D698` | 5232 | 32 | `src/code_entities_0803D698/state_all.cc` | C++ |
| `0x0803EB08` | 2632 | 13 | `src/script_engine.cc` | C++ |
| `0x0803F550` | 71064 | 70 | `cn_fill_043a1` | incbin·混合 |
| `0x08050AE8` | 48 | 4 | `src/window_a.cc` | C++ |
| `0x08050B18` | 196 | 7 | `cn_fill_043a2` | incbin |
| `0x08050BDC` | 12 | 1 | `src/window.cc` | C++ |
| `0x08050BE8` | 60 | 5 | `src/window_b.cc` | C++ |
| `0x08050C24` | 273856 | 453 | `cn_fill_043b` | incbin |
| `0x080939E4` | 8 | 0 | `src/code_080939E4.cc` | C++ |
| `0x080939EC` | 1172 | 17 | `cn_fill_043b` | incbin |
| `0x08093E80` | 8 | 0 | `src/code_08093E80.cc` | C++ |
| `0x08093E88` | 760 | 12 | `cn_fill_043b` | incbin |
| `0x08094180` | 8 | 0 | `src/code_08094180.cc` | C++ |
| `0x08094188` | 568 | 4 | `cn_fill_043b` | incbin |
| `0x080943C0` | 24 | 0 | `src/code_080943C0.cc` | C++ |
| `0x080943D8` | 26468 | 58 | `cn_fill_043b` | incbin |
| `0x0809AB3C` | 40 | 2 | `src/actor.cc` | C++ |
| `0x0809AB64` | 512 | 9 | `src/animal.cc` | C++ |
| `0x0809AD64` | 296 | 5 | `src/pet.cc` | C++ |
| `0x0809AE8C` | 980 | 6 | `src/livestock.cc` | C++ |
| `0x0809B260` | 428 | 6 | `src/barn_animal.cc` | C++ |
| `0x0809B40C` | 508 | 4 | `src/dog.cc` | C++ |
| `0x0809B608` | 148 | 4 | `src/horse.cc` | C++ |
| `0x0809B69C` | 228 | 7 | `src/chicken.cc` | C++ |
| `0x0809B780` | 332 | 7 | `src/cow.cc` | C++ |
| `0x0809B8CC` | 340 | 8 | `src/sheep.cc` | C++ |
| `0x0809BA20` | 184 | 2 | `src/code_actor_0809BFE8.cc` | C++ |
| `0x0809BAD8` | 8756 | 46 | `asm/code_actor_0809BFE8.s` | 汇编 |
| `0x0809DD0C` | 388 | 6 | `src/npc.cc` | C++ |
| `0x0809DE90` | 464 | 7 | `src/bachelorette.cc` | C++ |
| `0x0809E060` | 476 | 8 | `src/harvest_sprite.cc` | C++ |
| `0x0809E23C` | 207632 | 475 | `cn_fill_059` | incbin |
| `0x080D0D4C` | 3100 | 7 | `src/m4a_1.s` | 汇编 |
| `0x080D1968` | 5528 | 40 | `src/m4a.c` | 未归类 |
| `0x080D2F00` | 48 | 0 | `asm/code_lib_syscall.s` | 汇编 |
| `0x080D2F30` | 404 | 6 | `asm/code_lib_sram.s` | 汇编 |
| `0x080D30C4` | 60 | 0 | `asm/call_via.s` | 汇编 |
| `0x080D3100` | 632 | 7 | `asm/code_libc_string.s` | 汇编 |
| `0x080D3378` | 83656 | 463 | `cn_fill_066` | incbin |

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

---

## 构建依赖

| 依赖 | 说明 |
|---|---|
| ARM GNU Toolchain | `arm-none-eabi-as` / `ld` / `objcopy`，需在 `PATH` |
| GNU Make | |
| agbcc（GCC 2.95 系） | 放在 `vendor/`，约 21 MB，**不入库** |
| 中文版原版 ROM | 放在 `recon/fomt_cn/rom/HMCN_original.gba`，**不入库** |

构建会先校验 ROM 的 SHA1，不符即拒绝构建（`Makefile: check-rom`）。
