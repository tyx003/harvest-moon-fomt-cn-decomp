    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ ---- func_0802D740 ----
.syntax unified
.align 2, 0
.globl func_0802D740
.thumb_func
func_0802D740:
push {r4, r5, r6, lr}
sub sp, #0x1c
adds r6, r0, #0
movs r2, #0
str r2, [sp, #0x14]
str r2, [sp, #0x18]
movs r3, #0
cmp r1, #0
beq .L0802D9C8
ldrh r0, [r1]
str r0, [sp, #0x14]
ldrh r0, [r1, #4]
str r0, [sp, #0x18]
ldrh r3, [r1, #8]
.L0802D9C8:
adds r0, r6, #0
adds r0, #0xc3
ldrb r0, [r0]
cmp r0, #0
beq .L0802D9DA
adds r0, r6, #0
adds r0, #0x3c
strb r2, [r0]
b .L0802DBE6
.L0802D9DA:
ldr r0, [sp, #0x14]
lsls r1, r0, #0x1f
lsrs r1, r1, #0x1f
lsls r0, r0, #0x16
lsrs r0, r0, #0x1f
orrs r1, r0
cmp r1, #0
bne .L0802D9EC
b .L0802DBE0
.L0802D9EC:
lsls r1, r3, #0x19
lsrs r1, r1, #0x1f
lsls r0, r3, #0x1a
lsrs r0, r0, #0x1f
orrs r1, r0
cmp r1, #0
beq .L0802DA1C
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802DA12
adds r0, r6, #0
movs r1, #1
bl func_08025564
b .L0802DBE6
.L0802DA12:
adds r0, r6, #0
movs r1, #1
bl func_080255CC
b .L0802DBE6
.L0802DA1C:
lsls r2, r3, #0x18
lsrs r2, r2, #0x1f
lsls r0, r3, #0x1b
lsrs r0, r0, #0x1f
orrs r2, r0
ldr r1, [sp, #0x18]
lsls r0, r1, #0x1f
lsrs r0, r0, #0x1f
orrs r0, r2
lsls r1, r1, #0x16
lsrs r4, r1, #0x1f
orrs r4, r0
cmp r4, #0
beq .L0802DA5A
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802DA50
adds r0, r6, #0
movs r1, #0
bl func_08025564
b .L0802DBE6
.L0802DA50:
adds r0, r6, #0
movs r1, #0
bl func_080255CC
b .L0802DBE6
.L0802DA5A:
add r2, sp, #0x18
ldrb r1, [r2]
movs r5, #2
adds r0, r5, #0
ands r0, r1
lsls r0, r0, #0x18
lsrs r3, r0, #0x18
cmp r3, #0
bne .L0802DA6E
b .L0802DBCE
.L0802DA6E:
add r3, sp, #0x14
ldrh r2, [r3]
ldr r1, .L0802DA8C @ =0x00000201
adds r0, r1, #0
ands r0, r2
cmp r0, r1
bne .L0802DA94
ldr r0, [r6]
ldr r3, [r0]
subs r1, #0xc1
adds r3, r3, r1
add r1, sp, #4
ldr r2, .L0802DA90 @ =0x000003CE
str r2, [sp, #4]
b .L0802DAAE
.align 2, 0
.L0802DA8C: .4byte 0x00000201
.L0802DA90: .4byte 0x000003CE
.L0802DA94:
ldrb r1, [r3]
movs r0, #1
ands r0, r1
cmp r0, #0
beq .L0802DAC8
ldr r0, [r6]
ldr r3, [r0]
movs r2, #0xa0
lsls r2, r2, #1
adds r3, r3, r2
add r1, sp, #0xc
ldr r2, .L0802DAC0 @ =0x000003CE
str r2, [sp, #0xc]
.L0802DAAE:
str r4, [r1, #4]
ldr r3, [r3]
movs r2, #0
bl _call_via_r3
adds r0, r6, #0
adds r0, #0x3c
strb r4, [r0]
b .L0802DBE6
.align 2, 0
.L0802DAC0: .4byte 0x000003CE
.L0802DAC4:
ldr r0, [r4]
b .L0802DB62
.L0802DAC8:
ldrb r1, [r3, #1]
adds r0, r5, #0
ands r0, r1
cmp r0, #0
bne .L0802DAD4
b .L0802DBE6
.L0802DAD4:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802DBC4
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F368
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802DBBA
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F1E4
cmp r0, #0
bne .L0802DBBA
ldr r1, [r6, #0x38]
adds r1, #0x54
mov r0, sp
bl func_0800F1EC
ldr r5, [r6, #0x14]
mov r0, sp
bl GetStaminaGain__C4Food
adds r4, r0, #0
mov r0, sp
bl GetFatigueGain__C4Food
adds r2, r0, #0
ldr r3, [r5, #0x64]
adds r0, r6, #0
adds r1, r4, #0
bl _call_via_r3
mov r0, sp
bl IsDrink__C4Food
cmp r0, #0
bne .L0802DB6E
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0xf
strb r0, [r1]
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
beq .L0802DB5E
.L0802DB4C:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802DAC4
adds r4, #4
cmp r4, r5
bne .L0802DB4C
.L0802DB5E:
subs r0, r5, #4
ldr r0, [r0]
.L0802DB62:
movs r1, #0x65
bl func_08008B74
b .L0802DBAA
.L0802DB6A:
ldr r0, [r4]
b .L0802DBA4
.L0802DB6E:
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0x10
strb r0, [r1]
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
beq .L0802DBA0
.L0802DB8E:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802DB6A
adds r4, #4
cmp r4, r5
bne .L0802DB8E
.L0802DBA0:
subs r0, r5, #4
ldr r0, [r0]
.L0802DBA4:
movs r1, #0x66
bl func_08008B74
.L0802DBAA:
adds r0, r6, #0
bl func_0802A56C
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F370
b .L0802DBE6
.L0802DBBA:
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0
strb r0, [r1]
b .L0802DBE6
.L0802DBC4:
adds r0, r6, #0
movs r1, #0
bl func_080257D4
b .L0802DBE6
.L0802DBCE:
ldrb r1, [r2, #1]
movs r0, #1
ands r0, r1
cmp r0, #0
beq .L0802DBE6
adds r0, r6, #0
adds r0, #0x3c
strb r3, [r0]
b .L0802DBE6
.L0802DBE0:
adds r0, r6, #0
adds r0, #0x3c
strb r1, [r0]
.L0802DBE6:
add sp, #0x1c
pop {r4, r5, r6}
pop {r0}
bx r0
.align 2, 0
.syntax divided

    @ ---- func_0802D984 ----
.syntax unified
.align 2, 0
.globl func_0802D984
.thumb_func
func_0802D984:
push {r4, r5, r6, lr}
sub sp, #0xc
adds r6, r0, #0
movs r2, #0
str r2, [sp, #4]
str r2, [sp, #8]
cmp r1, #0
beq .L0802DC08
ldrh r0, [r1]
str r0, [sp, #4]
ldrh r0, [r1, #4]
str r0, [sp, #8]
.L0802DC08:
adds r0, r6, #0
adds r0, #0xc3
ldrb r0, [r0]
cmp r0, #0
beq .L0802DC14
b .L0802DE26
.L0802DC14:
add r0, sp, #4
ldrb r1, [r0, #1]
movs r5, #2
adds r0, r5, #0
ands r0, r1
cmp r0, #0
bne .L0802DC24
b .L0802DE32
.L0802DC24:
ldr r2, [sp, #8]
lsls r1, r2, #0x19
lsrs r1, r1, #0x1f
lsls r0, r2, #0x1a
lsrs r0, r0, #0x1f
orrs r1, r0
cmp r1, #0
beq .L0802DC84
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
lsrs r1, r0, #0x18
cmp r1, #0
bne .L0802DC46
b .L0802DE86
.L0802DC46:
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0x16
strb r0, [r1]
adds r1, #0x3d
movs r0, #1
strb r0, [r1]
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
bne .L0802DC6E
b .L0802DE7A
.L0802DC6E:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802DC7C
b .L0802DE2E
.L0802DC7C:
adds r4, #4
cmp r4, r5
bne .L0802DC6E
b .L0802DE7A
.L0802DC84:
lsls r1, r2, #0x18
lsrs r1, r1, #0x1f
lsls r0, r2, #0x1b
lsrs r0, r0, #0x1f
orrs r1, r0
cmp r1, #0
beq .L0802DCE2
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
lsrs r1, r0, #0x18
cmp r1, #0
bne .L0802DCA4
b .L0802DE86
.L0802DCA4:
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0x16
strb r0, [r1]
adds r0, r6, #0
adds r0, #0x79
strb r5, [r0]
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
bne .L0802DCCC
b .L0802DE7A
.L0802DCCC:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802DCDA
b .L0802DE2E
.L0802DCDA:
adds r4, #4
cmp r4, r5
bne .L0802DCCC
b .L0802DE7A
.L0802DCE2:
add r3, sp, #8
ldrb r1, [r3]
movs r4, #1
adds r0, r4, #0
ands r0, r1
cmp r0, #0
beq .L0802DD12
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802DD08
adds r0, r6, #0
movs r1, #1
bl func_080255CC
b .L0802DE8C
.L0802DD08:
adds r0, r6, #0
movs r1, #1
bl func_08025564
b .L0802DE8C
.L0802DD12:
adds r0, r5, #0
ands r0, r1
lsls r0, r0, #0x18
lsrs r2, r0, #0x18
cmp r2, #0
beq .L0802DE1C
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802DD3A
adds r0, r6, #0
movs r1, #0
bl func_080257D4
b .L0802DE8C
.L0802DD36:
ldr r0, [r4]
b .L0802DDBA
.L0802DD3A:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F368
lsls r0, r0, #0x18
cmp r0, #0
bne .L0802DE12
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F1E4
cmp r0, #0
bne .L0802DE12
ldr r1, [r6, #0x38]
adds r1, #0x54
mov r0, sp
bl func_0800F1EC
ldr r5, [r6, #0x14]
mov r0, sp
bl GetStaminaGain__C4Food
adds r4, r0, #0
mov r0, sp
bl GetFatigueGain__C4Food
adds r2, r0, #0
ldr r3, [r5, #0x64]
adds r0, r6, #0
adds r1, r4, #0
bl _call_via_r3
mov r0, sp
bl IsDrink__C4Food
cmp r0, #0
bne .L0802DDC6
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0xf
strb r0, [r1]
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
beq .L0802DDB6
.L0802DDA4:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802DD36
adds r4, #4
cmp r4, r5
bne .L0802DDA4
.L0802DDB6:
subs r0, r5, #4
ldr r0, [r0]
.L0802DDBA:
movs r1, #0x65
bl func_08008B74
b .L0802DE02
.L0802DDC2:
ldr r0, [r4]
b .L0802DDFC
.L0802DDC6:
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0x10
strb r0, [r1]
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
beq .L0802DDF8
.L0802DDE6:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802DDC2
adds r4, #4
cmp r4, r5
bne .L0802DDE6
.L0802DDF8:
subs r0, r5, #4
ldr r0, [r0]
.L0802DDFC:
movs r1, #0x66
bl func_08008B74
.L0802DE02:
adds r0, r6, #0
bl func_0802A56C
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F370
b .L0802DE8C
.L0802DE12:
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0
strb r0, [r1]
b .L0802DE8C
.L0802DE1C:
ldrb r1, [r3, #1]
adds r0, r4, #0
ands r0, r1
cmp r0, #0
beq .L0802DE8C
.L0802DE26:
adds r0, r6, #0
adds r0, #0x3c
strb r2, [r0]
b .L0802DE8C
.L0802DE2E:
ldr r0, [r4]
b .L0802DE7E
.L0802DE32:
ldr r0, [r6, #0x38]
adds r0, #0x54
bl func_0800F170
lsls r0, r0, #0x18
lsrs r1, r0, #0x18
cmp r1, #0
beq .L0802DE86
adds r1, r6, #0
adds r1, #0x3c
movs r0, #0x16
strb r0, [r1]
adds r1, #0x3d
movs r0, #3
strb r0, [r1]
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
beq .L0802DE7A
.L0802DE68:
ldr r0, [r4]
bl func_08008CD8
lsls r0, r0, #0x18
cmp r0, #0
beq .L0802DE2E
adds r4, #4
cmp r4, r5
bne .L0802DE68
.L0802DE7A:
subs r0, r5, #4
ldr r0, [r0]
.L0802DE7E:
movs r1, #0x67
bl func_08008B74
b .L0802DE8C
.L0802DE86:
adds r0, r6, #0
adds r0, #0x3c
strb r1, [r0]
.L0802DE8C:
add sp, #0xc
pop {r4, r5, r6}
pop {r0}
bx r0
.syntax divided

    .align 2, 0
