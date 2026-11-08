    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_0802A9C0 ----
.syntax unified
.align 2, 0
.globl func_0802A9C0
.thumb_func
func_0802A9C0:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x38
mov sb, r0
adds r6, r2, #0
adds r5, r1, #0
ldr r0, [r0]
str r0, [sp, #0x18]
mov r1, sb
ldrh r1, [r1, #4]
str r1, [sp, #0x1c]
mov r2, sb
movs r3, #0xa
ldrsh r2, [r2, r3]
str r2, [sp, #0x20]
mov r0, sb
movs r1, #0xe
ldrsh r0, [r0, r1]
str r0, [sp, #0x24]
mov r0, sb
adds r0, #0x20
ldrb r2, [r0]
mov r0, sp
mov r1, sb
bl func_0802A92C
ldr r0, [sp]
ldr r1, [sp, #4]
str r0, [sp, #8]
str r1, [sp, #0xc]
add r2, sp, #8
mov r8, r2
movs r3, #0x64
str r3, [sp, #0x28]
movs r0, #0
str r0, [sp, #0x2c]
movs r1, #0x2b
mov sl, r1
add r7, sp, #0x10
.L0802AC80:
mov r2, sl
str r2, [sp, #0x30]
ldr r3, [sp, #0x18]
ldr r0, [r3]
ldr r2, [r0, #0x40]
adds r0, r3, #0
mov r1, sl
bl _call_via_r2
adds r4, r0, #0
movs r0, #0
add r1, sp, #0x34
strb r0, [r1]
cmp r4, #0
beq .L0802AD20
ldrh r0, [r4, #4]
ldr r2, [sp, #0x1c]
cmp r0, r2
bne .L0802AD20
ldr r1, [r4, #0x14]
adds r0, r7, #0
ldr r2, [r1, #0xc]
adds r1, r4, #0
bl _call_via_r2
mov r3, r8
movs r0, #0
ldrsh r2, [r3, r0]
movs r1, #4
ldrsh r0, [r7, r1]
subs r2, r2, r0
movs r3, #0
ldrsh r0, [r7, r3]
mov r1, r8
movs r3, #4
ldrsh r1, [r1, r3]
subs r0, r0, r1
ands r2, r0
mov r1, r8
movs r3, #2
ldrsh r0, [r1, r3]
movs r3, #6
ldrsh r1, [r7, r3]
subs r0, r0, r1
ands r2, r0
movs r1, #2
ldrsh r0, [r7, r1]
mov r3, r8
movs r1, #6
ldrsh r3, [r3, r1]
subs r0, r0, r3
ands r2, r0
cmp r2, #0
bge .L0802AD20
asrs r2, r5, #0x10
cmp r2, #0
beq .L0802AD1A
cmp r2, #0
ble .L0802AD08
lsls r0, r6, #0x10
asrs r0, r0, #0x10
adds r0, r4, r0
ldr r1, [r0]
lsls r0, r2, #2
adds r0, r0, r1
subs r0, #4
ldr r1, [r0]
b .L0802AD0A
.L0802AD08:
adds r1, r6, #0
.L0802AD0A:
lsls r0, r5, #0x10
asrs r0, r0, #0x10
adds r0, r4, r0
bl _call_via_r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802AD20
.L0802AD1A:
movs r2, #1
add r3, sp, #0x34
strb r2, [r3]
.L0802AD20:
add r0, sp, #0x34
ldrb r0, [r0]
cmp r0, #0
beq .L0802AD5A
movs r2, #0xa
ldrsh r1, [r4, r2]
ldr r3, [sp, #0x20]
subs r1, r1, r3
movs r2, #0xe
ldrsh r0, [r4, r2]
ldr r3, [sp, #0x24]
subs r0, r0, r3
adds r2, r1, #0
muls r2, r1, r2
adds r1, r2, #0
adds r3, r0, #0
muls r3, r0, r3
adds r0, r3, #0
adds r0, r1, r0
adds r1, r0, #0
ldr r2, [sp, #0x28]
cmp r2, #0x64
beq .L0802AD54
ldr r3, [sp, #0x2c]
cmp r3, r0
ble .L0802AD5A
.L0802AD54:
ldr r0, [sp, #0x30]
str r0, [sp, #0x28]
str r1, [sp, #0x2c]
.L0802AD5A:
movs r1, #1
add sl, r1
mov r2, sl
cmp r2, #0x45
bls .L0802AC80
mov r0, sb
adds r0, #0xb2
add r3, sp, #0x28
ldrb r3, [r3]
strb r3, [r0]
add sp, #0x38
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.align 2, 0
.syntax divided

    .align 2, 0
