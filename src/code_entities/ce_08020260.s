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
