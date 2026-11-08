    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_08025100 ----
.syntax unified
.align 2, 0
.globl func_08025100
.thumb_func
func_08025100:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x5c
mov sb, r0
mov r8, r1
str r2, [sp, #0x4c]
ldrh r0, [r0, #4]
str r0, [sp, #0x50]
mov r2, sb
ldr r1, [r2]
ldr r2, [r1]
add r0, sp, #8
ldr r3, [r2, #0x34]
ldr r2, [sp, #0x50]
bl _call_via_r3
add r5, sp, #8
mov sl, r5
mov r0, sb
movs r1, #0xa
ldrsh r0, [r0, r1]
str r0, [sp, #0x54]
mov r2, sb
movs r5, #0xe
ldrsh r2, [r2, r5]
str r2, [sp, #0x58]
mov r0, sb
ldr r1, [r0, #0x14]
add r4, sp, #0x14
adds r0, r4, #0
ldr r2, [r1, #0xc]
mov r1, sb
bl _call_via_r2
adds r6, r4, #0
mov r1, r8
cmp r1, #1
beq .L08025404
cmp r1, #1
bgt .L080253C8
cmp r1, #0
beq .L080253D4
b .L080257C0
.L080253C8:
mov r2, r8
cmp r2, #2
beq .L08025436
cmp r2, #3
beq .L0802545E
b .L080257C0
.L080253D4:
ldr r0, [sp, #0x4c]
str r0, [sp, #0x1c]
add r2, sp, #0x1c
mov r5, r8
str r5, [sp]
str r5, [sp, #4]
add r0, sp, #8
adds r1, r6, #0
movs r3, #0
bl func_080ABB5C
ldr r1, [sp, #0x1c]
cmp r1, #0
beq .L0802549C
ldr r0, [sp, #0x58]
adds r0, r0, r1
str r0, [sp, #0x58]
ldrh r0, [r6, #2]
adds r0, r0, r1
strh r0, [r6, #2]
ldrh r0, [r6, #6]
adds r0, r0, r1
strh r0, [r6, #6]
b .L0802548E
.L08025404:
ldr r0, [sp, #0x4c]
rsbs r0, r0, #0
str r0, [sp, #0x1c]
add r3, sp, #0x1c
movs r0, #0
str r0, [sp]
str r0, [sp, #4]
add r0, sp, #8
adds r1, r6, #0
movs r2, #0
bl func_080ABB5C
ldr r1, [sp, #0x1c]
cmp r1, #0
beq .L0802549C
ldr r2, [sp, #0x58]
adds r2, r2, r1
str r2, [sp, #0x58]
ldrh r0, [r6, #2]
adds r0, r0, r1
strh r0, [r6, #2]
ldrh r0, [r6, #6]
adds r0, r0, r1
strh r0, [r6, #6]
b .L0802548E
.L08025436:
ldr r0, [sp, #0x4c]
rsbs r0, r0, #0
str r0, [sp, #0x1c]
add r0, sp, #0x1c
str r0, [sp]
movs r0, #0
str r0, [sp, #4]
add r0, sp, #8
adds r1, r6, #0
movs r2, #0
movs r3, #0
bl func_080ABB5C
ldr r1, [sp, #0x1c]
cmp r1, #0
beq .L0802549C
ldr r5, [sp, #0x54]
adds r5, r5, r1
str r5, [sp, #0x54]
b .L08025482
.L0802545E:
ldr r0, [sp, #0x4c]
str r0, [sp, #0x1c]
movs r0, #0
str r0, [sp]
add r0, sp, #0x1c
str r0, [sp, #4]
add r0, sp, #8
adds r1, r6, #0
movs r2, #0
movs r3, #0
bl func_080ABB5C
ldr r1, [sp, #0x1c]
cmp r1, #0
beq .L0802549C
ldr r0, [sp, #0x54]
adds r0, r0, r1
str r0, [sp, #0x54]
.L08025482:
ldrh r0, [r6]
adds r0, r0, r1
strh r0, [r6]
ldrh r0, [r6, #4]
adds r0, r0, r1
strh r0, [r6, #4]
.L0802548E:
ldr r1, [sp, #0x1c]
cmp r1, #0
bge .L08025496
rsbs r1, r1, #0
.L08025496:
ldr r0, [sp, #0x4c]
subs r0, r0, r1
str r0, [sp, #0x4c]
.L0802549C:
ldr r0, [sp, #0x4c]
cmp r0, #0
bne .L080254A4
b .L080257B2
.L080254A4:
mov r7, r8
movs r0, #0
str r0, [sp, #0x48]
ldr r0, [sp, #0x14]
ldr r1, [sp, #0x18]
str r0, [sp, #0x20]
str r1, [sp, #0x24]
cmp r7, #1
beq .L080254DA
cmp r7, #1
bgt .L080254C0
cmp r7, #0
beq .L080254CA
b .L0802550A
.L080254C0:
cmp r7, #2
beq .L080254EA
cmp r7, #3
beq .L080254FC
b .L0802550A
.L080254CA:
add r1, sp, #0x20
ldrh r0, [r1, #2]
adds r0, #1
strh r0, [r1, #2]
ldrh r0, [r1, #6]
adds r0, #1
strh r0, [r1, #6]
b .L0802550A
.L080254DA:
add r1, sp, #0x20
ldrh r0, [r1, #2]
subs r0, #1
strh r0, [r1, #2]
ldrh r0, [r1, #6]
subs r0, #1
strh r0, [r1, #6]
b .L0802550A
.L080254EA:
add r1, sp, #0x20
movs r2, #1
rsbs r2, r2, #0
ldrh r0, [r1]
adds r0, r0, r2
strh r0, [r1]
ldrh r0, [r1, #4]
adds r0, r0, r2
b .L08025508
.L080254FC:
add r1, sp, #0x20
ldrh r0, [r1]
adds r0, #1
strh r0, [r1]
ldrh r0, [r1, #4]
adds r0, #1
.L08025508:
strh r0, [r1, #4]
.L0802550A:
mov r1, r8
cmp r1, #0
bge .L08025512
b .L08025664
.L08025512:
cmp r1, #1
ble .L0802556A
cmp r1, #3
ble .L0802551C
b .L08025664
.L0802551C:
add r4, sp, #0x20
movs r3, #1
rsbs r3, r3, #0
movs r0, #8
str r0, [sp]
mov r0, sb
mov r1, sl
adds r2, r4, #0
bl func_08024FDC
str r0, [sp, #0x48]
cmp r0, #8
bhi .L08025616
rsbs r2, r0, #0
add r0, sp, #0x14
movs r5, #0
ldrsh r3, [r0, r5]
movs r1, #2
ldrsh r0, [r6, r1]
movs r5, #4
ldrsh r4, [r6, r5]
movs r1, #6
ldrsh r5, [r6, r1]
add r1, sp, #0x28
strh r3, [r1]
adds r0, r2, r0
strh r0, [r1, #2]
strh r4, [r1, #4]
adds r2, r2, r5
strh r2, [r1, #6]
mov r0, sl
bl func_080ABAA8
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L08025616
b .L0802560E
.L0802556A:
add r4, sp, #0x20
movs r3, #1
rsbs r3, r3, #0
movs r0, #8
str r0, [sp]
mov r0, sb
mov r1, sl
adds r2, r4, #0
bl func_08024F90
str r0, [sp, #0x48]
cmp r0, #8
bhi .L080255BA
rsbs r2, r0, #0
add r0, sp, #0x14
movs r5, #0
ldrsh r0, [r0, r5]
movs r1, #2
ldrsh r3, [r6, r1]
movs r5, #4
ldrsh r4, [r6, r5]
movs r1, #6
ldrsh r5, [r6, r1]
add r1, sp, #0x30
adds r0, r2, r0
strh r0, [r1]
strh r3, [r1, #2]
adds r2, r2, r4
strh r2, [r1, #4]
strh r5, [r1, #6]
mov r0, sl
bl func_080ABAA8
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L080255BA
movs r7, #2
b .L08025664
.L080255BA:
movs r0, #8
str r0, [sp]
mov r0, sb
mov r1, sl
add r2, sp, #0x20
movs r3, #1
bl func_08024F90
str r0, [sp, #0x48]
cmp r0, #8
bhi .L08025664
add r0, sp, #0x14
movs r2, #2
ldrsh r3, [r6, r2]
movs r5, #4
ldrsh r4, [r6, r5]
movs r2, #6
ldrsh r1, [r6, r2]
mov ip, r1
add r1, sp, #0x38
add r2, sp, #0x48
movs r5, #0
ldrsh r0, [r0, r5]
ldrh r5, [r2]
adds r0, r0, r5
strh r0, [r1]
strh r3, [r1, #2]
ldrh r0, [r2]
adds r0, r0, r4
strh r0, [r1, #4]
mov r0, ip
strh r0, [r1, #6]
mov r0, sl
bl func_080ABAA8
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L08025664
movs r7, #3
b .L08025664
.L0802560E:
movs r7, #1
b .L08025664
.L08025612:
ldr r0, [r4]
b .L080256C4
.L08025616:
movs r0, #8
str r0, [sp]
mov r0, sb
mov r1, sl
add r2, sp, #0x20
movs r3, #1
bl func_08024FDC
str r0, [sp, #0x48]
cmp r0, #8
bhi .L08025664
add r0, sp, #0x14
movs r1, #0
ldrsh r0, [r0, r1]
movs r2, #2
ldrsh r3, [r6, r2]
movs r5, #4
ldrsh r4, [r6, r5]
movs r1, #6
ldrsh r5, [r6, r1]
add r1, sp, #0x40
strh r0, [r1]
add r2, sp, #0x48
ldrh r0, [r2]
adds r0, r0, r3
strh r0, [r1, #2]
strh r4, [r1, #4]
ldrh r0, [r2]
adds r0, r0, r5
strh r0, [r1, #6]
mov r0, sl
bl func_080ABAA8
movs r1, #1
eors r0, r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L08025664
movs r7, #0
.L08025664:
cmp r7, r8
beq .L0802566E
ldr r0, [sp, #0x48]
cmp r0, #3
bls .L08025768
.L0802566E:
ldr r2, [sp, #0x50]
cmp r2, #2
bne .L08025768
mov r0, sb
adds r0, #0x3e
ldrb r0, [r0]
cmp r0, #2
bne .L08025768
mov r0, sb
mov r1, sl
mov r2, r8
adds r3, r6, #0
bl func_08025028
lsls r0, r0, #0x18
cmp r0, #0
beq .L08025768
mov r5, sb
ldr r0, [r5]
ldr r1, [r0]
movs r2, #0xa6
lsls r2, r2, #1
adds r1, r1, r2
ldr r1, [r1]
bl _call_via_r1
ldr r4, [r0]
ldr r5, [r0, #4]
mov r7, sb
adds r7, #0x3c
cmp r4, r5
beq .L080256C0
.L080256AE:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L08025612
adds r4, #4
cmp r4, r5
bne .L080256AE
.L080256C0:
subs r0, r5, #4
ldr r0, [r0]
.L080256C4:
movs r1, #0x69
bl func_08008B74
movs r3, #0
movs r5, #0
mov r0, r8
cmp r0, #1
beq .L080256FC
cmp r0, #1
bgt .L080256DE
cmp r0, #0
beq .L080256EA
b .L08025734
.L080256DE:
mov r1, r8
cmp r1, #2
beq .L0802570E
cmp r1, #3
beq .L08025720
b .L08025734
.L080256EA:
movs r2, #6
ldrsh r0, [r6, r2]
movs r5, #2
ldrsh r1, [r6, r5]
subs r0, r0, r1
adds r3, r0, #0
adds r3, #0x10
ldr r0, [sp, #0x58]
b .L08025732
.L080256FC:
movs r1, #6
ldrsh r0, [r6, r1]
movs r2, #2
ldrsh r1, [r6, r2]
subs r0, r0, r1
adds r0, #0x10
rsbs r3, r0, #0
ldr r0, [sp, #0x58]
b .L08025732
.L0802570E:
movs r1, #4
ldrsh r0, [r6, r1]
add r1, sp, #0x14
movs r2, #0
ldrsh r1, [r1, r2]
subs r0, r0, r1
adds r0, #0x10
rsbs r3, r0, #0
b .L08025730
.L08025720:
movs r1, #4
ldrsh r0, [r6, r1]
add r1, sp, #0x14
movs r2, #0
ldrsh r1, [r1, r2]
subs r0, r0, r1
adds r3, r0, #0
adds r3, #0x10
.L08025730:
ldr r0, [sp, #0x54]
.L08025732:
adds r5, r0, r3
.L08025734:
adds r1, r7, #0
ldrb r0, [r1]
cmp r0, #0
bne .L0802574A
movs r0, #0x2c
strb r0, [r1]
mov r1, sb
adds r1, #0x80
lsls r0, r3, #0xc
str r0, [r1]
b .L08025760
.L0802574A:
cmp r0, #7
bne .L080257B2
movs r0, #0x2d
strb r0, [r7]
mov r4, sb
adds r4, #0x80
lsls r0, r3, #0x10
movs r1, #0xc
bl __divsi3
str r0, [r4]
.L08025760:
mov r0, sb
adds r0, #0x84
strh r5, [r0]
b .L080257B2
.L08025768:
cmp r7, r8
beq .L080257B2
add r3, sp, #0x4c
ldr r1, [sp, #0x48]
ldr r0, [sp, #0x4c]
add r2, sp, #0x48
cmp r1, r0
bls .L0802577A
adds r2, r3, #0
.L0802577A:
ldr r0, [r2]
cmp r7, #1
beq .L0802579C
cmp r7, #1
bgt .L0802578A
cmp r7, #0
beq .L08025794
b .L080257B2
.L0802578A:
cmp r7, #2
beq .L080257A4
cmp r7, #3
beq .L080257AC
b .L080257B2
.L08025794:
ldr r1, [sp, #0x58]
adds r1, r1, r0
str r1, [sp, #0x58]
b .L080257B2
.L0802579C:
ldr r2, [sp, #0x58]
subs r2, r2, r0
str r2, [sp, #0x58]
b .L080257B2
.L080257A4:
ldr r5, [sp, #0x54]
subs r5, r5, r0
str r5, [sp, #0x54]
b .L080257B2
.L080257AC:
ldr r1, [sp, #0x54]
adds r1, r1, r0
str r1, [sp, #0x54]
.L080257B2:
ldr r2, [sp, #0x54]
lsls r0, r2, #0x10
mov r5, sb
str r0, [r5, #8]
ldr r1, [sp, #0x58]
lsls r0, r1, #0x10
str r0, [r5, #0xc]
.L080257C0:
add sp, #0x5c
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.syntax divided

    .align 2, 0
