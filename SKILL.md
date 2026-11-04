---
name: gba-decomp-workflow
description: GBA 反编译 / 汉化 ROM 逆向的自动化工作流。用于维护 byte-exact 构建、生成数据表、校验账本、解码脚本与文本。当需要构建、校验、盘点进度、查 call 语义、解码事件脚本或定位字体问题时使用。
---

# GBA 反编译自动化工作流

> 本项目：Harvest Moon: Friends of Mineral Town（CN 汉化版）反编译 + 逆向工具链。
> 基线：StanHash/fomt（US 反编译），目标 ROM `HMCN_original.gba`。

---

## 何时使用（触发条件）

| 场景 | 用哪节 |
|---|---|
| 改了 `src/` `asm/` `assets/`，要确认构建仍 byte-exact | §2 构建守卫 |
| 要重新生成 `data/generated/*` | §3 数据表生成 |
| 加了 call 锚点，要校验 | §4 账本校验 |
| 要查某段中文出现在哪个脚本 | §5 文本搜索 |
| 要看某脚本的字符串 | §6 脚本文本 |
| 要渲染地图 | §7 地图渲染 |
| 要查某引擎函数在干什么 | §8 反汇编 |
| 构建红了 / CI 红了 / 账本对不上 | §9 排错 |

---

## §1 前置条件

### 1.1 目录

```
D:/Gba/
├── src/                      C++ 源码（构建实际使用）
├── asm/                      汇编源码
├── include/                  头文件
├── analysis/                 逆向工具与数据
│   ├── hm/                   核心库（rom/opcodes/disasm/text/tilemap/render/gen/verify）
│   ├── tools/hm.py           统一 CLI
│   └── data/
│       ├── rom.json          ROM 身份
│       ├── README.md         锚点规则 / 退出码 / 格式说明（权威）
│       ├── curated/          人工维护（calls.json）
│       └── generated/        自动生成（4 张表）
└── recon/fomt_cn/
    ├── Makefile              构建
    ├── rom/HMCN_original.gba 构建硬依赖（.gitignore 忽略）
    ├── assets/*.s            4247 处 .incbin 从这里取字节
    ├── scripts/ci.sh          三层 CI
    ├── scripts/hooks/         pre-commit
    └── scripts/{backfill,symbol_map,audit}.py
```

### 1.2 基准 ROM

```
文件  recon/fomt_cn/rom/HMCN_original.gba
大小  8,388,608 字节
SHA1  12671948b0aafa155237973fc709fc21348c07c7
```

**缺失或 SHA1 不符时构建会立即中止**（`make check-rom`）。

### 1.3 工具链

```bash
export PATH=/c/msys64/usr/bin:/c/ARMGNU/bin:$PATH
```

| 工具 | 用途 |
|---|---|
| `arm-none-eabi-as/ld/objcopy` | 构建 |
| `arm-none-eabi-nm` | 符号表 |
| `arm-none-eabi-objdump` | **引擎函数**反汇编（ARM/Thumb）|
| `make` (msys64) | 构建驱动 |
| Python | `analysis/tools/hm.py` |

### 1.4 环境变量（可选覆盖）

```bash
HM_DATA   # 默认 D:/Gba/analysis/data
HM_TOOLS  # 默认 D:/Gba/analysis/tools/hm.py
HM_PY     # python 路径
PYTHONIOENCODING=utf-8   # 必需，否则中文输出乱码
```

---

## §2 构建守卫（第一层）

### 2.1 标准流程

```bash
cd D:/Gba/recon/fomt_cn
export PATH=/c/msys64/usr/bin:/c/ARMGNU/bin:$PATH

make clean && make -j8
make compare          # 必须输出 hmcn.gba: OK
```

**成功判据**：

```
hmcn.gba SHA1 == 12671948b0aafa155237973fc709fc21348c07c7
cmp hmcn.gba rom/HMCN_original.gba == 0
```

### 2.2 构建原理

```
C++ 编译（src/*.cc）  +  原始字节拼接（assets/*.s 的 4247 处 .incbin）
.incbin 必须指向 rom/HMCN_original.gba —— 指向别的 ROM 会产出错误的构建
```

### 2.3 已知陷阱

**`make` 退出码不可靠。** `field`/`barn` 混编规则保留 `|| false`，会吞掉编译错误。

```
判据必须扫描日志里的「文件:行:列: error:」，不能只看 $?
```

**`make` 的默认目标**由 Makefile 里第一个 target 决定。加新 target 时必须显式 ` .DEFAULT_GOAL := all`。

---

## §3 数据表生成（`data/generated/`）

### 3.1 四张表

```bash
cd D:/Gba/analysis
export PYTHONIOENCODING=utf-8

hm gen --only opcodes_sizes     # 38 个操作码 + 14 条尺寸表
hm gen --only syscalls          # `call 0x03D` 的 590 个二级系统函数编目
hm gen --only glyphs            # 6448 行字模表（2639 个 □）
hm gen --only scripts           # 1328 条脚本
hm gen --only maps              # 66 张地图
```

每张表都支持 `--check`（只比对不写，不一致 exit 1）。

### 3.2 生成原则

```
generated/  可随时 rm -rf 重建，不许手改
curated/    人工维护，每条新增/修改必须带 evidence 或 needs_review
```

**手改 `generated/` 会在下次 `hm gen` 被覆盖。**

### 3.3 glyphs.csv 的两层校验

```bash
hm gen --only glyphs --check
```

| 层 | 比什么 | 发现 |
|---|---|---|
| 1 | generated 与源 CSV 的逐行内容 | 任何字符变化 |
| 2 | `_generated.unknown_count` 与实际 □ 数 | 只改 metadata |

**手修流程**：改 `analysis/glyph_map_ocr.csv` → `hm gen --only glyphs` → `--check` 确认计数变化 → 提交。

---

## §4 账本校验（第二层）

### 4.1 锚点规则（`data/README.md §2`）

```json
"0x7D": {
  "name": "addFriendship",
  "args": 2,
  "category": "action",
  "confidence": "confirmed",
  "handler": "0x08041884",
  "evidence": {
    "addr": "0x0809DDA8",
    "bytes": "00b5021c107a4018002801da002002e0",
    "note": "ldrb 读 byte[record+8] -> adds 加 n -> cmp/bge 下界 0 -> cmp/ble 上界 255",
    "verified_rom_sha1": "12671948..."
  }
}
```

| 字段 | 规则 |
|---|---|
| `bytes` | **固定 16 字节原始字节**（32 hex），不是半字 |
| `addr` | 证据位置，**不一定是函数入口** |
| `note` | 必须能逐条对上指令 |
| `confidence: confirmed` | 锚点通过 verify **且** note 能逐条对应 |

### 4.2 填锚点的正确姿势

```bash
# 1. 反汇编确认语义（引擎代码用 objdump，不是 hm disasm）
arm-none-eabi-objdump -D -b binary -m armv4t -M force-thumb \
   --adjust-vma=0x08000000 --start-address=0x0809DDA8 \
   --stop-address=0x0809DDB8 rom/HMCN_original.gba

# 2. 取锚点（复制粘贴，不要手抄）
hm anchor --addr 0x0809DDA8 --note "..."

# 3. 填进 calls.json 的 evidence

# 4. 立刻验证（不要攒一批）
hm verify
```

### 4.3 退出码契约

| 码 | 含义 | 谁的问题 |
|---:|---|---|
| 0 | 通过 | — |
| 1 | 检查失败（字节不匹配 / needs_review）| 数据 / ROM |
| 2 | 已废弃（旧「文件缺失」，不再返回）| — |
| 3 | 工具异常（文件缺失 / JSON 格式错 / 依赖缺失）| 环境 / 脚本 |

```
1 = 你的数据有问题   -> 修数据或换回正确 ROM
3 = 工具或环境坏了   -> 修脚本，不要怀疑数据
```

### 4.4 定向回填

`ci.sh` 层2 会在 `hm verify` 通过后自动跑 `scripts/backfill.py`：

```
只碰 category == call_semantic
calls.json 有条目 + 有 evidence + verify 通过 -> progress.json 标 done/unit
无 evidence 或 needs_review -> 保持 unknown
无条目 -> 不动
其它类别一律不碰
```

**防坑**：`calls.json` 条目数少于 `progress.json` 当前 done 数时，判定为「有条目被删除」，返回 2 并警告，**不改账本**。

---

## §5 文本搜索（`hm find-text`）

```bash
hm find-text 竹筐              # 按字符串输出
hm find-text 竹筐 --by-script  # 按脚本分组
hm find-text □                 # 找未识别区域
```

### □ 的处理

```
搜普通字符：□ 不参与跨段匹配（文本按 □ 切段，只在段内匹配）
搜 □ 本身：命中所有含 □ 的字符串
输出标注：[□N] = 该条含 N 个未识别字
```

性能：0.34 秒扫 8389 条字符串。

---

## §6 脚本文本（`hm show-text`）

```bash
hm show-text 469
```

输出：

```
script #469  base=0x08531BB8 size=8490  strings=9
  [0] 欢迎光临、你想买「竹筐」吗？
  [1] 竹筐要５０００Ｇ哦、
```

---

## §7 地图渲染（`hm show-map`）

```bash
hm show-map 65 --mode kind --cols 64
hm show-map 0  --mode index
```

```
map #65  30x20  tilemap0=0x0849DB9C  type=0x70  size=1200  (600 cells, 317 distinct, 3 empty)

  0 |+--.=*..  ::::@**#   @@==% =@@
  1 |+==++*%%==%   #@@#.:=*++:#%=+
```

---

## §8 反汇编

### 8.1 ⚠ 两条路径，绝不可混用

| 目标 | 命令 | 说明 |
|---|---|---|
| **VM 字节码**（事件脚本）| `hm disasm --script <N>` | 自动定位、自动停在 code_len |
| **ARM/Thumb 机器码**（引擎函数）| `hm disasm --mode arm --addr <A>` 或 `objdump` | `--end` 指定范围；不给则停在第一条 return |

```
不要用 hm disasm --script 的输出当 ARM 反汇编看。
两者的“指令”完全不是一回事：VM 字节码的 0x21 是 call，
ARM 的 0x21 是一个字节的位移。
```

`hm disasm` 的输出第一行固定标注：

```
# VM bytecode (script #172), NOT ARM machine code
```

### 8.1b 机器码：`--mode arm`（已实现，纯 Python）

```bash
hm disasm --mode arm --addr 0x08050864              # 停在第一条 return
hm disasm --mode arm --addr 0x08050864 --end 0x080508C8
hm disasm --mode arm --addr 0x08040250 --count 200  # 强制多看几条
```

```
# ARM/Thumb machine code (Thumb-1), NOT VM bytecode
#   start=0x08032174  end=-  insns=8
#   stopped at the first return; pass --end to list a wider range

  0x08032174  00 b5      push      {lr}
  0x08032176  00 69      ldr     r0, [r0, #16]
  ...
```

**实现**：`analysis/hm/arm.py`，纯 Python 的 Thumb-1 解码器，覆盖全部 19 个
Thumb-1 指令格式 + 32 位 BL 对。**不依赖 ARM 工具链**，所以 `hm` 保持自包含。

**精度**：在 10,180 条**确定是代码**的指令上与 `arm-none-eabi-objdump` 逐条对账，
**0 处差异**（99.50% 逐字节相同；余下 0.50% 是字面量池里的 `0xFFFF`，本工具正确报
`.word`，而 objdump 用 Thumb-2 的 NEON 指令去硬解）。

**边界**：

```
Thumb-1  完整支持（含 BL / bx / ldmia / push pop / 条件分支 / SWI）
ARM 态    不支持 —— 请用 objdump（本 ROM 的引擎代码全是 Thumb）
数据区    无法与代码区分，遇到非法半字报 .word（比 objdump 硬解更诚实）
```

**停止规则**（不给 `--end` 时）：停在第一条 return。注意本 ROM 的函数结尾是
`pop {rX}; pop {r0}; bx r0` 这种尾返回（见 `workingon.md` §8.10），所以**任何 `bx`
寄存器都算 return**；函数有多个提前返回时请显式给 `--end`。

**回写锚点时可以直接抄它的 `evidence_bytes`** —— 格式与 `hm anchor` 一致。

### 8.2 VM 字节码：按脚本号（推荐）

```bash
hm disasm --script 469
```

```
# VM bytecode (script #469), NOT ARM machine code
#   base=0x08531BB8  code_off=12  code_len=8132  jump_len=32  str_count=9
#   offset  addr      bytes                    disasm
  000000  08531BD0  23 46                    push8     70
  000002  08531BD2  21 3d 00 00 00           call     0x03D (unknown)
  000007  08531BD7  23 01                    push8     1
  000009  08531BD9  12                       cmp
  00000A  08531BDA  1b 16 00 00 00           beq      ->offset 0x16
  001EBC  08533A8C  21 80 00 00 00           call     0x080 (markTwoStage)
```

**输出约定：**

```
offset  相对 ops 起点（即 code_off + 8 + 4，跳过 ops_len:u32）
addr    ROM 绝对地址
跳转    一律按 offset 解析，不按绝对地址
call    自动查 data/curated/calls.json；不在表里的标 (unknown)
```

**遇到未知操作码时不会跳过：**

```
# ERROR: unknown opcode 0xXX at offset 0xYY (addr 0xZZZZZZZZ)
#        rest of the script was NOT parsed; do not trust a partial listing
```

退出码 1。**这一步很关键** —— `hm show` 依赖 `--script` 的解析结果，错误的跳过会传播。

验证：1328/1328 脚本全部可解析，共 355,800 行。

### 8.3 `hm show <script>` —— 阅读视图（格式契约）

```
hm show <script> 是阅读视图，不输出完整字节码。
```

**块切分规则：**

```
布尔物化折叠： X Y cmp jcc push0 jmp push1  ->  if(X <op> Y)
  （要求 jcc -> push1，jmp -> push1 之后；否则不折叠，以免丢控制流边）
直连分支折叠： X Y cmp jcc                  ->  if(X <op> Y) -> Bn
取反折叠：     X not jcc                    ->  if(X) / if(!X) -> Bn
逻辑链合并：   if(a) / if(b) / and           ->  if(a and b) -> Bn
值来源：  push8/16/32、0x13 pushv（局部变量 v0..v10）、call、折叠后的 cond
push 归入后续 call（参数来源）
块边界： jcc / jmp / end / switch 结尾处切
```

**操作数顺序（已用 VM 解释器验证，别搞反）**

```
cmp 的 handler 0x0803F230：
    r6 = stack[sp-1]（后压入 B）, r2 = stack[sp-2]（先压入 A）
    cmp r2, r6  ->  推 sign(A - B)
blt 的 handler 0x0803F2AA：只有栈顶 < 0 才跳
=>  push A; push B; cmp; blt 表示「A < B 时跳」，源码顺序即 A OP B。
```

早期版本曾把这个方向写反（渲染成 `B OP A`），等号对称所以看不出来 ——
**大小比较曾经全部是反的**，2024 年修复。

**可达性是 BFS 启发式。**

```
[no path found] 表示「BFS 没找到路径」，不是「确定不可达」。
边来自：jcc/jmp 的目标 + 该脚本 JUMP 表的全部代码偏移 + 非 jmp/end 块的顺序落下。
switch 的选择肢是经跳转表到达的：0x24 的操作数是 *(ctx+0x20) 的索引，
不是代码偏移（handler 0x0803F3D6）。
```

判断可达性时**不要用块数做指标** —— 折叠会合并块，块数会变；
用「可达代码字节数」才是尺度无关的。

想看逐条指令用 `hm disasm --script`。

**JUMP 块切分：**

```
跳转表 = 索引从 1 连续递增的最长后缀
前段 <= 4 对  ->  JUMP[metadata: ...]，不参与选项关联
前段 >  4 对  ->  JUMP[unparsed: N pair(s)]，布局未知，不当表用
```

**选择肢文本：** `call 0x024` 的末尾 N 个参数（N = 跳转表长度）即各选项的 STR 下标。
只在 469 这类脚本验证过；811 这类用 `call 0x047`，参数不是 STR 下标，暂不支持。

**头部 note 是权威说明，格式契约以 `hm show` 输出头部为准。**

```
# script #469  base=0x08531BB8  code=8132  jump=32  str=9
# blocks=18  reachable=12  (semantic view; ...)
# note: [no path found] is a HEURISTIC ...
```

### 8.4 VM 字节码：按地址

```bash
hm disasm --addr 0x08531BD0 --count 20
```

给地址和条数，不自动停。

### 8.5 ARM/Thumb 机器码：objdump

```bash
# 需要的两个地址都要自己查
#   起点：函数入口
#   终点：下一个符号地址，或已知大小

NEXT=$(arm-none-eabi-nm -n recon/fomt_cn/hmcn.elf | \
       awk '$1>"0800082c" && $2~/[Tt]/ {print $1; exit}')

arm-none-eabi-objdump -D -b binary -m armv4t -M force-thumb \
  --adjust-vma=0x08000000 \
  --start-address=0x0800082C --stop-address=0x$NEXT \
  recon/fomt_cn/rom/HMCN_original.gba
```

或直接看大小：

```bash
arm-none-eabi-nm -S recon/fomt_cn/hmcn.elf | grep -i func_0800082C
```

### 8.6 找调用点（扫全 ROM 的 bl）

```python
# Thumb bl 是 4 字节；计算目标地址
for off in range(0, len(rom)-4, 2):
    hw1, hw2 = u16(off), u16(off+2)
    if (hw1 & 0xF800) != 0xF000: continue
    if (hw2 & 0xD000) != 0xD000: continue
    S=(hw1>>10)&1; imm10=hw1&0x3FF
    J1=(hw2>>13)&1; J2=(hw2>>11)&1; imm11=hw2&0x7FF
    I1=1-(J1^S); I2=1-(J2^S)
    v=(S<<24)|(I1<<23)|(I2<<22)|(imm10<<12)|(imm11<<1)
    if S: v -= (1<<25)
    if 0x08000000+off+4+v == TARGET: ...
```

### 8.7 找 handler 的参数个数

```python
# 每个参数 pop 以 `subs r0, r2, #1` (0x1E50) 结尾；按 handler 精确区间数它
n = sum(1 for a in range(h, next_h, 2) if u16(a) == 0x1E50)
```

## §8b 匹配差异（`hm diff`）与卡点记录（`hm stuck`）

### 8b.1 `hm diff --addr <A> [--end <B>]`

把**已构建的 ROM** 与**原始 ROM** 在同一地址区间逐指令对齐，按四类输出差异配色：

```
kind   指令种类或立即数不同      -> 改 C 写法（类型/控制流/中间变量）
reg    指令相同、寄存器不同      -> 改变量声明/表达式顺序（或上 permuter）
order  指令相同、顺序不同        -> 拆表达式、调整依赖顺序
len    一侧多/少指令             -> 查内联、static、参数个数、函数边界
```

```bash
hm diff --addr 0x08050864 --end 0x080508DC            # 彩色
hm diff --addr 0x080943C0 --no-color                  # 无 ANSI
```

默认 `--end` = 起始 + 0x100。输出末尾给出一句结论（该改写法还是该调顺序）。
四类全 0 表示字节一致。

### 8b.2 `hm stuck --unit <片段> [--kind <k>] [--tried <写法>]`

把「为什么卡住」写进 `analysis/data/progress.json` 的 `units[].stuck_kind`
与 `units[].tried`，避免下次重复试同样的写法。

```bash
hm stuck --unit '0x08050864' --kind shape --tried '&= ~1'
hm stuck --unit '0x08050864' --tried 'volatile u8'
```

`--kind` 取值：`shape` / `alloc` / `sched` / `boundary` / `barrier` / `unknown`。
`barrier` = 指令种类不同但任何 C 写法都试不出来（当前 `0x080508C8` 属这类）。
`--unit` 用子串匹配；匹配到多个会报错并列出候选。

> 操作流程、六步落地recipe、编译器事实见 `analysis/METHODOLOGY.md`。

## §9 排错

### 9.1 构建红了

| 现象 | 查 |
|---|---|
| `ERROR: rom/HMCN_original.gba SHA1 不匹配` | ROM 被改了，换回基准 |
| `ERROR: ... 不存在` | `rom/` 缺失，放回 ROM |
| `make compare` 差异巨大 | `.incbin` 指向了错误的 ROM |
| 编译错误被吞 | 扫日志 `文件:行:列: error:`，不要看 `$?` |

### 9.2 账本对不上

```
hm verify 报 ERROR_CODE  -> 字节变了，函数搬家 / ROM 换了
hm verify 报 WARN_ROM    -> 字节对但 ROM SHA1 不同，可接受但记一笔
hm verify 报 exit 3      -> calls.json 格式错或文件缺失
```

### 9.3 中文输出乱码

```bash
export PYTHONIOENCODING=utf-8
```

### 9.4 ⚠ 符号名里的地址不可信

```
nm 中名字含地址的符号: 773
  名字地址 == 实际地址:  52  ( 6.7%)
  名字地址 != 实际地址: 721 (93.3%)
```

**原因**：`asm/`、`src/` 的标签沿用 **Stan 美版地址**，CN 布局漂移。

```bash
# 按地址定位必须用 nm 输出或查表
grep <符号名> data/generated/symbol_address_map.json
```

**`hm verify` 只校验「addr 处字节是否匹配记录」，不校验「addr 是否真是那个符号」。**
按名字填锚点 → 字节可能刚好匹配另一段代码 → 错误会被放过去。

### 9.5 ⚠ 地址陷阱

```
find_dialogue.py 里 TBL = 0x77B76C 是【文件偏移】
对应地址 = 0x08000000 + 0x77B76C = 0x0877B76C
不是 0x08077B6C（少一位）
```

---

## §10 逆向得来的格式参考

### 10.1 事件脚本（RIFF）

```
"RIFF" + size:u32 + "SCR "
  块顺序: CODE -> [JUMP] -> STR
  每块: tag(4) + len:u32 + payload   (len 为奇数时补 1 字节对齐)
  size 包含 12 字节头
```

### 10.2 脚本表

```
地址 0x080F8230（硬编码常量，非符号名推导）
1330 项 × u32；索引 1..1328 有效；index*4 取指针
```

### 10.3 VM 操作码尺寸（1328/1328 验证）

```
5 字节: 0x13 0x14 0x17 0x18 0x19 0x1A 0x1B 0x1C 0x1D 0x1E 0x21 0x24
3 字节: 0x22
2 字节: 0x23
1 字节: 其余
```

### 10.4 文本编码

```
hi 0x81-0x9F  ->  k = (hi-0x81)*189 + (lo-0x40)
hi 0xE0-0xEA  ->  k = (hi-0xC1)*189 + (lo-0x40)
ASCII < 0x80  ->  字面量

字模表 0x0877B76C (u16 per k, 0xFFFF = 无)
字模 -> 字符: data/generated/glyphs.csv

STR 块: count:u32 + offsets[count]:u32 + data
  结束符: 0x00 或 0x05 0x00
  换行:   0x05 后跟非零字节（消耗 2 字节）
  跳过:   0x0D 0x0A
```

### 10.5 地图表

```
地址 0x08105A24，66 项 × 0x28
+00 tiles  +04 palette  +08 palette2
+0C/+10/+14 tilemap0/1/2   +18 terrain  +1C terrain_map
+20 u16 width  +22 u16 height  +24 u8 indoor

指针为 0 = 该层不存在（合法，见 map 62-65）
```

### 10.6 tilemap（压缩！）

```
4 字节头: [type=0x70][decompressed_size: u24 LE]
算法: GBA 风格 RLE
  flag 字节管 8 个单位
  bit 置位 -> 重复接下来的 2 字节两次
  bit 清零 -> 原样复制 2 字节
  直到产出 decompressed_size 字节（最后一个 run 要截断）

验证: 66/66 张地图解压后 == w*h*2
```

**`w*h*2` 是解压后大小，不是存储字节数。绝不能从指针直接读 `w*h*2` 字节。**

### 10.7 实体

```
实体记录 = base + 0x70 + 0x14*(id-1)
  +08 byte   好感度 (0-255)
  +09 byte   bit0-4 值 / bit5 临时 / bit6 标志A / bit7 标志B
  +0A byte   bit0 标志C

0 = 主角, 43 = 狗, 44 = 马
```

---

## §11 CI 三层

### 11.1 命令

```bash
bash recon/fomt_cn/scripts/ci.sh                  # 全部
bash recon/fomt_cn/scripts/ci.sh --layers 2       # 只账本
bash recon/fomt_cn/scripts/ci.sh --no-rom         # B1：不依赖 ROM
bash recon/fomt_cn/scripts/ci.sh --self-test      # CI 自身健全性
```

### 11.2 三层

| 层 | 内容 | 失败 |
|---|---|---|
| 1 | 构建守卫（ROM SHA1 / incbin / make / compare / cmp）| exit 1 |
| 2 | 账本（hm verify / backfill / symbol_map）| exit 1 |
| 3 | 审计报告（永不阻断）| exit 0 |

### 11.3 pre-commit 分流

```
src/ asm/ assets/ Makefile .lds rom/  ->  层1+2+3 + self-test（会重建）
recon/fomt_cn/scripts/ analysis/data/ ->  层2 + self-test（不重建）
其它（文档）->  层2（不重建）
```

安装：

```bash
cd D:/Gba
git config core.hooksPath recon/fomt_cn/scripts/hooks
```

### 11.4 self-test 7 条断言

```
1-2  ERR_RE 白名单（命中标准格式，不命中裸 error:）
3-5  SHA1 校验函数（正确返回 0，错误/缺失返回非 0）
6    calls.json 格式错 -> hm verify exit 3
7    data/README.md §3.1 退出码表契约完整
```

**新增断言的前提：一个真实的坑已经发生过（或极可能发生），且没有其他机制能拦住它。不为「可能有用」加断言。**

---

## §12 硬规则

### 12.1 三条不许绕过

```
规则 1  层1 失败 -> 修源码，不许改账本绕过
规则 2  层2 hm verify 失败 -> 查 ROM / 锚点漂移，不许删锚点绕过
规则 3  层2 build_evidence 自洽失败 -> 修构建，不许改账本字符串绕过
```

### 12.2 写操作规则

```
generated/ 禁止手改
.incbin 必须指向 rom/HMCN_original.gba
锚点 bytes 必须是 16 字节原始字节，不是半字
addr 必须来自 nm 输出或 symbol_address_map，不能从符号名解析
文本改动长度必须 <= 原长度（回写前校验）
```

---

## §13 常用单行命令速查

```bash
# 构建 + 验证
cd recon/fomt_cn && make clean && make -j8 && make compare

# 全量 CI
bash recon/fomt_cn/scripts/ci.sh

# 重新生成所有表
hm gen --only opcodes_sizes && hm gen --only glyphs && hm gen --only scripts && hm gen --only maps && hm gen --only syscalls

# 查文本
hm find-text <中文> [--by-script]

# 看脚本文本 / 地图
hm show-text <idx>
hm show-map <idx> --mode kind

# 取锚点
hm anchor --addr 0x<addr> --note "..."

# 校验账本
hm verify [--todo]

# 反汇编
arm-none-eabi-objdump -D -b binary -m armv4t -M force-thumb --adjust-vma=0x08000000 \
  --start-address=0x<start> --stop-address=0x<end> rom/HMCN_original.gba
hm disasm --addr 0x<addr>
```

---

## §14 账本口径（`data/progress.json`）

```json
{
  "counts": { "done": 1455, "partial": 54, "unknown": 45, "todo": 13 },
  "_meta": {
    "counts_detail": { ... },
    "known_issue": [ ... ],
    "text_format": { ... },
    "tilemap_format": { ... },
    "symbol_drift": { ... },
    "evidence_audit": { "unit_scope": 14, "build_scope": 1482, "global_scope": 0 }
  }
}
```

**`evidence_scope` 三档**：

| 档 | 含义 |
|---|---|
| `unit` | 有独立可校验证据 |
| `build` | 仅由全局 make compare 担保，但有 obj 来源 |
| `global` | 只有全局结论，无单元级来源 |

`mapping_check` 三档：`confirmed`（源文件有定义）/ `asm`（内联汇编或 .incbin）/ `unchecked`（无源文件）。

---

## §15 提交前自检清单

```
[ ] make compare 输出 OK（不是靠旧 build/）
[ ] hm verify exit 0
[ ] 改过 generated/ 的话跑过对应 --check
[ ] 新增锚点的 note 能逐条对上指令
[ ] 新增锚点的 addr 来自 nm 或 hm disasm 确认过语义
[ ] 没有手改 generated/
[ ] 没有把 .incbin 指回 HMCN.gba
[ ] 中文输出设了 PYTHONIOENCODING=utf-8
```