    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_080258A4 ----
.syntax unified
.align 2, 0
.globl func_080258A4
.thumb_func
func_080258A4:
push {r4, r5, lr}
adds r5, r0, #0
movs r4, #0
bl func_08025890
lsls r0, r0, #0x18
cmp r0, #0
beq .L08025B2C
ldr r0, [r5, #0x34]
ldr r0, [r0, #8]
subs r0, #1
cmp r0, #1
bhi .L08025B2C
movs r4, #1
.L08025B2C:
ldr r0, [r5, #0x34]
ldrh r0, [r0, #0x12]
lsls r1, r0, #0x1b
lsrs r0, r1, #0x1b
cmp r0, #0x15
bls .L08025B3A
adds r4, #1
.L08025B3A:
lsrs r0, r1, #0x1b
cmp r0, #5
bhi .L08025B42
adds r4, #2
.L08025B42:
ldr r0, [r5, #0x38]
bl func_0800E4D0
cmp r0, #0
bne .L08025B4E
adds r4, #2
.L08025B4E:
adds r0, r5, #0
bl func_080256D8
lsls r0, r0, #0x18
cmp r0, #0
beq .L08025B5C
adds r4, #0xa
.L08025B5C:
adds r0, r4, #0
pop {r4, r5}
pop {r1}
bx r1
.syntax divided

    @ ---- func_080258F8 ----
.syntax unified
.align 2, 0
.globl func_080258F8
.thumb_func
func_080258F8:
push {r4, r5, r6, lr}
sub sp, #0x28
adds r6, r0, #0
cmp r1, #0x22
bhi .L08025C08
lsls r0, r1, #2
ldr r1, .L08025B78 @ =.L08025B7C
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L08025B78: .4byte .L08025B7C
.L08025B7C: @ jump table
.4byte .L08025C08 @ case 0
.4byte .L08025C08 @ case 1
.4byte .L08025CB2 @ case 2
.4byte .L08025C12 @ case 3
.4byte .L08025C20 @ case 4
.4byte .L08025C28 @ case 5
.4byte .L08025C32 @ case 6
.4byte .L08025C3C @ case 7
.4byte .L08025C46 @ case 8
.4byte .L08025C4E @ case 9
.4byte .L08025C68 @ case 10
.4byte .L08025CCE @ case 11
.4byte .L08025CF8 @ case 12
.4byte .L08025D04 @ case 13
.4byte .L08025D0E @ case 14
.4byte .L08025D1A @ case 15
.4byte .L08025D26 @ case 16
.4byte .L08025D32 @ case 17
.4byte .L08025D3C @ case 18
.4byte .L08025D48 @ case 19
.4byte .L08025D54 @ case 20
.4byte .L08025D60 @ case 21
.4byte .L08025D6A @ case 22
.4byte .L08025D76 @ case 23
.4byte .L08025D82 @ case 24
.4byte .L08025D8E @ case 25
.4byte .L08025D98 @ case 26
.4byte .L08025DA4 @ case 27
.4byte .L08025DB0 @ case 28
.4byte .L08025DBC @ case 29
.4byte .L08025DC6 @ case 30
.4byte .L08025DD2 @ case 31
.4byte .L08025DDE @ case 32
.4byte .L08025DEA @ case 33
.4byte .L08025E0C @ case 34
.L08025C08:
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0
strb r0, [r1]
b .L08025E2E
.L08025C12:
ldr r0, [r6, #0x14]
adds r0, #0x80
ldr r1, [r0]
adds r0, r6, #0
bl _call_via_r1
b .L08025E2E
.L08025C20:
add r4, sp, #8
adds r0, r4, #0
movs r1, #5
b .L08025C56
.L08025C28:
mov r4, sp
adds r4, #9
adds r0, r4, #0
movs r1, #0xd
b .L08025C56
.L08025C32:
mov r4, sp
adds r4, #0xa
adds r0, r4, #0
movs r1, #0x15
b .L08025C56
.L08025C3C:
mov r4, sp
adds r4, #0xb
adds r0, r4, #0
movs r1, #0x1d
b .L08025C56
.L08025C46:
add r4, sp, #0xc
adds r0, r4, #0
movs r1, #0x25
b .L08025C56
.L08025C4E:
mov r4, sp
adds r4, #0xd
adds r0, r4, #0
movs r1, #0x2d
.L08025C56:
bl __4ToolUi
adds r0, r6, #0
adds r1, r4, #0
bl func_08026FA0
b .L08025E2E
.L08025C64:
ldr r0, [r4]
b .L08025CAA
.L08025C68:
mov r4, sp
adds r4, #0xe
adds r0, r4, #0
movs r1, #0x4d
bl __4ToolUi
adds r0, r6, #0
adds r1, r4, #0
bl func_08026FA0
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
beq .L08025CA6
.L08025C94:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L08025C64
adds r4, #4
cmp r4, r5
bne .L08025C94
.L08025CA6:
subs r0, r5, #4
ldr r0, [r0]
.L08025CAA:
movs r1, #0xb6
bl func_08008B74
b .L08025E2E
.L08025CB2:
bl rand
adds r1, r0, #0
cmp r0, #0
bge .L08025CBE
adds r1, #0xf
.L08025CBE:
asrs r1, r1, #4
lsls r1, r1, #4
subs r1, r0, r1
adds r1, #5
adds r0, r6, #0
bl func_080274B0
b .L08025E2E
.L08025CCE:
ldr r5, [r6, #0x14]
add r4, sp, #4
adds r0, r4, #0
movs r1, #0x36
bl __4FoodUi
ldrb r1, [r4]
mov r0, sp
adds r0, #5
ldrb r0, [r0]
lsls r0, r0, #8
orrs r0, r1
mov r1, sp
adds r1, #6
ldrb r1, [r1]
lsls r1, r1, #0x10
orrs r1, r0
mov r0, sp
bl __12RucksackItemG4Food
b .L08025DFE
.L08025CF8:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0xf
adds r0, r4, #0
movs r1, #0x11
b .L08025DF2
.L08025D04:
ldr r5, [r6, #0x14]
add r4, sp, #0x10
adds r0, r4, #0
movs r1, #0x12
b .L08025DF2
.L08025D0E:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x11
adds r0, r4, #0
movs r1, #0x13
b .L08025DF2
.L08025D1A:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x12
adds r0, r4, #0
movs r1, #0x14
b .L08025DF2
.L08025D26:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x13
adds r0, r4, #0
movs r1, #0x15
b .L08025DF2
.L08025D32:
ldr r5, [r6, #0x14]
add r4, sp, #0x14
adds r0, r4, #0
movs r1, #0x16
b .L08025DF2
.L08025D3C:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x15
adds r0, r4, #0
movs r1, #0x17
b .L08025DF2
.L08025D48:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x16
adds r0, r4, #0
movs r1, #0x18
b .L08025DF2
.L08025D54:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x17
adds r0, r4, #0
movs r1, #0x19
b .L08025DF2
.L08025D60:
ldr r5, [r6, #0x14]
add r4, sp, #0x18
adds r0, r4, #0
movs r1, #0x1a
b .L08025DF2
.L08025D6A:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x19
adds r0, r4, #0
movs r1, #0x1b
b .L08025DF2
.L08025D76:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x1a
adds r0, r4, #0
movs r1, #0x1c
b .L08025DF2
.L08025D82:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x1b
adds r0, r4, #0
movs r1, #0x1d
b .L08025DF2
.L08025D8E:
ldr r5, [r6, #0x14]
add r4, sp, #0x1c
adds r0, r4, #0
movs r1, #0x1e
b .L08025DF2
.L08025D98:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x1d
adds r0, r4, #0
movs r1, #0x1f
b .L08025DF2
.L08025DA4:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x1e
adds r0, r4, #0
movs r1, #0x20
b .L08025DF2
.L08025DB0:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x1f
adds r0, r4, #0
movs r1, #0x21
b .L08025DF2
.L08025DBC:
ldr r5, [r6, #0x14]
add r4, sp, #0x20
adds r0, r4, #0
movs r1, #0x22
b .L08025DF2
.L08025DC6:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x21
adds r0, r4, #0
movs r1, #0x23
b .L08025DF2
.L08025DD2:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x22
adds r0, r4, #0
movs r1, #0x24
b .L08025DF2
.L08025DDE:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x23
adds r0, r4, #0
movs r1, #0x25
b .L08025DF2
.L08025DEA:
ldr r5, [r6, #0x14]
add r4, sp, #0x24
adds r0, r4, #0
movs r1, #0x26
.L08025DF2:
bl __7ArticleUi
ldrb r1, [r4]
mov r0, sp
bl __12RucksackItemG7Article
.L08025DFE:
ldr r3, [r5, #0x5c]
adds r0, r6, #0
mov r1, sp
movs r2, #0
bl _call_via_r3
b .L08025E2E
.L08025E0C:
ldr r5, [r6, #0x14]
mov r4, sp
adds r4, #0x25
adds r0, r4, #0
movs r1, #0x33
bl __7ArticleUi
ldrb r1, [r4]
mov r0, sp
bl __12RucksackItemG7Article
ldr r3, [r5, #0x5c]
adds r0, r6, #0
mov r1, sp
movs r2, #0
bl _call_via_r3
.L08025E2E:
add sp, #0x28
pop {r4, r5, r6}
pop {r0}
bx r0
.align 2, 0
.syntax divided

    .align 2, 0
