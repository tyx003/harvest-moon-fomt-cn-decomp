    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ------------------------------------------------------------------
    @ 语义名: IntroScene_StepLoad    置信度: 中高
    @ Step 的 case 0（装载阶段）。
    @ 依次调 func_0800872C / IntroScene_LoadGraphics / func_08008920，
    @ 再 new 出带 vtable_unk_080E5B80 的子对象（0x889 常量）。
    @ ------------------------------------------------------------------

    thumb_func_start func_08000E1C
func_08000E1C: @ 0x08000E1C
    push {r4, r5, r6, r7, lr}
    sub sp, #8
    adds r7, r0, #0
    bl func_0800872C
    adds r0, r7, #0
    bl func_08000F5C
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
    ldr r0, .L08000EB0 @ =vtable_unk_080E5B80
    str r0, [r4, #8]
    adds r5, r4, #0
    adds r5, #0xc
    adds r0, r5, #0
    bl func_08009308
    str r4, [sp, #4]
    ldr r1, .L08000EB4 @ =0x00000889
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
    ldr r1, .L08000EB8 @ =0x00006D32
    adds r0, r7, r1
    strh r6, [r0]
    adds r0, r7, #0
    adds r0, #8
    movs r1, #0
    bl func_08008B74
    ldr r0, .L08000EB8 @ =0x00006D32
    adds r5, r7, r0
.L08000E92:
    adds r0, r7, #0
    bl func_080087D0
    adds r0, r7, #0
    bl func_080088C0
    movs r1, #0
    ldrsh r0, [r5, r1]
    cmp r0, #1
    beq .L08000EE0
    cmp r0, #1
    bgt .L08000EBC
    cmp r0, #0
    beq .L08000EC2
    b .L08000F3E
    .align 2, 0
.L08000EB0: .4byte vtable_unk_080E5B80
.L08000EB4: .4byte 0x00000889
.L08000EB8: .4byte 0x00006D32
.L08000EBC:
    cmp r0, #2
    beq .L08000F30
    b .L08000F3E
.L08000EC2:
    ldr r0, [sp, #4]
    ldr r1, [r0]
    rsbs r0, r1, #0
    orrs r0, r1
    cmp r0, #0
    blt .L08000F3E
    ldr r1, .L08000EDC @ =0x00006D2C
    adds r0, r7, r1
    movs r1, #0x78
    str r1, [r0]
    movs r0, #1
    strh r0, [r5]
    b .L08000F3E
    .align 2, 0
.L08000EDC: .4byte 0x00006D2C
.L08000EE0:
    ldr r0, .L08000F28 @ =0x00006D2C
    adds r4, r7, r0
    ldr r0, [r4]
    subs r0, #1
    str r0, [r4]
    adds r0, r7, #0
    bl func_080088D4
    movs r1, #8
    ands r0, r1
    cmp r0, #0
    beq .L08000EFC
    movs r0, #0
    str r0, [r4]
.L08000EFC:
    ldr r0, [r4]
    cmp r0, #0
    bgt .L08000F3E
    ldr r0, [sp, #4]
    adds r0, #0xc
    ldr r1, .L08000F2C @ =0x00000889
    movs r2, #1
    movs r3, #0
    bl func_08009380
    adds r0, r7, #0
    bl func_08008948
    ldr r2, [r0, #8]
    ldr r1, [sp, #4]
    ldr r2, [r2, #0x10]
    bl _call_via_r2
    movs r0, #2
    strh r0, [r5]
    b .L08000F3E
    .align 2, 0
.L08000F28: .4byte 0x00006D2C
.L08000F2C: .4byte 0x00000889
.L08000F30:
    ldr r0, [sp, #4]
    ldr r1, [r0]
    rsbs r0, r1, #0
    orrs r0, r1
    cmp r0, #0
    blt .L08000F3E
    movs r6, #1
.L08000F3E:
    cmp r6, #0
    beq .L08000E92
    ldr r1, [sp, #4]
    cmp r1, #0
    beq .L08000F54
    ldr r0, [r1, #8]
    ldr r2, [r0, #0xc]
    adds r0, r1, #0
    movs r1, #3
    bl _call_via_r2
.L08000F54:
    add sp, #8
    pop {r4, r5, r6, r7}
    pop {r0}
    bx r0

