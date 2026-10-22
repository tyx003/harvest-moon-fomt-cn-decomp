p = r'D:\Gba\recon\REMAINING_9.md'
s = open(p, encoding='utf-8').read()
anchor = '---\n\n## 0. 先看结论'
add = """---

## ★★ 2026-10-22 23:10 `field` 拆解：已把残差从 1127 打到 271

按「先 USA 标三处 → 用 CN 差异地址对照 → 定位 → 改 → 跑 residual」的流程做的。

### 三处 `(GetUnk2()>>4)==3` 到底是哪三处

不是 `GetUnk2()`，是 **`date.season`**！USA 反汇编里这三处是：

```asm
; 0x800A82C  (season 0)
ldrb r0, [r7]        ; r7 = date 指针
lsls r0, r0, #30
cmp  r0, #0          ; season == 0 ?
bne  0x800A856

; 0x800A836  (season 1)
ldrb r0, [r7]
lsls r0, r0, #30
lsrs r0, r0, #30
cmp  r0, #1
beq  0x800A856

; 0x800A842  (season 2)
... cmp r0, #2 ...
```

这三处是 `DayUpdate` 第一个 `switch (GetUnk2())` 的三个分组里的
`if (date.season != N) unk_00_08 = 0;`。

**第四处**（USA `0x800A94A`，CN 没有）：

```asm
800a94a: ldrb r0, [r7]
800a94c: lsls r0, r0, #30
800a94e: lsrs r0, r0, #30
800a950: cmp  r0, #3
800a952: beq  0x800A9B2      ;  ← if (date.season == 3) 直接跳过
800a954: ldr  r2, [r5]
800a956: lsls r0, r2, #20
800a958: lsrs r0, r0, #28
800a95a: cmp  r0, #5
800a95c: beq  0x800A9B2
```

对应源码 `field.cc` 的：

```cpp
case 0x14:
    if (date.season != 3 && GetUnk8() != 5)
    {
        ...
    }
    break;
```

### 改动 1：`DayUpdate` 的 `case 0x14` 去掉 `date.season != 3`

```cpp
case 0x14:
    if (GetUnk8() != 5)     // 原: if (date.season != 3 && GetUnk8() != 5)
```

→ 对象从 **4432 变成 4420**（−12），**残差 1127 → 420**，`DayUpdate` 全部对齐。

### 改动 2：`method_0800AB08` 的 `case 0x14` 只留 `unk_00_08 = 7;`

原源码：

```cpp
case 0x14:
    unk_00_08 = 7;
    unk_00_00 = 1;
    unk_00_0C = 0;
    break;
```

改成：

```cpp
case 0x14:
    unk_00_08 = 7;
    break;
```

→ 对象变成 **4392 —— 正好等于 CN 的槽位大小**（`0x08009F94` 到 `0x0800B0BC` = 4392）；
**残差 420 → 271**。

### 试过的组合（都记录一下）

| 变体 | 对象大小 | 残差 |
|---|---|---|
| 原样（Stan） | 4432 | 1127 |
| 只改 DayUpdate 的 case 0x14 | 4420 | 420 |
| 再删 `unk_00_0C = 0` | 4420 附近 | 651 |
| 再删到只剩 `unk_00_08 = 7` | **4392** ✓ | **271** |
| 把 case 0x14 整段清空 | 4376 | 639 |

### 还剩 271 字节，集中在一个地方

`diff_obj` 显示全部在 `method_0800AB08`。LCS 对齐后的第一个结构差异：

```asm
; 0x800ABEE 附近
OURS:  ldrb r0,[r4,#1] ; movs r1,#16 ; negs ; ands ; movs r0,#7 ; orrs ; strb ; b 0x800AC06
ROM :  movs r0,#16     ; negs ; ands r0,r1 ; movs r1,#7 ; orrs ; strb
       ldrb r1,[r4,#0] ; movs r0,#4 ; negs ; ands r0,r1   ← 我们少了这段
       ...
```

也就是说 **CN 的这处 `case 0x14` 在 `unk_00_08 = 7` 之后还有"清 `unk_00_00`"之类的动作**，
而且顺序与我们的不同。**这里很可能是另一个 season 分支里的 `case 0x14`**
（`method_0800AB08` 里每个 season 各有一个 switch），需要逐个对照。

### 重要：`field.cc` 已**还原**，别忘

上面两处改动是**实验**，验证完已经全部还原（`fomt.gba: OK`）。
下次要接着做，重新施加这两处改动即可复现 271：

```python
# 1) DayUpdate:    if (date.season != 3 && GetUnk8() != 5)  →  if (GetUnk8() != 5)
# 2) method_0800AB08: case 0x14 只保留 unk_00_08 = 7;
```

### 下一步（很明确）

1. 重新施加这两处改动；
2. 看 `method_0800AB08` 里**每个 season 分支的 `case 0x14`**，逐个和 CN 反汇编对照
   （现在剩的 271 字节全在这个函数）；
3. 大概率是把某个 season 的 `case 0x14` 改成
   `unk_00_08 = 7;` + 清 `unk_00_00`，顺序按 ROM 来；
4. 目标：residual 271 → 个位数，然后加 placement 收工。

**`field` 现在是剩下 4 个里最有希望的**，只差最后一个分支。

---
"""
s = s.replace(anchor, add + anchor, 1)
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
