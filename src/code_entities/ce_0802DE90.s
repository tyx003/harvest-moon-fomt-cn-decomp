    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_0802DE90 ----
.syntax unified
.align 2, 0
.globl func_0802DE90
.thumb_func
func_0802DE90:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x84
adds r7, r0, #0
movs r2, #0
str r2, [sp, #0x28]
cmp r1, #0
beq .L0802E118
ldrh r2, [r1]
ldrh r0, [r1, #4]
str r0, [sp, #0x28]
.L0802E118:
adds r0, r7, #0
adds r0, #0xc3
ldrb r4, [r0]
cmp r4, #0
beq .L0802E12E
adds r1, r7, #0
adds r1, #0x3c
movs r0, #0
strb r0, [r1]
bl .L0802EBE6
.L0802E12E:
movs r5, #1
adds r0, r5, #0
ands r0, r2
cmp r0, #0
beq .L0802E1BA
add r2, sp, #0x28
ldrb r1, [r2]
movs r3, #2
adds r0, r3, #0
ands r0, r1
cmp r0, #0
beq .L0802E170
ldr r0, [r7]
ldr r3, [r0]
movs r1, #0xa0
lsls r1, r1, #1
adds r3, r3, r1
add r1, sp, #0x20
ldr r2, .L0802E16C @ =0x000003CE
str r2, [sp, #0x20]
str r4, [r1, #4]
ldr r3, [r3]
movs r2, #0
bl _call_via_r3
adds r0, r7, #0
adds r0, #0x3c
strb r4, [r0]
bl .L0802EBE6
.align 2, 0
.L0802E16C: .4byte 0x000003CE
.L0802E170:
ldrb r1, [r2, #1]
adds r0, r3, #0
ands r0, r1
lsls r0, r0, #0x18
lsrs r2, r0, #0x18
cmp r2, #0
beq .L0802E1A4
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802E198
adds r0, r7, #0
movs r1, #1
bl func_08025564
bl .L0802EBE6
.L0802E198:
adds r0, r7, #0
movs r1, #0
bl func_080255CC
bl .L0802EBE6
.L0802E1A4:
adds r0, r5, #0
ands r0, r1
cmp r0, #0
bne .L0802E1B0
bl .L0802EBE6
.L0802E1B0:
adds r0, r7, #0
adds r0, #0x3c
strb r2, [r0]
bl .L0802EBE6
.L0802E1BA:
adds r5, r7, #0
adds r5, #0x3c
strb r0, [r5]
ldr r2, [r7]
mov sb, r2
mov r0, sp
adds r1, r7, #0
bl GetLocation__C7AEntity
mov r3, sp
str r3, [sp, #0x68]
adds r4, r7, #0
adds r4, #0x20
ldrb r2, [r4]
add r0, sp, #0x2c
adds r1, r7, #0
bl func_0802A92C
ldr r0, [sp, #0x2c]
ldr r1, [sp, #0x30]
str r0, [sp, #0x34]
str r1, [sp, #0x38]
add r2, sp, #0x34
mov r1, sb
ldr r0, [r1]
movs r3, #0x9a
lsls r3, r3, #1
adds r0, r0, r3
ldr r3, [r0]
mov r0, sb
mov r1, sp
bl _call_via_r3
adds r6, r0, #0
movs r0, #0
str r0, [sp, #0x6c]
movs r1, #0
str r1, [sp, #0x70]
adds r0, r6, #0
subs r0, #0x2b
str r5, [sp, #0x7c]
str r4, [sp, #0x78]
cmp r0, #0x39
bls .L0802E214
b .L0802E792
.L0802E214:
lsls r0, r0, #2
ldr r1, .L0802E220 @ =.L0802E224
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L0802E220: .4byte .L0802E224
.L0802E224: @ jump table
.4byte .L0802E516 @ case 0
.4byte .L0802E30C @ case 1
.4byte .L0802E792 @ case 2
.4byte .L0802E60C @ case 3
.4byte .L0802E60C @ case 4
.4byte .L0802E60C @ case 5
.4byte .L0802E60C @ case 6
.4byte .L0802E60C @ case 7
.4byte .L0802E60C @ case 8
.4byte .L0802E60C @ case 9
.4byte .L0802E60C @ case 10
.4byte .L0802E65A @ case 11
.4byte .L0802E65A @ case 12
.4byte .L0802E65A @ case 13
.4byte .L0802E65A @ case 14
.4byte .L0802E65A @ case 15
.4byte .L0802E65A @ case 16
.4byte .L0802E65A @ case 17
.4byte .L0802E65A @ case 18
.4byte .L0802E65A @ case 19
.4byte .L0802E65A @ case 20
.4byte .L0802E65A @ case 21
.4byte .L0802E65A @ case 22
.4byte .L0802E65A @ case 23
.4byte .L0802E65A @ case 24
.4byte .L0802E65A @ case 25
.4byte .L0802E65A @ case 26
.4byte .L0802E792 @ case 27
.4byte .L0802E792 @ case 28
.4byte .L0802E792 @ case 29
.4byte .L0802E792 @ case 30
.4byte .L0802E55C @ case 31
.4byte .L0802E740 @ case 32
.4byte .L0802E680 @ case 33
.4byte .L0802E680 @ case 34
.4byte .L0802E680 @ case 35
.4byte .L0802E680 @ case 36
.4byte .L0802E680 @ case 37
.4byte .L0802E680 @ case 38
.4byte .L0802E680 @ case 39
.4byte .L0802E680 @ case 40
.4byte .L0802E792 @ case 41
.4byte .L0802E792 @ case 42
.4byte .L0802E792 @ case 43
.4byte .L0802E792 @ case 44
.4byte .L0802E792 @ case 45
.4byte .L0802E792 @ case 46
.4byte .L0802E792 @ case 47
.4byte .L0802E792 @ case 48
.4byte .L0802E792 @ case 49
.4byte .L0802E792 @ case 50
.4byte .L0802E792 @ case 51
.4byte .L0802E792 @ case 52
.4byte .L0802E792 @ case 53
.4byte .L0802E792 @ case 54
.4byte .L0802E792 @ case 55
.4byte .L0802E792 @ case 56
.4byte .L0802E7BA @ case 57
.L0802E30C:
ldr r0, [r7, #0x34]
adds r0, #0x14
bl GetHorse__4Farm
bl GetGrowthStage__C5Horse
cmp r0, #1
beq .L0802E31E
b .L0802E510
.L0802E31E:
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802E32E
b .L0802E486
.L0802E32E:
ldrh r2, [r7, #4]
add r3, sp, #8
mov r8, r3
mov r5, sb
ldr r1, [r5]
mov r0, r8
ldr r3, [r1, #0x34]
mov r1, sb
bl _call_via_r3
movs r0, #0xa
ldrsh r5, [r7, r0]
movs r1, #0xe
ldrsh r4, [r7, r1]
add r1, sp, #0x3c
subs r0, r5, #7
strh r0, [r1]
adds r0, r4, #0
subs r0, #9
strh r0, [r1, #2]
adds r0, r5, #7
strh r0, [r1, #4]
adds r0, r4, #5
strh r0, [r1, #6]
ldr r0, [sp, #0x3c]
ldr r1, [sp, #0x40]
str r0, [sp, #0x44]
str r1, [sp, #0x48]
add r6, sp, #0x44
mov r0, r8
adds r1, r6, #0
bl func_080ABAA8
movs r2, #1
mov sl, r2
mov r3, sl
eors r0, r3
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802E3C0
add r0, sp, #0x4c
mov r1, r8
adds r2, r6, #0
bl func_080244B8
ldr r0, [sp, #0x4c]
str r0, [sp, #0x50]
add r1, sp, #0x50
movs r2, #0
ldrsh r0, [r1, r2]
adds r5, r5, r0
movs r3, #2
ldrsh r0, [r1, r3]
adds r4, r4, r0
add r1, sp, #0x54
subs r0, r5, #7
strh r0, [r1]
adds r0, r4, #0
subs r0, #9
strh r0, [r1, #2]
adds r0, r5, #7
strh r0, [r1, #4]
adds r0, r4, #5
strh r0, [r1, #6]
mov r0, r8
bl func_080ABAA8
mov r1, sl
eors r0, r1
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802E3C0
b .L0802E7BA
.L0802E3C0:
lsls r6, r5, #0x10
lsls r4, r4, #0x10
mov r8, r4
mov r2, sb
ldr r0, [r2]
ldr r2, [r0, #0x40]
mov r0, sb
movs r1, #0x2c
bl _call_via_r2
adds r4, r0, #0
bl func_08021C74
str r6, [r4, #8]
mov r3, r8
str r3, [r4, #0xc]
movs r5, #0
str r5, [r4, #0x18]
str r5, [r4, #0x1c]
ldr r1, [sp, #0x78]
ldrb r0, [r1]
cmp r0, #1
beq .L0802E402
cmp r0, #1
bgt .L0802E3F8
cmp r0, #0
beq .L0802E416
b .L0802E450
.L0802E3F8:
cmp r0, #2
beq .L0802E42A
cmp r0, #3
beq .L0802E43E
b .L0802E450
.L0802E402:
adds r0, r4, #0
adds r0, #0x20
ldrb r0, [r0]
cmp r0, #3
beq .L0802E450
adds r0, r4, #0
movs r1, #3
bl SetAnimFacing__12AActorEntityUi
b .L0802E450
.L0802E416:
adds r0, r4, #0
adds r0, #0x20
ldrb r0, [r0]
cmp r0, #2
beq .L0802E450
adds r0, r4, #0
movs r1, #2
bl SetAnimFacing__12AActorEntityUi
b .L0802E450
.L0802E42A:
adds r0, r4, #0
adds r0, #0x20
ldrb r0, [r0]
cmp r0, #1
beq .L0802E450
adds r0, r4, #0
movs r1, #1
bl SetAnimFacing__12AActorEntityUi
b .L0802E450
.L0802E43E:
adds r0, r4, #0
adds r0, #0x20
ldrb r0, [r0]
cmp r0, #0
beq .L0802E450
adds r0, r4, #0
movs r1, #0
bl SetAnimFacing__12AActorEntityUi
.L0802E450:
ldr r0, [r7, #8]
adds r5, r7, #0
adds r5, #0xb8
subs r0, r6, r0
movs r1, #0x18
bl __divsi3
str r0, [r5]
ldr r0, [r7, #0xc]
adds r4, r7, #0
adds r4, #0xbc
mov r2, r8
subs r0, r2, r0
movs r1, #0x18
bl __divsi3
str r0, [r4]
ldr r0, [r5]
str r0, [r7, #0x18]
ldr r0, [r4]
str r0, [r7, #0x1c]
movs r3, #1
str r3, [sp, #0x70]
movs r0, #0x22
ldr r5, [sp, #0x7c]
strb r0, [r5]
b .L0802E7BA
.L0802E486:
adds r0, r7, #0
bl func_08026058
add r4, sp, #0x5c
strb r0, [r4]
adds r0, r4, #0
bl GetPrice__C7Product
cmp r0, #0
bne .L0802E49C
b .L0802E7BA
.L0802E49C:
ldr r5, [r7]
ldr r0, [r5]
movs r1, #0xae
lsls r1, r1, #1
adds r0, r0, r1
ldr r2, [r0]
adds r0, r5, #0
adds r1, r4, #0
bl _call_via_r2
movs r0, #0xe
ldr r2, [sp, #0x7c]
strb r0, [r2]
movs r3, #1
str r3, [sp, #0x70]
ldr r0, [r5]
ldr r2, [r0, #0x40]
adds r0, r5, #0
movs r1, #0x2c
bl _call_via_r2
adds r4, r0, #0
cmp r4, #0
beq .L0802E4E4
ldr r0, [r4, #0x14]
adds r0, #0x88
ldr r2, [r0]
adds r0, r4, #0
movs r1, #0x3c
bl _call_via_r2
adds r0, r4, #0
movs r1, #5
movs r2, #0
bl func_08032118
.L0802E4E4:
ldr r0, [r5]
movs r1, #0xa6
lsls r1, r1, #1
adds r0, r0, r1
ldr r1, [r0]
adds r0, r5, #0
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802E5F6
.L0802E4FC:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802E57E
adds r4, #4
cmp r4, r5
bne .L0802E4FC
b .L0802E5F6
.L0802E510:
movs r2, #9
str r2, [sp, #0x6c]
b .L0802E7BA
.L0802E516:
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802E526
b .L0802E7BA
.L0802E526:
ldr r4, [r7]
ldr r0, [r4]
ldr r2, [r0, #0x40]
adds r0, r4, #0
adds r1, r6, #0
bl _call_via_r2
adds r1, r0, #0
cmp r1, #0
beq .L0802E548
ldr r0, [r1, #0x14]
adds r0, #0x88
ldr r2, [r0]
adds r0, r1, #0
movs r1, #0x3c
bl _call_via_r2
.L0802E548:
ldr r0, [r4]
ldr r2, [r0, #0x3c]
adds r0, r4, #0
adds r1, r6, #0
bl _call_via_r2
adds r0, r7, #0
bl func_08025BCC
b .L0802EBE6
.L0802E55C:
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802E582
ldr r0, [r7]
ldr r1, [r0]
ldr r2, [r1, #0x3c]
adds r1, r6, #0
bl _call_via_r2
adds r0, r7, #0
bl func_08025D58
b .L0802EBE6
.L0802E57E:
ldr r0, [r4]
b .L0802E5FA
.L0802E582:
adds r0, r7, #0
bl func_08026058
mov r4, sp
adds r4, #0x5d
strb r0, [r4]
adds r0, r4, #0
bl GetPrice__C7Product
cmp r0, #0
bne .L0802E59A
b .L0802E7BA
.L0802E59A:
ldr r0, [r7]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x4a
bl _call_via_r2
adds r5, r0, #0
ldr r0, [r5, #0x18]
bl func_0800FFB0
movs r1, #0
cmp r0, #0x1e
bne .L0802E5B6
movs r1, #1
.L0802E5B6:
cmp r1, #0
bne .L0802E602
adds r0, r5, #0
adds r1, r4, #0
bl func_08037C48
movs r0, #0xe
ldr r3, [sp, #0x7c]
strb r0, [r3]
movs r5, #1
str r5, [sp, #0x70]
ldr r0, [r7]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802E5F6
.L0802E5E4:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802E57E
adds r4, #4
cmp r4, r5
bne .L0802E5E4
.L0802E5F6:
subs r0, r5, #4
ldr r0, [r0]
.L0802E5FA:
movs r1, #0x6e
bl func_08008B74
b .L0802E7BA
.L0802E602:
ldr r3, .L0802E608 @ =0x000003CD
str r3, [sp, #0x6c]
b .L0802E7BA
.align 2, 0
.L0802E608: .4byte 0x000003CD
.L0802E60C:
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802E61C
b .L0802E7BA
.L0802E61C:
ldr r4, [r7]
ldr r0, [r4]
ldr r2, [r0, #0x40]
adds r0, r4, #0
adds r1, r6, #0
bl _call_via_r2
adds r1, r0, #0
cmp r1, #0
beq .L0802E63E
ldr r0, [r1, #0x14]
adds r0, #0x88
ldr r2, [r0]
adds r0, r1, #0
movs r1, #0x3c
bl _call_via_r2
.L0802E63E:
ldr r0, [r4]
ldr r2, [r0, #0x3c]
adds r0, r4, #0
adds r1, r6, #0
bl _call_via_r2
adds r1, r6, #0
subs r1, #0x2e
lsls r1, r1, #0x18
lsrs r1, r1, #0x18
adds r0, r7, #0
bl func_08025C90
b .L0802EBE6
.L0802E65A:
adds r1, r6, #0
subs r1, #0x36
adds r0, r7, #0
adds r0, #0xb1
strb r1, [r0]
ldr r0, [r7, #0x34]
movs r5, #0xbe
lsls r5, r5, #3
adds r0, r0, r5
bl GetCow__4BarnUi
movs r1, #0xd
str r1, [sp, #0x6c]
cmp r0, #0
bne .L0802E67A
b .L0802E7BA
.L0802E67A:
movs r2, #8
str r2, [sp, #0x6c]
b .L0802E7BA
.L0802E680:
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802E690
b .L0802E7BA
.L0802E690:
adds r4, r6, #0
subs r4, #0x4c
ldr r0, [r7, #0x34]
movs r3, #0x82
lsls r3, r3, #3
adds r0, r0, r3
adds r1, r4, #0
bl GetEgg__C4CoopUi
cmp r0, #0
bne .L0802E6A8
b .L0802E7BA
.L0802E6A8:
ldrb r0, [r0, #6]
lsls r0, r0, #0x1d
lsrs r0, r0, #0x1d
movs r5, #0xf
mov r8, r5
cmp r0, #5
bhi .L0802E6FC
lsls r0, r0, #2
ldr r1, .L0802E6C0 @ =.L0802E6C4
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L0802E6C0: .4byte .L0802E6C4
.L0802E6C4: @ jump table
.4byte .L0802E6DC @ case 0
.4byte .L0802E6E0 @ case 1
.4byte .L0802E6E6 @ case 2
.4byte .L0802E6EC @ case 3
.4byte .L0802E6F2 @ case 4
.4byte .L0802E6F8 @ case 5
.L0802E6DC:
movs r0, #0xf
b .L0802E6FA
.L0802E6E0:
movs r1, #0x10
mov r8, r1
b .L0802E6FC
.L0802E6E6:
movs r2, #0x11
mov r8, r2
b .L0802E6FC
.L0802E6EC:
movs r3, #0x12
mov r8, r3
b .L0802E6FC
.L0802E6F2:
movs r5, #0x13
mov r8, r5
b .L0802E6FC
.L0802E6F8:
movs r0, #0x14
.L0802E6FA:
mov r8, r0
.L0802E6FC:
ldr r0, [r7]
ldr r1, [r0]
ldr r2, [r1, #0x3c]
adds r1, r6, #0
bl _call_via_r2
ldr r0, [r7, #0x34]
movs r1, #0x82
lsls r1, r1, #3
adds r0, r0, r1
adds r1, r4, #0
bl method_0800C9B8__4CoopUi
add r5, sp, #8
add r4, sp, #0xc
adds r0, r4, #0
mov r1, r8
bl __4FoodUi
ldrb r1, [r4]
mov r0, sp
adds r0, #0xd
ldrb r0, [r0]
lsls r0, r0, #8
orrs r0, r1
mov r1, sp
adds r1, #0xe
ldrb r1, [r1]
lsls r1, r1, #0x10
orrs r1, r0
adds r0, r5, #0
bl __12RucksackItemG4Food
b .L0802E786
.L0802E740:
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802E7BA
ldr r0, [r7]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x4b
bl _call_via_r2
bl func_08037E9C
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802E7BA
ldr r0, [r7]
ldr r1, [r0]
ldr r2, [r1, #0x3c]
adds r1, r6, #0
bl _call_via_r2
add r5, sp, #8
mov r4, sp
adds r4, #0x5e
adds r0, r4, #0
movs r1, #0x35
bl __7ArticleUi
ldrb r1, [r4]
adds r0, r5, #0
bl __12RucksackItemG7Article
.L0802E786:
adds r0, r7, #0
adds r1, r5, #0
movs r2, #0
bl func_08025EE4
b .L0802EBE6
.L0802E792:
ldr r0, [r7]
ldr r1, [r0]
movs r2, #0x96
lsls r2, r2, #1
adds r1, r1, r2
ldr r2, [r1]
adds r1, r6, #0
bl _call_via_r2
adds r2, r0, #0
cmp r2, #0
beq .L0802E7BA
ldr r0, [r2, #0x14]
ldr r1, [r0, #0x34]
adds r0, r2, #0
bl _call_via_r1
lsls r0, r0, #0x10
lsrs r0, r0, #0x10
str r0, [sp, #0x6c]
.L0802E7BA:
ldr r3, [sp, #0x70]
cmp r3, #0
beq .L0802E7C2
b .L0802EBE6
.L0802E7C2:
ldr r5, [sp, #0x6c]
cmp r5, #0
beq .L0802E7CA
b .L0802E906
.L0802E7CA:
add r4, sp, #8
adds r0, r4, #0
ldr r1, [sp, #0x68]
movs r2, #6
bl memcpy
ldr r1, [sp, #0x78]
ldrb r0, [r1]
adds r1, r0, #0
cmp r0, #1
beq .L0802E7F4
cmp r0, #1
bgt .L0802E7EA
cmp r0, #0
beq .L0802E83C
b .L0802E89A
.L0802E7EA:
cmp r1, #2
beq .L0802E87C
cmp r1, #3
beq .L0802E886
b .L0802E89A
.L0802E7F4:
mov r2, sp
ldrb r3, [r2, #0xb]
lsrs r0, r3, #2
ldrh r1, [r2, #0xc]
ldr r4, .L0802E830 @ =0x000003FF
ands r1, r4
lsls r1, r1, #6
orrs r1, r0
lsls r1, r1, #0x10
ldr r5, .L0802E834 @ =0xFFF00000
adds r1, r1, r5
lsrs r2, r1, #0x10
movs r0, #0x3f
ands r2, r0
lsls r2, r2, #2
movs r0, #3
ands r0, r3
orrs r0, r2
mov r2, sp
strb r0, [r2, #0xb]
lsrs r1, r1, #0x16
ands r1, r4
ldrh r2, [r2, #0xc]
ldr r0, .L0802E838 @ =0xFFFFFC00
ands r0, r2
orrs r0, r1
mov r3, sp
strh r0, [r3, #0xc]
b .L0802E89A
.align 2, 0
.L0802E830: .4byte 0x000003FF
.L0802E834: .4byte 0xFFF00000
.L0802E838: .4byte 0xFFFFFC00
.L0802E83C:
mov r5, sp
ldrb r3, [r5, #0xb]
lsrs r0, r3, #2
ldrh r1, [r5, #0xc]
ldr r4, .L0802E874 @ =0x000003FF
ands r1, r4
lsls r1, r1, #6
orrs r1, r0
lsls r1, r1, #0x10
movs r0, #0x80
lsls r0, r0, #0xd
adds r1, r1, r0
lsrs r2, r1, #0x10
movs r0, #0x3f
ands r2, r0
lsls r2, r2, #2
movs r0, #3
ands r0, r3
orrs r0, r2
strb r0, [r5, #0xb]
lsrs r1, r1, #0x16
ands r1, r4
ldrh r2, [r5, #0xc]
ldr r0, .L0802E878 @ =0xFFFFFC00
ands r0, r2
orrs r0, r1
strh r0, [r5, #0xc]
b .L0802E89A
.align 2, 0
.L0802E874: .4byte 0x000003FF
.L0802E878: .4byte 0xFFFFFC00
.L0802E87C:
ldr r0, [sp, #8]
lsls r1, r0, #6
asrs r1, r1, #0x10
subs r1, #0x10
b .L0802E88E
.L0802E886:
ldr r0, [sp, #8]
lsls r1, r0, #6
asrs r1, r1, #0x10
adds r1, #0x10
.L0802E88E:
lsls r1, r1, #0x10
lsrs r1, r1, #6
ldr r2, .L0802E8EC @ =0xFC0003FF
ands r2, r0
orrs r2, r1
str r2, [sp, #8]
.L0802E89A:
ldrh r2, [r7, #4]
ldr r1, [r7]
add r4, sp, #0x14
ldr r3, [r1]
adds r0, r4, #0
ldr r3, [r3, #0x34]
bl _call_via_r3
ldr r0, [sp, #8]
lsls r0, r0, #6
asrs r5, r0, #0x13
mov r1, sp
ldrb r2, [r1, #0xb]
lsrs r2, r2, #2
ldrh r0, [r1, #0xc]
ldr r1, .L0802E8F0 @ =0x000003FF
ands r0, r1
lsls r0, r0, #6
orrs r0, r2
lsls r0, r0, #0x10
asrs r3, r0, #0x13
ldr r2, [sp, #0x14]
ldrh r0, [r4, #8]
cmp r2, #0
beq .L0802E8F4
cmp r5, r0
bhi .L0802E8F4
ldrh r1, [r4, #0xa]
cmp r3, r1
bhi .L0802E8F4
ldr r1, [r4, #4]
muls r0, r3, r0
adds r0, r0, r5
cmp r1, #0
beq .L0802E8E4
adds r0, r1, r0
ldrb r0, [r0]
.L0802E8E4:
lsls r0, r0, #2
adds r0, r2, r0
b .L0802E8F6
.align 2, 0
.L0802E8EC: .4byte 0xFC0003FF
.L0802E8F0: .4byte 0x000003FF
.L0802E8F4:
movs r0, #0
.L0802E8F6:
cmp r0, #0
beq .L0802E900
ldr r0, [r0]
lsrs r0, r0, #0x11
str r0, [sp, #0x6c]
.L0802E900:
ldr r2, [sp, #0x6c]
cmp r2, #0
beq .L0802E928
.L0802E906:
ldr r0, [r7]
ldr r2, [r0]
movs r3, #0xa0
lsls r3, r3, #1
adds r2, r2, r3
add r1, sp, #0x60
movs r4, #0
ldr r5, [sp, #0x6c]
str r5, [sp, #0x60]
str r4, [r1, #4]
ldr r3, [r2]
movs r2, #0
bl _call_via_r3
ldr r0, [sp, #0x7c]
strb r4, [r0]
b .L0802EBE6
.L0802E928:
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
lsrs r5, r0, #0x18
cmp r5, #0
beq .L0802E93A
b .L0802EB14
.L0802E93A:
adds r0, r7, #0
bl func_0802A574
cmp r0, #1
beq .L0802E9E8
cmp r0, #1
bgt .L0802E94E
cmp r0, #0
beq .L0802E95C
b .L0802EBE6
.L0802E94E:
cmp r0, #2
bne .L0802E954
b .L0802EBE6
.L0802E954:
cmp r0, #3
bne .L0802E95A
b .L0802EA86
.L0802E95A:
b .L0802EBE6
.L0802E95C:
movs r0, #0xb
ldr r1, [sp, #0x7c]
strb r0, [r1]
adds r1, r7, #0
adds r1, #0x88
movs r0, #0xa8
lsls r0, r0, #0xd
str r5, [r1, #4]
str r5, [r1, #8]
str r0, [r1, #0x14]
ldr r2, [sp, #0x78]
ldrb r4, [r2]
cmp r4, #1
beq .L0802E9A4
cmp r4, #1
bgt .L0802E982
cmp r4, #0
beq .L0802E9AC
b .L0802E9B4
.L0802E982:
cmp r4, #2
beq .L0802E98C
cmp r4, #3
beq .L0802E998
b .L0802E9B4
.L0802E98C:
ldr r0, .L0802E994 @ =0xFFFE5556
str r0, [r1, #0xc]
str r5, [r1, #0x10]
b .L0802E9B2
.align 2, 0
.L0802E994: .4byte 0xFFFE5556
.L0802E998:
ldr r0, .L0802E9A0 @ =0x0001AAAA
str r0, [r1, #0xc]
str r5, [r1, #0x10]
b .L0802E9B2
.align 2, 0
.L0802E9A0: .4byte 0x0001AAAA
.L0802E9A4:
ldr r0, .L0802E9A8 @ =0xFFFE5556
b .L0802E9AE
.align 2, 0
.L0802E9A8: .4byte 0xFFFE5556
.L0802E9AC:
ldr r0, .L0802E9E4 @ =0x0001AAAA
.L0802E9AE:
str r5, [r1, #0xc]
str r0, [r1, #0x10]
.L0802E9B2:
str r5, [r1, #0x18]
.L0802E9B4:
ldr r0, [r7]
ldr r1, [r0]
movs r3, #0xa6
lsls r3, r3, #1
adds r1, r1, r3
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
bne .L0802E9CE
b .L0802EB02
.L0802E9CE:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802EA82
adds r4, #4
cmp r4, r5
bne .L0802E9CE
b .L0802EB02
.align 2, 0
.L0802E9E4: .4byte 0x0001AAAA
.L0802E9E8:
movs r0, #0xd
ldr r1, [sp, #0x7c]
strb r0, [r1]
ldr r2, [sp, #0x78]
ldrb r4, [r2]
cmp r4, #1
beq .L0802EA32
cmp r4, #1
bgt .L0802EA00
cmp r4, #0
beq .L0802EA44
b .L0802EA56
.L0802EA00:
cmp r4, #2
beq .L0802EA0A
cmp r4, #3
beq .L0802EA20
b .L0802EA56
.L0802EA0A:
adds r0, r7, #0
adds r0, #0x88
ldr r1, .L0802EA1C @ =0xFFF60000
movs r2, #0xc0
lsls r2, r2, #0xc
str r1, [r0, #4]
str r5, [r0, #8]
b .L0802EA54
.align 2, 0
.L0802EA1C: .4byte 0xFFF60000
.L0802EA20:
adds r0, r7, #0
adds r0, #0x88
movs r1, #0xa0
lsls r1, r1, #0xc
movs r2, #0xc0
lsls r2, r2, #0xc
str r1, [r0, #4]
str r5, [r0, #8]
b .L0802EA54
.L0802EA32:
adds r0, r7, #0
adds r0, #0x88
ldr r1, .L0802EA40 @ =0xFFF60000
movs r2, #0xc0
lsls r2, r2, #0xc
str r5, [r0, #4]
b .L0802EA52
.align 2, 0
.L0802EA40: .4byte 0xFFF60000
.L0802EA44:
adds r0, r7, #0
adds r0, #0x88
movs r1, #0xa0
lsls r1, r1, #0xc
movs r2, #0xc0
lsls r2, r2, #0xc
str r4, [r0, #4]
.L0802EA52:
str r1, [r0, #8]
.L0802EA54:
str r2, [r0, #0x14]
.L0802EA56:
ldr r0, [r7]
ldr r1, [r0]
movs r3, #0xa6
lsls r3, r3, #1
adds r1, r1, r3
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802EB02
.L0802EA6E:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802EA82
adds r4, #4
cmp r4, r5
bne .L0802EA6E
b .L0802EB02
.L0802EA82:
ldr r0, [r4]
b .L0802EB06
.L0802EA86:
movs r0, #0xc
ldr r5, [sp, #0x7c]
strb r0, [r5]
adds r0, r7, #0
bl func_0802A56C
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F370
ldr r4, [r7, #0x34]
ldr r0, .L0802EB10 @ =0x00001CCC
adds r4, r4, r0
add r0, sp, #8
adds r1, r7, #0
bl GetLocation__C7AEntity
adds r0, r4, #0
add r1, sp, #8
movs r2, #6
bl memcpy
ldr r0, [r7]
ldr r1, [r0]
ldr r2, [r1, #0x38]
movs r1, #0x4b
bl _call_via_r2
ldr r0, [r7]
ldr r1, [r0]
ldr r2, [r1, #0x40]
movs r1, #0x4b
bl _call_via_r2
cmp r0, #0
bne .L0802EAD0
b .L0802EBE6
.L0802EAD0:
ldr r2, [sp, #0x78]
ldrb r1, [r2]
bl func_08037E80
ldr r0, [r7]
ldr r1, [r0]
movs r3, #0xa6
lsls r3, r3, #1
adds r1, r1, r3
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802EB02
.L0802EAF0:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802EA82
adds r4, #4
cmp r4, r5
bne .L0802EAF0
.L0802EB02:
subs r0, r5, #4
ldr r0, [r0]
.L0802EB06:
movs r1, #0x6c
bl func_08008B74
b .L0802EBE6
.align 2, 0
.L0802EB10: .4byte 0x00001CCC
.L0802EB14:
movs r0, #0xa
ldrsh r5, [r7, r0]
movs r2, #0xe
ldrsh r1, [r7, r2]
mov sl, r1
ldr r3, [sp, #0x78]
ldrb r4, [r3]
cmp r4, #1
beq .L0802EB3A
cmp r4, #1
bgt .L0802EB30
cmp r4, #0
beq .L0802EB42
b .L0802EB4E
.L0802EB30:
cmp r4, #2
beq .L0802EB48
cmp r4, #3
beq .L0802EB4C
b .L0802EB4E
.L0802EB3A:
movs r0, #0x10
rsbs r0, r0, #0
add sl, r0
b .L0802EB4E
.L0802EB42:
movs r1, #0x10
add sl, r1
b .L0802EB4E
.L0802EB48:
subs r5, #0x10
b .L0802EB4E
.L0802EB4C:
adds r5, #0x10
.L0802EB4E:
add r0, sp, #8
bl __12RucksackItem
ldr r0, [r7]
ldr r2, [r0]
adds r2, #0xe0
str r2, [sp, #0x74]
ldrh r3, [r7, #4]
add r1, sp, #0xc
ldr r2, .L0802EBF8 @ =0x000003FF
mov sb, r2
mov r2, sb
ands r3, r2
ldrh r4, [r1]
ldr r6, .L0802EBFC @ =0xFFFFFC00
adds r2, r6, #0
ands r2, r4
orrs r2, r3
strh r2, [r1]
lsls r5, r5, #0x10
lsrs r3, r5, #0x10
movs r2, #0x3f
mov ip, r2
ands r3, r2
lsls r3, r3, #2
str r3, [sp, #0x80]
ldrb r3, [r1, #1]
mov r8, r3
movs r4, #3
adds r2, r4, #0
mov r3, r8
ands r2, r3
ldr r3, [sp, #0x80]
orrs r2, r3
strb r2, [r1, #1]
lsrs r5, r5, #0x16
mov r2, sb
ands r5, r2
ldrh r3, [r1, #2]
adds r2, r6, #0
ands r2, r3
orrs r2, r5
strh r2, [r1, #2]
mov r5, sl
lsls r3, r5, #0x10
lsrs r2, r3, #0x10
mov r5, ip
ands r2, r5
lsls r2, r2, #2
ldrb r5, [r1, #3]
ands r4, r5
orrs r4, r2
strb r4, [r1, #3]
lsrs r3, r3, #0x16
mov r2, sb
ands r3, r2
ldrh r2, [r1, #4]
ands r6, r2
orrs r6, r3
strh r6, [r1, #4]
ldr r5, [sp, #0x74]
ldr r3, [r5]
add r2, sp, #8
bl _call_via_r3
add r0, sp, #8
bl IsEmpty__C12RucksackItem
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802EBE6
adds r0, r7, #0
add r1, sp, #8
movs r2, #0
bl func_08025EE4
.L0802EBE6:
add sp, #0x84
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.align 2, 0
.L0802EBF8: .4byte 0x000003FF
.L0802EBFC: .4byte 0xFFFFFC00
.syntax divided

    @ ---- func_0802E994 ----
.syntax unified
.align 2, 0
.globl func_0802E994
.thumb_func
func_0802E994:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x14
adds r7, r0, #0
mov sb, r1
adds r0, #0xc0
movs r2, #0
strb r2, [r0]
subs r0, #0x46
strb r2, [r0]
adds r3, r7, #0
adds r3, #0xc3
ldrb r1, [r3]
adds r4, r1, #0
cmp r4, #0
beq .L0802EC40
subs r0, #0x3e
strb r1, [r0]
adds r1, r7, #0
adds r1, #0xa6
movs r0, #0
strh r2, [r1]
strb r0, [r3]
ldr r0, [r7, #0x14]
ldr r1, [r0, #0x6c]
adds r0, r7, #0
bl _call_via_r1
b .L0802F0DC
.L0802EC40:
adds r0, r7, #0
bl func_0802AC38
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802EC5A
adds r0, r7, #0
adds r0, #0x3c
movs r1, #0x35
strb r1, [r0]
adds r0, #0x6a
strh r4, [r0]
b .L0802F0DC
.L0802EC5A:
ldr r0, [r7, #0x38]
adds r4, r0, #0
adds r4, #0x54
adds r0, r4, #0
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802EC6E
b .L0802EDA2
.L0802EC6E:
adds r0, r4, #0
bl func_0800F1E4
cmp r0, #5
beq .L0802EC7A
b .L0802EDA2
.L0802EC7A:
adds r0, r4, #0
bl func_0800F340
adds r1, r0, #0
ldr r0, .L0802ECA0 @ =0x00000155
cmp r1, r0
beq .L0802ED78
cmp r1, r0
bgt .L0802ECB8
cmp r1, #0x6b
beq .L0802ED78
cmp r1, #0x6b
bgt .L0802ECA4
cmp r1, #0xb
beq .L0802ED78
cmp r1, #0x62
beq .L0802ED78
b .L0802EDA2
.align 2, 0
.L0802ECA0: .4byte 0x00000155
.L0802ECA4:
cmp r1, #0xf7
beq .L0802ED78
cmp r1, #0xf7
bgt .L0802ECB2
cmp r1, #0xd6
beq .L0802ED82
b .L0802EDA2
.L0802ECB2:
movs r0, #0x91
lsls r0, r0, #1
b .L0802ECF2
.L0802ECB8:
movs r0, #0xc6
lsls r0, r0, #1
cmp r1, r0
beq .L0802ED78
cmp r1, r0
bgt .L0802ECDC
subs r0, #0x25
cmp r1, r0
beq .L0802ED82
cmp r1, r0
bgt .L0802ECD6
subs r0, #8
cmp r1, r0
beq .L0802ED00
b .L0802EDA2
.L0802ECD6:
movs r0, #0xc0
lsls r0, r0, #1
b .L0802ECEA
.L0802ECDC:
movs r0, #0xd3
lsls r0, r0, #1
cmp r1, r0
beq .L0802ED78
cmp r1, r0
bgt .L0802ECF0
subs r0, #0x15
.L0802ECEA:
cmp r1, r0
beq .L0802ED78
b .L0802EDA2
.L0802ECF0:
ldr r0, .L0802ECF8 @ =0x000001CD
.L0802ECF2:
cmp r1, r0
beq .L0802ED82
b .L0802EDA2
.align 2, 0
.L0802ECF8: .4byte 0x000001CD
.L0802ECFC:
ldr r0, [r4]
b .L0802ED44
.L0802ED00:
ldr r0, [r7]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
movs r3, #0x3c
adds r3, r3, r7
mov sb, r3
adds r6, r7, #0
adds r6, #0xa6
movs r0, #0x88
adds r0, r0, r7
mov r8, r0
movs r1, #0x3d
adds r1, r1, r7
mov sl, r1
cmp r4, r5
beq .L0802ED40
.L0802ED2E:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802ECFC
adds r4, #4
cmp r4, r5
bne .L0802ED2E
.L0802ED40:
subs r0, r5, #4
ldr r0, [r0]
.L0802ED44:
movs r1, #0xb6
bl func_08008B74
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F370
ldr r0, .L0802ED74 @ =0xFFF80000
movs r2, #0
movs r1, #0x88
lsls r1, r1, #0xd
mov r3, r8
str r0, [r3, #4]
str r2, [r3, #8]
str r1, [r3, #0x14]
movs r0, #0x2f
mov r1, sb
strb r0, [r1]
strh r2, [r6]
movs r0, #0x78
mov r2, sl
strb r0, [r2]
b .L0802F0DC
.align 2, 0
.L0802ED74: .4byte 0xFFF80000
.L0802ED78:
adds r1, r7, #0
adds r1, #0x3c
movs r2, #0
movs r0, #0x38
b .L0802ED8A
.L0802ED82:
adds r1, r7, #0
adds r1, #0x3c
movs r2, #0
movs r0, #0x39
.L0802ED8A:
strb r0, [r1]
adds r0, r7, #0
adds r0, #0xa6
strh r2, [r0]
adds r1, #1
movs r0, #0x1e
strb r0, [r1]
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F370
b .L0802F0DC
.L0802EDA2:
adds r0, r7, #0
adds r0, #0x3e
ldrb r5, [r0]
mov r8, r0
cmp r5, #0
bne .L0802EDDC
adds r0, r4, #0
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802EDDC
adds r0, r7, #0
adds r0, #0xa6
ldrh r2, [r0]
movs r1, #0x96
lsls r1, r1, #2
adds r6, r0, #0
cmp r2, r1
bls .L0802EDD6
adds r1, r7, #0
adds r1, #0x3c
movs r0, #0x17
strb r0, [r1]
strh r5, [r6]
b .L0802F0DC
.L0802EDD6:
adds r0, r2, #1
strh r0, [r6]
b .L0802EDE6
.L0802EDDC:
adds r1, r7, #0
adds r1, #0xa6
movs r0, #0
strh r0, [r1]
adds r6, r1, #0
.L0802EDE6:
mov r3, r8
ldrb r1, [r3]
cmp r1, #0
bne .L0802EDF6
adds r0, r7, #0
adds r0, #0xc4
strb r1, [r0]
b .L0802EE08
.L0802EDF6:
cmp r1, #0
blt .L0802EE08
cmp r1, #2
bgt .L0802EE08
adds r1, r7, #0
adds r1, #0xc4
ldrb r0, [r1]
adds r0, #1
strb r0, [r1]
.L0802EE08:
movs r2, #0
str r2, [sp, #0x10]
str r2, [sp, #0xc]
mov r0, sb
cmp r0, #0
beq .L0802EE1E
ldrh r0, [r0]
str r0, [sp, #0x10]
mov r1, sb
ldrh r0, [r1, #4]
str r0, [sp, #0xc]
.L0802EE1E:
mov r3, r8
strb r2, [r3]
add r4, sp, #0xc
ldrb r3, [r4]
movs r5, #1
adds r1, r5, #0
ands r1, r3
cmp r1, #0
beq .L0802EE3A
adds r0, r7, #0
adds r0, #0x3c
strb r5, [r0]
strh r2, [r6]
b .L0802EFA2
.L0802EE3A:
movs r2, #2
adds r0, r2, #0
ands r0, r3
lsls r0, r0, #0x18
lsrs r3, r0, #0x18
cmp r3, #0
beq .L0802EE68
adds r0, r7, #0
adds r0, #0x3c
strb r2, [r0]
strh r1, [r6]
ldr r0, [r7, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802EE60
b .L0802EFA2
.L0802EE60:
adds r0, r7, #0
bl func_0802C718
b .L0802EFA2
.L0802EE68:
ldrb r1, [r4, #1]
adds r0, r2, #0
ands r0, r1
cmp r0, #0
beq .L0802EE7E
adds r1, r7, #0
adds r1, #0x3c
movs r0, #3
strb r0, [r1]
strh r3, [r6]
b .L0802EFA2
.L0802EE7E:
ldr r1, [sp, #0x10]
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
bne .L0802EEA2
b .L0802EFA2
.L0802EEA2:
adds r2, r7, #0
adds r2, #0x20
ldrb r5, [r2]
adds r4, r5, #0
add r1, sp, #0x10
ldrb r3, [r1]
movs r0, #0x20
ands r0, r3
adds r6, r2, #0
mov sb, r1
cmp r0, #0
beq .L0802EEBE
movs r5, #2
b .L0802EEE0
.L0802EEBE:
movs r0, #0x10
ands r0, r3
cmp r0, #0
beq .L0802EECA
movs r5, #3
b .L0802EEE0
.L0802EECA:
movs r0, #0x40
ands r0, r3
cmp r0, #0
beq .L0802EED6
movs r5, #1
b .L0802EEE0
.L0802EED6:
movs r0, #0x80
ands r0, r3
cmp r0, #0
beq .L0802EEE0
movs r5, #0
.L0802EEE0:
cmp r5, r4
beq .L0802EF10
adds r1, r7, #0
adds r1, #0xb3
movs r0, #0
strb r0, [r1]
movs r4, #0x2b
.L0802EEEE:
ldr r0, [r7]
ldr r1, [r0]
ldr r2, [r1, #0x40]
adds r1, r4, #0
bl _call_via_r2
adds r2, r0, #0
cmp r2, #0
beq .L0802EF0A
ldr r0, [r2, #0x14]
ldr r1, [r0, #0x40]
adds r0, r2, #0
bl _call_via_r1
.L0802EF0A:
adds r4, #1
cmp r4, #0x45
bls .L0802EEEE
.L0802EF10:
ldrb r0, [r6]
cmp r0, r5
beq .L0802EF1E
adds r0, r7, #0
adds r1, r5, #0
bl SetAnimFacing__12AActorEntityUi
.L0802EF1E:
ldrb r2, [r6]
cmp r2, #1
beq .L0802EF42
cmp r2, #1
bgt .L0802EF2E
cmp r2, #0
beq .L0802EF48
b .L0802EF36
.L0802EF2E:
cmp r2, #2
beq .L0802EF36
cmp r2, #3
beq .L0802EF3C
.L0802EF36:
movs r2, #0xff
movs r4, #0
b .L0802EF4C
.L0802EF3C:
movs r2, #1
movs r4, #0
b .L0802EF4C
.L0802EF42:
movs r2, #0
movs r4, #0xff
b .L0802EF4C
.L0802EF48:
movs r2, #0
movs r4, #1
.L0802EF4C:
ldr r0, [r7, #0x34]
ldr r1, .L0802EF6C @ =0x00002210
adds r0, r0, r1
ldrb r0, [r0]
lsls r0, r0, #0x1f
cmp r0, #0
bne .L0802EF70
mov r3, sb
ldrb r1, [r3, #1]
movs r3, #1
adds r0, r3, #0
ands r0, r1
cmp r0, #0
beq .L0802EF92
b .L0802EF7E
.align 2, 0
.L0802EF6C: .4byte 0x00002210
.L0802EF70:
mov r3, sb
ldrb r1, [r3, #1]
movs r3, #1
adds r0, r3, #0
ands r0, r1
cmp r0, #0
bne .L0802EF92
.L0802EF7E:
movs r0, #2
mov r1, r8
strb r0, [r1]
lsls r0, r2, #0x19
lsrs r2, r0, #0x18
lsls r0, r4, #0x19
lsrs r4, r0, #0x18
b .L0802EF96
.L0802EF8E:
ldr r0, [r4]
b .L0802F02E
.L0802EF92:
mov r0, r8
strb r3, [r0]
.L0802EF96:
lsls r0, r2, #0x18
asrs r0, r0, #8
str r0, [r7, #0x18]
lsls r0, r4, #0x18
asrs r0, r0, #8
str r0, [r7, #0x1c]
.L0802EFA2:
ldr r1, .L0802F038 @ =gUnk_080F117F
mov r0, sp
movs r2, #3
bl memcpy
mov r1, r8
ldrb r0, [r1]
add r0, sp
ldrb r1, [r0]
cmp r1, #0
beq .L0802F0AE
adds r2, r7, #0
adds r2, #0xc4
ldrb r0, [r2]
cmp r0, r1
blo .L0802F0AE
movs r0, #0
strb r0, [r2]
ldr r6, [r7]
ldr r4, [r6]
movs r2, #0x90
lsls r2, r2, #1
adds r4, r4, r2
add r5, sp, #4
adds r0, r5, #0
adds r1, r7, #0
bl GetLocation__C7AEntity
ldr r2, [r4]
adds r0, r6, #0
adds r1, r5, #0
bl _call_via_r2
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802F07A
ldr r0, [r7, #0x10]
cmp r0, #0
beq .L0802EFF4
bl func_0802B200
.L0802EFF4:
ldr r0, [r7, #0x34]
adds r0, #0x10
bl func_0800E304
cmp r0, #3
beq .L0802F040
ldr r0, [r7]
ldr r1, [r0]
movs r3, #0xa6
lsls r3, r3, #1
adds r1, r1, r3
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802F02A
.L0802F018:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802EF8E
adds r4, #4
cmp r4, r5
bne .L0802F018
.L0802F02A:
subs r0, r5, #4
ldr r0, [r0]
.L0802F02E:
movs r1, #0xd0
bl func_08008B74
b .L0802F0AE
.align 2, 0
.L0802F038: .4byte gUnk_080F117F
.L0802F03C:
ldr r0, [r4]
b .L0802F06E
.L0802F040:
ldr r0, [r7]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802F06A
.L0802F058:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802F03C
adds r4, #4
cmp r4, r5
bne .L0802F058
.L0802F06A:
subs r0, r5, #4
ldr r0, [r0]
.L0802F06E:
movs r1, #0xd1
bl func_08008B74
b .L0802F0AE
.L0802F076:
ldr r0, [r4]
b .L0802F0A8
.L0802F07A:
ldr r0, [r7]
ldr r1, [r0]
movs r3, #0xa6
lsls r3, r3, #1
adds r1, r1, r3
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802F0A4
.L0802F092:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802F076
adds r4, #4
cmp r4, r5
bne .L0802F092
.L0802F0A4:
subs r0, r5, #4
ldr r0, [r0]
.L0802F0A8:
movs r1, #0xd0
bl func_08008B74
.L0802F0AE:
movs r1, #0
ldrh r0, [r7, #0x24]
cmp r0, #0
bne .L0802F0B8
movs r1, #1
.L0802F0B8:
cmp r1, #0
beq .L0802F0DC
mov r1, r8
ldrb r0, [r1]
cmp r0, #1
bne .L0802F0CC
adds r0, r7, #0
bl func_0802AB14
b .L0802F0DC
.L0802F0CC:
cmp r0, #2
bne .L0802F0DC
adds r0, r7, #0
bl func_0802AB14
adds r0, r7, #0
bl func_0802AB14
.L0802F0DC:
add sp, #0x14
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.syntax divided

    @ ---- func_0802EE80 ----
.syntax unified
.align 2, 0
.globl func_0802EE80
.thumb_func
func_0802EE80:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x18c
mov sl, r0
adds r4, r1, #0
lsls r2, r2, #0x18
lsrs r2, r2, #0x18
movs r3, #0
str r3, [r0, #0x18]
str r3, [r0, #0x1c]
mov r1, sl
adds r1, #0xc5
ldrb r0, [r1]
cmp r0, #0
beq .L0802F116
subs r0, #1
strb r0, [r1]
movs r4, #0
.L0802F116:
mov r1, sl
adds r1, #0xc1
strb r3, [r1]
mov r0, sl
adds r0, #0x3c
ldrb r3, [r0]
adds r5, r1, #0
str r0, [sp, #0x13c]
cmp r3, #0x39
bls .L0802F12E
bl .L08031F0E
.L0802F12E:
lsls r0, r3, #2
ldr r1, .L0802F138 @ =.L0802F13C
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L0802F138: .4byte .L0802F13C
.L0802F13C: @ jump table
.4byte .L0802F224 @ case 0
.4byte .L0802F238 @ case 1
.4byte .L0802F244 @ case 2
.4byte .L0802F250 @ case 3
.4byte .L0802F264 @ case 4
.4byte .L0802F270 @ case 5
.4byte .L0802F27C @ case 6
.4byte .L0802F296 @ case 7
.4byte .L0802F2A2 @ case 8
.4byte .L0802FC14 @ case 9
.4byte .L0802FA30 @ case 10
.4byte .L0802F884 @ case 11
.4byte .L0802F396 @ case 12
.4byte .L0802F3C8 @ case 13
.4byte .L0802F332 @ case 14
.4byte .L08031A92 @ case 15
.4byte .L08031A92 @ case 16
.4byte .L08031A64 @ case 17
.4byte .L08031936 @ case 18
.4byte .L08031950 @ case 19
.4byte .L080319A6 @ case 20
.4byte .L08031886 @ case 21
.4byte .L080318A0 @ case 22
.4byte .L080319BC @ case 23
.4byte .L08031A92 @ case 24
.4byte .L0803123E @ case 25
.4byte .L080316C6 @ case 26
.4byte .L08031698 @ case 27
.4byte .L080314E6 @ case 28
.4byte .L08031682 @ case 29
.4byte .L08030E50 @ case 30
.4byte .L08030EE2 @ case 31
.4byte .L08030F5A @ case 32
.4byte .L080311F4 @ case 33
.4byte .L080319E0 @ case 34
.4byte .L08031A38 @ case 35
.4byte .L08031AA8 @ case 36
.4byte .L08031AA8 @ case 37
.4byte .L08031AA8 @ case 38
.4byte .L08031AA8 @ case 39
.4byte .L08031AA8 @ case 40
.4byte .L08031AA8 @ case 41
.4byte .L08031AC0 @ case 42
.4byte .L08031F0E @ case 43
.4byte .L08031B82 @ case 44
.4byte .L08031AFC @ case 45
.4byte .L08031C64 @ case 46
.4byte .L08031C84 @ case 47
.4byte .L08031CB6 @ case 48
.4byte .L08031D0C @ case 49
.4byte .L08031D2A @ case 50
.4byte .L08031D80 @ case 51
.4byte .L08031E8A @ case 52
.4byte .L08031EAE @ case 53
.4byte .L08031D9A @ case 54
.4byte .L08031E10 @ case 55
.4byte .L08031DB8 @ case 56
.4byte .L08031E34 @ case 57
.L0802F224:
mov r0, sl
adds r1, r4, #0
bl func_0802E994
movs r1, #0
ldr r2, [sp, #0x13c]
ldrb r0, [r2]
cmp r0, #0
bne .L0802F290
b .L0802F28E
.L0802F238:
mov r0, sl
adds r1, r4, #0
bl func_0802DE90
bl .L08031F0E
.L0802F244:
mov r0, sl
adds r1, r4, #0
bl func_0802DC28
bl .L08031F0E
.L0802F250:
mov r0, sl
adds r1, r4, #0
bl func_0802D984
movs r1, #0
ldr r3, [sp, #0x13c]
ldrb r0, [r3]
cmp r0, #3
bne .L0802F290
b .L0802F28E
.L0802F264:
mov r0, sl
adds r1, r4, #0
bl func_0802D740
bl .L08031F0E
.L0802F270:
mov r0, sl
adds r1, r4, #0
bl func_0802D67C
bl .L08031F0E
.L0802F27C:
mov r0, sl
adds r1, r4, #0
bl func_0802D5D8
movs r1, #0
ldr r4, [sp, #0x13c]
ldrb r0, [r4]
cmp r0, #6
bne .L0802F290
.L0802F28E:
movs r1, #1
.L0802F290:
strb r1, [r5]
bl .L08031F0E
.L0802F296:
mov r0, sl
adds r1, r4, #0
bl func_0802D330
bl .L08031F0E
.L0802F2A2:
mov r5, sl
adds r5, #0xc3
ldrb r0, [r5]
cmp r0, #0
beq .L0802F2E0
cmp r0, #0x2a
bne .L0802F2DC
mov r6, sl
ldr r0, [r6]
ldr r2, [r0]
movs r7, #0xa0
lsls r7, r7, #1
adds r2, r2, r7
add r1, sp, #0x30
ldr r3, .L0802F2D8 @ =0x000002B6
movs r4, #0
str r3, [sp, #0x30]
str r4, [r1, #4]
ldr r3, [r2]
movs r2, #2
bl _call_via_r3
strb r4, [r5]
ldr r0, [r6, #0x14]
ldr r1, [r0, #0x6c]
bl .L08031EA6
.align 2, 0
.L0802F2D8: .4byte 0x000002B6
.L0802F2DC:
movs r0, #0
strb r0, [r5]
.L0802F2E0:
cmp r4, #0
beq .L0802F306
ldrh r0, [r4, #8]
movs r1, #1
ands r0, r1
cmp r0, #0
beq .L0802F306
mov r1, sl
ldr r0, [r1]
ldr r2, [r0]
movs r3, #0xa0
lsls r3, r3, #1
adds r2, r2, r3
add r1, sp, #0x38
movs r3, #0x56
movs r4, #0
str r3, [sp, #0x38]
bl sub_0802F990
.L0802F306:
mov r1, sl
adds r1, #0x3d
ldrb r0, [r1]
cmp r0, #0
beq .L0802F314
subs r0, #1
strb r0, [r1]
.L0802F314:
cmp r2, #0
bne .L0802F31C
bl .L08031F0E
.L0802F31C:
mov r4, sl
ldr r0, [r4, #0x14]
movs r2, #1
rsbs r2, r2, #0
ldr r3, [r0, #0x64]
mov r0, sl
movs r1, #1
bl _call_via_r3
bl .L08031F0E
.L0802F332:
movs r1, #0
mov r5, sl
ldrh r0, [r5, #0x24]
cmp r0, #0
bne .L0802F33E
movs r1, #1
.L0802F33E:
cmp r1, #0
bne .L0802F346
bl .L08031F0E
.L0802F346:
movs r0, #0
ldr r6, [sp, #0x13c]
strb r0, [r6]
mov r7, sl
ldr r0, [r7, #0x38]
adds r4, r0, #0
adds r4, #0x54
adds r0, r4, #0
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802F364
bl .L08031D78
.L0802F364:
adds r0, r4, #0
bl func_0800F1E4
cmp r0, #1
bne .L0802F388
adds r0, r4, #0
bl func_0800F238
adds r1, r0, #0
add r0, sp, #0x40
strb r1, [r0]
bl GetId__C7Article
cmp r0, #0x35
bne .L0802F388
ldr r0, [r7, #0x38]
bl func_0800ED0C
.L0802F388:
mov r1, sl
ldr r0, [r1, #0x38]
adds r0, #0x54
bl func_0800F370
bl .L08031D78
.L0802F396:
movs r1, #0
mov r2, sl
ldrh r0, [r2, #0x24]
cmp r0, #0
bne .L0802F3A2
movs r1, #1
.L0802F3A2:
cmp r1, #0
bne .L0802F3AA
bl .L08031F0E
.L0802F3AA:
movs r2, #0
ldr r3, [sp, #0x13c]
strb r2, [r3]
mov r1, sl
adds r1, #0xa8
movs r0, #1
str r0, [r1]
mov r0, sl
adds r0, #0xb0
strb r2, [r0]
adds r1, #4
movs r0, #0x35
str r0, [r1]
bl .L08031F0E
.L0802F3C8:
movs r1, #0
mov r4, sl
ldrh r0, [r4, #0x24]
cmp r0, #0
bne .L0802F3D4
movs r1, #1
.L0802F3D4:
cmp r1, #0
bne .L0802F3DC
bl .L08031F0E
.L0802F3DC:
movs r0, #0
ldr r5, [sp, #0x13c]
strb r0, [r5]
mov r6, sl
ldr r0, [r6, #0x38]
adds r4, r0, #0
adds r4, #0x54
movs r0, #0xa
ldrsh r7, [r6, r0]
movs r2, #0xe
ldrsh r1, [r6, r2]
str r1, [sp, #0xec]
mov r0, sl
adds r0, #0x20
ldrb r0, [r0]
cmp r0, #1
beq .L0802F412
cmp r0, #1
bgt .L0802F408
cmp r0, #0
beq .L0802F41A
b .L0802F428
.L0802F408:
cmp r0, #2
beq .L0802F422
cmp r0, #3
beq .L0802F426
b .L0802F428
.L0802F412:
ldr r3, [sp, #0xec]
subs r3, #0x10
str r3, [sp, #0xec]
b .L0802F428
.L0802F41A:
ldr r5, [sp, #0xec]
adds r5, #0x10
str r5, [sp, #0xec]
b .L0802F428
.L0802F422:
subs r7, #0x10
b .L0802F428
.L0802F426:
adds r7, #0x10
.L0802F428:
adds r0, r4, #0
bl func_0800F1E4
cmp r0, #5
bls .L0802F436
bl .L08031D78
.L0802F436:
lsls r0, r0, #2
ldr r1, .L0802F440 @ =.L0802F444
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L0802F440: .4byte .L0802F444
.L0802F444: @ jump table
.4byte .L08031D78 @ case 0
.4byte .L0802F45C @ case 1
.4byte .L0802F500 @ case 2
.4byte .L0802F648 @ case 3
.4byte .L0802F7E6 @ case 4
.4byte .L08031D78 @ case 5
.L0802F45C:
adds r0, r4, #0
bl func_0800F238
mov r6, sp
adds r6, #0x41
str r6, [sp, #0x128]
strb r0, [r6]
mov r1, sl
ldr r0, [r1, #0x38]
adds r0, #0x54
bl func_0800F370
mov r2, sl
ldr r0, [r2]
ldr r1, [r0]
adds r1, #0xe4
str r1, [sp, #0xf0]
ldrh r2, [r2, #4]
mov r6, sp
ldr r3, .L0802F4F8 @ =0x000003FF
mov sb, r3
mov r4, sb
ands r2, r4
ldrh r3, [r6]
ldr r5, .L0802F4FC @ =0xFFFFFC00
adds r1, r5, #0
ands r1, r3
orrs r1, r2
strh r1, [r6]
lsls r4, r7, #0x10
lsrs r2, r4, #0x10
movs r7, #0x3f
mov ip, r7
mov r1, ip
ands r2, r1
lsls r2, r2, #2
ldrb r3, [r6, #1]
mov r8, r3
movs r3, #3
adds r1, r3, #0
mov r7, r8
ands r1, r7
orrs r1, r2
strb r1, [r6, #1]
lsrs r4, r4, #0x16
mov r1, sb
ands r4, r1
ldrh r2, [r6, #2]
adds r1, r5, #0
ands r1, r2
orrs r1, r4
strh r1, [r6, #2]
ldr r4, [sp, #0xec]
lsls r2, r4, #0x10
lsrs r1, r2, #0x10
mov r7, ip
ands r1, r7
lsls r1, r1, #2
ldrb r4, [r6, #3]
ands r3, r4
orrs r3, r1
strb r3, [r6, #3]
lsrs r2, r2, #0x16
mov r1, sb
ands r2, r1
ldrh r1, [r6, #4]
ands r5, r1
orrs r5, r2
strh r5, [r6, #4]
ldr r2, [sp, #0xf0]
ldr r3, [r2]
mov r1, sp
ldr r2, [sp, #0x128]
bl _call_via_r3
bl .L08031D78
.align 2, 0
.L0802F4F8: .4byte 0x000003FF
.L0802F4FC: .4byte 0xFFFFFC00
.L0802F500:
mov r3, sl
ldr r0, [r3, #0x38]
adds r0, #0x54
bl func_0800F370
mov r4, sl
ldr r0, [r4, #0x34]
ldr r5, .L0802F5E8 @ =0x00001C70
adds r5, r0, r5
str r5, [sp, #0xf4]
ldrh r1, [r4, #4]
mov r5, sp
ldr r6, .L0802F5EC @ =0x000003FF
mov r8, r6
mov r0, r8
ands r1, r0
ldrh r2, [r5]
ldr r4, .L0802F5F0 @ =0xFFFFFC00
adds r0, r4, #0
ands r0, r2
orrs r0, r1
strh r0, [r5]
lsls r3, r7, #0x10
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
mov r6, r8
ands r3, r6
ldrh r1, [r5, #2]
adds r0, r4, #0
ands r0, r1
orrs r0, r3
strh r0, [r5, #2]
ldr r7, [sp, #0xec]
lsls r1, r7, #0x10
lsrs r0, r1, #0x10
mov r3, sb
ands r0, r3
lsls r0, r0, #2
ldrb r3, [r5, #3]
ands r2, r3
orrs r2, r0
strb r2, [r5, #3]
lsrs r1, r1, #0x16
ands r1, r6
ldrh r0, [r5, #4]
ands r4, r0
orrs r4, r1
strh r4, [r5, #4]
add r4, sp, #8
movs r5, #0
adds r0, r4, #0
mov r1, sp
movs r2, #6
bl memcpy
strb r5, [r4, #6]
ldr r0, [sp, #0xf4]
adds r1, r4, #0
bl SetLocation__5ActorRC13ActorLocation
ldr r0, [sp, #0xf4]
bl HasBeenTalkedTo__C6Animal
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
lsrs r6, r0, #0x18
cmp r6, #0
beq .L0802F5AC
ldr r0, [sp, #0xf4]
bl SetTalkedTo__6Animal
ldr r0, [sp, #0xf4]
movs r1, #1
bl AddAffection__6Animali
.L0802F5AC:
mov r4, sl
ldr r5, [r4]
ldr r0, [r5]
ldr r2, [r0, #0x38]
adds r0, r5, #0
movs r1, #0x2b
bl _call_via_r2
ldr r0, [r5]
ldr r2, [r0, #0x40]
adds r0, r5, #0
movs r1, #0x2b
bl _call_via_r2
adds r4, r0, #0
cmp r4, #0
bne .L0802F5D2
bl .L08031D78
.L0802F5D2:
mov r7, sl
ldr r0, [r7, #0x14]
ldr r1, [r0, #0x28]
mov r0, sl
bl _call_via_r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802F5F8
b .L0802F742
.align 2, 0
.L0802F5E8: .4byte 0x00001C70
.L0802F5EC: .4byte 0x000003FF
.L0802F5F0: .4byte 0xFFFFFC00
.L0802F5F4:
ldr r0, [r4]
b .L0802F642
.L0802F5F8:
ldr r0, [r4, #0x14]
adds r0, #0x88
ldr r2, [r0]
adds r0, r4, #0
movs r1, #0x3c
bl _call_via_r2
cmp r6, #0
beq .L0802F614
adds r0, r4, #0
movs r1, #1
movs r2, #0
bl func_08032118
.L0802F614:
ldr r0, [r5]
movs r1, #0xa6
lsls r1, r1, #1
adds r0, r0, r1
ldr r1, [r0]
adds r0, r5, #0
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802F63E
.L0802F62C:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802F5F4
adds r4, #4
cmp r4, r5
bne .L0802F62C
.L0802F63E:
subs r0, r5, #4
ldr r0, [r0]
.L0802F642:
movs r1, #0xd2
bl sub_08031B08
.L0802F648:
adds r0, r4, #0
bl func_0800F324
str r0, [sp, #0xfc]
mov r2, sl
ldr r0, [r2, #0x34]
movs r3, #0x82
lsls r3, r3, #3
adds r0, r0, r3
ldr r1, [sp, #0xfc]
bl GetChicken__4CoopUi
str r0, [sp, #0xf8]
mov r4, sl
ldr r0, [r4, #0x38]
adds r0, #0x54
bl func_0800F370
ldrh r2, [r4, #4]
add r1, sp, #8
ldr r5, .L0802F750 @ =0x000003FF
mov r8, r5
mov r6, r8
ands r2, r6
ldrh r3, [r1]
ldr r5, .L0802F754 @ =0xFFFFFC00
adds r0, r5, #0
ands r0, r3
orrs r0, r2
strh r0, [r1]
lsls r4, r7, #0x10
lsrs r2, r4, #0x10
movs r7, #0x3f
mov sb, r7
mov r0, sb
ands r2, r0
lsls r2, r2, #2
ldrb r6, [r1, #1]
movs r3, #3
adds r0, r3, #0
ands r0, r6
orrs r0, r2
strb r0, [r1, #1]
lsrs r4, r4, #0x16
mov r2, r8
ands r4, r2
ldrh r2, [r1, #2]
adds r0, r5, #0
ands r0, r2
orrs r0, r4
strh r0, [r1, #2]
ldr r4, [sp, #0xec]
lsls r2, r4, #0x10
lsrs r0, r2, #0x10
mov r6, sb
ands r0, r6
lsls r0, r0, #2
ldrb r4, [r1, #3]
ands r3, r4
orrs r3, r0
strb r3, [r1, #3]
lsrs r2, r2, #0x16
mov r7, r8
ands r2, r7
ldrh r0, [r1, #4]
ands r5, r0
orrs r5, r2
strh r5, [r1, #4]
mov r5, sp
movs r4, #0
mov r0, sp
movs r2, #6
bl memcpy
strb r4, [r5, #6]
ldr r0, [sp, #0xf8]
mov r1, sp
bl SetLocation__5ActorRC13ActorLocation
ldr r0, [sp, #0xf8]
bl HasBeenTalkedTo__C6Animal
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
lsrs r6, r0, #0x18
cmp r6, #0
beq .L0802F706
ldr r0, [sp, #0xf8]
bl SetTalkedTo__6Animal
ldr r0, [sp, #0xf8]
movs r1, #1
bl AddAffection__6Animali
.L0802F706:
mov r0, sl
ldr r5, [r0]
ldr r4, [sp, #0xfc]
adds r4, #0x2e
ldr r0, [r5]
ldr r2, [r0, #0x38]
adds r0, r5, #0
adds r1, r4, #0
bl _call_via_r2
ldr r0, [r5]
ldr r2, [r0, #0x40]
adds r0, r5, #0
adds r1, r4, #0
bl _call_via_r2
adds r4, r0, #0
cmp r4, #0
bne .L0802F730
bl .L08031D78
.L0802F730:
mov r1, sl
ldr r0, [r1, #0x14]
ldr r1, [r0, #0x28]
mov r0, sl
bl _call_via_r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802F758
.L0802F742:
ldr r0, [r4, #0x14]
ldr r1, [r0, #0x20]
adds r0, r4, #0
bl _call_via_r1
bl .L08031D78
.align 2, 0
.L0802F750: .4byte 0x000003FF
.L0802F754: .4byte 0xFFFFFC00
.L0802F758:
ldr r0, [r4, #0x14]
adds r0, #0x88
ldr r2, [r0]
adds r0, r4, #0
movs r1, #0x3c
bl _call_via_r2
ldr r0, [sp, #0xf8]
bl IsSick__C9Livestock
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802F778
adds r0, r4, #0
movs r1, #7
b .L0802F788
.L0802F778:
ldr r0, [sp, #0xf8]
bl IsUnhappy__C9Livestock
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802F796
adds r0, r4, #0
movs r1, #6
.L0802F788:
movs r2, #0
bl func_08032118
bl .L08031D78
.L0802F792:
ldr r4, [r4]
b .L0802F7D2
.L0802F796:
cmp r6, #0
beq .L0802F7A4
adds r0, r4, #0
movs r1, #1
movs r2, #0
bl func_08032118
.L0802F7A4:
ldr r0, [r5]
movs r2, #0xa6
lsls r2, r2, #1
adds r0, r0, r2
ldr r1, [r0]
adds r0, r5, #0
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802F7CE
.L0802F7BC:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802F792
adds r4, #4
cmp r4, r5
bne .L0802F7BC
.L0802F7CE:
subs r0, r5, #4
ldr r4, [r0]
.L0802F7D2:
ldr r0, [sp, #0xf8]
bl GetGrowthStage__C7Chicken
movs r1, #0xa5
cmp r0, #1
bne .L0802F7E0
movs r1, #0xcc
.L0802F7E0:
adds r0, r4, #0
bl sub_08031B08
.L0802F7E6:
mov r3, sl
ldr r0, [r3, #0x38]
adds r0, #0x54
bl func_0800F370
mov r4, sl
ldr r0, [r4, #0x34]
movs r5, #0xe5
lsls r5, r5, #5
adds r0, r0, r5
ldrh r2, [r4, #4]
mov r6, sp
ldr r1, .L0802F87C @ =0x000003FF
mov sb, r1
mov r3, sb
ands r2, r3
ldrh r3, [r6]
ldr r5, .L0802F880 @ =0xFFFFFC00
adds r1, r5, #0
ands r1, r3
orrs r1, r2
strh r1, [r6]
lsls r4, r7, #0x10
lsrs r2, r4, #0x10
movs r7, #0x3f
mov ip, r7
mov r1, ip
ands r2, r1
lsls r2, r2, #2
ldrb r3, [r6, #1]
mov r8, r3
movs r3, #3
adds r1, r3, #0
mov r7, r8
ands r1, r7
orrs r1, r2
strb r1, [r6, #1]
lsrs r4, r4, #0x16
mov r1, sb
ands r4, r1
ldrh r2, [r6, #2]
adds r1, r5, #0
ands r1, r2
orrs r1, r4
strh r1, [r6, #2]
ldr r4, [sp, #0xec]
lsls r2, r4, #0x10
lsrs r1, r2, #0x10
mov r7, ip
ands r1, r7
lsls r1, r1, #2
ldrb r4, [r6, #3]
ands r3, r4
orrs r3, r1
strb r3, [r6, #3]
lsrs r2, r2, #0x16
mov r1, sb
ands r2, r1
ldrh r1, [r6, #4]
ands r5, r1
orrs r5, r2
strh r5, [r6, #4]
mov r1, sp
bl func_0800FFF4
mov r2, sl
ldr r0, [r2]
ldr r1, [r0]
ldr r2, [r1, #0x38]
movs r1, #0x4a
bl _call_via_r2
bl .L08031D78
.align 2, 0
.L0802F87C: .4byte 0x000003FF
.L0802F880: .4byte 0xFFFFFC00
.L0802F884:
mov r2, sl
adds r2, #0x88
ldr r0, [r2, #4]
ldr r1, [r2, #0xc]
adds r0, r0, r1
str r0, [r2, #4]
ldr r0, [r2, #8]
ldr r1, [r2, #0x10]
adds r0, r0, r1
str r0, [r2, #8]
ldr r0, [r2, #0x18]
ldr r3, .L0802F8AC @ =0xFFFFB556
adds r0, r0, r3
str r0, [r2, #0x18]
ldr r1, [r2, #0x14]
adds r1, r1, r0
cmp r1, #0
ble .L0802F8B0
str r1, [r2, #0x14]
b .L0802F8B6
.align 2, 0
.L0802F8AC: .4byte 0xFFFFB556
.L0802F8B0:
movs r0, #0
str r0, [r2, #0x14]
str r0, [r2, #0x18]
.L0802F8B6:
movs r1, #0
mov r4, sl
ldrh r0, [r4, #0x24]
cmp r0, #0
bne .L0802F8C2
movs r1, #1
.L0802F8C2:
cmp r1, #0
bne .L0802F8CA
bl .L08031F0E
.L0802F8CA:
movs r0, #0
ldr r5, [sp, #0x13c]
strb r0, [r5]
mov r6, sl
ldr r1, [r6, #0x38]
adds r1, #0x54
mov r0, sp
bl func_0800F274
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F1E4
mov r4, sl
adds r4, #0xa8
str r0, [r4]
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F368
mov r1, sl
adds r1, #0xb0
strb r0, [r1]
ldr r0, [r4]
adds r5, r4, #0
cmp r0, #0
beq .L0802F906
cmp r0, #1
beq .L0802F924
b .L0802F940
.L0802F906:
mov r7, sl
ldr r1, [r7, #0x38]
adds r1, #0x54
add r4, sp, #4
adds r0, r4, #0
bl func_0800F1EC
adds r0, r4, #0
bl GetId__C4Food
mov r1, sl
adds r1, #0xac
str r0, [r1]
adds r7, r4, #0
b .L0802F942
.L0802F924:
mov r1, sl
ldr r0, [r1, #0x38]
adds r0, #0x54
bl func_0800F238
adds r1, r0, #0
mov r0, sp
adds r0, #0x42
strb r1, [r0]
bl GetId__C7Article
mov r1, sl
adds r1, #0xac
str r0, [r1]
.L0802F940:
add r7, sp, #4
.L0802F942:
mov r2, sl
ldr r0, [r2, #0x38]
adds r0, #0x54
bl func_0800F370
ldr r0, [r5]
cmp r0, #1
bne .L0802F964
mov r0, sl
adds r0, #0xac
ldr r0, [r0]
cmp r0, #0x35
bne .L0802F964
mov r3, sl
ldr r0, [r3, #0x38]
bl func_0800ED0C
.L0802F964:
mov r0, sl
bl func_0802A56C
mov r4, sl
movs r5, #0xa
ldrsh r3, [r4, r5]
movs r0, #0xe
ldrsh r6, [r4, r0]
mov sb, r6
mov r0, sl
adds r0, #0x20
ldrb r0, [r0]
adds r1, r0, #0
cmp r0, #1
beq .L0802F99C
cmp r0, #1
bgt .L0802F98C
cmp r0, #0
beq .L0802F996
b .L0802F9AA
.L0802F98C:
cmp r1, #2
beq .L0802F9A4
cmp r1, #3
beq .L0802F9A8
b .L0802F9AA
.L0802F996:
movs r1, #0x14
add sb, r1
b .L0802F9AA
.L0802F99C:
movs r2, #0x14
rsbs r2, r2, #0
add sb, r2
b .L0802F9AA
.L0802F9A4:
subs r3, #0x14
b .L0802F9AA
.L0802F9A8:
adds r3, #0x14
.L0802F9AA:
mov r4, sl
ldrh r1, [r4, #4]
ldr r5, .L0802FA28 @ =0x000003FF
adds r6, r5, #0
ands r1, r6
ldrh r2, [r7]
ldr r4, .L0802FA2C @ =0xFFFFFC00
adds r0, r4, #0
ands r0, r2
orrs r0, r1
strh r0, [r7]
lsls r3, r3, #0x10
lsrs r1, r3, #0x10
movs r0, #0x3f
mov r8, r0
ands r1, r0
lsls r1, r1, #2
ldrb r5, [r7, #1]
movs r2, #3
adds r0, r2, #0
ands r0, r5
orrs r0, r1
strb r0, [r7, #1]
lsrs r3, r3, #0x16
ands r3, r6
ldrh r1, [r7, #2]
adds r0, r4, #0
ands r0, r1
orrs r0, r3
strh r0, [r7, #2]
mov r3, sb
lsls r1, r3, #0x10
lsrs r0, r1, #0x10
mov r5, r8
ands r0, r5
lsls r0, r0, #2
ldrb r3, [r7, #3]
ands r2, r3
orrs r2, r0
strb r2, [r7, #3]
lsrs r1, r1, #0x16
ands r1, r6
ldrh r0, [r7, #4]
ands r4, r0
orrs r4, r1
strh r4, [r7, #4]
mov r6, sl
ldr r0, [r6]
ldr r1, [r0]
movs r2, #0xac
lsls r2, r2, #1
adds r1, r1, r2
ldr r3, [r1]
adds r1, r7, #0
mov r2, sp
bl _call_via_r3
mov r1, sl
adds r1, #0xc5
strb r0, [r1]
bl .L08031F0E
.align 2, 0
.L0802FA28: .4byte 0x000003FF
.L0802FA2C: .4byte 0xFFFFFC00
.L0802FA30:
mov r1, sl
adds r1, #0x3d
ldrb r0, [r1]
subs r0, #1
strb r0, [r1]
lsls r0, r0, #0x18
lsrs r5, r0, #0x18
cmp r5, #0
beq .L0802FA46
bl .L08031F0E
.L0802FA46:
ldr r3, [sp, #0x13c]
strb r5, [r3]
adds r1, #0x3d
movs r0, #1
strb r0, [r1]
mov r0, sl
bl func_0802A56C
mov r6, sl
ldr r4, [r6, #0x38]
adds r0, r4, #0
adds r0, #0x5c
bl GetTool__C9ToolStack
adds r1, r0, #0
adds r0, r4, #0
bl func_0800E530
adds r1, r0, #0
mov r0, sp
adds r0, #0x43
strb r1, [r0]
bl GetId__C4Tool
cmp r0, #0x4c
bne .L0802FA7E
bl .L08031BEE
.L0802FA7E:
cmp r0, #0x4c
bgt .L0802FA8A
cmp r0, #0x4b
beq .L0802FABC
bl .L08031F0E
.L0802FA8A:
cmp r0, #0x4d
beq .L0802FA92
bl .L08031F0E
.L0802FA92:
mov r7, sl
ldr r0, [r7, #0x38]
bl func_0800E4DC
cmp r0, #0x64
bne .L0802FAA2
bl .L08031F0E
.L0802FAA2:
ldr r0, [r7]
ldr r3, [r0]
movs r1, #0xa0
lsls r1, r1, #1
adds r3, r3, r1
add r1, sp, #0x44
ldr r2, .L0802FAB8 @ =0x000003DF
str r2, [sp, #0x44]
str r5, [r1, #4]
ldr r3, [r3]
b .L0802FC00
.align 2, 0
.L0802FAB8: .4byte 0x000003DF
.L0802FABC:
mov r0, sp
mov r1, sl
bl GetLocation__C7AEntity
mov r4, sl
adds r4, #0x20
ldrb r2, [r4]
add r0, sp, #0x4c
mov r1, sl
bl func_0802A92C
ldr r0, [sp, #0x4c]
ldr r1, [sp, #0x50]
str r0, [sp, #0x54]
str r1, [sp, #0x58]
add r2, sp, #0x54
mov r3, sl
ldr r0, [r3]
ldr r1, [r0]
movs r6, #0x9a
lsls r6, r6, #1
adds r1, r1, r6
ldr r3, [r1]
mov r1, sp
bl _call_via_r3
adds r3, r0, #0
subs r0, r3, #1
cmp r0, #0x29
bhi .L0802FB3C
mov r7, sl
ldr r0, [r7]
ldr r1, [r0]
movs r2, #0x96
lsls r2, r2, #1
adds r1, r1, r2
ldr r2, [r1]
adds r1, r3, #0
bl _call_via_r2
adds r2, r0, #0
cmp r2, #0
bne .L0802FB16
bl .L08031F0E
.L0802FB16:
ldr r0, [r2, #0x14]
ldr r1, [r0, #0x34]
adds r0, r2, #0
bl _call_via_r1
adds r3, r0, #0
cmp r3, #0
bne .L0802FB2A
bl .L08031F0E
.L0802FB2A:
ldr r0, [r7]
ldr r2, [r0]
movs r4, #0xa0
lsls r4, r4, #1
adds r2, r2, r4
add r1, sp, #0x5c
str r3, [sp, #0x5c]
str r5, [r1, #4]
b .L0802FBFE
.L0802FB3C:
ldrb r0, [r4]
cmp r0, #1
beq .L0802FB56
cmp r0, #1
bgt .L0802FB4C
cmp r0, #0
beq .L0802FB78
b .L0802FBDA
.L0802FB4C:
cmp r0, #2
beq .L0802FBBC
cmp r0, #3
beq .L0802FBC6
b .L0802FBDA
.L0802FB56:
mov r3, sp
mov r0, sp
ldrb r4, [r0, #3]
lsrs r2, r4, #2
ldrh r1, [r0, #4]
ldr r5, .L0802FB70 @ =0x000003FF
ands r1, r5
lsls r1, r1, #6
orrs r1, r2
lsls r1, r1, #0x10
ldr r6, .L0802FB74 @ =0xFFF00000
adds r1, r1, r6
b .L0802FB92
.align 2, 0
.L0802FB70: .4byte 0x000003FF
.L0802FB74: .4byte 0xFFF00000
.L0802FB78:
mov r3, sp
mov r0, sp
ldrb r4, [r0, #3]
lsrs r2, r4, #2
ldrh r1, [r0, #4]
ldr r5, .L0802FBB4 @ =0x000003FF
ands r1, r5
lsls r1, r1, #6
orrs r1, r2
lsls r1, r1, #0x10
movs r7, #0x80
lsls r7, r7, #0xd
adds r1, r1, r7
.L0802FB92:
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
ldr r0, .L0802FBB8 @ =0xFFFFFC00
ands r0, r2
orrs r0, r1
strh r0, [r3, #4]
b .L0802FBDA
.align 2, 0
.L0802FBB4: .4byte 0x000003FF
.L0802FBB8: .4byte 0xFFFFFC00
.L0802FBBC:
ldr r0, [sp]
lsls r1, r0, #6
asrs r1, r1, #0x10
subs r1, #0x10
b .L0802FBCE
.L0802FBC6:
ldr r0, [sp]
lsls r1, r0, #6
asrs r1, r1, #0x10
adds r1, #0x10
.L0802FBCE:
lsls r1, r1, #0x10
lsrs r1, r1, #6
ldr r2, .L0802FC0C @ =0xFC0003FF
ands r2, r0
orrs r2, r1
str r2, [sp]
.L0802FBDA:
mov r0, sp
bl func_080A3FE0
cmp r0, #2
beq .L0802FBE8
bl .L08031F0E
.L0802FBE8:
mov r1, sl
ldr r0, [r1]
ldr r2, [r0]
movs r3, #0xa0
lsls r3, r3, #1
adds r2, r2, r3
add r1, sp, #0x64
ldr r3, .L0802FC10 @ =0x0000034F
movs r4, #0
str r3, [sp, #0x64]
.syntax divided

    .align 2, 0
