p = r'D:\Gba\recon\HANDOFF.md'
s = open(p, encoding='utf-8').read()
i = s.index('### `src/field.o` 的差异定位')
j = s.index('### D. 处理优先级')
new = """### `src/field.o` 的差异定位（2026-10-22 20:30，已定位到具体代码块）

残差 1,127 字节，分布在 4 个函数：

| 函数 | 差异字节 |
|---|---|
| `FieldPlot::DayUpdate(GameDate const&)` | 405 |
| `method_0800AB08(Season)` | 370 |
| `method_0800AF5C(FieldPlot const*, FieldPlot, ...)` | 282 |
| `method_0800AF20() const` | 70 |

**起点正确**（首 64 字节 1.00），`0x000–0x8D4` 逐字节相同。
`DayUpdate` 里 `switch` 的**跳转表本身完全一样**（`0x894` 之后那段
`4aa80008 / 20a90008 …`），差异出在 **case body**：

```
对象内 +0x9C0
ROM : 2a68 1005 000f 0528 28d0   ldr r2,[r5]; lsls r0,r2,#20; lsrs r0,r0,#28; cmp r0,#5; beq
OURS: 3878 8007 800f 0328 2dd0   ldrb r0,[r7]; lsls r0,#30;  lsrs r0,#30;  cmp r0,#3; beq
      （然后才是 ROM 那段 2a68 1005 …）
```

**结论**：我们比 ROM **多出 10 字节**（多了一个 `ldrb r7; (x>>6)&3 == 3` 的判断）。
这 10 字节把后面所有 label 整体推后，于是全函数的分支偏移都差 +5（=10 字节）。

也就是说 CN 版在这里**少了一个状态判断**（或把它挪到了别处）。
要把 `field.o` 拿下，需要按 `field.cc` 里 `DayUpdate` 的 `switch` 逐 case 对照，
确认 CN 版删掉的是哪个分支。

**调试命令**

```bash
python analysis/migrate_obj2.py src/field.o      # residual 1127
# 对象内 0x824..0xB7C 是 DayUpdate；切片后用 fd.py 对齐
python analysis/fd.py <rom.bin> <our.bin> 0x0800A7B8
```

"""
s = s[:i] + new + s[j:]
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
