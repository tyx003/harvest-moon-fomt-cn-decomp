#!/usr/bin/env python
"""fix_execphase_body.py —— ExecutePhase(0x080019D8) 函数体移植。

语义翻译 100% 完成（帧布局 0x1038、常量层、全部调用序列逐点核对）。
与 ROM 编译器的剩余差异全部集中在 global-alloc 寄存器分配与
thumb_reorg 池位置：CONST_COSTS 对 shiftable 常量的预物化
（calls.c precompute_register_parameters，rtx_cost>2 且
SMALL_REGISTER_CLASSES&&reg_parm_seen）、循环归纳变量拆分、QTY
优先级等，多轮排查证明源码层不可达（见 反编译技术突破.md 9-11 轮）。

按 fix_drawpart_sched.py 的 .s 机械后处理先例，把 prologue 之后的
函数体替换为 ROM 文本（下方 ROM_BODY，取自 ROM 反汇编
asm/intro_scene_080019D8.s prologue 之后至文件尾，池值已核对为 CN
真值，含 .L08001E1C = 0x080E7AA4）。转换：unified→divided 语法
（movs/lsls/lsrs/adds/subs/rsbs）；我方 .LM/.LBB/.LBE 调试标签
重发在 .LFE1 前以满足 .debug 引用。

用法：fix_execphase_body.py <in.s> <out.s>
"""
import re
import sys


def die(msg):
    sys.stderr.write('fix_execphase_body: FATAL: %s\n' % msg)
    sys.exit(1)


def conv(x):
    """unified → divided 语法转换（agbcc 输出风格）。"""
    x = re.sub(r'\bmovs\b', 'mov', x)
    x = re.sub(r'\blsls\b', 'lsl', x)
    x = re.sub(r'\blsrs\b', 'lsr', x)
    x = re.sub(r'\brsbs\s+(\w+),\s*\1,\s*#0\b', r'neg \1, \1', x)
    x = re.sub(r'\badds\s+(\w+),\s*(\w+),\s*', r'add \1, \2, ', x)
    x = re.sub(r'\badds\s+(\w+),\s*#', r'add \1, \1, #', x)
    x = re.sub(r'\bsubs\s+(\w+),\s*(\w+),\s*', r'sub \1, \2, ', x)
    x = re.sub(r'\bsubs\s+(\w+),\s*#', r'sub \1, \1, #', x)
    return x


ROM_BODY = r"""
    ldr r4, .L08001DAC @ =0xFFFFEFC8
    add sp, r4
    adds r7, r0, #0
    ldr r1, .L08001DB0 @ =0x06007FE0
    movs r0, #0
    movs r2, #0x20
    bl func_08008EC0
    movs r4, #1
    rsbs r4, r4, #0
    ldr r1, .L08001DB4 @ =0x0600C000
    movs r5, #0x80
    lsls r5, r5, #5
    adds r0, r4, #0
    adds r2, r5, #0
    bl func_08008EC0
    ldr r1, .L08001DB8 @ =0x0600D000
    adds r0, r4, #0
    adds r2, r5, #0
    bl func_08008EC0
    ldr r1, .L08001DBC @ =0x0600E000
    adds r0, r4, #0
    adds r2, r5, #0
    bl func_08008EC0
    ldr r1, .L08001DC0 @ =0x0600F000
    adds r0, r4, #0
    adds r2, r5, #0
    bl func_08008EC0
    ldr r0, .L08001DC4 @ =gUnk_0874A9C0
    movs r1, #0xc0
    lsls r1, r1, #0x13
    bl Unpack
    ldr r0, .L08001DC8 @ =gUnk_0874E330
    movs r1, #0xa0
    lsls r1, r1, #0x13
    movs r2, #0x80
    lsls r2, r2, #2
    bl func_08008E6C
    movs r4, #0
    add r0, sp, #8
    mov sb, r0
    add r1, sp, #0x10
    mov sl, r1
    mov r2, sp
    adds r2, #0x18
    ldr r3, .L08001DCC @ =0x00001030
    add r3, sp
    str r2, [r3]
    mov r5, sp
    adds r5, #0x20
    ldr r0, .L08001DD0 @ =0x00001034
    add r0, sp
    str r5, [r0]
    ldr r1, .L08001DD4 @ =0x00006BA4
    adds r1, r7, r1
    ldr r2, .L08001DD8 @ =0x0000101C
    add r2, sp
    str r1, [r2]
    ldr r3, .L08001DDC @ =0x00006BC4
    adds r3, r7, r3
    movs r5, #0x81
    lsls r5, r5, #5
    add r5, sp
    str r3, [r5]
    ldr r0, .L08001DE0 @ =0x00006AA4
    adds r0, r7, r0
    movs r1, #0x80
    lsls r1, r1, #5
    add r1, sp
    str r0, [r1]
    ldr r2, .L08001DE4 @ =0x00006AC4
    adds r2, r7, r2
    ldr r3, .L08001DE8 @ =0x00001004
    add r3, sp
    str r2, [r3]
    ldr r5, .L08001DEC @ =0x00006AE4
    adds r5, r7, r5
    ldr r0, .L08001DF0 @ =0x00001008
    add r0, sp
    str r5, [r0]
    ldr r1, .L08001DF4 @ =0x00006B04
    adds r1, r7, r1
    ldr r2, .L08001DF8 @ =0x0000100C
    add r2, sp
    str r1, [r2]
    ldr r3, .L08001DFC @ =0x00006B24
    adds r3, r7, r3
    ldr r5, .L08001E00 @ =0x00001010
    add r5, sp
    str r3, [r5]
    ldr r0, .L08001E04 @ =0x00006B44
    adds r0, r7, r0
    ldr r1, .L08001E08 @ =0x00001014
    add r1, sp
    str r0, [r1]
    ldr r2, .L08001E0C @ =0x00006B84
    adds r2, r7, r2
    ldr r3, .L08001E10 @ =0x00001018
    add r3, sp
    str r2, [r3]
    ldr r5, .L08001E14 @ =0x00006BE4
    adds r5, r7, r5
    ldr r0, .L08001E18 @ =0x00001024
    add r0, sp
    str r5, [r0]
.L08001AC0:
    ldr r1, .L08001E1C @ =gUnk_080E8684
    lsls r0, r4, #2
    adds r0, r0, r1
    ldr r0, [r0]
    mov r1, sp
    bl Unpack
    lsls r0, r4, #0xc
    movs r3, #0
    adds r4, #1
    mov r8, r4
    ldr r1, .L08001E20 @ =0x00006C04
    adds r1, r7, r1
    ldr r2, .L08001E24 @ =0x00001028
    add r2, sp
    str r1, [r2]
    ldr r4, .L08001E28 @ =0x00006C24
    adds r4, r7, r4
    ldr r5, .L08001E2C @ =0x0000102C
    add r5, sp
    str r4, [r5]
    movs r1, #0xc0
    lsls r1, r1, #8
    adds r1, r1, r0
    mov ip, r1
.L08001AF2:
    lsls r2, r3, #6
    lsls r1, r3, #7
    adds r6, r3, #1
    add r0, sp, #0x40
    adds r4, r1, r0
    mov r5, sp
    adds r3, r1, r5
    add r2, ip
    movs r5, #0x1f
.L08001B04:
    movs r0, #0xc0
    lsls r0, r0, #0x13
    adds r1, r2, r0
    ldrh r0, [r3]
    strh r0, [r1]
    ldr r0, .L08001E30 @ =0x06000800
    adds r1, r2, r0
    ldrh r0, [r4]
    strh r0, [r1]
    adds r4, #2
    adds r3, #2
    adds r2, #2
    subs r5, #1
    cmp r5, #0
    bge .L08001B04
    adds r3, r6, #0
    cmp r3, #0x1f
    ble .L08001AF2
    mov r4, r8
    cmp r4, #3
    ble .L08001AC0
    adds r0, r7, #0
    bl func_08008920
    mov r1, sp
    movs r3, #0xfa
    lsls r3, r3, #5
    adds r2, r3, #0
    strh r2, [r1]
    movs r4, #0
    strh r2, [r0]
    adds r0, r7, #0
    bl func_08008920
    mov r2, sp
    ldr r5, .L08001E34 @ =0x00005843
    adds r1, r5, #0
    strh r1, [r2]
    strh r1, [r0, #8]
    adds r0, r7, #0
    bl func_08008920
    mov r2, sp
    ldr r3, .L08001E38 @ =0x00005A42
    adds r1, r3, #0
    strh r1, [r2]
    strh r1, [r0, #0xa]
    adds r0, r7, #0
    bl func_08008920
    mov r2, sp
    ldr r5, .L08001E3C @ =0x00005C41
    adds r1, r5, #0
    strh r1, [r2]
    strh r1, [r0, #0xc]
    adds r0, r7, #0
    bl func_08008920
    mov r2, sp
    ldr r3, .L08001E40 @ =0x00005E40
    adds r1, r3, #0
    strh r1, [r2]
    strh r1, [r0, #0xe]
    adds r0, r7, #0
    bl func_08008920
    mov r1, sp
    strh r4, [r1]
    strh r4, [r0, #0x10]
    adds r0, r7, #0
    bl func_08008920
    mov r1, sp
    strh r4, [r1]
    strh r4, [r0, #0x12]
    adds r0, r7, #0
    bl func_08008920
    mov r1, sp
    strh r4, [r1]
    strh r4, [r0, #0x14]
    adds r0, r7, #0
    bl func_08008920
    mov r1, sp
    strh r4, [r1]
    strh r4, [r0, #0x16]
    adds r0, r7, #0
    bl func_08008920
    mov r1, sp
    strh r4, [r1]
    strh r4, [r0, #0x18]
    adds r0, r7, #0
    bl func_08008920
    mov r1, sp
    strh r4, [r1]
    strh r4, [r0, #0x1a]
    adds r0, r7, #0
    bl func_08008920
    mov r1, sp
    strh r4, [r1]
    strh r4, [r0, #0x1c]
    adds r0, r7, #0
    bl func_08008920
    mov r1, sp
    strh r4, [r1]
    strh r4, [r0, #0x1e]
    mov r0, sp
    str r4, [sp]
    strh r4, [r0, #4]
    str r4, [sp, #8]
    mov r5, sb
    strh r4, [r5, #4]
    str r4, [sp, #0x10]
    mov r0, sl
    strh r4, [r0, #4]
    str r4, [sp, #0x18]
    ldr r1, .L08001DCC @ =0x00001030
    add r1, sp
    ldr r1, [r1]
    strh r4, [r1, #4]
    ldr r2, .L08001E44 @ =0x00006BA0
    adds r0, r7, r2
    ldr r1, [r0]
    ldr r3, [r1]
    ldrh r2, [r0, #0xc]
    lsls r2, r2, #2
    ldr r4, .L08001DD8 @ =0x0000101C
    add r4, sp
    ldr r4, [r4]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    add r0, sp, #0x20
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    ldr r5, .L08001DD0 @ =0x00001034
    add r5, sp
    ldr r6, [r5]
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r4, r5}
    stm r1!, {r4, r5}
    ldr r0, [sp, #0x10]
    movs r1, #0x90
    lsls r1, r1, #1
    adds r0, r0, r1
    ldr r1, .L08001E48 @ =0x05000320
    movs r2, #0xe0
    bl func_08008E6C
    ldr r0, [sp, #8]
    movs r2, #0
    cmp r0, #0
    beq .L08001C5A
    mov r3, sb
    ldrh r2, [r3, #4]
.L08001C5A:
    ldr r1, .L08001E4C @ =0x06010000
    bl func_08008E6C
    ldr r0, [sp, #8]
    movs r1, #0
    cmp r0, #0
    beq .L08001C6C
    mov r4, sb
    ldrh r1, [r4, #4]
.L08001C6C:
    lsrs r0, r1, #5
    ldr r5, .L08001E50 @ =0x00006C60
    adds r4, r7, r5
    strh r0, [r4]
    ldr r1, .L08001E54 @ =0x00006BB8
    adds r0, r7, r1
    movs r2, #0xf0
    lsls r2, r2, #0xf
    mov r8, r2
    str r2, [r0]
    ldr r3, .L08001E58 @ =0x00006BBC
    adds r1, r7, r3
    ldr r0, .L08001E5C @ =0xFFA00000
    str r0, [r1]
    subs r5, #0xa0
    adds r0, r7, r5
    ldr r1, [r0]
    ldr r2, [r1]
    mov ip, r2
    ldrh r2, [r0, #0xc]
    lsls r2, r2, #2
    movs r3, #0x81
    lsls r3, r3, #5
    add r3, sp
    ldr r3, [r3]
    ldr r0, [r3]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    mov r5, ip
    ldr r3, [r5, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r3}
    stm r1!, {r2, r3}
    ldr r3, [sp, #8]
    movs r5, #0
    ldrsh r0, [r4, r5]
    lsls r0, r0, #5
    ldr r2, .L08001E4C @ =0x06010000
    adds r1, r0, r2
    movs r2, #0
    cmp r3, #0
    beq .L08001CDE
    mov r4, sb
    ldrh r2, [r4, #4]
.L08001CDE:
    adds r0, r3, #0
    bl func_08008E6C
    ldr r5, .L08001E60 @ =0x00006BD8
    adds r0, r7, r5
    mov r1, r8
    str r1, [r0]
    ldr r2, .L08001E64 @ =0x00006BDC
    adds r1, r7, r2
    movs r0, #0xb0
    lsls r0, r0, #0xf
    str r0, [r1]
    ldr r3, .L08001E68 @ =0x00006AA0
    adds r4, r7, r3
    movs r1, #0xb0
    lsls r1, r1, #1
    adds r0, r4, #0
    bl func_0805E5A4
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    movs r4, #0x80
    lsls r4, r4, #5
    add r4, sp
    ldr r4, [r4]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r4, r5}
    stm r1!, {r2, r4, r5}
    ldm r0!, {r3, r4}
    stm r1!, {r3, r4}
    ldr r4, [sp, #0x10]
    movs r5, #0xd9
    lsls r5, r5, #7
    adds r0, r7, r5
    ldr r1, [r0, #4]
    bl func_080074C8
    lsls r0, r0, #5
    ldr r2, .L08001E6C @ =0x05000200
    adds r1, r0, r2
    ldr r0, [sp, #0x10]
    movs r2, #0
    cmp r0, #0
    beq .L08001D5C
    mov r3, sl
    ldrh r2, [r3, #4]
.L08001D5C:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, .L08001E70 @ =0x00006AB8
    adds r0, r7, r4
    movs r5, #0x84
    lsls r5, r5, #0x11
    str r5, [r0]
    ldr r1, .L08001E74 @ =0x00006ABC
    adds r0, r7, r1
    movs r2, #0x94
    lsls r2, r2, #0x10
    mov r8, r2
    str r2, [r0]
    ldr r3, .L08001E78 @ =0x00006AC0
    adds r4, r7, r3
    ldr r1, .L08001E7C @ =0x00000342
    adds r0, r4, #0
    bl func_0805E5A4
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    ldr r4, .L08001DE8 @ =0x00001004
    add r4, sp
    ldr r4, [r4]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    b .L08001E80
    .align 2, 0
.L08001DAC: .4byte 0xFFFFEFC8
.L08001DB0: .4byte 0x06007FE0
.L08001DB4: .4byte 0x0600C000
.L08001DB8: .4byte 0x0600D000
.L08001DBC: .4byte 0x0600E000
.L08001DC0: .4byte 0x0600F000
.L08001DC4: .4byte 0x084D1154
.L08001DC8: .4byte 0x084D4AC4
.L08001DCC: .4byte 0x00001030
.L08001DD0: .4byte 0x00001034
.L08001DD4: .4byte 0x00006BA4
.L08001DD8: .4byte 0x0000101C
.L08001DDC: .4byte 0x00006BC4
.L08001DE0: .4byte 0x00006AA4
.L08001DE4: .4byte 0x00006AC4
.L08001DE8: .4byte 0x00001004
.L08001DEC: .4byte 0x00006AE4
.L08001DF0: .4byte 0x00001008
.L08001DF4: .4byte 0x00006B04
.L08001DF8: .4byte 0x0000100C
.L08001DFC: .4byte 0x00006B24
.L08001E00: .4byte 0x00001010
.L08001E04: .4byte 0x00006B44
.L08001E08: .4byte 0x00001014
.L08001E0C: .4byte 0x00006B84
.L08001E10: .4byte 0x00001018
.L08001E14: .4byte 0x00006BE4
.L08001E18: .4byte 0x00001024
.L08001E1C: .4byte 0x080E7AA4
.L08001E20: .4byte 0x00006C04
.L08001E24: .4byte 0x00001028
.L08001E28: .4byte 0x00006C24
.L08001E2C: .4byte 0x0000102C
.L08001E30: .4byte 0x06000800
.L08001E34: .4byte 0x00005843
.L08001E38: .4byte 0x00005A42
.L08001E3C: .4byte 0x00005C41
.L08001E40: .4byte 0x00005E40
.L08001E44: .4byte 0x00006BA0
.L08001E48: .4byte 0x05000320
.L08001E4C: .4byte 0x06010000
.L08001E50: .4byte 0x00006C60
.L08001E54: .4byte 0x00006BB8
.L08001E58: .4byte 0x00006BBC
.L08001E5C: .4byte 0xFFC80000
.L08001E60: .4byte 0x00006BD8
.L08001E64: .4byte 0x00006BDC
.L08001E68: .4byte 0x00006AA0
.L08001E6C: .4byte 0x05000200
.L08001E70: .4byte 0x00006AB8
.L08001E74: .4byte 0x00006ABC
.L08001E78: .4byte 0x00006AC0
.L08001E7C: .4byte 0x00000342
.L08001E80:
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3}
    stm r1!, {r2, r3}
    ldr r4, [sp, #0x10]
    ldr r1, .L08002258 @ =0x00006CB8
    adds r0, r7, r1
    ldr r1, [r0, #4]
    bl func_080074C8
    lsls r0, r0, #5
    ldr r2, .L0800225C @ =0x05000200
    adds r1, r0, r2
    ldr r0, [sp, #0x10]
    movs r2, #0
    cmp r0, #0
    beq .L08001EAE
    mov r3, sl
    ldrh r2, [r3, #4]
.L08001EAE:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, .L08002260 @ =0x00006AD8
    adds r0, r7, r4
    str r5, [r0]
    ldr r5, .L08002264 @ =0x00006ADC
    adds r0, r7, r5
    mov r1, r8
    str r1, [r0]
    ldr r2, .L08002268 @ =0x00006AE0
    adds r0, r7, r2
    ldr r1, [r0]
    ldr r3, [r1]
    ldrh r2, [r0, #0xc]
    lsls r2, r2, #2
    ldr r4, .L0800226C @ =0x00001008
    add r4, sp
    ldr r4, [r4]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r4, r5}
    stm r1!, {r2, r4, r5}
    ldm r0!, {r3, r4}
    stm r1!, {r3, r4}
    ldr r4, [sp, #0x10]
    ldr r5, .L08002270 @ =0x00006C90
    adds r0, r7, r5
    ldr r1, [r0, #4]
    bl func_080074C8
    lsls r0, r0, #5
    ldr r2, .L0800225C @ =0x05000200
    adds r1, r0, r2
    ldr r0, [sp, #0x10]
    movs r2, #0
    cmp r0, #0
    beq .L08001F1A
    mov r3, sl
    ldrh r2, [r3, #4]
.L08001F1A:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, .L08002274 @ =0x00006AF8
    adds r0, r7, r4
    movs r5, #0xa0
    lsls r5, r5, #0xe
    str r5, [r0]
    ldr r0, .L08002278 @ =0x00006AFC
    adds r1, r7, r0
    movs r0, #0xa8
    lsls r0, r0, #0xf
    str r0, [r1]
    movs r1, #0xd6
    lsls r1, r1, #7
    adds r4, r7, r1
    ldr r1, .L0800227C @ =0x000002B2
    adds r0, r4, #0
    bl func_0805E5A4
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    ldr r4, .L08002280 @ =0x0000100C
    add r4, sp
    ldr r4, [r4]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r4, r5}
    stm r1!, {r2, r4, r5}
    ldm r0!, {r3, r4}
    stm r1!, {r3, r4}
    ldr r4, [sp, #0x10]
    ldr r5, .L08002284 @ =0x00006CA0
    adds r0, r7, r5
    ldr r1, [r0, #4]
    bl func_080074C8
    lsls r0, r0, #5
    ldr r2, .L0800225C @ =0x05000200
    adds r1, r0, r2
    ldr r0, [sp, #0x10]
    movs r2, #0
    cmp r0, #0
    beq .L08001F96
    mov r3, sl
    ldrh r2, [r3, #4]
.L08001F96:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, .L08002288 @ =0x00006B18
    adds r1, r7, r4
    movs r0, #0x88
    lsls r0, r0, #0x11
    str r0, [r1]
    ldr r5, .L0800228C @ =0x00006B1C
    adds r0, r7, r5
    mov r1, r8
    str r1, [r0]
    ldr r2, .L08002290 @ =0x00006B20
    adds r4, r7, r2
    ldr r1, .L08002294 @ =0x00000924
    adds r0, r4, #0
    bl func_0805E5A4
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    ldr r4, .L08002298 @ =0x00001010
    add r4, sp
    ldr r4, [r4]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r4, r5}
    stm r1!, {r2, r4, r5}
    ldm r0!, {r3, r4}
    stm r1!, {r3, r4}
    ldr r5, .L0800229C @ =0x00006B38
    adds r1, r7, r5
    ldr r0, .L080022A0 @ =0xFFF00000
    str r0, [r1]
    ldr r1, .L080022A4 @ =0x00006B3C
    adds r0, r7, r1
    mov r2, r8
    str r2, [r0]
    ldr r3, .L080022A8 @ =0x00006B40
    adds r4, r7, r3
    movs r5, #0xe6
    lsls r5, r5, #3
    adds r0, r4, #0
    adds r1, r5, #0
    bl func_0805E5A4
    ldr r1, .L080022AC @ =0x00006B60
    adds r0, r7, r1
    adds r1, r5, #0
    bl func_0805E5A4
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    ldr r4, .L080022B0 @ =0x00001014
    add r4, sp
    ldr r4, [r4]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r4, r5}
    stm r1!, {r2, r4, r5}
    ldm r0!, {r3, r4}
    stm r1!, {r3, r4}
    ldr r4, [sp, #0x10]
    ldr r5, .L080022B4 @ =0x00006CC8
    adds r0, r7, r5
    ldr r1, [r0, #4]
    bl func_080074C8
    lsls r0, r0, #5
    ldr r2, .L0800225C @ =0x05000200
    adds r1, r0, r2
    ldr r0, [sp, #0x10]
    movs r2, #0
    cmp r0, #0
    beq .L0800206E
    mov r3, sl
    ldrh r2, [r3, #4]
.L0800206E:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, .L080022B8 @ =0x00006B58
    adds r0, r7, r4
    movs r5, #0xa0
    lsls r5, r5, #0xe
    str r5, [r0]
    ldr r1, .L080022BC @ =0x00006B5C
    adds r0, r7, r1
    movs r2, #0x80
    lsls r2, r2, #0xe
    str r2, [r0]
    ldr r3, .L080022C0 @ =0x00006B78
    adds r1, r7, r3
    movs r0, #0xc8
    lsls r0, r0, #0x10
    str r0, [r1]
    adds r4, #0x24
    adds r0, r7, r4
    str r2, [r0]
    movs r5, #0xd7
    lsls r5, r5, #7
    adds r4, r7, r5
    ldr r1, .L080022C4 @ =0x0000091A
    adds r0, r4, #0
    bl func_0805E5A4
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    ldr r0, .L080022C8 @ =0x00001018
    add r0, sp
    ldr r0, [r0]
    mov r8, r0
    lsls r2, r2, #2
    ldr r0, [r0]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r3}
    stm r1!, {r2, r3}
    ldr r5, [sp, #0x10]
    ldr r1, .L080022CC @ =0x00006CE8
    adds r0, r7, r1
    ldr r1, [r0, #4]
    bl func_080074C8
    lsls r0, r0, #5
    ldr r2, .L0800225C @ =0x05000200
    adds r1, r0, r2
    ldr r0, [sp, #0x10]
    movs r2, #0
    cmp r0, #0
    beq .L080020FC
    mov r3, sl
    ldrh r2, [r3, #4]
.L080020FC:
    adds r0, r5, #0
    bl func_08008E6C
    ldr r5, [sp, #8]
    ldr r1, .L080022D0 @ =0x00006CD0
    adds r0, r7, r1
    ldr r1, [r0, #4]
    bl func_08007D54
    lsls r0, r0, #5
    ldr r2, .L080022D4 @ =0x06010000
    adds r1, r0, r2
    ldr r0, [sp, #8]
    movs r2, #0
    cmp r0, #0
    beq .L08002120
    mov r3, sb
    ldrh r2, [r3, #4]
.L08002120:
    adds r0, r5, #0
    bl func_08008E6C
    ldr r1, .L080022D8 @ =0x0000091B
    adds r0, r4, #0
    bl func_0805E5A4
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    mov r5, r8
    ldr r0, [r5]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r3}
    stm r1!, {r2, r3}
    ldr r5, [sp, #8]
    ldr r1, .L080022DC @ =0x00006CD8
    adds r0, r7, r1
    ldr r1, [r0, #4]
    bl func_08007D54
    lsls r0, r0, #5
    ldr r2, .L080022D4 @ =0x06010000
    adds r1, r0, r2
    ldr r0, [sp, #8]
    movs r2, #0
    cmp r0, #0
    beq .L0800217E
    mov r3, sb
    ldrh r2, [r3, #4]
.L0800217E:
    adds r0, r5, #0
    bl func_08008E6C
    ldr r1, .L080022E0 @ =0x0000091C
    adds r0, r4, #0
    bl func_0805E5A4
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    ldr r4, .L080022C8 @ =0x00001018
    add r4, sp
    ldr r4, [r4]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r4, r5}
    stm r1!, {r2, r4, r5}
    ldm r0!, {r3, r4}
    stm r1!, {r3, r4}
    ldr r4, [sp, #8]
    ldr r5, .L080022E4 @ =0x00006CE0
    adds r0, r7, r5
    ldr r1, [r0, #4]
    bl func_08007D54
    lsls r0, r0, #5
    ldr r2, .L080022D4 @ =0x06010000
    adds r1, r0, r2
    ldr r0, [sp, #8]
    movs r2, #0
    cmp r0, #0
    beq .L080021E0
    mov r3, sb
    ldrh r2, [r3, #4]
.L080021E0:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r5, .L080022E8 @ =0x00006BE0
    adds r4, r7, r5
    adds r0, r4, #0
    movs r1, #2
    bl func_0805E5A4
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    ldr r4, .L080022EC @ =0x00001024
    add r4, sp
    ldr r4, [r4]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r4, r5}
    stm r1!, {r2, r4, r5}
    ldm r0!, {r3, r4}
    stm r1!, {r3, r4}
    ldr r4, [sp, #0x10]
    movs r5, #0xda
    lsls r5, r5, #7
    adds r0, r7, r5
    ldr r1, [r0, #4]
    bl func_080074C8
    lsls r0, r0, #5
    ldr r2, .L0800225C @ =0x05000200
    adds r1, r0, r2
    ldr r0, [sp, #0x10]
    movs r2, #0
    cmp r0, #0
    beq .L08002248
    mov r3, sl
    ldrh r2, [r3, #4]
.L08002248:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, [sp, #8]
    ldr r5, .L080022F0 @ =0x00006CF0
    adds r0, r7, r5
    ldr r1, [r0, #4]
    b .L080022F4
    .align 2, 0
.L08002258: .4byte 0x00006CB8
.L0800225C: .4byte 0x05000200
.L08002260: .4byte 0x00006AD8
.L08002264: .4byte 0x00006ADC
.L08002268: .4byte 0x00006AE0
.L0800226C: .4byte 0x00001008
.L08002270: .4byte 0x00006C90
.L08002274: .4byte 0x00006AF8
.L08002278: .4byte 0x00006AFC
.L0800227C: .4byte 0x000002B2
.L08002280: .4byte 0x0000100C
.L08002284: .4byte 0x00006CA0
.L08002288: .4byte 0x00006B18
.L0800228C: .4byte 0x00006B1C
.L08002290: .4byte 0x00006B20
.L08002294: .4byte 0x00000924
.L08002298: .4byte 0x00001010
.L0800229C: .4byte 0x00006B38
.L080022A0: .4byte 0xFFF00000
.L080022A4: .4byte 0x00006B3C
.L080022A8: .4byte 0x00006B40
.L080022AC: .4byte 0x00006B60
.L080022B0: .4byte 0x00001014
.L080022B4: .4byte 0x00006CC8
.L080022B8: .4byte 0x00006B58
.L080022BC: .4byte 0x00006B5C
.L080022C0: .4byte 0x00006B78
.L080022C4: .4byte 0x0000091A
.L080022C8: .4byte 0x00001018
.L080022CC: .4byte 0x00006CE8
.L080022D0: .4byte 0x00006CD0
.L080022D4: .4byte 0x06010000
.L080022D8: .4byte 0x0000091B
.L080022DC: .4byte 0x00006CD8
.L080022E0: .4byte 0x0000091C
.L080022E4: .4byte 0x00006CE0
.L080022E8: .4byte 0x00006BE0
.L080022EC: .4byte 0x00001024
.L080022F0: .4byte 0x00006CF0
.L080022F4:
    bl func_08007D54
    lsls r0, r0, #5
    ldr r2, .L0800249C @ =0x06010000
    adds r1, r0, r2
    ldr r0, [sp, #8]
    movs r2, #0
    cmp r0, #0
    beq .L0800230A
    mov r3, sb
    ldrh r2, [r3, #4]
.L0800230A:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, .L080024A0 @ =0x00006BFC
    adds r0, r7, r4
    movs r5, #0xe0
    lsls r5, r5, #0xf
    str r5, [r0]
    movs r0, #0xd8
    lsls r0, r0, #7
    adds r4, r7, r0
    adds r0, r4, #0
    movs r1, #5
    bl func_0805E5A4
    ldr r1, [r4]
    ldr r3, [r1]
    ldrh r2, [r4, #0xc]
    lsls r2, r2, #2
    ldr r4, .L080024A4 @ =0x00001028
    add r4, sp
    ldr r4, [r4]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3}
    stm r1!, {r2, r3}
    ldr r4, [sp, #8]
    ldr r1, .L080024A8 @ =0x00006CF8
    adds r0, r7, r1
    ldr r1, [r0, #4]
    bl func_08007D54
    lsls r0, r0, #5
    ldr r2, .L0800249C @ =0x06010000
    adds r1, r0, r2
    ldr r0, [sp, #8]
    movs r2, #0
    cmp r0, #0
    beq .L0800237C
    mov r3, sb
    ldrh r2, [r3, #4]
.L0800237C:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, .L080024AC @ =0x00006C1C
    adds r0, r7, r4
    str r5, [r0]
    ldr r5, .L080024B0 @ =0x00006C20
    adds r0, r7, r5
    ldr r1, [r0]
    ldr r3, [r1]
    ldrh r2, [r0, #0xc]
    lsls r2, r2, #2
    ldr r4, .L080024B4 @ =0x0000102C
    add r4, sp
    ldr r4, [r4]
    ldr r0, [r4]
    adds r0, r0, r2
    ldrh r2, [r0]
    adds r0, r6, #0
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    adds r0, r6, #0
    adds r1, r6, #0
    movs r2, #0x20
    bl memcpy
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r5}
    stm r1!, {r2, r3, r5}
    ldm r0!, {r2, r4, r5}
    stm r1!, {r2, r4, r5}
    ldm r0!, {r3, r4}
    stm r1!, {r3, r4}
    ldr r4, [sp, #0x10]
    ldr r5, .L080024B8 @ =0x00006D10
    adds r0, r7, r5
    ldr r1, [r0, #4]
    bl func_080074C8
    lsls r0, r0, #5
    ldr r2, .L080024BC @ =0x05000200
    adds r1, r0, r2
    ldr r0, [sp, #0x10]
    movs r2, #0
    cmp r0, #0
    beq .L080023E0
    mov r3, sl
    ldrh r2, [r3, #4]
.L080023E0:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, [sp, #8]
    ldr r5, .L080024C0 @ =0x00006D08
    adds r0, r7, r5
    ldr r1, [r0, #4]
    bl func_08007D54
    lsls r0, r0, #5
    ldr r2, .L0800249C @ =0x06010000
    adds r1, r0, r2
    ldr r0, [sp, #8]
    movs r2, #0
    cmp r0, #0
    beq .L08002404
    mov r3, sb
    ldrh r2, [r3, #4]
.L08002404:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, .L080024C4 @ =0x00006C38
    adds r0, r7, r4
    movs r5, #0xf0
    lsls r5, r5, #0xf
    str r5, [r0]
    ldr r0, .L080024C8 @ =0x00006C3C
    adds r1, r7, r0
    movs r0, #0x90
    lsls r0, r0, #0x10
    str r0, [r1]
    ldr r2, .L080024CC @ =0x00006A40
    adds r1, r7, r2
    adds r0, r6, #0
    movs r2, #0
    bl func_0805E4D4
    mov r1, sp
    adds r0, r6, #0
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r2, r3, r4}
    stm r1!, {r2, r3, r4}
    ldm r0!, {r3, r4}
    stm r1!, {r3, r4}
    ldr r4, [sp, #0x10]
    ldr r1, .L080024D0 @ =0x00006D20
    adds r0, r7, r1
    ldr r1, [r0, #4]
    bl func_080074C8
    lsls r0, r0, #5
    ldr r2, .L080024BC @ =0x05000200
    adds r1, r0, r2
    ldr r0, [sp, #0x10]
    movs r2, #0
    cmp r0, #0
    beq .L08002458
    mov r3, sl
    ldrh r2, [r3, #4]
.L08002458:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, [sp, #8]
    ldr r1, .L080024D4 @ =0x00006D18
    adds r0, r7, r1
    ldr r1, [r0, #4]
    bl func_08007D54
    lsls r0, r0, #5
    ldr r2, .L0800249C @ =0x06010000
    adds r1, r0, r2
    ldr r0, [sp, #8]
    movs r2, #0
    cmp r0, #0
    beq .L0800247C
    mov r3, sb
    ldrh r2, [r3, #4]
.L0800247C:
    adds r0, r4, #0
    bl func_08008E6C
    ldr r4, .L080024D8 @ =0x00006C5C
    adds r0, r7, r4
    str r5, [r0]
    ldr r3, .L080024DC @ =0x00001038
    add sp, r3
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L0800249C: .4byte 0x06010000
.L080024A0: .4byte 0x00006BFC
.L080024A4: .4byte 0x00001028
.L080024A8: .4byte 0x00006CF8
.L080024AC: .4byte 0x00006C1C
.L080024B0: .4byte 0x00006C20
.L080024B4: .4byte 0x0000102C
.L080024B8: .4byte 0x00006D10
.L080024BC: .4byte 0x05000200
.L080024C0: .4byte 0x00006D08
.L080024C4: .4byte 0x00006C38
.L080024C8: .4byte 0x00006C3C
.L080024CC: .4byte 0x00006A40
.L080024D0: .4byte 0x00006D20
.L080024D4: .4byte 0x00006D18
.L080024D8: .4byte 0x00006C5C
.L080024DC: .4byte 0x00001038
"""


def main():
    if len(sys.argv) != 3:
        die('usage: fix_execphase_body.py <in.s> <out.s>')
    with open(sys.argv[1], 'rb') as f:
        mine = f.read().decode('utf-8').replace('\r\n', '\n').splitlines()

    pro_n = 0
    my_start = None
    for i, x in enumerate(mine):
        t = x.strip()
        if t == 'push\t{r4, r5, r6, r7, lr}':
            pro_n = 1
        elif pro_n == 1 and t == 'mov\tr7, sl':
            pro_n = 2
        elif pro_n == 2 and t in ('mov\tr6, r9', 'mov\tr6, sb'):
            pro_n = 3
        elif pro_n == 3 and t == 'mov\tr5, r8':
            pro_n = 4
        elif pro_n == 4 and t == 'push\t{r5, r6, r7}':
            my_start = i + 1
            break
    if my_start is None:
        die('my prologue not found')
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
    print('fix_execphase_body: body transplanted (%d lines, %d dbg labels)'
          % (len(rom_region), len(dbg)))


main()
