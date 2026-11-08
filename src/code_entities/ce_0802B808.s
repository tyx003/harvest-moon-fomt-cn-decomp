    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_0802B808 ----
.syntax unified
.align 2, 0
.globl func_0802B808
.thumb_func
func_0802B808:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #8
adds r7, r0, #0
adds r0, #0x34
ldrb r0, [r0]
cmp r0, #4
bls .L0802BA8C
b .L0802BC38
.L0802BA8C:
lsls r0, r0, #2
ldr r1, .L0802BA98 @ =.L0802BA9C
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L0802BA98: .4byte .L0802BA9C
.L0802BA9C: @ jump table
.4byte .L0802BAB0 @ case 0
.4byte .L0802BABA @ case 1
.4byte .L0802BBD0 @ case 2
.4byte .L0802BBF0 @ case 3
.4byte .L0802BC1C @ case 4
.L0802BAB0:
adds r1, r7, #0
adds r1, #0x54
movs r0, #0
strb r0, [r1]
b .L0802BC38
.L0802BABA:
adds r1, r7, #0
adds r1, #0x38
ldr r0, [r1, #4]
ldr r2, [r1, #0xc]
adds r0, r0, r2
str r0, [r1, #4]
ldr r0, [r1, #8]
ldr r2, [r1, #0x10]
adds r0, r0, r2
str r0, [r1, #8]
ldr r0, [r1, #0x18]
ldr r2, .L0802BAE4 @ =0xFFFFB556
adds r0, r0, r2
str r0, [r1, #0x18]
ldr r2, [r1, #0x14]
adds r2, r2, r0
mov sl, r1
cmp r2, #0
ble .L0802BAE8
str r2, [r1, #0x14]
b .L0802BAF0
.align 2, 0
.L0802BAE4: .4byte 0xFFFFB556
.L0802BAE8:
movs r0, #0
mov r3, sl
str r0, [r3, #0x14]
str r0, [r3, #0x18]
.L0802BAF0:
movs r1, #0
ldrh r0, [r7, #0x24]
cmp r0, #0
bne .L0802BAFA
movs r1, #1
.L0802BAFA:
cmp r1, #0
bne .L0802BB00
b .L0802BC38
.L0802BB00:
adds r0, r7, #0
adds r0, #0x34
movs r1, #0
strb r1, [r0]
movs r0, #0xa
ldrsh r3, [r7, r0]
movs r2, #0xe
ldrsh r1, [r7, r2]
mov ip, r1
adds r0, r7, #0
adds r0, #0x20
ldrb r0, [r0]
cmp r0, #1
beq .L0802BB36
cmp r0, #1
bgt .L0802BB26
cmp r0, #0
beq .L0802BB30
b .L0802BB44
.L0802BB26:
cmp r0, #2
beq .L0802BB3E
cmp r0, #3
beq .L0802BB42
b .L0802BB44
.L0802BB30:
movs r0, #0x14
add ip, r0
b .L0802BB44
.L0802BB36:
movs r1, #0x14
rsbs r1, r1, #0
add ip, r1
b .L0802BB44
.L0802BB3E:
subs r3, #0x14
b .L0802BB44
.L0802BB42:
adds r3, #0x14
.L0802BB44:
ldrh r1, [r7, #4]
mov r5, sp
ldr r2, .L0802BBC8 @ =0x000003FF
mov r8, r2
mov r0, r8
ands r1, r0
ldrh r2, [r5]
ldr r4, .L0802BBCC @ =0xFFFFFC00
adds r0, r4, #0
ands r0, r2
orrs r0, r1
strh r0, [r5]
lsls r3, r3, #0x10
lsrs r1, r3, #0x10
movs r2, #0x3f
mov sb, r2
ands r1, r2
lsls r1, r1, #2
ldrb r6, [r5, #1]
movs r2, #3
adds r0, r2, #0
ands r0, r6
orrs r0, r1
strb r0, [r5, #1]
lsrs r3, r3, #0x16
mov r0, r8
ands r3, r0
ldrh r1, [r5, #2]
adds r0, r4, #0
ands r0, r1
orrs r0, r3
strh r0, [r5, #2]
mov r3, ip
lsls r1, r3, #0x10
lsrs r0, r1, #0x10
mov r3, sb
ands r0, r3
lsls r0, r0, #2
ldrb r3, [r5, #3]
ands r2, r3
orrs r2, r0
strb r2, [r5, #3]
lsrs r1, r1, #0x16
mov r0, r8
ands r1, r0
ldrh r0, [r5, #4]
ands r4, r0
orrs r4, r1
strh r4, [r5, #4]
ldr r0, [r7]
ldr r1, [r0]
adds r1, #0xbc
adds r2, r7, #0
adds r2, #0x56
ldrh r2, [r2]
ldr r3, [r1]
mov r1, sp
bl _call_via_r3
movs r1, #0
mov r2, sl
strb r1, [r2]
adds r0, r7, #0
adds r0, #0x59
strb r1, [r0]
b .L0802BC38
.align 2, 0
.L0802BBC8: .4byte 0x000003FF
.L0802BBCC: .4byte 0xFFFFFC00
.L0802BBD0:
movs r1, #0
ldrh r0, [r7, #0x24]
cmp r0, #0
bne .L0802BBDA
movs r1, #1
.L0802BBDA:
cmp r1, #0
beq .L0802BC38
adds r0, r7, #0
adds r0, #0x34
movs r1, #0
strb r1, [r0]
adds r0, #4
strb r1, [r0]
adds r0, #0x21
strb r1, [r0]
b .L0802BC38
.L0802BBF0:
movs r1, #0
ldrh r0, [r7, #0x24]
cmp r0, #0
bne .L0802BBFA
movs r1, #1
.L0802BBFA:
cmp r1, #0
beq .L0802BC38
adds r0, r7, #0
adds r0, #0x38
movs r1, #0
movs r2, #0xa8
lsls r2, r2, #0xd
str r1, [r0, #4]
str r1, [r0, #8]
str r2, [r0, #0x14]
subs r0, #4
strb r1, [r0]
adds r1, r7, #0
adds r1, #0x59
movs r0, #1
strb r0, [r1]
b .L0802BC38
.L0802BC1C:
adds r1, r7, #0
adds r1, #0x35
ldrb r0, [r1]
subs r0, #1
strb r0, [r1]
lsls r0, r0, #0x18
lsrs r2, r0, #0x18
cmp r2, #0
bne .L0802BC38
adds r0, r7, #0
adds r0, #0x34
strb r2, [r0]
adds r0, #4
strb r2, [r0]
.L0802BC38:
add sp, #8
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.syntax divided

    .align 2, 0
