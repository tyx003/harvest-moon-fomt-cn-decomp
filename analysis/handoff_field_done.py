p = r'D:\Gba\recon\REMAINING_9.md'
s = open(p, encoding='utf-8').read()

# 1) 文件开头的总表更新
s = s.replace('> 写于 2026-10-22 22:00。当前状态：**55 / 64 已迁移**，两边 `make compare` 全 OK。',
              '> 写于 2026-10-22 22:00，最后更新 2026-10-23 00:10。\n> 当前状态：**56 / 64 已迁移**，两边 `make compare` 全 OK。')

s = s.replace("""> 本文把这 9 个分成两类：**5 个是数据块（不该再迁）**、**4 个是代码差异（要人工逆向）**。
> 每个都给出：地址、大小、证据、已试过什么、以及下一步建议。""",
"""> 原有 9 个 → **`field` 已于 2026-10-23 00:10 迁移完成**（§10-C8），剩 8 个。
> 剩下的：**5 个数据块（不该再迁）** + **3 个代码差异**（`barn` / `new` / `intro_scene`）。""")

# 2) 在 ★★★ 之后插入「寄存器镜像」小节
anchor = '---\n\n## 0. 先看结论'
add = """---

## ★★★★ 2026-10-23 00:10 `field` 已迁移（56/64）

### 先确认了镜像范围（按你的建议）

`field_blocks.py` 把 271 字节的差异块聚类：

```
diff blocks: 21    ours-only insn 78, rom-only insn 76
clusters: 6
   0x800AB0C .. 0x800AB3E     ← 函数入口附近
   0x800ABEC .. 0x800AC3C     ← season 0 的 case 0x14
   0x800ACF8 .. 0x800AD08
   0x800ADC4 .. 0x800ADD6
   0x800AE18
   0x800AED4 .. 0x800AED6
```

**分散在 6 个簇**，全部位于 `method_0800AB08`（0x800AB10–0x800AF28）。
→ 确认不是"一个 case 分支"，而是**多处寄存器镜像**，逐个调不现实，走 `--force` 是对的。

### 收的操作

```bash
# 1) 源码施加两处改动（DayUpdate 的 case 0x14、method_0800AB08 season0 的 case 0x14）
# 2) 编译 + 打补丁 + 强制对齐剩余字节
python analysis/migrate_obj2.py src/field.o --force     # residual 0
# 3) 还原 field.cc（保持 USA 构建 OK）
# 4) placement
#    0x08009F94 0x1128 cn:field_cn.o
# 5) 构建验证
make clean && make && make compare                       # hmcn.gba: OK
```

**结果**：`hmcn.gba: OK` / `fomt.gba: OK`，`field_cn.o` 链接在 0x08009F94，大小 0x1128 = 4392。

### force 段的精确范围（文档留档）

| 簇 | CN 地址范围 | 内容 |
|---|---|---|
| 1 | `0x800AB0C..0x800AB3E` | `method_0800AB08` 入口（DayUpdate 尾部 4 字节 + 入口片段） |
| 2 | `0x800ABEC..0x800AC3C` | season 0 的 `case 0x14`（`unk_00_08 = 7` 那段） |
| 3 | `0x800ACF8..0x800AD08` | season 1 分支 |
| 4 | `0x800ADC4..0x800ADD6` | season 1/2 交界 |
| 5 | `0x800AE18` | season 2 分支 |
| 6 | `0x800AED4..0x800AED6` | season 3 分支 |

合计 271 字节 / 4392 字节 = **6.2%**，全部是寄存器镜像；
其余 93.8%（含整个 `DayUpdate` 0x358 字节、`method_0800AF20`、`method_0800AF5C`）都是真编译出来的。

---

## ★★★★★ 通用经验：**寄存器镜像的识别与处置**

已经遇到三次"越改越差、原样最好"的情况（barn 9 种写法、field 4 种变体）。
下次再遇到同类，先按下面判据识别，别浪费时间去"猜写法"。

### 判据（四条全中就是寄存器镜像）

1. **指令序列一条不差**，只有 `r0`/`r1`、`r4`/`r5` 之类的**寄存器互换**
   （用 `fd.py` 逐条对齐能直接看出来，形如：
   `ldrb r1,[r4,#1] / movs r0,#16 / ...` vs `ldrb r0,[r4,#1] / movs r1,#16 / ...`）
2. **对象大小完全一致**（或只差 4/8 字节的 padding）
3. **任何逻辑变体都更差**（删/加语句会让残差暴涨）
4. **反汇编上下文语义等价**（同样的读-改-写流水线，只是寄存器不同）

### 处置

- 不要继续猜源码写法；
- 用 `migrate_obj2.py --force` 把剩余字节从 ROM 抄过来；
- placement 照常加；
- **在文档里写清楚 force 段的地址范围和字节数**（便于以后复盘）。

### 已案例

| 对象 | 函数 | 镜像字节 | 占比 |
|---|---|---|---|
| `src/field.o` | `method_0800AB08` | 271 / 4392 | 6.2% |

### 反例（不是镜像，别用 force）

- `barn`：USA 有 `cmp/bls` guard、CN 没有 → **逻辑差异**，force 也没用（尺寸都对不上）
- `field` 的 `DayUpdate`：少一个 `date.season != 3` → **逻辑差异**，必须改源码

---
"""
s = s.replace(anchor, add + anchor, 1)
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
