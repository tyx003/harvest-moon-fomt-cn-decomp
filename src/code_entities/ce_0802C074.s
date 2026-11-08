    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_0802C074 ----
.syntax unified
.align 2, 0
.globl func_0802C074
.thumb_func
func_0802C074:
push {r4, r5, r6, r7, lr}
mov r7, r8
push {r7}
mov r8, r0
mov r1, r8
adds r1, #0x3c
movs r0, #9
strb r0, [r1]
movs r5, #0
mov r0, r8
adds r0, #0x3f
ldrb r0, [r0]
cmp r0, #0xd
bls .L0802C2FE
b .L0802C840
.L0802C2FE:
lsls r0, r0, #2
ldr r1, .L0802C308 @ =.L0802C30C
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L0802C308: .4byte .L0802C30C
.L0802C30C: @ jump table
.4byte .L0802C3BC @ case 0
.4byte .L0802C3BC @ case 1
.4byte .L0802C440 @ case 2
.4byte .L0802C3BC @ case 3
.4byte .L0802C3BC @ case 4
.4byte .L0802C344 @ case 5
.4byte .L0802C4E4 @ case 6
.4byte .L0802C554 @ case 7
.4byte .L0802C5A4 @ case 8
.4byte .L0802C5EE @ case 9
.4byte .L0802C682 @ case 10
.4byte .L0802C6D4 @ case 11
.4byte .L0802C76A @ case 12
.4byte .L0802C7B0 @ case 13
.L0802C344:
mov r0, r8
movs r1, #0xa2
movs r2, #1
bl func_0802A254
mov r2, r8
adds r2, #0x88
movs r4, #0
movs r0, #0x80
lsls r0, r0, #0xd
str r4, [r2, #4]
str r4, [r2, #8]
str r0, [r2, #0x14]
mov r0, r8
adds r0, #0x20
ldrb r3, [r0]
cmp r3, #1
beq .L0802C39C
cmp r3, #1
bgt .L0802C372
cmp r3, #0
beq .L0802C3B0
b .L0802C3BC
.L0802C372:
cmp r3, #2
beq .L0802C37C
cmp r3, #3
beq .L0802C38C
b .L0802C3BC
.L0802C37C:
ldr r0, .L0802C388 @ =0xFFFE4925
movs r1, #0xa0
lsls r1, r1, #0xa
str r0, [r2, #0xc]
str r4, [r2, #0x10]
b .L0802C3BA
.align 2, 0
.L0802C388: .4byte 0xFFFE4925
.L0802C38C:
ldr r0, .L0802C398 @ =0x0001B6DB
movs r1, #0xa0
lsls r1, r1, #0xa
str r0, [r2, #0xc]
str r4, [r2, #0x10]
b .L0802C3BA
.align 2, 0
.L0802C398: .4byte 0x0001B6DB
.L0802C39C:
ldr r0, .L0802C3A8 @ =0xFFFE4925
movs r1, #0xa0
lsls r1, r1, #0xa
str r4, [r2, #0xc]
b .L0802C3B8
.align 2, 0
.L0802C3A8: .4byte 0xFFFE4925
.L0802C3AC:
ldr r2, [r6]
b .L0802C40C
.L0802C3B0:
ldr r0, .L0802C434 @ =0x0001B6DB
movs r1, #0xa0
lsls r1, r1, #0xa
str r3, [r2, #0xc]
.L0802C3B8:
str r0, [r2, #0x10]
.L0802C3BA:
str r1, [r2, #0x18]
.L0802C3BC:
ldr r2, .L0802C438 @ =gUnk_080F1020
mov r5, r8
adds r5, #0x40
mov r4, r8
adds r4, #0x3f
ldrb r1, [r4]
lsls r0, r1, #3
subs r0, r0, r1
ldrb r1, [r5]
adds r0, r0, r1
lsls r0, r0, #3
adds r0, r0, r2
ldrh r1, [r0]
mov r0, r8
adds r0, #0x44
strh r1, [r0]
mov r2, r8
ldr r0, [r2]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r6, [r0]
ldr r7, [r0, #4]
cmp r6, r7
beq .L0802C408
.L0802C3F6:
ldr r0, [r6]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C3AC
adds r6, #4
cmp r6, r7
bne .L0802C3F6
.L0802C408:
subs r0, r7, #4
ldr r2, [r0]
.L0802C40C:
ldr r6, .L0802C438 @ =gUnk_080F1020
ldrb r1, [r4]
lsls r0, r1, #3
subs r0, r0, r1
ldrb r1, [r5]
adds r0, r0, r1
lsls r0, r0, #3
adds r0, r0, r6
ldrh r1, [r0, #2]
adds r0, r2, #0
bl func_08008B74
mov r0, r8
bl func_080256D8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C4B4
b .L0802C4CC
.align 2, 0
.L0802C434: .4byte 0x0001B6DB
.L0802C438: .4byte gUnk_080F1020
.L0802C43C:
ldr r2, [r6]
b .L0802C490
.L0802C440:
ldr r2, .L0802C4C8 @ =gUnk_080F1020
mov r5, r8
adds r5, #0x40
mov r4, r8
adds r4, #0x3f
ldrb r1, [r4]
lsls r0, r1, #3
subs r0, r0, r1
ldrb r1, [r5]
adds r0, r0, r1
lsls r0, r0, #3
adds r0, r0, r2
ldrh r1, [r0]
mov r0, r8
adds r0, #0x44
strh r1, [r0]
mov r2, r8
ldr r0, [r2]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r6, [r0]
ldr r7, [r0, #4]
cmp r6, r7
beq .L0802C48C
.L0802C47A:
ldr r0, [r6]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C43C
adds r6, #4
cmp r6, r7
bne .L0802C47A
.L0802C48C:
subs r0, r7, #4
ldr r2, [r0]
.L0802C490:
ldr r6, .L0802C4C8 @ =gUnk_080F1020
ldrb r1, [r4]
lsls r0, r1, #3
subs r0, r0, r1
ldrb r1, [r5]
adds r0, r0, r1
lsls r0, r0, #3
adds r0, r0, r6
ldrh r1, [r0, #2]
adds r0, r2, #0
bl func_08008B74
mov r0, r8
bl func_080256D8
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802C4CC
.L0802C4B4:
ldrb r1, [r4]
lsls r0, r1, #3
subs r0, r0, r1
ldrb r5, [r5]
adds r0, r0, r5
lsls r0, r0, #3
adds r0, r0, r6
movs r5, #4
ldrsb r5, [r0, r5]
b .L0802C840
.align 2, 0
.L0802C4C8: .4byte gUnk_080F1020
.L0802C4CC:
ldrb r1, [r4]
lsls r0, r1, #3
subs r0, r0, r1
ldrb r5, [r5]
adds r0, r0, r5
lsls r0, r0, #3
adds r0, r0, r6
movs r5, #5
ldrsb r5, [r0, r5]
b .L0802C840
.L0802C4E0:
ldr r0, [r4]
b .L0802C522
.L0802C4E4:
mov r1, r8
adds r1, #0x44
movs r0, #0xd7
lsls r0, r0, #1
strh r0, [r1]
mov r2, r8
ldr r0, [r2]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
mov r6, r8
adds r6, #0xb2
cmp r4, r5
beq .L0802C51E
.L0802C50C:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C4E0
adds r4, #4
cmp r4, r5
bne .L0802C50C
.L0802C51E:
subs r0, r5, #4
ldr r0, [r0]
.L0802C522:
movs r1, #0x9d
bl func_08008B74
ldr r0, .L0802C54C @ =gUnk_080F1184
.L0802C52A:
ldr r1, [r0]
ldr r2, [r0, #4]
mov r0, r8
bl func_0802A9C0
ldrb r3, [r6]
movs r1, #0
adds r0, r3, #0
subs r0, #0x2b
cmp r0, #0x1a
bhi .L0802C542
movs r1, #1
.L0802C542:
cmp r1, #0
beq .L0802C548
b .L0802C812
.L0802C548:
b .L0802C828
.align 2, 0
.L0802C54C: .4byte gUnk_080F1184
.L0802C550:
ldr r0, [r4]
b .L0802C592
.L0802C554:
mov r1, r8
adds r1, #0x44
movs r0, #0xdf
lsls r0, r0, #1
strh r0, [r1]
mov r2, r8
ldr r0, [r2]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
mov r6, r8
adds r6, #0xb2
cmp r4, r5
beq .L0802C58E
.L0802C57C:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C550
adds r4, #4
cmp r4, r5
bne .L0802C57C
.L0802C58E:
subs r0, r5, #4
ldr r0, [r0]
.L0802C592:
movs r1, #0x9d
bl func_08008B74
ldr r0, .L0802C59C @ =gUnk_080F118C
b .L0802C52A
.align 2, 0
.L0802C59C: .4byte gUnk_080F118C
.L0802C5A0:
ldr r0, [r4]
b .L0802C5DE
.L0802C5A4:
mov r1, r8
adds r1, #0x44
movs r0, #0xdd
lsls r0, r0, #1
strh r0, [r1]
mov r2, r8
ldr r0, [r2]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802C5DA
.L0802C5C8:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C5A0
adds r4, #4
cmp r4, r5
bne .L0802C5C8
.L0802C5DA:
subs r0, r5, #4
ldr r0, [r0]
.L0802C5DE:
movs r1, #0x94
bl func_08008B74
.L0802C5E4:
movs r5, #2
rsbs r5, r5, #0
b .L0802C840
.L0802C5EA:
ldr r0, [r4]
b .L0802C62C
.L0802C5EE:
mov r1, r8
adds r1, #0x44
movs r0, #0xd5
lsls r0, r0, #1
strh r0, [r1]
mov r1, r8
ldr r0, [r1]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
mov r6, r8
adds r6, #0xb2
cmp r4, r5
beq .L0802C628
.L0802C616:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C5EA
adds r4, #4
cmp r4, r5
bne .L0802C616
.L0802C628:
subs r0, r5, #4
ldr r0, [r0]
.L0802C62C:
movs r1, #0x93
bl func_08008B74
ldr r0, .L0802C664 @ =gUnk_080F1194
ldr r1, [r0]
ldr r2, [r0, #4]
mov r0, r8
bl func_0802A9C0
ldrb r3, [r6]
movs r1, #0
adds r0, r3, #0
subs r0, #0x2b
cmp r0, #0x1a
bhi .L0802C64C
movs r1, #1
.L0802C64C:
cmp r1, #0
beq .L0802C668
mov r1, r8
ldr r0, [r1]
ldr r1, [r0]
ldr r2, [r1, #0x40]
adds r1, r3, #0
bl _call_via_r2
adds r1, r0, #0
b .L0802C66A
.align 2, 0
.L0802C664: .4byte gUnk_080F1194
.L0802C668:
movs r1, #0
.L0802C66A:
cmp r1, #0
beq .L0802C5E4
ldr r0, [r1, #0x14]
adds r0, #0x88
ldr r2, [r0]
adds r0, r1, #0
movs r1, #0x3c
bl _call_via_r2
b .L0802C5E4
.L0802C67E:
ldr r0, [r4]
b .L0802C6C0
.L0802C682:
mov r1, r8
adds r1, #0x44
movs r0, #0xdb
lsls r0, r0, #1
strh r0, [r1]
mov r2, r8
ldr r0, [r2]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
mov r6, r8
adds r6, #0xb2
cmp r4, r5
beq .L0802C6BC
.L0802C6AA:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C67E
adds r4, #4
cmp r4, r5
bne .L0802C6AA
.L0802C6BC:
subs r0, r5, #4
ldr r0, [r0]
.L0802C6C0:
movs r1, #0x9f
bl func_08008B74
ldr r0, .L0802C6CC @ =gUnk_080F119C
b .L0802C52A
.align 2, 0
.L0802C6CC: .4byte gUnk_080F119C
.L0802C6D0:
ldr r0, [r4]
b .L0802C712
.L0802C6D4:
mov r1, r8
adds r1, #0x44
movs r0, #0xd9
lsls r0, r0, #1
strh r0, [r1]
mov r2, r8
ldr r0, [r2]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
mov r6, r8
adds r6, #0xb2
cmp r4, r5
beq .L0802C70E
.L0802C6FC:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C6D0
adds r4, #4
cmp r4, r5
bne .L0802C6FC
.L0802C70E:
subs r0, r5, #4
ldr r0, [r0]
.L0802C712:
movs r1, #0xa0
bl func_08008B74
ldr r0, .L0802C748 @ =gUnk_080F11A4
ldr r1, [r0]
ldr r2, [r0, #4]
mov r0, r8
bl func_0802A9C0
ldrb r3, [r6]
movs r1, #0
adds r0, r3, #0
subs r0, #0x2b
cmp r0, #0x1a
bhi .L0802C732
movs r1, #1
.L0802C732:
cmp r1, #0
beq .L0802C74C
mov r1, r8
ldr r0, [r1]
ldr r1, [r0]
ldr r2, [r1, #0x40]
adds r1, r3, #0
bl _call_via_r2
adds r1, r0, #0
b .L0802C74E
.align 2, 0
.L0802C748: .4byte gUnk_080F11A4
.L0802C74C:
movs r1, #0
.L0802C74E:
cmp r1, #0
beq .L0802C760
ldr r0, [r1, #0x14]
adds r0, #0x88
ldr r2, [r0]
adds r0, r1, #0
movs r1, #0x3c
bl _call_via_r2
.L0802C760:
movs r5, #8
rsbs r5, r5, #0
b .L0802C840
.L0802C766:
ldr r0, [r4]
b .L0802C7A4
.L0802C76A:
mov r1, r8
adds r1, #0x44
movs r0, #0xd3
lsls r0, r0, #1
strh r0, [r1]
mov r2, r8
ldr r0, [r2]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
cmp r4, r5
beq .L0802C7A0
.L0802C78E:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C766
adds r4, #4
cmp r4, r5
bne .L0802C78E
.L0802C7A0:
subs r0, r5, #4
ldr r0, [r0]
.L0802C7A4:
movs r1, #0x9e
bl func_08008B74
b .L0802C83C
.L0802C7AC:
ldr r0, [r4]
b .L0802C7EE
.L0802C7B0:
mov r1, r8
adds r1, #0x44
movs r0, #0xd1
lsls r0, r0, #1
strh r0, [r1]
mov r1, r8
ldr r0, [r1]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
mov r6, r8
adds r6, #0xb2
cmp r4, r5
beq .L0802C7EA
.L0802C7D8:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802C7AC
adds r4, #4
cmp r4, r5
bne .L0802C7D8
.L0802C7EA:
subs r0, r5, #4
ldr r0, [r0]
.L0802C7EE:
movs r1, #0x9d
bl func_08008B74
ldr r0, .L0802C824 @ =gUnk_080F11AC
ldr r1, [r0]
ldr r2, [r0, #4]
mov r0, r8
bl func_0802A9C0
ldrb r3, [r6]
movs r1, #0
adds r0, r3, #0
subs r0, #0x2b
cmp r0, #0x1a
bhi .L0802C80E
movs r1, #1
.L0802C80E:
cmp r1, #0
beq .L0802C828
.L0802C812:
mov r1, r8
ldr r0, [r1]
ldr r1, [r0]
ldr r2, [r1, #0x40]
adds r1, r3, #0
bl _call_via_r2
adds r1, r0, #0
b .L0802C82A
.align 2, 0
.L0802C824: .4byte gUnk_080F11AC
.L0802C828:
movs r1, #0
.L0802C82A:
cmp r1, #0
beq .L0802C83C
ldr r0, [r1, #0x14]
adds r0, #0x88
ldr r2, [r0]
adds r0, r1, #0
movs r1, #0x3c
bl _call_via_r2
.L0802C83C:
movs r5, #4
rsbs r5, r5, #0
.L0802C840:
mov r2, r8
ldr r4, [r2, #0x14]
mov r0, r8
bl func_080258A4
adds r2, r0, #0
ldr r3, [r4, #0x64]
mov r0, r8
adds r1, r5, #0
bl _call_via_r3
pop {r3}
mov r8, r3
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.syntax divided

    .align 2, 0
