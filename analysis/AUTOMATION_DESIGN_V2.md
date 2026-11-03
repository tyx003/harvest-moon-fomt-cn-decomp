# 自动化工作流设计 v2

> v1 的评审意见全部采纳。本版新增：ROM 指纹、人工数据锚点校验、
> `hm gen --check`、黄金测试扩容、阶段顺序调整。

---

# §1 ROM 元数据（新增，一切的基础）

## 1.1 `data/rom.json`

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

## 1.2 所有生成数据带指纹

```json
{
  "_generated": {
    "rom_sha1": "12671948b0aafa155237973fc709fc21348c07c7",
    "generator": "hm gen scripts",
    "tool_version": "0.1.0",
    "generated_at": "2026-11-03T12:00:00+08:00"
  },
  "scripts": [ ... ]
}
```

**`hm gen --check` 对比 `_generated.rom_sha1` 与当前 ROM，不一致直接报错。**

---

# §2 人工数据的锚点校验（核心补充）

## 2.1 问题

```
calls.json 里写："evidence": "反汇编 0x0809DDA8"
半年后：没人知道那个地址现在还对不对。
ROM 换了版本：所有结论都变成「传说」。
```

## 2.2 方案：字节指纹锚点

每个人工条目必须带一个**能在 ROM 里验证的锚点**：

```json
{
  "0x7D": {
    "name": "addFriendship",
    "label": "好感度 += n",
    "args": 2,
    "category": "action",
    "confidence": "confirmed",

    "evidence": {
      "addr": "0x0809DDA8",
      "bytes": "b5001c027a101840",
      "note": "byte[record+8] += n；钳位 0-255",
      "verified_rom_sha1": "12671948b0aafa155237973fc709fc21348c07c7"
    }
  }
}
```

**`bytes` = 该地址开始的 8-16 字节指纹。**

## 2.3 校验逻辑

```c
enum VerifyResult { OK, WARN_ROM, ERROR_CODE };

VerifyResult verifyEvidence(const Evidence& e, const Rom& rom) {
    if (!rom.contains(e.addr, e.bytes.size())) return ERROR_CODE;
    if (rom.bytesAt(e.addr, e.bytes.size()) != e.bytes)
        return ERROR_CODE;        // 代码变了 → 结论作废
    if (rom.sha1() != e.verified_rom_sha1)
        return WARN_ROM;          // 换了 ROM，代码没变 → 提示复核
    return OK;
}
```

**三档结果：**

| 结果 | 含义 | 处理 |
|---|---|---|
| `OK` | 代码和 ROM 都对得上 | 通过 |
| `WARN_ROM` | 字节对得上，但 ROM SHA1 不同 | 警告，不阻断 |
| `ERROR_CODE` | 字节对不上 | **失败**，该条目必须重新复核 |

**为什么用字节而不是纯 SHA1：** 反编译构建后 SHA1 会变，但只要代码没变，结论仍成立。

## 2.4 没有锚点的条目

```json
  "0x2F": {
    "confidence": "documented",
    "evidence": null,          // 允许为空
    "needs_review": true       // 显式标记
  }
```

**`hm verify` 会把所有 `needs_review: true` 的条目列出来，作为待办。**

---

# §3 数据分层

## 3.1 目录

```
data/
├── rom.json                  ROM 元数据（人工，极少变）
│
├── generated/                ← 从 ROM 自动生成，可完整重建
│   ├── scripts.json          脚本表（1328 条）
│   ├── maps.json             66 张地图表
│   ├── opcodes_sizes.json    操作码尺寸（从 1328 脚本反推验证）
│   ├── glyphs.csv            字模表（OCR 原始）
│   ├── entities_raw.json     实体原始数据
│   └── calls_usage.json      所有 call id 的调用次数
│
└── curated/                  ← 人工维护，必须带锚点
    ├── calls.json            call 语义（核心成果）
    ├── entities.json         实体名
    ├── opcodes_names.json    操作码名称与类别
    ├── glyphs_fixed.csv      修正后的字模表
    └── mapnames.json         地图名
```

**规则：`generated/` 可以随时 `rm -rf` 重建；`curated/` 是资产，改动必须带 evidence。**

---

# §4 CLI（补充 `gen`）

```bash
# ROM
hm rom HMCN.gba                设置当前 ROM（写 rom.json）

# 生成
hm gen                         重新生成 data/generated/
hm gen --check                 只比对不写入；不一致 exit 1（CI 用）
hm gen --only scripts          只生成某一项

# 校验
hm verify                      全量校验：
                                  - ROM SHA1
                                  - 1328/1328 脚本可解析
                                  - generated/ 与 ROM 一致
                                  - curated/ 锚点全部 OK
                               失败返回非 0
hm verify --strict             把 WARN_ROM 也当失败
hm verify --todo               列出 needs_review 的条目

# 查看
hm show 469 [--raw]            RM 渲染 / 带字节码
hm disasm 469                  反汇编
hm disasm --addr 0x0809DDA8    按地址反汇编（填 evidence 用）
hm text 469                    文本表
hm call 0x7D                   call 语义
hm opcode 0x23                 操作码说明

# 搜索
hm find-text 看漫画
hm find-call 0x7D
hm find-bytes 23 2C 23 00

# 修改
hm patch 0x08502F13 18
hm patch-file fixes.txt
hm diff OTHER.gba

# 测试
hm test                        黄金测试
hm test --smoke                全量冒烟（只要求不抛异常）
```

**`hm disasm --addr` 是填 evidence 的关键工具** —— 评审说得对，没有它就只能手工查 ROM。

---

# §5 黄金测试（扩容）

## 5.1 三层

```
第 1 层  冒烟：1328 个脚本全部 parse，不抛异常
第 2 层  黄金：40 个代表性脚本的渲染结果锁定
第 3 层  数据：curated/ 锚点校验
```

## 5.2 黄金脚本自动选取

**特征向量：**

```python
def features(script):
    return (
        len_bucket(script.code_len),        # 长度分桶: <64, <256, <1024, <4096, 更大
        opcode_count_bucket(script),        # 不同操作码数: <5, <10, <20, 更多
        script.has_jump,                    # 是否有 JUMP 块
        script.has_choice(),                # 是否含 0x24/0x26-0x2B
        script.has_switch(),                # 是否含 0x24 (switch)
        str_count_bucket(script),           # 文本条数: 0, <5, <20, 更多
        script.has_warp(),                  # 是否含 call 0x16
        script.has_entity_ops(),            # 是否含 0x7C-0x83
    )
```

**选取算法：贪心集合覆盖**

```python
def select_golden(scripts, k=40):
    all_feats = set()
    for s in scripts: all_feats |= set(features(s))
    chosen, covered = [], set()
    while len(chosen) < k and covered != all_feats:
        best = max(scripts, key=lambda s: len(set(features(s)) - covered))
        chosen.append(best)
        covered |= set(features(best))
    return chosen
```

**加上固定必须项：**

```
#469  竹筐商店（文本+选择肢+钱判断）
#750  看漫画（多角色+立绘）
#172  牧场出口（warp+骑乘检查）
#811  电视购物（5 选项）
#318  菜谱（嵌套选择肢）
#1    最小脚本
#168  最大脚本（4760 字节）
```

## 5.3 黄金文件格式

```
tests/golden/script_0469.rm
tests/golden/script_0750.rm
...
tests/golden/MANIFEST.json     ← 记录每个文件对应的脚本号和 ROM SHA1
```

```json
{
  "rom_sha1": "12671948b0aafa155237973fc709fc21348c07c7",
  "files": [
    { "script": 469, "file": "script_0469.rm", "reason": "manual: 竹筐商店" },
    { "script": 87,  "file": "script_0087.rm", "reason": "auto: 长度分桶2 + has_switch" }
  ]
}
```

## 5.4 更新黄金的流程

```bash
hm test                     # 看 diff
# 确认 diff 是有意为之
hm test --update            # 重新生成黄金文件（必须人工确认）
git diff tests/golden/      # 提交前再 review 一遍
```

---

# §6 阶段规划（按评审调整）

## 阶段 0：最小可用（半天）

```
hm/rom.py        ROM 读取、SHA1、脚本表、RIFF 块
hm/disasm.py     按地址/按脚本反汇编
tools/hm.py      hm rom / hm disasm / hm disasm --addr
data/rom.json
```

**验收：`hm disasm --addr 0x0809DDA8` 能直接反汇编。**

**这一步是填 `calls.json` 的前置工具。**

## 阶段 1：calls.json（1 天）

```
用阶段 0 的工具逐个核对 evidence，填入 bytes 锚点
hm verify --todo 列出未完成条目
```

**验收：`hm verify` 锚点全部 OK。**

## 阶段 2：生成 + 校验（1 天）

```
hm gen / hm gen --check
data/generated/ 全套
hm verify 全绿
```

## 阶段 3：渲染 + CLI 完整（1 天）

```
hm/render.py
hm show / hm text / hm find-*
```

## 阶段 4：黄金测试（半天）

```
自动选取 40 个脚本
三层测试 + --update 流程
```

## 阶段 5：归档（半天）

```
453 个脚本 → analysis/legacy/
39 篇 md 加头部指向新实现
```

---

# §7 CI 集成

```yaml
# .github/workflows/hm.yml
jobs:
  verify:
    steps:
      - run: hm gen --check        # 生成数据与 ROM 一致
      - run: hm verify             # 锚点全部 OK
      - run: hm test --smoke       # 1328 脚本全量冒烟
      - run: hm test               # 黄金渲染不漂移
```

**任何一步失败就阻断合并。**

---

# §8 与原方案的差异总结

| 项 | v1 | v2 |
|---|---|---|
| ROM 身份 | 无 | `data/rom.json` + 所有生成数据带 SHA1 |
| 人工数据校验 | `evidence` 字符串 | **字节指纹锚点 + 三档结果** |
| 生成命令 | 无 | `hm gen` / `hm gen --check` |
| 黄金测试 | 3 个手工选 | **40 个自动选 + 全量冒烟** |
| 阶段顺序 | 先做 calls.json | **先做 rom.py + disasm.py** |
| 未完成条目 | 无跟踪 | `needs_review` + `hm verify --todo` |