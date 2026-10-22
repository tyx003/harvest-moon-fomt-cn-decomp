p = r'D:\Gba\recon\REMAINING_9.md'
s = open(p, encoding='utf-8').read()

# 在文件开头插入「2026-10-22 22:30 复核结论」
head = s.index('---\n\n## 0. 先看结论')
insert = """---

## ★ 2026-10-22 22:30 三项前提验证（按你的建议做的）

### 验证 1：`barn` —— USA 版有没有那个 guard？

**USA ROM `0x0800D97E`**：

```asm
800d97e: lsrs r4, r0, #1      ; max = GetAffection()/2
800d980: cmp  r4, #1
800d982: bls  0x800d996       ; if (max <= 1) skip
800d984: bl   0x80D11E4       ; rand()
800d988: adds r1, r4
800d98a: bl   0x80D0F4E       ; %
```

**CN ROM `0x0800D958`**：

```asm
800d958: bl   0x080D099C      ; rand()
800d95c: adds r5, r0
800d95e: adds r0, r6
800d960: bl   0x0809AC60      ; GetAffection()
800d964: adds r1, r0
800d966: lsrs r1, r1, #1
800d96a: bl   0x080D0706      ; %
```

**结论**：USA 有 guard、CN 没有；**我们编译出来的和 USA 一致**（说明 `barn.cc` 是 Stan 原样）。
所以 CN 确实删了 guard，是**源码级差异**。

但所有改法都会让整个函数重新布局（连开头 `if (!IsReadyToGiveBirth)` 的分支都从
`beq` 变成 `bne`+`b`）。**时间盒已到，建议按你说的放下**。

### 验证 2：`field` —— 是"分组不同"还是"位域提取方式不同"？

扫描 `DayUpdate` 里 `ldrb rX,[rY] ; lsls #30 ; lsrs #30`（= 取 bit6-7）的出现次数：

| ROM | 出现位置（对象内偏移） | 次数 |
|---|---|---|
| USA | `0x8AA`、`0x8B6`、`0x9C0` | **3** |
| CN | `0x8AA`、`0x8B6` | **2** |
| 我们编译的 | `0x8AA`、`0x8B6`、`0x9C0` | **3**（与 USA 一致 ✓） |

**结论**：不是"位域访问方式不同"，也不是单纯重排 —— **CN 版少了一个
`(GetUnk2() >> 4) == 3` 的分组判断**（就是 `0x9C0` 那一处）。

顺带验证了一个假设：把第二个 `switch (GetUnk2())` 的 20 个 case 改成升序排列，
residual **仍是 1127**（GCC 不看 case 顺序）→ **重排 case 没用**，
必须找出 CN 删掉的是哪一个判断。

**下一步**：对照 `field.cc` 里三处 `(GetUnk2()>>4)==3` 可能的来源
（两个 `switch (GetUnk2())` 的 range check），确认少了哪一处。
`0x9C0` 那处对应第二段代码（`if (GetUnk8() != 0)` 之后的那段）。

### 验证 3：`intro_scene` —— 是不是编译器差异？

统计 `func_080024E0` 里的 `bl` 数量：

| ROM | bl 数量 |
|---|---|
| USA | **121** |
| CN | **122** |

**结论**：CN 多了一次调用 → 是**源码差异**（CN 加了一段调用），
不是编译器版本/优化选项造成的。所以「调编译选项」这条路走不通，
只能重转录或写自动反汇编脚本。

（另外 CN 里 `bl 0x8008928` / `bl 0x805E6E0` 各出现多次，
说明这个函数大量调用这两个例程，`0x8002976` 只是其中新增的一处。）

### 三项验证汇总

| 对象 | 验证结论 | 建议 |
|---|---|---|
| `barn` | USA 有 guard、CN 没有；我们与 USA 一致 | 源码级差异，但改不动 → **放下** |
| `field` | USA 3 处 bit6-7 判断、CN 2 处 | 少了一个分支 → 需找出是哪一处 |
| `intro_scene` | CN 比 USA 多 1 次 `bl` | 源码差异，非编译器差异 |
| `new` | CN 把对象切成两处 | **不迁**（收益 156B） |
| 5 个数据块 | 中后段内容整体换掉 | **不迁** |

"""
s = s[:head] + insert + s[head:]
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
