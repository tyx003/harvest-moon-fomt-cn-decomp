p = r'D:\Gba\recon\HANDOFF.md'
s = open(p, encoding='utf-8').read()
anchor = '### D. 处理优先级'
add = """### `asm/intro_scene.o` 的结论（2026-10-22 21:40）

残差 3,067 字节，集中在 `func_080024E0`（0x80024E0，0x10E0 字节）。
用 `fd2.py` 做指令级 LCS：**210 个差异块**，ours-only 321 条、rom-only 253 条。

但真正的源头只有**一处**——ROM 在 `0x8002976` 比我们多一段（约 0x1E 字节）：

```asm
8002976: adds r0, r7, #0
8002978: bl   0x8008928
800297C: adds r3, r0, #0
800297E: ldr  r0, [sp, #0x1c]
8002980: adds r1, r0, #0
8002982: movs r2, #0
8002984: cmp  r1, #0
8002986: beq  0x800298c
8002988: mov  r6, sp
800298A: ldrh r2, [r6, #0x20]
800298C: adds r0, r3, #0
800298E: mov  r3, sp
8002990: bl   0x805e6e0
```

**问题**：这段用了 `r6`，导致 CN 版后续**整个函数的寄存器分配都变了**
（我们 `.L08002976` 处是 `ldr r6, =0x6AA0`，ROM 是 `ldr r0, [pc,#240]`）。
所以不是"插一段"就行，得把整个 `func_080024E0` 按 CN 重新反汇编。

**由于 `intro_scene` 是 asm 对象**（Stan 没有把它反编译成 C），它的 `.s` 本身就是
一份反汇编转录；"迁移"它等于**重新转录 CN 版的这个函数**，工作量 = 0x10E0 字节。

**结论**：`intro_scene` 暂停。同类判断适用于其它 asm 大件 ——
**CN 版只要改了寄存器分配，asm 转录就没法增量更新**。

### D. 处理优先级"""
assert anchor in s
s = s.replace(anchor, add, 1)
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
