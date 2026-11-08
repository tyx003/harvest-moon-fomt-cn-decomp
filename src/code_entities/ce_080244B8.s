    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_080244B8 ----
.syntax unified
.align 2, 0
.globl func_080244B8
.thumb_func
func_080244B8:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x5c
adds r7, r0, #0
str r1, [sp, #0x40]
adds r6, r2, #0
adds r0, r1, #0
adds r1, r6, #0
bl func_080ABAA8
lsls r0, r0, #0x18
lsrs r0, r0, #0x18
cmp r0, #0
bne .L08024748
b .L0802495C
.L08024748:
movs r0, #6
ldrsh r4, [r6, r0]
subs r0, r4, #1
movs r1, #7
ands r0, r1
mvns r0, r0
mov sb, r0
mov r3, sb
str r3, [sp, #0x44]
ldrh r2, [r6, #2]
adds r0, r1, #0
ands r0, r2
movs r2, #8
subs r0, r2, r0
str r0, [sp, #0x4c]
str r0, [sp, #0x48]
movs r0, #4
ldrsh r5, [r6, r0]
subs r0, r5, #1
ands r0, r1
mvns r0, r0
mov r8, r0
mov r3, r8
str r3, [sp, #0x50]
ldrh r0, [r6]
ands r1, r0
subs r2, r2, r1
mov sl, r2
mov r0, sl
str r0, [sp, #0x54]
movs r1, #0
ldrsh r3, [r6, r1]
movs r0, #2
ldrsh r1, [r6, r0]
mov r2, sp
mov r0, sp
strh r3, [r0]
add r1, sb
strh r1, [r2, #2]
strh r5, [r2, #4]
add r4, sb
strh r4, [r2, #6]
ldr r0, [sp, #0x40]
mov r1, sp
bl func_080ABAA8
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
lsrs r5, r0, #0x18
cmp r5, #0
beq .L080247BA
movs r0, #0
strh r0, [r7]
mov r3, sb
strh r3, [r7, #2]
b .L08024960
.L080247BA:
movs r0, #0
ldrsh r3, [r6, r0]
movs r1, #2
ldrsh r0, [r6, r1]
movs r1, #4
ldrsh r4, [r6, r1]
movs r1, #6
ldrsh r2, [r6, r1]
add r1, sp, #8
strh r3, [r1]
ldr r3, [sp, #0x4c]
adds r0, r3, r0
strh r0, [r1, #2]
strh r4, [r1, #4]
adds r2, r3, r2
strh r2, [r1, #6]
ldr r0, [sp, #0x40]
bl func_080ABAA8
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
lsrs r0, r0, #0x18
str r0, [sp, #0x58]
cmp r0, #0
beq .L080247F8
strh r5, [r7]
add r3, sp, #0x4c
ldrh r3, [r3]
strh r3, [r7, #2]
b .L08024960
.L080247F8:
movs r5, #0
ldrsh r0, [r6, r5]
movs r1, #2
ldrsh r3, [r6, r1]
movs r5, #4
ldrsh r2, [r6, r5]
movs r1, #6
ldrsh r4, [r6, r1]
add r1, sp, #0x10
add r0, r8
strh r0, [r1]
strh r3, [r1, #2]
add r2, r8
strh r2, [r1, #4]
strh r4, [r1, #6]
ldr r0, [sp, #0x40]
bl func_080ABAA8
movs r3, #1
eors r0, r3
lsls r0, r0, #0x18
lsrs r5, r0, #0x18
cmp r5, #0
beq .L08024832
mov r5, r8
strh r5, [r7]
add r0, sp, #0x58
ldrh r0, [r0]
b .L0802495E
.L08024832:
movs r1, #0
ldrsh r0, [r6, r1]
movs r1, #2
ldrsh r3, [r6, r1]
movs r1, #4
ldrsh r2, [r6, r1]
movs r1, #6
ldrsh r4, [r6, r1]
add r1, sp, #0x18
add r0, sl
strh r0, [r1]
strh r3, [r1, #2]
add r2, sl
strh r2, [r1, #4]
strh r4, [r1, #6]
ldr r0, [sp, #0x40]
bl func_080ABAA8
movs r3, #1
eors r0, r3
lsls r0, r0, #0x18
cmp r0, #0
beq .L08024868
mov r0, sl
strh r0, [r7]
strh r5, [r7, #2]
b .L08024960
.L08024868:
movs r1, #0
ldrsh r0, [r6, r1]
movs r3, #2
ldrsh r2, [r6, r3]
movs r5, #4
ldrsh r3, [r6, r5]
movs r1, #6
ldrsh r4, [r6, r1]
add r1, sp, #0x20
add r0, r8
strh r0, [r1]
add r2, sb
strh r2, [r1, #2]
add r3, r8
strh r3, [r1, #4]
add r4, sb
strh r4, [r1, #6]
ldr r0, [sp, #0x40]
bl func_080ABAA8
movs r3, #1
eors r0, r3
lsls r0, r0, #0x18
cmp r0, #0
beq .L080248A2
mov r5, r8
strh r5, [r7]
mov r0, sb
b .L0802495E
.L080248A2:
movs r1, #0
ldrsh r0, [r6, r1]
movs r3, #2
ldrsh r2, [r6, r3]
movs r5, #4
ldrsh r3, [r6, r5]
movs r1, #6
ldrsh r4, [r6, r1]
add r1, sp, #0x28
add r0, sl
strh r0, [r1]
ldr r5, [sp, #0x44]
adds r2, r5, r2
strh r2, [r1, #2]
add r3, sl
strh r3, [r1, #4]
adds r4, r5, r4
strh r4, [r1, #6]
ldr r0, [sp, #0x40]
bl func_080ABAA8
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L080248DE
mov r3, sl
strh r3, [r7]
strh r5, [r7, #2]
b .L08024960
.L080248DE:
movs r1, #0
ldrsh r0, [r6, r1]
movs r3, #2
ldrsh r2, [r6, r3]
movs r5, #4
ldrsh r3, [r6, r5]
movs r1, #6
ldrsh r4, [r6, r1]
add r1, sp, #0x30
ldr r5, [sp, #0x50]
adds r0, r5, r0
strh r0, [r1]
ldr r0, [sp, #0x4c]
adds r2, r0, r2
strh r2, [r1, #2]
adds r3, r5, r3
strh r3, [r1, #4]
adds r4, r0, r4
strh r4, [r1, #6]
ldr r0, [sp, #0x40]
bl func_080ABAA8
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802491A
strh r5, [r7]
add r5, sp, #0x4c
b .L08024956
.L0802491A:
movs r1, #0
ldrsh r0, [r6, r1]
movs r3, #2
ldrsh r2, [r6, r3]
movs r5, #4
ldrsh r3, [r6, r5]
movs r1, #6
ldrsh r4, [r6, r1]
add r1, sp, #0x38
ldr r5, [sp, #0x54]
adds r0, r5, r0
strh r0, [r1]
ldr r0, [sp, #0x48]
adds r2, r0, r2
strh r2, [r1, #2]
adds r3, r5, r3
strh r3, [r1, #4]
adds r4, r0, r4
strh r4, [r1, #6]
ldr r0, [sp, #0x40]
bl func_080ABAA8
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
lsrs r0, r0, #0x18
cmp r0, #0
beq .L0802495C
strh r5, [r7]
add r5, sp, #0x48
.L08024956:
ldrh r5, [r5]
strh r5, [r7, #2]
b .L08024960
.L0802495C:
strh r0, [r7]
.L0802495E:
strh r0, [r7, #2]
.L08024960:
adds r0, r7, #0
add sp, #0x5c
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r1}
bx r1
.align 2, 0
.syntax divided

    .align 2, 0
