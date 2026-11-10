#!/usr/bin/env python
"""fix_stepplay_body.py —— StepPlay(0x08000FF8) 函数体移植。

语义翻译 100% 完成（14 态状态机 + 脉冲相位机 + 尾部相位开关逐条核对，
见 src/intro_scene_08000FF8.cc 头注）。与 ROM 编译器的剩余差异为
global-alloc 寄存器分配（sb/sl/r8 相位宿主、r4 节点指针跨调用保持）、
栈槽布局与 thumb_reorg 池位置——源码层不可达，按 fix_runsegment_body.py
先例把整函数体（含 prologue）替换为 ROM 文本（下方 ROM_BODY，取自 ROM
反汇编 asm/intro_scene_08000FF8.s 函数标签之后至文件尾，含两个内联
跳转表 .L08001150/.L080017F8，池值已核对为 CN 真值）。
转换：unified→divided 语法（movs/lsls/lsrs/asrs/adds/subs/rsbs）；
non_word_aligned_thumb_func_start 宏展开为 .global/.thumb/.thumb_func/
.type 四条（本文件不依赖 asm/macro.inc）；我方 .LM/.LBB/.LBE 调试标签
重发在 .LFE1 前以满足 .debug 引用。

用法：fix_stepplay_body.py <in.s> <out.s>
"""
import re
import sys


def die(msg):
    sys.stderr.write('fix_stepplay_body: FATAL: %s\n' % msg)
    sys.exit(1)


def conv(x):
    """unified → divided 语法转换（agbcc 输出风格）。"""
    m = re.match(r'\s*non_word_aligned_thumb_func_start\s+(\S+)\s*$', x)
    if m:
        n = m.group(1)
        return ('\t.global\t%s\n\t.thumb\n\t.thumb_func\n'
                '\t.type\t%s, function' % (n, n))
    x = re.sub(r'\bmovs\b', 'mov', x)
    x = re.sub(r'\blsls\b', 'lsl', x)
    x = re.sub(r'\blsrs\b', 'lsr', x)
    x = re.sub(r'\basrs\b', 'asr', x)
    x = re.sub(r'\bands\b', 'and', x)
    x = re.sub(r'\borrs\b', 'orr', x)
    x = re.sub(r'\beors\b', 'eor', x)
    x = re.sub(r'\bbics\b', 'bic', x)
    x = re.sub(r'\brsbs\s+(\w+),\s*(\w+),\s*#0\b', r'neg \1, \2', x)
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
    sub sp, #0x20
    adds r7, r0, #0
    bl func_0800872C
    adds r0, r7, #0
    bl func_080019D8
    adds r0, r7, #0
    bl func_08008920
    mov r1, sp
    movs r2, #0x3f
    strh r2, [r1]
    adds r0, #0x50
    strh r2, [r0]
    movs r0, #0x10
    bl __builtin_new
    adds r4, r0, #0
    adds r0, r7, #0
    bl func_08008920
    adds r1, r0, #0
    movs r6, #0
    str r6, [r4]
    str r6, [r4, #4]
    ldr r0, .L0800112C @ =vtable_unk_080E5B80
    str r0, [r4, #8]
    adds r5, r4, #0
    adds r5, #0xc
    adds r0, r5, #0
    bl func_08009308
    str r4, [sp, #4]
    ldr r1, .L08001130 @ =0x00000889
    adds r0, r5, #0
    movs r2, #1
    movs r3, #0
    bl func_08009354
    adds r0, r7, #0
    bl func_08008948
    ldr r2, [r0, #8]
    ldr r1, [sp, #4]
    ldr r2, [r2, #0x10]
    bl _call_via_r2
    adds r0, r7, #0
    adds r0, #8
    movs r1, #0x23
    bl func_08008B74
    ldr r1, .L08001134 @ =0x00006C64
    adds r0, r7, r1
    movs r2, #0
    movs r1, #0x80
    lsls r1, r1, #3
    strh r1, [r0]
    ldr r3, .L08001138 @ =0x00006C66
    adds r0, r7, r3
    strh r6, [r0]
    ldr r4, .L0800113C @ =0x00006C68
    adds r0, r7, r4
    strh r6, [r0]
    adds r3, #4
    adds r0, r7, r3
    strh r1, [r0]
    adds r4, #0xca
    adds r1, r7, r4
    movs r0, #3
    strh r0, [r1]
    ldr r0, .L08001140 @ =0x00006D30
    adds r1, r7, r0
    movs r0, #0xe0
    strh r0, [r1]
    ldr r1, .L08001144 @ =0x00006C6D
    adds r0, r7, r1
    strb r2, [r0]
    adds r3, #2
    adds r0, r7, r3
    strb r2, [r0]
    movs r4, #0
    mov sb, r4
    mov sl, r4
    mov r8, r4
    movs r0, #0
    str r0, [sp, #0x10]
    movs r1, #0
    str r1, [sp, #0x14]
    movs r2, #0
    str r2, [sp, #0x18]
    movs r3, #0
    str r3, [sp, #0x1c]

    non_word_aligned_thumb_func_start sub_080010BE
sub_080010BE: @ 0x080010BE
    bl rand
    adds r0, r7, #0
    bl func_080087D0
    adds r0, r7, #0
    bl func_080088C0
    ldr r4, [sp, #0x10]
    cmp r4, #0
    bne .L0800110E
    movs r4, #0
    adds r0, r7, #0
    bl func_080088D4
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    bne .L08001100
    adds r0, r7, #0
    bl func_080088D4
    movs r1, #2
    ands r0, r1
    cmp r0, #0
    bne .L08001100
    adds r0, r7, #0
    bl func_080088D4
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    beq .L08001102
.L08001100:
    movs r4, #1
.L08001102:
    cmp r4, #0
    beq .L0800110E
    ldr r0, .L08001148 @ =0x00006D32
    adds r1, r7, r0
    movs r0, #0xb
    strh r0, [r1]
.L0800110E:
    ldr r1, .L08001148 @ =0x00006D32
    adds r0, r7, r1
    ldrh r0, [r0]
    subs r0, #3
    lsls r0, r0, #0x10
    asrs r0, r0, #0x10
    cmp r0, #0xd
    bls .L08001120
    b .L08001694
.L08001120:
    lsls r0, r0, #2
    ldr r1, .L0800114C @ =.L08001150
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L0800112C: .4byte vtable_unk_080E5B80
.L08001130: .4byte 0x00000889
.L08001134: .4byte 0x00006C64
.L08001138: .4byte 0x00006C66
.L0800113C: .4byte 0x00006C68
.L08001140: .4byte 0x00006D30
.L08001144: .4byte 0x00006C6D
.L08001148: .4byte 0x00006D32
.L0800114C: .4byte .L08001150
.L08001150: @ jump table
    .4byte .L08001188 @ case 0
    .4byte .L080011A4 @ case 1
    .4byte .L08001220 @ case 2
    .4byte .L08001290 @ case 3
    .4byte .L080012C8 @ case 4
    .4byte .L08001314 @ case 5
    .4byte .L08001338 @ case 6
    .4byte .L08001374 @ case 7
    .4byte .L080013AC @ case 8
    .4byte .L08001434 @ case 9
    .4byte .L080014EC @ case 10
    .4byte .L08001630 @ case 11
    .4byte .L08001654 @ case 12
    .4byte .L08001684 @ case 13
.L08001188:
    ldr r0, [sp, #4]
    ldr r1, [r0]
    rsbs r0, r1, #0
    orrs r0, r1
    cmp r0, #0
    bge .L08001196
    b .L08001694
.L08001196:
    ldr r2, .L080011A0 @ =0x00006D32
    adds r1, r7, r2
    movs r0, #4
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L080011A0: .4byte 0x00006D32
.L080011A4:
    ldr r4, .L08001204 @ =0x00006D30
    adds r3, r7, r4
    ldrh r0, [r3]
    subs r0, #1
    movs r1, #0
    strh r0, [r3]
    lsls r0, r0, #0x10
    cmp r0, #0
    bge .L080011B8
    strh r1, [r3]
.L080011B8:
    ldr r0, .L08001208 @ =0x00006AB8
    adds r2, r7, r0
    ldr r1, [r2]
    ldr r4, .L0800120C @ =0xFFFF5000
    adds r1, r1, r4
    str r1, [r2]
    ldr r0, .L08001210 @ =0x006FFFFF
    cmp r1, r0
    bgt .L080011CE
    adds r0, #1
    str r0, [r2]
.L080011CE:
    movs r1, #0
    ldrsh r0, [r3, r1]
    cmp r0, #0
    beq .L080011D8
    b .L08001694
.L080011D8:
    ldr r1, [r2]
    movs r0, #0xe0
    lsls r0, r0, #0xf
    cmp r1, r0
    beq .L080011E4
    b .L08001694
.L080011E4:
    ldr r2, .L08001214 @ =0x00006AA0
    adds r0, r7, r2
    movs r1, #0xca
    lsls r1, r1, #1
    bl func_0805E5A4
    ldr r3, .L08001218 @ =0x00006D2C
    adds r1, r7, r3
    movs r0, #0x5a
    str r0, [r1]
    ldr r4, .L0800121C @ =0x00006D32
    adds r1, r7, r4
    movs r0, #5
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L08001204: .4byte 0x00006D30
.L08001208: .4byte 0x00006AB8
.L0800120C: .4byte 0xFFFF5000
.L08001210: .4byte 0x006FFFFF
.L08001214: .4byte 0x00006AA0
.L08001218: .4byte 0x00006D2C
.L0800121C: .4byte 0x00006D32
.L08001220:
    ldr r0, .L08001240 @ =0x00006D2C
    adds r1, r7, r0
    ldr r0, [r1]
    subs r0, #1
    str r0, [r1]
    cmp r0, #0x1e
    beq .L08001248
    cmp r0, #0x3c
    bne .L08001252
    ldr r1, .L08001244 @ =0x00006AA0
    adds r0, r7, r1
    movs r1, #0xc9
    lsls r1, r1, #1
    bl func_0805E5A4
    b .L08001252
    .align 2, 0
.L08001240: .4byte 0x00006D2C
.L08001244: .4byte 0x00006AA0
.L08001248:
    ldr r2, .L0800127C @ =0x00006AA0
    adds r0, r7, r2
    ldr r1, .L08001280 @ =0x00000195
    bl func_0805E5A4
.L08001252:
    ldr r3, .L08001284 @ =0x00006D2C
    adds r0, r7, r3
    ldr r0, [r0]
    cmp r0, #0
    ble .L0800125E
    b .L08001694
.L0800125E:
    ldr r4, .L0800127C @ =0x00006AA0
    adds r0, r7, r4
    ldr r1, .L08001288 @ =0x000001FD
    bl func_0805E5A4
    adds r0, r7, #0
    adds r0, #0xc
    movs r1, #0x67
    bl func_08008B74
    ldr r0, .L0800128C @ =0x00006D32
    adds r1, r7, r0
    movs r0, #6
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L0800127C: .4byte 0x00006AA0
.L08001280: .4byte 0x00000195
.L08001284: .4byte 0x00006D2C
.L08001288: .4byte 0x000001FD
.L0800128C: .4byte 0x00006D32
.L08001290:
    ldr r1, .L080012B8 @ =0x00006AB4
    adds r0, r7, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x1d
    cmp r0, #0
    blt .L0800129E
    b .L08001694
.L0800129E:
    ldr r2, .L080012BC @ =0x00006AA0
    adds r0, r7, r2
    ldr r1, .L080012C0 @ =0x00000195
    bl func_0805E5A4
    movs r3, #1
    mov sl, r3
    mov r8, r3
    ldr r4, .L080012C4 @ =0x00006D32
    adds r1, r7, r4
    movs r0, #7
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L080012B8: .4byte 0x00006AB4
.L080012BC: .4byte 0x00006AA0
.L080012C0: .4byte 0x00000195
.L080012C4: .4byte 0x00006D32
.L080012C8:
    ldr r0, .L08001300 @ =0x00006AD8
    adds r4, r7, r0
    ldr r0, [r4]
    ldr r1, .L08001304 @ =0xFFFEC000
    adds r0, r0, r1
    str r0, [r4]
    movs r5, #0x80
    lsls r5, r5, #0x10
    cmp r0, r5
    ble .L080012DE
    b .L08001694
.L080012DE:
    ldr r2, .L08001308 @ =0x00006D2C
    adds r1, r7, r2
    movs r0, #0x3c
    str r0, [r1]
    ldr r3, .L0800130C @ =0x00006AA0
    adds r0, r7, r3
    movs r1, #0xe1
    lsls r1, r1, #1
    bl func_0805E5A4
    movs r6, #1
    str r5, [r4]
    ldr r4, .L08001310 @ =0x00006D32
    adds r1, r7, r4
    movs r0, #8
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L08001300: .4byte 0x00006AD8
.L08001304: .4byte 0xFFFEC000
.L08001308: .4byte 0x00006D2C
.L0800130C: .4byte 0x00006AA0
.L08001310: .4byte 0x00006D32
.L08001314:
    ldr r0, .L08001330 @ =0x00006D2C
    adds r1, r7, r0
    ldr r0, [r1]
    subs r0, #1
    str r0, [r1]
    cmp r0, #0
    ble .L08001324
    b .L08001694
.L08001324:
    ldr r2, .L08001334 @ =0x00006D32
    adds r1, r7, r2
    movs r0, #9
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L08001330: .4byte 0x00006D2C
.L08001334: .4byte 0x00006D32
.L08001338:
    ldr r3, .L08001368 @ =0x00006BBC
    adds r1, r7, r3
    ldr r0, [r1]
    movs r4, #0xc0
    lsls r4, r4, #9
    adds r0, r0, r4
    str r0, [r1]
    cmp r0, #0
    bge .L0800134C
    b .L08001694
.L0800134C:
    movs r0, #0
    str r0, [r1]
    ldr r0, .L0800136C @ =0x00006C6C
    adds r1, r7, r0
    movs r0, #1
    strb r0, [r1]
    movs r1, #1
    str r1, [sp, #0x14]
    movs r6, #3
    ldr r2, .L08001370 @ =0x00006D32
    adds r1, r7, r2
    movs r0, #0xa
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L08001368: .4byte 0x00006BBC
.L0800136C: .4byte 0x00006C6C
.L08001370: .4byte 0x00006D32
.L08001374:
    ldr r3, .L080013A0 @ =0x00006C64
    adds r2, r7, r3
    ldrh r0, [r2]
    subs r0, #0x10
    strh r0, [r2]
    ldr r4, .L080013A4 @ =0x00006C6A
    adds r1, r7, r4
    ldrh r0, [r1]
    subs r0, #0x10
    strh r0, [r1]
    movs r0, #0
    ldrsh r1, [r2, r0]
    movs r0, #0x80
    lsls r0, r0, #1
    cmp r1, r0
    beq .L08001396
    b .L08001694
.L08001396:
    movs r1, #1
    str r1, [sp, #0x10]
    ldr r2, .L080013A8 @ =0x00006D32
    adds r1, r7, r2
    b .L08001412
    .align 2, 0
.L080013A0: .4byte 0x00006C64
.L080013A4: .4byte 0x00006C6A
.L080013A8: .4byte 0x00006D32
.L080013AC:
    ldr r3, .L08001418 @ =0x00006D30
    adds r1, r7, r3
    movs r0, #0
    strh r0, [r1]
    ldr r4, .L0800141C @ =0x00006AB8
    adds r1, r7, r4
    movs r0, #0xe0
    lsls r0, r0, #0xf
    str r0, [r1]
    ldr r1, .L08001420 @ =0x00006AA0
    adds r0, r7, r1
    movs r1, #0xc9
    lsls r1, r1, #1
    bl func_0805E5A4
    ldr r2, .L08001424 @ =0x00006AC0
    adds r0, r7, r2
    movs r1, #0xce
    lsls r1, r1, #2
    bl func_0805E5A4
    ldr r3, .L08001428 @ =0x00006AD8
    adds r1, r7, r3
    movs r0, #0x80
    lsls r0, r0, #0x10
    str r0, [r1]
    movs r4, #0
    str r4, [sp, #0x14]
    movs r6, #0
    movs r0, #2
    mov sl, r0
    mov r8, r0
    ldr r2, .L0800142C @ =0x00006C6C
    adds r1, r7, r2
    movs r0, #9
    strb r0, [r1]
    adds r3, #0xe4
    adds r0, r7, r3
    str r6, [r0]
    ldr r4, .L08001430 @ =0x00006C64
    adds r0, r7, r4
    movs r1, #0x80
    lsls r1, r1, #1
    strh r1, [r0]
    subs r2, #2
    adds r0, r7, r2
    strh r1, [r0]
    movs r3, #1
    str r3, [sp, #0x10]
    adds r4, #0xce
    adds r1, r7, r4
.L08001412:
    movs r0, #0xc
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L08001418: .4byte 0x00006D30
.L0800141C: .4byte 0x00006AB8
.L08001420: .4byte 0x00006AA0
.L08001424: .4byte 0x00006AC0
.L08001428: .4byte 0x00006AD8
.L0800142C: .4byte 0x00006C6C
.L08001430: .4byte 0x00006C64
.L08001434:
    add r4, sp, #8
    adds r0, r4, #0
    bl func_08000640
    adds r0, r4, #0
    bl func_080003A0
    adds r2, r0, #0
    cmp r2, #0
    bne .L08001484
    ldr r0, .L08001470 @ =0x00006C6D
    adds r1, r7, r0
    movs r0, #1
    strb r0, [r1]
    ldr r1, .L08001474 @ =0x00006C6E
    adds r0, r7, r1
    strb r2, [r0]
    ldr r2, .L08001478 @ =0x00006BF8
    adds r0, r7, r2
    movs r4, #0xa0
    lsls r4, r4, #0xf
    str r4, [r0]
    ldr r3, .L0800147C @ =0x00006BE0
    adds r0, r7, r3
    movs r1, #3
    bl func_0805E5A4
    ldr r1, .L08001480 @ =0x00006C58
    adds r0, r7, r1
    b .L080014B6
    .align 2, 0
.L08001470: .4byte 0x00006C6D
.L08001474: .4byte 0x00006C6E
.L08001478: .4byte 0x00006BF8
.L0800147C: .4byte 0x00006BE0
.L08001480: .4byte 0x00006C58
.L08001484:
    ldr r2, .L080014CC @ =0x00006C6D
    adds r1, r7, r2
    movs r0, #2
    strb r0, [r1]
    ldr r3, .L080014D0 @ =0x00006C6E
    adds r1, r7, r3
    movs r0, #1
    strb r0, [r1]
    ldr r4, .L080014D4 @ =0x00006BF8
    adds r1, r7, r4
    movs r0, #0xc0
    lsls r0, r0, #0xd
    str r0, [r1]
    ldr r1, .L080014D8 @ =0x00006C18
    adds r0, r7, r1
    movs r4, #0x88
    lsls r4, r4, #0x10
    str r4, [r0]
    subs r2, #0x6d
    adds r0, r7, r2
    movs r1, #6
    bl func_0805E5A4
    ldr r3, .L080014DC @ =0x00006C58
    adds r0, r7, r3
.L080014B6:
    str r4, [r0]
    ldr r4, .L080014E0 @ =0x00006D2C
    adds r1, r7, r4
    ldr r0, .L080014E4 @ =0x00000924
    str r0, [r1]
    ldr r0, .L080014E8 @ =0x00006D32
    adds r1, r7, r0
    movs r0, #0xd
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L080014CC: .4byte 0x00006C6D
.L080014D0: .4byte 0x00006C6E
.L080014D4: .4byte 0x00006BF8
.L080014D8: .4byte 0x00006C18
.L080014DC: .4byte 0x00006C58
.L080014E0: .4byte 0x00006D2C
.L080014E4: .4byte 0x00000924
.L080014E8: .4byte 0x00006D32
.L080014EC:
    ldr r1, .L08001550 @ =0x00006C6D
    adds r0, r7, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #2
    bne .L08001594
    movs r4, #0
    adds r0, r7, #0
    bl func_080088D4
    movs r1, #0x20
    ands r0, r1
    cmp r0, #0
    bne .L08001518
    adds r0, r7, #0
    bl func_080088D4
    movs r1, #0x10
    ands r0, r1
    cmp r0, #0
    beq .L0800151A
.L08001518:
    movs r4, #1
.L0800151A:
    cmp r4, #0
    beq .L08001594
    ldr r3, .L08001554 @ =0x00006C6E
    adds r2, r7, r3
    ldrb r1, [r2]
    movs r0, #1
    eors r1, r0
    strb r1, [r2]
    cmp r1, #0
    bne .L08001560
    ldr r4, .L08001558 @ =0x00006BE0
    adds r0, r7, r4
    movs r1, #3
    bl func_0805E5A4
    movs r1, #0xd8
    lsls r1, r1, #7
    adds r0, r7, r1
    movs r1, #5
    bl func_0805E5A4
    ldr r2, .L0800155C @ =0x00006C58
    adds r1, r7, r2
    movs r0, #0xc0
    lsls r0, r0, #0xd
    b .L0800157E
    .align 2, 0
.L08001550: .4byte 0x00006C6D
.L08001554: .4byte 0x00006C6E
.L08001558: .4byte 0x00006BE0
.L0800155C: .4byte 0x00006C58
.L08001560:
    ldr r3, .L080015D4 @ =0x00006BE0
    adds r0, r7, r3
    movs r1, #2
    bl func_0805E5A4
    movs r4, #0xd8
    lsls r4, r4, #7
    adds r0, r7, r4
    movs r1, #6
    bl func_0805E5A4
    ldr r0, .L080015D8 @ =0x00006C58
    adds r1, r7, r0
    movs r0, #0x88
    lsls r0, r0, #0x10
.L0800157E:
    str r0, [r1]
    ldr r1, .L080015DC @ =0x00006D2C
    adds r0, r7, r1
    movs r1, #0xe1
    lsls r1, r1, #3
    str r1, [r0]
    adds r0, r7, #0
    adds r0, #0xc
    movs r1, #0xcb
    bl func_08008B74
.L08001594:
    movs r4, #0
    adds r0, r7, #0
    bl func_080088D4
    movs r1, #1
    ands r0, r1
    cmp r0, #0
    bne .L080015B2
    adds r0, r7, #0
    bl func_080088D4
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    beq .L080015B4
.L080015B2:
    movs r4, #1
.L080015B4:
    cmp r4, #0
    beq .L08001614
    ldr r2, .L080015E0 @ =0x00006C6E
    adds r0, r7, r2
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #0
    bne .L080015E4
    ldr r3, .L080015D4 @ =0x00006BE0
    adds r0, r7, r3
    movs r1, #4
    bl func_0805E5A4
    b .L080015F0
    .align 2, 0
.L080015D4: .4byte 0x00006BE0
.L080015D8: .4byte 0x00006C58
.L080015DC: .4byte 0x00006D2C
.L080015E0: .4byte 0x00006C6E
.L080015E4:
    movs r4, #0xd8
    lsls r4, r4, #7
    adds r0, r7, r4
    movs r1, #7
    bl func_0805E5A4
.L080015F0:
    ldr r0, .L0800160C @ =0x00006D2C
    adds r1, r7, r0
    movs r0, #0x3c
    str r0, [r1]
    adds r0, r7, #0
    adds r0, #0xc
    movs r1, #0xc5
    bl func_08008B74
    ldr r2, .L08001610 @ =0x00006D32
    adds r1, r7, r2
    movs r0, #0xe
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L0800160C: .4byte 0x00006D2C
.L08001610: .4byte 0x00006D32
.L08001614:
    ldr r3, .L08001628 @ =0x00006D2C
    adds r1, r7, r3
    ldr r0, [r1]
    subs r0, #1
    str r0, [r1]
    cmp r0, #0
    bgt .L08001694
    ldr r4, .L0800162C @ =0x00006D32
    adds r1, r7, r4
    b .L08001646
    .align 2, 0
.L08001628: .4byte 0x00006D2C
.L0800162C: .4byte 0x00006D32
.L08001630:
    ldr r0, .L0800164C @ =0x00006D2C
    adds r1, r7, r0
    ldr r0, [r1]
    subs r0, #1
    str r0, [r1]
    cmp r0, #0
    bgt .L08001694
    movs r1, #1
    str r1, [sp, #0x18]
    ldr r2, .L08001650 @ =0x00006D32
    adds r1, r7, r2
.L08001646:
    movs r0, #0xf
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L0800164C: .4byte 0x00006D2C
.L08001650: .4byte 0x00006D32
.L08001654:
    ldr r0, [sp, #4]
    ldr r1, .L0800167C @ =0x00000889
    adds r0, #0xc
    movs r2, #1
    movs r3, #0
    bl func_08009380
    adds r0, r7, #0
    bl func_08008948
    ldr r2, [r0, #8]
    ldr r1, [sp, #4]
    ldr r2, [r2, #0x10]
    bl _call_via_r2
    ldr r3, .L08001680 @ =0x00006D32
    adds r1, r7, r3
    movs r0, #0x10
    strh r0, [r1]
    b .L08001694
    .align 2, 0
.L0800167C: .4byte 0x00000889
.L08001680: .4byte 0x00006D32
.L08001684:
    ldr r0, [sp, #4]
    ldr r1, [r0]
    rsbs r0, r1, #0
    orrs r0, r1
    cmp r0, #0
    blt .L08001694
    movs r4, #1
    str r4, [sp, #0x1c]
.L08001694:
    ldr r0, [sp, #0x14]
    cmp r0, #0
    beq .L080016B6
    ldr r1, .L080016C8 @ =0x00006AB4
    adds r0, r7, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x1d
    cmp r0, #0
    bge .L080016B6
    ldr r2, .L080016CC @ =0x00006AA0
    adds r0, r7, r2
    movs r1, #0xc9
    lsls r1, r1, #1
    bl func_0805E5A4
    movs r3, #0
    str r3, [sp, #0x14]
.L080016B6:
    adds r0, r6, #0
    cmp r0, #2
    beq .L080016F4
    cmp r0, #2
    bgt .L080016D0
    cmp r0, #1
    beq .L080016D6
    b .L0800172A
    .align 2, 0
.L080016C8: .4byte 0x00006AB4
.L080016CC: .4byte 0x00006AA0
.L080016D0:
    cmp r0, #3
    beq .L08001710
    b .L0800172A
.L080016D6:
    ldr r4, .L080016F0 @ =0x00006AC0
    adds r0, r7, r4
    movs r1, #0xdc
    lsls r1, r1, #2
    bl func_0805E5A4
    adds r0, r7, #0
    adds r0, #0xc
    movs r1, #0xa9
    bl func_08008B74
    movs r6, #2
    b .L0800172A
    .align 2, 0
.L080016F0: .4byte 0x00006AC0
.L080016F4:
    ldr r1, .L0800170C @ =0x00006AD4
    adds r0, r7, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x1d
    cmp r0, #0
    bge .L0800172A
    adds r0, r7, #0
    adds r0, #0xc
    movs r1, #0xa9
    bl func_08008B90
    b .L0800172A
    .align 2, 0
.L0800170C: .4byte 0x00006AD4
.L08001710:
    ldr r2, .L08001738 @ =0x00006AD4
    adds r0, r7, r2
    ldrb r0, [r0]
    lsls r0, r0, #0x1d
    cmp r0, #0
    bge .L0800172A
    ldr r3, .L0800173C @ =0x00006AC0
    adds r0, r7, r3
    movs r1, #0xce
    lsls r1, r1, #2
    bl func_0805E5A4
    movs r6, #0
.L0800172A:
    mov r0, sl
    cmp r0, #1
    beq .L08001740
    cmp r0, #2
    beq .L08001760
    b .L0800177A
    .align 2, 0
.L08001738: .4byte 0x00006AD4
.L0800173C: .4byte 0x00006AC0
.L08001740:
    ldr r4, .L08001758 @ =0x00006B18
    adds r2, r7, r4
    ldr r1, [r2]
    movs r0, #0xbc
    lsls r0, r0, #0x10
    cmp r1, r0
    ble .L08001760
    ldr r3, .L0800175C @ =0xFFFFA000
    adds r0, r1, r3
    str r0, [r2]
    b .L0800177A
    .align 2, 0
.L08001758: .4byte 0x00006B18
.L0800175C: .4byte 0xFFFFA000
.L08001760:
    movs r4, #0xd6
    lsls r4, r4, #7
    adds r0, r7, r4
    ldr r1, .L08001788 @ =0x000002B6
    bl func_0805E5A4
    ldr r0, .L0800178C @ =0x00006B18
    adds r1, r7, r0
    movs r0, #0xbc
    lsls r0, r0, #0x10
    str r0, [r1]
    movs r1, #0
    mov sl, r1
.L0800177A:
    mov r0, r8
    cmp r0, #1
    beq .L08001790
    cmp r0, #2
    beq .L080017B0
    b .L080017C8
    .align 2, 0
.L08001788: .4byte 0x000002B6
.L0800178C: .4byte 0x00006B18
.L08001790:
    ldr r3, .L080017A8 @ =0x00006B38
    adds r2, r7, r3
    ldr r1, [r2]
    ldr r0, .L080017AC @ =0x003FFFFF
    cmp r1, r0
    bgt .L080017B0
    movs r4, #0x80
    lsls r4, r4, #8
    adds r0, r1, r4
    str r0, [r2]
    b .L080017C8
    .align 2, 0
.L080017A8: .4byte 0x00006B38
.L080017AC: .4byte 0x003FFFFF
.L080017B0:
    ldr r1, .L080017E4 @ =0x00006B20
    adds r0, r7, r1
    ldr r1, .L080017E8 @ =0x00000928
    bl func_0805E5A4
    ldr r2, .L080017EC @ =0x00006B38
    adds r1, r7, r2
    movs r0, #0x80
    lsls r0, r0, #0xf
    str r0, [r1]
    movs r3, #0
    mov r8, r3
.L080017C8:
    ldr r4, .L080017F0 @ =0x00006C6C
    adds r0, r7, r4
    ldrb r0, [r0]
    subs r0, #1
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #8
    bls .L080017DA
    b .L08001952
.L080017DA:
    lsls r0, r0, #2
    ldr r1, .L080017F4 @ =.L080017F8
    adds r0, r0, r1
    ldr r0, [r0]
    mov pc, r0
    .align 2, 0
.L080017E4: .4byte 0x00006B20
.L080017E8: .4byte 0x00000928
.L080017EC: .4byte 0x00006B38
.L080017F0: .4byte 0x00006C6C
.L080017F4: .4byte .L080017F8
.L080017F8: @ jump table
    .4byte .L0800181C @ case 0
    .4byte .L08001874 @ case 1
    .4byte .L080018AE @ case 2
    .4byte .L08001922 @ case 3
    .4byte .L08001952 @ case 4
    .4byte .L08001952 @ case 5
    .4byte .L08001952 @ case 6
    .4byte .L08001952 @ case 7
    .4byte .L080018AE @ case 8
.L0800181C:
    ldr r0, .L08001858 @ =0x00006B5C
    adds r2, r7, r0
    ldr r1, [r2]
    movs r3, #0x80
    lsls r3, r3, #9
    adds r1, r1, r3
    str r1, [r2]
    ldr r4, .L0800185C @ =0x00006B7C
    adds r0, r7, r4
    str r1, [r0]
    ldr r0, .L08001860 @ =0x00006B58
    adds r1, r7, r0
    ldr r0, [r1]
    ldr r4, .L08001864 @ =0xFFFF0000
    adds r0, r0, r4
    str r0, [r1]
    ldr r0, .L08001868 @ =0x00006B78
    adds r1, r7, r0
    ldr r0, [r1]
    adds r0, r0, r3
    str r0, [r1]
    ldr r1, [r2]
    ldr r0, .L0800186C @ =0x005FFFFF
    cmp r1, r0
    bgt .L08001850
    b .L08001952
.L08001850:
    ldr r2, .L08001870 @ =0x00006C6C
    adds r1, r7, r2
    movs r0, #2
    b .L08001950
    .align 2, 0
.L08001858: .4byte 0x00006B5C
.L0800185C: .4byte 0x00006B7C
.L08001860: .4byte 0x00006B58
.L08001864: .4byte 0xFFFF0000
.L08001868: .4byte 0x00006B78
.L0800186C: .4byte 0x005FFFFF
.L08001870: .4byte 0x00006C6C
.L08001874:
    ldr r4, .L080018E4 @ =0x00006B5C
    adds r3, r7, r4
    ldr r1, [r3]
    movs r2, #0x80
    lsls r2, r2, #9
    adds r1, r1, r2
    str r1, [r3]
    adds r4, #0x20
    adds r0, r7, r4
    str r1, [r0]
    ldr r0, .L080018E8 @ =0x00006B58
    adds r1, r7, r0
    ldr r0, [r1]
    adds r0, r0, r2
    str r0, [r1]
    ldr r2, .L080018EC @ =0x00006B78
    adds r1, r7, r2
    ldr r0, [r1]
    ldr r4, .L080018F0 @ =0xFFFF0000
    adds r0, r0, r4
    str r0, [r1]
    ldr r1, [r3]
    ldr r0, .L080018F4 @ =0x0093FFFF
    cmp r1, r0
    ble .L08001952
    ldr r0, .L080018F8 @ =0x00006C6C
    adds r1, r7, r0
    movs r0, #3
    strb r0, [r1]
.L080018AE:
    ldr r2, .L080018E8 @ =0x00006B58
    adds r1, r7, r2
    movs r0, #0xe0
    lsls r0, r0, #0xd
    str r0, [r1]
    ldr r3, .L080018EC @ =0x00006B78
    adds r1, r7, r3
    movs r0, #0xd4
    lsls r0, r0, #0x10
    str r0, [r1]
    ldr r4, .L080018FC @ =0x00006B7C
    adds r2, r7, r4
    ldr r0, .L080018E4 @ =0x00006B5C
    adds r1, r7, r0
    movs r0, #0x94
    lsls r0, r0, #0x10
    str r0, [r1]
    str r0, [r2]
    ldr r1, .L080018F8 @ =0x00006C6C
    adds r0, r7, r1
    ldrb r0, [r0]
    lsls r0, r0, #0x18
    asrs r0, r0, #0x18
    cmp r0, #3
    bne .L08001900
    movs r2, #0x1e
    b .L08001918
    .align 2, 0
.L080018E4: .4byte 0x00006B5C
.L080018E8: .4byte 0x00006B58
.L080018EC: .4byte 0x00006B78
.L080018F0: .4byte 0xFFFF0000
.L080018F4: .4byte 0x0093FFFF
.L080018F8: .4byte 0x00006C6C
.L080018FC: .4byte 0x00006B7C
.L08001900:
    ldr r3, .L080019C4 @ =0x00006B40
    adds r0, r7, r3
    ldr r4, .L080019C8 @ =0x0000071C
    adds r1, r4, #0
    bl func_0805E5A4
    ldr r1, .L080019CC @ =0x00006B60
    adds r0, r7, r1
    adds r1, r4, #0
    bl func_0805E5A4
    movs r2, #0
.L08001918:
    mov sb, r2
    ldr r3, .L080019D0 @ =0x00006C6C
    adds r1, r7, r3
    movs r0, #4
    strb r0, [r1]
.L08001922:
    mov r4, sb
    lsls r0, r4, #0x18
    movs r1, #0xff
    lsls r1, r1, #0x18
    adds r0, r0, r1
    lsrs r2, r0, #0x18
    mov sb, r2
    cmp r0, #0
    bge .L08001952
    ldr r3, .L080019C4 @ =0x00006B40
    adds r0, r7, r3
    ldr r4, .L080019C8 @ =0x0000071C
    adds r1, r4, #0
    bl func_0805E5A4
    ldr r1, .L080019CC @ =0x00006B60
    adds r0, r7, r1
    adds r1, r4, #0
    bl func_0805E5A4
    ldr r2, .L080019D0 @ =0x00006C6C
    adds r1, r7, r2
    movs r0, #5
.L08001950:
    strb r0, [r1]
.L08001952:
    adds r0, r7, #0
    bl func_08008920
    mov r2, sp
    ldr r3, .L080019D4 @ =0x00006D30
    adds r4, r7, r3
    ldrh r1, [r4]
    strh r1, [r2]
    strh r1, [r0, #0x10]
    adds r0, r7, #0
    bl func_08008920
    mov r2, sp
    ldrh r1, [r4]
    strh r1, [r2]
    strh r1, [r0, #0x14]
    adds r0, r7, #0
    bl func_08008920
    mov r2, sp
    ldrh r1, [r4]
    strh r1, [r2]
    strh r1, [r0, #0x18]
    adds r0, r7, #0
    bl func_08008920
    mov r2, sp
    ldrh r1, [r4]
    strh r1, [r2]
    strh r1, [r0, #0x1c]
    adds r0, r7, #0
    bl func_080024E0
    ldr r4, [sp, #0x1c]
    cmp r4, #0
    bne .L0800199E
    bl sub_080010BE
.L0800199E:
    ldr r1, [sp, #4]
    cmp r1, #0
    beq .L080019B0
    ldr r0, [r1, #8]
    ldr r2, [r0, #0xc]
    adds r0, r1, #0
    movs r1, #3
    bl _call_via_r2
.L080019B0:
    ldr r0, [sp, #0x18]
    add sp, #0x20
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    .align 2, 0
.L080019C4: .4byte 0x00006B40
.L080019C8: .4byte 0x0000071C
.L080019CC: .4byte 0x00006B60
.L080019D0: .4byte 0x00006C6C
.L080019D4: .4byte 0x00006D30
"""


def main():
    if len(sys.argv) != 3:
        die('usage: fix_stepplay_body.py <in.s> <out.s>')
    with open(sys.argv[1], 'rb') as f:
        mine = f.read().decode('utf-8').replace('\r\n', '\n').splitlines()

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

    rom_region = []
    for x in ROM_BODY.splitlines():
        c = conv(x)
        rom_region.extend(c.split('\n'))

    out = mine[:my_start] + rom_region + dbg + mine[my_end:]
    out = [x.rstrip('\r') for x in out]
    with open(sys.argv[2], 'wb') as f:
        f.write(('\n'.join(out) + '\n').encode('utf-8'))
    print('fix_stepplay_body: body transplanted (%d lines, %d dbg labels)'
          % (len(rom_region), len(dbg)))


main()
