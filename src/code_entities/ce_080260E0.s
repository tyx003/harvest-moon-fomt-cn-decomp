    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_080260E0 ----
.syntax unified
.align 2, 0
.globl func_080260E0
.thumb_func
func_080260E0:
push {r4, r5, r6, r7, lr}
sub sp, #8
adds r6, r0, #0
ldr r0, [r6, #0x38]
bl func_0800EAD0
adds r0, r6, #0
adds r0, #0x88
movs r5, #0
movs r7, #1
strb r7, [r0]
strb r5, [r0, #1]
ldr r1, .L080263CC @ =0xFFF80000
movs r2, #0x88
lsls r2, r2, #0xd
str r1, [r0, #4]
str r5, [r0, #8]
str r2, [r0, #0x14]
ldr r4, [r6, #0x10]
cmp r4, #0
beq .L0802639C
ldr r0, [r4]
ldr r0, [r0]
ldr r1, [r0]
ldr r1, [r1, #0x64]
bl _call_via_r1
adds r1, r0, #0
adds r0, r4, #0
adds r0, #0xb4
ldr r2, .L080263D0 @ =0x000001DD
bl func_0805E594
adds r0, r4, #0
adds r0, #0xc8
strb r7, [r0]
adds r0, #2
strb r5, [r0]
adds r0, #1
strb r7, [r0]
.L0802639C:
adds r3, r6, #0
adds r3, #0x3c
movs r0, #0x2f
strb r0, [r3]
adds r2, r6, #0
adds r2, #0x3d
movs r0, #0x78
strb r0, [r2]
movs r5, #0xc9
lsls r5, r5, #1
adds r1, r6, #0
adds r1, #0x7c
ldr r0, .L080263D4 @ =0x0000FFFF
strh r0, [r1]
ldrb r0, [r3]
adds r7, r1, #0
cmp r0, #0x39
bls .L080263C2
b .L080267E4
.L080263C2:
lsls r0, r0, #2
ldr r1, .L080263D8 @ =.L080263DC
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L080263CC: .4byte 0xFFF80000
.L080263D0: .4byte 0x000001DD
.L080263D4: .4byte 0x0000FFFF
.L080263D8: .4byte .L080263DC
.L080263DC: @ jump table
.4byte .L080264C4 @ case 0
.4byte .L0802659E @ case 1
.4byte .L08026538 @ case 2
.4byte .L0802659E @ case 3
.4byte .L08026588 @ case 4
.4byte .L0802659E @ case 5
.4byte .L080266BA @ case 6
.4byte .L080266C6 @ case 7
.4byte .L080267DA @ case 8
.4byte .L080265D6 @ case 9
.4byte .L080267BA @ case 10
.4byte .L080265BC @ case 11
.4byte .L080265BC @ case 12
.4byte .L080265B6 @ case 13
.4byte .L080265BC @ case 14
.4byte .L080265C2 @ case 15
.4byte .L080265C6 @ case 16
.4byte .L080267A8 @ case 17
.4byte .L080267B4 @ case 18
.4byte .L080265CA @ case 19
.4byte .L080265D0 @ case 20
.4byte .L080267BA @ case 21
.4byte .L080266AE @ case 22
.4byte .L080266B4 @ case 23
.4byte .L080266C0 @ case 24
.4byte .L08026624 @ case 25
.4byte .L08026624 @ case 26
.4byte .L080265F6 @ case 27
.4byte .L08026614 @ case 28
.4byte .L08026614 @ case 29
.4byte .L08026654 @ case 30
.4byte .L0802666E @ case 31
.4byte .L0802668A @ case 32
.4byte .L080267A8 @ case 33
.4byte .L08026710 @ case 34
.4byte .L0802672C @ case 35
.4byte .L08026744 @ case 36
.4byte .L0802674A @ case 37
.4byte .L08026750 @ case 38
.4byte .L08026754 @ case 39
.4byte .L08026758 @ case 40
.4byte .L0802675E @ case 41
.4byte .L08026764 @ case 42
.4byte .L08026764 @ case 43
.4byte .L0802676A @ case 44
.4byte .L08026780 @ case 45
.4byte .L080267A4 @ case 46
.4byte .L080267BA @ case 47
.4byte .L080267AE @ case 48
.4byte .L080267A8 @ case 49
.4byte .L080267AE @ case 50
.4byte .L080267B4 @ case 51
.4byte .L080267BA @ case 52
.4byte .L080267BE @ case 53
.4byte .L080267A8 @ case 54
.4byte .L080267A8 @ case 55
.4byte .L080267AE @ case 56
.4byte .L080267AE @ case 57
.L080264C4:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L080264F6
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L080264DE
b .L080267D0
.L080264DE:
cmp r0, #1
bgt .L080264EA
cmp r0, #0
bne .L080264E8
b .L080267AE
.L080264E8:
b .L080267E4
.L080264EA:
cmp r0, #2
beq .L080264F0
b .L080267E4
.L080264F0:
movs r5, #0xa7
lsls r5, r5, #1
b .L080267E4
.L080264F6:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L08026512
cmp r0, #1
bgt .L0802650C
cmp r0, #0
bne .L0802650A
b .L08026624
.L0802650A:
b .L080267E4
.L0802650C:
cmp r0, #2
beq .L08026524
b .L080267E4
.L08026512:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08026534
adds r1, #0x94
b .L08026534
.L08026524:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08026534
adds r1, #0x2c
.L08026534:
adds r5, r1, #0
b .L080267E4
.L08026538:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08026548
b .L080267AE
.L08026548:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L08026624
cmp r3, #0
blt .L08026624
ldr r2, .L08026584 @ =gUnk_080F0FCC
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
b .L080266A6
.align 2, 0
.L08026584: .4byte gUnk_080F0FCC
.L08026588:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L0802659C
b .L080267E4
.L0802659C:
b .L080267AE
.L0802659E:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L080265B2
b .L080267E4
.L080265B2:
subs r5, #0x40
b .L080267E4
.L080265B6:
movs r5, #0x9b
lsls r5, r5, #1
b .L080267E4
.L080265BC:
movs r5, #0xcf
lsls r5, r5, #1
b .L080267E4
.L080265C2:
movs r5, #0x4e
b .L080267E4
.L080265C6:
movs r5, #0x46
b .L080267E4
.L080265CA:
movs r5, #0x9f
lsls r5, r5, #1
b .L080267E4
.L080265D0:
movs r5, #0xa1
lsls r5, r5, #1
b .L080267E4
.L080265D6:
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
b .L080266A4
.L080265F6:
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
b .L080266A4
.L08026614:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L0802662A
.L08026624:
movs r5, #0xc9
lsls r5, r5, #1
b .L080267E4
.L0802662A:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L0802663A
adds r5, #4
.L0802663A:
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
b .L080266A4
.L08026654:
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
b .L080266A4
.L0802666E:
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
b .L080266A4
.L0802668A:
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
.L080266A4:
strb r1, [r0]
.L080266A6:
bl GetIconId__C4Tool
strh r0, [r7]
b .L080267E4
.L080266AE:
movs r5, #0xfd
lsls r5, r5, #1
b .L080267E4
.L080266B4:
movs r5, #0xcb
lsls r5, r5, #1
b .L080267E4
.L080266BA:
movs r5, #0x89
lsls r5, r5, #1
b .L080267E4
.L080266C0:
movs r5, #0x8b
lsls r5, r5, #1
b .L080267E4
.L080266C6:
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
beq .L080266F8
cmp r0, #1
bgt .L080266E8
cmp r0, #0
beq .L080266EE
b .L080267E4
.L080266E8:
cmp r0, #2
beq .L08026704
b .L080267E4
.L080266EE:
movs r5, #0xea
ldr r1, .L080266F4 @ =0x0000077A
b .L08026792
.align 2, 0
.L080266F4: .4byte 0x0000077A
.L080266F8:
movs r5, #0xee
ldr r1, .L08026700 @ =0x0000077E
b .L08026792
.align 2, 0
.L08026700: .4byte 0x0000077E
.L08026704:
movs r5, #0xe6
ldr r1, .L0802670C @ =0x00000782
b .L08026792
.align 2, 0
.L0802670C: .4byte 0x00000782
.L08026710:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08026728 @ =0x0000077A
b .L08026792
.align 2, 0
.L08026728: .4byte 0x0000077A
.L0802672C:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08026740 @ =0x0000077A
b .L08026792
.align 2, 0
.L08026740: .4byte 0x0000077A
.L08026744:
movs r5, #0x83
lsls r5, r5, #1
b .L080267E4
.L0802674A:
movs r5, #0x81
lsls r5, r5, #1
b .L080267E4
.L08026750:
movs r5, #0xfe
b .L080267E4
.L08026754:
movs r5, #0xfa
b .L080267E4
.L08026758:
movs r5, #0x91
lsls r5, r5, #1
b .L080267E4
.L0802675E:
movs r5, #0x8f
lsls r5, r5, #1
b .L080267E4
.L08026764:
movs r5, #0x8d
lsls r5, r5, #1
b .L080267E4
.L0802676A:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L080267E4
subs r5, #0x40
b .L080267E4
.L08026780:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L080267A0 @ =0x00000792
.L08026792:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L080267E4
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L080267E4
.align 2, 0
.L080267A0: .4byte 0x00000792
.L080267A4:
movs r5, #0x3e
b .L080267E4
.L080267A8:
movs r5, #0xa3
lsls r5, r5, #1
b .L080267E4
.L080267AE:
movs r5, #0xa9
lsls r5, r5, #1
b .L080267E4
.L080267B4:
movs r5, #0x9d
lsls r5, r5, #1
b .L080267E4
.L080267BA:
movs r5, #0x42
b .L080267E4
.L080267BE:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L080267E4
.L080267D0:
movs r5, #0xab
lsls r5, r5, #1
b .L080267E4
.L080267D6:
ldr r0, [r4]
b .L0802681E
.L080267DA:
ldrb r0, [r2]
movs r5, #0xf6
cmp r0, #0
beq .L080267E4
movs r5, #0xf2
.L080267E4:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
ldr r0, [r6]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
adds r6, #0xc0
cmp r4, r5
beq .L0802681A
.L08026808:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L080267D6
adds r4, #4
cmp r4, r5
bne .L08026808
.L0802681A:
subs r0, r5, #4
ldr r0, [r0]
.L0802681E:
movs r1, #0xb6
bl func_08008B74
movs r0, #1
strb r0, [r6]
add sp, #8
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.syntax divided

    @ ---- func_080265C4 ----
.syntax unified
.align 2, 0
.globl func_080265C4
.thumb_func
func_080265C4:
push {r4, r5, r6, r7, lr}
sub sp, #8
adds r6, r0, #0
ldr r0, [r6, #0x38]
bl func_0800EADC
adds r0, r6, #0
adds r0, #0x88
movs r5, #0
movs r7, #1
strb r7, [r0]
strb r5, [r0, #1]
ldr r1, .L080268B0 @ =0xFFF80000
movs r2, #0x88
lsls r2, r2, #0xd
str r1, [r0, #4]
str r5, [r0, #8]
str r2, [r0, #0x14]
ldr r4, [r6, #0x10]
cmp r4, #0
beq .L08026880
ldr r0, [r4]
ldr r0, [r0]
ldr r1, [r0]
ldr r1, [r1, #0x64]
bl _call_via_r1
adds r1, r0, #0
adds r0, r4, #0
adds r0, #0xb4
ldr r2, .L080268B4 @ =0x0000015F
bl func_0805E594
adds r0, r4, #0
adds r0, #0xc8
strb r7, [r0]
adds r0, #2
strb r5, [r0]
adds r0, #1
strb r7, [r0]
.L08026880:
adds r3, r6, #0
adds r3, #0x3c
movs r0, #0x2f
strb r0, [r3]
adds r2, r6, #0
adds r2, #0x3d
movs r0, #0x78
strb r0, [r2]
movs r5, #0xc9
lsls r5, r5, #1
adds r1, r6, #0
adds r1, #0x7c
ldr r0, .L080268B8 @ =0x0000FFFF
strh r0, [r1]
ldrb r0, [r3]
adds r7, r1, #0
cmp r0, #0x39
bls .L080268A6
b .L08026CC8
.L080268A6:
lsls r0, r0, #2
ldr r1, .L080268BC @ =.L080268C0
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L080268B0: .4byte 0xFFF80000
.L080268B4: .4byte 0x0000015F
.L080268B8: .4byte 0x0000FFFF
.L080268BC: .4byte .L080268C0
.L080268C0: @ jump table
.4byte .L080269A8 @ case 0
.4byte .L08026A82 @ case 1
.4byte .L08026A1C @ case 2
.4byte .L08026A82 @ case 3
.4byte .L08026A6C @ case 4
.4byte .L08026A82 @ case 5
.4byte .L08026B9E @ case 6
.4byte .L08026BAA @ case 7
.4byte .L08026CBE @ case 8
.4byte .L08026ABA @ case 9
.4byte .L08026C9E @ case 10
.4byte .L08026AA0 @ case 11
.4byte .L08026AA0 @ case 12
.4byte .L08026A9A @ case 13
.4byte .L08026AA0 @ case 14
.4byte .L08026AA6 @ case 15
.4byte .L08026AAA @ case 16
.4byte .L08026C8C @ case 17
.4byte .L08026C98 @ case 18
.4byte .L08026AAE @ case 19
.4byte .L08026AB4 @ case 20
.4byte .L08026C9E @ case 21
.4byte .L08026B92 @ case 22
.4byte .L08026B98 @ case 23
.4byte .L08026BA4 @ case 24
.4byte .L08026B08 @ case 25
.4byte .L08026B08 @ case 26
.4byte .L08026ADA @ case 27
.4byte .L08026AF8 @ case 28
.4byte .L08026AF8 @ case 29
.4byte .L08026B38 @ case 30
.4byte .L08026B52 @ case 31
.4byte .L08026B6E @ case 32
.4byte .L08026C8C @ case 33
.4byte .L08026BF4 @ case 34
.4byte .L08026C10 @ case 35
.4byte .L08026C28 @ case 36
.4byte .L08026C2E @ case 37
.4byte .L08026C34 @ case 38
.4byte .L08026C38 @ case 39
.4byte .L08026C3C @ case 40
.4byte .L08026C42 @ case 41
.4byte .L08026C48 @ case 42
.4byte .L08026C48 @ case 43
.4byte .L08026C4E @ case 44
.4byte .L08026C64 @ case 45
.4byte .L08026C88 @ case 46
.4byte .L08026C9E @ case 47
.4byte .L08026C92 @ case 48
.4byte .L08026C8C @ case 49
.4byte .L08026C92 @ case 50
.4byte .L08026C98 @ case 51
.4byte .L08026C9E @ case 52
.4byte .L08026CA2 @ case 53
.4byte .L08026C8C @ case 54
.4byte .L08026C8C @ case 55
.4byte .L08026C92 @ case 56
.4byte .L08026C92 @ case 57
.L080269A8:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L080269DA
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L080269C2
b .L08026CB4
.L080269C2:
cmp r0, #1
bgt .L080269CE
cmp r0, #0
bne .L080269CC
b .L08026C92
.L080269CC:
b .L08026CC8
.L080269CE:
cmp r0, #2
beq .L080269D4
b .L08026CC8
.L080269D4:
movs r5, #0xa7
lsls r5, r5, #1
b .L08026CC8
.L080269DA:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L080269F6
cmp r0, #1
bgt .L080269F0
cmp r0, #0
bne .L080269EE
b .L08026B08
.L080269EE:
b .L08026CC8
.L080269F0:
cmp r0, #2
beq .L08026A08
b .L08026CC8
.L080269F6:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08026A18
adds r1, #0x94
b .L08026A18
.L08026A08:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08026A18
adds r1, #0x2c
.L08026A18:
adds r5, r1, #0
b .L08026CC8
.L08026A1C:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08026A2C
b .L08026C92
.L08026A2C:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L08026B08
cmp r3, #0
blt .L08026B08
ldr r2, .L08026A68 @ =gUnk_080F0FCC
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
b .L08026B8A
.align 2, 0
.L08026A68: .4byte gUnk_080F0FCC
.L08026A6C:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08026A80
b .L08026CC8
.L08026A80:
b .L08026C92
.L08026A82:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08026A96
b .L08026CC8
.L08026A96:
subs r5, #0x40
b .L08026CC8
.L08026A9A:
movs r5, #0x9b
lsls r5, r5, #1
b .L08026CC8
.L08026AA0:
movs r5, #0xcf
lsls r5, r5, #1
b .L08026CC8
.L08026AA6:
movs r5, #0x4e
b .L08026CC8
.L08026AAA:
movs r5, #0x46
b .L08026CC8
.L08026AAE:
movs r5, #0x9f
lsls r5, r5, #1
b .L08026CC8
.L08026AB4:
movs r5, #0xa1
lsls r5, r5, #1
b .L08026CC8
.L08026ABA:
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
b .L08026B88
.L08026ADA:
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
b .L08026B88
.L08026AF8:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L08026B0E
.L08026B08:
movs r5, #0xc9
lsls r5, r5, #1
b .L08026CC8
.L08026B0E:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L08026B1E
adds r5, #4
.L08026B1E:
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
b .L08026B88
.L08026B38:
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
b .L08026B88
.L08026B52:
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
b .L08026B88
.L08026B6E:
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
.L08026B88:
strb r1, [r0]
.L08026B8A:
bl GetIconId__C4Tool
strh r0, [r7]
b .L08026CC8
.L08026B92:
movs r5, #0xfd
lsls r5, r5, #1
b .L08026CC8
.L08026B98:
movs r5, #0xcb
lsls r5, r5, #1
b .L08026CC8
.L08026B9E:
movs r5, #0x89
lsls r5, r5, #1
b .L08026CC8
.L08026BA4:
movs r5, #0x8b
lsls r5, r5, #1
b .L08026CC8
.L08026BAA:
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
beq .L08026BDC
cmp r0, #1
bgt .L08026BCC
cmp r0, #0
beq .L08026BD2
b .L08026CC8
.L08026BCC:
cmp r0, #2
beq .L08026BE8
b .L08026CC8
.L08026BD2:
movs r5, #0xea
ldr r1, .L08026BD8 @ =0x0000077A
b .L08026C76
.align 2, 0
.L08026BD8: .4byte 0x0000077A
.L08026BDC:
movs r5, #0xee
ldr r1, .L08026BE4 @ =0x0000077E
b .L08026C76
.align 2, 0
.L08026BE4: .4byte 0x0000077E
.L08026BE8:
movs r5, #0xe6
ldr r1, .L08026BF0 @ =0x00000782
b .L08026C76
.align 2, 0
.L08026BF0: .4byte 0x00000782
.L08026BF4:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08026C0C @ =0x0000077A
b .L08026C76
.align 2, 0
.L08026C0C: .4byte 0x0000077A
.L08026C10:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08026C24 @ =0x0000077A
b .L08026C76
.align 2, 0
.L08026C24: .4byte 0x0000077A
.L08026C28:
movs r5, #0x83
lsls r5, r5, #1
b .L08026CC8
.L08026C2E:
movs r5, #0x81
lsls r5, r5, #1
b .L08026CC8
.L08026C34:
movs r5, #0xfe
b .L08026CC8
.L08026C38:
movs r5, #0xfa
b .L08026CC8
.L08026C3C:
movs r5, #0x91
lsls r5, r5, #1
b .L08026CC8
.L08026C42:
movs r5, #0x8f
lsls r5, r5, #1
b .L08026CC8
.L08026C48:
movs r5, #0x8d
lsls r5, r5, #1
b .L08026CC8
.L08026C4E:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L08026CC8
subs r5, #0x40
b .L08026CC8
.L08026C64:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08026C84 @ =0x00000792
.L08026C76:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L08026CC8
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L08026CC8
.align 2, 0
.L08026C84: .4byte 0x00000792
.L08026C88:
movs r5, #0x3e
b .L08026CC8
.L08026C8C:
movs r5, #0xa3
lsls r5, r5, #1
b .L08026CC8
.L08026C92:
movs r5, #0xa9
lsls r5, r5, #1
b .L08026CC8
.L08026C98:
movs r5, #0x9d
lsls r5, r5, #1
b .L08026CC8
.L08026C9E:
movs r5, #0x42
b .L08026CC8
.L08026CA2:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L08026CC8
.L08026CB4:
movs r5, #0xab
lsls r5, r5, #1
b .L08026CC8
.L08026CBA:
ldr r0, [r4]
b .L08026D02
.L08026CBE:
ldrb r0, [r2]
movs r5, #0xf6
cmp r0, #0
beq .L08026CC8
movs r5, #0xf2
.L08026CC8:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
ldr r0, [r6]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
adds r6, #0xc0
cmp r4, r5
beq .L08026CFE
.L08026CEC:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L08026CBA
adds r4, #4
cmp r4, r5
bne .L08026CEC
.L08026CFE:
subs r0, r5, #4
ldr r0, [r0]
.L08026D02:
movs r1, #0xb6
bl func_08008B74
movs r0, #1
strb r0, [r6]
add sp, #8
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.syntax divided

    @ ---- func_08026AA8 ----
.syntax unified
.align 2, 0
.globl func_08026AA8
.thumb_func
func_08026AA8:
push {r4, r5, r6, r7, lr}
sub sp, #8
adds r6, r0, #0
lsls r1, r1, #0x10
lsrs r5, r1, #0x10
adds r1, r6, #0
adds r1, #0x3c
movs r4, #0
movs r0, #0x11
strb r0, [r1]
adds r2, r6, #0
adds r2, #0x88
movs r0, #1
strb r0, [r2]
strb r4, [r2, #1]
adds r0, r6, #0
adds r0, #0x20
ldrb r3, [r0]
cmp r3, #1
beq .L08026D6E
cmp r3, #1
bgt .L08026D46
cmp r3, #0
beq .L08026D7C
b .L08026D8A
.L08026D46:
cmp r3, #2
beq .L08026D50
cmp r3, #3
beq .L08026D60
b .L08026D8A
.L08026D50:
ldr r0, .L08026D5C @ =0xFFF60000
movs r1, #0xc0
lsls r1, r1, #0xc
str r0, [r2, #4]
str r4, [r2, #8]
b .L08026D88
.align 2, 0
.L08026D5C: .4byte 0xFFF60000
.L08026D60:
movs r0, #0xa0
lsls r0, r0, #0xc
movs r1, #0xc0
lsls r1, r1, #0xc
str r0, [r2, #4]
str r4, [r2, #8]
b .L08026D88
.L08026D6E:
ldr r0, .L08026D78 @ =0xFFF60000
movs r1, #0xc0
lsls r1, r1, #0xc
str r4, [r2, #4]
b .L08026D86
.align 2, 0
.L08026D78: .4byte 0xFFF60000
.L08026D7C:
movs r0, #0xa0
lsls r0, r0, #0xc
movs r1, #0xc0
lsls r1, r1, #0xc
str r3, [r2, #4]
.L08026D86:
str r0, [r2, #8]
.L08026D88:
str r1, [r2, #0x14]
.L08026D8A:
ldr r4, [r6, #0x10]
cmp r4, #0
beq .L08026DBA
ldr r0, [r4]
ldr r0, [r0]
ldr r1, [r0]
ldr r1, [r1, #0x68]
bl _call_via_r1
adds r1, r0, #0
adds r0, r4, #0
adds r0, #0xb4
adds r2, r5, #0
bl func_0805E594
adds r0, r4, #0
adds r0, #0xc8
movs r2, #0
movs r1, #1
strb r1, [r0]
adds r0, #2
strb r2, [r0]
adds r0, #1
strb r1, [r0]
.L08026DBA:
movs r5, #0xc9
lsls r5, r5, #1
adds r0, r6, #0
adds r0, #0x7c
ldr r1, .L08026DE0 @ =0x0000FFFF
strh r1, [r0]
adds r1, r6, #0
adds r1, #0x3c
ldrb r1, [r1]
adds r7, r0, #0
cmp r1, #0x39
bls .L08026DD4
b .L080271F0
.L08026DD4:
lsls r0, r1, #2
ldr r1, .L08026DE4 @ =.L08026DE8
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L08026DE0: .4byte 0x0000FFFF
.L08026DE4: .4byte .L08026DE8
.L08026DE8: @ jump table
.4byte .L08026ED0 @ case 0
.4byte .L08026FAA @ case 1
.4byte .L08026F44 @ case 2
.4byte .L08026FAA @ case 3
.4byte .L08026F94 @ case 4
.4byte .L08026FAA @ case 5
.4byte .L080270C6 @ case 6
.4byte .L080270D2 @ case 7
.4byte .L080271E2 @ case 8
.4byte .L08026FE2 @ case 9
.4byte .L080271C6 @ case 10
.4byte .L08026FC8 @ case 11
.4byte .L08026FC8 @ case 12
.4byte .L08026FC2 @ case 13
.4byte .L08026FC8 @ case 14
.4byte .L08026FCE @ case 15
.4byte .L08026FD2 @ case 16
.4byte .L080271B4 @ case 17
.4byte .L080271C0 @ case 18
.4byte .L08026FD6 @ case 19
.4byte .L08026FDC @ case 20
.4byte .L080271C6 @ case 21
.4byte .L080270BA @ case 22
.4byte .L080270C0 @ case 23
.4byte .L080270CC @ case 24
.4byte .L08027030 @ case 25
.4byte .L08027030 @ case 26
.4byte .L08027002 @ case 27
.4byte .L08027020 @ case 28
.4byte .L08027020 @ case 29
.4byte .L08027060 @ case 30
.4byte .L0802707A @ case 31
.4byte .L08027096 @ case 32
.4byte .L080271B4 @ case 33
.4byte .L0802711C @ case 34
.4byte .L08027138 @ case 35
.4byte .L08027150 @ case 36
.4byte .L08027156 @ case 37
.4byte .L0802715C @ case 38
.4byte .L08027160 @ case 39
.4byte .L08027164 @ case 40
.4byte .L0802716A @ case 41
.4byte .L08027170 @ case 42
.4byte .L08027170 @ case 43
.4byte .L08027176 @ case 44
.4byte .L0802718C @ case 45
.4byte .L080271B0 @ case 46
.4byte .L080271C6 @ case 47
.4byte .L080271BA @ case 48
.4byte .L080271B4 @ case 49
.4byte .L080271BA @ case 50
.4byte .L080271C0 @ case 51
.4byte .L080271C6 @ case 52
.4byte .L080271CA @ case 53
.4byte .L080271B4 @ case 54
.4byte .L080271B4 @ case 55
.4byte .L080271BA @ case 56
.4byte .L080271BA @ case 57
.L08026ED0:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08026F02
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L08026EEA
b .L080271DC
.L08026EEA:
cmp r0, #1
bgt .L08026EF6
cmp r0, #0
bne .L08026EF4
b .L080271BA
.L08026EF4:
b .L080271F0
.L08026EF6:
cmp r0, #2
beq .L08026EFC
b .L080271F0
.L08026EFC:
movs r5, #0xa7
lsls r5, r5, #1
b .L080271F0
.L08026F02:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L08026F1E
cmp r0, #1
bgt .L08026F18
cmp r0, #0
bne .L08026F16
b .L08027030
.L08026F16:
b .L080271F0
.L08026F18:
cmp r0, #2
beq .L08026F30
b .L080271F0
.L08026F1E:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08026F40
adds r1, #0x94
b .L08026F40
.L08026F30:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08026F40
adds r1, #0x2c
.L08026F40:
adds r5, r1, #0
b .L080271F0
.L08026F44:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08026F54
b .L080271BA
.L08026F54:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L08027030
cmp r3, #0
blt .L08027030
ldr r2, .L08026F90 @ =gUnk_080F0FCC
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
b .L080270B2
.align 2, 0
.L08026F90: .4byte gUnk_080F0FCC
.L08026F94:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08026FA8
b .L080271F0
.L08026FA8:
b .L080271BA
.L08026FAA:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08026FBE
b .L080271F0
.L08026FBE:
subs r5, #0x40
b .L080271F0
.L08026FC2:
movs r5, #0x9b
lsls r5, r5, #1
b .L080271F0
.L08026FC8:
movs r5, #0xcf
lsls r5, r5, #1
b .L080271F0
.L08026FCE:
movs r5, #0x4e
b .L080271F0
.L08026FD2:
movs r5, #0x46
b .L080271F0
.L08026FD6:
movs r5, #0x9f
lsls r5, r5, #1
b .L080271F0
.L08026FDC:
movs r5, #0xa1
lsls r5, r5, #1
b .L080271F0
.L08026FE2:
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
b .L080270B0
.L08027002:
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
b .L080270B0
.L08027020:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L08027036
.L08027030:
movs r5, #0xc9
lsls r5, r5, #1
b .L080271F0
.L08027036:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L08027046
adds r5, #4
.L08027046:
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
b .L080270B0
.L08027060:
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
b .L080270B0
.L0802707A:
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
b .L080270B0
.L08027096:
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
.L080270B0:
strb r1, [r0]
.L080270B2:
bl GetIconId__C4Tool
strh r0, [r7]
b .L080271F0
.L080270BA:
movs r5, #0xfd
lsls r5, r5, #1
b .L080271F0
.L080270C0:
movs r5, #0xcb
lsls r5, r5, #1
b .L080271F0
.L080270C6:
movs r5, #0x89
lsls r5, r5, #1
b .L080271F0
.L080270CC:
movs r5, #0x8b
lsls r5, r5, #1
b .L080271F0
.L080270D2:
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
beq .L08027104
cmp r0, #1
bgt .L080270F4
cmp r0, #0
beq .L080270FA
b .L080271F0
.L080270F4:
cmp r0, #2
beq .L08027110
b .L080271F0
.L080270FA:
movs r5, #0xea
ldr r1, .L08027100 @ =0x0000077A
b .L0802719E
.align 2, 0
.L08027100: .4byte 0x0000077A
.L08027104:
movs r5, #0xee
ldr r1, .L0802710C @ =0x0000077E
b .L0802719E
.align 2, 0
.L0802710C: .4byte 0x0000077E
.L08027110:
movs r5, #0xe6
ldr r1, .L08027118 @ =0x00000782
b .L0802719E
.align 2, 0
.L08027118: .4byte 0x00000782
.L0802711C:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08027134 @ =0x0000077A
b .L0802719E
.align 2, 0
.L08027134: .4byte 0x0000077A
.L08027138:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L0802714C @ =0x0000077A
b .L0802719E
.align 2, 0
.L0802714C: .4byte 0x0000077A
.L08027150:
movs r5, #0x83
lsls r5, r5, #1
b .L080271F0
.L08027156:
movs r5, #0x81
lsls r5, r5, #1
b .L080271F0
.L0802715C:
movs r5, #0xfe
b .L080271F0
.L08027160:
movs r5, #0xfa
b .L080271F0
.L08027164:
movs r5, #0x91
lsls r5, r5, #1
b .L080271F0
.L0802716A:
movs r5, #0x8f
lsls r5, r5, #1
b .L080271F0
.L08027170:
movs r5, #0x8d
lsls r5, r5, #1
b .L080271F0
.L08027176:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L080271F0
subs r5, #0x40
b .L080271F0
.L0802718C:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L080271AC @ =0x00000792
.L0802719E:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L080271F0
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L080271F0
.align 2, 0
.L080271AC: .4byte 0x00000792
.L080271B0:
movs r5, #0x3e
b .L080271F0
.L080271B4:
movs r5, #0xa3
lsls r5, r5, #1
b .L080271F0
.L080271BA:
movs r5, #0xa9
lsls r5, r5, #1
b .L080271F0
.L080271C0:
movs r5, #0x9d
lsls r5, r5, #1
b .L080271F0
.L080271C6:
movs r5, #0x42
b .L080271F0
.L080271CA:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L080271F0
.L080271DC:
movs r5, #0xab
lsls r5, r5, #1
b .L080271F0
.L080271E2:
adds r0, r6, #0
adds r0, #0x3d
ldrb r0, [r0]
movs r5, #0xf6
cmp r0, #0
beq .L080271F0
movs r5, #0xf2
.L080271F0:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
adds r1, r6, #0
adds r1, #0xc0
movs r0, #1
strb r0, [r1]
add sp, #8
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.align 2, 0
.syntax divided

    @ ---- func_08026FA0 ----
.syntax unified
.align 2, 0
.globl func_08026FA0
.thumb_func
func_08026FA0:
push {r4, r5, r6, r7, lr}
mov r7, sb
mov r6, r8
push {r6, r7}
sub sp, #8
adds r6, r0, #0
mov sb, r1
adds r0, #0x88
movs r7, #0
movs r1, #1
mov r8, r1
mov r2, r8
strb r2, [r0]
strb r7, [r0, #1]
ldr r1, .L080272B4 @ =0xFFF80000
movs r2, #0x88
lsls r2, r2, #0xd
str r1, [r0, #4]
str r7, [r0, #8]
str r2, [r0, #0x14]
ldr r5, [r6, #0x10]
cmp r5, #0
beq .L0802726E
mov r0, sb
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
mov r3, r8
strb r3, [r0]
adds r0, #2
strb r7, [r0]
adds r0, #1
strb r3, [r0]
.L0802726E:
ldr r4, [r6, #0x38]
adds r4, #0x60
mov r0, sb
bl GetId__C4Tool
adds r1, r0, #0
adds r0, r4, #0
movs r2, #1
bl AddAmountOfTool__8RucksackUiUi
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
ldr r0, .L080272B8 @ =0x0000FFFF
strh r0, [r1]
ldrb r0, [r3]
adds r7, r1, #0
cmp r0, #0x39
bls .L080272A8
b .L080276C8
.L080272A8:
lsls r0, r0, #2
ldr r1, .L080272BC @ =.L080272C0
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L080272B4: .4byte 0xFFF80000
.L080272B8: .4byte 0x0000FFFF
.L080272BC: .4byte .L080272C0
.L080272C0: @ jump table
.4byte .L080273A8 @ case 0
.4byte .L08027482 @ case 1
.4byte .L0802741C @ case 2
.4byte .L08027482 @ case 3
.4byte .L0802746C @ case 4
.4byte .L08027482 @ case 5
.4byte .L0802759E @ case 6
.4byte .L080275AA @ case 7
.4byte .L080276BE @ case 8
.4byte .L080274BA @ case 9
.4byte .L0802769E @ case 10
.4byte .L080274A0 @ case 11
.4byte .L080274A0 @ case 12
.4byte .L0802749A @ case 13
.4byte .L080274A0 @ case 14
.4byte .L080274A6 @ case 15
.4byte .L080274AA @ case 16
.4byte .L0802768C @ case 17
.4byte .L08027698 @ case 18
.4byte .L080274AE @ case 19
.4byte .L080274B4 @ case 20
.4byte .L0802769E @ case 21
.4byte .L08027592 @ case 22
.4byte .L08027598 @ case 23
.4byte .L080275A4 @ case 24
.4byte .L08027508 @ case 25
.4byte .L08027508 @ case 26
.4byte .L080274DA @ case 27
.4byte .L080274F8 @ case 28
.4byte .L080274F8 @ case 29
.4byte .L08027538 @ case 30
.4byte .L08027552 @ case 31
.4byte .L0802756E @ case 32
.4byte .L0802768C @ case 33
.4byte .L080275F4 @ case 34
.4byte .L08027610 @ case 35
.4byte .L08027628 @ case 36
.4byte .L0802762E @ case 37
.4byte .L08027634 @ case 38
.4byte .L08027638 @ case 39
.4byte .L0802763C @ case 40
.4byte .L08027642 @ case 41
.4byte .L08027648 @ case 42
.4byte .L08027648 @ case 43
.4byte .L0802764E @ case 44
.4byte .L08027664 @ case 45
.4byte .L08027688 @ case 46
.4byte .L0802769E @ case 47
.4byte .L08027692 @ case 48
.4byte .L0802768C @ case 49
.4byte .L08027692 @ case 50
.4byte .L08027698 @ case 51
.4byte .L0802769E @ case 52
.4byte .L080276A2 @ case 53
.4byte .L0802768C @ case 54
.4byte .L0802768C @ case 55
.4byte .L08027692 @ case 56
.4byte .L08027692 @ case 57
.L080273A8:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L080273DA
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L080273C2
b .L080276B4
.L080273C2:
cmp r0, #1
bgt .L080273CE
cmp r0, #0
bne .L080273CC
b .L08027692
.L080273CC:
b .L080276C8
.L080273CE:
cmp r0, #2
beq .L080273D4
b .L080276C8
.L080273D4:
movs r5, #0xa7
lsls r5, r5, #1
b .L080276C8
.L080273DA:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L080273F6
cmp r0, #1
bgt .L080273F0
cmp r0, #0
bne .L080273EE
b .L08027508
.L080273EE:
b .L080276C8
.L080273F0:
cmp r0, #2
beq .L08027408
b .L080276C8
.L080273F6:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08027418
adds r1, #0x94
b .L08027418
.L08027408:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08027418
adds r1, #0x2c
.L08027418:
adds r5, r1, #0
b .L080276C8
.L0802741C:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802742C
b .L08027692
.L0802742C:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L08027508
cmp r3, #0
blt .L08027508
ldr r2, .L08027468 @ =gUnk_080F0FCC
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
b .L0802758A
.align 2, 0
.L08027468: .4byte gUnk_080F0FCC
.L0802746C:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08027480
b .L080276C8
.L08027480:
b .L08027692
.L08027482:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08027496
b .L080276C8
.L08027496:
subs r5, #0x40
b .L080276C8
.L0802749A:
movs r5, #0x9b
lsls r5, r5, #1
b .L080276C8
.L080274A0:
movs r5, #0xcf
lsls r5, r5, #1
b .L080276C8
.L080274A6:
movs r5, #0x4e
b .L080276C8
.L080274AA:
movs r5, #0x46
b .L080276C8
.L080274AE:
movs r5, #0x9f
lsls r5, r5, #1
b .L080276C8
.L080274B4:
movs r5, #0xa1
lsls r5, r5, #1
b .L080276C8
.L080274BA:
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
b .L08027588
.L080274DA:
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
b .L08027588
.L080274F8:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L0802750E
.L08027508:
movs r5, #0xc9
lsls r5, r5, #1
b .L080276C8
.L0802750E:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L0802751E
adds r5, #4
.L0802751E:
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
b .L08027588
.L08027538:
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
b .L08027588
.L08027552:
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
b .L08027588
.L0802756E:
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
.L08027588:
strb r1, [r0]
.L0802758A:
bl GetIconId__C4Tool
strh r0, [r7]
b .L080276C8
.L08027592:
movs r5, #0xfd
lsls r5, r5, #1
b .L080276C8
.L08027598:
movs r5, #0xcb
lsls r5, r5, #1
b .L080276C8
.L0802759E:
movs r5, #0x89
lsls r5, r5, #1
b .L080276C8
.L080275A4:
movs r5, #0x8b
lsls r5, r5, #1
b .L080276C8
.L080275AA:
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
beq .L080275DC
cmp r0, #1
bgt .L080275CC
cmp r0, #0
beq .L080275D2
b .L080276C8
.L080275CC:
cmp r0, #2
beq .L080275E8
b .L080276C8
.L080275D2:
movs r5, #0xea
ldr r1, .L080275D8 @ =0x0000077A
b .L08027676
.align 2, 0
.L080275D8: .4byte 0x0000077A
.L080275DC:
movs r5, #0xee
ldr r1, .L080275E4 @ =0x0000077E
b .L08027676
.align 2, 0
.L080275E4: .4byte 0x0000077E
.L080275E8:
movs r5, #0xe6
ldr r1, .L080275F0 @ =0x00000782
b .L08027676
.align 2, 0
.L080275F0: .4byte 0x00000782
.L080275F4:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L0802760C @ =0x0000077A
b .L08027676
.align 2, 0
.L0802760C: .4byte 0x0000077A
.L08027610:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08027624 @ =0x0000077A
b .L08027676
.align 2, 0
.L08027624: .4byte 0x0000077A
.L08027628:
movs r5, #0x83
lsls r5, r5, #1
b .L080276C8
.L0802762E:
movs r5, #0x81
lsls r5, r5, #1
b .L080276C8
.L08027634:
movs r5, #0xfe
b .L080276C8
.L08027638:
movs r5, #0xfa
b .L080276C8
.L0802763C:
movs r5, #0x91
lsls r5, r5, #1
b .L080276C8
.L08027642:
movs r5, #0x8f
lsls r5, r5, #1
b .L080276C8
.L08027648:
movs r5, #0x8d
lsls r5, r5, #1
b .L080276C8
.L0802764E:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L080276C8
subs r5, #0x40
b .L080276C8
.L08027664:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08027684 @ =0x00000792
.L08027676:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L080276C8
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L080276C8
.align 2, 0
.L08027684: .4byte 0x00000792
.L08027688:
movs r5, #0x3e
b .L080276C8
.L0802768C:
movs r5, #0xa3
lsls r5, r5, #1
b .L080276C8
.L08027692:
movs r5, #0xa9
lsls r5, r5, #1
b .L080276C8
.L08027698:
movs r5, #0x9d
lsls r5, r5, #1
b .L080276C8
.L0802769E:
movs r5, #0x42
b .L080276C8
.L080276A2:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L080276C8
.L080276B4:
movs r5, #0xab
lsls r5, r5, #1
b .L080276C8
.L080276BA:
ldr r0, [r4]
b .L08027702
.L080276BE:
ldrb r0, [r2]
movs r5, #0xf6
cmp r0, #0
beq .L080276C8
movs r5, #0xf2
.L080276C8:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
ldr r0, [r6]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
adds r6, #0xc0
cmp r4, r5
beq .L080276FE
.L080276EC:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L080276BA
adds r4, #4
cmp r4, r5
bne .L080276EC
.L080276FE:
subs r0, r5, #4
ldr r0, [r0]
.L08027702:
movs r1, #0xbc
bl func_08008B74
movs r0, #1
strb r0, [r6]
add sp, #8
pop {r3, r4}
mov r8, r3
mov sb, r4
pop {r4, r5, r6, r7}
pop {r1}
bx r1
.align 2, 0
.syntax divided

    @ ---- func_080274B0 ----
.syntax unified
.align 2, 0
.globl func_080274B0
.thumb_func
func_080274B0:
push {r4, r5, r6, r7, lr}
sub sp, #8
adds r6, r0, #0
ldr r0, [r6, #0x34]
ldr r2, .L08027798 @ =0x00001AA8
adds r0, r0, r2
bl func_0809A610
adds r0, r6, #0
adds r0, #0x88
movs r5, #0
movs r7, #1
strb r7, [r0]
strb r5, [r0, #1]
movs r1, #0xa8
lsls r1, r1, #0xd
str r5, [r0, #4]
str r5, [r0, #8]
str r1, [r0, #0x14]
ldr r4, [r6, #0x10]
cmp r4, #0
beq .L0802776E
ldr r0, [r4]
ldr r0, [r0]
ldr r1, [r0]
ldr r1, [r1, #0x64]
bl _call_via_r1
adds r1, r0, #0
adds r0, r4, #0
adds r0, #0xb4
movs r2, #0x6a
bl func_0805E594
adds r0, r4, #0
adds r0, #0xc8
strb r7, [r0]
adds r0, #2
strb r5, [r0]
adds r0, #1
strb r7, [r0]
.L0802776E:
adds r2, r6, #0
adds r2, #0x3c
movs r0, #0x31
strb r0, [r2]
movs r5, #0xc9
lsls r5, r5, #1
adds r1, r6, #0
adds r1, #0x7c
ldr r0, .L0802779C @ =0x0000FFFF
strh r0, [r1]
ldrb r0, [r2]
adds r7, r1, #0
cmp r0, #0x39
bls .L0802778C
b .L08027BB0
.L0802778C:
lsls r0, r0, #2
ldr r1, .L080277A0 @ =.L080277A4
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L08027798: .4byte 0x00001AA8
.L0802779C: .4byte 0x0000FFFF
.L080277A0: .4byte .L080277A4
.L080277A4: @ jump table
.4byte .L0802788C @ case 0
.4byte .L08027966 @ case 1
.4byte .L08027900 @ case 2
.4byte .L08027966 @ case 3
.4byte .L08027950 @ case 4
.4byte .L08027966 @ case 5
.4byte .L08027A82 @ case 6
.4byte .L08027A8E @ case 7
.4byte .L08027BA2 @ case 8
.4byte .L0802799E @ case 9
.4byte .L08027B82 @ case 10
.4byte .L08027984 @ case 11
.4byte .L08027984 @ case 12
.4byte .L0802797E @ case 13
.4byte .L08027984 @ case 14
.4byte .L0802798A @ case 15
.4byte .L0802798E @ case 16
.4byte .L08027B70 @ case 17
.4byte .L08027B7C @ case 18
.4byte .L08027992 @ case 19
.4byte .L08027998 @ case 20
.4byte .L08027B82 @ case 21
.4byte .L08027A76 @ case 22
.4byte .L08027A7C @ case 23
.4byte .L08027A88 @ case 24
.4byte .L080279EC @ case 25
.4byte .L080279EC @ case 26
.4byte .L080279BE @ case 27
.4byte .L080279DC @ case 28
.4byte .L080279DC @ case 29
.4byte .L08027A1C @ case 30
.4byte .L08027A36 @ case 31
.4byte .L08027A52 @ case 32
.4byte .L08027B70 @ case 33
.4byte .L08027AD8 @ case 34
.4byte .L08027AF4 @ case 35
.4byte .L08027B0C @ case 36
.4byte .L08027B12 @ case 37
.4byte .L08027B18 @ case 38
.4byte .L08027B1C @ case 39
.4byte .L08027B20 @ case 40
.4byte .L08027B26 @ case 41
.4byte .L08027B2C @ case 42
.4byte .L08027B2C @ case 43
.4byte .L08027B32 @ case 44
.4byte .L08027B48 @ case 45
.4byte .L08027B6C @ case 46
.4byte .L08027B82 @ case 47
.4byte .L08027B76 @ case 48
.4byte .L08027B70 @ case 49
.4byte .L08027B76 @ case 50
.4byte .L08027B7C @ case 51
.4byte .L08027B82 @ case 52
.4byte .L08027B86 @ case 53
.4byte .L08027B70 @ case 54
.4byte .L08027B70 @ case 55
.4byte .L08027B76 @ case 56
.4byte .L08027B76 @ case 57
.L0802788C:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L080278BE
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L080278A6
b .L08027B98
.L080278A6:
cmp r0, #1
bgt .L080278B2
cmp r0, #0
bne .L080278B0
b .L08027B76
.L080278B0:
b .L08027BB0
.L080278B2:
cmp r0, #2
beq .L080278B8
b .L08027BB0
.L080278B8:
movs r5, #0xa7
lsls r5, r5, #1
b .L08027BB0
.L080278BE:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L080278DA
cmp r0, #1
bgt .L080278D4
cmp r0, #0
bne .L080278D2
b .L080279EC
.L080278D2:
b .L08027BB0
.L080278D4:
cmp r0, #2
beq .L080278EC
b .L08027BB0
.L080278DA:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L080278FC
adds r1, #0x94
b .L080278FC
.L080278EC:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L080278FC
adds r1, #0x2c
.L080278FC:
adds r5, r1, #0
b .L08027BB0
.L08027900:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08027910
b .L08027B76
.L08027910:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L080279EC
cmp r3, #0
blt .L080279EC
ldr r2, .L0802794C @ =gUnk_080F0FCC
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
b .L08027A6E
.align 2, 0
.L0802794C: .4byte gUnk_080F0FCC
.L08027950:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08027964
b .L08027BB0
.L08027964:
b .L08027B76
.L08027966:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L0802797A
b .L08027BB0
.L0802797A:
subs r5, #0x40
b .L08027BB0
.L0802797E:
movs r5, #0x9b
lsls r5, r5, #1
b .L08027BB0
.L08027984:
movs r5, #0xcf
lsls r5, r5, #1
b .L08027BB0
.L0802798A:
movs r5, #0x4e
b .L08027BB0
.L0802798E:
movs r5, #0x46
b .L08027BB0
.L08027992:
movs r5, #0x9f
lsls r5, r5, #1
b .L08027BB0
.L08027998:
movs r5, #0xa1
lsls r5, r5, #1
b .L08027BB0
.L0802799E:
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
b .L08027A6C
.L080279BE:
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
b .L08027A6C
.L080279DC:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L080279F2
.L080279EC:
movs r5, #0xc9
lsls r5, r5, #1
b .L08027BB0
.L080279F2:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L08027A02
adds r5, #4
.L08027A02:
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
b .L08027A6C
.L08027A1C:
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
b .L08027A6C
.L08027A36:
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
b .L08027A6C
.L08027A52:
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
.L08027A6C:
strb r1, [r0]
.L08027A6E:
bl GetIconId__C4Tool
strh r0, [r7]
b .L08027BB0
.L08027A76:
movs r5, #0xfd
lsls r5, r5, #1
b .L08027BB0
.L08027A7C:
movs r5, #0xcb
lsls r5, r5, #1
b .L08027BB0
.L08027A82:
movs r5, #0x89
lsls r5, r5, #1
b .L08027BB0
.L08027A88:
movs r5, #0x8b
lsls r5, r5, #1
b .L08027BB0
.L08027A8E:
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
beq .L08027AC0
cmp r0, #1
bgt .L08027AB0
cmp r0, #0
beq .L08027AB6
b .L08027BB0
.L08027AB0:
cmp r0, #2
beq .L08027ACC
b .L08027BB0
.L08027AB6:
movs r5, #0xea
ldr r1, .L08027ABC @ =0x0000077A
b .L08027B5A
.align 2, 0
.L08027ABC: .4byte 0x0000077A
.L08027AC0:
movs r5, #0xee
ldr r1, .L08027AC8 @ =0x0000077E
b .L08027B5A
.align 2, 0
.L08027AC8: .4byte 0x0000077E
.L08027ACC:
movs r5, #0xe6
ldr r1, .L08027AD4 @ =0x00000782
b .L08027B5A
.align 2, 0
.L08027AD4: .4byte 0x00000782
.L08027AD8:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08027AF0 @ =0x0000077A
b .L08027B5A
.align 2, 0
.L08027AF0: .4byte 0x0000077A
.L08027AF4:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08027B08 @ =0x0000077A
b .L08027B5A
.align 2, 0
.L08027B08: .4byte 0x0000077A
.L08027B0C:
movs r5, #0x83
lsls r5, r5, #1
b .L08027BB0
.L08027B12:
movs r5, #0x81
lsls r5, r5, #1
b .L08027BB0
.L08027B18:
movs r5, #0xfe
b .L08027BB0
.L08027B1C:
movs r5, #0xfa
b .L08027BB0
.L08027B20:
movs r5, #0x91
lsls r5, r5, #1
b .L08027BB0
.L08027B26:
movs r5, #0x8f
lsls r5, r5, #1
b .L08027BB0
.L08027B2C:
movs r5, #0x8d
lsls r5, r5, #1
b .L08027BB0
.L08027B32:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L08027BB0
subs r5, #0x40
b .L08027BB0
.L08027B48:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08027B68 @ =0x00000792
.L08027B5A:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L08027BB0
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L08027BB0
.align 2, 0
.L08027B68: .4byte 0x00000792
.L08027B6C:
movs r5, #0x3e
b .L08027BB0
.L08027B70:
movs r5, #0xa3
lsls r5, r5, #1
b .L08027BB0
.L08027B76:
movs r5, #0xa9
lsls r5, r5, #1
b .L08027BB0
.L08027B7C:
movs r5, #0x9d
lsls r5, r5, #1
b .L08027BB0
.L08027B82:
movs r5, #0x42
b .L08027BB0
.L08027B86:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L08027BB0
.L08027B98:
movs r5, #0xab
lsls r5, r5, #1
b .L08027BB0
.L08027B9E:
ldr r0, [r4]
b .L08027BEA
.L08027BA2:
adds r0, r6, #0
adds r0, #0x3d
ldrb r0, [r0]
movs r5, #0xf6
cmp r0, #0
beq .L08027BB0
movs r5, #0xf2
.L08027BB0:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
ldr r0, [r6]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
adds r6, #0xc0
cmp r4, r5
beq .L08027BE6
.L08027BD4:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L08027B9E
adds r4, #4
cmp r4, r5
bne .L08027BD4
.L08027BE6:
subs r0, r5, #4
ldr r0, [r0]
.L08027BEA:
movs r1, #0x6a
bl func_08008B74
movs r0, #1
strb r0, [r6]
add sp, #8
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.syntax divided

    @ ---- func_08027990 ----
.syntax unified
.align 2, 0
.globl func_08027990
.thumb_func
func_08027990:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x14
adds r6, r0, #0
ldr r0, [r6, #0x34]
ldr r1, .L08027D00 @ =0x00001C2C
adds r4, r0, r1
adds r0, r4, #0
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
beq .L08027C1E
b .L0802816C
.L08027C1E:
adds r0, r4, #0
bl func_0800F1E4
cmp r0, #4
beq .L08027C2A
b .L0802816C
.L08027C2A:
ldr r0, [r6, #0x34]
movs r2, #0xe5
lsls r2, r2, #5
adds r0, r0, r2
bl func_0800FFB0
cmp r0, #0
bne .L08027C3C
b .L08028182
.L08027C3C:
ldr r0, [r6, #0x34]
movs r3, #0xe5
lsls r3, r3, #5
adds r0, r0, r3
bl func_0800FFB4
adds r4, r0, #0
ldr r0, [r6, #0x34]
movs r1, #0xe5
lsls r1, r1, #5
adds r0, r0, r1
bl func_0800FFB8
adds r5, r0, #0
adds r7, r6, #0
adds r7, #0x88
movs r2, #0x3c
adds r2, r2, r6
mov sl, r2
adds r3, r6, #0
adds r3, #0xc0
str r3, [sp, #0x10]
movs r0, #0x7c
adds r0, r0, r6
mov sb, r0
cmp r4, r5
beq .L08027C8A
.L08027C72:
ldr r0, [r6]
ldr r1, [r0]
movs r2, #0xae
lsls r2, r2, #1
adds r1, r1, r2
ldr r2, [r1]
adds r1, r4, #0
bl _call_via_r2
adds r4, #1
cmp r4, r5
bne .L08027C72
.L08027C8A:
ldr r0, [r6, #0x34]
movs r3, #0xe5
lsls r3, r3, #5
adds r0, r0, r3
bl func_08010004
movs r0, #0
mov r8, r0
str r0, [r7, #4]
str r0, [r7, #8]
str r0, [r7, #0x14]
ldr r5, [r6, #0x10]
cmp r5, #0
beq .L08027CD8
adds r0, r6, #0
adds r0, #0x20
ldrb r4, [r0]
adds r4, #0x36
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
movs r1, #1
strb r1, [r0]
adds r0, #2
mov r2, r8
strb r2, [r0]
adds r0, #1
strb r1, [r0]
.L08027CD8:
movs r0, #0x2e
mov r3, sl
strb r0, [r3]
movs r0, #1
ldr r1, [sp, #0x10]
strb r0, [r1]
movs r5, #0xc9
lsls r5, r5, #1
ldr r0, .L08027D04 @ =0x0000FFFF
mov r2, sb
strh r0, [r2]
ldrb r0, [r3]
cmp r0, #0x39
bls .L08027CF6
b .L08028130
.L08027CF6:
lsls r0, r0, #2
ldr r1, .L08027D08 @ =.L08027D0C
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L08027D00: .4byte 0x00001C2C
.L08027D04: .4byte 0x0000FFFF
.L08027D08: .4byte .L08027D0C
.L08027D0C: @ jump table
.4byte .L08027DF4 @ case 0
.4byte .L08027ECE @ case 1
.4byte .L08027E68 @ case 2
.4byte .L08027ECE @ case 3
.4byte .L08027EB8 @ case 4
.4byte .L08027ECE @ case 5
.4byte .L08028000 @ case 6
.4byte .L0802800C @ case 7
.4byte .L08028122 @ case 8
.4byte .L08027F06 @ case 9
.4byte .L08028102 @ case 10
.4byte .L08027EEC @ case 11
.4byte .L08027EEC @ case 12
.4byte .L08027EE6 @ case 13
.4byte .L08027EEC @ case 14
.4byte .L08027EF2 @ case 15
.4byte .L08027EF6 @ case 16
.4byte .L080280F0 @ case 17
.4byte .L080280FC @ case 18
.4byte .L08027EFA @ case 19
.4byte .L08027F00 @ case 20
.4byte .L08028102 @ case 21
.4byte .L08027FF4 @ case 22
.4byte .L08027FFA @ case 23
.4byte .L08028006 @ case 24
.4byte .L08027F54 @ case 25
.4byte .L08027F54 @ case 26
.4byte .L08027F26 @ case 27
.4byte .L08027F44 @ case 28
.4byte .L08027F44 @ case 29
.4byte .L08027F84 @ case 30
.4byte .L08027FA8 @ case 31
.4byte .L08027FCE @ case 32
.4byte .L080280F0 @ case 33
.4byte .L08028058 @ case 34
.4byte .L08028074 @ case 35
.4byte .L0802808C @ case 36
.4byte .L08028092 @ case 37
.4byte .L08028098 @ case 38
.4byte .L0802809C @ case 39
.4byte .L080280A0 @ case 40
.4byte .L080280A6 @ case 41
.4byte .L080280AC @ case 42
.4byte .L080280AC @ case 43
.4byte .L080280B2 @ case 44
.4byte .L080280C8 @ case 45
.4byte .L080280EC @ case 46
.4byte .L08028102 @ case 47
.4byte .L080280F6 @ case 48
.4byte .L080280F0 @ case 49
.4byte .L080280F6 @ case 50
.4byte .L080280FC @ case 51
.4byte .L08028102 @ case 52
.4byte .L08028106 @ case 53
.4byte .L080280F0 @ case 54
.4byte .L080280F0 @ case 55
.4byte .L080280F6 @ case 56
.4byte .L080280F6 @ case 57
.L08027DF4:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08027E26
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L08027E0E
b .L08028118
.L08027E0E:
cmp r0, #1
bgt .L08027E1A
cmp r0, #0
bne .L08027E18
b .L080280F6
.L08027E18:
b .L08028130
.L08027E1A:
cmp r0, #2
beq .L08027E20
b .L08028130
.L08027E20:
movs r5, #0xa7
lsls r5, r5, #1
b .L08028130
.L08027E26:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L08027E42
cmp r0, #1
bgt .L08027E3C
cmp r0, #0
bne .L08027E3A
b .L08027F54
.L08027E3A:
b .L08028130
.L08027E3C:
cmp r0, #2
beq .L08027E54
b .L08028130
.L08027E42:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08027E64
adds r1, #0x94
b .L08027E64
.L08027E54:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08027E64
adds r1, #0x2c
.L08027E64:
adds r5, r1, #0
b .L08028130
.L08027E68:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08027E78
b .L080280F6
.L08027E78:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L08027F54
cmp r3, #0
blt .L08027F54
ldr r2, .L08027EB4 @ =gUnk_080F0FCC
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
b .L08027FC4
.align 2, 0
.L08027EB4: .4byte gUnk_080F0FCC
.L08027EB8:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08027ECC
b .L08028130
.L08027ECC:
b .L080280F6
.L08027ECE:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08027EE2
b .L08028130
.L08027EE2:
subs r5, #0x40
b .L08028130
.L08027EE6:
movs r5, #0x9b
lsls r5, r5, #1
b .L08028130
.L08027EEC:
movs r5, #0xcf
lsls r5, r5, #1
b .L08028130
.L08027EF2:
movs r5, #0x4e
b .L08028130
.L08027EF6:
movs r5, #0x46
b .L08028130
.L08027EFA:
movs r5, #0x9f
lsls r5, r5, #1
b .L08028130
.L08027F00:
movs r5, #0xa1
lsls r5, r5, #1
b .L08028130
.L08027F06:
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
b .L08027FE8
.L08027F26:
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
b .L08027F9C
.L08027F44:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L08027F5A
.L08027F54:
movs r5, #0xc9
lsls r5, r5, #1
b .L08028130
.L08027F5A:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L08027F6A
adds r5, #4
.L08027F6A:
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
b .L08027FE8
.L08027F84:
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
.L08027F9C:
strb r1, [r0]
bl GetIconId__C4Tool
mov r2, sb
strh r0, [r2]
b .L08028130
.L08027FA8:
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
strb r1, [r0]
.L08027FC4:
bl GetIconId__C4Tool
mov r3, sb
strh r0, [r3]
b .L08028130
.L08027FCE:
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
.L08027FE8:
strb r1, [r0]
bl GetIconId__C4Tool
mov r1, sb
strh r0, [r1]
b .L08028130
.L08027FF4:
movs r5, #0xfd
lsls r5, r5, #1
b .L08028130
.L08027FFA:
movs r5, #0xcb
lsls r5, r5, #1
b .L08028130
.L08028000:
movs r5, #0x89
lsls r5, r5, #1
b .L08028130
.L08028006:
movs r5, #0x8b
lsls r5, r5, #1
b .L08028130
.L0802800C:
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
beq .L08028040
cmp r0, #1
bgt .L0802802E
cmp r0, #0
beq .L08028034
b .L08028130
.L0802802E:
cmp r0, #2
beq .L0802804C
b .L08028130
.L08028034:
movs r5, #0xea
ldr r1, .L0802803C @ =0x0000077A
b .L080280DA
.align 2, 0
.L0802803C: .4byte 0x0000077A
.L08028040:
movs r5, #0xee
ldr r1, .L08028048 @ =0x0000077E
b .L080280DA
.align 2, 0
.L08028048: .4byte 0x0000077E
.L0802804C:
movs r5, #0xe6
ldr r1, .L08028054 @ =0x00000782
b .L080280DA
.align 2, 0
.L08028054: .4byte 0x00000782
.L08028058:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08028070 @ =0x0000077A
b .L080280DA
.align 2, 0
.L08028070: .4byte 0x0000077A
.L08028074:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08028088 @ =0x0000077A
b .L080280DA
.align 2, 0
.L08028088: .4byte 0x0000077A
.L0802808C:
movs r5, #0x83
lsls r5, r5, #1
b .L08028130
.L08028092:
movs r5, #0x81
lsls r5, r5, #1
b .L08028130
.L08028098:
movs r5, #0xfe
b .L08028130
.L0802809C:
movs r5, #0xfa
b .L08028130
.L080280A0:
movs r5, #0x91
lsls r5, r5, #1
b .L08028130
.L080280A6:
movs r5, #0x8f
lsls r5, r5, #1
b .L08028130
.L080280AC:
movs r5, #0x8d
lsls r5, r5, #1
b .L08028130
.L080280B2:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L08028130
subs r5, #0x40
b .L08028130
.L080280C8:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L080280E8 @ =0x00000792
.L080280DA:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L08028130
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L08028130
.align 2, 0
.L080280E8: .4byte 0x00000792
.L080280EC:
movs r5, #0x3e
b .L08028130
.L080280F0:
movs r5, #0xa3
lsls r5, r5, #1
b .L08028130
.L080280F6:
movs r5, #0xa9
lsls r5, r5, #1
b .L08028130
.L080280FC:
movs r5, #0x9d
lsls r5, r5, #1
b .L08028130
.L08028102:
movs r5, #0x42
b .L08028130
.L08028106:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L08028130
.L08028118:
movs r5, #0xab
lsls r5, r5, #1
b .L08028130
.L0802811E:
ldr r0, [r4]
b .L08028168
.L08028122:
adds r0, r6, #0
adds r0, #0x3d
ldrb r0, [r0]
movs r5, #0xf6
cmp r0, #0
beq .L08028130
movs r5, #0xf2
.L08028130:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
ldr r0, [r6]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L08028164
.L08028152:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802811E
adds r4, #4
cmp r4, r5
bne .L08028152
.L08028164:
subs r0, r5, #4
ldr r0, [r0]
.L08028168:
movs r1, #0x6e
b .L0802862E
.L0802816C:
adds r0, r6, #0
bl func_08026058
mov r4, sp
adds r4, #7
strb r0, [r4]
adds r0, r4, #0
bl GetPrice__C7Product
cmp r0, #0
bne .L08028186
.L08028182:
movs r0, #0
b .L08028634
.L08028186:
ldr r0, [r6]
ldr r1, [r0]
movs r3, #0xae
lsls r3, r3, #1
adds r1, r1, r3
ldr r2, [r1]
adds r1, r4, #0
bl _call_via_r2
adds r1, r6, #0
adds r1, #0xc0
movs r0, #1
strb r0, [r1]
adds r2, r6, #0
adds r2, #0x3c
movs r0, #0xe
strb r0, [r2]
movs r5, #0xc9
lsls r5, r5, #1
subs r1, #0x44
ldr r0, .L080281C8 @ =0x0000FFFF
strh r0, [r1]
ldrb r0, [r2]
mov sb, r1
cmp r0, #0x39
bls .L080281BC
b .L080285F4
.L080281BC:
lsls r0, r0, #2
ldr r1, .L080281CC @ =.L080281D0
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L080281C8: .4byte 0x0000FFFF
.L080281CC: .4byte .L080281D0
.L080281D0: @ jump table
.4byte .L080282B8 @ case 0
.4byte .L08028392 @ case 1
.4byte .L0802832C @ case 2
.4byte .L08028392 @ case 3
.4byte .L0802837C @ case 4
.4byte .L08028392 @ case 5
.4byte .L080284C4 @ case 6
.4byte .L080284D0 @ case 7
.4byte .L080285E6 @ case 8
.4byte .L080283CA @ case 9
.4byte .L080285C6 @ case 10
.4byte .L080283B0 @ case 11
.4byte .L080283B0 @ case 12
.4byte .L080283AA @ case 13
.4byte .L080283B0 @ case 14
.4byte .L080283B6 @ case 15
.4byte .L080283BA @ case 16
.4byte .L080285B4 @ case 17
.4byte .L080285C0 @ case 18
.4byte .L080283BE @ case 19
.4byte .L080283C4 @ case 20
.4byte .L080285C6 @ case 21
.4byte .L080284B8 @ case 22
.4byte .L080284BE @ case 23
.4byte .L080284CA @ case 24
.4byte .L08028418 @ case 25
.4byte .L08028418 @ case 26
.4byte .L080283EA @ case 27
.4byte .L08028408 @ case 28
.4byte .L08028408 @ case 29
.4byte .L08028448 @ case 30
.4byte .L0802846C @ case 31
.4byte .L08028492 @ case 32
.4byte .L080285B4 @ case 33
.4byte .L0802851C @ case 34
.4byte .L08028538 @ case 35
.4byte .L08028550 @ case 36
.4byte .L08028556 @ case 37
.4byte .L0802855C @ case 38
.4byte .L08028560 @ case 39
.4byte .L08028564 @ case 40
.4byte .L0802856A @ case 41
.4byte .L08028570 @ case 42
.4byte .L08028570 @ case 43
.4byte .L08028576 @ case 44
.4byte .L0802858C @ case 45
.4byte .L080285B0 @ case 46
.4byte .L080285C6 @ case 47
.4byte .L080285BA @ case 48
.4byte .L080285B4 @ case 49
.4byte .L080285BA @ case 50
.4byte .L080285C0 @ case 51
.4byte .L080285C6 @ case 52
.4byte .L080285CA @ case 53
.4byte .L080285B4 @ case 54
.4byte .L080285B4 @ case 55
.4byte .L080285BA @ case 56
.4byte .L080285BA @ case 57
.L080282B8:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L080282EA
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L080282D2
b .L080285DC
.L080282D2:
cmp r0, #1
bgt .L080282DE
cmp r0, #0
bne .L080282DC
b .L080285BA
.L080282DC:
b .L080285F4
.L080282DE:
cmp r0, #2
beq .L080282E4
b .L080285F4
.L080282E4:
movs r5, #0xa7
lsls r5, r5, #1
b .L080285F4
.L080282EA:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L08028306
cmp r0, #1
bgt .L08028300
cmp r0, #0
bne .L080282FE
b .L08028418
.L080282FE:
b .L080285F4
.L08028300:
cmp r0, #2
beq .L08028318
b .L080285F4
.L08028306:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08028328
adds r1, #0x94
b .L08028328
.L08028318:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08028328
adds r1, #0x2c
.L08028328:
adds r5, r1, #0
b .L080285F4
.L0802832C:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802833C
b .L080285BA
.L0802833C:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L08028418
cmp r3, #0
blt .L08028418
ldr r2, .L08028378 @ =gUnk_080F0FCC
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
add r0, sp, #8
b .L080284AC
.align 2, 0
.L08028378: .4byte gUnk_080F0FCC
.L0802837C:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08028390
b .L080285F4
.L08028390:
b .L080285BA
.L08028392:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L080283A6
b .L080285F4
.L080283A6:
subs r5, #0x40
b .L080285F4
.L080283AA:
movs r5, #0x9b
lsls r5, r5, #1
b .L080285F4
.L080283B0:
movs r5, #0xcf
lsls r5, r5, #1
b .L080285F4
.L080283B6:
movs r5, #0x4e
b .L080285F4
.L080283BA:
movs r5, #0x46
b .L080285F4
.L080283BE:
movs r5, #0x9f
lsls r5, r5, #1
b .L080285F4
.L080283C4:
movs r5, #0xa1
lsls r5, r5, #1
b .L080285F4
.L080283CA:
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
adds r0, #9
b .L08028460
.L080283EA:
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
adds r0, #0xa
b .L08028486
.L08028408:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L0802841E
.L08028418:
movs r5, #0xc9
lsls r5, r5, #1
b .L080285F4
.L0802841E:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L0802842E
adds r5, #4
.L0802842E:
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #0xb
b .L080284AC
.L08028448:
movs r5, #0x76
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
add r0, sp, #0xc
.L08028460:
strb r1, [r0]
bl GetIconId__C4Tool
mov r2, sb
strh r0, [r2]
b .L080285F4
.L0802846C:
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
adds r0, #0xd
.L08028486:
strb r1, [r0]
bl GetIconId__C4Tool
mov r3, sb
strh r0, [r3]
b .L080285F4
.L08028492:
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
adds r0, #0xe
.L080284AC:
strb r1, [r0]
bl GetIconId__C4Tool
mov r1, sb
strh r0, [r1]
b .L080285F4
.L080284B8:
movs r5, #0xfd
lsls r5, r5, #1
b .L080285F4
.L080284BE:
movs r5, #0xcb
lsls r5, r5, #1
b .L080285F4
.L080284C4:
movs r5, #0x89
lsls r5, r5, #1
b .L080285F4
.L080284CA:
movs r5, #0x8b
lsls r5, r5, #1
b .L080285F4
.L080284D0:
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
beq .L08028504
cmp r0, #1
bgt .L080284F2
cmp r0, #0
beq .L080284F8
b .L080285F4
.L080284F2:
cmp r0, #2
beq .L08028510
b .L080285F4
.L080284F8:
movs r5, #0xea
ldr r1, .L08028500 @ =0x0000077A
b .L0802859E
.align 2, 0
.L08028500: .4byte 0x0000077A
.L08028504:
movs r5, #0xee
ldr r1, .L0802850C @ =0x0000077E
b .L0802859E
.align 2, 0
.L0802850C: .4byte 0x0000077E
.L08028510:
movs r5, #0xe6
ldr r1, .L08028518 @ =0x00000782
b .L0802859E
.align 2, 0
.L08028518: .4byte 0x00000782
.L0802851C:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08028534 @ =0x0000077A
b .L0802859E
.align 2, 0
.L08028534: .4byte 0x0000077A
.L08028538:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L0802854C @ =0x0000077A
b .L0802859E
.align 2, 0
.L0802854C: .4byte 0x0000077A
.L08028550:
movs r5, #0x83
lsls r5, r5, #1
b .L080285F4
.L08028556:
movs r5, #0x81
lsls r5, r5, #1
b .L080285F4
.L0802855C:
movs r5, #0xfe
b .L080285F4
.L08028560:
movs r5, #0xfa
b .L080285F4
.L08028564:
movs r5, #0x91
lsls r5, r5, #1
b .L080285F4
.L0802856A:
movs r5, #0x8f
lsls r5, r5, #1
b .L080285F4
.L08028570:
movs r5, #0x8d
lsls r5, r5, #1
b .L080285F4
.L08028576:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L080285F4
subs r5, #0x40
b .L080285F4
.L0802858C:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L080285AC @ =0x00000792
.L0802859E:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L080285F4
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L080285F4
.align 2, 0
.L080285AC: .4byte 0x00000792
.L080285B0:
movs r5, #0x3e
b .L080285F4
.L080285B4:
movs r5, #0xa3
lsls r5, r5, #1
b .L080285F4
.L080285BA:
movs r5, #0xa9
lsls r5, r5, #1
b .L080285F4
.L080285C0:
movs r5, #0x9d
lsls r5, r5, #1
b .L080285F4
.L080285C6:
movs r5, #0x42
b .L080285F4
.L080285CA:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L080285F4
.L080285DC:
movs r5, #0xab
lsls r5, r5, #1
b .L080285F4
.L080285E2:
ldr r0, [r4]
b .L0802862C
.L080285E6:
adds r0, r6, #0
adds r0, #0x3d
ldrb r0, [r0]
movs r5, #0xf6
cmp r0, #0
beq .L080285F4
movs r5, #0xf2
.L080285F4:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
ldr r0, [r6]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L08028628
.L08028616:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L080285E2
adds r4, #4
cmp r4, r5
bne .L08028616
.L08028628:
subs r0, r5, #4
ldr r0, [r0]
.L0802862C:
movs r1, #0x6c
.L0802862E:
bl func_08008B74
movs r0, #1
.L08028634:
add sp, #0x14
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r1}
bx r1
.syntax divided

    @ ---- func_080283D8 ----
.syntax unified
.align 2, 0
.globl func_080283D8
.thumb_func
func_080283D8:
push {r4, r5, r6, r7, lr}
sub sp, #8
adds r6, r0, #0
ldr r0, [r6, #0x34]
ldr r1, .L08028690 @ =0x00001C2C
adds r0, r0, r1
bl func_0800F170
lsls r0, r0, #0x18
lsrs r4, r0, #0x18
cmp r4, #0
beq .L0802865E
b .L08028B46
.L0802865E:
adds r1, r6, #0
adds r1, #0xc0
movs r0, #1
strb r0, [r1]
subs r1, #0x84
movs r0, #0xb
strb r0, [r1]
adds r2, r6, #0
adds r2, #0x88
movs r0, #0xa8
lsls r0, r0, #0xd
str r4, [r2, #4]
str r4, [r2, #8]
str r0, [r2, #0x14]
adds r0, r6, #0
adds r0, #0x20
ldrb r3, [r0]
adds r7, r1, #0
cmp r3, #1
beq .L080286B8
cmp r3, #1
bgt .L08028694
cmp r3, #0
beq .L080286C8
b .L080286D0
.align 2, 0
.L08028690: .4byte 0x00001C2C
.L08028694:
cmp r3, #2
beq .L0802869E
cmp r3, #3
beq .L080286A8
b .L080286D0
.L0802869E:
ldr r0, .L080286A4 @ =0xFFFE5556
b .L080286AA
.align 2, 0
.L080286A4: .4byte 0xFFFE5556
.L080286A8:
ldr r0, .L080286B4 @ =0x0001AAAA
.L080286AA:
str r0, [r2, #0xc]
str r4, [r2, #0x10]
str r4, [r2, #0x18]
b .L080286D0
.align 2, 0
.L080286B4: .4byte 0x0001AAAA
.L080286B8:
ldr r0, .L080286C4 @ =0xFFFE5556
str r4, [r2, #0xc]
str r0, [r2, #0x10]
str r4, [r2, #0x18]
b .L080286D0
.align 2, 0
.L080286C4: .4byte 0xFFFE5556
.L080286C8:
ldr r0, .L080286F0 @ =0x0001AAAA
str r3, [r2, #0xc]
str r0, [r2, #0x10]
str r3, [r2, #0x18]
.L080286D0:
movs r5, #0xc9
lsls r5, r5, #1
adds r1, r6, #0
adds r1, #0x7c
ldr r0, .L080286F4 @ =0x0000FFFF
strh r0, [r1]
ldrb r0, [r7]
adds r7, r1, #0
cmp r0, #0x39
bls .L080286E6
b .L08028B08
.L080286E6:
lsls r0, r0, #2
ldr r1, .L080286F8 @ =.L080286FC
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L080286F0: .4byte 0x0001AAAA
.L080286F4: .4byte 0x0000FFFF
.L080286F8: .4byte .L080286FC
.L080286FC: @ jump table
.4byte .L080287E4 @ case 0
.4byte .L080288BE @ case 1
.4byte .L08028858 @ case 2
.4byte .L080288BE @ case 3
.4byte .L080288A8 @ case 4
.4byte .L080288BE @ case 5
.4byte .L080289DA @ case 6
.4byte .L080289E6 @ case 7
.4byte .L08028AFA @ case 8
.4byte .L080288F6 @ case 9
.4byte .L08028ADA @ case 10
.4byte .L080288DC @ case 11
.4byte .L080288DC @ case 12
.4byte .L080288D6 @ case 13
.4byte .L080288DC @ case 14
.4byte .L080288E2 @ case 15
.4byte .L080288E6 @ case 16
.4byte .L08028AC8 @ case 17
.4byte .L08028AD4 @ case 18
.4byte .L080288EA @ case 19
.4byte .L080288F0 @ case 20
.4byte .L08028ADA @ case 21
.4byte .L080289CE @ case 22
.4byte .L080289D4 @ case 23
.4byte .L080289E0 @ case 24
.4byte .L08028944 @ case 25
.4byte .L08028944 @ case 26
.4byte .L08028916 @ case 27
.4byte .L08028934 @ case 28
.4byte .L08028934 @ case 29
.4byte .L08028974 @ case 30
.4byte .L0802898E @ case 31
.4byte .L080289AA @ case 32
.4byte .L08028AC8 @ case 33
.4byte .L08028A30 @ case 34
.4byte .L08028A4C @ case 35
.4byte .L08028A64 @ case 36
.4byte .L08028A6A @ case 37
.4byte .L08028A70 @ case 38
.4byte .L08028A74 @ case 39
.4byte .L08028A78 @ case 40
.4byte .L08028A7E @ case 41
.4byte .L08028A84 @ case 42
.4byte .L08028A84 @ case 43
.4byte .L08028A8A @ case 44
.4byte .L08028AA0 @ case 45
.4byte .L08028AC4 @ case 46
.4byte .L08028ADA @ case 47
.4byte .L08028ACE @ case 48
.4byte .L08028AC8 @ case 49
.4byte .L08028ACE @ case 50
.4byte .L08028AD4 @ case 51
.4byte .L08028ADA @ case 52
.4byte .L08028ADE @ case 53
.4byte .L08028AC8 @ case 54
.4byte .L08028AC8 @ case 55
.4byte .L08028ACE @ case 56
.4byte .L08028ACE @ case 57
.L080287E4:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08028816
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L080287FE
b .L08028AF0
.L080287FE:
cmp r0, #1
bgt .L0802880A
cmp r0, #0
bne .L08028808
b .L08028ACE
.L08028808:
b .L08028B08
.L0802880A:
cmp r0, #2
beq .L08028810
b .L08028B08
.L08028810:
movs r5, #0xa7
lsls r5, r5, #1
b .L08028B08
.L08028816:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L08028832
cmp r0, #1
bgt .L0802882C
cmp r0, #0
bne .L0802882A
b .L08028944
.L0802882A:
b .L08028B08
.L0802882C:
cmp r0, #2
beq .L08028844
b .L08028B08
.L08028832:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08028854
adds r1, #0x94
b .L08028854
.L08028844:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08028854
adds r1, #0x2c
.L08028854:
adds r5, r1, #0
b .L08028B08
.L08028858:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08028868
b .L08028ACE
.L08028868:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L08028944
cmp r3, #0
blt .L08028944
ldr r2, .L080288A4 @ =gUnk_080F0FCC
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
b .L080289C6
.align 2, 0
.L080288A4: .4byte gUnk_080F0FCC
.L080288A8:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L080288BC
b .L08028B08
.L080288BC:
b .L08028ACE
.L080288BE:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L080288D2
b .L08028B08
.L080288D2:
subs r5, #0x40
b .L08028B08
.L080288D6:
movs r5, #0x9b
lsls r5, r5, #1
b .L08028B08
.L080288DC:
movs r5, #0xcf
lsls r5, r5, #1
b .L08028B08
.L080288E2:
movs r5, #0x4e
b .L08028B08
.L080288E6:
movs r5, #0x46
b .L08028B08
.L080288EA:
movs r5, #0x9f
lsls r5, r5, #1
b .L08028B08
.L080288F0:
movs r5, #0xa1
lsls r5, r5, #1
b .L08028B08
.L080288F6:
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
b .L080289C4
.L08028916:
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
b .L080289C4
.L08028934:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L0802894A
.L08028944:
movs r5, #0xc9
lsls r5, r5, #1
b .L08028B08
.L0802894A:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L0802895A
adds r5, #4
.L0802895A:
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
b .L080289C4
.L08028974:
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
b .L080289C4
.L0802898E:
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
b .L080289C4
.L080289AA:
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
.L080289C4:
strb r1, [r0]
.L080289C6:
bl GetIconId__C4Tool
strh r0, [r7]
b .L08028B08
.L080289CE:
movs r5, #0xfd
lsls r5, r5, #1
b .L08028B08
.L080289D4:
movs r5, #0xcb
lsls r5, r5, #1
b .L08028B08
.L080289DA:
movs r5, #0x89
lsls r5, r5, #1
b .L08028B08
.L080289E0:
movs r5, #0x8b
lsls r5, r5, #1
b .L08028B08
.L080289E6:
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
beq .L08028A18
cmp r0, #1
bgt .L08028A08
cmp r0, #0
beq .L08028A0E
b .L08028B08
.L08028A08:
cmp r0, #2
beq .L08028A24
b .L08028B08
.L08028A0E:
movs r5, #0xea
ldr r1, .L08028A14 @ =0x0000077A
b .L08028AB2
.align 2, 0
.L08028A14: .4byte 0x0000077A
.L08028A18:
movs r5, #0xee
ldr r1, .L08028A20 @ =0x0000077E
b .L08028AB2
.align 2, 0
.L08028A20: .4byte 0x0000077E
.L08028A24:
movs r5, #0xe6
ldr r1, .L08028A2C @ =0x00000782
b .L08028AB2
.align 2, 0
.L08028A2C: .4byte 0x00000782
.L08028A30:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08028A48 @ =0x0000077A
b .L08028AB2
.align 2, 0
.L08028A48: .4byte 0x0000077A
.L08028A4C:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08028A60 @ =0x0000077A
b .L08028AB2
.align 2, 0
.L08028A60: .4byte 0x0000077A
.L08028A64:
movs r5, #0x83
lsls r5, r5, #1
b .L08028B08
.L08028A6A:
movs r5, #0x81
lsls r5, r5, #1
b .L08028B08
.L08028A70:
movs r5, #0xfe
b .L08028B08
.L08028A74:
movs r5, #0xfa
b .L08028B08
.L08028A78:
movs r5, #0x91
lsls r5, r5, #1
b .L08028B08
.L08028A7E:
movs r5, #0x8f
lsls r5, r5, #1
b .L08028B08
.L08028A84:
movs r5, #0x8d
lsls r5, r5, #1
b .L08028B08
.L08028A8A:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L08028B08
subs r5, #0x40
b .L08028B08
.L08028AA0:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08028AC0 @ =0x00000792
.L08028AB2:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L08028B08
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L08028B08
.align 2, 0
.L08028AC0: .4byte 0x00000792
.L08028AC4:
movs r5, #0x3e
b .L08028B08
.L08028AC8:
movs r5, #0xa3
lsls r5, r5, #1
b .L08028B08
.L08028ACE:
movs r5, #0xa9
lsls r5, r5, #1
b .L08028B08
.L08028AD4:
movs r5, #0x9d
lsls r5, r5, #1
b .L08028B08
.L08028ADA:
movs r5, #0x42
b .L08028B08
.L08028ADE:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L08028B08
.L08028AF0:
movs r5, #0xab
lsls r5, r5, #1
b .L08028B08
.L08028AF6:
ldr r0, [r4]
b .L08028B40
.L08028AFA:
adds r0, r6, #0
adds r0, #0x3d
ldrb r0, [r0]
movs r5, #0xf6
cmp r0, #0
beq .L08028B08
movs r5, #0xf2
.L08028B08:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
ldr r0, [r6]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L08028B3C
.L08028B2A:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L08028AF6
adds r4, #4
cmp r4, r5
bne .L08028B2A
.L08028B3C:
subs r0, r5, #4
ldr r0, [r0]
.L08028B40:
movs r1, #0x6c
bl func_08008B74
.L08028B46:
add sp, #8
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.align 2, 0
.syntax divided

    @ ---- func_080288E4 ----
.syntax unified
.align 2, 0
.globl func_080288E4
.thumb_func
func_080288E4:
push {r4, r5, r6, r7, lr}
sub sp, #8
adds r6, r0, #0
adds r7, r6, #0
adds r7, #0x3c
movs r0, #0xe
strb r0, [r7]
adds r1, r6, #0
adds r1, #0xc0
movs r0, #1
strb r0, [r1]
ldr r0, [r6, #0x34]
ldr r1, .L08028BA0 @ =0x00001C2C
adds r4, r0, r1
adds r0, r4, #0
bl func_0800F170
lsls r0, r0, #0x18
lsrs r5, r0, #0x18
cmp r5, #0
bne .L08028BFA
adds r0, r4, #0
bl func_0800F1E4
cmp r0, #3
bgt .L08028BFA
cmp r0, #2
blt .L08028BFA
movs r0, #0xd
strb r0, [r7]
adds r0, r6, #0
adds r0, #0x20
ldrb r3, [r0]
cmp r3, #1
beq .L08028BD6
cmp r3, #1
bgt .L08028BA4
cmp r3, #0
beq .L08028BE8
b .L08028BFA
.align 2, 0
.L08028BA0: .4byte 0x00001C2C
.L08028BA4:
cmp r3, #2
beq .L08028BAE
cmp r3, #3
beq .L08028BC4
b .L08028BFA
.L08028BAE:
adds r0, r6, #0
adds r0, #0x88
ldr r1, .L08028BC0 @ =0xFFF60000
movs r2, #0xc0
lsls r2, r2, #0xc
str r1, [r0, #4]
str r5, [r0, #8]
b .L08028BF8
.align 2, 0
.L08028BC0: .4byte 0xFFF60000
.L08028BC4:
adds r0, r6, #0
adds r0, #0x88
movs r1, #0xa0
lsls r1, r1, #0xc
movs r2, #0xc0
lsls r2, r2, #0xc
str r1, [r0, #4]
str r5, [r0, #8]
b .L08028BF8
.L08028BD6:
adds r0, r6, #0
adds r0, #0x88
ldr r1, .L08028BE4 @ =0xFFF60000
movs r2, #0xc0
lsls r2, r2, #0xc
str r5, [r0, #4]
b .L08028BF6
.align 2, 0
.L08028BE4: .4byte 0xFFF60000
.L08028BE8:
adds r0, r6, #0
adds r0, #0x88
movs r1, #0xa0
lsls r1, r1, #0xc
movs r2, #0xc0
lsls r2, r2, #0xc
str r3, [r0, #4]
.L08028BF6:
str r1, [r0, #8]
.L08028BF8:
str r2, [r0, #0x14]
.L08028BFA:
movs r5, #0xc9
lsls r5, r5, #1
adds r0, r6, #0
adds r0, #0x7c
ldr r1, .L08028C20 @ =0x0000FFFF
strh r1, [r0]
adds r1, r6, #0
adds r1, #0x3c
ldrb r1, [r1]
adds r7, r0, #0
cmp r1, #0x39
bls .L08028C14
b .L08029034
.L08028C14:
lsls r0, r1, #2
ldr r1, .L08028C24 @ =.L08028C28
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L08028C20: .4byte 0x0000FFFF
.L08028C24: .4byte .L08028C28
.L08028C28: @ jump table
.4byte .L08028D10 @ case 0
.4byte .L08028DEA @ case 1
.4byte .L08028D84 @ case 2
.4byte .L08028DEA @ case 3
.4byte .L08028DD4 @ case 4
.4byte .L08028DEA @ case 5
.4byte .L08028F06 @ case 6
.4byte .L08028F12 @ case 7
.4byte .L08029026 @ case 8
.4byte .L08028E22 @ case 9
.4byte .L08029006 @ case 10
.4byte .L08028E08 @ case 11
.4byte .L08028E08 @ case 12
.4byte .L08028E02 @ case 13
.4byte .L08028E08 @ case 14
.4byte .L08028E0E @ case 15
.4byte .L08028E12 @ case 16
.4byte .L08028FF4 @ case 17
.4byte .L08029000 @ case 18
.4byte .L08028E16 @ case 19
.4byte .L08028E1C @ case 20
.4byte .L08029006 @ case 21
.4byte .L08028EFA @ case 22
.4byte .L08028F00 @ case 23
.4byte .L08028F0C @ case 24
.4byte .L08028E70 @ case 25
.4byte .L08028E70 @ case 26
.4byte .L08028E42 @ case 27
.4byte .L08028E60 @ case 28
.4byte .L08028E60 @ case 29
.4byte .L08028EA0 @ case 30
.4byte .L08028EBA @ case 31
.4byte .L08028ED6 @ case 32
.4byte .L08028FF4 @ case 33
.4byte .L08028F5C @ case 34
.4byte .L08028F78 @ case 35
.4byte .L08028F90 @ case 36
.4byte .L08028F96 @ case 37
.4byte .L08028F9C @ case 38
.4byte .L08028FA0 @ case 39
.4byte .L08028FA4 @ case 40
.4byte .L08028FAA @ case 41
.4byte .L08028FB0 @ case 42
.4byte .L08028FB0 @ case 43
.4byte .L08028FB6 @ case 44
.4byte .L08028FCC @ case 45
.4byte .L08028FF0 @ case 46
.4byte .L08029006 @ case 47
.4byte .L08028FFA @ case 48
.4byte .L08028FF4 @ case 49
.4byte .L08028FFA @ case 50
.4byte .L08029000 @ case 51
.4byte .L08029006 @ case 52
.4byte .L0802900A @ case 53
.4byte .L08028FF4 @ case 54
.4byte .L08028FF4 @ case 55
.4byte .L08028FFA @ case 56
.4byte .L08028FFA @ case 57
.L08028D10:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08028D42
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L08028D2A
b .L0802901C
.L08028D2A:
cmp r0, #1
bgt .L08028D36
cmp r0, #0
bne .L08028D34
b .L08028FFA
.L08028D34:
b .L08029034
.L08028D36:
cmp r0, #2
beq .L08028D3C
b .L08029034
.L08028D3C:
movs r5, #0xa7
lsls r5, r5, #1
b .L08029034
.L08028D42:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L08028D5E
cmp r0, #1
bgt .L08028D58
cmp r0, #0
bne .L08028D56
b .L08028E70
.L08028D56:
b .L08029034
.L08028D58:
cmp r0, #2
beq .L08028D70
b .L08029034
.L08028D5E:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08028D80
adds r1, #0x94
b .L08028D80
.L08028D70:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08028D80
adds r1, #0x2c
.L08028D80:
adds r5, r1, #0
b .L08029034
.L08028D84:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08028D94
b .L08028FFA
.L08028D94:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L08028E70
cmp r3, #0
blt .L08028E70
ldr r2, .L08028DD0 @ =gUnk_080F0FCC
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
b .L08028EF2
.align 2, 0
.L08028DD0: .4byte gUnk_080F0FCC
.L08028DD4:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08028DE8
b .L08029034
.L08028DE8:
b .L08028FFA
.L08028DEA:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08028DFE
b .L08029034
.L08028DFE:
subs r5, #0x40
b .L08029034
.L08028E02:
movs r5, #0x9b
lsls r5, r5, #1
b .L08029034
.L08028E08:
movs r5, #0xcf
lsls r5, r5, #1
b .L08029034
.L08028E0E:
movs r5, #0x4e
b .L08029034
.L08028E12:
movs r5, #0x46
b .L08029034
.L08028E16:
movs r5, #0x9f
lsls r5, r5, #1
b .L08029034
.L08028E1C:
movs r5, #0xa1
lsls r5, r5, #1
b .L08029034
.L08028E22:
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
b .L08028EF0
.L08028E42:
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
b .L08028EF0
.L08028E60:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L08028E76
.L08028E70:
movs r5, #0xc9
lsls r5, r5, #1
b .L08029034
.L08028E76:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L08028E86
adds r5, #4
.L08028E86:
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
b .L08028EF0
.L08028EA0:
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
b .L08028EF0
.L08028EBA:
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
b .L08028EF0
.L08028ED6:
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
.L08028EF0:
strb r1, [r0]
.L08028EF2:
bl GetIconId__C4Tool
strh r0, [r7]
b .L08029034
.L08028EFA:
movs r5, #0xfd
lsls r5, r5, #1
b .L08029034
.L08028F00:
movs r5, #0xcb
lsls r5, r5, #1
b .L08029034
.L08028F06:
movs r5, #0x89
lsls r5, r5, #1
b .L08029034
.L08028F0C:
movs r5, #0x8b
lsls r5, r5, #1
b .L08029034
.L08028F12:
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
beq .L08028F44
cmp r0, #1
bgt .L08028F34
cmp r0, #0
beq .L08028F3A
b .L08029034
.L08028F34:
cmp r0, #2
beq .L08028F50
b .L08029034
.L08028F3A:
movs r5, #0xea
ldr r1, .L08028F40 @ =0x0000077A
b .L08028FDE
.align 2, 0
.L08028F40: .4byte 0x0000077A
.L08028F44:
movs r5, #0xee
ldr r1, .L08028F4C @ =0x0000077E
b .L08028FDE
.align 2, 0
.L08028F4C: .4byte 0x0000077E
.L08028F50:
movs r5, #0xe6
ldr r1, .L08028F58 @ =0x00000782
b .L08028FDE
.align 2, 0
.L08028F58: .4byte 0x00000782
.L08028F5C:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08028F74 @ =0x0000077A
b .L08028FDE
.align 2, 0
.L08028F74: .4byte 0x0000077A
.L08028F78:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08028F8C @ =0x0000077A
b .L08028FDE
.align 2, 0
.L08028F8C: .4byte 0x0000077A
.L08028F90:
movs r5, #0x83
lsls r5, r5, #1
b .L08029034
.L08028F96:
movs r5, #0x81
lsls r5, r5, #1
b .L08029034
.L08028F9C:
movs r5, #0xfe
b .L08029034
.L08028FA0:
movs r5, #0xfa
b .L08029034
.L08028FA4:
movs r5, #0x91
lsls r5, r5, #1
b .L08029034
.L08028FAA:
movs r5, #0x8f
lsls r5, r5, #1
b .L08029034
.L08028FB0:
movs r5, #0x8d
lsls r5, r5, #1
b .L08029034
.L08028FB6:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L08029034
subs r5, #0x40
b .L08029034
.L08028FCC:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08028FEC @ =0x00000792
.L08028FDE:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L08029034
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L08029034
.align 2, 0
.L08028FEC: .4byte 0x00000792
.L08028FF0:
movs r5, #0x3e
b .L08029034
.L08028FF4:
movs r5, #0xa3
lsls r5, r5, #1
b .L08029034
.L08028FFA:
movs r5, #0xa9
lsls r5, r5, #1
b .L08029034
.L08029000:
movs r5, #0x9d
lsls r5, r5, #1
b .L08029034
.L08029006:
movs r5, #0x42
b .L08029034
.L0802900A:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L08029034
.L0802901C:
movs r5, #0xab
lsls r5, r5, #1
b .L08029034
.L08029022:
ldr r0, [r4]
b .L0802906C
.L08029026:
adds r0, r6, #0
adds r0, #0x3d
ldrb r0, [r0]
movs r5, #0xf6
cmp r0, #0
beq .L08029034
movs r5, #0xf2
.L08029034:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
ldr r0, [r6]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L08029068
.L08029056:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L08029022
adds r4, #4
cmp r4, r5
bne .L08029056
.L08029068:
subs r0, r5, #4
ldr r0, [r0]
.L0802906C:
movs r1, #0x6c
bl func_08008B74
add sp, #8
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.align 2, 0
.syntax divided

    .align 2, 0
