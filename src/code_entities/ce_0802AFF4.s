    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_0802AFF4 ----
.syntax unified
.align 2, 0
.globl func_0802AFF4
.thumb_func
func_0802AFF4:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x6c
mov sb, r0
mov r8, r1
ldr r3, .L0802B3A4 @ =gUnk_080F1218
movs r0, #3
str r0, [sp]
movs r4, #1
str r4, [sp, #4]
movs r5, #0
str r5, [sp, #8]
str r4, [sp, #0xc]
add r0, sp, #0x10
strb r4, [r0]
mov r0, sb
movs r2, #6
bl func_080322F4
ldr r0, .L0802B3A8 @ =vtable_unk_080E6708
mov r1, sb
str r0, [r1, #4]
mov r2, r8
ldr r0, [r2]
ldr r1, [r0]
ldr r1, [r1, #0x64]
bl _call_via_r1
adds r1, r0, #0
mov r0, r8
ldr r3, [r0]
mov r0, sb
adds r0, #0x8c
movs r2, #2
str r2, [sp]
str r4, [sp, #4]
add r4, sp, #8
strb r5, [r4]
movs r2, #0
bl func_080A4438
mov r1, sb
adds r1, #0xcc
str r5, [r1]
ldr r0, .L0802B3AC @ =0x00000281
add r0, sb
strb r5, [r0]
movs r2, #0
str r2, [sp, #0x5c]
str r4, [sp, #0x68]
mov r3, sp
adds r3, #0x18
str r3, [sp, #0x60]
mov r4, sp
adds r4, #0x58
str r4, [sp, #0x64]
add r0, sp, #0x14
mov sl, r0
movs r7, #0
adds r6, r1, #0
.L0802B2DE:
mov r1, r8
ldr r0, [r1]
ldr r1, [r0]
ldr r1, [r1, #0x68]
bl _call_via_r1
adds r1, r0, #0
mov r2, r8
ldr r3, [r2]
mov r4, sl
strb r7, [r4]
str r7, [sp]
movs r0, #0x12
str r0, [sp, #4]
ldr r0, [sp, #0x68]
strb r7, [r0]
add r0, sp, #0x18
movs r2, #0
bl func_080A4438
ldr r1, [sp, #0x64]
strh r7, [r1]
strh r7, [r1, #2]
ldr r1, [r6]
cmp r1, #5
bhi .L0802B374
lsls r0, r1, #3
adds r0, r0, r1
lsls r0, r0, #3
adds r0, #4
adds r5, r6, r0
cmp r5, #0
beq .L0802B36E
ldrb r0, [r4]
strb r0, [r5]
adds r4, r5, #4
adds r0, r4, #0
add r1, sp, #0x18
bl func_080DBFF4
ldr r0, .L0802B3B0 @ =vtable_unk_080E681C
str r0, [r4, #0x24]
adds r1, r5, #0
adds r1, #0x2c
add r0, sp, #0x40
ldm r0!, {r2, r3, r4}
stm r1!, {r2, r3, r4}
ldm r0!, {r2, r3}
stm r1!, {r2, r3}
add r0, sp, #0x54
ldrb r1, [r0]
adds r0, r5, #0
adds r0, #0x40
strb r1, [r0]
mov r0, sp
adds r0, #0x55
ldrb r0, [r0]
adds r1, r5, #0
adds r1, #0x41
strb r0, [r1]
mov r0, sp
adds r0, #0x56
ldrb r0, [r0]
adds r1, #1
strb r0, [r1]
mov r0, sp
adds r0, #0x57
ldrb r0, [r0]
adds r1, #1
strb r0, [r1]
ldr r0, [sp, #0x58]
str r0, [r5, #0x44]
.L0802B36E:
ldr r0, [r6]
adds r0, #1
str r0, [r6]
.L0802B374:
ldr r0, [sp, #0x60]
movs r1, #2
bl func_080A41EC
ldr r4, [sp, #0x5c]
adds r4, #1
str r4, [sp, #0x5c]
cmp r4, #5
bls .L0802B2DE
movs r1, #0xa0
lsls r1, r1, #2
add r1, sb
movs r0, #0
strb r0, [r1]
mov r0, sb
add sp, #0x6c
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r1}
bx r1
.align 2, 0
.L0802B3A4: .4byte gUnk_080F1218
.L0802B3A8: .4byte vtable_unk_080E6708
.L0802B3AC: .4byte 0x00000281
.L0802B3B0: .4byte vtable_unk_080E681C
.syntax divided

    .align 2, 0
