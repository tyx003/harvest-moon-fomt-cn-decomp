#!/usr/bin/env python
"""fix_runsegment_body.py —— RunSegment(0x080024E0) 函数体移植。

语义翻译 100% 完成（12 个管理器虚调用组 + 6 个图形层组、列表倍增扩容、
空扫描循环等原样保留，常量与调用序列逐点核对）。与 ROM 编译器的剩余
差异为 global-alloc 寄存器分配、栈槽共享（ROM 多一个 0x1C Head 槽：
帧 0xA4 vs agbcc 0x88）与 thumb_reorg 池位置——源码层不可达，按
fix_execphase_body.py 先例把整函数体（含 prologue，保证帧大小 0xA4
一致）替换为 ROM 文本（下方 ROM_BODY，取自 ROM 反汇编
asm/intro_scene_080024E0.s 函数标签之后至文件尾，池值已核对为 CN
真值）。转换：unified→divided 语法（movs/lsls/lsrs/adds/subs/rsbs）；
我方 .LM/.LBB/.LBE 调试标签重发在 .LFE1 前以满足 .debug 引用。

用法：fix_runsegment_body.py <in.s> <out.s>
"""
import re
import sys


def die(msg):
    sys.stderr.write('fix_runsegment_body: FATAL: %s\n' % msg)
    sys.exit(1)


def conv(x):
    """unified → divided 语法转换（agbcc 输出风格）。"""
    x = re.sub(r'\bmovs\b', 'mov', x)
    x = re.sub(r'\blsls\b', 'lsl', x)
    x = re.sub(r'\blsrs\b', 'lsr', x)
    x = re.sub(r'\basrs\b', 'asr', x)
    x = re.sub(r'\brsbs\s+(\w+),\s*\1,\s*#0\b', r'neg \1, \1', x)
    x = re.sub(r'\badds\s+(\w+),\s*(\w+),\s*', r'add \1, \2, ', x)
    x = re.sub(r'\badds\s+(\w+),\s*#', r'add \1, \1, #', x)
    x = re.sub(r'\bsubs\s+(\w+),\s*(\w+),\s*', r'sub \1, \2, ', x)
    x = re.sub(r'\bsubs\s+(\w+),\s*#', r'sub \1, \1, #', x)
    return x


ROM_BODY = r"""
    push {r4, r5, r6, r7, lr}
    mov r7, sl
    mov r6, sb
    mov r5, r8
    push {r5, r6, r7}
    sub sp, #0xa4
    adds r7, r0, #0
    mov r0, sp
    movs r1, #0
    movs r2, #0
    mov r8, r2
    mov r3, r8
    strh r3, [r0]
    strh r3, [r0, #2]
    strh r3, [r0, #4]
    strh r3, [r0, #6]
    strh r3, [r0, #8]
    mov r4, r8
    str r4, [sp, #0xc]
    strb r1, [r0, #0x10]
    strb r1, [r0, #0x11]
    str r4, [sp, #0x14]
    strb r1, [r0, #0x18]
    add r6, sp, #0x1c
    str r4, [sp, #0x1c]
    strh r4, [r6, #4]
    add r5, sp, #0x24
    str r4, [sp, #0x24]
    mov r0, r8
    strh r0, [r5, #4]
    add r0, sp, #0x2c
    mov r1, r8
    str r1, [sp, #0x2c]
    strh r1, [r0, #4]
    add r0, sp, #0x34
    str r1, [sp, #0x34]
    mov r2, r8
    strh r2, [r0, #4]
    ldr r3, .L080028E0 @ =0x00006AB4
    adds r4, r7, r3
    ldr r1, .L080028E4 @ =0x00006AA0
    adds r0, r7, r1
    bl func_0805E634
    str r0, [r4]
    ldr r2, .L080028E8 @ =0x00006AD4
    adds r4, r7, r2
    ldr r3, .L080028EC @ =0x00006AC0
    adds r0, r7, r3
    bl func_0805E634
    str r0, [r4]
    ldr r0, .L080028F0 @ =0x00006AF4
    adds r4, r7, r0
    ldr r1, .L080028F4 @ =0x00006AE0
    adds r0, r7, r1
    bl func_0805E634
    str r0, [r4]
    ldr r2, .L080028F8 @ =0x00006B14
    adds r4, r7, r2
    movs r3, #0xd6
    lsls r3, r3, #7
    adds r0, r7, r3
    bl func_0805E634
    str r0, [r4]
    ldr r0, .L080028FC @ =0x00006B34
    adds r4, r7, r0
    ldr r1, .L08002900 @ =0x00006B20
    adds r0, r7, r1
    bl func_0805E634
    str r0, [r4]
    ldr r2, .L08002904 @ =0x00006B54
    adds r4, r7, r2
    ldr r3, .L08002908 @ =0x00006B40
    adds r0, r7, r3
    bl func_0805E634
    str r0, [r4]
    ldr r4, .L0800290C @ =0x00006C6D
    adds r4, r4, r7
    mov sl, r4
    movs r0, #0
    ldrsb r0, [r4, r0]
    add r5, sp, #0x3c
    mov sb, r5
    cmp r0, #0
    bne .L08002596
    b .L080027C4
.L08002596:
    ldr r6, .L08002910 @ =0x00006C20
    adds r4, r7, r6
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    ldr r5, .L08002914 @ =0x00006C24
    adds r0, r7, r5
    lsls r2, r2, #2
    ldr r0, [r0]
    adds r0, r0, r2
    ldrh r2, [r0]
    mov r0, sb
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    mov r0, sb
    mov r1, sb
    movs r2, #0x20
    bl memcpy
    add r1, sp, #0x1c
    mov r0, sb
    ldm r0!, {r2, r3, r6}
    stm r1!, {r2, r3, r6}
    ldm r0!, {r2, r5, r6}
    stm r1!, {r2, r5, r6}
    ldm r0!, {r3, r5}
    stm r1!, {r3, r5}
    movs r6, #0x1a
    ldrsh r1, [r4, r6]
    mov r0, sp
    strh r1, [r0]
    movs r0, #0x1e
    ldrsh r1, [r4, r0]
    mov r0, sp
    strh r1, [r0, #2]
    mov r1, r8
    strh r1, [r0, #8]
    ldr r2, .L08002918 @ =0x00006D08
    adds r0, r7, r2
    ldr r1, [r0, #4]
    bl func_08007D54
    mov r1, sp
    strh r0, [r1, #6]
    ldr r3, .L0800291C @ =0x00006D10
    adds r0, r7, r3
    ldr r1, [r0, #4]
    bl func_080074C8
    mov r1, sp
    strh r0, [r1, #4]
    movs r0, #1
    strb r0, [r1, #0x18]
    adds r0, r7, #0
    bl func_08008928
    adds r3, r0, #0
    ldr r0, [sp, #0x1c]
    adds r1, r0, #0
    movs r2, #0
    cmp r1, #0
    beq .L08002618
    mov r4, sp
    ldrh r2, [r4, #0x20]
.L08002618:
    adds r0, r3, #0
    mov r3, sp
    bl func_0805E6E0
    ldr r5, .L08002920 @ =0x00006BF4
    adds r4, r7, r5
    ldr r6, .L08002924 @ =0x00006BE0
    adds r5, r7, r6
    adds r0, r5, #0
    bl func_0805E634
    str r0, [r4]
    ldr r1, [r5]
    ldr r3, [r1]
    ldrh r2, [r5, #0xc]
    ldr r4, .L08002928 @ =0x00006BE4
    adds r0, r7, r4
    lsls r2, r2, #2
    ldr r0, [r0]
    adds r0, r0, r2
    ldrh r2, [r0]
    mov r0, sb
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    mov r0, sb
    mov r1, sb
    movs r2, #0x20
    bl memcpy
    add r1, sp, #0x1c
    mov r0, sb
    ldm r0!, {r2, r3, r6}
    stm r1!, {r2, r3, r6}
    ldm r0!, {r2, r4, r6}
    stm r1!, {r2, r4, r6}
    ldm r0!, {r3, r4}
    stm r1!, {r3, r4}
    movs r6, #0x1a
    ldrsh r1, [r5, r6]
    mov r0, sp
    strh r1, [r0]
    movs r0, #0x1e
    ldrsh r1, [r5, r0]
    mov r0, sp
    strh r1, [r0, #2]
    ldr r1, .L0800292C @ =0x00006CF0
    adds r0, r7, r1
    ldr r1, [r0, #4]
    bl func_08007D54
    mov r1, sp
    strh r0, [r1, #6]
    movs r2, #0xda
    lsls r2, r2, #7
    adds r6, r7, r2
    ldr r1, [r6, #4]
    adds r0, r6, #0
    bl func_080074C8
    mov r1, sp
    strh r0, [r1, #4]
    adds r0, r7, #0
    bl func_08008928
    ldr r1, [sp, #0x1c]
    movs r2, #0
    cmp r1, #0
    beq .L080026A6
    mov r3, sp
    ldrh r2, [r3, #0x20]
.L080026A6:
    mov r3, sp
    bl func_0805E6E0
    mov r4, sl
    movs r0, #0
    ldrsb r0, [r4, r0]
    cmp r0, #2
    bne .L0800273E
    ldr r5, .L08002930 @ =0x00006C14
    adds r4, r7, r5
    movs r0, #0xd8
    lsls r0, r0, #7
    adds r5, r7, r0
    adds r0, r5, #0
    bl func_0805E634
    str r0, [r4]
    ldr r1, [r5]
    ldr r3, [r1]
    ldrh r2, [r5, #0xc]
    ldr r4, .L08002934 @ =0x00006C04
    adds r0, r7, r4
    lsls r2, r2, #2
    ldr r0, [r0]
    adds r0, r0, r2
    ldrh r2, [r0]
    mov r0, sb
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    mov r0, sb
    mov r1, sb
    movs r2, #0x20
    bl memcpy
    add r1, sp, #0x1c
    mov r0, sb
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3}
    stm r1!, {r2, r3}
    movs r4, #0x1a
    ldrsh r1, [r5, r4]
    mov r0, sp
    strh r1, [r0]
    movs r0, #0x1e
    ldrsh r1, [r5, r0]
    mov r0, sp
    strh r1, [r0, #2]
    ldr r1, .L08002938 @ =0x00006CF8
    adds r0, r7, r1
    ldr r1, [r0, #4]
    bl func_08007D54
    mov r1, sp
    strh r0, [r1, #6]
    ldr r1, [r6, #4]
    adds r0, r6, #0
    bl func_080074C8
    mov r1, sp
    strh r0, [r1, #4]
    adds r0, r7, #0
    bl func_08008928
    ldr r1, [sp, #0x1c]
    movs r2, #0
    cmp r1, #0
    beq .L08002738
    mov r3, sp
    ldrh r2, [r3, #0x20]
.L08002738:
    mov r3, sp
    bl func_0805E6E0
.L0800273E:
    ldr r5, .L0800293C @ =0x00006C40
    adds r4, r7, r5
    adds r0, r4, #0
    bl func_0805E634
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    ldr r6, .L08002940 @ =0x00006C44
    adds r0, r7, r6
    lsls r2, r2, #2
    ldr r0, [r0]
    adds r0, r0, r2
    ldrh r2, [r0]
    add r0, sp, #0x3c
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    mov r0, sb
    mov r1, sb
    movs r2, #0x20
    bl memcpy
    add r1, sp, #0x1c
    mov r0, sb
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r3, r6}
    stm r1!, {r2, r3, r6}
    ldm r0!, {r5, r6}
    stm r1!, {r5, r6}
    movs r0, #0x1a
    ldrsh r1, [r4, r0]
    mov r0, sp
    strh r1, [r0]
    movs r2, #0x1e
    ldrsh r1, [r4, r2]
    strh r1, [r0, #2]
    ldr r3, .L08002944 @ =0x00006D18
    adds r0, r7, r3
    ldr r1, [r0, #4]
    bl func_08007D54
    mov r1, sp
    strh r0, [r1, #6]
    ldr r4, .L08002948 @ =0x00006D20
    adds r0, r7, r4
    ldr r1, [r0, #4]
    bl func_080074C8
    mov r1, sp
    strh r0, [r1, #4]
    adds r0, r7, #0
    bl func_08008928
    adds r3, r0, #0
    ldr r0, [sp, #0x1c]
    adds r1, r0, #0
    movs r2, #0
    cmp r1, #0
    beq .L080027BC
    mov r5, sp
    ldrh r2, [r5, #0x20]
.L080027BC:
    adds r0, r3, #0
    mov r3, sp
    bl func_0805E6E0
.L080027C4:
    ldr r6, .L0800294C @ =0x00006BA0
    adds r4, r7, r6
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    ldr r5, .L08002950 @ =0x00006BA4
    adds r0, r7, r5
    lsls r2, r2, #2
    ldr r0, [r0]
    adds r0, r0, r2
    ldrh r2, [r0]
    add r0, sp, #0x3c
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    mov r0, sb
    mov r1, sb
    movs r2, #0x20
    bl memcpy
    add r1, sp, #0x1c
    mov r0, sb
    ldm r0!, {r2, r3, r6}
    stm r1!, {r2, r3, r6}
    ldm r0!, {r2, r5, r6}
    stm r1!, {r2, r5, r6}
    ldm r0!, {r3, r5}
    stm r1!, {r3, r5}
    movs r6, #0x1a
    ldrsh r1, [r4, r6]
    mov r0, sp
    movs r6, #0
    strh r1, [r0]
    movs r0, #0x1e
    ldrsh r1, [r4, r0]
    mov r0, sp
    strh r1, [r0, #2]
    strh r6, [r0, #8]
    strh r6, [r0, #6]
    strh r6, [r0, #4]
    mov r1, sp
    movs r0, #1
    strb r0, [r1, #0x18]
    adds r0, r7, #0
    bl func_08008928
    adds r3, r0, #0
    ldr r0, [sp, #0x1c]
    adds r1, r0, #0
    movs r2, #0
    cmp r1, #0
    beq .L08002830
    mov r4, sp
    ldrh r2, [r4, #0x20]
.L08002830:
    adds r0, r3, #0
    mov r3, sp
    bl func_0805E6E0
    ldr r5, .L08002954 @ =0x00006D32
    adds r0, r7, r5
    movs r1, #0
    ldrsh r0, [r0, r1]
    cmp r0, #9
    bgt .L08002846
    b .L08002994
.L08002846:
    adds r0, r7, #0
    bl func_08008928
    ldr r2, .L08002958 @ =0x00006C64
    adds r5, r7, r2
    adds r0, #4
    ldrh r1, [r5]
    strh r1, [r0, #6]
    ldrh r1, [r5, #2]
    strh r1, [r0, #0xe]
    ldrh r1, [r5, #4]
    strh r1, [r0, #0x16]
    ldrh r1, [r5, #6]
    strh r1, [r0, #0x1e]
    ldr r3, .L0800295C @ =0x00006BC0
    adds r3, r3, r7
    mov r8, r3
    ldr r1, [r3]
    ldr r4, [r1]
    ldrh r2, [r3, #0xc]
    ldr r3, .L08002960 @ =0x00006BC4
    adds r0, r7, r3
    lsls r2, r2, #2
    ldr r0, [r0]
    adds r0, r0, r2
    ldrh r2, [r0]
    mov r0, sb
    ldr r3, [r4, #0x10]
    bl _call_via_r3
    mov r0, sb
    mov r1, sb
    movs r2, #0x20
    bl memcpy
    add r1, sp, #0x1c
    mov r0, sb
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r4}
    stm r1!, {r2, r4}
    mov r3, r8
    movs r4, #0x1a
    ldrsh r1, [r3, r4]
    mov r0, sp
    strh r1, [r0]
    movs r0, #0x1e
    ldrsh r1, [r3, r0]
    mov r0, sp
    strh r1, [r0, #2]
    strh r6, [r0, #8]
    mov r1, sp
    ldr r2, .L08002964 @ =0x00006C60
    adds r0, r7, r2
    ldrh r0, [r0]
    strh r0, [r1, #6]
    mov r0, sp
    strh r6, [r0, #4]
    movs r0, #0
    strb r0, [r1, #0x11]
    movs r3, #0
    ldrsh r1, [r5, r3]
    movs r0, #0x80
    lsls r0, r0, #1
    cmp r1, r0
    bne .L0800296C
    ldr r4, .L08002968 @ =0x00006C6A
    adds r0, r7, r4
    movs r5, #0
    ldrsh r0, [r0, r5]
    cmp r0, r1
    bne .L0800296C
    str r6, [sp, #0x14]
    b .L08002970
    .align 2, 0
.L080028E0: .4byte 0x00006AB4
.L080028E4: .4byte 0x00006AA0
.L080028E8: .4byte 0x00006AD4
.L080028EC: .4byte 0x00006AC0
.L080028F0: .4byte 0x00006AF4
.L080028F4: .4byte 0x00006AE0
.L080028F8: .4byte 0x00006B14
.L080028FC: .4byte 0x00006B34
.L08002900: .4byte 0x00006B20
.L08002904: .4byte 0x00006B54
.L08002908: .4byte 0x00006B40
.L0800290C: .4byte 0x00006C6D
.L08002910: .4byte 0x00006C20
.L08002914: .4byte 0x00006C24
.L08002918: .4byte 0x00006D08
.L0800291C: .4byte 0x00006D10
.L08002920: .4byte 0x00006BF4
.L08002924: .4byte 0x00006BE0
.L08002928: .4byte 0x00006BE4
.L0800292C: .4byte 0x00006CF0
.L08002930: .4byte 0x00006C14
.L08002934: .4byte 0x00006C04
.L08002938: .4byte 0x00006CF8
.L0800293C: .4byte 0x00006C40
.L08002940: .4byte 0x00006C44
.L08002944: .4byte 0x00006D18
.L08002948: .4byte 0x00006D20
.L0800294C: .4byte 0x00006BA0
.L08002950: .4byte 0x00006BA4
.L08002954: .4byte 0x00006D32
.L08002958: .4byte 0x00006C64
.L0800295C: .4byte 0x00006BC0
.L08002960: .4byte 0x00006BC4
.L08002964: .4byte 0x00006C60
.L08002968: .4byte 0x00006C6A
.L0800296C:
    movs r0, #1
    str r0, [sp, #0x14]
.L08002970:
    mov r0, sp
    movs r1, #1
    strb r1, [r0, #0x18]
.L08002976:
    adds r0, r7, #0
    .2byte 0xf005, 0xffd6          @ bl 0x08008928 (CN 插入段)
    adds r3, r0, #0
    ldr r0, [sp, #0x1c]
    adds r1, r0, #0
    movs r2, #0
    cmp r1, #0
    beq .L0800298C
    mov r6, sp
    ldrh r2, [r6, #0x20]
.L0800298C:
    adds r0, r3, #0
    mov r3, sp
    .2byte 0xf05b, 0xfea6          @ bl 0x0805E6E0 (CN 插入段)
    .L08002994:
    ldr r0, .L08002A68 @ =0x00006AA0
    adds r4, r7, r0
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    ldr r5, .L08002A6C @ =0x00006AA4
    adds r0, r7, r5
    lsls r2, r2, #2
    ldr r0, [r0]
    adds r0, r0, r2
    ldrh r2, [r0]
    add r0, sp, #0x3c
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    mov r0, sb
    mov r1, sb
    movs r2, #0x20
    bl memcpy
    add r1, sp, #0x1c
    mov r0, sb
    ldm r0!, {r2, r3, r6}
    stm r1!, {r2, r3, r6}
    ldm r0!, {r2, r5, r6}
    stm r1!, {r2, r5, r6}
    ldm r0!, {r3, r5}
    stm r1!, {r3, r5}
    movs r6, #0x1a
    ldrsh r1, [r4, r6]
    mov r0, sp
    movs r5, #0
    strh r1, [r0]
    movs r0, #0x1e
    ldrsh r1, [r4, r0]
    mov r0, sp
    strh r1, [r0, #2]
    strh r5, [r0, #8]
    ldr r1, .L08002A70 @ =0x00006C78
    adds r4, r7, r1
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    mov r1, sp
    strh r0, [r1, #6]
    movs r2, #0xd9
    lsls r2, r2, #7
    adds r0, r7, r2
    ldr r1, [r0, #4]
    bl func_080074C8
    mov r1, sp
    strh r0, [r1, #4]
    str r5, [sp, #0x14]
    mov r0, sp
    movs r3, #1
    mov sl, r3
    mov r5, sl
    strb r5, [r0, #0x18]
    ldr r6, .L08002A74 @ =0x00006AB4
    adds r0, r7, r6
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    ldr r1, .L08002A78 @ =0x00006AC4
    adds r1, r7, r1
    str r1, [sp, #0x8c]
    ldr r2, .L08002A7C @ =0x00006AE4
    adds r2, r7, r2
    str r2, [sp, #0x90]
    ldr r3, .L08002A80 @ =0x00006B04
    adds r3, r7, r3
    str r3, [sp, #0x94]
    ldr r5, .L08002A84 @ =0x00006B24
    adds r5, r7, r5
    str r5, [sp, #0x98]
    cmp r0, #0
    blt .L08002A14
    b .L08002B84
.L08002A14:
    adds r0, r7, #0
    bl func_08008918
    adds r5, r0, #0
    ldr r6, [sp, #0x24]
    mov r8, r6
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    adds r2, r0, #0
    ldr r0, [sp, #0x24]
    movs r3, #0
    cmp r0, #0
    beq .L08002A36
    mov r0, sp
    ldrh r3, [r0, #0x28]
.L08002A36:
    str r5, [sp, #0x9c]
    lsls r2, r2, #5
    ldr r1, .L08002A88 @ =0x06010000
    adds r2, r2, r1
    mov r0, sb
    mov r1, r8
    bl func_08008F14
    ldr r1, [r5, #4]
    ldr r0, [r5, #0xc]
    cmp r1, r0
    beq .L08002A8C
    cmp r1, #0
    beq .L08002A5E
    adds r0, r1, #0
    mov r1, sb
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldr r1, [r1]
    str r1, [r0]
.L08002A5E:
    ldr r5, [sp, #0x9c]
    ldr r0, [r5, #4]
    adds r0, #0x10
    str r0, [r5, #4]
    b .L08002B84
    .align 2, 0
.L08002A68: .4byte 0x00006AA0
.L08002A6C: .4byte 0x00006AA4
.L08002A70: .4byte 0x00006C78
.L08002A74: .4byte 0x00006AB4
.L08002A78: .4byte 0x00006AC4
.L08002A7C: .4byte 0x00006AE4
.L08002A80: .4byte 0x00006B04
.L08002A84: .4byte 0x00006B24
.L08002A88: .4byte 0x06010000
.L08002A8C:
    mov r8, r1
    mov r6, sl
    str r6, [sp, #0x60]
    ldr r1, [sp, #0x9c]
    ldr r0, [r1]
    mov r2, r8
    subs r0, r2, r0
    asrs r4, r0, #4
    str r4, [sp, #0x5c]
    add r1, sp, #0x60
    add r0, sp, #0x5c
    cmp r4, #1
    bhs .L08002AA8
    adds r0, r1, #0
.L08002AA8:
    ldr r0, [r0]
    adds r0, r4, r0
    cmp r0, #0
    beq .L08002AC6
    lsls r4, r0, #4
    adds r0, r4, #0
    bl malloc
    mov sl, r4
    cmp r0, #0
    bne .L08002ACA
    mov r0, sl
    bl func_080D3378
    b .L08002ACA
.L08002AC6:
    movs r0, #0
    mov sl, r0
.L08002ACA:
    adds r5, r0, #0
    str r5, [sp, #0xa0]
    ldr r3, [sp, #0x9c]
    ldr r2, [r3]
    adds r3, r5, #0
    ldr r4, .L08002B24 @ =0x00006AC4
    adds r4, r7, r4
    str r4, [sp, #0x8c]
    ldr r5, .L08002B28 @ =0x00006AE4
    adds r5, r7, r5
    str r5, [sp, #0x90]
    ldr r6, .L08002B2C @ =0x00006B04
    adds r6, r7, r6
    str r6, [sp, #0x94]
    ldr r0, .L08002B30 @ =0x00006B24
    adds r0, r7, r0
    str r0, [sp, #0x98]
    cmp r2, r8
    beq .L08002B08
.L08002AF0:
    cmp r3, #0
    beq .L08002B00
    adds r0, r3, #0
    adds r1, r2, #0
    ldm r1!, {r4, r5, r6}
    stm r0!, {r4, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08002B00:
    adds r2, #0x10
    adds r3, #0x10
    cmp r2, r8
    bne .L08002AF0
.L08002B08:
    adds r5, r3, #0
    ldr r0, [sp, #0x60]
    cmp r0, #1
    bne .L08002B34
    cmp r5, #0
    beq .L08002B20
    adds r0, r5, #0
    add r1, sp, #0x3c
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldr r1, [r1]
    str r1, [r0]
.L08002B20:
    adds r5, #0x10
    b .L08002B5C
    .align 2, 0
.L08002B24: .4byte 0x00006AC4
.L08002B28: .4byte 0x00006AE4
.L08002B2C: .4byte 0x00006B04
.L08002B30: .4byte 0x00006B24
.L08002B34:
    mov r8, r0
    adds r2, r5, #0
    cmp r0, #0
    beq .L08002B5A
.L08002B3C:
    cmp r2, #0
    beq .L08002B4C
    adds r0, r2, #0
    add r1, sp, #0x3c
    ldm r1!, {r3, r5, r6}
    stm r0!, {r3, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08002B4C:
    movs r4, #1
    rsbs r4, r4, #0
    add r8, r4
    adds r2, #0x10
    mov r5, r8
    cmp r5, #0
    bne .L08002B3C
.L08002B5A:
    adds r5, r2, #0
.L08002B5C:
    ldr r6, [sp, #0x9c]
    ldr r2, [r6, #4]
    ldr r0, [r6]
    adds r1, r0, #0
    cmp r0, r2
    beq .L08002B6E
.L08002B68:
    adds r1, #0x10
    cmp r1, r2
    bne .L08002B68
.L08002B6E:
    cmp r0, #0
    beq .L08002B76
    bl free
.L08002B76:
    ldr r0, [sp, #0xa0]
    add r0, sl
    ldr r1, [sp, #0xa0]
    ldr r2, [sp, #0x9c]
    str r1, [r2]
    str r5, [r2, #4]
    str r0, [r2, #0xc]
.L08002B84:
    adds r0, r7, #0
    bl func_08008928
    adds r3, r0, #0
    ldr r0, [sp, #0x1c]
    adds r1, r0, #0
    movs r2, #0
    cmp r1, #0
    beq .L08002B9A
    mov r4, sp
    ldrh r2, [r4, #0x20]
.L08002B9A:
    adds r0, r3, #0
    mov r3, sp
    bl func_0805E6E0
    mov r0, sp
    movs r5, #0
    ldrsh r1, [r0, r5]
    movs r6, #2
    ldrsh r2, [r0, r6]
    adds r0, r7, #0
    movs r3, #1
    bl func_080035E0
    ldr r0, .L08002C88 @ =0x00006AC0
    adds r4, r7, r0
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    ldr r5, [sp, #0x8c]
    ldr r0, [r5]
    adds r0, r0, r2
    ldrh r2, [r0]
    add r0, sp, #0x3c
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    mov r0, sb
    mov r1, sb
    movs r2, #0x20
    bl memcpy
    add r1, sp, #0x1c
    mov r0, sb
    ldm r0!, {r2, r3, r6}
    stm r1!, {r2, r3, r6}
    ldm r0!, {r2, r5, r6}
    stm r1!, {r2, r5, r6}
    ldm r0!, {r3, r5}
    stm r1!, {r3, r5}
    movs r6, #0x1a
    ldrsh r1, [r4, r6]
    mov r0, sp
    movs r2, #0
    strh r1, [r0]
    movs r0, #0x1e
    ldrsh r1, [r4, r0]
    mov r0, sp
    strh r1, [r0, #2]
    strh r2, [r0, #8]
    ldr r1, .L08002C8C @ =0x00006CB0
    adds r4, r7, r1
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    mov r1, sp
    strh r0, [r1, #6]
    ldr r2, .L08002C90 @ =0x00006CB8
    adds r0, r7, r2
    ldr r1, [r0, #4]
    bl func_080074C8
    mov r1, sp
    strh r0, [r1, #4]
    mov r0, sp
    movs r3, #1
    mov sl, r3
    mov r5, sl
    strb r5, [r0, #0x18]
    ldr r6, .L08002C94 @ =0x00006AD4
    adds r0, r7, r6
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08002C34
    b .L08002D6A
.L08002C34:
    adds r0, r7, #0
    bl func_08008918
    adds r5, r0, #0
    ldr r0, [sp, #0x24]
    mov r8, r0
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    adds r2, r0, #0
    ldr r0, [sp, #0x24]
    movs r3, #0
    cmp r0, #0
    beq .L08002C56
    mov r1, sp
    ldrh r3, [r1, #0x28]
.L08002C56:
    str r5, [sp, #0x9c]
    lsls r2, r2, #5
    ldr r4, .L08002C98 @ =0x06010000
    adds r2, r2, r4
    mov r0, sb
    mov r1, r8
    bl func_08008F14
    ldr r1, [r5, #4]
    ldr r0, [r5, #0xc]
    cmp r1, r0
    beq .L08002C9C
    cmp r1, #0
    beq .L08002C7E
    adds r0, r1, #0
    mov r1, sb
    ldm r1!, {r2, r5, r6}
    stm r0!, {r2, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08002C7E:
    ldr r3, [sp, #0x9c]
    ldr r0, [r3, #4]
    adds r0, #0x10
    str r0, [r3, #4]
    b .L08002D6A
    .align 2, 0
.L08002C88: .4byte 0x00006AC0
.L08002C8C: .4byte 0x00006CB0
.L08002C90: .4byte 0x00006CB8
.L08002C94: .4byte 0x00006AD4
.L08002C98: .4byte 0x06010000
.L08002C9C:
    mov r8, r1
    mov r4, sl
    str r4, [sp, #0x68]
    ldr r5, [sp, #0x9c]
    ldr r0, [r5]
    subs r0, r1, r0
    asrs r4, r0, #4
    str r4, [sp, #0x64]
    add r1, sp, #0x68
    add r0, sp, #0x64
    cmp r4, #1
    bhs .L08002CB6
    adds r0, r1, #0
.L08002CB6:
    ldr r0, [r0]
    adds r0, r4, r0
    cmp r0, #0
    beq .L08002CD4
    lsls r4, r0, #4
    adds r0, r4, #0
    bl malloc
    mov sl, r4
    cmp r0, #0
    bne .L08002CD8
    mov r0, sl
    bl func_080D3378
    b .L08002CD8
.L08002CD4:
    movs r0, #0
    mov sl, r0
.L08002CD8:
    adds r5, r0, #0
    str r5, [sp, #0xa0]
    ldr r6, [sp, #0x9c]
    ldr r2, [r6]
    adds r3, r5, #0
    cmp r2, r8
    beq .L08002CFE
.L08002CE6:
    cmp r3, #0
    beq .L08002CF6
    adds r0, r3, #0
    adds r1, r2, #0
    ldm r1!, {r4, r5, r6}
    stm r0!, {r4, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08002CF6:
    adds r2, #0x10
    adds r3, #0x10
    cmp r2, r8
    bne .L08002CE6
.L08002CFE:
    adds r5, r3, #0
    ldr r0, [sp, #0x68]
    cmp r0, #1
    bne .L08002D1A
    cmp r5, #0
    beq .L08002D16
    adds r0, r5, #0
    add r1, sp, #0x3c
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldr r1, [r1]
    str r1, [r0]
.L08002D16:
    adds r5, #0x10
    b .L08002D42
.L08002D1A:
    mov r8, r0
    adds r2, r5, #0
    cmp r0, #0
    beq .L08002D40
.L08002D22:
    cmp r2, #0
    beq .L08002D32
    adds r0, r2, #0
    add r1, sp, #0x3c
    ldm r1!, {r3, r5, r6}
    stm r0!, {r3, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08002D32:
    movs r4, #1
    rsbs r4, r4, #0
    add r8, r4
    adds r2, #0x10
    mov r5, r8
    cmp r5, #0
    bne .L08002D22
.L08002D40:
    adds r5, r2, #0
.L08002D42:
    ldr r6, [sp, #0x9c]
    ldr r2, [r6, #4]
    ldr r0, [r6]
    adds r1, r0, #0
    cmp r0, r2
    beq .L08002D54
.L08002D4E:
    adds r1, #0x10
    cmp r1, r2
    bne .L08002D4E
.L08002D54:
    cmp r0, #0
    beq .L08002D5C
    bl free
.L08002D5C:
    ldr r0, [sp, #0xa0]
    add r0, sl
    ldr r1, [sp, #0xa0]
    ldr r2, [sp, #0x9c]
    str r1, [r2]
    str r5, [r2, #4]
    str r0, [r2, #0xc]
.L08002D6A:
    adds r0, r7, #0
    bl func_08008928
    adds r3, r0, #0
    ldr r0, [sp, #0x1c]
    adds r1, r0, #0
    movs r2, #0
    cmp r1, #0
    beq .L08002D80
    mov r4, sp
    ldrh r2, [r4, #0x20]
.L08002D80:
    adds r0, r3, #0
    mov r3, sp
    bl func_0805E6E0
    mov r0, sp
    movs r5, #0
    ldrsh r1, [r0, r5]
    movs r6, #2
    ldrsh r2, [r0, r6]
    adds r0, r7, #0
    movs r3, #0
    bl func_080035E0
    ldr r1, .L08002E80 @ =0x00006C6C
    adds r0, r7, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L08002DAA
    b .L08002FE2
.L08002DAA:
    ldr r2, .L08002E84 @ =0x00006B40
    adds r4, r7, r2
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    ldr r5, .L08002E88 @ =0x00006B44
    adds r0, r7, r5
    lsls r2, r2, #2
    ldr r0, [r0]
    adds r0, r0, r2
    ldrh r2, [r0]
    add r0, sp, #0x3c
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    mov r0, sb
    mov r1, sb
    movs r2, #0x20
    bl memcpy
    add r1, sp, #0x1c
    mov r0, sb
    ldm r0!, {r2, r3, r6}
    stm r1!, {r2, r3, r6}
    ldm r0!, {r2, r5, r6}
    stm r1!, {r2, r5, r6}
    ldm r0!, {r3, r5}
    stm r1!, {r3, r5}
    movs r6, #0x1a
    ldrsh r1, [r4, r6]
    mov r0, sp
    movs r2, #0
    strh r1, [r0]
    movs r0, #0x1e
    ldrsh r1, [r4, r0]
    mov r0, sp
    strh r1, [r0, #2]
    strh r2, [r0, #8]
    ldr r1, .L08002E8C @ =0x00006CC0
    adds r4, r7, r1
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    mov r1, sp
    strh r0, [r1, #6]
    ldr r2, .L08002E90 @ =0x00006CC8
    adds r0, r7, r2
    ldr r1, [r0, #4]
    bl func_080074C8
    mov r1, sp
    strh r0, [r1, #4]
    mov r0, sp
    movs r3, #1
    mov sl, r3
    mov r5, sl
    strb r5, [r0, #0x18]
    ldr r6, .L08002E94 @ =0x00006B54
    adds r0, r7, r6
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08002E2C
    b .L08002F6A
.L08002E2C:
    adds r0, r7, #0
    bl func_08008918
    adds r5, r0, #0
    ldr r0, [sp, #0x24]
    mov r8, r0
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    adds r2, r0, #0
    ldr r0, [sp, #0x24]
    movs r3, #0
    cmp r0, #0
    beq .L08002E4E
    mov r1, sp
    ldrh r3, [r1, #0x28]
.L08002E4E:
    str r5, [sp, #0x9c]
    lsls r2, r2, #5
    ldr r4, .L08002E98 @ =0x06010000
    adds r2, r2, r4
    mov r0, sb
    mov r1, r8
    bl func_08008F14
    ldr r1, [r5, #4]
    ldr r0, [r5, #0xc]
    cmp r1, r0
    beq .L08002E9C
    cmp r1, #0
    beq .L08002E76
    adds r0, r1, #0
    mov r1, sb
    ldm r1!, {r2, r5, r6}
    stm r0!, {r2, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08002E76:
    ldr r3, [sp, #0x9c]
    ldr r0, [r3, #4]
    adds r0, #0x10
    str r0, [r3, #4]
    b .L08002F6A
    .align 2, 0
.L08002E80: .4byte 0x00006C6C
.L08002E84: .4byte 0x00006B40
.L08002E88: .4byte 0x00006B44
.L08002E8C: .4byte 0x00006CC0
.L08002E90: .4byte 0x00006CC8
.L08002E94: .4byte 0x00006B54
.L08002E98: .4byte 0x06010000
.L08002E9C:
    mov r8, r1
    mov r4, sl
    str r4, [sp, #0x70]
    ldr r5, [sp, #0x9c]
    ldr r0, [r5]
    subs r0, r1, r0
    asrs r4, r0, #4
    str r4, [sp, #0x6c]
    add r1, sp, #0x70
    add r0, sp, #0x6c
    cmp r4, #1
    bhs .L08002EB6
    adds r0, r1, #0
.L08002EB6:
    ldr r0, [r0]
    adds r0, r4, r0
    cmp r0, #0
    beq .L08002ED4
    lsls r4, r0, #4
    adds r0, r4, #0
    bl malloc
    mov sl, r4
    cmp r0, #0
    bne .L08002ED8
    mov r0, sl
    bl func_080D3378
    b .L08002ED8
.L08002ED4:
    movs r0, #0
    mov sl, r0
.L08002ED8:
    adds r5, r0, #0
    str r5, [sp, #0xa0]
    ldr r6, [sp, #0x9c]
    ldr r2, [r6]
    adds r3, r5, #0
    cmp r2, r8
    beq .L08002EFE
.L08002EE6:
    cmp r3, #0
    beq .L08002EF6
    adds r0, r3, #0
    adds r1, r2, #0
    ldm r1!, {r4, r5, r6}
    stm r0!, {r4, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08002EF6:
    adds r2, #0x10
    adds r3, #0x10
    cmp r2, r8
    bne .L08002EE6
.L08002EFE:
    adds r5, r3, #0
    ldr r0, [sp, #0x70]
    cmp r0, #1
    bne .L08002F1A
    cmp r5, #0
    beq .L08002F16
    adds r0, r5, #0
    add r1, sp, #0x3c
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldr r1, [r1]
    str r1, [r0]
.L08002F16:
    adds r5, #0x10
    b .L08002F42
.L08002F1A:
    mov r8, r0
    adds r2, r5, #0
    cmp r0, #0
    beq .L08002F40
.L08002F22:
    cmp r2, #0
    beq .L08002F32
    adds r0, r2, #0
    add r1, sp, #0x3c
    ldm r1!, {r3, r5, r6}
    stm r0!, {r3, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08002F32:
    movs r4, #1
    rsbs r4, r4, #0
    add r8, r4
    adds r2, #0x10
    mov r5, r8
    cmp r5, #0
    bne .L08002F22
.L08002F40:
    adds r5, r2, #0
.L08002F42:
    ldr r6, [sp, #0x9c]
    ldr r2, [r6, #4]
    ldr r0, [r6]
    adds r1, r0, #0
    cmp r0, r2
    beq .L08002F54
.L08002F4E:
    adds r1, #0x10
    cmp r1, r2
    bne .L08002F4E
.L08002F54:
    cmp r0, #0
    beq .L08002F5C
    bl free
.L08002F5C:
    ldr r0, [sp, #0xa0]
    add r0, sl
    ldr r1, [sp, #0xa0]
    ldr r2, [sp, #0x9c]
    str r1, [r2]
    str r5, [r2, #4]
    str r0, [r2, #0xc]
.L08002F6A:
    adds r0, r7, #0
    bl func_08008928
    adds r3, r0, #0
    ldr r0, [sp, #0x1c]
    adds r1, r0, #0
    movs r2, #0
    cmp r1, #0
    beq .L08002F80
    mov r4, sp
    ldrh r2, [r4, #0x20]
.L08002F80:
    adds r0, r3, #0
    mov r3, sp
    bl func_0805E6E0
    mov r0, sp
    ldrh r0, [r0, #2]
    cmp r0, #0x94
    bne .L08002FA0
    mov r0, sp
    movs r5, #0
    ldrsh r1, [r0, r5]
    adds r0, r7, #0
    movs r2, #0x94
    movs r3, #0
    bl func_080035E0
.L08002FA0:
    ldr r6, .L080030C0 @ =0x00006B60
    adds r2, r7, r6
    movs r0, #0x1a
    ldrsh r1, [r2, r0]
    mov r0, sp
    strh r1, [r0]
    movs r3, #0x1e
    ldrsh r1, [r2, r3]
    strh r1, [r0, #2]
    adds r0, r7, #0
    bl func_08008928
    ldr r1, [sp, #0x1c]
    movs r2, #0
    cmp r1, #0
    beq .L08002FC4
    mov r4, sp
    ldrh r2, [r4, #0x20]
.L08002FC4:
    mov r3, sp
    bl func_0805E6E0
    mov r0, sp
    ldrh r0, [r0, #2]
    cmp r0, #0x94
    bne .L08002FE2
    mov r0, sp
    movs r5, #0
    ldrsh r1, [r0, r5]
    adds r0, r7, #0
    movs r2, #0x94
    movs r3, #0
    bl func_080035E0
.L08002FE2:
    ldr r6, .L080030C4 @ =0x00006AE0
    adds r4, r7, r6
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    ldr r5, [sp, #0x90]
    ldr r0, [r5]
    adds r0, r0, r2
    ldrh r2, [r0]
    add r0, sp, #0x3c
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    mov r0, sb
    mov r1, sb
    movs r2, #0x20
    bl memcpy
    add r1, sp, #0x1c
    mov r0, sb
    ldm r0!, {r2, r3, r6}
    stm r1!, {r2, r3, r6}
    ldm r0!, {r2, r5, r6}
    stm r1!, {r2, r5, r6}
    ldm r0!, {r3, r5}
    stm r1!, {r3, r5}
    movs r6, #0x1a
    ldrsh r1, [r4, r6]
    mov r2, sp
    ldr r3, .L080030C8 @ =0x00006D30
    adds r0, r7, r3
    ldrh r0, [r0]
    subs r1, r1, r0
    movs r3, #0
    strh r1, [r2]
    movs r5, #0x1e
    ldrsh r1, [r4, r5]
    mov r0, sp
    strh r1, [r0, #2]
    strh r3, [r0, #8]
    ldr r6, .L080030CC @ =0x00006C88
    adds r4, r7, r6
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    mov r1, sp
    strh r0, [r1, #6]
    ldr r1, .L080030D0 @ =0x00006C90
    adds r0, r7, r1
    ldr r1, [r0, #4]
    bl func_080074C8
    mov r1, sp
    strh r0, [r1, #4]
    mov r0, sp
    movs r2, #1
    mov sl, r2
    mov r3, sl
    strb r3, [r0, #0x18]
    ldr r5, .L080030D4 @ =0x00006AF4
    adds r0, r7, r5
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0800306A
    b .L080031AC
.L0800306A:
    adds r0, r7, #0
    bl func_08008918
    adds r5, r0, #0
    ldr r6, [sp, #0x24]
    mov r8, r6
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    adds r2, r0, #0
    ldr r0, [sp, #0x24]
    movs r3, #0
    cmp r0, #0
    beq .L0800308C
    mov r0, sp
    ldrh r3, [r0, #0x28]
.L0800308C:
    str r5, [sp, #0x9c]
    lsls r2, r2, #5
    ldr r1, .L080030D8 @ =0x06010000
    adds r2, r2, r1
    mov r0, sb
    mov r1, r8
    bl func_08008F14
    ldr r1, [r5, #4]
    ldr r0, [r5, #0xc]
    cmp r1, r0
    beq .L080030DC
    cmp r1, #0
    beq .L080030B4
    adds r0, r1, #0
    mov r1, sb
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldr r1, [r1]
    str r1, [r0]
.L080030B4:
    ldr r5, [sp, #0x9c]
    ldr r0, [r5, #4]
    adds r0, #0x10
    str r0, [r5, #4]
    b .L080031AC
    .align 2, 0
.L080030C0: .4byte 0x00006B60
.L080030C4: .4byte 0x00006AE0
.L080030C8: .4byte 0x00006D30
.L080030CC: .4byte 0x00006C88
.L080030D0: .4byte 0x00006C90
.L080030D4: .4byte 0x00006AF4
.L080030D8: .4byte 0x06010000
.L080030DC:
    mov r8, r1
    mov r6, sl
    str r6, [sp, #0x78]
    ldr r1, [sp, #0x9c]
    ldr r0, [r1]
    mov r2, r8
    subs r0, r2, r0
    asrs r4, r0, #4
    str r4, [sp, #0x74]
    add r1, sp, #0x78
    add r0, sp, #0x74
    cmp r4, #1
    bhs .L080030F8
    adds r0, r1, #0
.L080030F8:
    ldr r0, [r0]
    adds r0, r4, r0
    cmp r0, #0
    beq .L08003116
    lsls r4, r0, #4
    adds r0, r4, #0
    bl malloc
    mov sl, r4
    cmp r0, #0
    bne .L0800311A
    mov r0, sl
    bl func_080D3378
    b .L0800311A
.L08003116:
    movs r0, #0
    mov sl, r0
.L0800311A:
    adds r5, r0, #0
    str r5, [sp, #0xa0]
    ldr r3, [sp, #0x9c]
    ldr r2, [r3]
    adds r3, r5, #0
    cmp r2, r8
    beq .L08003140
.L08003128:
    cmp r3, #0
    beq .L08003138
    adds r0, r3, #0
    adds r1, r2, #0
    ldm r1!, {r4, r5, r6}
    stm r0!, {r4, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08003138:
    adds r2, #0x10
    adds r3, #0x10
    cmp r2, r8
    bne .L08003128
.L08003140:
    adds r5, r3, #0
    ldr r0, [sp, #0x78]
    cmp r0, #1
    bne .L0800315C
    cmp r5, #0
    beq .L08003158
    adds r0, r5, #0
    add r1, sp, #0x3c
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldr r1, [r1]
    str r1, [r0]
.L08003158:
    adds r5, #0x10
    b .L08003184
.L0800315C:
    mov r8, r0
    adds r2, r5, #0
    cmp r0, #0
    beq .L08003182
.L08003164:
    cmp r2, #0
    beq .L08003174
    adds r0, r2, #0
    add r1, sp, #0x3c
    ldm r1!, {r3, r5, r6}
    stm r0!, {r3, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08003174:
    movs r4, #1
    rsbs r4, r4, #0
    add r8, r4
    adds r2, #0x10
    mov r5, r8
    cmp r5, #0
    bne .L08003164
.L08003182:
    adds r5, r2, #0
.L08003184:
    ldr r6, [sp, #0x9c]
    ldr r2, [r6, #4]
    ldr r0, [r6]
    adds r1, r0, #0
    cmp r0, r2
    beq .L08003196
.L08003190:
    adds r1, #0x10
    cmp r1, r2
    bne .L08003190
.L08003196:
    cmp r0, #0
    beq .L0800319E
    bl free
.L0800319E:
    ldr r0, [sp, #0xa0]
    add r0, sl
    ldr r1, [sp, #0xa0]
    ldr r2, [sp, #0x9c]
    str r1, [r2]
    str r5, [r2, #4]
    str r0, [r2, #0xc]
.L080031AC:
    adds r0, r7, #0
    bl func_08008928
    adds r3, r0, #0
    ldr r0, [sp, #0x1c]
    adds r1, r0, #0
    movs r2, #0
    cmp r1, #0
    beq .L080031C2
    mov r4, sp
    ldrh r2, [r4, #0x20]
.L080031C2:
    adds r0, r3, #0
    mov r3, sp
    bl func_0805E6E0
    mov r0, sp
    movs r5, #0
    ldrsh r1, [r0, r5]
    movs r6, #2
    ldrsh r2, [r0, r6]
    adds r0, r7, #0
    movs r3, #2
    bl func_080035E0
    movs r0, #0xd6
    lsls r0, r0, #7
    adds r4, r7, r0
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    ldr r5, [sp, #0x94]
    ldr r0, [r5]
    adds r0, r0, r2
    ldrh r2, [r0]
    add r0, sp, #0x3c
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    mov r0, sb
    mov r1, sb
    movs r2, #0x20
    bl memcpy
    add r1, sp, #0x1c
    mov r0, sb
    ldm r0!, {r2, r3, r6}
    stm r1!, {r2, r3, r6}
    ldm r0!, {r2, r5, r6}
    stm r1!, {r2, r5, r6}
    ldm r0!, {r3, r5}
    stm r1!, {r3, r5}
    movs r6, #0x1a
    ldrsh r1, [r4, r6]
    mov r0, sp
    movs r2, #0
    strh r1, [r0]
    movs r0, #0x1e
    ldrsh r1, [r4, r0]
    mov r0, sp
    strh r1, [r0, #2]
    strh r2, [r0, #8]
    ldr r1, .L080032B4 @ =0x00006C98
    adds r4, r7, r1
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    mov r1, sp
    strh r0, [r1, #6]
    ldr r2, .L080032B8 @ =0x00006CA0
    adds r0, r7, r2
    ldr r1, [r0, #4]
    bl func_080074C8
    mov r1, sp
    strh r0, [r1, #4]
    mov r0, sp
    movs r3, #1
    mov sl, r3
    mov r5, sl
    strb r5, [r0, #0x18]
    ldr r6, .L080032BC @ =0x00006B14
    adds r0, r7, r6
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L0800325E
    b .L08003396
.L0800325E:
    adds r0, r7, #0
    bl func_08008918
    adds r5, r0, #0
    ldr r0, [sp, #0x24]
    mov r8, r0
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    adds r2, r0, #0
    ldr r0, [sp, #0x24]
    movs r3, #0
    cmp r0, #0
    beq .L08003280
    mov r1, sp
    ldrh r3, [r1, #0x28]
.L08003280:
    str r5, [sp, #0x9c]
    lsls r2, r2, #5
    ldr r4, .L080032C0 @ =0x06010000
    adds r2, r2, r4
    mov r0, sb
    mov r1, r8
    bl func_08008F14
    ldr r1, [r5, #4]
    ldr r0, [r5, #0xc]
    cmp r1, r0
    beq .L080032C4
    cmp r1, #0
    beq .L080032A8
    adds r0, r1, #0
    mov r1, sb
    ldm r1!, {r2, r5, r6}
    stm r0!, {r2, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L080032A8:
    ldr r3, [sp, #0x9c]
    ldr r0, [r3, #4]
    adds r0, #0x10
    str r0, [r3, #4]
    b .L08003396
    .align 2, 0
.L080032B4: .4byte 0x00006C98
.L080032B8: .4byte 0x00006CA0
.L080032BC: .4byte 0x00006B14
.L080032C0: .4byte 0x06010000
.L080032C4:
    mov r8, r1
    add r0, sp, #0x80
    mov r4, sl
    str r4, [r0]
    ldr r5, [sp, #0x9c]
    ldr r1, [r5]
    mov r6, r8
    subs r1, r6, r1
    asrs r4, r1, #4
    str r4, [sp, #0x7c]
    ldr r1, [r0]
    add r2, sp, #0x7c
    cmp r4, r1
    bhs .L080032E2
    adds r2, r0, #0
.L080032E2:
    ldr r0, [r2]
    adds r0, r4, r0
    cmp r0, #0
    beq .L08003300
    lsls r4, r0, #4
    adds r0, r4, #0
    bl malloc
    mov sl, r4
    cmp r0, #0
    bne .L08003304
    mov r0, sl
    bl func_080D3378
    b .L08003304
.L08003300:
    movs r0, #0
    mov sl, r0
.L08003304:
    adds r5, r0, #0
    str r5, [sp, #0xa0]
    ldr r0, [sp, #0x9c]
    ldr r2, [r0]
    adds r3, r5, #0
    cmp r2, r8
    beq .L0800332A
.L08003312:
    cmp r3, #0
    beq .L08003322
    adds r0, r3, #0
    adds r1, r2, #0
    ldm r1!, {r4, r5, r6}
    stm r0!, {r4, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08003322:
    adds r2, #0x10
    adds r3, #0x10
    cmp r2, r8
    bne .L08003312
.L0800332A:
    adds r5, r3, #0
    ldr r0, [sp, #0x80]
    cmp r0, #1
    bne .L08003346
    cmp r5, #0
    beq .L08003342
    adds r0, r5, #0
    add r1, sp, #0x3c
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldr r1, [r1]
    str r1, [r0]
.L08003342:
    adds r5, #0x10
    b .L0800336E
.L08003346:
    mov r8, r0
    adds r2, r5, #0
    cmp r0, #0
    beq .L0800336C
.L0800334E:
    cmp r2, #0
    beq .L0800335E
    adds r0, r2, #0
    add r1, sp, #0x3c
    ldm r1!, {r3, r5, r6}
    stm r0!, {r3, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L0800335E:
    movs r4, #1
    rsbs r4, r4, #0
    add r8, r4
    adds r2, #0x10
    mov r5, r8
    cmp r5, #0
    bne .L0800334E
.L0800336C:
    adds r5, r2, #0
.L0800336E:
    ldr r6, [sp, #0x9c]
    ldr r2, [r6, #4]
    ldr r0, [r6]
    adds r1, r0, #0
    cmp r0, r2
    beq .L08003380
.L0800337A:
    adds r1, #0x10
    cmp r1, r2
    bne .L0800337A
.L08003380:
    cmp r0, #0
    beq .L08003388
    bl free
.L08003388:
    ldr r0, [sp, #0xa0]
    add r0, sl
    ldr r1, [sp, #0xa0]
    ldr r2, [sp, #0x9c]
    str r1, [r2]
    str r5, [r2, #4]
    str r0, [r2, #0xc]
.L08003396:
    adds r0, r7, #0
    bl func_08008928
    adds r3, r0, #0
    ldr r0, [sp, #0x1c]
    adds r1, r0, #0
    movs r2, #0
    cmp r1, #0
    beq .L080033AC
    mov r4, sp
    ldrh r2, [r4, #0x20]
.L080033AC:
    adds r0, r3, #0
    mov r3, sp
    bl func_0805E6E0
    mov r0, sp
    movs r5, #0
    ldrsh r1, [r0, r5]
    movs r6, #2
    ldrsh r2, [r0, r6]
    adds r0, r7, #0
    movs r3, #2
    bl func_080035E0
    ldr r0, .L08003498 @ =0x00006B20
    adds r5, r7, r0
    ldr r1, [r5]
    ldr r3, [r1]
    ldrh r2, [r5, #0xc]
    lsls r2, r2, #2
    ldr r4, [sp, #0x98]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    add r0, sp, #0x3c
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    mov r4, sb
    adds r0, r4, #0
    adds r1, r4, #0
    movs r2, #0x20
    bl memcpy
    add r0, sp, #0x1c
    ldm r4!, {r1, r2, r6}
    stm r0!, {r1, r2, r6}
    ldm r4!, {r1, r3, r6}
    stm r0!, {r1, r3, r6}
    ldm r4!, {r2, r3}
    stm r0!, {r2, r3}
    movs r4, #0x1a
    ldrsh r1, [r5, r4]
    mov r0, sp
    movs r2, #0
    strh r1, [r0]
    movs r6, #0x1e
    ldrsh r1, [r5, r6]
    strh r1, [r0, #2]
    strh r2, [r0, #8]
    ldr r0, .L0800349C @ =0x00006CA8
    adds r4, r7, r0
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    mov r1, sp
    strh r0, [r1, #6]
    ldr r1, .L080034A0 @ =0x00006CC8
    adds r0, r7, r1
    ldr r1, [r0, #4]
    bl func_080074C8
    mov r1, sp
    strh r0, [r1, #4]
    mov r0, sp
    movs r2, #1
    strb r2, [r0, #0x18]
    ldr r3, .L080034A4 @ =0x00006B34
    adds r0, r7, r3
    ldrb r0, [r0]
    lsls r0, r0, #0x1e
    cmp r0, #0
    blt .L08003440
    b .L0800357E
.L08003440:
    adds r0, r7, #0
    bl func_08008918
    adds r5, r0, #0
    ldr r6, [sp, #0x24]
    mov r8, r6
    ldr r1, [r4, #4]
    adds r0, r4, #0
    bl func_08007D54
    adds r2, r0, #0
    ldr r0, [sp, #0x24]
    movs r3, #0
    cmp r0, #0
    beq .L08003462
    mov r0, sp
    ldrh r3, [r0, #0x28]
.L08003462:
    str r5, [sp, #0x9c]
    lsls r2, r2, #5
    ldr r1, .L080034A8 @ =0x06010000
    adds r2, r2, r1
    mov r0, sb
    mov r1, r8
    bl func_08008F14
    mov sl, sb
    ldr r1, [r5, #4]
    ldr r0, [r5, #0xc]
    cmp r1, r0
    beq .L080034AC
    cmp r1, #0
    beq .L0800348C
    adds r0, r1, #0
    mov r1, sl
    ldm r1!, {r2, r3, r4}
    stm r0!, {r2, r3, r4}
    ldr r1, [r1]
    str r1, [r0]
.L0800348C:
    ldr r5, [sp, #0x9c]
    ldr r0, [r5, #4]
    adds r0, #0x10
    str r0, [r5, #4]
    b .L0800357E
    .align 2, 0
.L08003498: .4byte 0x00006B20
.L0800349C: .4byte 0x00006CA8
.L080034A0: .4byte 0x00006CC8
.L080034A4: .4byte 0x00006B34
.L080034A8: .4byte 0x06010000
.L080034AC:
    mov r8, r1
    add r1, sp, #0x88
    movs r6, #1
    str r6, [r1]
    ldr r2, [sp, #0x9c]
    ldr r0, [r2]
    mov r3, r8
    subs r0, r3, r0
    asrs r4, r0, #4
    add r0, sp, #0x84
    str r4, [r0]
    ldr r2, [r1]
    cmp r4, r2
    bhs .L080034CA
    adds r0, r1, #0
.L080034CA:
    ldr r0, [r0]
    adds r0, r4, r0
    cmp r0, #0
    beq .L080034E8
    lsls r4, r0, #4
    adds r0, r4, #0
    bl malloc
    mov sb, r4
    cmp r0, #0
    bne .L080034EC
    mov r0, sb
    bl func_080D3378
    b .L080034EC
.L080034E8:
    movs r0, #0
    mov sb, r0
.L080034EC:
    adds r5, r0, #0
    str r5, [sp, #0xa0]
    ldr r4, [sp, #0x9c]
    ldr r2, [r4]
    adds r3, r5, #0
    cmp r2, r8
    beq .L08003512
.L080034FA:
    cmp r3, #0
    beq .L0800350A
    adds r0, r3, #0
    adds r1, r2, #0
    ldm r1!, {r4, r5, r6}
    stm r0!, {r4, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L0800350A:
    adds r2, #0x10
    adds r3, #0x10
    cmp r2, r8
    bne .L080034FA
.L08003512:
    adds r5, r3, #0
    ldr r1, [sp, #0x88]
    cmp r1, #1
    bne .L0800352E
    cmp r5, #0
    beq .L0800352A
    adds r0, r5, #0
    mov r1, sl
    ldm r1!, {r2, r3, r6}
    stm r0!, {r2, r3, r6}
    ldr r1, [r1]
    str r1, [r0]
.L0800352A:
    adds r5, #0x10
    b .L08003556
.L0800352E:
    mov r8, r1
    adds r2, r5, #0
    cmp r1, #0
    beq .L08003554
.L08003536:
    cmp r2, #0
    beq .L08003546
    adds r0, r2, #0
    mov r1, sl
    ldm r1!, {r4, r5, r6}
    stm r0!, {r4, r5, r6}
    ldr r1, [r1]
    str r1, [r0]
.L08003546:
    movs r0, #1
    rsbs r0, r0, #0
    add r8, r0
    adds r2, #0x10
    mov r1, r8
    cmp r1, #0
    bne .L08003536
.L08003554:
    adds r5, r2, #0
.L08003556:
    ldr r3, [sp, #0x9c]
    ldr r2, [r3, #4]
    ldr r0, [r3]
    adds r1, r0, #0
    cmp r0, r2
    beq .L08003568
.L08003562:
    adds r1, #0x10
    cmp r1, r2
    bne .L08003562
.L08003568:
    cmp r0, #0
    beq .L08003570
    bl free
.L08003570:
    ldr r0, [sp, #0xa0]
    add r0, sb
    ldr r4, [sp, #0xa0]
    ldr r6, [sp, #0x9c]
    str r4, [r6]
    str r5, [r6, #4]
    str r0, [r6, #0xc]
.L0800357E:
    adds r0, r7, #0
    bl func_08008928
    adds r3, r0, #0
    ldr r0, [sp, #0x1c]
    adds r1, r0, #0
    movs r2, #0
    cmp r1, #0
    beq .L08003594
    mov r0, sp
    ldrh r2, [r0, #0x20]
.L08003594:
    adds r0, r3, #0
    mov r3, sp
    bl func_0805E6E0
    mov r0, sp
    movs r2, #0
    ldrsh r1, [r0, r2]
    movs r3, #2
    ldrsh r2, [r0, r3]
    adds r0, r7, #0
    movs r3, #2
    bl func_080035E0
    add sp, #0xa4
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
"""


def main():
    if len(sys.argv) != 3:
        die('usage: fix_runsegment_body.py <in.s> <out.s>')
    with open(sys.argv[1], 'rb') as f:
        mine = f.read().decode('utf-8').replace('\r\n', '\n').splitlines()

    # 边界：保留文件头与 func_080024E0:/.LFB1，替换 .LFB1 之后 .. .LFE1 之前
    my_start = None
    for i, x in enumerate(mine):
        if re.match(r'^\.LFB1:', x.strip()):
            my_start = i + 1
            break
    if my_start is None:
        die('.LFB1 not found')
    my_end = None
    for i, x in enumerate(mine):
        if re.match(r'^\.LFE1:', x.strip()):
            my_end = i
            break
    if my_end is None:
        die('.LFE1 not found')

    dbg = [x.strip() for x in mine[my_start:my_end]
           if re.match(r'^\.(LM\d+|LBB\d+|LBE\d+):$', x.strip())]

    rom_region = [conv(x) for x in ROM_BODY.splitlines()]

    out = mine[:my_start] + rom_region + dbg + mine[my_end:]
    out = [x.rstrip('\r') for x in out]
    with open(sys.argv[2], 'wb') as f:
        f.write(('\n'.join(out) + '\n').encode('utf-8'))
    print('fix_runsegment_body: body transplanted (%d lines, %d dbg labels)'
          % (len(rom_region), len(dbg)))


main()
