    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ------------------------------------------------------------------
    @ 语义名: IntroScene_DrawPart    置信度: 低（推测）
    @ 被 IntroScene_RunSegment 调用 7 次；本身 memcpy 1 次。
    @ 推测：绘制/拷贝其中一部分，但尚无直接证据。
    @ ------------------------------------------------------------------

    thumb_func_start func_080035E0
func_080035E0: @ 0x080035C0
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    sub sp, #0x5c
    adds r5, r0, #0
    adds r6, r1, #0
    adds r7, r2, #0
    mov r1, sp
    movs r2, #0
    movs r0, #0
    strh r0, [r1]
    strh r0, [r1, #2]
    strh r0, [r1, #4]
    strh r0, [r1, #6]
    strh r0, [r1, #8]
    str r0, [sp, #0xc]
    strb r2, [r1, #0x10]
    strb r2, [r1, #0x11]
    str r0, [sp, #0x14]
    strb r2, [r1, #0x18]
    add r2, sp, #0x1c
    str r0, [sp, #0x1c]
    strh r0, [r2, #4]
    add r1, sp, #0x24
    str r0, [sp, #0x24]
    strh r0, [r1, #4]
    add r1, sp, #0x2c
    str r0, [sp, #0x2c]
    strh r0, [r1, #4]
    add r1, sp, #0x34
    str r0, [sp, #0x34]
    strh r0, [r1, #4]
    mov r8, r2
    cmp r3, #1
    beq .L08003630
    cmp r3, #1
    bgt .L08003610
    cmp r3, #0
    beq .L08003616
    b .L08003666
.L08003610:
    cmp r3, #2
    beq .L0800364C
    b .L08003666
.L08003616:
    movs r1, #0xd7
    lsls r1, r1, #7
    adds r0, r5, r1
    ldr r1, .L08003628 @ =0x0000091A
    bl func_0805E5A4
    ldr r2, .L0800362C @ =0x00006CD0
    b .L0800365A
    .align 2, 0
.L08003628: .4byte 0x0000091A
.L0800362C: .4byte 0x00006CD0
.L08003630:
    movs r3, #0xd7
    lsls r3, r3, #7
    adds r0, r5, r3
    ldr r1, .L08003644 @ =0x0000091B
    bl func_0805E5A4
    ldr r4, .L08003648 @ =0x00006CD8
    adds r0, r5, r4
    b .L0800365C
    .align 2, 0
.L08003644: .4byte 0x0000091B
.L08003648: .4byte 0x00006CD8
.L0800364C:
    movs r1, #0xd7
    lsls r1, r1, #7
    adds r0, r5, r1
    ldr r1, .L080036E8 @ =0x0000091C
    bl func_0805E5A4
    ldr r2, .L080036EC @ =0x00006CE0
.L0800365A:
    adds r0, r5, r2
.L0800365C:
    ldr r1, [r0, #4]
    bl func_08007D54
    mov r1, sp
    strh r0, [r1, #6]
.L08003666:
    movs r3, #0xd7
    lsls r3, r3, #7
    adds r0, r5, r3
    ldr r1, [r0]
    ldr r3, [r1]
    ldrh r2, [r0, #0xc]
    ldr r4, .L080036F0 @ =0x00006B84
    adds r0, r5, r4
    lsls r2, r2, #2
    ldr r0, [r0]
    adds r0, r0, r2
    ldrh r2, [r0]
    add r0, sp, #0x3c
    ldr r3, [r3, #0x10]
    bl _call_via_r3
    add r4, sp, #0x3c
    adds r0, r4, #0
    adds r1, r4, #0
    movs r2, #0x20
    bl memcpy
    mov r0, r8
    ldm r4!, {r1, r2, r3}
    stm r0!, {r1, r2, r3}
    ldm r4!, {r1, r2, r3}
    stm r0!, {r1, r2, r3}
    ldm r4!, {r1, r2}
    stm r0!, {r1, r2}
    mov r0, sp
    movs r1, #0
    strh r6, [r0]
    strh r7, [r0, #2]
    strh r1, [r0, #8]
    ldr r3, .L080036F4 @ =0x00006CE8
    adds r0, r5, r3
    ldr r1, [r0, #4]
    bl func_080074C8
    mov r1, sp
    strh r0, [r1, #4]
    movs r0, #1
    strb r0, [r1, #0x18]
    adds r0, r5, #0
    bl func_08008928
    adds r3, r0, #0
    ldr r0, [sp, #0x1c]
    adds r1, r0, #0
    movs r2, #0
    cmp r1, #0
    beq .L080036D2
    mov r4, r8
    ldrh r2, [r4, #4]
.L080036D2:
    adds r0, r3, #0
    mov r3, sp
    bl func_0805E6E0
    add sp, #0x5c
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0
    .align 2, 0
.L080036E8: .4byte 0x0000091C
.L080036EC: .4byte 0x00006CE0
.L080036F0: .4byte 0x00006B84
.L080036F4: .4byte 0x00006CE8

