p = r'D:\Gba\recon\HANDOFF.md'
s = open(p, encoding='utf-8').read()
old = """**试过的两种改法都不完全对**（`barn.cc` 已还原，别忘）：

| 改法 | 对象大小 | 结果 |
|---|---|---|
| 原样 | 3440 | 残差 68，差异只在 AttemptBirth |
| 只删 `if (max > 1)`，保留临时变量 | **3436**（−4） | 整体错位，残差 518 |
| 改成单表达式（删临时变量） | **3444**（+4） | 残差 519 |"""
new = """**试过的改法全都不对**（`barn.cc` 已还原，别忘）：

| 改法 | 对象大小 | 残差 |
|---|---|---|
| 原样 | **3440** | **68** |
| 只删 `if (max > 1)`，保留临时变量 | 3436（−4） | 518 |
| 单表达式 `rand() % (GetAffection()/2)` | 3444（+4） | 519 |
| 单表达式 + `(u32)` 强转 | 3444 | 519 |
| `int max` + 无 guard | 3436 | 518 |
| `u32 max` + 无 guard | 3436 | 518 |

关键观察：**单表达式会让整函数变成 3444**，而且改动会往上传导 ——
连开头 `if (!IsReadyToGiveBirth)` 的分支布局都变了
（`0x800D8A0` 从 `beq` 变 `bne`+`b`）。
所以「指令级 diff」在这种「函数长度变了」的情况下不可信，必须**先对齐长度**再看。

CN 版正好 3440，说明它不是"删 guard"也不是"单表达式"，
更可能是 **guard 保留了、但求值顺序被调换**，或者用了不同的临时变量类型。
下一步建议：把 `rand()` 提到 guard 之前存成变量，再比较：

```cpp
u32 r = rand();
u32 max_new_affection = parent_cow->GetAffection() / 2;
if (max_new_affection > 1)
    new_cow.AddAffection(r % max_new_affection);
```"""
assert old in s
s = s.replace(old, new)
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
