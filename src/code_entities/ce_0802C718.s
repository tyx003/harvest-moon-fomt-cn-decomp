    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_0802C718 ----
.syntax unified
.align 2, 0
.globl func_0802C718
.thumb_func
func_0802C718:
push {r4, r5, r6, r7, lr}
sub sp, #0x10
adds r6, r0, #0
adds r0, #0x40
movs r1, #0
strb r1, [r0]
adds r0, #2
strb r1, [r0]
ldr r0, [r6, #0x38]
adds r0, #0x5c
bl IsEmpty__C9ToolStack
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C9AA
adds r1, r6, #0
adds r1, #0x3f
movs r0, #0xf
b .L0802CDC2
.L0802C9AA:
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
add r0, sp, #0xc
strb r1, [r0]
bl GetId__C4Tool
cmp r0, #0x50
bls .L0802C9CC
b .L0802CC8A
.L0802C9CC:
lsls r0, r0, #2
ldr r1, .L0802C9D8 @ =.L0802C9DC
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L0802C9D8: .4byte .L0802C9DC
.L0802C9DC: @ jump table
.4byte .L0802CB20 @ case 0
.4byte .L0802CB20 @ case 1
.4byte .L0802CB20 @ case 2
.4byte .L0802CB20 @ case 3
.4byte .L0802CB20 @ case 4
.4byte .L0802CB20 @ case 5
.4byte .L0802CB20 @ case 6
.4byte .L0802CB20 @ case 7
.4byte .L0802CB28 @ case 8
.4byte .L0802CB28 @ case 9
.4byte .L0802CB28 @ case 10
.4byte .L0802CB28 @ case 11
.4byte .L0802CB28 @ case 12
.4byte .L0802CB28 @ case 13
.4byte .L0802CB28 @ case 14
.4byte .L0802CB28 @ case 15
.4byte .L0802CB30 @ case 16
.4byte .L0802CB30 @ case 17
.4byte .L0802CB30 @ case 18
.4byte .L0802CB30 @ case 19
.4byte .L0802CB30 @ case 20
.4byte .L0802CB30 @ case 21
.4byte .L0802CB30 @ case 22
.4byte .L0802CB30 @ case 23
.4byte .L0802CB38 @ case 24
.4byte .L0802CB38 @ case 25
.4byte .L0802CB38 @ case 26
.4byte .L0802CB38 @ case 27
.4byte .L0802CB38 @ case 28
.4byte .L0802CB38 @ case 29
.4byte .L0802CB38 @ case 30
.4byte .L0802CB38 @ case 31
.4byte .L0802CB40 @ case 32
.4byte .L0802CB40 @ case 33
.4byte .L0802CB40 @ case 34
.4byte .L0802CB40 @ case 35
.4byte .L0802CB40 @ case 36
.4byte .L0802CB40 @ case 37
.4byte .L0802CB40 @ case 38
.4byte .L0802CB40 @ case 39
.4byte .L0802CC3A @ case 40
.4byte .L0802CC3A @ case 41
.4byte .L0802CC3A @ case 42
.4byte .L0802CC3A @ case 43
.4byte .L0802CC3A @ case 44
.4byte .L0802CC3A @ case 45
.4byte .L0802CC3A @ case 46
.4byte .L0802CC3A @ case 47
.4byte .L0802CC42 @ case 48
.4byte .L0802CC4A @ case 49
.4byte .L0802CC52 @ case 50
.4byte .L0802CC52 @ case 51
.4byte .L0802CC52 @ case 52
.4byte .L0802CC52 @ case 53
.4byte .L0802CC52 @ case 54
.4byte .L0802CC52 @ case 55
.4byte .L0802CC52 @ case 56
.4byte .L0802CC52 @ case 57
.4byte .L0802CC52 @ case 58
.4byte .L0802CC52 @ case 59
.4byte .L0802CC52 @ case 60
.4byte .L0802CC52 @ case 61
.4byte .L0802CC52 @ case 62
.4byte .L0802CC52 @ case 63
.4byte .L0802CC52 @ case 64
.4byte .L0802CC52 @ case 65
.4byte .L0802CC52 @ case 66
.4byte .L0802CC52 @ case 67
.4byte .L0802CC52 @ case 68
.4byte .L0802CC52 @ case 69
.4byte .L0802CC5A @ case 70
.4byte .L0802CC62 @ case 71
.4byte .L0802CC6A @ case 72
.4byte .L0802CC72 @ case 73
.4byte .L0802CC7A @ case 74
.4byte .L0802CC82 @ case 75
.4byte .L0802CC82 @ case 76
.4byte .L0802CC82 @ case 77
.4byte .L0802CC82 @ case 78
.4byte .L0802CC82 @ case 79
.4byte .L0802CC82 @ case 80
.L0802CB20:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #0
b .L0802CC90
.L0802CB28:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #3
b .L0802CC90
.L0802CB30:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #1
b .L0802CC90
.L0802CB38:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #4
b .L0802CC90
.L0802CB40:
movs r0, #0xa
ldrsh r5, [r6, r0]
movs r1, #0xe
ldrsh r4, [r6, r1]
adds r0, r6, #0
adds r0, #0x20
ldrb r0, [r0]
adds r1, r0, #0
cmp r0, #1
beq .L0802CB68
cmp r0, #1
bgt .L0802CB5E
cmp r0, #0
beq .L0802CB6C
b .L0802CB76
.L0802CB5E:
cmp r1, #2
beq .L0802CB70
cmp r1, #3
beq .L0802CB74
b .L0802CB76
.L0802CB68:
subs r4, #0x10
b .L0802CB76
.L0802CB6C:
adds r4, #0x10
b .L0802CB76
.L0802CB70:
subs r5, #0x10
b .L0802CB76
.L0802CB74:
adds r5, #0x10
.L0802CB76:
ldrh r2, [r6, #4]
ldr r7, [r6]
ldr r1, [r7]
mov r0, sp
ldr r3, [r1, #0x34]
adds r1, r7, #0
bl _call_via_r3
mov r1, sp
asrs r5, r5, #3
asrs r3, r4, #3
ldr r2, [sp]
ldrh r0, [r1, #8]
cmp r2, #0
beq .L0802CBB6
cmp r5, r0
bhi .L0802CBB6
ldrh r1, [r1, #0xa]
cmp r3, r1
bhi .L0802CBB6
ldr r1, [sp, #4]
muls r0, r3, r0
adds r0, r0, r5
cmp r1, #0
beq .L0802CBAC
adds r0, r1, r0
ldrb r0, [r0]
.L0802CBAC:
lsls r0, r0, #2
adds r0, r2, r0
b .L0802CBB8
.L0802CBB2:
ldr r0, [r4]
b .L0802CC18
.L0802CBB6:
movs r0, #0
.L0802CBB8:
cmp r0, #0
beq .L0802CC20
ldr r0, [r0]
lsls r0, r0, #0x1e
cmp r0, #0
bge .L0802CC20
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0x1b
strb r0, [r1]
adds r1, #3
movs r0, #0xf
strb r0, [r1]
ldr r4, [r6, #0x14]
movs r5, #2
rsbs r5, r5, #0
adds r0, r6, #0
bl func_080258A4
adds r2, r0, #0
ldr r3, [r4, #0x64]
adds r0, r6, #0
adds r1, r5, #0
bl _call_via_r3
ldr r0, [r7]
movs r1, #0xa6
lsls r1, r1, #1
adds r0, r0, r1
ldr r1, [r0]
adds r0, r7, #0
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802CC14
.L0802CC02:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802CBB2
adds r4, #4
cmp r4, r5
bne .L0802CC02
.L0802CC14:
subs r0, r5, #4
ldr r0, [r0]
.L0802CC18:
movs r1, #0x92
bl func_08008B74
b .L0802CDC4
.L0802CC20:
ldr r0, [r6, #0x38]
bl func_0800E92C
cmp r0, #0
beq .L0802CC32
adds r1, r6, #0
adds r1, #0x3f
movs r0, #2
b .L0802CC90
.L0802CC32:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #0xf
b .L0802CDC2
.L0802CC3A:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #5
b .L0802CC90
.L0802CC42:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #6
b .L0802CC90
.L0802CC4A:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #7
b .L0802CC90
.L0802CC52:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #8
b .L0802CC90
.L0802CC5A:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #9
b .L0802CC90
.L0802CC62:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #0xa
b .L0802CC90
.L0802CC6A:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #0xb
b .L0802CC90
.L0802CC72:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #0xc
b .L0802CC90
.L0802CC7A:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #0xd
b .L0802CC90
.L0802CC82:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #0xe
b .L0802CC90
.L0802CC8A:
adds r1, r6, #0
adds r1, #0x3f
movs r0, #0xf
.L0802CC90:
strb r0, [r1]
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #0xd
strb r1, [r0]
bl GetId__C4Tool
cmp r0, #0x2f
bls .L0802CCB6
b .L0802CDBC
.L0802CCB6:
lsls r0, r0, #2
ldr r1, .L0802CCC0 @ =.L0802CCC4
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L0802CCC0: .4byte .L0802CCC4
.L0802CCC4: @ jump table
.4byte .L0802CD84 @ case 0
.4byte .L0802CD8C @ case 1
.4byte .L0802CD94 @ case 2
.4byte .L0802CD9C @ case 3
.4byte .L0802CDA4 @ case 4
.4byte .L0802CDAC @ case 5
.4byte .L0802CDAC @ case 6
.4byte .L0802CDB4 @ case 7
.4byte .L0802CD84 @ case 8
.4byte .L0802CD8C @ case 9
.4byte .L0802CD94 @ case 10
.4byte .L0802CD9C @ case 11
.4byte .L0802CDA4 @ case 12
.4byte .L0802CDAC @ case 13
.4byte .L0802CDAC @ case 14
.4byte .L0802CDB4 @ case 15
.4byte .L0802CD84 @ case 16
.4byte .L0802CD8C @ case 17
.4byte .L0802CD94 @ case 18
.4byte .L0802CD9C @ case 19
.4byte .L0802CDA4 @ case 20
.4byte .L0802CDAC @ case 21
.4byte .L0802CDAC @ case 22
.4byte .L0802CDB4 @ case 23
.4byte .L0802CD84 @ case 24
.4byte .L0802CD8C @ case 25
.4byte .L0802CD94 @ case 26
.4byte .L0802CD9C @ case 27
.4byte .L0802CDA4 @ case 28
.4byte .L0802CDAC @ case 29
.4byte .L0802CDAC @ case 30
.4byte .L0802CDB4 @ case 31
.4byte .L0802CD84 @ case 32
.4byte .L0802CD8C @ case 33
.4byte .L0802CD94 @ case 34
.4byte .L0802CD9C @ case 35
.4byte .L0802CDA4 @ case 36
.4byte .L0802CDAC @ case 37
.4byte .L0802CDAC @ case 38
.4byte .L0802CDB4 @ case 39
.4byte .L0802CD84 @ case 40
.4byte .L0802CD8C @ case 41
.4byte .L0802CD94 @ case 42
.4byte .L0802CD9C @ case 43
.4byte .L0802CDA4 @ case 44
.4byte .L0802CDAC @ case 45
.4byte .L0802CDAC @ case 46
.4byte .L0802CDB4 @ case 47
.L0802CD84:
adds r1, r6, #0
adds r1, #0x41
movs r0, #1
b .L0802CDC2
.L0802CD8C:
adds r1, r6, #0
adds r1, #0x41
movs r0, #2
b .L0802CDC2
.L0802CD94:
adds r1, r6, #0
adds r1, #0x41
movs r0, #3
b .L0802CDC2
.L0802CD9C:
adds r1, r6, #0
adds r1, #0x41
movs r0, #4
b .L0802CDC2
.L0802CDA4:
adds r1, r6, #0
adds r1, #0x41
movs r0, #5
b .L0802CDC2
.L0802CDAC:
adds r1, r6, #0
adds r1, #0x41
movs r0, #6
b .L0802CDC2
.L0802CDB4:
adds r1, r6, #0
adds r1, #0x41
movs r0, #7
b .L0802CDC2
.L0802CDBC:
adds r1, r6, #0
adds r1, #0x41
movs r0, #0
.L0802CDC2:
strb r0, [r1]
.L0802CDC4:
add sp, #0x10
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.syntax divided

    @ ---- func_0802CB60 ----
.syntax unified
.align 2, 0
.globl func_0802CB60
.thumb_func
func_0802CB60:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x80
adds r7, r0, #0
adds r1, r7, #0
adds r1, #0xb3
ldrb r0, [r1]
cmp r0, #0
beq .L0802CE22
subs r0, #1
strb r0, [r1]
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802CE14
movs r4, #0x2b
.L0802CDF0:
ldr r0, [r7]
ldr r1, [r0]
ldr r2, [r1, #0x40]
adds r1, r4, #0
bl _call_via_r2
adds r2, r0, #0
cmp r2, #0
beq .L0802CE0C
ldr r0, [r2, #0x14]
ldr r1, [r0, #0x40]
adds r0, r2, #0
bl _call_via_r1
.L0802CE0C:
adds r4, #1
cmp r4, #0x45
bls .L0802CDF0
b .L0802CE30
.L0802CE14:
adds r1, r7, #0
adds r1, #0xb4
ldrb r0, [r1]
cmp r0, #0x59
bhi .L0802CE30
adds r0, #1
b .L0802CE2E
.L0802CE22:
adds r1, r7, #0
adds r1, #0xb4
ldrb r0, [r1]
cmp r0, #0
beq .L0802CE30
subs r0, #1
.L0802CE2E:
strb r0, [r1]
.L0802CE30:
ldr r0, [r7]
str r0, [sp, #0x54]
ldrh r1, [r7, #4]
str r1, [sp, #0x58]
ldr r0, [r7, #0x18]
cmp r0, #0
bne .L0802CE46
ldr r1, [r7, #0x1c]
cmp r1, #0
bne .L0802CE46
b .L0802CFEA
.L0802CE46:
adds r0, r7, #0
adds r0, #0x3c
ldrb r0, [r0]
cmp r0, #0x2c
bne .L0802CE52
b .L0802CFEA
.L0802CE52:
cmp r0, #0x35
bne .L0802CE58
b .L0802CFEA
.L0802CE58:
ldr r1, [r7, #0x14]
add r0, sp, #0xc
ldr r2, [r1, #0xc]
adds r1, r7, #0
bl _call_via_r2
ldr r0, [sp, #0xc]
ldr r1, [sp, #0x10]
str r0, [sp, #0x14]
str r1, [sp, #0x18]
add r2, sp, #0x14
mov sb, r2
ldr r0, [r7, #0x14]
ldr r1, [r0, #0x40]
adds r0, r7, #0
bl _call_via_r1
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
lsrs r0, r0, #0x18
str r0, [sp, #0x5c]
adds r0, r7, #0
adds r0, #0x20
ldrb r0, [r0]
str r0, [sp, #0x60]
adds r0, r7, #0
adds r0, #0xb4
ldrb r0, [r0]
str r0, [sp, #0x64]
movs r4, #0x1a
ldrsh r3, [r7, r4]
movs r5, #0x1e
ldrsh r4, [r7, r5]
mov r6, sb
movs r1, #0
ldrsh r0, [r6, r1]
movs r5, #2
ldrsh r2, [r6, r5]
movs r1, #4
ldrsh r5, [r6, r1]
movs r1, #6
ldrsh r6, [r6, r1]
mov r8, r6
add r1, sp, #0x1c
adds r0, r3, r0
strh r0, [r1]
adds r2, r4, r2
strh r2, [r1, #2]
adds r3, r3, r5
strh r3, [r1, #4]
add r4, r8
strh r4, [r1, #6]
ldr r0, [sp, #0x1c]
ldr r1, [sp, #0x20]
str r0, [sp, #0x24]
str r1, [sp, #0x28]
add r2, sp, #0x24
mov sl, r2
adds r0, r7, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #2
beq .L0802CEE8
movs r3, #0x3c
str r3, [sp, #0x68]
ldr r4, .L0802CEE4 @ =gUnk_080F0E88
str r4, [sp, #0x6c]
b .L0802CEF0
.align 2, 0
.L0802CEE4: .4byte gUnk_080F0E88
.L0802CEE8:
movs r5, #0x15
str r5, [sp, #0x68]
ldr r6, .L0802D010 @ =gUnk_080F0F78
str r6, [sp, #0x6c]
.L0802CEF0:
movs r0, #0
str r0, [sp, #0x70]
ldr r1, [sp, #0x68]
cmp r0, r1
bhs .L0802CFEA
add r2, sp, #0x34
mov r8, r2
.L0802CEFE:
ldr r3, [sp, #0x70]
lsls r0, r3, #2
ldr r4, [sp, #0x6c]
adds r0, r0, r4
ldr r0, [r0]
str r0, [sp, #0x74]
ldr r5, [sp, #0x54]
ldr r0, [r5]
ldr r2, [r0, #0x40]
adds r0, r5, #0
ldr r1, [sp, #0x74]
bl _call_via_r2
adds r3, r0, #0
str r3, [sp, #0x78]
cmp r3, #0
beq .L0802CFDE
ldrh r0, [r3, #4]
ldr r6, [sp, #0x58]
cmp r0, r6
bne .L0802CFDE
ldr r1, [r3, #0x14]
add r0, sp, #0x2c
ldr r2, [r1, #0xc]
adds r1, r3, #0
bl _call_via_r2
ldr r0, [sp, #0x2c]
ldr r1, [sp, #0x30]
str r0, [sp, #0x34]
str r1, [sp, #0x38]
mov r0, r8
movs r1, #0
ldrsh r0, [r0, r1]
mov ip, r0
mov r2, sb
movs r3, #4
ldrsh r1, [r2, r3]
subs r1, r0, r1
movs r4, #0
ldrsh r0, [r2, r4]
mov r5, r8
movs r6, #4
ldrsh r4, [r5, r6]
subs r0, r0, r4
ands r1, r0
movs r2, #2
ldrsh r0, [r5, r2]
str r0, [sp, #0x7c]
mov r3, sb
movs r5, #6
ldrsh r0, [r3, r5]
ldr r6, [sp, #0x7c]
subs r0, r6, r0
ands r1, r0
movs r2, #2
ldrsh r0, [r3, r2]
mov r5, r8
movs r6, #6
ldrsh r3, [r5, r6]
subs r0, r0, r3
ands r1, r0
lsrs r2, r1, #0x1f
cmp r2, #0
bne .L0802CFDE
mov r0, sl
movs r5, #4
ldrsh r1, [r0, r5]
mov r6, ip
subs r1, r6, r1
movs r5, #0
ldrsh r0, [r0, r5]
subs r0, r0, r4
ands r1, r0
mov r6, sl
movs r4, #6
ldrsh r0, [r6, r4]
ldr r5, [sp, #0x7c]
subs r0, r5, r0
ands r1, r0
movs r4, #2
ldrsh r0, [r6, r4]
subs r0, r0, r3
ands r1, r0
cmp r1, #0
bge .L0802CFDE
str r2, [r7, #0x18]
str r2, [r7, #0x1c]
ldr r5, [sp, #0x5c]
cmp r5, #0
beq .L0802CFDE
movs r1, #0
ldr r0, [sp, #0x74]
subs r0, #0x2b
cmp r0, #0x1a
bhi .L0802CFC0
movs r1, #1
.L0802CFC0:
cmp r1, #0
beq .L0802CFDE
ldr r6, [sp, #0x78]
ldr r0, [r6, #0x14]
adds r0, #0x84
ldr r3, [r0]
adds r0, r6, #0
ldr r1, [sp, #0x60]
ldr r2, [sp, #0x64]
bl _call_via_r3
adds r1, r7, #0
adds r1, #0xb3
movs r0, #8
strb r0, [r1]
.L0802CFDE:
ldr r0, [sp, #0x70]
adds r0, #1
str r0, [sp, #0x70]
ldr r1, [sp, #0x68]
cmp r0, r1
blo .L0802CEFE
.L0802CFEA:
ldr r0, [r7, #0x18]
ldr r1, [r7, #0x1c]
cmp r0, #0
bne .L0802CFF8
cmp r1, #0
bne .L0802CFF8
b .L0802D148
.L0802CFF8:
ldr r5, [r7, #8]
ldr r6, [r7, #0xc]
adds r0, r0, r5
mov r8, r0
adds r1, r1, r6
mov sb, r1
cmp r0, #0
bge .L0802D014
movs r2, #0
mov r8, r2
b .L0802D02A
.align 2, 0
.L0802D010: .4byte gUnk_080F0F78
.L0802D014:
ldr r3, [sp, #0x54]
ldr r0, [r3]
ldr r2, [r0, #0x2c]
adds r0, r3, #0
ldr r1, [sp, #0x58]
bl _call_via_r2
lsls r0, r0, #0x10
cmp r8, r0
ble .L0802D02A
mov r8, r0
.L0802D02A:
mov r4, sb
cmp r4, #0
bge .L0802D034
movs r0, #0
b .L0802D048
.L0802D034:
ldr r1, [sp, #0x54]
ldr r0, [r1]
ldr r2, [r0, #0x30]
adds r0, r1, #0
ldr r1, [sp, #0x58]
bl _call_via_r2
lsls r0, r0, #0x10
cmp sb, r0
ble .L0802D04A
.L0802D048:
mov sb, r0
.L0802D04A:
adds r0, r7, #0
adds r0, #0x3c
ldrb r0, [r0]
subs r0, #0x2c
lsls r0, r0, #0x18
lsrs r0, r0, #0x18
cmp r0, #1
bls .L0802D0DA
ldr r4, [sp, #0x54]
ldr r1, [r4]
mov r0, sp
ldr r3, [r1, #0x34]
adds r1, r4, #0
ldr r2, [sp, #0x58]
bl _call_via_r3
ldr r1, [r7, #0x14]
add r0, sp, #0x3c
ldr r2, [r1, #0xc]
adds r1, r7, #0
bl _call_via_r2
ldr r0, [sp, #0x3c]
ldr r1, [sp, #0x40]
str r0, [sp, #0x44]
str r1, [sp, #0x48]
add r4, sp, #0x44
mov r0, sp
adds r1, r4, #0
bl func_080ABAA8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802D098
mov r5, r8
str r5, [r7, #8]
mov r6, sb
str r6, [r7, #0xc]
b .L0802D122
.L0802D098:
mov r0, r8
asrs r1, r0, #0x10
asrs r0, r5, #0x10
subs r5, r1, r0
mov r2, sb
asrs r1, r2, #0x10
asrs r0, r6, #0x10
subs r6, r1, r0
movs r3, #0
ldrsh r0, [r4, r3]
movs r1, #2
ldrsh r2, [r4, r1]
movs r1, #4
ldrsh r3, [r4, r1]
movs r1, #6
ldrsh r4, [r4, r1]
add r1, sp, #0x4c
adds r0, r5, r0
strh r0, [r1]
adds r2, r6, r2
strh r2, [r1, #2]
adds r3, r5, r3
strh r3, [r1, #4]
adds r4, r6, r4
strh r4, [r1, #6]
mov r0, sp
bl func_080ABAA8
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802D0E4
.L0802D0DA:
mov r2, r8
str r2, [r7, #8]
mov r3, sb
str r3, [r7, #0xc]
b .L0802D122
.L0802D0E4:
cmp r5, #0
ble .L0802D0F4
adds r0, r7, #0
movs r1, #3
adds r2, r5, #0
bl func_08025100
b .L0802D122
.L0802D0F4:
cmp r5, #0
bge .L0802D104
rsbs r2, r5, #0
adds r0, r7, #0
movs r1, #2
bl func_08025100
b .L0802D122
.L0802D104:
cmp r6, #0
ble .L0802D114
adds r0, r7, #0
movs r1, #0
adds r2, r6, #0
bl func_08025100
b .L0802D122
.L0802D114:
cmp r6, #0
bge .L0802D122
rsbs r2, r6, #0
adds r0, r7, #0
movs r1, #1
bl func_08025100
.L0802D122:
ldr r0, [r7, #0x14]
ldr r1, [r0, #0x40]
adds r0, r7, #0
bl _call_via_r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802D148
ldr r4, [sp, #0x54]
ldr r0, [r4]
ldr r2, [r0, #0x40]
adds r0, r4, #0
movs r1, #0x2c
bl _call_via_r2
ldr r1, [r7, #8]
str r1, [r0, #8]
ldr r1, [r7, #0xc]
str r1, [r0, #0xc]
.L0802D148:
add sp, #0x80
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.syntax divided

    @ ---- func_0802CEEC ----
.syntax unified
.align 2, 0
.globl func_0802CEEC
.thumb_func
func_0802CEEC:
push {r4, r5, r6, lr}
sub sp, #8
adds r5, r0, #0
movs r6, #0xc9
lsls r6, r6, #1
adds r0, #0x7c
ldr r1, .L0802D17C @ =0x0000FFFF
strh r1, [r0]
subs r0, #0x40
ldrb r0, [r0]
cmp r0, #0x39
bls .L0802D172
b .L0802D590
.L0802D172:
lsls r0, r0, #2
ldr r1, .L0802D180 @ =.L0802D184
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L0802D17C: .4byte 0x0000FFFF
.L0802D180: .4byte .L0802D184
.L0802D184: @ jump table
.4byte .L0802D26C @ case 0
.4byte .L0802D346 @ case 1
.4byte .L0802D2E0 @ case 2
.4byte .L0802D346 @ case 3
.4byte .L0802D330 @ case 4
.4byte .L0802D346 @ case 5
.4byte .L0802D466 @ case 6
.4byte .L0802D472 @ case 7
.4byte .L0802D582 @ case 8
.4byte .L0802D37E @ case 9
.4byte .L0802D566 @ case 10
.4byte .L0802D364 @ case 11
.4byte .L0802D364 @ case 12
.4byte .L0802D35E @ case 13
.4byte .L0802D364 @ case 14
.4byte .L0802D36A @ case 15
.4byte .L0802D36E @ case 16
.4byte .L0802D554 @ case 17
.4byte .L0802D560 @ case 18
.4byte .L0802D372 @ case 19
.4byte .L0802D378 @ case 20
.4byte .L0802D566 @ case 21
.4byte .L0802D45A @ case 22
.4byte .L0802D460 @ case 23
.4byte .L0802D46C @ case 24
.4byte .L0802D3CC @ case 25
.4byte .L0802D3CC @ case 26
.4byte .L0802D39E @ case 27
.4byte .L0802D3BC @ case 28
.4byte .L0802D3BC @ case 29
.4byte .L0802D3FC @ case 30
.4byte .L0802D416 @ case 31
.4byte .L0802D432 @ case 32
.4byte .L0802D554 @ case 33
.4byte .L0802D4BC @ case 34
.4byte .L0802D4D8 @ case 35
.4byte .L0802D4F0 @ case 36
.4byte .L0802D4F6 @ case 37
.4byte .L0802D4FC @ case 38
.4byte .L0802D500 @ case 39
.4byte .L0802D504 @ case 40
.4byte .L0802D50A @ case 41
.4byte .L0802D510 @ case 42
.4byte .L0802D510 @ case 43
.4byte .L0802D516 @ case 44
.4byte .L0802D52C @ case 45
.4byte .L0802D550 @ case 46
.4byte .L0802D566 @ case 47
.4byte .L0802D55A @ case 48
.4byte .L0802D554 @ case 49
.4byte .L0802D55A @ case 50
.4byte .L0802D560 @ case 51
.4byte .L0802D566 @ case 52
.4byte .L0802D56A @ case 53
.4byte .L0802D554 @ case 54
.4byte .L0802D554 @ case 55
.4byte .L0802D55A @ case 56
.4byte .L0802D55A @ case 57
.L0802D26C:
ldr r0, [r5, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802D29E
adds r0, r5, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L0802D286
b .L0802D57C
.L0802D286:
cmp r0, #1
bgt .L0802D292
cmp r0, #0
bne .L0802D290
b .L0802D55A
.L0802D290:
b .L0802D590
.L0802D292:
cmp r0, #2
beq .L0802D298
b .L0802D590
.L0802D298:
movs r6, #0xa7
lsls r6, r6, #1
b .L0802D590
.L0802D29E:
adds r0, r5, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L0802D2BA
cmp r0, #1
bgt .L0802D2B4
cmp r0, #0
bne .L0802D2B2
b .L0802D3CC
.L0802D2B2:
b .L0802D590
.L0802D2B4:
cmp r0, #2
beq .L0802D2CC
b .L0802D590
.L0802D2BA:
adds r0, r5, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L0802D2DC
adds r1, #0x94
b .L0802D2DC
.L0802D2CC:
adds r0, r5, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L0802D2DC
adds r1, #0x2c
.L0802D2DC:
adds r6, r1, #0
b .L0802D590
.L0802D2E0:
ldr r0, [r5, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802D2F0
b .L0802D55A
.L0802D2F0:
adds r0, r5, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L0802D3CC
cmp r3, #0
blt .L0802D3CC
ldr r2, .L0802D32C @ =gUnk_080F0FCC
adds r1, r5, #0
adds r1, #0x40
lsls r0, r3, #3
subs r0, r0, r3
ldrb r1, [r1]
adds r0, r0, r1
lsls r0, r0, #1
adds r0, r0, r2
ldrh r6, [r0]
ldr r4, [r5, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
mov r1, sp
strb r0, [r1]
mov r0, sp
b .L0802D44E
.align 2, 0
.L0802D32C: .4byte gUnk_080F0FCC
.L0802D330:
ldr r0, [r5, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r6, #0xc9
lsls r6, r6, #1
cmp r0, #0
beq .L0802D344
b .L0802D590
.L0802D344:
b .L0802D55A
.L0802D346:
ldr r0, [r5, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r6, #0xc9
lsls r6, r6, #1
cmp r0, #0
beq .L0802D35A
b .L0802D590
.L0802D35A:
subs r6, #0x40
b .L0802D590
.L0802D35E:
movs r6, #0x9b
lsls r6, r6, #1
b .L0802D590
.L0802D364:
movs r6, #0xcf
lsls r6, r6, #1
b .L0802D590
.L0802D36A:
movs r6, #0x4e
b .L0802D590
.L0802D36E:
movs r6, #0x46
b .L0802D590
.L0802D372:
movs r6, #0x9f
lsls r6, r6, #1
b .L0802D590
.L0802D378:
movs r6, #0xa1
lsls r6, r6, #1
b .L0802D590
.L0802D37E:
adds r0, r5, #0
adds r0, #0x44
ldrh r6, [r0]
ldr r4, [r5, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #1
b .L0802D44C
.L0802D39E:
movs r6, #0xf5
lsls r6, r6, #1
ldr r4, [r5, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #2
b .L0802D44C
.L0802D3BC:
adds r2, r5, #0
adds r2, #0x4e
adds r1, r5, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L0802D3D2
.L0802D3CC:
movs r6, #0xc9
lsls r6, r6, #1
b .L0802D590
.L0802D3D2:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r6, #0xc1
lsls r6, r6, #1
cmp r0, #1
bne .L0802D3E2
adds r6, #4
.L0802D3E2:
ldr r4, [r5, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #3
b .L0802D44C
.L0802D3FC:
movs r6, #0x76
ldr r4, [r5, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
add r0, sp, #4
b .L0802D44C
.L0802D416:
movs r6, #0x6e
ldr r4, [r5, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #5
b .L0802D44C
.L0802D432:
movs r6, #0x72
ldr r4, [r5, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #6
.L0802D44C:
strb r1, [r0]
.L0802D44E:
bl GetIconId__C4Tool
adds r1, r5, #0
adds r1, #0x7c
strh r0, [r1]
b .L0802D590
.L0802D45A:
movs r6, #0xfd
lsls r6, r6, #1
b .L0802D590
.L0802D460:
movs r6, #0xcb
lsls r6, r6, #1
b .L0802D590
.L0802D466:
movs r6, #0x89
lsls r6, r6, #1
b .L0802D590
.L0802D46C:
movs r6, #0x8b
lsls r6, r6, #1
b .L0802D590
.L0802D472:
ldr r0, [r5]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
adds r0, r5, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L0802D4A4
cmp r0, #1
bgt .L0802D494
cmp r0, #0
beq .L0802D49A
b .L0802D590
.L0802D494:
cmp r0, #2
beq .L0802D4B0
b .L0802D590
.L0802D49A:
movs r6, #0xea
ldr r1, .L0802D4A0 @ =0x0000077A
b .L0802D53E
.align 2, 0
.L0802D4A0: .4byte 0x0000077A
.L0802D4A4:
movs r6, #0xee
ldr r1, .L0802D4AC @ =0x0000077E
b .L0802D53E
.align 2, 0
.L0802D4AC: .4byte 0x0000077E
.L0802D4B0:
movs r6, #0xe6
ldr r1, .L0802D4B8 @ =0x00000782
b .L0802D53E
.align 2, 0
.L0802D4B8: .4byte 0x00000782
.L0802D4BC:
movs r6, #0xad
lsls r6, r6, #1
ldr r0, [r5]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L0802D4D4 @ =0x0000077A
b .L0802D53E
.align 2, 0
.L0802D4D4: .4byte 0x0000077A
.L0802D4D8:
movs r6, #0x9a
ldr r0, [r5]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L0802D4EC @ =0x0000077A
b .L0802D53E
.align 2, 0
.L0802D4EC: .4byte 0x0000077A
.L0802D4F0:
movs r6, #0x83
lsls r6, r6, #1
b .L0802D590
.L0802D4F6:
movs r6, #0x81
lsls r6, r6, #1
b .L0802D590
.L0802D4FC:
movs r6, #0xfe
b .L0802D590
.L0802D500:
movs r6, #0xfa
b .L0802D590
.L0802D504:
movs r6, #0x91
lsls r6, r6, #1
b .L0802D590
.L0802D50A:
movs r6, #0x8f
lsls r6, r6, #1
b .L0802D590
.L0802D510:
movs r6, #0x8d
lsls r6, r6, #1
b .L0802D590
.L0802D516:
ldr r0, [r5, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r6, #0xa5
lsls r6, r6, #1
cmp r0, #0
beq .L0802D590
subs r6, #0x40
b .L0802D590
.L0802D52C:
movs r6, #0xe2
ldr r0, [r5]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L0802D54C @ =0x00000792
.L0802D53E:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L0802D590
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L0802D590
.align 2, 0
.L0802D54C: .4byte 0x00000792
.L0802D550:
movs r6, #0x3e
b .L0802D590
.L0802D554:
movs r6, #0xa3
lsls r6, r6, #1
b .L0802D590
.L0802D55A:
movs r6, #0xa9
lsls r6, r6, #1
b .L0802D590
.L0802D560:
movs r6, #0x9d
lsls r6, r6, #1
b .L0802D590
.L0802D566:
movs r6, #0x42
b .L0802D590
.L0802D56A:
ldr r0, [r5, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r6, #0xe3
lsls r6, r6, #1
cmp r0, #0
bne .L0802D590
.L0802D57C:
movs r6, #0xab
lsls r6, r6, #1
b .L0802D590
.L0802D582:
adds r0, r5, #0
adds r0, #0x3d
ldrb r0, [r0]
movs r6, #0xf6
cmp r0, #0
beq .L0802D590
movs r6, #0xf2
.L0802D590:
adds r0, r6, #0
add sp, #8
pop {r4, r5, r6}
pop {r1}
bx r1
.align 2, 0
.syntax divided

    @ ---- func_0802D330 ----
.syntax unified
.align 2, 0
.globl func_0802D330
.thumb_func
func_0802D330:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x20
adds r6, r0, #0
movs r2, #0
str r2, [sp, #0x1c]
mov r8, r2
cmp r1, #0
beq .L0802D5BC
ldrh r0, [r1]
str r0, [sp, #0x1c]
ldrh r1, [r1, #4]
mov r8, r1
.L0802D5BC:
adds r0, r6, #0
adds r0, #0x3e
strb r2, [r0]
adds r1, r6, #0
adds r1, #0xc3
ldrb r2, [r1]
adds r7, r0, #0
mov sl, r1
movs r0, #0x20
adds r0, r0, r6
mov sb, r0
cmp r2, #0
beq .L0802D5D8
b .L0802D71C
.L0802D5D8:
movs r0, #1
mov r1, r8
ands r0, r1
cmp r0, #0
bne .L0802D5E4
b .L0802D71C
.L0802D5E4:
mov r0, sp
adds r1, r6, #0
bl GetLocation__C7AEntity
mov r2, sb
ldrb r0, [r2]
cmp r0, #1
beq .L0802D608
cmp r0, #1
bgt .L0802D5FE
cmp r0, #0
beq .L0802D62C
b .L0802D68E
.L0802D5FE:
cmp r0, #2
beq .L0802D670
cmp r0, #3
beq .L0802D67A
b .L0802D68E
.L0802D608:
mov r3, sp
mov r0, sp
ldrb r4, [r0, #3]
lsrs r2, r4, #2
ldrh r1, [r0, #4]
ldr r5, .L0802D624 @ =0x000003FF
ands r1, r5
lsls r1, r1, #6
orrs r1, r2
lsls r1, r1, #0x10
ldr r0, .L0802D628 @ =0xFFF00000
adds r1, r1, r0
b .L0802D646
.align 2, 0
.L0802D624: .4byte 0x000003FF
.L0802D628: .4byte 0xFFF00000
.L0802D62C:
mov r3, sp
mov r0, sp
ldrb r4, [r0, #3]
lsrs r2, r4, #2
ldrh r1, [r0, #4]
ldr r5, .L0802D668 @ =0x000003FF
ands r1, r5
lsls r1, r1, #6
orrs r1, r2
lsls r1, r1, #0x10
movs r2, #0x80
lsls r2, r2, #0xd
adds r1, r1, r2
.L0802D646:
lsrs r2, r1, #0x10
movs r0, #0x3f
ands r2, r0
lsls r2, r2, #2
movs r0, #3
ands r0, r4
orrs r0, r2
strb r0, [r3, #3]
lsrs r1, r1, #0x16
ands r1, r5
ldrh r2, [r3, #4]
ldr r0, .L0802D66C @ =0xFFFFFC00
ands r0, r2
orrs r0, r1
strh r0, [r3, #4]
b .L0802D68E
.align 2, 0
.L0802D668: .4byte 0x000003FF
.L0802D66C: .4byte 0xFFFFFC00
.L0802D670:
ldr r0, [sp]
lsls r1, r0, #6
asrs r1, r1, #0x10
subs r1, #0x10
b .L0802D682
.L0802D67A:
ldr r0, [sp]
lsls r1, r0, #6
asrs r1, r1, #0x10
adds r1, #0x10
.L0802D682:
lsls r1, r1, #0x10
lsrs r1, r1, #6
ldr r2, .L0802D6E0 @ =0xFC0003FF
ands r2, r0
orrs r2, r1
str r2, [sp]
.L0802D68E:
ldrh r2, [r6, #4]
ldr r1, [r6]
add r4, sp, #8
ldr r3, [r1]
adds r0, r4, #0
ldr r3, [r3, #0x34]
bl _call_via_r3
ldr r0, [sp]
lsls r0, r0, #6
asrs r5, r0, #0x13
mov r0, sp
ldrb r2, [r0, #3]
lsrs r2, r2, #2
ldrh r0, [r0, #4]
ldr r1, .L0802D6E4 @ =0x000003FF
ands r0, r1
lsls r0, r0, #6
orrs r0, r2
lsls r0, r0, #0x10
asrs r3, r0, #0x13
ldr r2, [sp, #8]
ldrh r0, [r4, #8]
cmp r2, #0
beq .L0802D6E8
cmp r5, r0
bhi .L0802D6E8
ldrh r1, [r4, #0xa]
cmp r3, r1
bhi .L0802D6E8
ldr r1, [r4, #4]
muls r0, r3, r0
adds r0, r0, r5
cmp r1, #0
beq .L0802D6D8
adds r0, r1, r0
ldrb r0, [r0]
.L0802D6D8:
lsls r0, r0, #2
adds r0, r2, r0
adds r2, r0, #0
b .L0802D6EA
.align 2, 0
.L0802D6E0: .4byte 0xFC0003FF
.L0802D6E4: .4byte 0x000003FF
.L0802D6E8:
movs r2, #0
.L0802D6EA:
cmp r2, #0
beq .L0802D71C
ldrh r1, [r2, #2]
ldr r0, .L0802D718 @ =0x0000FFFE
ands r0, r1
cmp r0, #0
beq .L0802D71C
ldr r0, [r6]
ldr r3, [r0]
movs r1, #0xa0
lsls r1, r1, #1
adds r3, r3, r1
ldr r2, [r2]
lsrs r2, r2, #0x11
add r1, sp, #0x14
movs r4, #0
str r2, [sp, #0x14]
str r4, [r1, #4]
ldr r3, [r3]
movs r2, #0
bl _call_via_r3
b .L0802D832
.align 2, 0
.L0802D718: .4byte 0x0000FFFE
.L0802D71C:
movs r3, #0
movs r5, #0
mov r2, sb
ldrb r4, [r2]
mov r1, sl
ldrb r0, [r1]
cmp r0, #0
bne .L0802D736
movs r0, #3
mov r2, r8
ands r2, r0
cmp r2, #0
beq .L0802D740
.L0802D736:
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0x23
strb r0, [r1]
b .L0802D7F8
.L0802D740:
ldr r1, [sp, #0x1c]
lsls r2, r1, #0x19
lsrs r2, r2, #0x1f
lsls r0, r1, #0x18
lsrs r0, r0, #0x1f
orrs r2, r0
lsls r0, r1, #0x1a
lsrs r0, r0, #0x1f
orrs r0, r2
lsls r2, r1, #0x1b
lsrs r2, r2, #0x1f
orrs r2, r0
lsls r1, r1, #0x17
lsrs r1, r1, #0x1f
orrs r1, r2
cmp r1, #0
beq .L0802D7F8
add r1, sp, #0x1c
ldrb r2, [r1]
movs r0, #0x20
ands r0, r2
cmp r0, #0
beq .L0802D772
movs r4, #2
b .L0802D794
.L0802D772:
movs r0, #0x10
ands r0, r2
cmp r0, #0
beq .L0802D77E
movs r4, #3
b .L0802D794
.L0802D77E:
movs r0, #0x40
ands r0, r2
cmp r0, #0
beq .L0802D78A
movs r4, #1
b .L0802D794
.L0802D78A:
movs r0, #0x80
ands r0, r2
cmp r0, #0
beq .L0802D794
movs r4, #0
.L0802D794:
cmp r4, #1
beq .L0802D7B4
cmp r4, #1
bgt .L0802D7A2
cmp r4, #0
beq .L0802D7B8
b .L0802D7BA
.L0802D7A2:
cmp r4, #2
beq .L0802D7AC
cmp r4, #3
beq .L0802D7B0
b .L0802D7BA
.L0802D7AC:
movs r3, #0xfe
b .L0802D7BA
.L0802D7B0:
movs r3, #2
b .L0802D7BA
.L0802D7B4:
movs r5, #0xfe
b .L0802D7BA
.L0802D7B8:
movs r5, #2
.L0802D7BA:
ldr r0, [r6, #0x34]
ldr r2, .L0802D7D8 @ =0x00002210
adds r0, r0, r2
ldrb r0, [r0]
lsls r0, r0, #0x1f
cmp r0, #0
bne .L0802D7DC
ldrb r1, [r1, #1]
movs r2, #1
adds r0, r2, #0
ands r0, r1
cmp r0, #0
beq .L0802D7F6
b .L0802D7E8
.align 2, 0
.L0802D7D8: .4byte 0x00002210
.L0802D7DC:
ldrb r1, [r1, #1]
movs r2, #1
adds r0, r2, #0
ands r0, r1
cmp r0, #0
bne .L0802D7F6
.L0802D7E8:
movs r0, #2
strb r0, [r7]
lsls r0, r3, #0x19
lsrs r3, r0, #0x18
lsls r0, r5, #0x19
lsrs r5, r0, #0x18
b .L0802D7F8
.L0802D7F6:
strb r2, [r7]
.L0802D7F8:
lsls r0, r3, #0x18
asrs r0, r0, #8
str r0, [r6, #0x18]
lsls r0, r5, #0x18
asrs r0, r0, #8
str r0, [r6, #0x1c]
mov r1, sb
ldrb r0, [r1]
cmp r0, r4
beq .L0802D814
adds r0, r6, #0
adds r1, r4, #0
bl SetAnimFacing__12AActorEntityUi
.L0802D814:
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r1, r0, #0
adds r0, #0x20
ldrb r0, [r0]
cmp r0, r4
beq .L0802D832
adds r0, r1, #0
adds r1, r4, #0
bl SetAnimFacing__12AActorEntityUi
.L0802D832:
add sp, #0x20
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
