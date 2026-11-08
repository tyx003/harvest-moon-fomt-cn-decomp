    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_0802A574 ----
.syntax unified
.align 2, 0
.globl func_0802A574
.thumb_func
func_0802A574:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x34
adds r5, r0, #0
ldr r0, [r5, #0x38]
adds r0, #0x54
mov r8, r0
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802A800
b .L0802AA72
.L0802A800:
mov r0, r8
bl func_0800F368
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802A80E
b .L0802AA40
.L0802A80E:
movs r1, #0xa
ldrsh r0, [r5, r1]
mov sb, r0
movs r0, #0xe
ldrsh r4, [r5, r0]
mov sl, r4
mov r4, sb
mov r7, sl
adds r0, r5, #0
adds r0, #0x20
ldrb r0, [r0]
cmp r0, #1
beq .L0802A83C
cmp r0, #1
bgt .L0802A832
cmp r0, #0
beq .L0802A848
b .L0802A866
.L0802A832:
cmp r0, #2
beq .L0802A852
cmp r0, #3
beq .L0802A85E
b .L0802A866
.L0802A83C:
movs r1, #0x14
rsbs r1, r1, #0
adds r1, r1, r7
mov sl, r1
subs r7, #0x10
b .L0802A866
.L0802A848:
movs r0, #0x14
adds r0, r0, r7
mov sl, r0
adds r7, #0x10
b .L0802A866
.L0802A852:
movs r1, #0x14
rsbs r1, r1, #0
adds r1, r1, r4
mov sb, r1
subs r4, #0x10
b .L0802A866
.L0802A85E:
movs r0, #0x14
adds r0, r0, r4
mov sb, r0
adds r4, #0x10
.L0802A866:
ldr r1, [r5]
str r1, [sp, #0x30]
ldrh r6, [r5, #4]
ldr r1, [r1]
mov r0, sp
ldr r3, [r1, #0x34]
ldr r1, [sp, #0x30]
adds r2, r6, #0
bl _call_via_r3
mov r5, sp
mov r0, r8
bl func_0800F1E4
cmp r0, #5
bls .L0802A888
b .L0802AA72
.L0802A888:
lsls r0, r0, #2
ldr r1, .L0802A894 @ =.L0802A898
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L0802A894: .4byte .L0802A898
.L0802A898: @ jump table
.4byte .L0802AA40 @ case 0
.4byte .L0802A8B0 @ case 1
.4byte .L0802AA44 @ case 2
.4byte .L0802AA48 @ case 3
.4byte .L0802AA4C @ case 4
.4byte .L0802AA72 @ case 5
.L0802A8B0:
mov r0, r8
bl func_0800F238
add r1, sp, #0x14
strb r0, [r1]
adds r0, r1, #0
bl CanBeDiscarded__C7Article
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802A8C8
b .L0802AA72
.L0802A8C8:
add r0, sp, #0x14
bl GetId__C7Article
subs r0, #0x31
cmp r0, #0x29
bls .L0802A8D6
b .L0802AA40
.L0802A8D6:
lsls r0, r0, #2
ldr r1, .L0802A8E0 @ =.L0802A8E4
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L0802A8E0: .4byte .L0802A8E4
.L0802A8E4: @ jump table
.4byte .L0802A98C @ case 0
.4byte .L0802A9A2 @ case 1
.4byte .L0802AA40 @ case 2
.4byte .L0802AA40 @ case 3
.4byte .L0802A99E @ case 4
.4byte .L0802AA40 @ case 5
.4byte .L0802AA40 @ case 6
.4byte .L0802AA40 @ case 7
.4byte .L0802AA40 @ case 8
.4byte .L0802AA40 @ case 9
.4byte .L0802AA40 @ case 10
.4byte .L0802AA40 @ case 11
.4byte .L0802AA40 @ case 12
.4byte .L0802AA40 @ case 13
.4byte .L0802AA40 @ case 14
.4byte .L0802AA40 @ case 15
.4byte .L0802AA40 @ case 16
.4byte .L0802AA40 @ case 17
.4byte .L0802AA40 @ case 18
.4byte .L0802AA40 @ case 19
.4byte .L0802AA40 @ case 20
.4byte .L0802AA40 @ case 21
.4byte .L0802AA40 @ case 22
.4byte .L0802AA40 @ case 23
.4byte .L0802AA40 @ case 24
.4byte .L0802AA40 @ case 25
.4byte .L0802AA40 @ case 26
.4byte .L0802AA40 @ case 27
.4byte .L0802AA40 @ case 28
.4byte .L0802AA40 @ case 29
.4byte .L0802AA40 @ case 30
.4byte .L0802AA40 @ case 31
.4byte .L0802AA40 @ case 32
.4byte .L0802AA40 @ case 33
.4byte .L0802AA40 @ case 34
.4byte .L0802AA40 @ case 35
.4byte .L0802AA40 @ case 36
.4byte .L0802AA40 @ case 37
.4byte .L0802AA40 @ case 38
.4byte .L0802AA40 @ case 39
.4byte .L0802A9A2 @ case 40
.4byte .L0802A9A2 @ case 41
.L0802A98C:
adds r0, r5, #0
mov r1, sb
mov r2, sl
bl func_080AC008
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802A9A2
b .L0802AA40
.L0802A99E:
movs r0, #3
b .L0802AA74
.L0802A9A2:
ldr r0, [sp, #0x30]
ldr r0, [r0]
mov sb, r0
movs r1, #0xe8
add sb, r1
add r1, sp, #0xc
ldr r0, .L0802AA24 @ =0x000003FF
mov r8, r0
mov r0, r8
ands r6, r0
ldrh r2, [r1]
ldr r5, .L0802AA28 @ =0xFFFFFC00
adds r0, r5, #0
ands r0, r2
orrs r0, r6
strh r0, [r1]
lsls r4, r4, #0x10
lsrs r2, r4, #0x10
movs r0, #0x3f
mov sl, r0
ands r2, r0
lsls r2, r2, #2
ldrb r6, [r1, #1]
movs r3, #3
adds r0, r3, #0
ands r0, r6
orrs r0, r2
strb r0, [r1, #1]
lsrs r4, r4, #0x16
mov r0, r8
ands r4, r0
ldrh r2, [r1, #2]
adds r0, r5, #0
ands r0, r2
orrs r0, r4
strh r0, [r1, #2]
lsls r2, r7, #0x10
lsrs r0, r2, #0x10
mov r4, sl
ands r0, r4
lsls r0, r0, #2
ldrb r4, [r1, #3]
ands r3, r4
orrs r3, r0
strb r3, [r1, #3]
lsrs r2, r2, #0x16
mov r0, r8
ands r2, r0
ldrh r0, [r1, #4]
ands r5, r0
orrs r5, r2
strh r5, [r1, #4]
mov r4, sb
ldr r3, [r4]
ldr r0, [sp, #0x30]
add r2, sp, #0x14
bl _call_via_r3
cmp r0, #1
beq .L0802AA72
cmp r0, #1
bgt .L0802AA2C
cmp r0, #0
beq .L0802AA32
b .L0802AA72
.align 2, 0
.L0802AA24: .4byte 0x000003FF
.L0802AA28: .4byte 0xFFFFFC00
.L0802AA2C:
cmp r0, #2
beq .L0802AA36
b .L0802AA72
.L0802AA32:
movs r0, #1
b .L0802AA74
.L0802AA36:
add r0, sp, #0x14
bl GetId__C7Article
cmp r0, #0x31
beq .L0802AA72
.L0802AA40:
movs r0, #0
b .L0802AA74
.L0802AA44:
add r1, sp, #0x18
b .L0802AA4E
.L0802AA48:
add r1, sp, #0x20
b .L0802AA4E
.L0802AA4C:
add r1, sp, #0x28
.L0802AA4E:
subs r0, r4, #7
strh r0, [r1]
subs r0, r7, #4
strh r0, [r1, #2]
adds r0, r4, #7
strh r0, [r1, #4]
adds r0, r7, #5
strh r0, [r1, #6]
adds r0, r5, #0
bl func_080ABAA8
lsls r0, r0, #0x18
movs r1, #1
cmp r0, #0
beq .L0802AA6E
movs r1, #2
.L0802AA6E:
adds r0, r1, #0
b .L0802AA74
.L0802AA72:
movs r0, #2
.L0802AA74:
add sp, #0x34
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r1}
bx r1
.syntax divided

    .align 2, 0
