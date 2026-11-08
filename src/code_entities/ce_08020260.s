    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_08020260 ----
.syntax unified
.align 2, 0
.globl func_08020260
.thumb_func
func_08020260:
push {r4, r5, r6, r7, lr}
mov r7, sl
mov r6, sb
mov r5, r8
push {r5, r6, r7}
sub sp, #0xfc
adds r6, r0, #0
ldr r0, [r6]
str r0, [sp, #0xd8]
ldr r1, [r6, #0x34]
mov sl, r1
mov r0, sl
bl GetGrowthStage__C3Dog
adds r5, r0, #0
ldrh r2, [r6, #4]
str r2, [sp, #0xdc]
ldr r3, [sp, #0xd8]
ldr r1, [r3]
add r0, sp, #8
ldr r3, [r1, #0x34]
ldr r1, [sp, #0xd8]
bl _call_via_r3
ldr r1, [r6, #0x14]
add r4, sp, #0x7c
adds r0, r4, #0
ldr r2, [r1, #0xc]
adds r1, r6, #0
bl _call_via_r2
movs r1, #0
movs r0, #0
mov r8, r4
ldr r4, [sp, #0xdc]
cmp r4, #8
bgt .L08020518
movs r0, #1
.L08020518:
cmp r0, #0
beq .L08020522
cmp r5, #1
bne .L08020522
movs r1, #1
.L08020522:
adds r2, r1, #0
cmp r2, #0
beq .L0802053C
mov r7, r8
movs r1, #4
ldrsh r0, [r7, r1]
add r1, sp, #0x7c
movs r3, #0
ldrsh r1, [r1, r3]
subs r0, r0, r1
adds r0, #0x10
str r0, [sp, #0xe0]
b .L08020540
.L0802053C:
movs r4, #0
str r4, [sp, #0xe0]
.L08020540:
cmp r2, #0
beq .L08020556
mov r7, r8
movs r1, #6
ldrsh r0, [r7, r1]
movs r2, #2
ldrsh r1, [r7, r2]
subs r0, r0, r1
adds r0, #0x10
str r0, [sp, #0xe4]
b .L0802055A
.L08020556:
movs r3, #0
str r3, [sp, #0xe4]
.L0802055A:
add r4, sp, #0x14
movs r7, #0x21
str r7, [sp, #0x14]
movs r0, #0x21
rsbs r0, r0, #0
str r0, [r4, #4]
str r0, [r4, #8]
str r7, [r4, #0xc]
add r1, sp, #0x28
add r0, sp, #8
ldm r0!, {r2, r3, r7}
stm r1!, {r2, r3, r7}
ldr r0, [sp, #0x7c]
ldr r1, [sp, #0x80]
str r0, [sp, #0x34]
str r1, [sp, #0x38]
movs r0, #0x20
str r0, [r4, #0x28]
ldr r1, [sp, #0xe0]
str r1, [sp, #0x40]
ldr r2, [sp, #0xe4]
str r2, [sp, #0x44]
ldr r3, [sp, #0xd8]
ldr r0, [r3]
ldr r2, [r0, #0x40]
adds r0, r3, #0
movs r1, #0
bl _call_via_r2
mov sb, r0
ldr r7, [sp, #0xd8]
ldr r0, [r7]
ldr r2, [r0, #0x40]
adds r0, r7, #0
movs r1, #0x4a
bl _call_via_r2
adds r7, r0, #0
movs r0, #0
str r0, [sp, #0xe8]
adds r0, r6, #0
adds r0, #0x40
ldrb r1, [r0]
str r0, [sp, #0xf8]
cmp r1, #0
bne .L080205B8
b .L080206EE
.L080205B8:
movs r1, #0
ldrh r0, [r6, #0x24]
cmp r0, #0
bne .L080205C2
movs r1, #1
.L080205C2:
cmp r1, #0
bne .L080205C8
b .L080206EE
.L080205C8:
add r1, sp, #0xe8
ldrb r2, [r1]
ldr r1, [sp, #0xf8]
strb r2, [r1]
movs r2, #0x3c
ldrsh r0, [r6, r2]
lsls r0, r0, #0x10
str r0, [r6, #8]
movs r3, #0x3e
ldrsh r0, [r6, r3]
lsls r0, r0, #0x10
str r0, [r6, #0xc]
ldr r1, [r6, #0x14]
add r4, sp, #0x84
adds r0, r4, #0
ldr r2, [r1, #0xc]
adds r1, r6, #0
bl _call_via_r2
ldr r0, [r4]
ldr r1, [r4, #4]
str r0, [sp, #0x7c]
str r1, [sp, #0x80]
mov r4, r8
movs r0, #4
ldrsh r5, [r4, r0]
movs r1, #0
ldrsh r0, [r4, r1]
subs r5, r5, r0
adds r5, #0x10
mov ip, r5
movs r2, #6
ldrsh r4, [r4, r2]
mov r3, r8
movs r5, #2
ldrsh r0, [r3, r5]
subs r4, r4, r0
adds r4, #0x10
mov r8, r4
add r1, sp, #0x48
movs r0, #0x21
str r0, [sp, #0x48]
movs r2, #0x21
rsbs r2, r2, #0
str r2, [r1, #4]
str r2, [r1, #8]
str r0, [r1, #0xc]
add r2, sp, #0x5c
add r0, sp, #8
ldm r0!, {r3, r4, r5}
stm r2!, {r3, r4, r5}
ldr r2, [sp, #0x7c]
ldr r3, [sp, #0x80]
str r2, [sp, #0x68]
str r3, [sp, #0x6c]
movs r0, #0x20
str r0, [r1, #0x28]
mov r2, ip
str r2, [sp, #0x74]
mov r3, r8
str r3, [sp, #0x78]
add r0, sp, #0x14
movs r2, #0x34
bl memcpy
mov r4, sb
cmp r4, #0
beq .L08020670
ldrh r0, [r4, #4]
ldr r5, [sp, #0xdc]
cmp r0, r5
bne .L08020670
ldr r1, [r4, #0x14]
add r4, sp, #0x8c
adds r0, r4, #0
ldr r2, [r1, #0xc]
mov r1, sb
bl _call_via_r2
add r0, sp, #0x14
adds r1, r4, #0
movs r2, #1
bl func_080AB4C8
.L08020670:
cmp r7, #0
beq .L08020694
ldrh r0, [r7, #4]
ldr r1, [sp, #0xdc]
cmp r0, r1
bne .L08020694
ldr r1, [r7, #0x14]
add r4, sp, #0x94
adds r0, r4, #0
ldr r2, [r1, #0xc]
adds r1, r7, #0
bl _call_via_r2
add r0, sp, #0x14
adds r1, r4, #0
movs r2, #0
bl func_080AB4C8
.L08020694:
adds r0, r6, #0
bl func_08020FF8
adds r1, r0, #0
adds r4, r6, #0
adds r4, #0x20
ldrb r2, [r4]
adds r0, r6, #0
bl func_08020F78
mov r2, sl
ldr r0, [r2, #0x20]
cmp r0, #5
beq .L080206B4
bl .L080210A0
.L080206B4:
ldr r3, [sp, #0xe8]
cmp r3, #0
bne .L080206D2
ldr r5, [sp, #0xd8]
ldr r0, [r5]
ldr r2, [r0, #0x40]
adds r0, r5, #0
movs r1, #0x4b
bl _call_via_r2
str r0, [sp, #0xe8]
cmp r0, #0
bne .L080206D2
bl .L080210A0
.L080206D2:
ldr r7, [sp, #0xe8]
ldrh r0, [r7, #4]
ldr r1, [sp, #0xdc]
cmp r0, r1
beq .L080206E0
bl .L080210A0
.L080206E0:
ldrh r1, [r6, #0x22]
ldrb r2, [r4]
adds r0, r7, #0
bl func_0803812C
bl .L080210A0
.L080206EE:
mov r2, sb
cmp r2, #0
beq .L08020714
ldrh r0, [r2, #4]
ldr r3, [sp, #0xdc]
cmp r0, r3
bne .L08020714
ldr r1, [r2, #0x14]
add r4, sp, #0x9c
adds r0, r4, #0
ldr r2, [r1, #0xc]
mov r1, sb
bl _call_via_r2
add r0, sp, #0x14
adds r1, r4, #0
movs r2, #1
bl func_080AB4C8
.L08020714:
cmp r7, #0
beq .L08020738
ldrh r0, [r7, #4]
ldr r4, [sp, #0xdc]
cmp r0, r4
bne .L08020738
ldr r1, [r7, #0x14]
add r4, sp, #0xa4
adds r0, r4, #0
ldr r2, [r1, #0xc]
adds r1, r7, #0
bl _call_via_r2
add r0, sp, #0x14
adds r1, r4, #0
movs r2, #0
bl func_080AB4C8
.L08020738:
ldr r7, [sp, #0xf8]
ldrb r0, [r7]
cmp r0, #0
beq .L08020742
b .L0802089A
.L08020742:
cmp r5, #1
beq .L08020748
b .L0802089A
.L08020748:
movs r1, #0xa
ldrsh r0, [r6, r1]
str r0, [sp, #0xec]
movs r3, #0xe
ldrsh r2, [r6, r3]
str r2, [sp, #0xf0]
ldr r4, [r6, #0x18]
mov r8, r4
ldr r7, [r6, #0x1c]
adds r4, r0, #0
adds r5, r2, #0
cmp r7, #0
ble .L08020794
ldr r1, [sp, #0x14]
ldr r0, [sp, #0x3c]
cmp r1, r0
ble .L08020774
add r0, sp, #0x14
bl func_080AB294
ldr r0, [sp, #0x14]
b .L08020776
.L08020774:
adds r0, r1, #0
.L08020776:
cmp r0, #0
bne .L08020794
ldr r1, [sp, #0x14]
ldr r0, [sp, #0x3c]
cmp r1, r0
ble .L08020788
add r0, sp, #0x14
bl func_080AB294
.L08020788:
add r1, sp, #0x24
ldrb r0, [r1]
cmp r0, #0
beq .L08020794
ldr r2, [sp, #0xe4]
adds r5, r5, r2
.L08020794:
cmp r7, #0
bge .L080207CC
ldr r1, [sp, #0x18]
ldr r0, [sp, #0x3c]
cmn r1, r0
bge .L080207AA
add r0, sp, #0x14
bl func_080AB308
ldr r0, [sp, #0x18]
b .L080207AC
.L080207AA:
adds r0, r1, #0
.L080207AC:
cmp r0, #0
bne .L080207CC
ldr r1, [sp, #0x3c]
ldr r0, [sp, #0x18]
cmn r0, r1
bge .L080207BE
add r0, sp, #0x14
bl func_080AB308
.L080207BE:
movs r3, #0x25
add r3, sp
ldrb r0, [r3]
cmp r0, #0
beq .L080207CC
ldr r7, [sp, #0xe4]
subs r5, r5, r7
.L080207CC:
mov r0, r8
cmp r0, #0
bge .L08020806
ldr r1, [sp, #0x1c]
ldr r0, [sp, #0x3c]
cmn r1, r0
bge .L080207E4
add r0, sp, #0x14
bl func_080AB380
ldr r0, [sp, #0x1c]
b .L080207E6
.L080207E4:
adds r0, r1, #0
.L080207E6:
cmp r0, #0
bne .L08020806
ldr r1, [sp, #0x3c]
ldr r0, [sp, #0x1c]
cmn r0, r1
bge .L080207F8
add r0, sp, #0x14
bl func_080AB380
.L080207F8:
movs r1, #0x26
add r1, sp
ldrb r0, [r1]
cmp r0, #0
beq .L08020806
ldr r2, [sp, #0xe0]
subs r4, r4, r2
.L08020806:
mov r3, r8
cmp r3, #0
ble .L08020840
ldr r1, [sp, #0x20]
ldr r0, [sp, #0x3c]
cmp r1, r0
ble .L0802081E
add r0, sp, #0x14
bl func_080AB3FC
ldr r0, [sp, #0x20]
b .L08020820
.L0802081E:
adds r0, r1, #0
.L08020820:
cmp r0, #0
bne .L08020840
ldr r1, [sp, #0x20]
ldr r0, [sp, #0x3c]
cmp r1, r0
ble .L08020832
add r0, sp, #0x14
bl func_080AB3FC
.L08020832:
movs r7, #0x27
add r7, sp
ldrb r0, [r7]
cmp r0, #0
beq .L08020840
ldr r0, [sp, #0xe0]
adds r4, r4, r0
.L08020840:
ldr r1, [sp, #0xec]
cmp r4, r1
bne .L0802084C
ldr r2, [sp, #0xf0]
cmp r5, r2
beq .L0802089A
.L0802084C:
strh r4, [r6, #0x3c]
strh r5, [r6, #0x3e]
movs r0, #1
ldr r3, [sp, #0xf8]
strb r0, [r3]
adds r4, r6, #0
adds r4, #0x20
ldrb r2, [r4]
adds r0, r6, #0
movs r1, #0xc
bl func_08020F78
mov r5, sl
ldr r0, [r5, #0x20]
cmp r0, #5
bne .L0802089A
ldr r7, [sp, #0xe8]
cmp r7, #0
bne .L08020886
ldr r1, [sp, #0xd8]
ldr r0, [r1]
ldr r2, [r0, #0x40]
adds r0, r1, #0
movs r1, #0x4b
bl _call_via_r2
str r0, [sp, #0xe8]
cmp r0, #0
beq .L0802089A
.L08020886:
ldr r2, [sp, #0xe8]
ldrh r0, [r2, #4]
ldr r3, [sp, #0xdc]
cmp r0, r3
bne .L0802089A
ldrh r1, [r6, #0x22]
ldrb r2, [r4]
ldr r0, [sp, #0xe8]
bl func_0803812C
.L0802089A:
mov r4, sl
ldr r0, [r4, #0x20]
cmp r0, #6
bls .L080208A6
bl .L080210A0
.L080208A6:
lsls r0, r0, #2
ldr r1, .L080208B0 @ =.L080208B4
adds r0, r0, r1
ldr r0, [r0]
mov pc, r0
.align 2, 0
.L080208B0: .4byte .L080208B4
.L080208B4: @ jump table
.4byte .L080208D0 @ case 0
.4byte .L08020A54 @ case 1
.4byte .L08020B38 @ case 2
.4byte .L08020C14 @ case 3
.4byte .L08020D38 @ case 4
.4byte .L08020DE4 @ case 5
.4byte .L08020F0C @ case 6
.L080208D0:
movs r5, #0x24
add r5, sl
mov sb, r5
mov r7, sl
ldrh r4, [r7, #0x24]
cmp r4, #0
beq .L08020968
ldr r5, [r6, #0x18]
ldr r7, [r6, #0x1c]
movs r0, #0
mov r8, r0
cmp r5, #0
bge .L08020902
ldr r1, [sp, #0x1c]
ldr r0, [sp, #0x3c]
cmn r1, r0
bge .L080208FA
add r0, sp, #0x14
bl func_080AB380
ldr r1, [sp, #0x1c]
.L080208FA:
movs r0, #0x10
rsbs r0, r0, #0
cmp r1, r0
bgt .L08020956
.L08020902:
cmp r5, #0
ble .L0802091E
ldr r1, [sp, #0x20]
ldr r0, [sp, #0x3c]
cmp r1, r0
ble .L08020918
add r0, sp, #0x14
bl func_080AB3FC
ldr r0, [sp, #0x20]
b .L0802091A
.L08020918:
adds r0, r1, #0
.L0802091A:
cmp r0, #0xf
ble .L08020956
.L0802091E:
cmp r7, #0
bge .L0802093A
ldr r1, [sp, #0x18]
ldr r0, [sp, #0x3c]
cmn r1, r0
bge .L08020932
add r0, sp, #0x14
bl func_080AB308
ldr r1, [sp, #0x18]
.L08020932:
movs r0, #0x10
rsbs r0, r0, #0
cmp r1, r0
bgt .L08020956
.L0802093A:
cmp r7, #0
ble .L0802095A
ldr r1, [sp, #0x14]
ldr r0, [sp, #0x3c]
cmp r1, r0
ble .L08020950
add r0, sp, #0x14
bl func_080AB294
ldr r0, [sp, #0x14]
b .L08020952
.L08020950:
adds r0, r1, #0
.L08020952:
cmp r0, #0xf
bgt .L0802095A
.L08020956:
movs r1, #1
mov r8, r1
.L0802095A:
mov r2, r8
cmp r2, #0
beq .L08020964
movs r4, #0
b .L08020A48
.L08020964:
subs r4, #1
b .L08020A48
.L08020968:
ldr r3, [sp, #0xf8]
ldrb r0, [r3]
cmp r0, #0
bne .L08020A48
adds r0, r6, #0
bl func_0801FEC4
lsls r0, r0, #0x18
cmp r0, #0
beq .L08020A48
mov r0, sl
bl GetGrowthStage__C3Dog
cmp r0, #1
bne .L080209C8
ldr r4, [sp, #0xd8]
ldr r0, [r4]
ldr r2, [r0, #0x40]
adds r0, r4, #0
movs r1, #0x2d
bl _call_via_r2
cmp r0, #0
beq .L080209C8
ldrh r0, [r0, #4]
ldr r5, [sp, #0xdc]
cmp r0, r5
bne .L080209C8
adds r0, r6, #0
movs r1, #0xa9
bl func_0801FE58
ldr r2, .L080209C0 @ =0xFFFF0000
add r1, sp, #0xac
ldr r0, [r1]
ands r0, r2
ldr r2, .L080209C4 @ =0xFF00FFFF
ands r0, r2
str r0, [r1]
mov r0, sl
bl method_0809BB9C__3DogPC15UnkBarnAnimal2C
b .L08020FD6
.align 2, 0
.L080209C0: .4byte 0xFFFF0000
.L080209C4: .4byte 0xFF00FFFF
.L080209C8:
ldr r7, [sp, #0xd8]
ldr r0, [r7]
movs r1, #0xa2
lsls r1, r1, #1
adds r0, r0, r1
ldr r1, [r0]
adds r0, r7, #0
bl _call_via_r1
ldrb r0, [r0, #0xa]
lsls r0, r0, #0x1b
lsrs r0, r0, #0x1b
movs r4, #0
subs r0, #6
cmp r0, #0xe
bls .L080209EA
movs r4, #1
.L080209EA:
mov r0, sl
bl GetGrowthStage__C3Dog
movs r1, #0x68
muls r4, r1, r4
movs r1, #0x34
muls r0, r1, r0
ldr r1, .L08020A50 @ =gUnk_080F0838
adds r0, r0, r1
adds r4, r4, r0
adds r0, r4, #0
movs r1, #0xd
bl func_080AB264
adds r7, r0, #0
lsls r0, r7, #2
adds r4, r4, r0
movs r5, #0x3c
ldrb r0, [r4, #2]
muls r0, r5, r0
bl func_080AB1C0
ldrb r1, [r4, #1]
muls r1, r5, r1
adds r4, r1, r0
adds r0, r6, #0
adds r0, #0x20
ldrb r5, [r0]
movs r0, #4
bl func_080AB1C0
adds r1, r0, #0
cmp r1, #0
beq .L08020A3A
cmp r1, #3
beq .L08020A3A
adds r0, r5, #0
bl func_080AB1DC
adds r5, r0, #0
.L08020A3A:
mov r2, sb
strb r7, [r2, #2]
adds r0, r6, #0
adds r1, r7, #0
adds r2, r5, #0
bl func_08020F78
.L08020A48:
mov r3, sb
strh r4, [r3]
b .L080210A0
.align 2, 0
.L08020A50: .4byte gUnk_080F0838
.L08020A54:
mov r4, sl
adds r4, #0x24
mov r7, sl
ldrh r5, [r7, #0x24]
cmp r5, #0
beq .L08020A62
subs r5, #1
.L08020A62:
ldrh r2, [r4, #2]
cmp r2, #0
beq .L08020A6A
subs r2, #1
.L08020A6A:
ldr r1, [sp, #0xf8]
ldrb r0, [r1]
cmp r0, #0
beq .L08020A7A
mov r3, sl
strh r5, [r3, #0x24]
strh r2, [r4, #2]
b .L080210A0
.L08020A7A:
cmp r5, #0
beq .L08020B1A
mov r7, sb
cmp r7, #0
beq .L08020B1A
ldrh r0, [r7, #4]
ldr r1, [sp, #0xdc]
cmp r0, r1
bne .L08020B1A
movs r7, #0xa
ldrsh r3, [r6, r7]
movs r0, #0xe
ldrsh r1, [r6, r0]
mov r7, sb
movs r0, #0xa
ldrsh r7, [r7, r0]
mov r8, r7
mov r7, sb
movs r0, #0xe
ldrsh r7, [r7, r0]
mov sb, r7
mov r7, r8
subs r0, r7, r3
cmp r0, #0
bge .L08020AAE
rsbs r0, r0, #0
.L08020AAE:
cmp r0, #0xf
bgt .L08020AC0
mov r7, sb
subs r0, r7, r1
cmp r0, #0
bge .L08020ABC
rsbs r0, r0, #0
.L08020ABC:
cmp r0, #0xf
ble .L08020B1A
.L08020AC0:
cmp r2, #0
beq .L08020AE4
movs r7, #4
ldrsh r0, [r4, r7]
subs r0, r0, r3
cmp r0, #0
bge .L08020AD0
rsbs r0, r0, #0
.L08020AD0:
cmp r0, #0xf
bgt .L08020B14
movs r7, #6
ldrsh r0, [r4, r7]
subs r0, r0, r1
cmp r0, #0
bge .L08020AE0
rsbs r0, r0, #0
.L08020AE0:
cmp r0, #0xf
bgt .L08020B14
.L08020AE4:
adds r0, r6, #0
adds r0, #0x20
ldrb r0, [r0]
add r2, sp, #0x14
str r2, [sp]
str r0, [sp, #4]
adds r0, r3, #0
mov r2, r8
mov r3, sb
bl func_080AB678
adds r2, r0, #0
adds r0, r6, #0
movs r1, #2
bl func_08020F78
movs r0, #0x1e
bl func_080AB1C0
adds r2, r0, #1
mov r3, r8
strh r3, [r4, #4]
mov r7, sb
strh r7, [r4, #6]
.L08020B14:
strh r5, [r4]
strh r2, [r4, #2]
b .L080210A0
.L08020B1A:
ldr r2, .L08020B30 @ =0xFFFF0000
add r1, sp, #0xb0
ldr r0, [r1]
ands r0, r2
movs r2, #0xb4
orrs r0, r2
ldr r2, .L08020B34 @ =0xFF00FFFF
ands r0, r2
str r0, [r1]
b .L08020FD0
.align 2, 0
.L08020B30: .4byte 0xFFFF0000
.L08020B34: .4byte 0xFF00FFFF
.L08020B38:
mov r7, sl
adds r7, #0x24
mov r0, sl
ldrh r0, [r0, #0x24]
mov r8, r0
cmp r0, #0
beq .L08020B4C
movs r1, #1
rsbs r1, r1, #0
add r8, r1
.L08020B4C:
mov r2, sl
ldr r1, [r2, #0x24]
lsls r0, r1, #9
lsrs r5, r0, #0x19
cmp r5, #0
beq .L08020B5A
subs r5, #1
.L08020B5A:
ldrb r4, [r7, #3]
cmp r4, #0
beq .L08020B62
subs r4, #1
.L08020B62:
ldr r3, [sp, #0xf8]
ldrb r0, [r3]
cmp r0, #0
beq .L08020B72
mov r1, r8
mov r0, sl
strh r1, [r0, #0x24]
b .L08020BDC
.L08020B72:
mov r2, r8
cmp r2, #0
beq .L08020BF0
lsls r0, r1, #8
cmp r0, #0
bge .L08020B90
ldr r3, [sp, #0xd8]
ldr r0, [r3]
ldr r2, [r0, #0x40]
adds r0, r3, #0
movs r1, #0x2d
bl _call_via_r2
adds r3, r0, #0
b .L08020B92
.L08020B90:
mov r3, sb
.L08020B92:
cmp r3, #0
beq .L08020BF0
ldrh r0, [r3, #4]
ldr r1, [sp, #0xdc]
cmp r0, r1
bne .L08020BF0
cmp r4, #0
bne .L08020BD8
movs r2, #0xa
ldrsh r0, [r6, r2]
movs r4, #0xe
ldrsh r1, [r6, r4]
movs r4, #0xa
ldrsh r2, [r3, r4]
movs r4, #0xe
ldrsh r3, [r3, r4]
adds r4, r6, #0
adds r4, #0x20
ldrb r4, [r4]
mov sb, r4
add r4, sp, #0x14
str r4, [sp]
mov r4, sb
str r4, [sp, #4]
bl func_080AB890
adds r2, r0, #0
adds r0, r6, #0
movs r1, #2
bl func_08020F78
movs r0, #0x1e
bl func_080AB1C0
adds r4, r0, #1
.L08020BD8:
mov r0, r8
strh r0, [r7]
.L08020BDC:
movs r0, #0x7f
ands r5, r0
ldrb r1, [r7, #2]
movs r0, #0x80
rsbs r0, r0, #0
ands r0, r1
orrs r0, r5
strb r0, [r7, #2]
strb r4, [r7, #3]
b .L080210A0
.L08020BF0:
adds r0, r6, #0
bl func_0803215C
ldr r2, .L08020C0C @ =0xFFFF0000
add r1, sp, #0xb4
ldr r0, [r1]
ands r0, r2
movs r2, #0xb4
orrs r0, r2
ldr r2, .L08020C10 @ =0xFF00FFFF
ands r0, r2
str r0, [r1]
b .L08020FD0
.align 2, 0
.L08020C0C: .4byte 0xFFFF0000
.L08020C10: .4byte 0xFF00FFFF
.L08020C14:
mov r5, sl
adds r5, #0x24
mov r1, sl
ldrh r7, [r1, #0x24]
cmp r7, #0
beq .L08020C22
subs r7, #1
.L08020C22:
ldrh r4, [r5, #2]
cmp r4, #0
beq .L08020C2A
subs r4, #1
.L08020C2A:
ldr r2, [sp, #0xf8]
ldrb r0, [r2]
cmp r0, #0
beq .L08020C3A
mov r3, sl
strh r7, [r3, #0x24]
strh r4, [r5, #2]
b .L080210A0
.L08020C3A:
cmp r7, #0
beq .L08020D1A
ldr r1, [sp, #0xd8]
ldr r0, [r1]
ldr r2, [r0, #0x40]
adds r0, r1, #0
movs r1, #0x4b
bl _call_via_r2
str r0, [sp, #0xe8]
cmp r0, #0
beq .L08020D08
ldrh r0, [r0, #4]
ldr r2, [sp, #0xdc]
cmp r0, r2
bne .L08020D08
movs r3, #0xa
ldrsh r2, [r6, r3]
movs r0, #0xe
ldrsh r1, [r6, r0]
ldr r3, [sp, #0xe8]
movs r0, #0xa
ldrsh r3, [r3, r0]
mov sb, r3
ldr r3, [sp, #0xe8]
movs r0, #0xe
ldrsh r3, [r3, r0]
mov r8, r3
mov r3, sb
subs r0, r3, r2
cmp r0, #0
bge .L08020C7C
rsbs r0, r0, #0
.L08020C7C:
cmp r0, #7
bgt .L08020C8E
mov r3, r8
subs r0, r3, r1
cmp r0, #0
bge .L08020C8A
rsbs r0, r0, #0
.L08020C8A:
cmp r0, #7
ble .L08020CE4
.L08020C8E:
cmp r4, #0
beq .L08020CB2
movs r3, #4
ldrsh r0, [r5, r3]
subs r0, r0, r2
cmp r0, #0
bge .L08020C9E
rsbs r0, r0, #0
.L08020C9E:
cmp r0, #7
bgt .L08020D0C
movs r3, #6
ldrsh r0, [r5, r3]
subs r0, r0, r1
cmp r0, #0
bge .L08020CAE
rsbs r0, r0, #0
.L08020CAE:
cmp r0, #7
bgt .L08020D0C
.L08020CB2:
adds r0, r6, #0
adds r0, #0x20
ldrb r0, [r0]
add r4, sp, #0x14
str r4, [sp]
str r0, [sp, #4]
adds r0, r2, #0
mov r2, sb
mov r3, r8
bl func_080AB678
adds r2, r0, #0
adds r0, r6, #0
movs r1, #2
bl func_08020F78
movs r0, #0x1e
bl func_080AB1C0
adds r4, r0, #1
mov r0, sb
strh r0, [r5, #4]
mov r1, r8
strh r1, [r5, #6]
b .L08020D0C
.L08020CE4:
movs r0, #0x78
bl func_080AB1C0
lsls r0, r0, #0x10
lsrs r0, r0, #0x10
ldr r3, .L08020D04 @ =0xFFFF0000
add r1, sp, #0xb8
ldr r2, [r1]
ands r2, r3
orrs r2, r0
str r2, [r1]
mov r0, sl
bl method_0809BB80__3DogPC15UnkBarnAnimal2C
b .L08020FD6
.align 2, 0
.L08020D04: .4byte 0xFFFF0000
.L08020D08:
cmp r4, #0
beq .L08020D12
.L08020D0C:
strh r7, [r5]
strh r4, [r5, #2]
b .L080210A0
.L08020D12:
adds r0, r6, #0
movs r1, #0xaa
bl func_0801FE58
.L08020D1A:
ldr r2, .L08020D30 @ =0xFFFF0000
add r1, sp, #0xbc
ldr r0, [r1]
ands r0, r2
movs r2, #0xb4
orrs r0, r2
ldr r2, .L08020D34 @ =0xFF00FFFF
ands r0, r2
str r0, [r1]
b .L08020FD0
.align 2, 0
.L08020D30: .4byte 0xFFFF0000
.L08020D34: .4byte 0xFF00FFFF
.L08020D38:
ldr r2, [sp, #0xd8]
ldr r0, [r2]
ldr r2, [r0, #0x40]
ldr r0, [sp, #0xd8]
movs r1, #0x4b
bl _call_via_r2
str r0, [sp, #0xe8]
mov r3, sl
ldrh r1, [r3, #0x24]
cmp r1, #0
beq .L08020D52
subs r1, #1
.L08020D52:
ldr r4, [sp, #0xe8]
cmp r4, #0
beq .L08020DC0
ldrh r0, [r4, #4]
ldr r5, [sp, #0xdc]
cmp r0, r5
bne .L08020DC0
cmp r1, #0
bne .L08020DBA
adds r0, r6, #0
movs r1, #0xa9
bl func_0801FE58
mov r0, sl
bl GetAffection__C6Animal
adds r1, r0, #0
lsls r0, r1, #4
subs r0, r0, r1
lsls r0, r0, #6
movs r1, #0xfb
bl __udivsi3
movs r7, #0xf0
lsls r7, r7, #1
adds r0, r0, r7
lsls r0, r0, #0x10
add r1, sp, #0xc0
lsrs r0, r0, #0x10
str r0, [r1]
ldr r0, [r6, #0x34]
bl method_0809BB8C__3DogPC18UnkBarnAnimal2C_x2
adds r0, r6, #0
bl func_08020FF8
adds r1, r0, #0
adds r4, r6, #0
adds r4, #0x20
ldrb r2, [r4]
adds r0, r6, #0
bl func_08020F78
ldr r1, [r6, #8]
ldr r2, [r6, #0xc]
ldrh r3, [r6, #0x22]
ldrb r0, [r4]
str r0, [sp]
ldr r0, [sp, #0xe8]
bl func_08038108
b .L080210A0
.L08020DBA:
mov r0, sl
strh r1, [r0, #0x24]
b .L080210A0
.L08020DC0:
adds r0, r6, #0
movs r1, #0xaa
bl func_0801FE58
ldr r2, .L08020DDC @ =0xFFFF0000
add r1, sp, #0xc8
ldr r0, [r1]
ands r0, r2
movs r2, #0xb4
orrs r0, r2
ldr r2, .L08020DE0 @ =0xFF00FFFF
ands r0, r2
str r0, [r1]
b .L08020FD0
.align 2, 0
.L08020DDC: .4byte 0xFFFF0000
.L08020DE0: .4byte 0xFF00FFFF
.L08020DE4:
mov r5, sl
adds r5, #0x24
ldr r1, [sp, #0xd8]
ldr r0, [r1]
ldr r2, [r0, #0x40]
adds r0, r1, #0
movs r1, #0x4b
bl _call_via_r2
str r0, [sp, #0xe8]
mov r2, sl
ldrh r7, [r2, #0x24]
cmp r7, #0
beq .L08020E02
subs r7, #1
.L08020E02:
ldrh r2, [r5, #2]
cmp r2, #0
beq .L08020E0A
subs r2, #1
.L08020E0A:
ldr r3, [sp, #0xf8]
ldrb r0, [r3]
cmp r0, #0
beq .L08020E1A
mov r4, sl
strh r7, [r4, #0x24]
strh r2, [r5, #2]
b .L080210A0
.L08020E1A:
ldr r0, [sp, #0xe8]
cmp r0, #0
beq .L08020ED8
ldrh r0, [r0, #4]
ldr r1, [sp, #0xdc]
cmp r0, r1
bne .L08020ED8
cmp r7, #0
beq .L08020EEA
mov r3, sb
cmp r3, #0
beq .L08020EEA
ldrh r0, [r3, #4]
cmp r0, r1
bne .L08020EEA
movs r4, #0xa
ldrsh r3, [r6, r4]
movs r0, #0xe
ldrsh r1, [r6, r0]
mov r4, sb
movs r0, #0xa
ldrsh r4, [r4, r0]
str r4, [sp, #0xf4]
mov r4, sb
movs r0, #0xe
ldrsh r4, [r4, r0]
mov r8, r4
ldr r4, [sp, #0xf4]
subs r0, r4, r3
cmp r0, #0
bge .L08020E5A
rsbs r0, r0, #0
.L08020E5A:
cmp r0, #0xf
bgt .L08020E6C
mov r4, r8
subs r0, r4, r1
cmp r0, #0
bge .L08020E68
rsbs r0, r0, #0
.L08020E68:
cmp r0, #0xf
ble .L08020ECE
.L08020E6C:
cmp r2, #0
beq .L08020E90
movs r4, #4
ldrsh r0, [r5, r4]
subs r0, r0, r3
cmp r0, #0
bge .L08020E7C
rsbs r0, r0, #0
.L08020E7C:
cmp r0, #0xf
bgt .L08020EDC
movs r4, #6
ldrsh r0, [r5, r4]
subs r0, r0, r1
cmp r0, #0
bge .L08020E8C
rsbs r0, r0, #0
.L08020E8C:
cmp r0, #0xf
bgt .L08020EDC
.L08020E90:
adds r4, r6, #0
adds r4, #0x20
ldrb r0, [r4]
add r2, sp, #0x14
str r2, [sp]
str r0, [sp, #4]
adds r0, r3, #0
ldr r2, [sp, #0xf4]
mov r3, r8
bl func_080AB678
adds r2, r0, #0
adds r0, r6, #0
movs r1, #2
bl func_08020F78
ldrh r1, [r6, #0x22]
ldrb r2, [r4]
ldr r0, [sp, #0xe8]
bl func_0803812C
movs r0, #0x1e
bl func_080AB1C0
adds r2, r0, #1
add r3, sp, #0xf4
ldrh r3, [r3]
strh r3, [r5, #4]
mov r4, r8
strh r4, [r5, #6]
b .L08020EDC
.L08020ECE:
adds r0, r6, #0
movs r1, #0xa9
bl func_0801FE58
b .L08020EEA
.L08020ED8:
cmp r2, #0
beq .L08020EE2
.L08020EDC:
strh r7, [r5]
strh r2, [r5, #2]
b .L080210A0
.L08020EE2:
adds r0, r6, #0
movs r1, #0xaa
bl func_0801FE58
.L08020EEA:
adds r0, r6, #0
bl func_08021054
ldr r2, .L08020F04 @ =0xFFFF0000
add r1, sp, #0xcc
ldr r0, [r1]
ands r0, r2
movs r2, #0xb4
orrs r0, r2
ldr r2, .L08020F08 @ =0xFF00FFFF
ands r0, r2
str r0, [r1]
b .L08020FD0
.align 2, 0
.L08020F04: .4byte 0xFFFF0000
.L08020F08: .4byte 0xFF00FFFF
.L08020F0C:
movs r5, #0x24
add r5, sl
mov r8, r5
mov sb, r8
mov r7, sl
ldrh r4, [r7, #0x24]
cmp r4, #0
beq .L08020F1E
subs r4, #1
.L08020F1E:
ldr r1, [sp, #0xf8]
ldrb r0, [r1]
cmp r0, #0
beq .L08020F2C
mov r2, sl
strh r4, [r2, #0x24]
b .L080210A0
.L08020F2C:
ldr r3, [sp, #0xd8]
ldr r0, [r3]
ldr r2, [r0, #0x40]
adds r0, r3, #0
movs r1, #0x2d
bl _call_via_r2
adds r5, r0, #0
cmp r5, #0
bne .L08020F42
b .L08021074
.L08020F42:
ldrh r0, [r5, #4]
ldr r7, [sp, #0xdc]
cmp r0, r7
beq .L08020F4C
b .L08021074
.L08020F4C:
movs r1, #0xa
ldrsh r0, [r6, r1]
mov ip, r0
movs r2, #0xe
ldrsh r1, [r6, r2]
movs r3, #0xa
ldrsh r2, [r5, r3]
movs r7, #0xe
ldrsh r3, [r5, r7]
mov r7, r8
ldrb r0, [r7, #2]
cmp r0, #0
beq .L08021008
cmp r4, #0
bne .L08021002
mov r4, ip
subs r0, r2, r4
cmp r0, #0
bge .L08020F74
rsbs r0, r0, #0
.L08020F74:
cmp r0, #0xf
bgt .L08020FA0
subs r1, r3, r1
cmp r1, #0
bge .L08020F80
rsbs r1, r1, #0
.L08020F80:
cmp r1, #0xf
bgt .L08020FA0
ldr r0, [r5, #0x14]
ldr r1, [r0, #0x44]
adds r0, r5, #0
bl _call_via_r1
lsls r0, r0, #0x18
cmp r0, #0
beq .L08020FA0
ldr r0, [r5, #0x14]
adds r0, #0x80
ldr r1, [r0]
adds r0, r5, #0
bl _call_via_r1
.L08020FA0:
movs r0, #0xfb
bl func_080AB1C0
adds r4, r0, #0
mov r0, sl
bl GetAdequacy__C3Pet
movs r1, #0xfb
subs r1, r1, r0
cmp r4, r1
bhs .L08020FF4
movs r0, #0xb4
bl func_080AB1C0
lsls r0, r0, #0x10
lsrs r0, r0, #0x10
ldr r3, .L08020FEC @ =0xFFFF0000
add r1, sp, #0xd0
ldr r2, [r1]
ands r2, r3
orrs r2, r0
ldr r0, .L08020FF0 @ =0xFF00FFFF
ands r2, r0
str r2, [r1]
.L08020FD0:
mov r0, sl
bl method_0809BB48__3DogPC15UnkBarnAnimal2C
.L08020FD6:
adds r0, r6, #0
bl func_08020FF8
adds r1, r0, #0
adds r0, r6, #0
adds r0, #0x20
ldrb r2, [r0]
adds r0, r6, #0
bl func_08020F78
b .L080210A0
.align 2, 0
.L08020FEC: .4byte 0xFFFF0000
.L08020FF0: .4byte 0xFF00FFFF
.L08020FF4:
movs r0, #0
mov r5, sb
strb r0, [r5, #2]
movs r0, #0x1e
bl func_080AB1C0
adds r4, r0, #1
.L08021002:
mov r7, sb
strh r4, [r7]
b .L080210A0
.L08021008:
mov r5, ip
subs r0, r2, r5
cmp r0, #0
bge .L08021012
rsbs r0, r0, #0
.L08021012:
cmp r0, #0xf
bgt .L08021022
subs r0, r3, r1
cmp r0, #0
bge .L0802101E
rsbs r0, r0, #0
.L0802101E:
cmp r0, #0xf
ble .L08021050
.L08021022:
cmp r4, #0
bne .L0802104A
adds r0, r6, #0
adds r0, #0x20
ldrb r0, [r0]
add r7, sp, #0x14
str r7, [sp]
str r0, [sp, #4]
mov r0, ip
bl func_080AB678
adds r2, r0, #0
adds r0, r6, #0
movs r1, #2
bl func_08020F78
movs r0, #0x1e
bl func_080AB1C0
adds r4, r0, #1
.L0802104A:
mov r0, sb
strh r4, [r0]
b .L080210A0
.L08021050:
adds r0, r6, #0
movs r1, #0xd2
bl func_0801FE58
adds r0, r6, #0
adds r0, #0x20
ldrb r2, [r0]
adds r0, r6, #0
movs r1, #0xb
bl func_08020F78
movs r0, #1
mov r1, sb
strb r0, [r1, #2]
movs r0, #0x24
mov r2, sl
strh r0, [r2, #0x24]
b .L080210A0
.L08021074:
ldr r2, .L08021104 @ =0xFFFF0000
add r1, sp, #0xd4
ldr r0, [r1]
ands r0, r2
movs r2, #0xb4
orrs r0, r2
ldr r2, .L08021108 @ =0xFF00FFFF
ands r0, r2
str r0, [r1]
mov r0, sl
bl method_0809BB48__3DogPC15UnkBarnAnimal2C
adds r0, r6, #0
bl func_08020FF8
adds r1, r0, #0
adds r0, r6, #0
adds r0, #0x20
ldrb r2, [r0]
adds r0, r6, #0
bl func_08020F78
.L080210A0:
ldr r0, [r6, #0x18]
cmp r0, #0
bne .L080210AC
ldr r0, [r6, #0x1c]
cmp r0, #0
beq .L080210D6
.L080210AC:
ldr r3, [sp, #0xdc]
cmp r3, #2
beq .L080210C4
ldr r4, [sp, #0xd8]
ldr r0, [r4]
ldr r1, [r0, #0x14]
adds r0, r4, #0
bl _call_via_r1
ldr r5, [sp, #0xdc]
cmp r5, r0
bne .L080210D6
.L080210C4:
ldr r7, [sp, #0xf8]
ldrb r0, [r7]
add r1, sp, #0x14
cmp r0, #0
beq .L080210D0
movs r1, #0
.L080210D0:
adds r0, r6, #0
bl func_0801FF04
.L080210D6:
mov r1, sl
ldr r0, [r1, #0x20]
cmp r0, #5
bne .L080210F4
ldr r2, [sp, #0xe8]
cmp r2, #0
beq .L080210F4
ldrh r0, [r2, #4]
ldr r3, [sp, #0xdc]
cmp r0, r3
bne .L080210F4
ldr r0, [r6, #8]
str r0, [r2, #8]
ldr r0, [r6, #0xc]
str r0, [r2, #0xc]
.L080210F4:
add sp, #0xfc
pop {r3, r4, r5}
mov r8, r3
mov sb, r4
mov sl, r5
pop {r4, r5, r6, r7}
pop {r0}
bx r0
.align 2, 0
.L08021104: .4byte 0xFFFF0000
.L08021108: .4byte 0xFF00FFFF
.syntax divided

    .align 2, 0

@ ==========================================================================
@ 反编译草稿 —— func_08020260 —— 狗的逐帧更新（Dog::Update）
@ 地址 0x08020260 / 3136 字节
@ 状态：未匹配（shape 59/1440，size 3140/3136）
@ 评分：shape 0.959  seqdiff 178/1440 (0.876)
@ 按 self->dog->unk_20 分派 7 个状态：0 嗅探 / 1,3,5 追逐 / 2 连续动作 / 4 撒娇 / 6 随机
@ 剩余差异：ENT_X 双拷贝（机制不可达）、cmn 生成条件、shape 归一化噪声
@ 详见 analysis/decSkill.md §3.30 与 analysis/out/try/u12/NOTES.md
@
@ 下面是当前最好的 C++ 候选（未匹配），编译用：
@   cpp -I vendor/agbcc/include ... | agbcp -O2 -fhex-asm | arm-none-eabi-as
@ ==========================================================================
@ // func_08020260 -- Dog per-frame update (CN 0x08020260, 3136 bytes, 1407 insns / 103 bl)
@ //
@ // u11 candidate (2026-11-08), = u11/v26.cc = u12/v0.cc.  NOT byte-matching yet.
@ // u12 (2026-11-08) tried 20 more source variants and improved nothing; it DID pin the
@ // mechanism of the remaining +4: each `ENT_X(e0)` / `ENT_Y(e0)` use gets its own copy
@ // pseudo from r9 (pseudos 726/728) and the allocator puts them in r8 (a HIGH reg), so
@ // Thumb `ldrsh` needs a reload `mov r4,r8` per use.  A named read pointer fixes the
@ // sequence but removes the `ex` spill -> frame 0xF8 -> global regression.  See
@ // analysis/out/try/u12/NOTES.md section 3 (with RTL dumps from `agbcp -dl -dg`).
@ // Measured standalone (bl unlinked):
@ //     size 3140 / 3136  (+4)   frame 0xFC / 0xFC   shape 59 / 1440 (0.974)
@ //     seqdiff 178 / 1440 (0.892)                    insns 1442 / 1440  (+2)
@ //     real case bodies (jump-table measured)  -4 0 0 0 0 +4 | tail +4
@ //     (u11/v13.cc keeps size 3136 + insns 1440 exactly but is further from ROM: shape 71)
@ // u10 (from u9/v8: shape 129, seqdiff 312, size 3120) found four things:
@ //   1. `carried` must be a local DECLARED INSIDE the `if (*flag)` block
@ //      (`bool carried = (self->unk_24 == 0);`), not a hoisted `bool carried = false;`.
@ //      That also removes the old prefix +8: the prefix is now size-exact.
@ //   2. Each per-case increment (`if (t) t--;`) must sit IMMEDIATELY after its own read;
@ //      hoisting all three reads before the three decrements is what cost 7 insns in case 2.
@ //   3. The shared tail (func_08020F78(self, func_08020FF8(self), self->facing)) must be
@ //      written INLINE AT ALL 9 SITES -- no `goto L_08020FD6`.  gcc then cross-jumps the
@ //      8 that end in `b TAIL` into one block AND places it at 0x08020D64/0x08020D6A exactly
@ //      where the ROM has it.  u9's "block copy is unreachable from source" conclusion was
@ //      an artefact of inlining only one of the nine sites.
@ //   4. `e0` (r9) re-materialisation: introduce a real local pointer per block
@ //      (`UnkEntMap * em = (UnkEntMap *)e0;`) and test/load through it.  Case 6 needs the
@ //      same trick with a BYTE pointer (`u8 * b6 = (u8 *)&dog->unk_24;`) -- that is what
@ //      produces the ROM's `mov r8,r5 / mov r9,r8` double land.
@ // Also fixed: `u32 idx = ((u32)info[0xA] << 27) >> 27;` (was `asrs`, ROM has `lsrs`).
@ // See analysis/out/try/u10/NOTES.md for the step-by-step ledger and the remaining diffs.
@ //
@ // Frame-top slot map (ROM == candidate, verified by first-access address):
@ //     +E8 found   +EC prev_x   +F0 prev_y   +F4 ex (case 5 spill)   +F8 flag
@ //
@ // Shape: switch (self->dog->unk_20), 7 cases, plus a 0x404-byte common prefix and
@ // the three shared blocks at 0x08020D64 / 0x08020D6A / 0x08020E34.
@ //
@ // External symbols used (numbers are the ROM bl targets, for renaming on merge):
@ //   func_0801FE58(self,0xA9/0xAA/0xD2)  func_0801FEC4(self)->bool
@ //   func_0801FF04(self,bounds)          func_080201A4(self,arg)
@ //   func_08020F78(self,anim,facing)     func_08020FF8(self)->u32
@ //   func_08021054(self)                 func_0803215C(self)
@ //   func_08038108(e,x,y,anim,facing)    func_0803812C(e,anim,facing)
@ //   func_080AB1C0(max)->u32             func_080AB1DC(v)->u32
@ //   func_080AB264(base,n)->u32          func_080AB294/308/380/3FC(area)
@ //   func_080AB4C8(area,box,flag)        func_080AB678(sx,sy,ex,ey,area,facing)->void*
@ //   func_080AB890(...)                  memcpy
@ #include "prelude.h"
@
@ #include "entity_actor.hh"
@ #include "dog.hh"
@
@
@ struct SearchArea
@ {
@     /* +00 */ i32 x1, y1, x2, y2;
@     /* +10 */ bool flag_10;
@     /* +11 */ bool flag_11;
@     /* +12 */ bool flag_12;
@     /* +13 */ bool flag_13;
@     /* +14 */ UnkMap map;
@     /* +20 */ Box box;
@     /* +28 */ i32 limit;
@     /* +2C */ i32 w, h;
@ };
@
@ // NOTE: this struct is duplicated in code_entities.cc; the U-prefixed variant is not
@ struct Entity_080E64C8 : public AActorEntity
@ {
@     Entity_080E64C8();
@
@     /* +30 */ bool unk_30;
@     /* +34 */ Dog * dog;
@     /* +38 */ u32 unk_38;
@     /* +3C */ i16 unk_3C;
@     /* +3E */ i16 unk_3E;
@     /* +40 */ bool unk_40;
@ };
@
@ EC void func_0801FE58(Entity_080E64C8 * self, u32 arg);
@ EC bool func_0801FEC4(Entity_080E64C8 * self);
@ EC void func_0801FF04(Entity_080E64C8 * self, void * bounds);
@ EC void func_08020F78(Entity_080E64C8 * self, u32 anim, u32 facing);
@ EC u32 func_08020FF8(Entity_080E64C8 * self);
@ EC void func_08021054(Entity_080E64C8 * self);
@ EC void func_080201A4(Entity_080E64C8 * self, u32 arg);
@
@ EC u8 gUnk_080F0838[];
@ EC void func_080AB4C8(SearchArea * area, Box const * box, u32 flag);
@ EC void * func_080AB678(i32 a, i32 b, i32 c, i32 d, SearchArea * area, u32 facing);
@ EC void * func_080AB890(i32 a, i32 b, i32 c, i32 d, SearchArea * area, u32 facing);
@ EC u32 func_080AB1C0(u32 max);
@ EC u32 func_080AB1DC(u32 a);
@ EC u32 func_080AB264(u32 a, u32 b);
@ EC void func_0803215C(Entity_080E64C8 * self);
@ EC void func_0803812C(void * entity, u32 anim, u32 facing);
@ EC void func_08038108(void * entity, i32 x, i32 y, u32 anim, u32 facing);
@ EC void func_080AB294(SearchArea * area);
@ EC void func_080AB308(SearchArea * area);
@ EC void func_080AB380(SearchArea * area);
@ EC void func_080AB3FC(SearchArea * area);
@
@ #define VF40(go, arg) ((void * (*)(GameObject *, u32))(*(void ***)(go))[0x40 / 4])((go), (arg))
@ #define VF144(go) ((u8 const * (*)(GameObject *))(*(void ***)(go))[0x144 / 4])((GameObject *)(go))
@ #define VF14(go) ((u32 (*)(GameObject *))(*(void ***)(go))[0x14 / 4])(go)
@
@ struct UnkEntMap
@ {
@     /* +00 */ u32 unk_00;
@     /* +04 */ u16 map;
@     /* +06 */ u16 unk_06;
@ };
@
@ #define ENT_MAP(p) (((UnkEntMap *)(p))->map)
@
@ struct UnkEntPos
@ {
@     /* +00 */ u8 pad_00[0x0A];
@     /* +0A */ i16 x;
@     /* +0C */ u8 pad_0C[2];
@     /* +0E */ i16 y;
@ };
@
@ #define ENT_X(p) (((UnkEntPos *)(p))->x)
@ #define ENT_Y(p) (((UnkEntPos *)(p))->y)
@
@ struct UnkDogTimers
@ {
@     /* +00 */ u16 unk_00;
@     /* +02 */ u8 unk_02;
@     /* +03 */ u8 unk_03;
@     /* +04 */ i16 unk_04;
@     /* +06 */ i16 unk_06;
@ };
@
@ struct UnkDogBits
@ {
@     /* +0 */ u32 lo : 16;
@     /* +2 */ u32 cnt : 7;
@     /* +3 */ u32 f : 1;
@     /* +3 */ u32 hi : 8;
@ };
@
@ #define DB(p) ((UnkDogBits *)(p))
@
@ #define TIM(p) ((UnkDogTimers *)(p))
@
@ static inline i32 iabs(i32 v)
@ {
@     return v < 0 ? -v : v;
@ }
@
@ static inline void InitArea(SearchArea * area, UnkMap const & map, Box const & box, i32 w, i32 h)
@ {
@     area->x1 = 0x21;
@     area->y1 = -0x21;
@     area->x2 = -0x21;
@     area->y2 = 0x21;
@     area->map = map;
@     area->box = box;
@     area->limit = 0x20;
@     area->w = w;
@     area->h = h;
@ }
@
@ EC void func_08020260(Entity_080E64C8 * self)
@ {
@     GameObject * game_object = self->game_object;
@     Dog * dog = self->dog;
@     u32 growth = dog->GetGrowthStage();
@     i32 map_id = self->location_map;
@     UnkMap map = game_object->vfunc_34(map_id);
@     SearchArea area;
@     SearchArea tmpl;
@     Box b0 = self->GetBox();
@     bool wide = false;
@     u32 in_map = map_id <= 8;
@     wide = in_map && growth == 1;
@     i32 w;
@     i32 h;
@     void * found;
@     i32 prev_x, prev_y, tmp;
@     i32 ex;
@     bool * flag;
@     i32 vx, vy;
@     i32 nx, ny;
@
@     if (wide)
@         w = b0.x2 - b0.x1 + 0x10;
@     else
@         w = 0;
@
@     if (wide)
@         h = b0.y2 - b0.y1 + 0x10;
@     else
@         h = 0;
@
@     InitArea(&area, map, b0, w, h);
@
@     register void * e0 asm("r9");
@     e0 = VF40(game_object, 0);
@     void * e1 = VF40(game_object, 0x4A);
@     found = 0;
@     flag = &self->unk_40;
@
@     if (!*flag)
@         goto L_080206EE;
@
@     {
@         bool carried = (self->unk_24 == 0);
@
@         if (!carried)
@             goto L_080206EE;
@     }
@
@     // 0x5C8: carried branch
@     *(u8 *)flag = (u8)(u32)found;
@
@     self->x_q16 = self->unk_3C << 16;
@     self->y_q16 = self->unk_3E << 16;
@
@     b0 = self->GetBox();
@     InitArea(&tmpl, map, b0, b0.x2 - b0.x1 + 0x10, b0.y2 - b0.y1 + 0x10);
@     area = tmpl;
@
@     {
@         UnkEntMap * emc = (UnkEntMap *)e0;
@
@         if (emc != 0 && emc->map == map_id)
@         {
@             Box box = ((AEntity *)e0)->GetBox();
@             func_080AB4C8(&area, &box, 1);
@         }
@     }
@
@     if (e1 != 0 && ((UnkEntMap *)e1)->map == map_id)
@     {
@         Box box = ((AEntity *)e1)->GetBox();
@         func_080AB4C8(&area, &box, 0);
@     }
@
@     func_08020F78(self, func_08020FF8(self), self->facing);
@
@     if (dog->unk_20 != 5)
@         goto L_080210A0;
@
@     if (found == 0)
@     {
@         found = VF40(game_object, 0x4B);
@         if (found == 0)
@             goto L_080210A0;
@     }
@
@     if (ENT_MAP(found) != map_id)
@         goto L_080210A0;
@
@     func_0803812C(found, self->anim_id, self->facing);
@     goto L_080210A0;
@
@ L_080206EE:
@     // 0x6EE: not carried
@     {
@         UnkEntMap * em = (UnkEntMap *)e0;
@
@         if (em != 0 && em->map == map_id)
@         {
@             Box box = ((AEntity *)em)->GetBox();
@             func_080AB4C8(&area, &box, 1);
@         }
@     }
@
@     if (e1 != 0 && ENT_MAP(e1) == map_id)
@     {
@         Box box = ((AEntity *)e1)->GetBox();
@         func_080AB4C8(&area, &box, 0);
@     }
@
@     if (*flag)
@         goto L_0802089A;
@
@     if (growth != 1)
@         goto L_0802089A;
@
@     // 0x748: pre-move
@     prev_x = ENT_X(self);
@     prev_y = ENT_Y(self);
@     vx = self->x_speed_q16;
@     vy = self->y_speed_q16;
@     nx = prev_x;
@     ny = prev_y;
@
@     if (vy > 0)
@     {
@         i32 v;
@         if (area.x1 > area.limit)
@         {
@             func_080AB294(&area);
@             v = area.x1;
@         }
@         else
@         {
@             v = area.x1;
@         }
@         if (v == 0)
@         {
@             if (area.x1 > area.limit)
@                 func_080AB294(&area);
@             if (area.flag_10)
@                 ny += h;
@         }
@     }
@
@     if (vy < 0)
@     {
@         i32 v;
@         if (area.y1 < -area.limit)
@         {
@             func_080AB308(&area);
@             v = area.y1;
@         }
@         else
@         {
@             v = area.y1;
@         }
@         if (v == 0)
@         {
@             if (area.y1 < -area.limit)
@                 func_080AB308(&area);
@             if (area.flag_11)
@                 ny -= h;
@         }
@     }
@
@     if (vx < 0)
@     {
@         i32 v;
@         if (area.x2 < -area.limit)
@         {
@             func_080AB380(&area);
@             v = area.x2;
@         }
@         else
@         {
@             v = area.x2;
@         }
@         if (v == 0)
@         {
@             if (area.x2 < -area.limit)
@                 func_080AB380(&area);
@             if (area.flag_12)
@                 nx -= w;
@         }
@     }
@
@     if (vx > 0)
@     {
@         i32 v;
@         if (area.y2 > area.limit)
@         {
@             func_080AB3FC(&area);
@             v = area.y2;
@         }
@         else
@         {
@             v = area.y2;
@         }
@         if (v == 0)
@         {
@             if (area.y2 > area.limit)
@                 func_080AB3FC(&area);
@             if (area.flag_13)
@                 nx += w;
@         }
@     }
@
@     if (nx == prev_x && ny == prev_y)
@         goto L_0802089A;
@
@     self->unk_3C = nx;
@     self->unk_3E = ny;
@     *(u8 *)flag = 1;
@     func_08020F78(self, 0xC, self->facing);
@
@     if (dog->unk_20 != 5)
@         goto L_0802089A;
@
@     if (found == 0)
@     {
@         found = VF40(game_object, 0x4B);
@         if (found == 0)
@             goto L_0802089A;
@     }
@
@     if (ENT_MAP(found) != map_id)
@         goto L_0802089A;
@
@     func_0803812C(found, self->anim_id, self->facing);
@     goto L_0802089A;
@
@ L_0802089A:
@     if (dog->unk_20 > 6)
@         goto L_080210A0;
@
@     switch (dog->unk_20)
@     {
@     case 0:
@     {
@         UnkBarnAnimal2C_x2 * u = &dog->unk_24;
@         i32 v = u->a.unk_00;
@
@         if (v != 0)
@         {
@             register i32 hit asm("r8");
@             i32 vx = self->x_speed_q16;
@             i32 vy = self->y_speed_q16;
@
@             hit = 0;
@
@             if (vx < 0)
@             {
@                 if (area.x2 < -area.limit)
@                     func_080AB380(&area);
@                 if (area.x2 > -0x10)
@                     goto L_hit0;
@             }
@             if (vx > 0)
@             {
@                 i32 v;
@                 if (area.y2 > area.limit)
@                 {
@                     func_080AB3FC(&area);
@                     v = area.y2;
@                 }
@                 else
@                 {
@                     v = area.y2;
@                 }
@                 if (v < 0x10)
@                     goto L_hit0;
@             }
@             if (vy < 0)
@             {
@                 if (area.y1 < -area.limit)
@                     func_080AB308(&area);
@                 if (area.y1 > -0x10)
@                     goto L_hit0;
@             }
@             if (vy > 0)
@             {
@                 i32 v;
@                 if (area.x1 > area.limit)
@                 {
@                     func_080AB294(&area);
@                     v = area.x1;
@                 }
@                 else
@                 {
@                     v = area.x1;
@                 }
@                 if (v < 0x10)
@                     goto L_hit0;
@             }
@
@             goto L_hit0_done;
@
@         L_hit0:
@             hit = 1;
@         L_hit0_done:
@             if (hit)
@                 v = 0;
@             else
@                 v--;
@         }
@         else if (!*flag && func_0801FEC4(self))
@         {
@             if (dog->GetGrowthStage() == 1)
@             {
@                 void * e = VF40(game_object, 0x2D);
@
@                 if (e != 0 && ENT_MAP(e) == map_id)
@                 {
@                     UnkBarnAnimal2C p;
@
@                     func_0801FE58(self, 0xA9);
@                     p.unk_00 = 0;
@                     p.unk_02 = 0;
@                     dog->method_0809BB9C(&p);
@                     func_08020F78(self, func_08020FF8(self), self->facing);
@                     goto L_080210A0;
@                 }
@             }
@
@             {
@                 u8 const * info = (u8 const *)VF144(game_object);
@                 u32 idx = ((u32)info[0xA] << 27) >> 27;
@                 u32 k = ((idx - 6) <= 0xE) ? 0 : 1;
@                 u32 g = dog->GetGrowthStage();
@                 u8 * base = &gUnk_080F0838[k * 0x68 + g * 0x34];
@                 i32 r = func_080AB264((u32)base, 0xD);
@                 u8 * entry = base + r * 4;
@                 i32 m = 0x3C;
@                 i32 delay = entry[1] * m + func_080AB1C0(entry[2] * m);
@                 u32 facing = self->facing;
@                 u32 rnd = func_080AB1C0(4);
@
@                 if (rnd != 0 && rnd != 3)
@                     facing = func_080AB1DC(facing);
@
@                 u->a.unk_02 = (u8)r;
@                 func_08020F78(self, r, facing);
@                 v = delay;
@             }
@         }
@
@         u->a.unk_00 = v;
@         goto L_080210A0;
@     }
@     case 1:
@     {
@         UnkBarnAnimal2C_x2 * u = &dog->unk_24;
@         i32 t0 = u->a.unk_00;
@         if (t0)
@             t0--;
@         i32 t2 = *(u16 *)((char *)u + 2);
@         if (t2)
@             t2--;
@
@         if (*flag)
@         {
@             u->a.unk_00 = t0;
@             *(u16 *)((char *)u + 2) = (u16)t2;
@             goto L_080210A0;
@         }
@
@         {
@             UnkEntMap * em;
@
@             if (t0 == 0 || (em = (UnkEntMap *)e0) == 0 || em->map != map_id)
@                 goto L_case1_param;
@         }
@
@         {
@             i32 sx = ENT_X(self);
@             i32 sy = ENT_Y(self);
@             i32 ex = ENT_X(e0);
@             i32 ey = ENT_Y(e0);
@
@             if (iabs(ex - sx) <= 0xF && iabs(ey - sy) <= 0xF)
@                 goto L_case1_param;
@
@             if (t2 != 0)
@             {
@                 if (iabs(TIM(u)->unk_04 - sx) > 0xF)
@                     goto L_case1_store;
@                 if (iabs(TIM(u)->unk_06 - sy) > 0xF)
@                     goto L_case1_store;
@             }
@
@             {
@                 u32 facing = self->facing;
@                 u32 ret = (u32)func_080AB678(sx, sy, ex, ey, &area, facing);
@
@                 func_08020F78(self, 2, ret);
@                 t2 = (i32)func_080AB1C0(0x1E) + 1;
@                 *(u16 *)((char *)u + 4) = (u16)ex;
@                 *(u16 *)((char *)u + 6) = (u16)ey;
@             }
@
@         L_case1_store:
@             u->a.unk_00 = t0;
@             *(u16 *)((char *)u + 2) = (u16)t2;
@             goto L_080210A0;
@         }
@
@     L_case1_param:
@         {
@             UnkBarnAnimal2C p;
@
@             p.unk_00 = 0xB4;
@             p.unk_02 = 0;
@             dog->method_0809BB48(&p);
@         }
@         func_08020F78(self, func_08020FF8(self), self->facing);
@         goto L_080210A0;
@     }
@     case 2:
@     {
@         UnkBarnAnimal2C_x2 * u = &dog->unk_24;
@         register i32 t0 asm("r8");
@         t0 = DB(u)->lo;
@         if (t0)
@             t0--;
@         u32 w = *(u32 *)u;
@         i32 t2 = (w << 9) >> 25;
@         if (t2)
@             t2--;
@         i32 t3 = DB(u)->hi;
@         if (t3)
@             t3--;
@
@         if (*flag)
@         {
@             DB(u)->lo = (u16)t0;
@             goto L_case2_bits;
@         }
@
@         if (t0 == 0)
@             goto L_case2_param;
@
@         {
@             void * e;
@
@             if ((i32)(w << 8) < 0)
@                 e = VF40(game_object, 0x2D);
@             else
@                 e = e0;
@
@             if (e == 0 || ENT_MAP(e) != map_id)
@                 goto L_case2_param;
@
@             if (t3 == 0)
@             {
@                 i32 sx = ENT_X(self);
@                 i32 sy = ENT_Y(self);
@                 i32 ex = ENT_X(e);
@                 i32 ey = ENT_Y(e);
@                 u32 facing = self->facing;
@                 u32 ret = (u32)func_080AB890(sx, sy, ex, ey, &area, facing);
@
@                 func_08020F78(self, 2, ret);
@                 t3 = func_080AB1C0(0x1E) + 1;
@             }
@
@             DB(u)->lo = (u16)t0;
@         }
@
@     L_case2_bits:
@         DB(u)->cnt = (u32)t2;
@         DB(u)->hi = (u8)t3;
@         goto L_080210A0;
@
@     L_case2_param:
@         {
@             UnkBarnAnimal2C p;
@
@             func_0803215C(self);
@             p.unk_00 = 0xB4;
@             p.unk_02 = 0;
@             dog->method_0809BB48(&p);
@         }
@         func_08020F78(self, func_08020FF8(self), self->facing);
@         goto L_080210A0;
@     }
@     case 3:
@     {
@         UnkBarnAnimal2C_x2 * u = &dog->unk_24;
@         i32 t0 = u->a.unk_00;
@         if (t0)
@             t0--;
@         i32 t2 = *(u16 *)((char *)u + 2);
@         if (t2)
@             t2--;
@
@         if (*flag)
@         {
@             u->a.unk_00 = t0;
@             *(u16 *)((char *)u + 2) = (u16)t2;
@             goto L_080210A0;
@         }
@
@         if (t0 == 0)
@             goto L_case3_param;
@
@         found = VF40(game_object, 0x4B);
@
@         if (found == 0 || ENT_MAP(found) != map_id)
@             goto L_case3_null;
@
@         {
@             i32 sx = ENT_X(self);
@             i32 sy = ENT_Y(self);
@             i32 ex = ENT_X(found);
@             i32 ey = ENT_Y(found);
@
@             if (iabs(ex - sx) <= 7 && iabs(ey - sy) <= 7)
@                 goto L_case3_close;
@
@             if (t2 != 0)
@             {
@                 if (iabs(TIM(u)->unk_04 - sx) > 7)
@                     goto L_case3_store;
@                 if (iabs(TIM(u)->unk_06 - sy) > 7)
@                     goto L_case3_store;
@             }
@
@             {
@                 u32 facing = self->facing;
@                 u32 ret = (u32)func_080AB678(sx, sy, ex, ey, &area, facing);
@
@                 func_08020F78(self, 2, ret);
@                 t2 = (i32)func_080AB1C0(0x1E) + 1;
@                 *(u16 *)((char *)u + 4) = (u16)ex;
@                 *(u16 *)((char *)u + 6) = (u16)ey;
@             }
@
@         L_case3_store:
@             u->a.unk_00 = t0;
@             *(u16 *)((char *)u + 2) = (u16)t2;
@             goto L_080210A0;
@
@         L_case3_close:
@             {
@                 UnkBarnAnimal2C p;
@
@                 p.unk_00 = (u16)func_080AB1C0(0x78);
@                 dog->method_0809BB80(&p);
@             }
@             func_08020F78(self, func_08020FF8(self), self->facing);
@             goto L_080210A0;
@         }
@
@     L_case3_null:
@         if (t2 != 0)
@         {
@             u->a.unk_00 = (u16)t0;
@             *(u16 *)((char *)u + 2) = (u16)t2;
@             goto L_080210A0;
@         }
@
@         func_0801FE58(self, 0xAA);
@
@     L_case3_param:
@         {
@             UnkBarnAnimal2C p;
@
@             p.unk_00 = 0xB4;
@             p.unk_02 = 0;
@             dog->method_0809BB48(&p);
@         }
@         func_08020F78(self, func_08020FF8(self), self->facing);
@         goto L_080210A0;
@
@     }
@     case 4:
@     {
@         UnkBarnAnimal2C_x2 * u = &dog->unk_24;
@         i32 t0;
@
@         found = VF40(game_object, 0x4B);
@         t0 = u->a.unk_00;
@         if (t0)
@             t0--;
@
@         if (found == 0 || ENT_MAP(found) != map_id)
@             goto L_case4_param;
@
@         if (t0 != 0)
@             goto L_case4_store;
@
@         func_0801FE58(self, 0xA9);
@
@         {
@             UnkBarnAnimal2C_x2 p;
@             u32 aff = dog->GetAffection();
@             u32 v = (aff * 15 * 64) / 0xFB + 0x1E0;
@
@             *(u32 *)&p = (u16)v;
@             self->dog->method_0809BB8C(&p);
@         }
@
@         func_08020F78(self, func_08020FF8(self), self->facing);
@         func_08038108(found, self->x_q16, self->y_q16, self->anim_id, self->facing);
@         goto L_080210A0;
@
@     L_case4_store:
@         u->a.unk_00 = (u16)t0;
@         goto L_080210A0;
@
@     L_case4_param:
@         {
@             UnkBarnAnimal2C p;
@
@             func_0801FE58(self, 0xAA);
@             p.unk_00 = 0xB4;
@             p.unk_02 = 0;
@             dog->method_0809BB48(&p);
@         }
@         func_08020F78(self, func_08020FF8(self), self->facing);
@         goto L_080210A0;
@     }
@     case 5:
@     {
@         UnkBarnAnimal2C_x2 * u = &dog->unk_24;
@         i32 t0;
@         i32 t2;
@
@         found = VF40(game_object, 0x4B);
@
@         t0 = u->a.unk_00;
@         if (t0)
@             t0--;
@         t2 = *(u16 *)((char *)u + 2);
@         if (t2)
@             t2--;
@
@         if (*flag)
@         {
@             u->a.unk_00 = t0;
@             *(u16 *)((char *)u + 2) = (u16)t2;
@             goto L_080210A0;
@         }
@
@         if (found == 0 || ENT_MAP(found) != map_id)
@             goto L_case5_null;
@
@         if (t0 == 0 || e0 == 0 || ENT_MAP(e0) != map_id)
@             goto L_case5_param;
@
@         {
@             i32 sx = ENT_X(self);
@             i32 sy = ENT_Y(self);
@             ex = ENT_X(e0);
@
@             {
@             i32 ey = ENT_Y(e0);
@
@             if (iabs(ex - sx) <= 0xF && iabs(ey - sy) <= 0xF)
@                 goto L_case5_close;
@
@             if (t2 != 0)
@             {
@                 if (iabs(TIM(u)->unk_04 - sx) > 0xF)
@                     goto L_case5_store;
@                 if (iabs(TIM(u)->unk_06 - sy) > 0xF)
@                     goto L_case5_store;
@             }
@
@             {
@                 u32 facing = self->facing;
@                 u32 ret = (u32)func_080AB678(sx, sy, ex, ey, &area, facing);
@
@                 func_08020F78(self, 2, ret);
@                 func_0803812C(found, self->anim_id, self->facing);
@                 t2 = (i32)func_080AB1C0(0x1E) + 1;
@                 *(u16 *)((char *)u + 4) = (u16)ex;
@                 *(u16 *)((char *)u + 6) = (u16)ey;
@             }
@             }
@
@         L_case5_store:
@             u->a.unk_00 = t0;
@             *(u16 *)((char *)u + 2) = (u16)t2;
@             goto L_080210A0;
@
@         L_case5_close:
@             func_0801FE58(self, 0xA9);
@             goto L_case5_param;
@         }
@
@     L_case5_null:
@         if (t2 != 0)
@         {
@             u->a.unk_00 = (u16)t0;
@             *(u16 *)((char *)u + 2) = (u16)t2;
@             goto L_080210A0;
@         }
@
@         func_0801FE58(self, 0xAA);
@
@     L_case5_param:
@         {
@             UnkBarnAnimal2C p;
@
@             func_08021054(self);
@             p.unk_00 = 0xB4;
@             p.unk_02 = 0;
@             dog->method_0809BB48(&p);
@         }
@         func_08020F78(self, func_08020FF8(self), self->facing);
@         goto L_080210A0;
@
@     }
@     case 6:
@     {
@         UnkBarnAnimal2C_x2 * u = &dog->unk_24;
@         u8 * b6 = (u8 *)&dog->unk_24;
@         i32 t0 = u->a.unk_00;
@
@         if (t0)
@             t0--;
@
@         if (*flag)
@         {
@             u->a.unk_00 = t0;
@             goto L_080210A0;
@         }
@
@         void * tgt = VF40(game_object, 0x2D);
@
@         if (tgt == 0 || ENT_MAP(tgt) != map_id)
@             goto L_case6_param;
@
@         {
@             i32 ex = ENT_X(tgt);
@             i32 ey = ENT_Y(tgt);
@             i32 sx = ENT_X(self);
@             i32 sy = ENT_Y(self);
@
@             if (b6[2] != 0)
@             {
@                 if (t0 != 0)
@                     goto L_case6_store;
@
@                 if (iabs(ex - sx) <= 0xF && iabs(ey - sy) <= 0xF)
@                 {
@                     void ** vt = *(void ***)((char *)tgt + 0x14);
@
@                     if (((bool (*)(void *))vt[0x44 / 4])(tgt))
@                     {
@                         vt = *(void ***)((char *)tgt + 0x14);
@                         ((void (*)(void *))vt[0x80 / 4])(tgt);
@                     }
@                 }
@
@                 {
@                     u32 r = func_080AB1C0(0xFB);
@                     u32 adeq = dog->GetAdequacy();
@
@                     if (r < 0xFB - adeq)
@                     {
@                         UnkBarnAnimal2C p;
@
@                         p.unk_00 = (u16)func_080AB1C0(0xB4);
@                         p.unk_02 = 0;
@                         dog->method_0809BB48(&p);
@                         func_08020F78(self, func_08020FF8(self), self->facing);
@                         goto L_080210A0;
@                     }
@                 }
@
@                 b6[2] = 0;
@                 t0 = func_080AB1C0(0x1E) + 1;
@                 u->a.unk_00 = t0;
@                 goto L_080210A0;
@             }
@
@             if (iabs(ex - sx) <= 0xF && iabs(ey - sy) <= 0xF)
@                 goto L_case6_close;
@
@         L_case6_mid:
@             if (t0 != 0)
@                 goto L_case6_store;
@
@             {
@                 u32 facing = self->facing;
@                 u32 ret = (u32)func_080AB678(sx, sy, ex, ey, &area, facing);
@
@                 func_08020F78(self, 2, ret);
@                 t0 = func_080AB1C0(0x1E) + 1;
@             }
@
@         L_case6_store:
@             u->a.unk_00 = t0;
@             goto L_080210A0;
@
@         L_case6_close:
@             func_0801FE58(self, 0xD2);
@             func_08020F78(self, 0xB, self->facing);
@             b6[2] = 1;
@             u->a.unk_00 = 0x24;
@             goto L_080210A0;
@         }
@
@     L_case6_param:
@         {
@             UnkBarnAnimal2C p;
@
@             p.unk_00 = 0xB4;
@             p.unk_02 = 0;
@             dog->method_0809BB48(&p);
@         }
@         func_08020F78(self, func_08020FF8(self), self->facing);
@         goto L_080210A0;
@     }
@     }
@
@ L_08020FD6:
@     func_08020F78(self, func_08020FF8(self), self->facing);
@     goto L_080210A0;
@
@ L_080210A0:
@     if (self->x_speed_q16 != 0 || self->y_speed_q16 != 0)
@     {
@         if (map_id == 2 || VF14(game_object) == map_id)
@         {
@             func_0801FF04(self, *flag ? 0 : &area);
@         }
@     }
@
@     if (dog->unk_20 == 5 && found != 0 && ENT_MAP(found) == map_id)
@     {
@         *(i32 *)((char *)found + 8) = self->x_q16;
@         *(i32 *)((char *)found + 0xC) = self->y_q16;
@     }
@ }
@
@
@
@
@
@
@
@
