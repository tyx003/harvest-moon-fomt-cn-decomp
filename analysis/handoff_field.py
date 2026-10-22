p = r'D:\Gba\recon\HANDOFF.md'
s = open(p, encoding='utf-8').read()
old = "| `src/field.o` | 4,432 | 1,127 | 有真实差异 |"
new = "| `src/field.o` | 4,432 | 1,127 | 差异集中在 `FieldPlot::DayUpdate` 等 4 个函数，见下 |"
assert old in s
s = s.replace(old, new)

anchor = "### D. 处理优先级"
add = """### `src/field.o` 的差异定位（2026-10-22 20:20）

残差 1,127 字节，按函数分布：

| 函数 | 差异字节 |
|---|---|
| `FieldPlot::DayUpdate(GameDate const&)` | 405 |
| `method_0800AB08(Season)` | 370 |
| `method_0800AF5C(FieldPlot const*, FieldPlot, ...)` | 282 |
| `method_0800AF20() const` | 70 |

**对象起点是对的**（首 64 字节 1.00），且 `0x000–0x8D4` 逐字节相同。
第一处差异在对象内 **+0x990**（CN `0x0800A924`），属于 `DayUpdate`：

```
ROM  +0x990: 00 0f 01 28 | 42 db 04 28 | 40 dc ...
OURS +0x990: 00 0f 01 28 | 47 db 04 28 | 45 dc ...
```

分支偏移差 +5，说明我们这边在目标块前**多了一段约 10 字节的代码**：

```
OURS +0x9C0: 38 78 80 07 80 0f 03 28 2d d0   ldrb r0,[r7] ; lsls #30 ; lsrs #30 ; cmp #3 ; beq
ROM  +0x9C0: 2a 68 10 05 00 0f 05 28 28 d0   ldr r2,[r5] ; ...
```

**结论**：`DayUpdate` 里 CN 少了一个 `if (... == 3)` 之类的判断（或条件不同），
导致后续所有分支目标整体前移 10 字节。要改就得先弄清这段逻辑。

调试入口：
```bash
python analysis/migrate_obj2.py src/field.o     # residual 1127
# 取对象内 +0x824..0xB7C 与 ROM 同区间，用 fd.py 对齐
python analysis/fd.py <rom.bin> <our.bin> 0x0800A7B8
```

### D. 处理优先级"""
assert anchor in s
s = s.replace(anchor, add, 1)
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
