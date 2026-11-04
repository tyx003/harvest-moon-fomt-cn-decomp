# 反编译操作手册（单一入口）

> 本文只讲**怎么做**。已查明的逆向结论在 `workingon.md`（§8.x），
> Klonoa 项目的对照与改进清单在 `KLONOA-METHODOLOGY.md`，工具手册在 `../SKILL.md`。

---

## 0. 一分钟判断：这个函数接下来该怎么改？

```bash
hm diff --addr 0x08050864 --end 0x080508DC
```

输出把差异分成四类，看哪一类非零就知道往哪使劲：

| 类别 | 含义 | 动作 |
|---|---|---|
| `kind` | 指令种类或立即数不同（`negs` vs `mov #imm`、有无 `cmp`） | **改 C 写法**：类型宽度、控制流形态、引入中间变量 |
| `reg` | 指令相同、寄存器编号不同 | **改变量声明/表达式顺序**；必要时上 permuter |
| `order` | 指令相同、顺序不同 | **拆表达式**，调整依赖顺序 |
| `len` | 一侧多/少指令 | 查内联、`static`、参数个数与类型、函数边界 |

四类都为 0 → 完全一致，`make compare` 应通过。

---

## 1. 落地一个函数：六步

以 `0x080943C0`（6 个 getter，24 字节）为例，已端到端验证。

```
1. 选目标
   在 assets/cn_fill_*.s 里找函数。cn_fill_043b.s 是按函数切的（每条 .incbin 一个函数）；
   cn_fill_043a1.s 是大块，需自己找边界。

2. 写源码
   D:/Gba/src/<name>.cc        <- 注意：不是 recon/fomt_cn/src/（那是旧副本，不参与构建）
   D:/Gba/include/<name>.hh
   Makefile 里 ROM_DIR := ../..，所以源码根是 D:/Gba。

3. 切 assets
   删掉该函数的四行块：.global LABEL / .thumb_func / LABEL: / .incbin ...,OFF,LEN
   在下一个 label 前插入续接段：  .section .cn_fill_XXXX2,"a",%progbits

4. 切 lds
   在原 fill 行后加两行：
     .cn_obj_XXXX <addr> : { */src/<name>.o(.text) }
     .cn_fill_XXXX2 <addr2> : { *(.cn_fill_XXXX2) }

5. 加 Makefile
   EXTRA_OBJS 里加 $(BUILD)/src/<name>.o

6. 验证
   make compare 必须输出 hmcn.gba: OK，且 SHA1 仍是 12671948…
```

**三条硬约束**

```
对象内函数顺序必须与地址顺序一致（lds 把整个 .text 钉在一个地址）
-Werror 开着，警告即失败
必须是逐字节相同，不是语义等价
```

**两个坑（都踩过）**

```
坑1：源码根是 D:/Gba/src（Makefile 的 ROM_DIR := ../..），
     recon/fomt_cn/src/*.cpp 是旧副本，改了不生效。
坑2：重建 assets 时若按「块」重排，会把之前插入的 .section 标记丢掉，
     导致整段合并、链接报 LMA overlaps。必须逐行删除 + 定点插入。
```

---

## 2. 符号与地址

2026-11 起，所有 `func_*` / `sub_*` 符号名里的数字**就是本项目地址**。

```bash
hm rom                       # 确认 ROM 身份
arm-none-eabi-nm -n hmcn.elf # 按地址查符号（权威）
```

残留不一致的只有 C++ 类名（`Unk_0800BC58`、`Unk_Actor_0809BFE8`）和一个带修饰的
C 名（`func_08000556__FUs`，实际 0x08000554）。`scripts/symbol_map.py --check`
会把它们列出来；旧的「漂移分段归纳」模型已退役。

---

## 3. 卡住时写进账本

```bash
hm stuck --unit '0x08050864' --kind shape --tried '&= ~1'
hm stuck --unit '0x08050864' --tried 'volatile u8'
```

`--kind` 取值：`shape` / `alloc` / `sched` / `boundary` / `barrier` / `unknown`
（与 §0 的四类对应，`barrier` 留给「指令种类不同但任何 C 写法都试不出来」）。

写进 `analysis/data/progress.json` 的 `units[].stuck_kind` 与 `units[].tried`，
下次接手先看这两个字段，避免重复试同样的写法。

---

## 4. 编译器事实（已核实，别再猜）

```
前端   agbcc，C++ 用 agbcp，C 用 agbcc（m4a.c 例外，用 old_agbcc）
版本   gcc 2.9-arm-000512（生成的 .s 头部会写）
flags  -g -mthumb-interwork -Wimplicit -Wparentheses -Werror -O2 -fhex-asm
       C++ 追加 -quiet -fno-exceptions -fno-rtti -fvtable-thunks
       预处理 -Wno-trigraphs -fno-exceptions
```

这套配置与参考工程（`ref/fomt_orig/Makefile`）**逐字相同**——
所以「按 Stan 的前端来」这件事已经做完了，前端不是瓶颈。

**参考工程也没解开的地方**：`func_08050AD8`（本项目 0x08050864）在 Stan 那边
同样是汇编（`asm/code_0803EE94.s:32763`）。卡在这种地方不是「没照抄」。

---

## 5. 当前瓶颈与已知无解案例

| 案例 | 现象 | 状态 |
|---|---|---|
| `0x080508C8` | 语义是 `flags &= ~1`，但原文用 `movs #2; negs` 运行时取负；agbcc 把 `~1` 折叠成 `mov #0xfe` | **未解**，`stuck_kind=barrier` |
| `0x08050864` | 原文开头有 `cmp r5,#0; bcc`，任何 `value < 0` 写法都被 agbcc 优化掉 | **未解** |

这两条都属于「语义懂、字节对不上」。试过的写法记在 progress.json 的 `tried` 里。

---

## 6. 每次提交的自检

```
[ ] make compare -> hmcn.gba: OK
[ ] hm verify -> 0 error
[ ] hm diff --addr <该函数> -> 四类全 0
[ ] 改过 generated/ 的话跑过对应 --check
[ ] commit message 里写清用了什么匹配技巧（Klonoa 的做法，值得跟）
```
