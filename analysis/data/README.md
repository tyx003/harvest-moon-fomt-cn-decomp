# data/ 目录说明

> **本目录分两层：`generated/` 可重建，`curated/` 是资产。**

---

# §1 目录

```
data/
├── rom.json               ROM 身份
├── generated/             从 ROM 自动生成（可 rm -rf 重建）
└── curated/               人工维护（改动必须带 evidence）
```

**规则：**

```
generated/  →  任何人不许手改；hm gen 会覆盖
curated/    →  手改；每条新增/修改必须带 evidence 或 needs_review
```

---

# §2 锚点规则（重要，写死）

## 2.1 `bytes` 固定 16 字节

```
从 addr 开始，取 16 字节 = 32 个 hex 字符。
不足 16 字节时：取到文件尾，并置 "truncated": true。
```

**为什么是 16：**

```
太短  → 碰撞概率高（8 字节在 8MB ROM 里已有 1e-6 量级碰撞）
太长  → 函数边界外 1 字节改动就误报
16 字节 = 4 条 Thumb 指令 = 一个稳定的函数序言特征
```

## 2.1b `bytes` 是**原始字节**，不是半字

```
✅ 正确: "00b5021c107a4018..."   (hexdump 顺序，小端)
❌ 错误: "b5001c027a101840..."   (把半字当字节，读出来会错)

验证方法：和 objdump 输出对照
  objdump:  b500 1c02 7a10 1840        <- 半字
  bytes  :  00 b5 02 1c 10 7a 40 18    <- 原始字节
```
## 2.2 `addr` 是「证据位置」，不是函数入口

```
✅ 正确: addr = 0x0809DDA8，这是 byte[record+8] += n 那条指令的地址
❌ 误解: addr 必须是函数起始地址

一个函数可以有多条证据（不同指令），addr 各自独立。
```

## 2.2b `addr` 选取标准

```
addr 应指向「能独立支撑该语义结论的最短连续指令序列」的起始位置。
```

**具体要求：**

| 情况 | 锚定位置 |
|---|---|
| 线性指令序列 | 序列的第一条 |
| 被调函数实现语义 | **被调函数内**的关键指令（note 里注明调用点地址）|
| 跳转表 | 表的起始 |
| switch 分支 | 分支入口 |

**不要：**

```
❌ 指向函数中段某条无关指令
❌ 证据跨指令边界（比如从 push 中间开始）
❌ 指向调用点却不注明被调函数
```

**判断方法**：问「如果这段字节变了，我的结论还成立吗？」
如果答案是「不一定」，说明锚错了位置。

## 2.2c `confidence: confirmed` 的判定标准

```
confirmed = 锚点已通过 hm verify
           且 note 描述的行为与反汇编指令**逐条对应**
```

**「逐条对应」的意思：能指出具体哪条指令实现了什么。**

例（0x7D 好感度 += n）：

```
809dda8:  push {lr}
809ddaa:  adds r2, r0, #0        ; r2 = record
809ddac:  ldrb r0, [r2, #8]      ; r0 = byte[record+8]   <- 读好感度
809ddae:  adds r0, r0, r1        ; r0 += n               <- 加
809ddb0:  cmp  r0, #0
809ddb2:  bge  0x809ddb8         ; if (x < 0)            <- 下界钳位
809ddb4:  movs r0, #0            ;   x = 0
809ddb6:  b    0x809ddbe
809ddb8:  cmp  r0, #255
809ddba:  ble  0x809ddc0         ; if (x > 255)          <- 上界钳位
809ddbc:  movs r0, #255          ;   x = 255
```

note 写成 `byte[record+8] += n; clamp 0-255` 能对上每一条指令 → **confirmed** ✓

**仅「地址对得上」不够。**

**反例（应标 documented 或 guess）：**

```
note: "好感度相关"          ← 说不出哪条指令加了什么
note: "0x0809DDA8 是加好感"  ← 只是重复地址，没有行为描述
```
## 2.3 完整格式

```json
{
  "addr": "0x0809DDA8",
  "bytes": "00b5021c107a4018002801da002002e0",
  "truncated": false,
  "note": "byte[record+8] += n；钳位 0-255",
  "verified_rom_sha1": "12671948b0aafa155237973fc709fc21348c07c7"
}
```

| 字段 | 必需 | 说明 |
|---|---|---|
| `addr` | ✅ | 证据所在地址（不一定是函数入口）|
| `bytes` | ✅ | 16 字节指纹（32 hex 字符）|
| `truncated` | 仅不足 16 字节时 | 取到文件尾 |
| `note` | ✅ | 人话说明这条证据证明了什么 |
| `verified_rom_sha1` | ✅ | 填锚点时的 ROM SHA1 |

## 2.4 没有锚点的条目

```json
{
  "confidence": "documented",
  "evidence": null,
  "needs_review": true
}
```

**`needs_review: true` 的条目会让 `hm verify` 返回非 0。** 这是刻意的：

```
未复核的条目 = 技术债。CI 必须拦住，否则 hm verify --todo
列出来了但没人管，等于白列。
```

---

# §3 退出码约定

## 3.1 `hm verify`

| 退出码 | 含义 | 典型场景 | 谁的问题 |
|---:|---|---|---|
| 0 | 通过 | 全部锚点 OK，无 needs_review | — |
| 1 | 检查失败 | 锚点字节不匹配、needs_review 条目存在、verified_rom_sha1 不一致（WARN_ROM 不阻断，不算 1） | 数据 / ROM |
| 2 | 已废弃 | 旧版「文件缺失」语义，现已不再返回 | — |
| 3 | 工具异常 | calls.json 不存在、JSON 格式错、读 progress.json 失败、依赖缺失 | 环境 / 脚本 |

**`--strict` 时 `WARN_ROM` 返回 1。**

```
1 = 你的数据/ROM 有问题      -> 修数据或换回正确 ROM
3 = 工具或环境坏了           -> 修脚本/装依赖，不要怀疑数据
```

**退出码 2 保留说明**：旧版曾用于「generated/ 缺失」。现统一归入 3（工具异常），
保留此行使按旧记忆排查的人不会误判。

## 3.2 `hm gen --check`

| 情况 | 退出码 |
|---|---:|
| 生成结果与磁盘一致 | **0** |
| 有差异 | **1** |

## 3.3 `hm test`

| 情况 | 退出码 |
|---|---:|
| 全部通过 | **0** |
| 有 diff | **1** |
| 有异常（冒烟失败） | **2** |

---

# §4 `hm gen --check` 的语义

**不是只比对文件头，而是完整重新生成再逐文件 diff。**

```
理由：能发现「ROM 没变但生成逻辑改了」的情况。
代价：慢（约 10-20 秒，要解析 1328 个脚本）。
      CI 可以接受；本地开发用 hm gen 不带 --check。
```

## 4.1 依赖关系

```
hm verify  依赖  generated/ 存在
          缺失时 exit 2，并提示「先跑 hm gen」
          绝不静默通过
```

---

# §4b ⚠ ROM 基准

```
基准 ROM: D:/Gba/HMCN - 副本.gba
SHA1   : 12671948b0aafa155237973fc709fc21348c07c7
```

**`D:/Gba/HMCN.gba` 是已打补丁的版本（SHA1 `8e7164...`），不能作为锚点基准。**

所有锚点必须针对基准 ROM 生成。

---

# §5 ROM 身份

## 5.1 `data/rom.json`

```json
{
  "name": "Harvest Moon - Friends of Mineral Town (CN)",
  "file": "HMCN.gba",
  "size": 8388608,
  "sha1": "12671948b0aafa155237973fc709fc21348c07c7",
  "base": "0x08000000",
  "region": "CN",
  "build": "fan-translation",
  "notes": "基于美版汉化；脚本指令编号与美版不同"
}
```

## 5.2 生成数据的指纹

```json
{
  "_generated": {
    "rom_sha1": "12671948b0aafa155237973fc709fc21348c07c7",
    "generator": "hm gen scripts",
    "tool_version": "0.1.0"
  },
  "data": [ ... ]
}
```

---

# §5b ⚠ ARM 机器码 vs VM 字节码

**两套完全不同的指令集，别混用：**

| 目标 | 工具 | 说明 |
|---|---|---|
| 引擎函数（如 `0x0809DDA8`） | `objdump -M force-thumb` | ARM7TDMI 机器码 |
| 事件脚本（如 `0x08531BD0`） | `hm disasm` | VM 字节码 |

```bash
# 引擎代码
arm-none-eabi-objdump -D -b binary -m armv4t -M force-thumb \
    --adjust-vma=0x08000000 --start-address=0x0809DDA8 \
    --stop-address=0x0809DDB8 "HMCN - 副本.gba"

# VM 字节码
hm disasm --addr 0x08531BD0
```

**锚点（`hm anchor`）只取字节，不反汇编，两种都能用。**

---

# §6 填锚点的工作流（重要）

```bash
# 1. 找到证据地址
hm disasm --addr 0x0809DDA8 --count 10

# 2. 输出里直接有可复制的锚点：
#    evidence_bytes: b500 1c02 7a10 1840 c01c 0a30 ...

# 3. 粘贴进 calls.json

# 4. 立刻验证（不要攒一批）
hm verify --todo
```

**每填一条立刻验一次。** 攒一批再验，一旦锚点规则理解有偏差，返工量会很大。

---

# §7 ⚠ 符号名中的地址不可作为实际地址使用

```
func_0800FF8C 的实际地址是 0x0800FF6C，不是 0x0800FF8C。
```

**原因**：`asm/` 与 `src/` 中的标签沿用 **Stan 美版（US）的地址命名**（见 recon/fomt_cn/README.md）。
CN 版布局漂移，函数大小略有不同，所以名字里的地址是 US 地址，不是 CN 地址。

**规模**：

```
nm 中名字含地址的符号: 773
  名字地址 == 实际地址:  52  (6.7%)
  名字地址 != 实际地址: 721 (93.3%)
```

**规则（写死）**：

```
符号名中的地址不可作为实际地址使用。
所有按地址定位的操作必须用 nm 输出或查 symbol_address_map.json。
已知 more_items.o 8 个符号漂移（全量扫描后实际共 721 个，见下表）。
```

**全量扫描结果**（`data/generated/symbol_address_map.json`）：

```
名字含地址的符号: 773
  一致:  52
  漂移: 721   <- more_items.o 的 8 个只是首批发现
```

**CI 保护**：`ci.sh` 层2 会用 nm 重新扫描并与该 json 比对，不一致直接 fail。

**为什么这条重要**：`hm verify` 只校验「addr 处的字节是否与记录的 16 字节一致」，
**不校验「这个 addr 是否真是那个符号」**。如果锚点按名字里的地址填，
字节可能刚好匹配另一段代码，错误会被放过去。

**自检方法**：填锚点前先跑

```bash
hm disasm --addr <地址>     # 确认反汇编内容与你要证明的语义相符
grep <符号名> data/generated/symbol_address_map.json
```

已知 `more_items.o` 的 8 个符号全部漂移（首批发现）。

---

# §8 `□` 是合法未知字符标记

```
当前: 2639 / 6448 个字模为 □ (40.9%)，索引 3830..6469
```

**`□` 不是错误，是「未知字符」的合法占位符。** OCR 没能识别出的字模统一记为 `□`。

## 8.1 三条边界（写死）

**① 渲染**

```
□ 必须显示为明确的方框占位，不能显示为空白。
空白会让用户以为「这里没字」，方框明确表达「这里有字但还不认识」。
```

**② 搜索与统计**

```
hm find-text / 文本统计中，□ 显式排除或标注「含未识别字符」，不参与搜索匹配。
```

**③ `hm gen --check` 比对**

```
□ 对 □            → 一致
□ 对实际字符       → 不一致（会报出来）
实际字符 对 实际字符 → 正常比较
```

**这样以后手修了一部分，`--check` 能精确报出「哪些字模从 □ 变成了实际字符」。**

## 8.2 位置

```
analysis/glyph_map_ocr.csv        当前位置（未进 generated/）
data/generated/glyphs.csv         未来位置
```

**进 generated/ 时必须在文件头写明「含 2639 个 □」。**

**CI 统计**：`ci.sh --no-rom` 会报告当前 □ 数量（不阻断），手修后能看到变化。

## 8.3 原始 OCR 备份

```
analysis/glyph_map_ocr.csv.raw_zao
  替换前的版本，2639 处为 "唣"（OCR 失败的默认输出）
  保留用于对比：确认哪些是占位、哪些是真识别结果
```

## 8.4 手修流程（写死）

```bash
# 1. 改源文件（不是 generated/）
vi analysis/glyph_map_ocr.csv

# 2. 重新生成
hm gen --only glyphs

# 3. 确认 unknown_count 变化
hm gen --only glyphs --check
#   up to date (6448 rows, 2539 unknown)   <- 2639 -> 2539，说明修了 100 个

# 4. 提交（源 CSV + generated 一起）
git add analysis/glyph_map_ocr.csv data/generated/glyphs.csv
```

**不能直接改 `data/generated/glyphs.csv`** —— `generated/` 是随时可重建的目录，手改会被下次 `hm gen` 覆盖。

## 8.5 两层比对（`hm gen --only glyphs --check`）

| 层 | 比什么 | 能发现 |
|---|---|---|
| 第一层 | generated 与源 CSV 的**内容**（逐行 index,char）| 任何字符变化，含 □ → 实际字符 |
| 第二层 | `_generated.unknown_count` 与实际 □ 数量 | 只改 metadata 不改内容 |

**只做第一层会漏掉**「源 CSV 里 □ 数量变了但内容没变」的情况。

`generated/glyphs.csv` 头部：

```
# _generated: glyph table copied from glyph_map_ocr.csv
# source_sha1=f67a6c86...
# unknown_count=2639
# rom_sha1=12671948...
# generator=hm gen --only glyphs
```
