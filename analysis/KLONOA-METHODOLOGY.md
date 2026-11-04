# Klonoa 方法论提取 → HM-FOMT 改进清单

> 来源：本地快照 `D:\Gba\ref\kl-eod-decomp-mizuchi-run-VoiceLookupAndApply`（非 git 克隆，无历史）。
> 所有条目注明来源文件。**标「需本项目验证」的具体写法，在 HM-FOMT 上未经 `make compare` 验证前不可信。**

---

## 0. 范围说明（先纠正任务前提）

| 任务点名的材料 | 实际状态 |
|---|---|
| `docs/learnings/agbcc-source-shape-levers.md` | **不存在**。全仓只有 3 个 `.md`：`CLAUDE.md`、`README.md`、`docs/symbol_map.md` |
| `docs/learnings/agbcc-asm-barriers.md` | **不存在** |
| Transmuter | 全仓零命中 |
| 「非匹配函数原因分类」文档 | **不存在**。原因记录在 GitHub issues，见 §2 |

因此 §1 的杠杆清单是**从现有文件里能提取到的全部**，比任务预期的薄得多。
§2 的分类策略里，凡标注「推导」的部分是我的综合，不是仓库原文。

---

## 1. 源码形态杠杆清单

仓库里明确写出的杠杆只有下面几条，按类别：

| 类别 | 杠杆 | 依据 | 需本项目验证？ |
|---|---|---|---|
| 头文件顺序 | **include 顺序一经确定不可重排**，会改变匹配结果 | `CLAUDE.md:47` | 是（HM 用 C++ 前端，影响面可能更大） |
| 类型宽度 | 用「与汇编操作宽度一致」的整型（`u8/u16/u32`、`s8/s16/s32`、`vu8` 等） | `mizuchi.yaml:126`；类型表见 `CLAUDE.md:45` | 是 |
| 类型宽度（卡住时） | 「换一种变量类型」是首选试探手段之一 | `mizuchi.yaml:139` | 是 |
| 控制流形态 | 尽量不用 `goto`，用结构化控制流 | `mizuchi.yaml:123` | 是（反向也成立：有时恰恰需要 goto 才能匹配） |
| 指针运算 | 尽量少做指针算术 | `mizuchi.yaml:124` | 是 |
| 类型转换 | 避免不必要的 cast | `mizuchi.yaml:125` | 是 |
| 结构体复用/分叉 | 优先复用仓内已有结构体；**若判断结构体本身错了，复制一份改名再改** | `mizuchi.yaml:114`、`:130` | 是（这条对 HM 特别有用，见 §3 缺口 D） |
| 符号声明 | 引用任何函数/全局前先确认它在上下文里存在，否则写 `extern` 或前向声明 | `mizuchi.yaml:132` | 是 |

**编译器识别技巧**（可直接借鉴，与平台无关）：
「从函数尾声（epilogue）反推编译器版本」——`README.md:156` 记录本项目据此确认是 agbcc (GCC 2.95)。
HM-FOMT 已能从生成的 `.s` 头部读到 `gcc 2.9-arm-000512`，结论一致，无需再验证。

**说明**：`negs` 取负 vs 常量折叠这类「同一语义、不同指令选择」的杠杆，
**本快照里没有任何记载**（`barrier` 关键词零命中）。这类知识在 Klonoa 那边
只存在于 commit message 和 issue 里（见 `CLAUDE.md:60`「每个匹配成功的函数单独提交，
并在 commit message 里说明用了什么匹配技巧」）。**这是仓库本身的方法论：技巧不写文档，写在提交历史里。**

---

## 2. 卡住时的分类策略

### 2.1 仓库实际做法（提取）

- 未匹配函数以 `INCLUDE_ASM("asm/nonmatchings/...", FUN_XXXXXXXX)` 占位，**逐函数粒度**（`CLAUDE.md:29`、`README.md:101`）。
- 卡住原因**不写文件**，写 **GitHub issue**：`CLAUDE.md:64`「拆函数前先看 issues；匹配成功或失败都要把发现（技巧、阻塞点）贴到相关 issue」。
- 实例：issue 标题即分类，如
  [`Non-matching: FUN_0800a468 — register allocation r3/r5 swap`](https://github.com/Dream-Atelier/kl-eod-decomp/issues/4)
  —— 说明他们的分类维度至少含 **寄存器分配**这一档。

### 2.2 可操作的判定流程（推导，非仓库原文）

任务提到的四档（形态/分配/调度/编译器边界）在本快照无文档支撑。
结合 Klonoa 使用的工具链（objdiff 做逐指令 diff、permuter 做变异搜索，`mizuchi.yaml:54-58`、`:165-180`），
可整理成如下判定规则：

| 观察到的差异 | 归类 | 优先手段 |
|---|---|---|
| 指令**种类**不同（`negs` vs `mov #imm`、有无某条 `cmp`） | 源码形态 | 改 C 写法（类型/控制流/中间变量） |
| 指令种类相同、**寄存器编号**不同 | 寄存器分配 | 调整变量声明顺序 / 引入临时变量 / 交给 permuter |
| 指令相同、**顺序**不同（调度） | 调度 | 拆表达式、改变量依赖顺序 |
| 我方多出/缺少**函数序言-尾声**、或 `push` 集合不同 | 编译器边界 | 检查内联、`static`、参数个数与类型 |
| 只差 1–2 条且反复试不出 | 屏障 | 需要 `asm` 屏障或改结构——**Klonoa 无此记载，需自建** |

> ⚠ 第 5 档（屏障）在本快照内**零证据**，是任务背景里 HM 的实际痛点
> （`self->flags &= ~1` 被折叠成常量、原文用 `negs`）。**这一档目前没有任何外部可抄的答案。**

---

## 3. 工具链对照

| Klonoa | 作用 | HM-FOMT 对应物 | 缺口 |
|---|---|---|---|
| `make ctx` → `ctx.c`（`Makefile:125-135`） | 把所有 header 用 `gcc -P -E -dD -undef` 展平成一个自包含上下文文件，供 decomp.me / m2c / mizuchi 用 | **无** | **A：无单函数上下文包** |
| `scripts/generate_asm.py` + Luvdis | 从 ROM 生成逐函数 `.s`，供 `INCLUDE_ASM` | `hm disasm --mode arm` 能反汇编，但无「按函数落盘成 .s + 目录约定」 | **B：无逐函数 .s 产物** |
| `klonoa-eod-decomp.toml` `[renames]`（`:53`） | 原名 `FUN_XXXXXXXX` → 语义名，`generate_asm.py` 据此更新标签 | `MAPPING.csv`（our_addr/stan_addr/name/file/mode/size）+ `symbol_address_map.json` | 功能等价，**但 HM 的名字是「参考地址名」，不是语义名**（见 §5） |
| objdiff-wasm（`mizuchi.yaml:54-58`，`arm.archVersion: v4t`、`functionRelocDiffs: none`） | 编译结果 vs 目标的逐指令 diff | 无（本轮我用手写脚本比对字节） | **C：无标准 diff 工具** |
| decomp-permuter（`mizuchi.yaml:165-180`，`maxIterations 1000`、`-j 8`） | 变异搜索，专治寄存器分配/调度 | 无 | **C 同上** |
| m2c（`mizuchi.yaml:156-163`） | 反汇编 → 伪 C，作为起点 | 无 | D（可选） |
| Mizuchi 编排（m2c → permuter → AI + `compile_and_view_assembly` 回环） | 自动化闭环 | 无。HM 的等价物是**人肉**：写 C++ → `make` → 读 `build/src/*.s` → 比对 | **E：无自动回环** |
| CI：`STORAGE_URL` secret → `wget`/`unzip` → `baserom.gba`（`.github/workflows/build.yml:58-64`）；`make compare` 内部走 `klonoa-eod.sha1`（`Makefile:89-90`） | 仓库不放 ROM；CI 侧下载 + SHA1 校验 | CI 层 2 **不依赖 ROM**（故无 B2）；SHA1 校验在 `make compare` 里已有 | **F：B2（带 ROM 的 CI）未实现** |
| agbcc 由源码构建并按源码 hash 缓存（`build.yml:41-56`） | 编译器可复现 | `vendor/agbcc/bin` 预编译二进制 | G：无源码级可复现 |

**HM 已有、Klonoa 没有的**（不要甩掉）：`hm verify` 的锚点+证据模型、
`progress.json` 的有证据账本、`hm gen` 的生成表、`anchors` 的字节级校验。

---

## 4. 建议新增（只列，不实现）

### 4.1 hm 子命令

| 建议 | 解决什么 | 参照 |
|---|---|---|
| `hm ctx --func <addr>` | 生成单函数上下文包：展平 `include/*.hh` + 该函数反汇编 + 相关结构体定义 + 相关 `extern` 声明 | Klonoa `make ctx` |
| `hm diff --func <addr>` | 编译产物与目标逐指令对齐输出（种类/寄存器/顺序三色标注），直接对应 §2 的分类表 | objdiff-wasm |
| `hm asm --func <addr> --out asm/nonmatchings/<mod>/` | 按模块把未匹配函数落成 `.s`，建立目录约定；让「未匹配」变成可见资产 | `generate_asm.py` + `INCLUDE_ASM` |
| `hm state --func <addr> --set stuck=<kind>` | 写入卡住原因，见 4.2 | GitHub issue 做法 |

### 4.2 账本字段（`progress.json`）

现有 `units[]` 字段：`unit / category / status / evidence / depends_on / source`。
建议**只加两个**，避免膨胀：

```jsonc
{
  "unit": "func:_._10ANpcEntity@0x08034B44",
  "status": "partial",              // 已有
  "stuck_kind": "alloc",            // 新增：shape | alloc | sched | boundary | barrier | unknown
  "tried": ["&= ~1", "&= ~2", "volatile u8"]   // 新增：已试过的源码形态，避免重复劳动
}
```

`calls.json` **不建议加字段**：它的 note 已经承担了「证据+推理」，
再塞分类会让锚点表变成混合体。分类属于「函数级进度」，天然属于 `progress.json`。

---

## 5. 不可直接照搬的部分

| 项 | 为什么 |
|---|---|
| **编译器前端不同** — Klonoa 用 C 前端 `agbcc`，flags `-mthumb-interwork -Wimplicit -Wparentheses -Werror -O2 -g -fhex-asm`（`mizuchi.yaml:20-23`）；HM 用 C++ 前端 `agbcp`，额外 `-fvtable-thunks -fno-rtti -fno-exceptions -Wno-trigraphs` | C++ 的代码生成（内联、thunk、this 传递）与 C 不同。**Klonoa 的所有具体写法都需在 HM 的 `make compare` 上重新验证。** |
| **函数粒度不同** — Klonoa 逐函数 `INCLUDE_ASM`；HM 是整段 `cn_fill_*.s` + 按 `.incbin` 条目切分（`assets/cn_fill_043b.s`） | HM 的切割要同时改 assets / lds / Makefile 三处（见 `workingon.md §8.16`），Klonoa 只需替换一行宏 |
| **符号命名约定不同** — Klonoa `FUN_0804b254 = "ReadUnalignedU16"` 是「地址→语义名」；HM 现有 `func_080948FC` 里的数字是**参考工程(Stan)地址**，与本项目地址有漂移（实测 0x20 / 0x53C 两种） | HM 若照抄 renames 表，会把错误地址固化进符号名。**必须先建立「本地址 ↔ 参考地址」双向表**再谈语义名 |
| **平台相同但 ROM 不同** — 两者都是 GBA/ARM7TDMI/Thumb，架构知识可共享；但编译器版本是否完全同源未验证（Klonoa 从源码构建 agbcc，HM 是预编译 `gcc 2.9-arm-000512`） | 若两者 agbcc 版本有一处差异，同一条 C 的代码生成可能不同 |
| **CI 的 ROM 分发方式** — Klonoa 用 `STORAGE_URL` secret 拉 zip；HM 的 `rom/` 是构建硬依赖（`Makefile:17` `check-rom`） | HM 的 B2 若照抄需先决定 ROM 的合法分发方式，这是政策问题不是技术问题 |
| **§2 的四档分类** | 本快照**没有**这份分类文档，四档是我按 Klonoa 工具链反推的，不是原文 |

---

## 6. 三条可以立刻做、且不依赖验证的

1. **把技巧写进 commit message**（`CLAUDE.md:60` 的做法）。HM 现在的提交信息已经很详细，
   但没有统一要求「说明用了什么匹配技巧」。加进自检清单成本为零。
2. **`progress.json` 加 `stuck_kind` + `tried`**（§4.2）。这是纯数据，不需要任何验证。
3. **`hm diff --func`**（§4.1）。它把「卡住」从主观感受变成三色差异，
   直接决定后续该改写法还是该换变量顺序——**这是当前最缺的一环**。
