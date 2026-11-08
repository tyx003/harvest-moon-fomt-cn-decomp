    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_0802BD78 ----
.syntax unified
.align 2, 0
.globl func_0802BD78
.thumb_func
func_0802BD78:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x6c
adds r6, r0, #0
mov r8, r1
ldr r4, [r6]
ldrh r0, [r4, #4]
str r0, [sp, #0x44]
ldr r1, [r4]
mov sb, r1
adds r0, r6, #0
adds r0, #0x44
ldrb r0, [r0]
str r0, [sp, #0x48]
ldr r2, [r4, #8]
str r2, [sp, #0x68]
asrs r1, r2, #0x10
ldr r0, [r4, #0xc]
str r0, [sp, #0x4c]
asrs r2, r0, #0x10
add r5, sp, #0x34
mov r3, r8
ldr r0, [r3]
ldr r3, [r3, #8]
str r0, [sp, #0x34]
str r3, [r5, #4]
ldr r0, [sp, #0x44]
bl func_08032694
str r0, [sp, #0x50]
adds r0, r6, #0
adds r0, #0x8b
add r7, sp, #0x50
ldrb r7, [r7]
strb r7, [r0]
adds r4, #0x38
mov sl, r4
movs r1, #0
ldrb r0, [r4]
cmp r0, #1
bne .L0802C03E
movs r1, #1
.L0802C03E:
cmp r1, #0
bne .L0802C044
b .L0802C18C
.L0802C044:
mov r1, sl
ldr r0, [r1, #4]
ldr r2, [sp, #0x68]
adds r0, r2, r0
asrs r0, r0, #0x10
mov r3, r8
movs r7, #0xc
ldrsh r1, [r3, r7]
subs r0, r0, r1
str r0, [sp, #0x54]
mov r1, sl
ldr r0, [r1, #8]
ldr r2, [sp, #0x4c]
adds r4, r2, r0
asrs r1, r4, #0x10
movs r7, #0xe
ldrsh r0, [r3, r7]
subs r7, r1, r0
movs r0, #0x80
lsls r0, r0, #8
subs r0, r0, r1
str r0, [sp, #0x58]
movs r1, #0
mov r2, sl
ldrb r0, [r2, #1]
cmp r0, #1
bne .L0802C07C
movs r1, #1
.L0802C07C:
cmp r1, #0
beq .L0802C09C
mov r3, sb
ldr r0, [r3]
ldr r1, [r0, #0x58]
mov r0, sb
bl _call_via_r1
mov r2, r8
ldr r1, [r2, #8]
movs r2, #0
str r2, [sp]
ldr r2, [sp, #0x54]
adds r3, r7, #0
bl func_0803ABEC
.L0802C09C:
mov r3, sl
ldr r0, [r3, #0x14]
subs r0, r4, r0
asrs r0, r0, #0x10
mov r7, r8
movs r2, #0xe
ldrsh r1, [r7, r2]
subs r0, r0, r1
str r0, [sp, #0x5c]
ldr r3, [sp, #0x44]
cmp r3, #8
bgt .L0802C0C0
movs r0, #1
ldr r7, [sp, #0x50]
cmp r7, #1
beq .L0802C0C2
movs r0, #2
b .L0802C0C2
.L0802C0C0:
movs r0, #1
.L0802C0C2:
adds r5, r6, #0
adds r5, #0x8c
mov r1, sp
adds r1, #0x34
str r1, [sp, #0x60]
lsls r4, r0, #2
orrs r4, r0
lsls r1, r0, #4
orrs r4, r1
lsls r0, r0, #6
orrs r4, r0
adds r0, r6, #0
adds r0, #0xb4
ldr r1, [r0]
ldr r3, [r1]
ldrh r2, [r0, #0xc]
adds r0, #4
lsls r2, r2, #2
ldr r0, [r0]
adds r0, r0, r2
ldrh r2, [r0]
add r0, sp, #0x14
ldr r3, [r3, #0x10]
bl _call_via_r3
add r7, sp, #0x14
ldr r2, [sp, #0x60]
ldr r2, [r2, #4]
mov ip, r2
ldr r2, [r5]
adds r0, r6, #0
adds r0, #0x90
ldr r1, [r0, #4]
rsbs r0, r1, #0
orrs r0, r1
cmp r0, #0
bge .L0802C134
ldrh r0, [r5, #0xc]
adds r1, r6, #0
adds r1, #0x9c
ldr r3, [sp, #0x58]
str r3, [sp]
adds r3, r7, #0
str r3, [sp, #4]
str r2, [sp, #8]
str r0, [sp, #0xc]
str r1, [sp, #0x10]
mov r0, ip
ldr r1, [sp, #0x54]
ldr r2, [sp, #0x5c]
adds r3, r4, #0
ldr r4, .L0802C130 @ =func_030004DC
bl _call_via_r4
b .L0802C136
.align 2, 0
.L0802C130: .4byte func_030004DC
.L0802C134:
movs r0, #0
.L0802C136:
cmp r0, #0
beq .L0802C18C
adds r0, r5, #0
adds r0, #0x3c
ldrb r1, [r0]
str r0, [sp, #0x64]
cmp r1, #0
beq .L0802C18C
ldr r0, [sp, #0x60]
ldr r1, [r0]
adds r2, r7, #0
adds r2, #8
adds r0, r5, #0
bl func_080A4244
adds r0, r5, #0
adds r0, #0x3d
ldrb r0, [r0]
cmp r0, #0
beq .L0802C16C
adds r1, r7, #0
adds r1, #0x10
adds r0, r5, #0
movs r2, #1
bl func_080A437C
b .L0802C186
.L0802C16C:
adds r4, r5, #0
adds r4, #0x3e
ldrb r0, [r4]
cmp r0, #0
bne .L0802C186
adds r1, r7, #0
adds r1, #0x10
adds r0, r5, #0
movs r2, #1
bl func_080A437C
movs r0, #1
strb r0, [r4]
.L0802C186:
movs r0, #0
ldr r1, [sp, #0x64]
strb r0, [r1]
.L0802C18C:
adds r0, r6, #0
mov r1, r8
bl func_08032424
ldr r2, [sp, #0x48]
cmp r2, #0
beq .L0802C1FC
movs r1, #0
mov r3, sl
ldrb r0, [r3]
cmp r0, #1
bne .L0802C1A6
movs r1, #1
.L0802C1A6:
cmp r1, #0
bne .L0802C1FC
adds r5, r6, #0
adds r5, #0xcc
ldrh r1, [r5]
ldr r0, .L0802C20C @ =0x0000FFFF
cmp r1, r0
beq .L0802C1FC
mov r7, sb
ldr r0, [r7]
ldr r1, [r0, #0x64]
mov r0, sb
bl _call_via_r1
adds r4, r0, #0
ldrh r2, [r5]
ldr r5, [r4]
add r0, sp, #0x3c
ldr r3, [r5, #0xc]
adds r1, r4, #0
bl _call_via_r3
ldr r0, [sp, #0x3c]
ldrh r2, [r0]
add r0, sp, #0x14
ldr r3, [r5, #0x10]
adds r1, r4, #0
bl _call_via_r3
ldr r0, [r7]
ldr r2, [r0, #0x48]
mov r0, sb
movs r1, #2
bl _call_via_r2
adds r2, r0, #0
ldr r0, [r7]
ldr r1, [sp, #0x24]
ldr r4, [r0, #0x54]
mov r0, sb
movs r3, #1
bl _call_via_r4
.L0802C1FC:
add sp, #0x6c
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.align 2, 0
.L0802C20C: .4byte 0x0000FFFF
.syntax divided

    @ ---- func_0802BFA4 ----
.syntax unified
.align 2, 0
.globl func_0802BFA4
.thumb_func
func_0802BFA4:
push {r4, lr}
adds r4, r0, #0
movs r0, #0x5c
bl __builtin_new
adds r1, r4, #0
bl func_0802B754
pop {r4}
pop {r1}
bx r1
.align 2, 0
.L0802C228:
.byte 0x30, 0xB5, 0x05, 0x1C, 0x0C, 0x1C, 0x28, 0x68
.byte 0x00, 0x68, 0x01, 0x68, 0x49, 0x6E, 0xA7, 0xF0, 0x7D, 0xF8, 0x01, 0x1C, 0x28, 0x1C, 0xB4, 0x30
.byte 0x22, 0x1C, 0x32, 0xF0, 0xDD, 0xFA, 0x28, 0x1C, 0xC8, 0x30, 0x00, 0x22, 0x01, 0x21, 0x01, 0x70
.byte 0x02, 0x30, 0x02, 0x70, 0x01, 0x30, 0x01, 0x70, 0x01, 0x30, 0x04, 0x80, 0x30, 0xBC, 0x01, 0xBC
.byte 0x00, 0x47, 0x00, 0x00, 0x30, 0xB5, 0x05, 0x1C, 0x0C, 0x1C, 0x28, 0x68, 0x00, 0x68, 0x01, 0x68
.byte 0x89, 0x6E, 0xA7, 0xF0, 0x5F, 0xF8, 0x01, 0x1C, 0x28, 0x1C, 0xB4, 0x30, 0x22, 0x1C, 0x32, 0xF0
.byte 0xBF, 0xFA, 0x28, 0x1C, 0xC8, 0x30, 0x00, 0x22, 0x01, 0x21, 0x01, 0x70, 0x02, 0x30, 0x02, 0x70
.byte 0x01, 0x30, 0x01, 0x70, 0x30, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x30, 0xB5, 0x05, 0x1C
.byte 0x0C, 0x1C, 0x28, 0x68, 0x00, 0x68, 0x01, 0x68, 0x49, 0x6E, 0xA7, 0xF0, 0x43, 0xF8, 0x01, 0x1C
.byte 0x28, 0x1C, 0xB4, 0x30, 0x22, 0x1C, 0x32, 0xF0, 0xA3, 0xFA, 0x28, 0x1C, 0xC8, 0x30, 0x00, 0x22
.byte 0x01, 0x21, 0x01, 0x70, 0x02, 0x30, 0x02, 0x70, 0x01, 0x30, 0x01, 0x70, 0x30, 0xBC, 0x01, 0xBC
.byte 0x00, 0x47, 0x00, 0x00, 0x54, 0x30, 0x00, 0x78, 0x70, 0x47, 0x00, 0x00
.syntax divided

    .align 2, 0
