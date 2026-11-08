    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_08024A64 ----
.syntax unified
.align 2, 0
.globl func_08024A64
.thumb_func
func_08024A64:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x60
adds r5, r0, #0
mov sl, r1
ldr r1, [r1]
mov r0, sl
ldrb r2, [r0, #4]
adds r0, r5, #0
bl func_0802EE80
adds r0, r5, #0
bl func_0802CB60
adds r0, r5, #0
bl func_0802CEEC
lsls r0, r0, #0x10
lsrs r1, r0, #0x10
ldrh r0, [r5, #0x22]
cmp r0, r1
beq .L08024D08
adds r0, r5, #0
bl SetAnim__12AActorEntityUi
.L08024D08:
ldrh r0, [r5, #0x24]
cmp r0, #0
beq .L08024D12
subs r0, #1
b .L08024D14
.L08024D12:
ldrh r0, [r5, #0x26]
.L08024D14:
strh r0, [r5, #0x24]
ldr r2, [r5, #0x10]
cmp r2, #0
beq .L08024D26
ldr r0, [r2, #4]
ldr r1, [r0, #0xc]
adds r0, r2, #0
@ 08024D22 bl [func_0802B148]
bl _call_via_r1
.L08024D26:
ldr r0, [r5, #0x18]
cmp r0, #0
bne .L08024D34
ldr r0, [r5, #0x1c]
cmp r0, #0
bne .L08024D34
b .L08024F7E
.L08024D34:
adds r0, r5, #0
adds r0, #0x3c
ldrb r0, [r0]
cmp r0, #0x35
bne .L08024D40
b .L08024F7E
.L08024D40:
ldr r1, [r5, #0x14]
add r0, sp, #0x20
ldr r2, [r1, #0xc]
adds r1, r5, #0
@ 08024D48 bl [func_08024990]
bl _call_via_r2
ldr r0, [sp, #0x20]
ldr r1, [sp, #0x24]
str r0, [sp, #0x28]
str r1, [sp, #0x2c]
add r3, sp, #0x28
movs r0, #0
str r0, [sp]
adds r0, r5, #0
adds r0, #0x20
ldrb r0, [r0]
cmp r0, #1
beq .L08024DD2
cmp r0, #1
bgt .L08024D6E
cmp r0, #0
beq .L08024D7A
b .L08024EEE
.L08024D6E:
cmp r0, #2
beq .L08024E22
cmp r0, #3
bne .L08024D78
b .L08024E94
.L08024D78:
b .L08024EEE
.L08024D7A:
movs r1, #0
ldrsh r0, [r3, r1]
movs r2, #6
ldrsh r1, [r3, r2]
add r2, sp, #0x30
subs r1, #1
strh r0, [r2]
strh r1, [r2, #2]
ldr r0, [sp]
cmp r0, #3
bhi .L08024DA6
lsls r0, r0, #2
adds r0, #4
mov r7, sp
adds r1, r7, r0
cmp r1, #0
beq .L08024DA0
ldr r0, [sp, #0x30]
str r0, [r1]
.L08024DA0:
ldr r0, [sp]
adds r0, #1
str r0, [sp]
.L08024DA6:
movs r1, #4
ldrsh r0, [r3, r1]
movs r2, #6
ldrsh r1, [r3, r2]
add r2, sp, #0x34
subs r0, #1
subs r1, #1
strh r0, [r2]
strh r1, [r2, #2]
ldr r0, [sp]
cmp r0, #3
bls .L08024DC0
b .L08024EEE
.L08024DC0:
lsls r0, r0, #2
adds r0, #4
mov r7, sp
adds r1, r7, r0
cmp r1, #0
bne .L08024DCE
b .L08024EE8
.L08024DCE:
ldr r0, [sp, #0x34]
b .L08024EE6
.L08024DD2:
movs r1, #0
ldrsh r0, [r3, r1]
movs r7, #2
ldrsh r2, [r3, r7]
add r1, sp, #0x38
strh r0, [r1]
strh r2, [r1, #2]
ldr r0, [sp]
cmp r0, #3
bhi .L08024DFC
lsls r0, r0, #2
adds r0, #4
mov r2, sp
adds r1, r2, r0
cmp r1, #0
beq .L08024DF6
ldr r0, [sp, #0x38]
str r0, [r1]
.L08024DF6:
ldr r0, [sp]
adds r0, #1
str r0, [sp]
.L08024DFC:
movs r7, #4
ldrsh r0, [r3, r7]
movs r1, #2
ldrsh r2, [r3, r1]
add r1, sp, #0x3c
subs r0, #1
strh r0, [r1]
strh r2, [r1, #2]
ldr r0, [sp]
cmp r0, #3
bhi .L08024EEE
lsls r0, r0, #2
adds r0, #4
mov r2, sp
adds r1, r2, r0
cmp r1, #0
beq .L08024EE8
ldr r0, [sp, #0x3c]
b .L08024EE6
.L08024E22:
movs r7, #0
ldrsh r0, [r3, r7]
movs r1, #2
ldrsh r2, [r3, r1]
add r1, sp, #0x40
strh r0, [r1]
strh r2, [r1, #2]
ldr r0, [sp]
cmp r0, #3
bhi .L08024E4C
lsls r0, r0, #2
adds r0, #4
mov r2, sp
adds r1, r2, r0
cmp r1, #0
beq .L08024E46
ldr r0, [sp, #0x40]
str r0, [r1]
.L08024E46:
ldr r0, [sp]
adds r0, #1
str r0, [sp]
.L08024E4C:
movs r7, #0
ldrsh r0, [r3, r7]
movs r2, #6
ldrsh r1, [r3, r2]
add r2, sp, #0x44
subs r1, #1
strh r0, [r2]
strh r1, [r2, #2]
ldr r0, [sp]
cmp r0, #3
bhi .L08024EEE
lsls r0, r0, #2
adds r0, #4
mov r7, sp
adds r1, r7, r0
cmp r1, #0
beq .L08024EE8
ldr r0, [sp, #0x44]
b .L08024EE6
.L08024E72:
mov r0, r8
ldr r2, [r0]
movs r7, #0xa0
lsls r7, r7, #1
adds r2, r2, r7
lsls r0, r1, #0xf
lsrs r0, r0, #0x11
add r1, sp, #0x50
movs r3, #0
str r0, [sp, #0x50]
str r3, [r1, #4]
ldr r3, [r2]
mov r0, r8
movs r2, #0
@ 08024E8E bl [func_0801D73C]
bl _call_via_r3
b .L08024F68
.L08024E94:
movs r1, #4
ldrsh r0, [r3, r1]
movs r7, #2
ldrsh r2, [r3, r7]
add r1, sp, #0x48
subs r0, #1
strh r0, [r1]
strh r2, [r1, #2]
ldr r0, [sp]
cmp r0, #3
bhi .L08024EC0
lsls r0, r0, #2
adds r0, #4
mov r2, sp
adds r1, r2, r0
cmp r1, #0
beq .L08024EBA
ldr r0, [sp, #0x48]
str r0, [r1]
.L08024EBA:
ldr r0, [sp]
adds r0, #1
str r0, [sp]
.L08024EC0:
movs r7, #4
ldrsh r0, [r3, r7]
movs r2, #6
ldrsh r1, [r3, r2]
add r2, sp, #0x4c
subs r0, #1
subs r1, #1
strh r0, [r2]
strh r1, [r2, #2]
ldr r0, [sp]
cmp r0, #3
bhi .L08024EEE
lsls r0, r0, #2
adds r0, #4
mov r7, sp
adds r1, r7, r0
cmp r1, #0
beq .L08024EE8
ldr r0, [sp, #0x4c]
.L08024EE6:
str r0, [r1]
.L08024EE8:
ldr r0, [sp]
adds r0, #1
str r0, [sp]
.L08024EEE:
ldrh r2, [r5, #4]
ldr r0, [r5]
mov r8, r0
add r4, sp, #0x14
ldr r1, [r0]
adds r0, r4, #0
ldr r3, [r1, #0x34]
mov r1, r8
@ 08024EFE bl [func_08019DE8]
bl _call_via_r3
mov ip, r4
movs r6, #0
ldr r0, [sp]
add r1, sp, #4
mov sb, r1
cmp r6, r0
bhs .L08024F68
ldr r3, [sp, #0x14]
ldrh r2, [r4, #8]
str r2, [sp, #0x5c]
mov r4, sb
.L08024F18:
ldrh r0, [r4]
lsls r0, r0, #0x10
asrs r2, r0, #0x13
ldrh r0, [r4, #2]
lsls r0, r0, #0x10
asrs r0, r0, #0x13
cmp r3, #0
beq .L08024F4E
ldr r7, [sp, #0x5c]
cmp r2, r7
bhi .L08024F4E
mov r1, ip
ldrh r1, [r1, #0xa]
cmp r0, r1
bhi .L08024F4E
mov r7, ip
ldr r1, [r7, #4]
ldr r7, [sp, #0x5c]
muls r0, r7, r0
adds r0, r0, r2
cmp r1, #0
beq .L08024F48
adds r0, r1, r0
ldrb r0, [r0]
.L08024F48:
lsls r0, r0, #2
adds r0, r3, r0
b .L08024F50
.L08024F4E:
movs r0, #0
.L08024F50:
cmp r0, #0
beq .L08024F5E
ldr r1, [r0]
ldr r0, .L0802500C @ =0x0001FFFC
ands r0, r1
cmp r0, #0
bne .L08024E72
.L08024F5E:
adds r4, #4
adds r6, #1
ldr r0, [sp]
cmp r6, r0
blo .L08024F18
.L08024F68:
ldr r0, [sp]
lsls r0, r0, #2
adds r0, #4
mov r2, sp
adds r1, r2, r0
mov r0, sb
cmp r0, r1
beq .L08024F7E
.L08024F78:
adds r0, #4
cmp r0, r1
bne .L08024F78
.L08024F7E:
mov r7, sl
ldrb r0, [r7, #4]
cmp r0, #0
beq .L08024FFC
ldr r0, [r5, #0x34]
ldr r1, .L08025010 @ =0x00001C34
adds r4, r0, r1
adds r0, r4, #0
bl IsEmpty__C9ToolStack
lsls r0, r0, #0x18
cmp r0, #0
bne .L08024FBA
adds r0, r4, #0
bl GetTool__C9ToolStack
adds r1, r0, #0
add r0, sp, #0x58
strb r1, [r0]
bl GetId__C4Tool
cmp r0, #0x4e
bne .L08024FBA
ldr r0, [r5, #0x14]
ldr r3, [r0, #0x64]
adds r0, r5, #0
movs r1, #1
movs r2, #0
bl _call_via_r3
.L08024FBA:
adds r0, r4, #0
bl IsEmpty__C9ToolStack
lsls r0, r0, #0x18
cmp r0, #0
bne .L08024FFC
adds r0, r4, #0
bl GetTool__C9ToolStack
adds r1, r0, #0
mov r0, sp
adds r0, #0x59
strb r1, [r0]
bl GetId__C4Tool
cmp r0, #0x4f
bne .L08024FFC
ldr r0, [r5, #0x34]
ldr r2, .L08025014 @ =0x00001BD8
adds r0, r0, r2
bl func_0800EE0C
lsls r0, r0, #0x18
cmp r0, #0
beq .L08024FFC
ldr r0, [r5, #0x14]
movs r2, #1
rsbs r2, r2, #0
ldr r3, [r0, #0x64]
adds r0, r5, #0
movs r1, #0
bl _call_via_r3
.L08024FFC:
add sp, #0x60
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.align 2, 0
.L0802500C: .4byte 0x0001FFFC
.L08025010: .4byte 0x00001C34
.L08025014: .4byte 0x00001BD8
.syntax divided

    .align 2, 0
