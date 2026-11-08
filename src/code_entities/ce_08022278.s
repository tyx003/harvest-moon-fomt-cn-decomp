    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_08022278 ----
.syntax unified
.align 2, 0
.globl func_08022278
.thumb_func
func_08022278:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0x74
mov sb, r0
ldr r7, [r0, #0x34]
ldr r0, [r0]
mov r8, r0
mov r2, sb
ldrh r2, [r2, #4]
str r2, [sp, #0x64]
cmp r2, #2
bne .L080225A6
ldrb r0, [r1, #4]
cmp r0, #0
beq .L080225A6
adds r0, r7, #0
bl GetCurrentOutdoorMinutes__C9Livestock
adds r5, r0, #0
adds r0, r7, #0
movs r1, #1
bl AddOutdoorMinutes__9LivestockUi
adds r0, r7, #0
bl GetCurrentOutdoorMinutes__C9Livestock
adds r4, r0, #0
cmp r5, #0xb3
bhi .L08022552
cmp r4, #0xb3
bls .L08022552
mov r3, r8
ldr r0, [r3]
movs r6, #0xa2
lsls r6, r6, #1
adds r0, r0, r6
ldr r1, [r0]
mov r0, r8
bl _call_via_r1
ldr r0, [r0]
cmp r0, #0
beq .L08022552
adds r0, r7, #0
bl IsUnhappy__C9Livestock
lsls r0, r0, #0x18
cmp r0, #0
bne .L08022552
adds r0, r7, #0
bl SetUnhappy__9Livestock
.L08022552:
cmp r5, #0xef
bhi .L08022560
cmp r4, #0xef
bls .L08022560
adds r0, r7, #0
bl SetFed__7Chicken
.L08022560:
ldr r0, .L08022670 @ =0x0000012B
cmp r5, r0
bhi .L080225A6
cmp r4, r0
bls .L080225A6
mov r1, r8
ldr r0, [r1]
movs r2, #0xa2
lsls r2, r2, #1
adds r0, r0, r2
ldr r1, [r0]
mov r0, r8
bl _call_via_r1
ldr r0, [r0]
cmp r0, #0
bne .L080225A6
adds r0, r7, #0
bl IsUnhappy__C9Livestock
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802259E
movs r0, #0x64
bl func_080AB1C0
cmp r0, #0x1d
bhi .L0802259E
adds r0, r7, #0
bl ResetUnhappy__9Livestock
.L0802259E:
adds r0, r7, #0
movs r1, #1
bl AddAffection__6Animali
.L080225A6:
mov r3, r8
ldr r1, [r3]
add r0, sp, #8
ldr r3, [r1, #0x34]
mov r1, r8
ldr r2, [sp, #0x64]
bl _call_via_r3
mov r6, sb
ldr r1, [r6, #0x14]
add r0, sp, #0x48
ldr r2, [r1, #0xc]
mov r1, sb
bl _call_via_r2
ldr r0, [sp, #0x48]
ldr r1, [sp, #0x4c]
str r0, [sp, #0x6c]
str r1, [sp, #0x70]
add r4, sp, #0x14
movs r1, #0x10
mov sl, r1
movs r5, #0
movs r1, #0x11
str r1, [sp, #0x14]
movs r0, #0x11
rsbs r0, r0, #0
str r0, [r4, #4]
str r0, [r4, #8]
str r1, [r4, #0xc]
add r1, sp, #0x28
add r0, sp, #8
ldm r0!, {r2, r3, r6}
stm r1!, {r2, r3, r6}
ldr r0, [sp, #0x6c]
ldr r1, [sp, #0x70]
str r0, [sp, #0x34]
str r1, [sp, #0x38]
mov r1, sl
str r1, [r4, #0x28]
str r5, [r4, #0x2c]
str r5, [r4, #0x30]
mov r2, r8
ldr r0, [r2]
ldr r2, [r0, #0x40]
mov r0, r8
movs r1, #0
bl _call_via_r2
adds r6, r0, #0
mov r3, r8
ldr r0, [r3]
ldr r2, [r0, #0x40]
mov r0, r8
movs r1, #0x4a
bl _call_via_r2
adds r5, r0, #0
cmp r6, #0
beq .L0802263E
ldrh r0, [r6, #4]
ldr r1, [sp, #0x64]
cmp r0, r1
bne .L0802263E
ldr r1, [r6, #0x14]
add r4, sp, #0x50
adds r0, r4, #0
ldr r2, [r1, #0xc]
adds r1, r6, #0
bl _call_via_r2
add r0, sp, #0x14
adds r1, r4, #0
movs r2, #0
bl func_080AB4C8
.L0802263E:
cmp r5, #0
beq .L08022662
ldrh r0, [r5, #4]
ldr r2, [sp, #0x64]
cmp r0, r2
bne .L08022662
ldr r1, [r5, #0x14]
add r4, sp, #0x58
adds r0, r4, #0
ldr r2, [r1, #0xc]
adds r1, r5, #0
bl _call_via_r2
add r0, sp, #0x14
adds r1, r4, #0
movs r2, #0
bl func_080AB4C8
.L08022662:
ldr r0, [r7, #0x24]
cmp r0, #0
beq .L08022674
cmp r0, #1
bne .L0802266E
b .L080227B4
.L0802266E:
b .L08022894
.align 2, 0
.L08022670: .4byte 0x0000012B
.L08022674:
movs r3, #0x28
adds r3, r3, r7
mov sl, r3
ldrh r4, [r7, #0x28]
cmp r4, #0
beq .L08022706
mov r6, sb
ldr r5, [r6, #0x18]
ldr r6, [r6, #0x1c]
movs r7, #0
cmp r5, #0
bge .L080226A4
ldr r1, [sp, #0x1c]
ldr r0, [sp, #0x3c]
cmn r1, r0
bge .L0802269C
add r0, sp, #0x14
bl func_080AB380
ldr r1, [sp, #0x1c]
.L0802269C:
movs r0, #0x10
rsbs r0, r0, #0
cmp r1, r0
bgt .L080226F8
.L080226A4:
cmp r5, #0
ble .L080226C0
ldr r1, [sp, #0x20]
ldr r0, [sp, #0x3c]
cmp r1, r0
ble .L080226BA
add r0, sp, #0x14
bl func_080AB3FC
ldr r0, [sp, #0x20]
b .L080226BC
.L080226BA:
adds r0, r1, #0
.L080226BC:
cmp r0, #0xf
ble .L080226F8
.L080226C0:
cmp r6, #0
bge .L080226DC
ldr r1, [sp, #0x18]
ldr r0, [sp, #0x3c]
cmn r1, r0
bge .L080226D4
add r0, sp, #0x14
bl func_080AB308
ldr r1, [sp, #0x18]
.L080226D4:
movs r0, #0x10
rsbs r0, r0, #0
cmp r1, r0
bgt .L080226F8
.L080226DC:
cmp r6, #0
ble .L080226FA
ldr r1, [sp, #0x14]
ldr r0, [sp, #0x3c]
cmp r1, r0
ble .L080226F2
add r0, sp, #0x14
bl func_080AB294
ldr r0, [sp, #0x14]
b .L080226F4
.L080226F2:
adds r0, r1, #0
.L080226F4:
cmp r0, #0xf
bgt .L080226FA
.L080226F8:
movs r7, #1
.L080226FA:
cmp r7, #0
beq .L08022702
movs r4, #0
b .L080227AA
.L08022702:
subs r4, #1
b .L080227AA
.L08022706:
mov r0, sb
bl func_0801FEC4
lsls r0, r0, #0x18
cmp r0, #0
beq .L080227AA
mov r1, r8
ldr r0, [r1]
movs r2, #0xa2
lsls r2, r2, #1
adds r0, r0, r2
ldr r1, [r0]
mov r0, r8
bl _call_via_r1
ldrb r0, [r0, #0xa]
lsls r0, r0, #0x1b
lsrs r0, r0, #0x1b
movs r6, #0
subs r0, #6
cmp r0, #0xe
bls .L08022734
movs r6, #1
.L08022734:
adds r0, r7, #0
bl GetGrowthStage__C7Chicken
adds r5, r0, #0
adds r0, r7, #0
bl IsSick__C9Livestock
lsls r4, r6, #2
adds r4, r4, r6
lsls r4, r4, #4
lsls r1, r5, #2
adds r1, r1, r5
lsls r1, r1, #3
ldr r2, .L080227B0 @ =gUnk_080F09C8
adds r1, r1, r2
adds r4, r4, r1
lsls r0, r0, #0x18
lsrs r0, r0, #0x18
lsls r1, r0, #2
adds r1, r1, r0
lsls r1, r1, #2
adds r4, r4, r1
adds r0, r4, #0
movs r1, #5
bl func_080AB264
adds r6, r0, #0
lsls r0, r6, #2
adds r4, r4, r0
movs r5, #0x3c
ldrb r0, [r4, #2]
muls r0, r5, r0
bl func_080AB1C0
ldrb r1, [r4, #1]
muls r1, r5, r1
adds r4, r1, r0
mov r0, sb
adds r0, #0x20
ldrb r5, [r0]
movs r0, #4
bl func_080AB1C0
adds r1, r0, #0
cmp r1, #0
beq .L0802279C
cmp r1, #3
beq .L0802279C
adds r0, r5, #0
bl func_080AB1DC
adds r5, r0, #0
.L0802279C:
mov r0, sb
adds r1, r6, #0
adds r2, r5, #0
bl func_08022648
mov r3, sl
strb r6, [r3, #2]
.L080227AA:
mov r6, sl
strh r4, [r6]
b .L08022894
.align 2, 0
.L080227B0: .4byte gUnk_080F09C8
.L080227B4:
adds r0, r7, #0
adds r0, #0x28
str r0, [sp, #0x68]
ldrh r1, [r7, #0x28]
mov sl, r1
cmp r1, #0
beq .L080227C8
movs r2, #1
rsbs r2, r2, #0
add sl, r2
.L080227C8:
ldr r1, [r7, #0x28]
lsls r0, r1, #9
lsrs r5, r0, #0x19
cmp r5, #0
beq .L080227D4
subs r5, #1
.L080227D4:
ldr r3, [sp, #0x68]
ldrb r4, [r3, #3]
cmp r4, #0
beq .L080227DE
subs r4, #1
.L080227DE:
mov r0, sl
cmp r0, #0
beq .L08022868
lsls r0, r1, #8
cmp r0, #0
bge .L080227FC
mov r1, r8
ldr r0, [r1]
ldr r2, [r0, #0x40]
mov r0, r8
movs r1, #0x2d
bl _call_via_r2
adds r1, r0, #0
b .L080227FE
.L080227FC:
adds r1, r6, #0
.L080227FE:
cmp r1, #0
beq .L08022868
ldrh r0, [r1, #4]
ldr r2, [sp, #0x64]
cmp r0, r2
bne .L08022868
cmp r4, #0
bne .L0802284E
mov r3, sb
movs r0, #0xa
ldrsh r6, [r3, r0]
movs r2, #0xe
ldrsh r4, [r3, r2]
movs r3, #0xa
ldrsh r2, [r1, r3]
movs r0, #0xe
ldrsh r3, [r1, r0]
movs r7, #1
cmp r5, #0
beq .L08022828
movs r7, #4
.L08022828:
mov r0, sb
adds r0, #0x20
ldrb r0, [r0]
add r1, sp, #0x14
str r1, [sp]
str r0, [sp, #4]
adds r0, r6, #0
adds r1, r4, #0
bl func_080AB890
adds r2, r0, #0
mov r0, sb
adds r1, r7, #0
bl func_08022648
movs r0, #0x1e
bl func_080AB1C0
adds r4, r0, #1
.L0802284E:
mov r3, sl
ldr r2, [sp, #0x68]
strh r3, [r2]
movs r0, #0x7f
ands r5, r0
ldrb r1, [r2, #2]
movs r0, #0x80
rsbs r0, r0, #0
ands r0, r1
orrs r0, r5
strb r0, [r2, #2]
strb r4, [r2, #3]
b .L08022894
.L08022868:
ldr r1, .L080228AC @ =0xFFFF0000
ldr r0, [sp, #0x60]
ands r0, r1
movs r1, #0xb4
orrs r0, r1
ldr r1, .L080228B0 @ =0xFF00FFFF
ands r0, r1
str r0, [sp, #0x60]
add r1, sp, #0x60
adds r0, r7, #0
bl method_0809BD20__7ChickenPC15UnkBarnAnimal2C
mov r0, sb
bl func_080226E4
adds r1, r0, #0
mov r0, sb
adds r0, #0x20
ldrb r2, [r0]
mov r0, sb
bl func_08022648
.L08022894:
mov r0, sb
add r1, sp, #0x14
bl func_0801FF04
add sp, #0x74
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.align 2, 0
.L080228AC: .4byte 0xFFFF0000
.L080228B0: .4byte 0xFF00FFFF
.syntax divided

    .align 2, 0
