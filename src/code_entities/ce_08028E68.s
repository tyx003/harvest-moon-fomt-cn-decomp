    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_08028E68 ----
.syntax unified
.align 2, 0
.globl func_08028E68
.thumb_func
func_08028E68:
push {r4, r5, r6, r7, lr}
sub sp, #8
adds r6, r0, #0
adds r7, r1, #0
lsls r2, r2, #0x18
lsrs r5, r2, #0x18
adds r0, #0xa4
movs r4, #1
strb r4, [r0]
ldr r0, [r6, #0x34]
ldr r1, .L080290FC @ =0x00001C2C
adds r0, r0, r1
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08029100
movs r0, #0
b .L08029550
.align 2, 0
.L080290FC: .4byte 0x00001C2C
.L08029100:
adds r0, r6, #0
adds r0, #0xc0
strb r4, [r0]
adds r0, r6, #0
adds r1, r7, #0
adds r2, r5, #0
bl func_08025EE4
movs r5, #0xc9
lsls r5, r5, #1
adds r1, r6, #0
adds r1, #0x7c
ldr r0, .L08029134 @ =0x0000FFFF
strh r0, [r1]
adds r0, r6, #0
adds r0, #0x3c
ldrb r0, [r0]
adds r7, r1, #0
cmp r0, #0x39
bls .L0802912A
b .L08029544
.L0802912A:
lsls r0, r0, #2
ldr r1, .L08029138 @ =.L0802913C
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L08029134: .4byte 0x0000FFFF
.L08029138: .4byte .L0802913C
.L0802913C: @ jump table
.4byte .L08029224 @ case 0
.4byte .L080292FE @ case 1
.4byte .L08029298 @ case 2
.4byte .L080292FE @ case 3
.4byte .L080292E8 @ case 4
.4byte .L080292FE @ case 5
.4byte .L0802941A @ case 6
.4byte .L08029426 @ case 7
.4byte .L08029536 @ case 8
.4byte .L08029336 @ case 9
.4byte .L0802951A @ case 10
.4byte .L0802931C @ case 11
.4byte .L0802931C @ case 12
.4byte .L08029316 @ case 13
.4byte .L0802931C @ case 14
.4byte .L08029322 @ case 15
.4byte .L08029326 @ case 16
.4byte .L08029508 @ case 17
.4byte .L08029514 @ case 18
.4byte .L0802932A @ case 19
.4byte .L08029330 @ case 20
.4byte .L0802951A @ case 21
.4byte .L0802940E @ case 22
.4byte .L08029414 @ case 23
.4byte .L08029420 @ case 24
.4byte .L08029384 @ case 25
.4byte .L08029384 @ case 26
.4byte .L08029356 @ case 27
.4byte .L08029374 @ case 28
.4byte .L08029374 @ case 29
.4byte .L080293B4 @ case 30
.4byte .L080293CE @ case 31
.4byte .L080293EA @ case 32
.4byte .L08029508 @ case 33
.4byte .L08029470 @ case 34
.4byte .L0802948C @ case 35
.4byte .L080294A4 @ case 36
.4byte .L080294AA @ case 37
.4byte .L080294B0 @ case 38
.4byte .L080294B4 @ case 39
.4byte .L080294B8 @ case 40
.4byte .L080294BE @ case 41
.4byte .L080294C4 @ case 42
.4byte .L080294C4 @ case 43
.4byte .L080294CA @ case 44
.4byte .L080294E0 @ case 45
.4byte .L08029504 @ case 46
.4byte .L0802951A @ case 47
.4byte .L0802950E @ case 48
.4byte .L08029508 @ case 49
.4byte .L0802950E @ case 50
.4byte .L08029514 @ case 51
.4byte .L0802951A @ case 52
.4byte .L0802951E @ case 53
.4byte .L08029508 @ case 54
.4byte .L08029508 @ case 55
.4byte .L0802950E @ case 56
.4byte .L0802950E @ case 57
.L08029224:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08029256
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L0802923E
b .L08029530
.L0802923E:
cmp r0, #1
bgt .L0802924A
cmp r0, #0
bne .L08029248
b .L0802950E
.L08029248:
b .L08029544
.L0802924A:
cmp r0, #2
beq .L08029250
b .L08029544
.L08029250:
movs r5, #0xa7
lsls r5, r5, #1
b .L08029544
.L08029256:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L08029272
cmp r0, #1
bgt .L0802926C
cmp r0, #0
bne .L0802926A
b .L08029384
.L0802926A:
b .L08029544
.L0802926C:
cmp r0, #2
beq .L08029284
b .L08029544
.L08029272:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08029294
adds r1, #0x94
b .L08029294
.L08029284:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L08029294
adds r1, #0x2c
.L08029294:
adds r5, r1, #0
b .L08029544
.L08029298:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L080292A8
b .L0802950E
.L080292A8:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L08029384
cmp r3, #0
blt .L08029384
ldr r2, .L080292E4 @ =gUnk_080F0FCC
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
b .L08029406
.align 2, 0
.L080292E4: .4byte gUnk_080F0FCC
.L080292E8:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L080292FC
b .L08029544
.L080292FC:
b .L0802950E
.L080292FE:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08029312
b .L08029544
.L08029312:
subs r5, #0x40
b .L08029544
.L08029316:
movs r5, #0x9b
lsls r5, r5, #1
b .L08029544
.L0802931C:
movs r5, #0xcf
lsls r5, r5, #1
b .L08029544
.L08029322:
movs r5, #0x4e
b .L08029544
.L08029326:
movs r5, #0x46
b .L08029544
.L0802932A:
movs r5, #0x9f
lsls r5, r5, #1
b .L08029544
.L08029330:
movs r5, #0xa1
lsls r5, r5, #1
b .L08029544
.L08029336:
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
b .L08029404
.L08029356:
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
b .L08029404
.L08029374:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L0802938A
.L08029384:
movs r5, #0xc9
lsls r5, r5, #1
b .L08029544
.L0802938A:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L0802939A
adds r5, #4
.L0802939A:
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
b .L08029404
.L080293B4:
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
b .L08029404
.L080293CE:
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
b .L08029404
.L080293EA:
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
.L08029404:
strb r1, [r0]
.L08029406:
bl GetIconId__C4Tool
strh r0, [r7]
b .L08029544
.L0802940E:
movs r5, #0xfd
lsls r5, r5, #1
b .L08029544
.L08029414:
movs r5, #0xcb
lsls r5, r5, #1
b .L08029544
.L0802941A:
movs r5, #0x89
lsls r5, r5, #1
b .L08029544
.L08029420:
movs r5, #0x8b
lsls r5, r5, #1
b .L08029544
.L08029426:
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
beq .L08029458
cmp r0, #1
bgt .L08029448
cmp r0, #0
beq .L0802944E
b .L08029544
.L08029448:
cmp r0, #2
beq .L08029464
b .L08029544
.L0802944E:
movs r5, #0xea
ldr r1, .L08029454 @ =0x0000077A
b .L080294F2
.align 2, 0
.L08029454: .4byte 0x0000077A
.L08029458:
movs r5, #0xee
ldr r1, .L08029460 @ =0x0000077E
b .L080294F2
.align 2, 0
.L08029460: .4byte 0x0000077E
.L08029464:
movs r5, #0xe6
ldr r1, .L0802946C @ =0x00000782
b .L080294F2
.align 2, 0
.L0802946C: .4byte 0x00000782
.L08029470:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08029488 @ =0x0000077A
b .L080294F2
.align 2, 0
.L08029488: .4byte 0x0000077A
.L0802948C:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L080294A0 @ =0x0000077A
b .L080294F2
.align 2, 0
.L080294A0: .4byte 0x0000077A
.L080294A4:
movs r5, #0x83
lsls r5, r5, #1
b .L08029544
.L080294AA:
movs r5, #0x81
lsls r5, r5, #1
b .L08029544
.L080294B0:
movs r5, #0xfe
b .L08029544
.L080294B4:
movs r5, #0xfa
b .L08029544
.L080294B8:
movs r5, #0x91
lsls r5, r5, #1
b .L08029544
.L080294BE:
movs r5, #0x8f
lsls r5, r5, #1
b .L08029544
.L080294C4:
movs r5, #0x8d
lsls r5, r5, #1
b .L08029544
.L080294CA:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L08029544
subs r5, #0x40
b .L08029544
.L080294E0:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08029500 @ =0x00000792
.L080294F2:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L08029544
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L08029544
.align 2, 0
.L08029500: .4byte 0x00000792
.L08029504:
movs r5, #0x3e
b .L08029544
.L08029508:
movs r5, #0xa3
lsls r5, r5, #1
b .L08029544
.L0802950E:
movs r5, #0xa9
lsls r5, r5, #1
b .L08029544
.L08029514:
movs r5, #0x9d
lsls r5, r5, #1
b .L08029544
.L0802951A:
movs r5, #0x42
b .L08029544
.L0802951E:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L08029544
.L08029530:
movs r5, #0xab
lsls r5, r5, #1
b .L08029544
.L08029536:
adds r0, r6, #0
adds r0, #0x3d
ldrb r0, [r0]
movs r5, #0xf6
cmp r0, #0
beq .L08029544
movs r5, #0xf2
.L08029544:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
movs r0, #1
.L08029550:
add sp, #8
pop {r4, r5, r6, r7}
pop {r1}
bx r1
.syntax divided

    @ ---- func_080292EC ----
.syntax unified
.align 2, 0
.globl func_080292EC
.thumb_func
func_080292EC:
push {r4, r5, r6, r7, lr}
sub sp, #8
adds r6, r0, #0
adds r0, #0xa4
movs r4, #1
strb r4, [r0]
ldr r0, [r6, #0x34]
ldr r1, .L08029578 @ =0x00001C2C
adds r0, r0, r1
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802957C
movs r0, #0
b .L080299C8
.align 2, 0
.L08029578: .4byte 0x00001C2C
.L0802957C:
adds r0, r6, #0
adds r0, #0xc0
strb r4, [r0]
adds r0, r6, #0
bl func_08025D58
movs r5, #0xc9
lsls r5, r5, #1
adds r1, r6, #0
adds r1, #0x7c
ldr r0, .L080295AC @ =0x0000FFFF
strh r0, [r1]
adds r0, r6, #0
adds r0, #0x3c
ldrb r0, [r0]
adds r7, r1, #0
cmp r0, #0x39
bls .L080295A2
b .L080299BC
.L080295A2:
lsls r0, r0, #2
ldr r1, .L080295B0 @ =.L080295B4
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L080295AC: .4byte 0x0000FFFF
.L080295B0: .4byte .L080295B4
.L080295B4: @ jump table
.4byte .L0802969C @ case 0
.4byte .L08029776 @ case 1
.4byte .L08029710 @ case 2
.4byte .L08029776 @ case 3
.4byte .L08029760 @ case 4
.4byte .L08029776 @ case 5
.4byte .L08029892 @ case 6
.4byte .L0802989E @ case 7
.4byte .L080299AE @ case 8
.4byte .L080297AE @ case 9
.4byte .L08029992 @ case 10
.4byte .L08029794 @ case 11
.4byte .L08029794 @ case 12
.4byte .L0802978E @ case 13
.4byte .L08029794 @ case 14
.4byte .L0802979A @ case 15
.4byte .L0802979E @ case 16
.4byte .L08029980 @ case 17
.4byte .L0802998C @ case 18
.4byte .L080297A2 @ case 19
.4byte .L080297A8 @ case 20
.4byte .L08029992 @ case 21
.4byte .L08029886 @ case 22
.4byte .L0802988C @ case 23
.4byte .L08029898 @ case 24
.4byte .L080297FC @ case 25
.4byte .L080297FC @ case 26
.4byte .L080297CE @ case 27
.4byte .L080297EC @ case 28
.4byte .L080297EC @ case 29
.4byte .L0802982C @ case 30
.4byte .L08029846 @ case 31
.4byte .L08029862 @ case 32
.4byte .L08029980 @ case 33
.4byte .L080298E8 @ case 34
.4byte .L08029904 @ case 35
.4byte .L0802991C @ case 36
.4byte .L08029922 @ case 37
.4byte .L08029928 @ case 38
.4byte .L0802992C @ case 39
.4byte .L08029930 @ case 40
.4byte .L08029936 @ case 41
.4byte .L0802993C @ case 42
.4byte .L0802993C @ case 43
.4byte .L08029942 @ case 44
.4byte .L08029958 @ case 45
.4byte .L0802997C @ case 46
.4byte .L08029992 @ case 47
.4byte .L08029986 @ case 48
.4byte .L08029980 @ case 49
.4byte .L08029986 @ case 50
.4byte .L0802998C @ case 51
.4byte .L08029992 @ case 52
.4byte .L08029996 @ case 53
.4byte .L08029980 @ case 54
.4byte .L08029980 @ case 55
.4byte .L08029986 @ case 56
.4byte .L08029986 @ case 57
.L0802969C:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L080296CE
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
bne .L080296B6
b .L080299A8
.L080296B6:
cmp r0, #1
bgt .L080296C2
cmp r0, #0
bne .L080296C0
b .L08029986
.L080296C0:
b .L080299BC
.L080296C2:
cmp r0, #2
beq .L080296C8
b .L080299BC
.L080296C8:
movs r5, #0xa7
lsls r5, r5, #1
b .L080299BC
.L080296CE:
adds r0, r6, #0
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #1
beq .L080296EA
cmp r0, #1
bgt .L080296E4
cmp r0, #0
bne .L080296E2
b .L080297FC
.L080296E2:
b .L080299BC
.L080296E4:
cmp r0, #2
beq .L080296FC
b .L080299BC
.L080296EA:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L0802970C
adds r1, #0x94
b .L0802970C
.L080296FC:
adds r0, r6, #0
adds r0, #0xb3
ldrb r0, [r0]
movs r1, #0x99
lsls r1, r1, #1
cmp r0, #0
bne .L0802970C
adds r1, #0x2c
.L0802970C:
adds r5, r1, #0
b .L080299BC
.L08029710:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L08029720
b .L08029986
.L08029720:
adds r0, r6, #0
adds r0, #0x3f
ldrb r3, [r0]
cmp r3, #5
bgt .L080297FC
cmp r3, #0
blt .L080297FC
ldr r2, .L0802975C @ =gUnk_080F0FCC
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
b .L0802987E
.align 2, 0
.L0802975C: .4byte gUnk_080F0FCC
.L08029760:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L08029774
b .L080299BC
.L08029774:
b .L08029986
.L08029776:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xc9
lsls r5, r5, #1
cmp r0, #0
beq .L0802978A
b .L080299BC
.L0802978A:
subs r5, #0x40
b .L080299BC
.L0802978E:
movs r5, #0x9b
lsls r5, r5, #1
b .L080299BC
.L08029794:
movs r5, #0xcf
lsls r5, r5, #1
b .L080299BC
.L0802979A:
movs r5, #0x4e
b .L080299BC
.L0802979E:
movs r5, #0x46
b .L080299BC
.L080297A2:
movs r5, #0x9f
lsls r5, r5, #1
b .L080299BC
.L080297A8:
movs r5, #0xa1
lsls r5, r5, #1
b .L080299BC
.L080297AE:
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
b .L0802987C
.L080297CE:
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
b .L0802987C
.L080297EC:
adds r2, r6, #0
adds r2, #0x4e
adds r1, r6, #0
adds r1, #0x4f
ldrb r0, [r2]
ldrb r3, [r1]
cmp r0, r3
bne .L08029802
.L080297FC:
movs r5, #0xc9
lsls r5, r5, #1
b .L080299BC
.L08029802:
ldrb r0, [r1]
ldrb r1, [r2]
subs r0, r0, r1
movs r5, #0xc1
lsls r5, r5, #1
cmp r0, #1
bne .L08029812
adds r5, #4
.L08029812:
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
b .L0802987C
.L0802982C:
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
b .L0802987C
.L08029846:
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
b .L0802987C
.L08029862:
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
.L0802987C:
strb r1, [r0]
.L0802987E:
bl GetIconId__C4Tool
strh r0, [r7]
b .L080299BC
.L08029886:
movs r5, #0xfd
lsls r5, r5, #1
b .L080299BC
.L0802988C:
movs r5, #0xcb
lsls r5, r5, #1
b .L080299BC
.L08029892:
movs r5, #0x89
lsls r5, r5, #1
b .L080299BC
.L08029898:
movs r5, #0x8b
lsls r5, r5, #1
b .L080299BC
.L0802989E:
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
beq .L080298D0
cmp r0, #1
bgt .L080298C0
cmp r0, #0
beq .L080298C6
b .L080299BC
.L080298C0:
cmp r0, #2
beq .L080298DC
b .L080299BC
.L080298C6:
movs r5, #0xea
ldr r1, .L080298CC @ =0x0000077A
b .L0802996A
.align 2, 0
.L080298CC: .4byte 0x0000077A
.L080298D0:
movs r5, #0xee
ldr r1, .L080298D8 @ =0x0000077E
b .L0802996A
.align 2, 0
.L080298D8: .4byte 0x0000077E
.L080298DC:
movs r5, #0xe6
ldr r1, .L080298E4 @ =0x00000782
b .L0802996A
.align 2, 0
.L080298E4: .4byte 0x00000782
.L080298E8:
movs r5, #0xad
lsls r5, r5, #1
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08029900 @ =0x0000077A
b .L0802996A
.align 2, 0
.L08029900: .4byte 0x0000077A
.L08029904:
movs r5, #0x9a
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08029918 @ =0x0000077A
b .L0802996A
.align 2, 0
.L08029918: .4byte 0x0000077A
.L0802991C:
movs r5, #0x83
lsls r5, r5, #1
b .L080299BC
.L08029922:
movs r5, #0x81
lsls r5, r5, #1
b .L080299BC
.L08029928:
movs r5, #0xfe
b .L080299BC
.L0802992C:
movs r5, #0xfa
b .L080299BC
.L08029930:
movs r5, #0x91
lsls r5, r5, #1
b .L080299BC
.L08029936:
movs r5, #0x8f
lsls r5, r5, #1
b .L080299BC
.L0802993C:
movs r5, #0x8d
lsls r5, r5, #1
b .L080299BC
.L08029942:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xa5
lsls r5, r5, #1
cmp r0, #0
beq .L080299BC
subs r5, #0x40
b .L080299BC
.L08029958:
movs r5, #0xe2
ldr r0, [r6]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x2c
bl _call_via_r2
adds r2, r0, #0
ldr r1, .L08029978 @ =0x00000792
.L0802996A:
ldrh r0, [r2, #0x22]
cmp r0, r1
beq .L080299BC
adds r0, r2, #0
bl SetAnim__12AActorEntityUi
b .L080299BC
.align 2, 0
.L08029978: .4byte 0x00000792
.L0802997C:
movs r5, #0x3e
b .L080299BC
.L08029980:
movs r5, #0xa3
lsls r5, r5, #1
b .L080299BC
.L08029986:
movs r5, #0xa9
lsls r5, r5, #1
b .L080299BC
.L0802998C:
movs r5, #0x9d
lsls r5, r5, #1
b .L080299BC
.L08029992:
movs r5, #0x42
b .L080299BC
.L08029996:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
movs r5, #0xe3
lsls r5, r5, #1
cmp r0, #0
bne .L080299BC
.L080299A8:
movs r5, #0xab
lsls r5, r5, #1
b .L080299BC
.L080299AE:
adds r0, r6, #0
adds r0, #0x3d
ldrb r0, [r0]
movs r5, #0xf6
cmp r0, #0
beq .L080299BC
movs r5, #0xf2
.L080299BC:
lsls r1, r5, #0x10
lsrs r1, r1, #0x10
adds r0, r6, #0
bl SetAnim__12AActorEntityUi
movs r0, #1
.L080299C8:
add sp, #8
pop {r4, r5, r6, r7}
pop {r1}
bx r1
.syntax divided

    .align 2, 0
