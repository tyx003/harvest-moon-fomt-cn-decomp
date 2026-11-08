    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_0802AC38 ----
.syntax unified
.align 2, 0
.globl func_0802AC38
.thumb_func
func_0802AC38:
push {r4, r5, r6, lr}
sub sp, #0x1c
adds r4, r0, #0
ldr r1, [r4]
ldrh r6, [r4, #4]
ldr r2, [r1]
mov r0, sp
ldr r3, [r2, #0x34]
adds r2, r6, #0
bl _call_via_r3
mov r5, sp
ldr r1, [r4, #0x14]
add r0, sp, #0xc
ldr r2, [r1, #0xc]
adds r1, r4, #0
bl _call_via_r2
ldr r0, [sp, #0xc]
ldr r1, [sp, #0x10]
str r0, [sp, #0x14]
str r1, [sp, #0x18]
add r4, sp, #0x14
mov r0, sp
adds r1, r4, #0
bl func_080ABAA8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802AEE2
b .L0802B03E
.L0802AEE2:
adds r1, r6, #0
subs r1, #0x34
ldr r0, .L0802AF2C @ =0x000001FF
cmp r1, r0
bls .L0802AEEE
b .L0802B048
.L0802AEEE:
movs r1, #0
ldrsh r0, [r4, r1]
cmp r0, #0
bge .L0802AEF8
adds r0, #7
.L0802AEF8:
asrs r6, r0, #3
movs r1, #2
ldrsh r0, [r4, r1]
cmp r0, #0
bge .L0802AF04
adds r0, #7
.L0802AF04:
asrs r0, r0, #3
ldr r2, [sp]
ldrh r3, [r5, #8]
cmp r2, #0
beq .L0802AF30
cmp r6, r3
bhi .L0802AF30
ldrh r1, [r5, #0xa]
cmp r0, r1
bhi .L0802AF30
ldr r1, [sp, #4]
muls r0, r3, r0
adds r0, r0, r6
cmp r1, #0
beq .L0802AF26
adds r0, r1, r0
ldrb r0, [r0]
.L0802AF26:
lsls r0, r0, #2
adds r0, r2, r0
b .L0802AF32
.align 2, 0
.L0802AF2C: .4byte 0x000001FF
.L0802AF30:
movs r0, #0
.L0802AF32:
cmp r0, #0
beq .L0802AF42
ldr r0, [r0]
ldr r1, .L0802AF80 @ =0x0001FFFC
ands r0, r1
cmp r0, #0
beq .L0802AF42
b .L0802B03E
.L0802AF42:
movs r1, #0
ldrsh r0, [r4, r1]
cmp r0, #0
bge .L0802AF4C
adds r0, #7
.L0802AF4C:
asrs r6, r0, #3
movs r0, #6
ldrsh r1, [r4, r0]
subs r0, r1, #1
cmp r0, #0
bge .L0802AF5A
adds r0, r1, #6
.L0802AF5A:
asrs r0, r0, #3
ldr r2, [r5]
cmp r2, #0
beq .L0802AF84
cmp r6, r3
bhi .L0802AF84
ldrh r1, [r5, #0xa]
cmp r0, r1
bhi .L0802AF84
ldr r1, [r5, #4]
muls r0, r3, r0
adds r0, r0, r6
cmp r1, #0
beq .L0802AF7A
adds r0, r1, r0
ldrb r0, [r0]
.L0802AF7A:
lsls r0, r0, #2
adds r0, r2, r0
b .L0802AF86
.align 2, 0
.L0802AF80: .4byte 0x0001FFFC
.L0802AF84:
movs r0, #0
.L0802AF86:
cmp r0, #0
beq .L0802AF94
ldr r0, [r0]
ldr r1, .L0802AFD0 @ =0x0001FFFC
ands r0, r1
cmp r0, #0
bne .L0802B03E
.L0802AF94:
movs r0, #4
ldrsh r1, [r4, r0]
subs r0, r1, #1
cmp r0, #0
bge .L0802AFA0
adds r0, r1, #6
.L0802AFA0:
asrs r6, r0, #3
movs r1, #2
ldrsh r0, [r4, r1]
cmp r0, #0
bge .L0802AFAC
adds r0, #7
.L0802AFAC:
asrs r0, r0, #3
cmp r2, #0
beq .L0802AFD4
cmp r6, r3
bhi .L0802AFD4
ldrh r1, [r5, #0xa]
cmp r0, r1
bhi .L0802AFD4
ldr r1, [r5, #4]
muls r0, r3, r0
adds r0, r0, r6
cmp r1, #0
beq .L0802AFCA
adds r0, r1, r0
ldrb r0, [r0]
.L0802AFCA:
lsls r0, r0, #2
adds r0, r2, r0
b .L0802AFD6
.align 2, 0
.L0802AFD0: .4byte 0x0001FFFC
.L0802AFD4:
movs r0, #0
.L0802AFD6:
cmp r0, #0
beq .L0802AFE4
ldr r0, [r0]
ldr r1, .L0802B024 @ =0x0001FFFC
ands r0, r1
cmp r0, #0
bne .L0802B03E
.L0802AFE4:
movs r0, #4
ldrsh r1, [r4, r0]
subs r0, r1, #1
cmp r0, #0
bge .L0802AFF0
adds r0, r1, #6
.L0802AFF0:
asrs r6, r0, #3
movs r0, #6
ldrsh r1, [r4, r0]
subs r0, r1, #1
cmp r0, #0
bge .L0802AFFE
adds r0, r1, #6
.L0802AFFE:
asrs r0, r0, #3
adds r4, r2, #0
cmp r4, #0
beq .L0802B02E
cmp r6, r3
bhi .L0802B02E
ldrh r1, [r5, #0xa]
cmp r0, r1
bhi .L0802B02E
ldr r1, [r5, #4]
muls r0, r3, r0
adds r0, r0, r6
cmp r1, #0
beq .L0802B028
adds r0, r1, r0
ldrb r0, [r0]
lsls r0, r0, #2
adds r0, r4, r0
b .L0802B030
.align 2, 0
.L0802B024: .4byte 0x0001FFFC
.L0802B028:
lsls r0, r0, #2
adds r0, r2, r0
b .L0802B030
.L0802B02E:
movs r0, #0
.L0802B030:
cmp r0, #0
beq .L0802B048
ldr r0, [r0]
ldr r1, .L0802B044 @ =0x0001FFFC
ands r0, r1
cmp r0, #0
beq .L0802B048
.L0802B03E:
movs r0, #1
b .L0802B04A
.align 2, 0
.L0802B044: .4byte 0x0001FFFC
.L0802B048:
movs r0, #0
.L0802B04A:
add sp, #0x1c
pop {r4, r5, r6}
pop {r1}
bx r1
.align 2, 0
.syntax divided

    .align 2, 0
