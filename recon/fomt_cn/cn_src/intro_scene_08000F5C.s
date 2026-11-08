    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ------------------------------------------------------------------
    @ 语义名: IntroScene_LoadGraphics    置信度: 中
    @ 被 IntroScene_StepLoad 调用；Unpack 调 2 次（解压图形资源）。
    @ 推测：把本阶段的图形数据解到显存/缓冲区。
    @ ------------------------------------------------------------------

    thumb_func_start func_08000F5C
func_08000F5C: @ 0x08000F5C
    push {r4, r5, lr}
    sub sp, #4
    adds r5, r0, #0
    ldr r1, .L08000FE0 @ =0x06007FE0
    movs r0, #0
    movs r2, #0x20
    bl func_08008EC0
    movs r0, #1
    rsbs r0, r0, #0
    ldr r4, .L08000FE4 @ =0x0600F800
    movs r2, #0x80
    lsls r2, r2, #4
    adds r1, r4, #0
    bl func_08008EC0
    ldr r0, .L08000FE8 @ =gUnk_0874E648
    movs r1, #0xc0
    lsls r1, r1, #0x13
    bl Unpack
    ldr r0, .L08000FEC @ =gUnk_0874EB40
    movs r1, #0xa0
    lsls r1, r1, #0x13
    movs r2, #0x20
    bl func_08008E6C
    ldr r0, .L08000FF0 @ =gUnk_0874EB60
    adds r1, r4, #0
    bl Unpack
    adds r0, r5, #0
    bl func_08008920
    mov r1, sp
    movs r3, #0x84
    lsls r3, r3, #4
    adds r2, r3, #0
    strh r2, [r1]
    movs r4, #0
    strh r2, [r0]
    adds r0, r5, #0
    bl func_08008920
    mov r2, sp
    ldr r3, .L08000FF4 @ =0x00001F43
    adds r1, r3, #0
    strh r1, [r2]
    strh r1, [r0, #0xe]
    adds r0, r5, #0
    bl func_08008920
    mov r1, sp
    strh r4, [r1]
    strh r4, [r0, #0x1c]
    adds r0, r5, #0
    bl func_08008920
    mov r1, sp
    strh r4, [r1]
    strh r4, [r0, #0x1e]
    add sp, #4
    pop {r4, r5}
    pop {r0}
    bx r0
    .align 2, 0
.L08000FE0: .4byte 0x06007FE0
.L08000FE4: .4byte 0x0600F800
.L08000FE8: .4byte 0x084D4DDC
.L08000FEC: .4byte 0x084D529C
.L08000FF0: .4byte 0x084D52BC
.L08000FF4: .4byte 0x00001F43

