p = r'D:\Gba\recon\HANDOFF.md'
s = open(p, encoding='utf-8').read()
old = """`src/barn.o` 也一样，`Barn::AttemptBirth` 里 CN 是直接 `bl 0x080D099C` 取随机数，
我们编译出来多了一段 `cmp r4,#1; bls` 的边界判断 —— 源码逻辑不同，
不是地址问题。"""
new = """### `src/barn.o` → `Barn::AttemptBirth(u32)` 的逻辑差异（已反汇编确认）

CN 版（ROM `0x0800D958` 起）：

```asm
bl  0x080D099C      ; rand()
adds r5, r0
adds r0, r6
bl  0x0809AC60      ; GetAffection()
lsrs r1, r1, #1     ; /2
bl  0x080D0706      ; %
bl  0x0809ACE0      ; AddAffection
```

Stan 版（我们编译出来的）：

```asm
bl  GetAffection
lsrs r4, r0, #1     ; /2
cmp r4, #1
bls skip            ; ← 多出来的保护
bl  rand
bl  %
bl  AddAffection
```

**结论**：CN 的源码是**单表达式、无保护**，而且 `rand()` 先于 `GetAffection()` 求值：

```cpp
new_cow.AddAffection(rand() % (parent_cow->GetAffection() / 2));
```

而 Stan 是：

```cpp
u32 max_new_affection = parent_cow->GetAffection() / 2;
if (max_new_affection > 1)
    new_cow.AddAffection(rand() % max_new_affection);
```

**试过的两种改法都不完全对**（`barn.cc` 已还原，别忘）：

| 改法 | 对象大小 | 结果 |
|---|---|---|
| 原样 | 3440 | 残差 68，差异只在 AttemptBirth |
| 只删 `if (max > 1)`，保留临时变量 | **3436**（−4） | 整体错位，残差 518 |
| 改成单表达式（删临时变量） | **3444**（+4） | 残差 519 |

CN 版正好 3440，说明**写法还差一点**（可能是括号/类型转换导致寄存器分配不同）。
继续试的方向：`AddAffection(rand() % (u32)(.../2))`、
`AddAffection((u32)(rand() % ...))`、或把 `max` 声明成 `int` 而不是 `u32`。
调试方法：`python analysis/migrate_obj2.py src/barn.o` 看 residual；
`python analysis/func_diff.py` 看指令级差异（需要先切好 `f_rom.bin`/`f_our.bin`）。"""
assert old in s
s = s.replace(old, new)
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
