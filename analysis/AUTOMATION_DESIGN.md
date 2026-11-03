# 自动化工作流设计

> 目标：把这几轮逆向的成果从「一次性脚本 + prose 文档」变成**可重复执行的工具链**。

---

# §1 现状的问题

```
analysis/  453 个 .py    <- 每轮探索写一个，用完就废
           39 个 .md     <- 知识在 prose 里，代码读不到
           616 个文件    <- 找不到哪个是权威实现
```

**三个具体痛点：**

1. **同一个解析逻辑写了 20 遍**（每个脚本都重新实现 RIFF 块解析）
2. **语义知识不能复用**（`0x7D = 加好感度` 只写在 md 里，代码里没有）
3. **没有回归保护**（改了东西不知道有没有破坏别的）

---

# §2 目标结构

```
recon/fomt_cn/
├── hm/                     核心库
│   ├── __init__.py
│   ├── rom.py              ROM 访问、脚本表、RIFF 块解析
│   ├── opcodes.py          操作码表（尺寸 + 名称）
│   ├── disasm.py           线性反汇编 + 标签
│   ├── text.py             字模编解码
│   ├── render.py           RM 风格渲染器
│   ├── calls.py            call 语义查询
│   ├── entities.py         实体/关系
│   ├── patch.py            补丁应用
│   └── verify.py           完整性校验
│
├── data/                   单一真相源
│   ├── opcodes.json
│   ├── calls.json
│   ├── entities.json
│   ├── maps.json
│   └── glyphs.csv
│
├── tools/hm.py             统一 CLI
├── tests/golden/           黄金输出
│   ├── script_469.rm
│   └── script_750.rm
│
└── analysis/               历史归档（只读）
```

---

# §3 数据格式

## 3.1 `data/opcodes.json`

```json
{
  "0x23": { "name": "push8",  "size": 2, "category": "push" },
  "0x21": { "name": "call",   "size": 5, "category": "call" },
  "0x12": { "name": "cmp",    "size": 1, "category": "compare" },
  "0x18": { "name": "jmp",    "size": 5, "category": "branch" },
  "0x20": { "name": "end",    "size": 1, "category": "terminator" }
}
```

**`category` 决定渲染行为：**

| category | 渲染 |
|---|---|
| `action` | 单独一行，可编辑 |
| `query` | 折叠进条件 |
| `branch` | 生成标签 |
| `push` | 参与表达式 |
| `compare` | 生成比较 |

## 3.2 `data/calls.json`（核心成果）

```json
{
  "0x7C": {
    "name": "readFriendship",
    "label": "读好感度",
    "args": 1,
    "category": "query",
    "returns": "friendship",
    "confidence": "confirmed",
    "evidence": "反汇编 0x0809DD74: byte[record+8]"
  },
  "0x7D": {
    "name": "addFriendship",
    "label": "好感度 += n",
    "args": 2,
    "category": "action",
    "confidence": "confirmed",
    "evidence": "反汇编 0x0809DDA8: byte[+8] += n, 钳位 0-255"
  },
  "0x2F": {
    "name": "setPortrait",
    "label": "立绘",
    "args": 1,
    "argRange": [0, 183],
    "category": "action"
  }
}
```

**`confidence` 三档：**

```
confirmed  <- 反汇编或实测验证过
documented <- 来自 FOMT-DOC，未验证
guess      <- 推测，仅用于显示
```

**编辑器/渲染器只对 `confirmed` 提供编辑功能。**

## 3.3 `data/entities.json`

```json
{
  "0":  { "name": "主角",     "en": "Player" },
  "16": { "name": "优",       "en": "Stu" },
  "17": { "name": "杰夫",     "en": "Jeff" },
  "43": { "name": "狗",       "en": "Dog" },
  "44": { "name": "马",       "en": "Horse" }
}
```

---

# §4 CLI 设计

```bash
# 基础设施
hm rom HMCN.gba                设置当前 ROM
hm verify                      全脚本解析 + SHA1 校验

# 查看
hm scripts                     列出 1328 个脚本
hm show 469                    RM 渲染
hm show 469 --raw              带字节码对照
hm disasm 469                  纯反汇编
hm text 469                    文本表
hm call 0x7D                   call 语义
hm opcode 0x23                 操作码说明

# 搜索
hm find-text 看漫画             按中文搜脚本
hm find-call 0x7D              哪些脚本用了这个 call
hm find-bytes 23 2C 23 00      按字节模式搜

# 修改
hm patch 0x08502F13 18         改 1 字节
hm patch-file fixes.txt        批量补丁
hm diff OTHER.gba              对比两个 ROM

# 维护
hm regen-data                  从 ROM 重新生成 data/
hm test                        跑黄金测试
```

**输出全部是文本，可以直接 diff。**

---

# §5 黄金测试

## 5.1 锁定渲染输出

```
tests/golden/script_469.rm       #469 竹筐商店的 RM 渲染结果
tests/golden/script_750.rm       #750 看漫画
tests/golden/script_172.rm       #172 牧场出口
```

**改渲染器后跑 `hm test`，输出 diff 必须是有意为之。**

## 5.2 数据校验

```
✓ 1328/1328 脚本可解析
✓ 所有 call id 在 data/calls.json 里（或明确标记 unknown）
✓ 所有跳转目标落在指令边界
✓ 所有字符串索引在范围内
✓ SHA1 == 12671948b0aafa155237973fc709fc21348c07c7
```

## 5.3 补丁校验

```
每个补丁记录：地址 + 原值 + 新值
应用前检查原值匹配（防止补丁打错位置）
应用后重新解析验证
```

---

# §6 迁移计划

## 阶段 1：核心库（1-2 天）

```
- rom.py：抽出现有脚本里重复 20 遍的 RIFF/脚本表逻辑
- text.py：字模编解码（现在散在 10+ 个脚本里）
- disasm.py：反汇编
- opcodes.py + data/opcodes.json
验收：hm disasm 469 输出正确
```

## 阶段 2：渲染（1 天）

```
- render.py：RM 风格渲染
- data/calls.json：把 EVENT_CALL_REFERENCE.md 转成 JSON
验收：hm show 469 输出与 EXAMPLE_EVENT_469.md §2 一致
```

## 阶段 3：CLI + 测试（1 天）

```
- tools/hm.py
- tests/golden/
验收：hm verify 全绿
```

## 阶段 4：清理（半天）

```
- 把 453 个脚本按用途归类到 analysis/legacy/
- 找出还被引用的（导入、数据文件），其余归档
- 更新 39 个 md 的头部，指向新的权威实现
```

---

# §7 关键决策

## 7.1 数据从 ROM 生成 vs 人工维护

| 数据 | 来源 |
|---|---|
| 脚本表 | **生成**（读 0x080F8230）|
| RIFF 块结构 | **生成** |
| 字模表 | **生成**（但 OCR 结果需人工修正）|
| 地图表 | **生成** |
| 操作码尺寸 | **生成**（从 1328 脚本反推验证）|
| **call 语义** | **人工**（这是逆向成果，ROM 里没有） |
| 实体名 | **人工**（从文档/游戏）|

## 7.2 为什么 call 语义要人工维护

```
ROM 里只有 call id 和跳转地址。
「0x7D = 加好感度」是我反汇编 0x0809DDA8 得出的结论。
这个结论必须显式写下来，否则下次还得重新逆向。
```

## 7.3 编辑器怎么接

```
编辑器读 data/*.json 而不是硬编码表。
这样逆向有新发现 -> 更新 JSON -> 编辑器自动获得。
```