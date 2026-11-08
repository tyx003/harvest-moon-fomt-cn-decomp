    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_08029780 ----
.syntax unified
.align 2, 0
.globl func_08029780
.thumb_func
func_08029780:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #8
adds r6, r0, #0
adds r1, r6, #0
adds r1, #0xa4
movs r0, #1
strb r0, [r1]
adds r0, r6, #0
bl func_0802A31C
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08029AD0
ldr r0, [r6]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
movs r3, #0x3c
adds r3, r3, r6
mov r8, r3
movs r0, #0x20
adds r0, r0, r6
mov sb, r0
adds r7, r6, #0
adds r7, #0x7c
movs r1, #0xc0
adds r1, r1, r6
mov sl, r1
cmp r4, r5
beq .L08029A56
.L08029A44:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L08029A7A
adds r4, #4
cmp r4, r5
bne .L08029A44
.L08029A56:
subs r0, r5, #4
ldr r0, [r0]
.L08029A5A:
movs r1, #0x6a
bl func_08008B74
movs r4, #0
movs r0, #0x11
mov r2, r8
strb r0, [r2]
mov r0, sb
ldrb r3, [r0]
cmp r3, #1
beq .L08029AA8
cmp r3, #1
bgt .L08029A7E
cmp r3, #0
beq .L08029ABC
b .L08029AE4
.L08029A7A:
ldr r0, [r4]
b .L08029A5A
.L08029A7E:
cmp r3, #2
beq .L08029A88
cmp r3, #3
beq .L08029A94
b .L08029AE4
.L08029A88:
adds r0, r6, #0
adds r0, #0x88
ldr r1, .L08029A90 @ =0xFFF60000
b .L08029A9C
.align 2, 0
.L08029A90: .4byte 0xFFF60000
.L08029A94:
adds r0, r6, #0
adds r0, #0x88
movs r1, #0xa0
lsls r1, r1, #0xc
.L08029A9C:
movs r2, #0xc0
lsls r2, r2, #0xc
str r1, [r0, #4]
str r4, [r0, #8]
str r2, [r0, #0x14]
b .L08029AE4
.L08029AA8:
adds r0, r6, #0
adds r0, #0x88
ldr r1, .L08029AB8 @ =0xFFF60000
movs r2, #0xc0
lsls r2, r2, #0xc
str r4, [r0, #4]
b .L08029ACA
.align 2, 0
.L08029AB8: .4byte 0xFFF60000
.L08029ABC:
adds r0, r6, #0
adds r0, #0x88
movs r1, #0xa0
lsls r1, r1, #0xc
movs r2, #0xc0
lsls r2, r2, #0xc
str r3, [r0, #4]
.L08029ACA:
str r1, [r0, #8]
str r2, [r0, #0x14]
b .L08029AE4
.L08029AD0:
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0
strb r0, [r1]
mov r8, r1
adds r7, r6, #0
adds r7, #0x7c
movs r1, #0xc0
adds r1, r1, r6
mov sl, r1
.L08029AE4:
movs r5, #0xc9
lsls r5, r5, #1
ldr r0, .L08029B00 @ =0x0000FFFF
strh r0, [r7]
mov r2, r8
ldrb r0, [r2]
cmp r0, #0x39
bls .L08029AF6
b .L08029F10
.L08029AF6:
lsls r0, r0, #2
ldr r1, .L08029B04 @ =.L08029B08
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L08029B00: .4byte 0x0000FFFF
.L08029B04: .4byte .L08029B08
.L08029B08: @ jump table
.4byte .L08029BF0 @ case 0
.4byte .L08029CCA @ case 1
.4byte .L08029C64 @ case 2
.4byte .L08029CCA @ case 3
.4byte .L08029CB4 @ case 4
.4byte .L08029CCA @ case 5
.4byte .L08029DE6 @ case 6
.4byte .L08029DF2 @ case 7
.4byte .L08029F02 @ case 8
.4byte .L08029D02 @ case 9
.4byte .L08029EE6 @ case 10
.4byte .L08029CE8 @ case 11
.4byte .L08029CE8 @ case 12
.4byte .L08029CE2 @ case 13
.4byte .L08029CE8 @ case 14
.4byte .L08029CEE @ case 15
.4byte .L08029CF2 @ case 16
.4byte .L08029ED4 @ case 17
.4byte .L08029EE0 @ case 18
.4byte .L08029CF6 @ case 19
.4byte .L08029CFC @ case 20
.4byte .L08029EE6 @ case 21
.4byte .L08029DDA @ case 22
.4byte .L08029DE0 @ case 23
.4byte .L08029DEC @ case 24
.4byte .L08029D50 @ case 25
.4byte .L08029D50 @ case 26
.4byte .L08029D22 @ case 27
.4byte .L08029D40 @ case 28
.4byte .L08029D40 @ case 29
.4byte .L08029D80 @ case 30
.4byte .L08029D9A @ case 31
.4byte .L08029DB6 @ case 32
.4byte .L08029ED4 @ case 33
.4byte .L08029E3C @ case 34
.4byte .L08029E58 @ case 35
.4byte .L08029E70 @ case 36
.4byte .L08029E76 @ case 37
.4byte .L08029E7C @ case 38
.4byte .L08029E80 @ case 39
.4byte .L08029E84 @ case 40
.4byte .L08029E8A @ case 41
.4byte .L08029E90 @ case 42
.4byte .L08029E90 @ case 43
.4byte .L08029E96 @ case 44
.4byte .L08029EAC @ case 45
.4byte .L08029ED0 @ case 46
.4byte .L08029EE6 @ case 47
.4byte .L08029EDA @ case 48
.4byte .L08029ED4 @ case 49
.4byte .L08029EDA @ case 50
.4byte .L08029EE0 @ case 51
.4byte .L08029EE6 @ case 52
.4byte .L08029EEA @ case 53
.4byte .L08029ED4 @ case 54
.4byte .L08029ED4 @ case 55
.4byte .L08029EDA @ case 56
.4byte .L08029EDA @ case 57
.L08029BF0:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08029C22
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L08029C0A
b .L08029EFC
.L08029C0A:
cmp r0, #1
bgt .L08029C16
cmp r0, #0
bne .L08029C14
b .L08029EDA
.L08029C14:
b .L08029F10
.L08029C16:
cmp r0, #2
beq .L08029C1C
b .L08029F10
.L08029C1C:
movs r5, #0xa7
lsls r5, r5, #1
b .L08029F10
.L08029C22:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L08029C3E
cmp r0, #1
bgt .L08029C38
cmp r0, #0
bne .L08029C36
b .L08029D50
.L08029C36:
b .L08029F10
.L08029C38:
cmp r0, #2
beq .L08029C50
b .L08029F10
.L08029C3E:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08029C60
adds r1, #0x94
b .L08029C60
.L08029C50:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08029C60
adds r1, #0x2c
.L08029C60:
adds r5, r1, #0
b .L08029F10
.L08029C64:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08029C74
b .L08029EDA
.L08029C74:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L08029D50
cmp r3, #0
blt .L08029D50
ldr r2, .L08029CB0 @ =gUnk_080F0FCC
adds r1, r6, #0
adds r1, #0x40
lsls r0, r3, #3
subs r0, r0, r3
ldrb r1, [r1]
adds r0, r0, r1
lsls r0, r0, #1
adds r0, r0, r2
ldrh r5, [r0]
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
mov r1, sp
strb r0, [r1]
mov r0, sp
b .L08029DD2
.align 2, 0
.L08029CB0: .4byte gUnk_080F0FCC
.L08029CB4:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08029CC8
b .L08029F10
.L08029CC8:
b .L08029EDA
.L08029CCA:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08029CDE
b .L08029F10
.L08029CDE:
subs r5, #0x40
b .L08029F10
.L08029CE2:
movs r5, #0x9b
lsls r5, r5, #1
b .L08029F10
.L08029CE8:
movs r5, #0xcf
lsls r5, r5, #1
b .L08029F10
.L08029CEE:
movs r5, #0x4e
b .L08029F10
.L08029CF2:
movs r5, #0x46
b .L08029F10
.L08029CF6:
movs r5, #0x9f
lsls r5, r5, #1
b .L08029F10
.L08029CFC:
movs r5, #0xa1
lsls r5, r5, #1
b .L08029F10
.L08029D02:
adds r0, r6, #0
adds r0, #0x44
ldrh r5, [r0]
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #1
b .L08029DD0
.L08029D22:
movs r5, #0xf5
lsls r5, r5, #1
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #2
b .L08029DD0
.L08029D40:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L08029D56
.L08029D50:
movs r5, #0xc9
lsls r5, r5, #1
b .L08029F10
.L08029D56:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L08029D66
adds r5, #4
.L08029D66:
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #3
b .L08029DD0
.L08029D80:
movs r5, #0x76
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
add r0, sp, #4
b .L08029DD0
.L08029D9A:
movs r5, #0x6e
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #5
b .L08029DD0
.L08029DB6:
movs r5, #0x72
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #6
.L08029DD0:
strb r1, [r0]
.L08029DD2:
bl GetIconId__C4Tool
strh r0, [r7]
b .L08029F10
.L08029DDA:
movs r5, #0xfd
lsls r5, r5, #1
b .L08029F10
.L08029DE0:
movs r5, #0xcb
lsls r5, r5, #1
b .L08029F10
.L08029DE6:
movs r5, #0x89
lsls r5, r5, #1
b .L08029F10
.L08029DEC:
movs r5, #0x8b
lsls r5, r5, #1
b .L08029F10
.L08029DF2:
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L08029E24
cmp r0, #1
bgt .L08029E14
cmp r0, #0
beq .L08029E1A
b .L08029F10
.L08029E14:
cmp r0, #2
beq .L08029E30
b .L08029F10
.L08029E1A:
movs r5, #0xea
ldr r1, .L08029E20 @ =0x0000077A
b .L08029EBE
.align 2, 0
.L08029E20: .4byte 0x0000077A
.L08029E24:
movs r5, #0xee
ldr r1, .L08029E2C @ =0x0000077E
b .L08029EBE
.align 2, 0
.L08029E2C: .4byte 0x0000077E
.L08029E30:
movs r5, #0xe6
ldr r1, .L08029E38 @ =0x00000782
b .L08029EBE
.align 2, 0
.L08029E38: .4byte 0x00000782
.L08029E3C:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08029E54 @ =0x0000077A
b .L08029EBE
.align 2, 0
.L08029E54: .4byte 0x0000077A
.L08029E58:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08029E6C @ =0x0000077A
b .L08029EBE
.align 2, 0
.L08029E6C: .4byte 0x0000077A
.L08029E70:
movs r5, #0x83
lsls r5, r5, #1
b .L08029F10
.L08029E76:
movs r5, #0x81
lsls r5, r5, #1
b .L08029F10
.L08029E7C:
movs r5, #0xfe
b .L08029F10
.L08029E80:
movs r5, #0xfa
b .L08029F10
.L08029E84:
movs r5, #0x91
lsls r5, r5, #1
b .L08029F10
.L08029E8A:
movs r5, #0x8f
lsls r5, r5, #1
b .L08029F10
.L08029E90:
movs r5, #0x8d
lsls r5, r5, #1
b .L08029F10
.L08029E96:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L08029F10
subs r5, #0x40
b .L08029F10
.L08029EAC:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08029ECC @ =0x00000792
.L08029EBE:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L08029F10
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L08029F10
.align 2, 0
.L08029ECC: .4byte 0x00000792
.L08029ED0:
movs r5, #0x3e
b .L08029F10
.L08029ED4:
movs r5, #0xa3
lsls r5, r5, #1
b .L08029F10
.L08029EDA:
movs r5, #0xa9
lsls r5, r5, #1
b .L08029F10
.L08029EE0:
movs r5, #0x9d
lsls r5, r5, #1
b .L08029F10
.L08029EE6:
movs r5, #0x42
b .L08029F10
.L08029EEA:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L08029F10
.L08029EFC:
movs r5, #0xab
lsls r5, r5, #1
b .L08029F10
.L08029F02:
adds r0, r6, #0
adds r0, #0x3d
ldrb r0, [r0]
movs r5, #0xf6
cmp r0, #0
beq .L08029F10
movs r5, #0xf2
.L08029F10:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
movs r0, #1
mov r1, sl
strb r0, [r1]
add sp, #8
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.syntax divided

    @ ---- func_08029CC4 ----
.syntax unified
.align 2, 0
.globl func_08029CC4
.thumb_func
func_08029CC4:
push {r4, r5, r6, r7, lr}
mov r7, r8
push {r7}
sub sp, #8
adds r6, r0, #0
adds r3, r1, #0
adds r0, #0xa4
movs r1, #0
mov r8, r1
movs r7, #1
strb r7, [r0]
subs r0, #0x1c
strb r7, [r0]
mov r1, r8
strb r1, [r0, #1]
ldr r1, .L08029FD0 @ =0xFFF80000
movs r2, #0x88
lsls r2, r2, #0xd
str r1, [r0, #4]
mov r1, r8
str r1, [r0, #8]
str r2, [r0, #0x14]
ldr r5, [r6, #0x10]
cmp r5, #0
beq .L08029F9E
mov r0, sp
adds r1, r3, #0
bl __4ToolUi
mov r0, sp
bl GetIconId__C4Tool
adds r4, r0, #0
lsls r4, r4, #0x10
lsrs r4, r4, #0x10
ldr r0, [r5]
ldr r0, [r0]
ldr r1, [r0]
ldr r1, [r1, #0x64]
bl _call_via_r1
adds r1, r0, #0
adds r0, r5, #0
adds r0, #0xb4
adds r2, r4, #0
bl func_0805E594
adds r0, r5, #0
adds r0, #0xc8
strb r7, [r0]
adds r0, #2
mov r3, r8
strb r3, [r0]
adds r0, #1
strb r7, [r0]
.L08029F9E:
adds r3, r6, #0
adds r3, #0x3c
movs r0, #0x34
strb r0, [r3]
adds r2, r6, #0
adds r2, #0x3d
movs r0, #0x78
strb r0, [r2]
movs r5, #0xc9
lsls r5, r5, #1
adds r1, r6, #0
adds r1, #0x7c
ldr r0, .L08029FD4 @ =0x0000FFFF
strh r0, [r1]
ldrb r0, [r3]
adds r7, r1, #0
cmp r0, #0x39
bls .L08029FC4
b .L0802A3E0
.L08029FC4:
lsls r0, r0, #2
ldr r1, .L08029FD8 @ =.L08029FDC
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L08029FD0: .4byte 0xFFF80000
.L08029FD4: .4byte 0x0000FFFF
.L08029FD8: .4byte .L08029FDC
.L08029FDC: @ jump table
.4byte .L0802A0C4 @ case 0
.4byte .L0802A19E @ case 1
.4byte .L0802A138 @ case 2
.4byte .L0802A19E @ case 3
.4byte .L0802A188 @ case 4
.4byte .L0802A19E @ case 5
.4byte .L0802A2BA @ case 6
.4byte .L0802A2C6 @ case 7
.4byte .L0802A3D6 @ case 8
.4byte .L0802A1D6 @ case 9
.4byte .L0802A3BA @ case 10
.4byte .L0802A1BC @ case 11
.4byte .L0802A1BC @ case 12
.4byte .L0802A1B6 @ case 13
.4byte .L0802A1BC @ case 14
.4byte .L0802A1C2 @ case 15
.4byte .L0802A1C6 @ case 16
.4byte .L0802A3A8 @ case 17
.4byte .L0802A3B4 @ case 18
.4byte .L0802A1CA @ case 19
.4byte .L0802A1D0 @ case 20
.4byte .L0802A3BA @ case 21
.4byte .L0802A2AE @ case 22
.4byte .L0802A2B4 @ case 23
.4byte .L0802A2C0 @ case 24
.4byte .L0802A224 @ case 25
.4byte .L0802A224 @ case 26
.4byte .L0802A1F6 @ case 27
.4byte .L0802A214 @ case 28
.4byte .L0802A214 @ case 29
.4byte .L0802A252 @ case 30
.4byte .L0802A26E @ case 31
.4byte .L0802A28A @ case 32
.4byte .L0802A3A8 @ case 33
.4byte .L0802A310 @ case 34
.4byte .L0802A32C @ case 35
.4byte .L0802A344 @ case 36
.4byte .L0802A34A @ case 37
.4byte .L0802A350 @ case 38
.4byte .L0802A354 @ case 39
.4byte .L0802A358 @ case 40
.4byte .L0802A35E @ case 41
.4byte .L0802A364 @ case 42
.4byte .L0802A364 @ case 43
.4byte .L0802A36A @ case 44
.4byte .L0802A380 @ case 45
.4byte .L0802A3A4 @ case 46
.4byte .L0802A3BA @ case 47
.4byte .L0802A3AE @ case 48
.4byte .L0802A3A8 @ case 49
.4byte .L0802A3AE @ case 50
.4byte .L0802A3B4 @ case 51
.4byte .L0802A3BA @ case 52
.4byte .L0802A3BE @ case 53
.4byte .L0802A3A8 @ case 54
.4byte .L0802A3A8 @ case 55
.4byte .L0802A3AE @ case 56
.4byte .L0802A3AE @ case 57
.L0802A0C4:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802A0F6
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L0802A0DE
b .L0802A3D0
.L0802A0DE:
cmp r0, #1
bgt .L0802A0EA
cmp r0, #0
bne .L0802A0E8
b .L0802A3AE
.L0802A0E8:
b .L0802A3E0
.L0802A0EA:
cmp r0, #2
beq .L0802A0F0
b .L0802A3E0
.L0802A0F0:
movs r5, #0xa7
lsls r5, r5, #1
b .L0802A3E0
.L0802A0F6:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L0802A112
cmp r0, #1
bgt .L0802A10C
cmp r0, #0
bne .L0802A10A
b .L0802A224
.L0802A10A:
b .L0802A3E0
.L0802A10C:
cmp r0, #2
beq .L0802A124
b .L0802A3E0
.L0802A112:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L0802A134
adds r1, #0x94
b .L0802A134
.L0802A124:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L0802A134
adds r1, #0x2c
.L0802A134:
adds r5, r1, #0
b .L0802A3E0
.L0802A138:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802A148
b .L0802A3AE
.L0802A148:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L0802A224
cmp r3, #0
blt .L0802A224
ldr r2, .L0802A184 @ =gUnk_080F0FCC
adds r1, r6, #0
adds r1, #0x40
lsls r0, r3, #3
subs r0, r0, r3
ldrb r1, [r1]
adds r0, r0, r1
lsls r0, r0, #1
adds r0, r0, r2
ldrh r5, [r0]
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #1
b .L0802A2A4
.align 2, 0
.L0802A184: .4byte gUnk_080F0FCC
.L0802A188:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L0802A19C
b .L0802A3E0
.L0802A19C:
b .L0802A3AE
.L0802A19E:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L0802A1B2
b .L0802A3E0
.L0802A1B2:
subs r5, #0x40
b .L0802A3E0
.L0802A1B6:
movs r5, #0x9b
lsls r5, r5, #1
b .L0802A3E0
.L0802A1BC:
movs r5, #0xcf
lsls r5, r5, #1
b .L0802A3E0
.L0802A1C2:
movs r5, #0x4e
b .L0802A3E0
.L0802A1C6:
movs r5, #0x46
b .L0802A3E0
.L0802A1CA:
movs r5, #0x9f
lsls r5, r5, #1
b .L0802A3E0
.L0802A1D0:
movs r5, #0xa1
lsls r5, r5, #1
b .L0802A3E0
.L0802A1D6:
adds r0, r6, #0
adds r0, #0x44
ldrh r5, [r0]
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #2
b .L0802A2A4
.L0802A1F6:
movs r5, #0xf5
lsls r5, r5, #1
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #3
b .L0802A2A4
.L0802A214:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L0802A22A
.L0802A224:
movs r5, #0xc9
lsls r5, r5, #1
b .L0802A3E0
.L0802A22A:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L0802A23A
adds r5, #4
.L0802A23A:
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
add r0, sp, #4
b .L0802A2A4
.L0802A252:
movs r5, #0x76
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #5
b .L0802A2A4
.L0802A26E:
movs r5, #0x6e
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #6
b .L0802A2A4
.L0802A28A:
movs r5, #0x72
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #7
.L0802A2A4:
strb r1, [r0]
bl GetIconId__C4Tool
strh r0, [r7]
b .L0802A3E0
.L0802A2AE:
movs r5, #0xfd
lsls r5, r5, #1
b .L0802A3E0
.L0802A2B4:
movs r5, #0xcb
lsls r5, r5, #1
b .L0802A3E0
.L0802A2BA:
movs r5, #0x89
lsls r5, r5, #1
b .L0802A3E0
.L0802A2C0:
movs r5, #0x8b
lsls r5, r5, #1
b .L0802A3E0
.L0802A2C6:
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L0802A2F8
cmp r0, #1
bgt .L0802A2E8
cmp r0, #0
beq .L0802A2EE
b .L0802A3E0
.L0802A2E8:
cmp r0, #2
beq .L0802A304
b .L0802A3E0
.L0802A2EE:
movs r5, #0xea
ldr r1, .L0802A2F4 @ =0x0000077A
b .L0802A392
.align 2, 0
.L0802A2F4: .4byte 0x0000077A
.L0802A2F8:
movs r5, #0xee
ldr r1, .L0802A300 @ =0x0000077E
b .L0802A392
.align 2, 0
.L0802A300: .4byte 0x0000077E
.L0802A304:
movs r5, #0xe6
ldr r1, .L0802A30C @ =0x00000782
b .L0802A392
.align 2, 0
.L0802A30C: .4byte 0x00000782
.L0802A310:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L0802A328 @ =0x0000077A
b .L0802A392
.align 2, 0
.L0802A328: .4byte 0x0000077A
.L0802A32C:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L0802A340 @ =0x0000077A
b .L0802A392
.align 2, 0
.L0802A340: .4byte 0x0000077A
.L0802A344:
movs r5, #0x83
lsls r5, r5, #1
b .L0802A3E0
.L0802A34A:
movs r5, #0x81
lsls r5, r5, #1
b .L0802A3E0
.L0802A350:
movs r5, #0xfe
b .L0802A3E0
.L0802A354:
movs r5, #0xfa
b .L0802A3E0
.L0802A358:
movs r5, #0x91
lsls r5, r5, #1
b .L0802A3E0
.L0802A35E:
movs r5, #0x8f
lsls r5, r5, #1
b .L0802A3E0
.L0802A364:
movs r5, #0x8d
lsls r5, r5, #1
b .L0802A3E0
.L0802A36A:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L0802A3E0
subs r5, #0x40
b .L0802A3E0
.L0802A380:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L0802A3A0 @ =0x00000792
.L0802A392:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L0802A3E0
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L0802A3E0
.align 2, 0
.L0802A3A0: .4byte 0x00000792
.L0802A3A4:
movs r5, #0x3e
b .L0802A3E0
.L0802A3A8:
movs r5, #0xa3
lsls r5, r5, #1
b .L0802A3E0
.L0802A3AE:
movs r5, #0xa9
lsls r5, r5, #1
b .L0802A3E0
.L0802A3B4:
movs r5, #0x9d
lsls r5, r5, #1
b .L0802A3E0
.L0802A3BA:
movs r5, #0x42
b .L0802A3E0
.L0802A3BE:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L0802A3E0
.L0802A3D0:
movs r5, #0xab
lsls r5, r5, #1
b .L0802A3E0
.L0802A3D6:
ldrb r0, [r2]
movs r5, #0xf6
cmp r0, #0
beq .L0802A3E0
movs r5, #0xf2
.L0802A3E0:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
adds r1, r6, #0
adds r1, #0xc0
movs r0, #1
strb r0, [r1]
add sp, #8
pop {r3}
mov r8, r3
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.align 2, 0
.syntax divided

    .align 2, 0
