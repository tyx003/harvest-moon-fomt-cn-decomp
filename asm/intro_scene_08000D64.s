    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ------------------------------------------------------------------
    @ 语义名: IntroScene_Step    置信度: 高
    @ 工厂/接口之外的第一层：Run 的唯一调用者。
    @ 状态机 —— 状态字在 ctx+0x6D34：
    @   case 0 -> 调 IntroScene_StepLoad (0x08000E1C)，然后状态置 1
    @   case 1 -> 调 IntroScene_StepPlay (0x08000FF8)，返回 1 表示演出结束
    @ 结束时 new(4) 造一个对象（虚表由 ctx+0x6D28 的符号字节决定），作为 SmartPtr 返回。
    @ 依据：0x08000D64 起 push/sub 后 ldr/switch 三段，且 0x0800376C 只调它一个。
    @ ------------------------------------------------------------------

    thumb_func_start func_08000D64
func_08000D64: @ 0x08000D64
    push {r4, r5, r6, r7, lr}
    sub sp, #0x14
    adds r6, r0, #0
    adds r5, r1, #0
    movs r7, #0
    ldr r0, .L08000D80 @ =0x00006D28
    adds r4, r5, r0
.L08000D72:
    ldr r0, [r4]
    cmp r0, #0
    beq .L08000D84
    cmp r0, #1
    beq .L08000D8E
    b .L08000D9C
    .align 2, 0
.L08000D80: .4byte 0x00006D28
.L08000D84:
    adds r0, r5, #0
    bl func_08000E1C
    movs r0, #1
    b .L08000D9A
.L08000D8E:
    adds r0, r5, #0
    bl func_08000FF8
    cmp r0, #1
    beq .L08000DA0
    movs r0, #0
.L08000D9A:
    str r0, [r4]
.L08000D9C:
    cmp r7, #0
    beq .L08000D72
.L08000DA0:
    ldr r1, .L08000DD8 @ =0x00006C6E
    adds r0, r5, r1
    movs r4, #0
    ldrsb r4, [r0, r4]
    cmp r4, #0
    bne .L08000DE0
    movs r0, #4
    bl __builtin_new
    ldr r1, .L08000DDC @ =vtable_unk_080E59FC
    str r1, [r0]
    str r0, [sp]
    mov r1, sp
    str r1, [sp, #4]
    str r0, [sp, #8]
    str r4, [r1]
    str r0, [r6]
    ldr r1, [sp]
    cmp r1, #0
    beq .L08000E0C
    ldr r0, [r1]
    ldr r2, [r0, #8]
    adds r0, r1, #0
    movs r1, #3
    bl _call_via_r2
    b .L08000E0C
    .align 2, 0
.L08000DD8: .4byte 0x00006C6E
.L08000DDC: .4byte 0x080E4E3C
.L08000DE0:
    movs r0, #4
    bl __builtin_new
    ldr r1, .L08000E18 @ =vtable_unk_080E59EC
    str r1, [r0]
    str r0, [sp]
    mov r1, sp
    str r1, [sp, #0xc]
    str r0, [sp, #0x10]
    adds r2, r1, #0
    movs r1, #0
    str r1, [r2]
    str r0, [r6]
    ldr r1, [sp]
    cmp r1, #0
    beq .L08000E0C
    ldr r0, [r1]
    ldr r2, [r0, #8]
    adds r0, r1, #0
    movs r1, #3
    bl _call_via_r2
.L08000E0C:
    adds r0, r6, #0
    add sp, #0x14
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    .align 2, 0
.L08000E18: .4byte 0x080E4E2C

