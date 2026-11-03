@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x08060000 - 0x08070000
@  file offset: 0x060000 - 0x070000
@  functions : 64
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_08061B44  @ ROM 0x061B44  (4246 bytes, 1955 ins)  [Stan: sub_08061E00 @ 08061E00]
@   refs: 0x084D7AF8, 0x084D7B78, 0x084D7E18, 0x084D7E98, 0x084D8318, 0x084D8398, 0x084D8598, 0x084D8618 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08061B44
	.type func_08061B44, %function
func_08061B44:
	ldr	r3, [sp, #0x1d0]
	lsls	r1, r3, #3
	movs	r0, #0
	mov	r4, sl
	strh	r1, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x38]
	str	r0, [r4, #8]
	ldr	r0, [pc, #0x38]
	str	r0, [r4, #0xc]
	ldr	r5, [sp, #0x1c4]
	ldr	r7, [pc, #0x38]
	adds	r6, r5, r7
	ldr	r2, [r6, #4]
	ldr	r0, [r6, #0xc]
	str	r1, [sp, #0x21c]
	cmp	r2, r0
	beq	.L08061B98
	cmp	r2, #0
	beq	.L08061B78
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08061B78:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r5, [sp, #0x1d0]
	lsls	r5, r5, #6
	str	r5, [sp, #0x220]
	ldr	r7, [sp, #0x1d0]
	adds	r7, #4
	str	r7, [sp, #0x214]
	b	.L08061C74
	.word	0x084D7E18
	.word	0x084D7E98
	.word	0x00000594
.L08061B98:
	mov	sb, r2
	movs	r0, #1
	add	r1, sp, #0x150
	str	r0, [r1]
	ldr	r2, [r6]
	mov	r3, sb
	subs	r0, r3, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x14c
	str	r4, [r0]
	adds	r5, r1, #0
	ldr	r0, [r1]
	add	r3, sp, #0x14c
	adds	r1, r2, #0
	cmp	r4, r0
	bhs	.L08061BBA
	adds	r3, r5, #0
.L08061BBA:
	ldr	r0, [r3]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08061BDA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08061BD6
	mov	r0, r8
	bl	func_080D3378
.L08061BD6:
	ldr	r1, [r6]
	b	.L08061BDE
.L08061BDA:
	movs	r0, #0
	mov	r8, r0
.L08061BDE:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r4, [sp, #0x1d0]
	lsls	r4, r4, #6
	str	r4, [sp, #0x220]
	ldr	r5, [sp, #0x1d0]
	adds	r5, #4
	str	r5, [sp, #0x214]
	cmp	r2, sb
	beq	.L08061C0E
.L08061BF6:
	cmp	r3, #0
	beq	.L08061C06
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061C06:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sb
	bne	.L08061BF6
.L08061C0E:
	adds	r5, r3, #0
	add	r0, sp, #0x150
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08061C2C
	cmp	r5, #0
	beq	.L08061C28
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08061C28:
	adds	r5, #0x10
	b	.L08061C4E
.L08061C2C:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08061C4C
.L08061C34:
	cmp	r2, #0
	beq	.L08061C44
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08061C44:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08061C34
.L08061C4C:
	adds	r5, r2, #0
.L08061C4E:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L08061C5E
.L08061C58:
	adds	r0, #0x10
	cmp	r0, r3
	bne	.L08061C58
.L08061C5E:
	cmp	r1, #0
	beq	.L08061C68
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08061C68:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08061C74:
	ldr	r2, [sp, #0x1c4]
	ldr	r3, [pc, #0xa4]
	adds	r6, r2, r3
	ldr	r0, [r6]
	ldr	r7, [pc, #0xa0]
	adds	r0, r0, r7
	bl	func_0809AC50
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08061CA8
	ldr	r1, [sp, #0x1d0]
	subs	r1, #2
	ldr	r4, [sp, #0x1cc]
	ldr	r0, [r4, #0x18]
	lsls	r1, r1, #6
	adds	r0, r0, r1
	movs	r1, #0x54
	movs	r2, #1
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
.L08061CA8:
	movs	r4, #0xc
	movs	r5, #2
	add	r0, sp, #0x154
	strh	r4, [r0]
	ldr	r1, [sp, #0x274]
	strh	r5, [r1, #2]
	ldr	r0, [r0]
	ldr	r1, [sp, #0x224]
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [r6]
	adds	r0, r0, r7
	bl	func_0809AC2C
	adds	r1, r0, #0
	add	r0, sp, #0x158
	strh	r4, [r0]
	ldr	r2, [sp, #0x278]
	strh	r5, [r2, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	ldr	r1, [sp, #0x224]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r3, [sp, #0x1c4]
	ldr	r0, [r3]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r6, r0, #0
	add	r0, sp, #0x48
	ldr	r1, [sp, #0x224]
	ldr	r2, [pc, #0x30]
	bl	func_08008F14
	ldr	r4, [sp, #0x228]
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08061D28
	cmp	r1, #0
	beq	.L08061D12
	adds	r0, r1, #0
	adds	r1, r4, #0
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061D12:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08061DF6
	.word	0x058C0000
	.word	0x1C700000
	.word	0x39000000
	.byte	0x00
	.byte	0x06
.L08061D28:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0x160
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0x294]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x15c
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x15c
	cmp	r4, r0
	bhs	.L08061D48
	adds	r1, r2, #0
.L08061D48:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08061D66
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08061D6A
	mov	r0, r8
	bl	func_080D3378
	b	.L08061D6A
.L08061D66:
	movs	r0, #0
	mov	r8, r0
.L08061D6A:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x294]
	cmp	r2, r4
	beq	.L08061D92
.L08061D78:
	cmp	r3, #0
	beq	.L08061D88
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061D88:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x294]
	cmp	r2, r5
	bne	.L08061D78
.L08061D92:
	adds	r5, r3, #0
	add	r0, sp, #0x160
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08061DB0
	cmp	r5, #0
	beq	.L08061DAC
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061DAC:
	adds	r5, #0x10
	b	.L08061DD2
.L08061DB0:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08061DD0
.L08061DB8:
	cmp	r2, #0
	beq	.L08061DC8
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061DC8:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08061DB8
.L08061DD0:
	adds	r5, r2, #0
.L08061DD2:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08061DE2
.L08061DDC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08061DDC
.L08061DE2:
	cmp	r0, #0
	beq	.L08061DEA
	bl	func_080CFAE4
.L08061DEA:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08061DF6:
	ldr	r2, [sp, #0x1cc]
	ldr	r0, [r2, #0x18]
	ldr	r3, [sp, #0x220]
	adds	r0, r0, r3
	adds	r0, #4
	movs	r1, #0xe4
	lsls	r1, r1, #1
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #0xa
	add	r4, sp, #0x164
	str	r0, [r4]
	ldr	r5, [sp, #0x1c4]
	ldr	r7, [pc, #0xcc]
	adds	r0, r5, r7
	ldr	r0, [r0]
	ldr	r1, [pc, #0xcc]
	adds	r0, r0, r1
	bl	func_0809AC60
	movs	r1, #0x19
	bl	func_080D0692
	add	r1, sp, #0x168
	str	r0, [r1]
	ldr	r1, [r4]
	ldr	r2, [sp, #0x27c]
	cmp	r1, r0
	bls	.L08061E3E
	ldr	r2, [sp, #0x280]
.L08061E3E:
	ldr	r6, [r2]
	movs	r4, #0
	cmp	r4, r6
	bhs	.L08061E76
	ldr	r0, [sp, #0x1d0]
	adds	r0, #2
	lsls	r0, r0, #6
	mov	r8, r0
	movs	r5, #8
	movs	r2, #0x58
	lsls	r7, r2, #0x10
.L08061E54:
	ldr	r3, [sp, #0x1cc]
	ldr	r0, [r3, #0x18]
	add	r0, r8
	adds	r0, r0, r5
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r7, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #2
	adds	r4, #1
	cmp	r4, r6
	blo	.L08061E54
.L08061E76:
	ldr	r4, [sp, #0x1c4]
	ldr	r5, [pc, #0x70]
	adds	r0, r4, r5
	ldr	r0, [r0]
	adds	r0, #0x14
	bl	func_08009B08
	str	r0, [sp, #0x1e0]
	cmp	r0, #0
	bne	.L08061E8C
	b	.L080621E8
.L08061E8C:
	add	r7, sp, #0x21c
	ldrh	r0, [r7]
	mov	r7, sl
	strh	r0, [r7]
	movs	r0, #0x78
	str	r0, [r7, #4]
	ldr	r0, [pc, #0x58]
	str	r0, [r7, #8]
	ldr	r0, [pc, #0x58]
	str	r0, [r7, #0xc]
	ldr	r0, [pc, #0x58]
	adds	r6, r4, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08061F04
	cmp	r1, #0
	beq	.L08061EBC
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08061EBC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r5, #0xba
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x284]
	ldr	r7, [sp, #0x1c4]
	ldr	r0, [pc, #0x30]
	adds	r7, r7, r0
	mov	sb, r7
	movs	r1, #0xbc
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x288]
	movs	r2, #0xc2
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x28c]
	movs	r3, #0xc4
	lsls	r3, r3, #1
	add	r3, sp, r3
	str	r3, [sp, #0x290]
	b	.L08062004
	.word	0x0000058C
	.word	0x00001C70
	.word	0x084D8778
	.word	0x084D87F8
	.word	0x00000594
	.word	0x0000186C
.L08061F04:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0x170
	str	r0, [r1]
	ldr	r2, [r6]
	ldr	r4, [sp, #0x294]
	subs	r0, r4, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x16c
	str	r4, [r0]
	adds	r5, r1, #0
	ldr	r0, [r1]
	add	r3, sp, #0x16c
	adds	r1, r2, #0
	cmp	r4, r0
	bhs	.L08061F26
	adds	r3, r5, #0
.L08061F26:
	ldr	r0, [r3]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08061F46
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08061F42
	mov	r0, r8
	bl	func_080D3378
.L08061F42:
	ldr	r1, [r6]
	b	.L08061F4A
.L08061F46:
	movs	r0, #0
	mov	r8, r0
.L08061F4A:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r2, r1, #0
	adds	r3, r5, #0
	movs	r5, #0xba
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x284]
	ldr	r7, [sp, #0x1c4]
	ldr	r0, [pc, #0x58]
	adds	r7, r7, r0
	mov	sb, r7
	movs	r1, #0xbc
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x288]
	movs	r4, #0xc2
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x28c]
	movs	r5, #0xc4
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x290]
	ldr	r7, [sp, #0x294]
	cmp	r2, r7
	beq	.L08061F9A
.L08061F80:
	cmp	r3, #0
	beq	.L08061F90
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061F90:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L08061F80
.L08061F9A:
	adds	r5, r3, #0
	add	r0, sp, #0x170
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08061FBC
	cmp	r5, #0
	beq	.L08061FB4
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08061FB4:
	adds	r5, #0x10
	b	.L08061FDE
	.word	0x0000186C
.L08061FBC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08061FDC
.L08061FC4:
	cmp	r2, #0
	beq	.L08061FD4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08061FD4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08061FC4
.L08061FDC:
	adds	r5, r2, #0
.L08061FDE:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L08061FEE
.L08061FE8:
	adds	r0, #0x10
	cmp	r0, r3
	bne	.L08061FE8
.L08061FEE:
	cmp	r1, #0
	beq	.L08061FF8
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08061FF8:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08062004:
	ldr	r0, [sp, #0x1e0]
	bl	func_0809AC50
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08062030
	ldr	r1, [sp, #0x1d0]
	subs	r1, #2
	ldr	r2, [sp, #0x1cc]
	ldr	r0, [r2, #0x18]
	lsls	r1, r1, #6
	adds	r0, r0, r1
	adds	r0, #0x1e
	movs	r1, #0x54
	movs	r2, #1
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
.L08062030:
	movs	r4, #0xc
	movs	r5, #2
	add	r0, sp, #0x174
	strh	r4, [r0]
	ldr	r3, [sp, #0x284]
	strh	r5, [r3, #2]
	ldr	r0, [r0]
	mov	r1, sb
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [sp, #0x1e0]
	bl	func_0809AC2C
	adds	r1, r0, #0
	add	r0, sp, #0x178
	strh	r4, [r0]
	ldr	r4, [sp, #0x288]
	strh	r5, [r4, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	mov	r1, sb
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r5, [sp, #0x1c4]
	ldr	r0, [r5]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r6, r0, #0
	add	r0, sp, #0x48
	mov	r1, sb
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	ldr	r7, [sp, #0x228]
	mov	r8, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080620A4
	cmp	r1, #0
	beq	.L08062098
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062098:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08062172
	.word	0x06003C00
.L080620A4:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0x180
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x294]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x17c
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x17c
	cmp	r4, r0
	bhs	.L080620C4
	adds	r1, r2, #0
.L080620C4:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080620E2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080620E6
	mov	r0, sb
	bl	func_080D3378
	b	.L080620E6
.L080620E2:
	movs	r0, #0
	mov	sb, r0
.L080620E6:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x294]
	cmp	r2, r7
	beq	.L0806210E
.L080620F4:
	cmp	r3, #0
	beq	.L08062104
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062104:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L080620F4
.L0806210E:
	adds	r5, r3, #0
	add	r0, sp, #0x180
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806212C
	cmp	r5, #0
	beq	.L08062128
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062128:
	adds	r5, #0x10
	b	.L0806214E
.L0806212C:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806214C
.L08062134:
	cmp	r2, #0
	beq	.L08062144
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062144:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08062134
.L0806214C:
	adds	r5, r2, #0
.L0806214E:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806215E
.L08062158:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08062158
.L0806215E:
	cmp	r0, #0
	beq	.L08062166
	bl	func_080CFAE4
.L08062166:
	ldr	r0, [sp, #0x298]
	add	r0, sb
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08062172:
	ldr	r1, [sp, #0x1cc]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x220]
	adds	r0, r0, r2
	adds	r0, #0x22
	movs	r1, #0xf0
	lsls	r1, r1, #1
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #0xa
	add	r4, sp, #0x184
	str	r0, [r4]
	ldr	r0, [sp, #0x1e0]
	bl	func_0809AC60
	movs	r1, #0x19
	bl	func_080D0692
	add	r1, sp, #0x188
	str	r0, [r1]
	ldr	r1, [r4]
	ldr	r2, [sp, #0x28c]
	cmp	r1, r0
	bls	.L080621B0
	ldr	r2, [sp, #0x290]
.L080621B0:
	ldr	r6, [r2]
	movs	r4, #0
	cmp	r4, r6
	bhs	.L080621E8
	ldr	r0, [sp, #0x1d0]
	adds	r0, #2
	lsls	r0, r0, #6
	mov	r8, r0
	movs	r5, #0x26
	movs	r3, #0x58
	lsls	r7, r3, #0x10
.L080621C6:
	ldr	r1, [sp, #0x1cc]
	ldr	r0, [r1, #0x18]
	add	r0, r8
	adds	r0, r0, r5
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r7, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #2
	adds	r4, #1
	cmp	r4, r6
	blo	.L080621C6
.L080621E8:
	ldr	r2, [sp, #0x214]
	str	r2, [sp, #0x1d0]
	lsls	r0, r2, #3
	mov	r3, sl
	strh	r0, [r3]
	movs	r0, #0x20
	str	r0, [r3, #4]
	ldr	r0, [pc, #0x34]
	str	r0, [r3, #8]
	ldr	r0, [pc, #0x34]
	str	r0, [r3, #0xc]
	ldr	r4, [sp, #0x1c4]
	ldr	r5, [pc, #0x30]
	adds	r6, r4, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08062238
	cmp	r1, #0
	beq	.L0806221C
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L0806221C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r4, [sp, #0x1d0]
	lsls	r4, r4, #6
	str	r4, [sp, #0x220]
	b	.L0806230E
	.word	0x86380000
	.word	0x86B8084D
	.word	0x0594084D
	.byte	0x00
	.byte	0x00
.L08062238:
	mov	sb, r1
	movs	r0, #1
	add	r1, sp, #0x190
	str	r0, [r1]
	ldr	r2, [r6]
	mov	r5, sb
	subs	r0, r5, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x18c
	str	r4, [r0]
	adds	r5, r1, #0
	ldr	r0, [r1]
	add	r3, sp, #0x18c
	adds	r1, r2, #0
	cmp	r4, r0
	bhs	.L0806225A
	adds	r3, r5, #0
.L0806225A:
	ldr	r0, [r3]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806227A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08062276
	mov	r0, r8
	bl	func_080D3378
.L08062276:
	ldr	r1, [r6]
	b	.L0806227E
.L0806227A:
	movs	r0, #0
	mov	r8, r0
.L0806227E:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r7, [sp, #0x1d0]
	lsls	r7, r7, #6
	str	r7, [sp, #0x220]
	cmp	r2, sb
	beq	.L080622A8
.L08062290:
	cmp	r3, #0
	beq	.L080622A0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080622A0:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sb
	bne	.L08062290
.L080622A8:
	adds	r5, r3, #0
	add	r0, sp, #0x190
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080622C6
	cmp	r5, #0
	beq	.L080622C2
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L080622C2:
	adds	r5, #0x10
	b	.L080622E8
.L080622C6:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080622E6
.L080622CE:
	cmp	r2, #0
	beq	.L080622DE
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L080622DE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080622CE
.L080622E6:
	adds	r5, r2, #0
.L080622E8:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L080622F8
.L080622F2:
	adds	r0, #0x10
	cmp	r0, r3
	bne	.L080622F2
.L080622F8:
	cmp	r1, #0
	beq	.L08062302
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08062302:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806230E:
	ldr	r1, [sp, #0x1c4]
	ldr	r2, [pc, #0x74]
	adds	r0, r1, r2
	ldr	r0, [r0]
	movs	r3, #0x82
	lsls	r3, r3, #3
	adds	r0, r0, r3
	bl	func_0800C610
	ldr	r4, [sp, #0x1cc]
	ldr	r1, [r4, #0x18]
	ldr	r5, [sp, #0x220]
	adds	r1, r1, r5
	adds	r1, #0x12
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r4, #0x20
	str	r4, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r7, [sp, #0x1cc]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x14
	ldr	r2, [sp, #0x238]
	lsrs	r1, r2, #0x10
	movs	r2, #0
	str	r2, [sp]
	str	r4, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #0x94
	mov	r3, sl
	str	r0, [r3, #4]
	ldr	r0, [pc, #0x30]
	str	r0, [r3, #8]
	ldr	r0, [pc, #0x30]
	str	r0, [r3, #0xc]
	ldr	r4, [sp, #0x1c4]
	ldr	r5, [pc, #0x30]
	adds	r6, r4, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08062398
	cmp	r1, #0
	beq	.L0806237E
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L0806237E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08062468
	.word	0x058C0000
	.word	0x85980000
	.word	0x8618084D
	.word	0x0594084D
	.byte	0x00
	.byte	0x00
.L08062398:
	mov	sb, r1
	movs	r0, #1
	add	r1, sp, #0x198
	str	r0, [r1]
	ldr	r2, [r6]
	mov	r4, sb
	subs	r0, r4, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x194
	str	r4, [r0]
	adds	r5, r1, #0
	ldr	r0, [r1]
	add	r3, sp, #0x194
	adds	r1, r2, #0
	cmp	r4, r0
	bhs	.L080623BA
	adds	r3, r5, #0
.L080623BA:
	ldr	r0, [r3]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080623DA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080623D6
	mov	r0, r8
	bl	func_080D3378
.L080623D6:
	ldr	r1, [r6]
	b	.L080623DE
.L080623DA:
	movs	r0, #0
	mov	r8, r0
.L080623DE:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sb
	beq	.L08062402
.L080623EA:
	cmp	r3, #0
	beq	.L080623FA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080623FA:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sb
	bne	.L080623EA
.L08062402:
	adds	r5, r3, #0
	add	r0, sp, #0x198
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08062420
	cmp	r5, #0
	beq	.L0806241C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L0806241C:
	adds	r5, #0x10
	b	.L08062442
.L08062420:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08062440
.L08062428:
	cmp	r2, #0
	beq	.L08062438
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08062438:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08062428
.L08062440:
	adds	r5, r2, #0
.L08062442:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L08062452
.L0806244C:
	adds	r0, #0x10
	cmp	r0, r3
	bne	.L0806244C
.L08062452:
	cmp	r1, #0
	beq	.L0806245C
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0806245C:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08062468:
	ldr	r2, [sp, #0x1c4]
	ldr	r3, [pc, #0x84]
	adds	r0, r2, r3
	ldr	r0, [r0]
	movs	r4, #0x82
	lsls	r4, r4, #3
	adds	r0, r0, r4
	bl	func_0800C548
	ldr	r5, [sp, #0x1cc]
	ldr	r1, [r5, #0x18]
	ldr	r7, [sp, #0x1d0]
	lsls	r5, r7, #6
	adds	r1, r1, r5
	adds	r1, #0x32
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r4, #0x20
	str	r4, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r1, [sp, #0x1cc]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x34
	ldr	r2, [sp, #0x1e8]
	lsrs	r1, r2, #0x10
	movs	r2, #0
	str	r2, [sp]
	str	r4, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	adds	r3, r7, #0
	adds	r3, #3
	str	r3, [sp, #0x1d0]
	lsls	r0, r3, #3
	mov	r5, sl
	strh	r0, [r5]
	str	r4, [r5, #4]
	ldr	r0, [pc, #0x34]
	str	r0, [r5, #8]
	ldr	r0, [pc, #0x34]
	str	r0, [r5, #0xc]
	ldr	r7, [sp, #0x1c4]
	ldr	r0, [pc, #0x34]
	adds	r6, r7, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08062500
	cmp	r1, #0
	beq	.L080624E2
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L080624E2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r5, [sp, #0x1d0]
	lsls	r5, r5, #6
	str	r5, [sp, #0x220]
	b	.L080625D6
	.word	0x0000058C
	.word	0x084D7AF8
	.word	0x084D7B78
	.word	0x00000594
.L08062500:
	mov	sb, r1
	movs	r0, #1
	add	r1, sp, #0x1a0
	str	r0, [r1]
	ldr	r2, [r6]
	mov	r7, sb
	subs	r0, r7, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x19c
	str	r4, [r0]
	adds	r5, r1, #0
	ldr	r0, [r1]
	add	r3, sp, #0x19c
	adds	r1, r2, #0
	cmp	r4, r0
	bhs	.L08062522
	adds	r3, r5, #0
.L08062522:
	ldr	r0, [r3]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08062542
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806253E
	mov	r0, r8
	bl	func_080D3378
.L0806253E:
	ldr	r1, [r6]
	b	.L08062546
.L08062542:
	movs	r0, #0
	mov	r8, r0
.L08062546:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r0, [sp, #0x1d0]
	lsls	r0, r0, #6
	str	r0, [sp, #0x220]
	cmp	r2, sb
	beq	.L08062570
.L08062558:
	cmp	r3, #0
	beq	.L08062568
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062568:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sb
	bne	.L08062558
.L08062570:
	adds	r5, r3, #0
	add	r0, sp, #0x1a0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806258E
	cmp	r5, #0
	beq	.L0806258A
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L0806258A:
	adds	r5, #0x10
	b	.L080625B0
.L0806258E:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080625AE
.L08062596:
	cmp	r2, #0
	beq	.L080625A6
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L080625A6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08062596
.L080625AE:
	adds	r5, r2, #0
.L080625B0:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L080625C0
.L080625BA:
	adds	r0, #0x10
	cmp	r0, r3
	bne	.L080625BA
.L080625C0:
	cmp	r1, #0
	beq	.L080625CA
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080625CA:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080625D6:
	ldr	r1, [sp, #0x1c4]
	ldr	r2, [pc, #0x74]
	adds	r0, r1, r2
	ldr	r0, [r0]
	movs	r3, #0xbe
	lsls	r3, r3, #3
	adds	r0, r0, r3
	bl	func_0800CFA4
	ldr	r4, [sp, #0x1cc]
	ldr	r1, [r4, #0x18]
	ldr	r5, [sp, #0x220]
	adds	r1, r1, r5
	adds	r1, #0x12
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r4, #0x20
	str	r4, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r7, [sp, #0x1cc]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x14
	ldr	r2, [sp, #0x260]
	lsrs	r1, r2, #0x10
	movs	r2, #0
	str	r2, [sp]
	str	r4, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #0x94
	mov	r3, sl
	str	r0, [r3, #4]
	ldr	r0, [pc, #0x30]
	str	r0, [r3, #8]
	ldr	r0, [pc, #0x30]
	str	r0, [r3, #0xc]
	ldr	r4, [sp, #0x1c4]
	ldr	r5, [pc, #0x30]
	adds	r6, r4, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08062660
	cmp	r1, #0
	beq	.L08062646
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08062646:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08062730
	.word	0x058C0000
	.word	0x83180000
	.word	0x8398084D
	.word	0x0594084D
	.byte	0x00
	.byte	0x00
.L08062660:
	mov	sb, r1
	movs	r0, #1
	add	r1, sp, #0x1a8
	str	r0, [r1]
	ldr	r2, [r6]
	mov	r4, sb
	subs	r0, r4, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x1a4
	str	r4, [r0]
	adds	r5, r1, #0
	ldr	r0, [r1]
	add	r3, sp, #0x1a4
	adds	r1, r2, #0
	cmp	r4, r0
	bhs	.L08062682
	adds	r3, r5, #0
.L08062682:
	ldr	r0, [r3]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080626A2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806269E
	mov	r0, r8
	bl	func_080D3378
.L0806269E:
	ldr	r1, [r6]
	b	.L080626A6
.L080626A2:
	movs	r0, #0
	mov	r8, r0
.L080626A6:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sb
	beq	.L080626CA
.L080626B2:
	cmp	r3, #0
	beq	.L080626C2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080626C2:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sb
	bne	.L080626B2
.L080626CA:
	adds	r5, r3, #0
	add	r0, sp, #0x1a8
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080626E8
	cmp	r5, #0
	beq	.L080626E4
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L080626E4:
	adds	r5, #0x10
	b	.L0806270A
.L080626E8:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08062708
.L080626F0:
	cmp	r2, #0
	beq	.L08062700
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08062700:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080626F0
.L08062708:
	adds	r5, r2, #0
.L0806270A:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L0806271A
.L08062714:
	adds	r0, #0x10
	cmp	r0, r3
	bne	.L08062714
.L0806271A:
	cmp	r1, #0
	beq	.L08062724
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08062724:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08062730:
	ldr	r2, [sp, #0x1c4]
	ldr	r3, [pc, #0x80]
	adds	r0, r2, r3
	ldr	r0, [r0]
	movs	r4, #0xbe
	lsls	r4, r4, #3
	adds	r0, r0, r4
	bl	func_0800CE4C
	ldr	r5, [sp, #0x1cc]
	ldr	r1, [r5, #0x18]
	ldr	r7, [sp, #0x1d0]
	lsls	r5, r7, #6
	adds	r1, r1, r5
	adds	r1, #0x32
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r4, #0x20
	str	r4, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r1, [sp, #0x1cc]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x34
	ldr	r2, [sp, #0x1e8]
	lsrs	r1, r2, #0x10
	movs	r2, #0
	str	r2, [sp]
	str	r4, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	adds	r3, r7, #0
	adds	r3, #3
	str	r3, [sp, #0x1d0]
	lsls	r0, r3, #3
	mov	r5, sl
	strh	r0, [r5]
	str	r4, [r5, #4]
	ldr	r0, [pc, #0x30]
	str	r0, [r5, #8]
	ldr	r0, [pc, #0x30]
	str	r0, [r5, #0xc]
	ldr	r7, [sp, #0x1c4]
	ldr	r0, [pc, #0x30]
	adds	r6, r7, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080627C4
	cmp	r1, #0
	beq	.L080627AA
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L080627AA:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08062894
	.word	0x058C0000
	.word	0x91B80000
	.word	0x9238084D
	.word	0x0594084D
	.byte	0x00
	.byte	0x00
.L080627C4:
	mov	sb, r1
	movs	r0, #1
	add	r1, sp, #0x1b0
	str	r0, [r1]
	ldr	r2, [r6]
	mov	r5, sb
	subs	r0, r5, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x1ac
	str	r4, [r0]
	adds	r5, r1, #0
	ldr	r0, [r1]
	add	r3, sp, #0x1ac
	adds	r1, r2, #0
	cmp	r4, r0
	bhs	.L080627E6
	adds	r3, r5, #0
.L080627E6:
	ldr	r0, [r3]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08062806
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08062802
	mov	r0, r8
	bl	func_080D3378
.L08062802:
	ldr	r1, [r6]
	b	.L0806280A
.L08062806:
	movs	r0, #0
	mov	r8, r0
.L0806280A:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sb
	beq	.L0806282E
.L08062816:
	cmp	r3, #0
	beq	.L08062826
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062826:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sb
	bne	.L08062816
.L0806282E:
	adds	r5, r3, #0
	add	r0, sp, #0x1b0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806284C
	cmp	r5, #0
	beq	.L08062848
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08062848:
	adds	r5, #0x10
	b	.L0806286E
.L0806284C:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806286C
.L08062854:
	cmp	r2, #0
	beq	.L08062864
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08062864:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08062854
.L0806286C:
	adds	r5, r2, #0
.L0806286E:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L0806287E
.L08062878:
	adds	r0, #0x10
	cmp	r0, r3
	bne	.L08062878
.L0806287E:
	cmp	r1, #0
	beq	.L08062888
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08062888:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08062894:
	ldr	r2, [sp, #0x1c4]
	ldr	r3, [pc, #0x8c]
	adds	r0, r2, r3
	ldr	r0, [r0]
	movs	r4, #0xbe
	lsls	r4, r4, #3
	adds	r0, r0, r4
	bl	func_0800CFD4
	ldr	r5, [sp, #0x1cc]
	ldr	r1, [r5, #0x18]
	ldr	r7, [sp, #0x1d0]
	lsls	r5, r7, #6
	adds	r1, r1, r5
	adds	r1, #0x12
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r4, #0x20
	str	r4, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r1, [sp, #0x1cc]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x14
	ldr	r2, [sp, #0x260]
	lsrs	r1, r2, #0x10
	movs	r2, #0
	str	r2, [sp]
	str	r4, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	adds	r3, r7, #0
	adds	r3, #3
	str	r3, [sp, #0x1d0]
	lsls	r2, r3, #3
	mov	r5, sl
	strh	r2, [r5]
	str	r4, [r5, #4]
	ldr	r0, [pc, #0x3c]
	str	r0, [r5, #8]
	ldr	r0, [pc, #0x3c]
	str	r0, [r5, #0xc]
	ldr	r7, [sp, #0x1c4]
	ldr	r0, [pc, #0x3c]
	adds	r6, r7, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08062934
	cmp	r1, #0
	beq	.L0806290E
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L0806290E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r7, [sp, #0x1d0]
	lsls	r7, r7, #6
	str	r7, [sp, #0x220]
	ldr	r0, [sp, #0x1d0]
	adds	r0, #3
	str	r0, [sp, #0x210]
	str	r2, [sp, #0x21c]
	b	.L08062A16
	.word	0x0000058C
	.word	0x084D9118
	.word	0x084D9198
	.word	0x00000594
.L08062934:
	mov	sb, r1
	movs	r0, #1
	add	r1, sp, #0x1b8
	str	r0, [r1]
	ldr	r2, [r6]
	mov	r3, sb
	subs	r0, r3, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x1b4
	str	r4, [r0]
	adds	r5, r1, #0
	ldr	r0, [r1]
	add	r3, sp, #0x1b4
	adds	r1, r2, #0
	cmp	r4, r0
	bhs	.L08062956
	adds	r3, r5, #0
.L08062956:
	ldr	r0, [r3]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08062976
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08062972
	mov	r0, r8
	bl	func_080D3378
.L08062972:
	ldr	r1, [r6]
	b	.L0806297A
.L08062976:
	movs	r0, #0
	mov	r8, r0
.L0806297A:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r4, [sp, #0x1d0]
	lsls	r4, r4, #6
	str	r4, [sp, #0x220]
	ldr	r5, [sp, #0x1d0]
	adds	r5, #3
	str	r5, [sp, #0x210]
	ldr	r7, [sp, #0x1d0]
	lsls	r7, r7, #3
	str	r7, [sp, #0x21c]
	cmp	r2, sb
	beq	.L080629B0
.L08062998:
	cmp	r3, #0
	beq	.L080629A8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080629A8:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sb
	bne	.L08062998
.L080629B0:
	adds	r5, r3, #0
	add	r0, sp, #0x1b8
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080629CE
	cmp	r5, #0
	beq	.L080629CA
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L080629CA:
	adds	r5, #0x10
	b	.L080629F0
.L080629CE:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080629EE
.L080629D6:
	cmp	r2, #0
	beq	.L080629E6
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L080629E6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080629D6
.L080629EE:
	adds	r5, r2, #0
.L080629F0:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L08062A00
.L080629FA:
	adds	r0, #0x10
	cmp	r0, r3
	bne	.L080629FA
.L08062A00:
	cmp	r1, #0
	beq	.L08062A0A
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08062A0A:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08062A16:
	ldr	r1, [sp, #0x1c4]
	ldr	r2, [pc, #0x78]
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r3, [pc, #0x78]
	adds	r0, r0, r3
	bl	func_0809A460
	ldr	r4, [sp, #0x1cc]
	ldr	r1, [r4, #0x18]
	ldr	r5, [sp, #0x220]
	adds	r1, r1, r5
	adds	r1, #0x16
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r4, #0x20
	str	r4, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r7, [sp, #0x1cc]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x18
	ldr	r2, [sp, #0x1e4]
	lsrs	r1, r2, #0x10
	movs	r2, #0
	str	r2, [sp]
	str	r4, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	add	r3, sp, #0x21c
	ldrh	r4, [r3]
	mov	r3, sl
	strh	r4, [r3]
	movs	r0, #0x94
	str	r0, [r3, #4]
	ldr	r0, [pc, #0x34]
	str	r0, [r3, #8]
	ldr	r0, [pc, #0x34]
	str	r0, [r3, #0xc]
	ldr	r4, [sp, #0x1c4]
	ldr	r5, [pc, #0x34]
	adds	r6, r4, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08062AA8
	cmp	r1, #0
	beq	.L08062A8A
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08062A8A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08062B78
	.word	0x058C0000
	.word	0x22140000
	.word	0x8E980000
	.word	0x8F18084D
	.word	0x0594084D
	.byte	0x00
	.byte	0x00
.L08062AA8:
	mov	sb, r1
	movs	r0, #1
	add	r1, sp, #0x1c0
	str	r0, [r1]
	ldr	r2, [r6]
	mov	r4, sb
	subs	r0, r4, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x1bc
	str	r4, [r0]
	adds	r5, r1, #0
	ldr	r0, [r1]
	add	r3, sp, #0x1bc
	adds	r1, r2, #0
	cmp	r4, r0
	bhs	.L08062ACA
	adds	r3, r5, #0
.L08062ACA:
	ldr	r0, [r3]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08062AEA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08062AE6
	mov	r0, r8
	bl	func_080D3378
.L08062AE6:
	ldr	r1, [r6]
	b	.L08062AEE
.L08062AEA:
	movs	r0, #0
	mov	r8, r0
.L08062AEE:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sb
	beq	.L08062B12
.L08062AFA:
	cmp	r3, #0
	beq	.L08062B0A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062B0A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sb
	bne	.L08062AFA
.L08062B12:
	adds	r5, r3, #0
	add	r0, sp, #0x1c0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08062B30
	cmp	r5, #0
	beq	.L08062B2C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08062B2C:
	adds	r5, #0x10
	b	.L08062B52
.L08062B30:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08062B50
.L08062B38:
	cmp	r2, #0
	beq	.L08062B48
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08062B48:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08062B38
.L08062B50:
	adds	r5, r2, #0
.L08062B52:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L08062B62
.L08062B5C:
	adds	r0, #0x10
	cmp	r0, r3
	bne	.L08062B5C
.L08062B62:
	cmp	r1, #0
	beq	.L08062B6C
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08062B6C:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08062B78:
	ldr	r2, [sp, #0x1c4]
	ldr	r3, [pc, #0x60]
	adds	r0, r2, r3
	ldr	r0, [r0]
	adds	r0, #0x14
	bl	func_08009B00
	ldr	r4, [sp, #0x1cc]
	ldr	r1, [r4, #0x18]
	ldr	r5, [sp, #0x220]
	adds	r1, r1, r5
	adds	r1, #0x32
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r4, #0x20
	str	r4, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r7, [sp, #0x1cc]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x34
	ldr	r2, [sp, #0x1ec]
	lsrs	r1, r2, #0x10
	movs	r2, #0
	str	r2, [sp]
	str	r4, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x210]
	lsls	r1, r3, #0x13
	asrs	r1, r1, #0x10
	ldr	r0, [sp, #0x1cc]
	bl	func_08075A80
	ldr	r0, [sp, #0x1c4]
	movs	r3, #0xa7
	lsls	r3, r3, #2
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000058C
	.size func_08061B44, .-func_08061B44

@ ------------------------------------------------------------
@ func_08062BE0  @ ROM 0x062BE0  (3932 bytes, 1812 ins)  [Stan: func_08062E9C @ 08062E9C]
@   refs: 0x080E6E98, 0x080FB144, 0x080FB14C, 0x080FB154, 0x080FB15C, 0x080FB160, 0x080FB164, 0x080FB168 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08062BE0
	.type func_08062BE0, %function
func_08062BE0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xf4
	str	r0, [sp, #0xa8]
	ldr	r0, [sp, #0x114]
	str	r0, [sp]
	ldr	r0, [sp, #0xa8]
	bl	func_0807685C
	ldr	r0, [sp, #0xa8]
	ldr	r2, [pc, #0xec]
	adds	r1, r0, r2
	ldr	r0, [pc, #0xec]
	str	r0, [r1]
	movs	r0, #0xf
	add	r4, sp, #0x14
	add	r3, sp, #0x18
	mov	r8, r3
	mov	r5, sp
	adds	r5, #0x24
	str	r5, [sp, #0xe8]
	mov	r6, sp
	adds	r6, #0x30
	str	r6, [sp, #0xac]
	mov	r1, sp
	adds	r1, #0x34
	str	r1, [sp, #0xb0]
	mov	r2, sp
	adds	r2, #0x40
	str	r2, [sp, #0xb4]
	mov	r3, sp
	adds	r3, #0x4c
	str	r3, [sp, #0xb8]
	adds	r5, #0x34
	str	r5, [sp, #0xbc]
	adds	r6, #0x34
	str	r6, [sp, #0xc0]
	adds	r1, #0x3c
	str	r1, [sp, #0xc4]
	adds	r2, #0x3c
	str	r2, [sp, #0xc8]
	movs	r1, #1
	rsbs	r1, r1, #0
.L08062C3C:
	subs	r0, #1
	cmp	r0, r1
	bne	.L08062C3C
	ldr	r3, [sp, #0xa8]
	ldr	r0, [r3]
	bl	func_08008918
	adds	r7, r0, #0
	movs	r5, #6
	movs	r6, #2
	add	r0, sp, #0x14
	strh	r5, [r0]
	strh	r6, [r4, #2]
	ldr	r0, [sp, #0x14]
	ldr	r1, [sp, #0xa8]
	ldr	r2, [pc, #0x94]
	adds	r4, r1, r2
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r1, [pc, #0x8c]
	add	r0, sp, #0x18
	strh	r5, [r0]
	mov	r3, r8
	strh	r6, [r3, #2]
	ldr	r0, [sp, #0x18]
	str	r1, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	movs	r3, #0xc0
	lsls	r3, r3, #1
	add	r0, sp, #4
	adds	r1, r4, #0
	ldr	r2, [pc, #0x70]
	bl	func_08008F14
	add	r4, sp, #4
	mov	sb, r4
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L08062D14
	cmp	r1, #0
	beq	.L08062CA8
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062CA8:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	ldr	r3, [sp, #0xa8]
	movs	r4, #0xe8
	lsls	r4, r4, #3
	adds	r3, r3, r4
	mov	sl, r3
	ldr	r6, [pc, #0x40]
	ldr	r5, [sp, #0xa8]
	adds	r6, r5, r6
	str	r6, [sp, #0xd8]
	ldr	r0, [pc, #0x3c]
	adds	r0, r5, r0
	str	r0, [sp, #0xe0]
	ldr	r1, [pc, #0x3c]
	adds	r1, r5, r1
	str	r1, [sp, #0xe4]
	movs	r2, #0xb5
	lsls	r2, r2, #4
	adds	r2, r5, r2
	str	r2, [sp, #0xcc]
	ldr	r3, [pc, #0x30]
	adds	r3, r5, r3
	str	r3, [sp, #0xd0]
	ldr	r4, [pc, #0x30]
	adds	r4, r5, r4
	str	r4, [sp, #0xd4]
	ldr	r6, [pc, #0x2c]
	adds	r6, r5, r6
	str	r6, [sp, #0xdc]
	b	.L08062E30
	.word	0x000005B4
	.word	0x080E6E98
	.word	0x000005BC
	.word	0x080FB144
	.word	0x06000700
	.word	0x000008C4
	.word	0x00000A48
	.word	0x00000ACC
	.word	0x00000BD4
	.word	0x00000C58
	.word	0x00000CDC
.L08062D14:
	str	r1, [sp, #0xec]
	movs	r0, #1
	str	r0, [sp, #0x20]
	ldr	r1, [r7]
	ldr	r2, [sp, #0xec]
	subs	r0, r2, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x1c]
	add	r2, sp, #0x20
	add	r0, sp, #0x1c
	cmp	r4, #1
	bhs	.L08062D2E
	adds	r0, r2, #0
.L08062D2E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08062D4E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08062D4A
	mov	r0, r8
	bl	func_080D3378
.L08062D4A:
	ldr	r1, [r7]
	b	.L08062D52
.L08062D4E:
	movs	r0, #0
	mov	r8, r0
.L08062D52:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r4, [sp, #0xa8]
	movs	r5, #0xe8
	lsls	r5, r5, #3
	adds	r4, r4, r5
	mov	sl, r4
	ldr	r0, [pc, #0x68]
	ldr	r6, [sp, #0xa8]
	adds	r0, r6, r0
	str	r0, [sp, #0xd8]
	ldr	r1, [pc, #0x64]
	adds	r1, r6, r1
	str	r1, [sp, #0xe0]
	ldr	r4, [pc, #0x64]
	adds	r4, r6, r4
	str	r4, [sp, #0xe4]
	movs	r5, #0xb5
	lsls	r5, r5, #4
	adds	r5, r6, r5
	str	r5, [sp, #0xcc]
	ldr	r0, [pc, #0x58]
	adds	r0, r6, r0
	str	r0, [sp, #0xd0]
	ldr	r1, [pc, #0x58]
	adds	r1, r6, r1
	str	r1, [sp, #0xd4]
	ldr	r4, [pc, #0x54]
	adds	r4, r6, r4
	str	r4, [sp, #0xdc]
	ldr	r5, [sp, #0xec]
	cmp	r2, r5
	beq	.L08062DB2
.L08062D98:
	cmp	r3, #0
	beq	.L08062DA8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062DA8:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0xec]
	cmp	r2, r6
	bne	.L08062D98
.L08062DB2:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L08062DE8
	cmp	r5, #0
	beq	.L08062DCA
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062DCA:
	adds	r5, #0x10
	b	.L08062E0A
	.word	0x08C40000
	.word	0x0A480000
	.word	0x0ACC0000
	.word	0x0BD40000
	.word	0x0C580000
	.word	0x0CDC0000
	.byte	0x00
	.byte	0x00
.L08062DE8:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08062E08
.L08062DF0:
	cmp	r2, #0
	beq	.L08062E00
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062E00:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08062DF0
.L08062E08:
	adds	r5, r2, #0
.L08062E0A:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08062E1A
.L08062E14:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08062E14
.L08062E1A:
	cmp	r1, #0
	beq	.L08062E24
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08062E24:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r6, [sp, #0xf0]
	str	r6, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L08062E30:
	ldr	r3, [pc, #0x4c]
	movs	r1, #6
	movs	r2, #2
	add	r0, sp, #0x24
	strh	r1, [r0]
	ldr	r0, [sp, #0xe8]
	strh	r2, [r0, #2]
	ldr	r0, [sp, #0x24]
	str	r3, [sp]
	mov	r1, sl
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	movs	r3, #0xc0
	lsls	r3, r3, #1
	add	r0, sp, #4
	mov	r1, sl
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r1, sp, #4
	mov	sb, r1
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L08062E88
	cmp	r1, #0
	beq	.L08062E76
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062E76:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L08062F4E
	.word	0xB14C0000
	.word	0x0880080F
	.byte	0x00
	.byte	0x06
.L08062E88:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r1, [r7]
	mov	r5, sl
	subs	r0, r5, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r2, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L08062EA2
	adds	r0, r2, #0
.L08062EA2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08062EC2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08062EBE
	mov	r0, r8
	bl	func_080D3378
.L08062EBE:
	ldr	r1, [r7]
	b	.L08062EC6
.L08062EC2:
	movs	r0, #0
	mov	r8, r0
.L08062EC6:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08062EEA
.L08062ED2:
	cmp	r3, #0
	beq	.L08062EE2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062EE2:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08062ED2
.L08062EEA:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L08062F06
	cmp	r5, #0
	beq	.L08062F02
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062F02:
	adds	r5, #0x10
	b	.L08062F28
.L08062F06:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08062F26
.L08062F0E:
	cmp	r2, #0
	beq	.L08062F1E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062F1E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08062F0E
.L08062F26:
	adds	r5, r2, #0
.L08062F28:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08062F38
.L08062F32:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08062F32
.L08062F38:
	cmp	r1, #0
	beq	.L08062F42
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08062F42:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r1, [sp, #0xf0]
	str	r1, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L08062F4E:
	movs	r4, #6
	movs	r5, #2
	add	r0, sp, #0x30
	strh	r4, [r0]
	ldr	r2, [sp, #0xac]
	strh	r5, [r2, #2]
	ldr	r0, [sp, #0x30]
	ldr	r1, [sp, #0xd8]
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r1, [pc, #0x48]
	add	r0, sp, #0x34
	strh	r4, [r0]
	ldr	r3, [sp, #0xb0]
	strh	r5, [r3, #2]
	ldr	r0, [sp, #0x34]
	str	r1, [sp]
	ldr	r1, [sp, #0xd8]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	movs	r3, #0xc0
	lsls	r3, r3, #1
	add	r0, sp, #4
	ldr	r1, [sp, #0xd8]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r4, sp, #4
	mov	sb, r4
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L08062FB8
	cmp	r1, #0
	beq	.L08062FA6
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08062FA6:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L0806307E
	.word	0xB1540000
	.word	0x0A00080F
	.byte	0x00
	.byte	0x06
.L08062FB8:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x3c]
	ldr	r1, [r7]
	mov	r3, sl
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x38]
	add	r2, sp, #0x3c
	add	r0, sp, #0x38
	cmp	r4, #1
	bhs	.L08062FD2
	adds	r0, r2, #0
.L08062FD2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08062FF2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08062FEE
	mov	r0, r8
	bl	func_080D3378
.L08062FEE:
	ldr	r1, [r7]
	b	.L08062FF6
.L08062FF2:
	movs	r0, #0
	mov	r8, r0
.L08062FF6:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L0806301A
.L08063002:
	cmp	r3, #0
	beq	.L08063012
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063012:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08063002
.L0806301A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L08063036
	cmp	r5, #0
	beq	.L08063032
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063032:
	adds	r5, #0x10
	b	.L08063058
.L08063036:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08063056
.L0806303E:
	cmp	r2, #0
	beq	.L0806304E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806304E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806303E
.L08063056:
	adds	r5, r2, #0
.L08063058:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08063068
.L08063062:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08063062
.L08063068:
	cmp	r1, #0
	beq	.L08063072
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08063072:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r6, [sp, #0xf0]
	str	r6, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L0806307E:
	ldr	r2, [pc, #0x48]
	movs	r1, #2
	add	r0, sp, #0x40
	strh	r1, [r0]
	ldr	r0, [sp, #0xb4]
	strh	r1, [r0, #2]
	ldr	r0, [sp, #0x40]
	str	r2, [sp]
	ldr	r1, [sp, #0xe0]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	add	r0, sp, #4
	ldr	r1, [sp, #0xe0]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r1, sp, #4
	mov	sb, r1
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L080630D0
	cmp	r1, #0
	beq	.L080630C0
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080630C0:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L08063196
	.word	0x080FB15C
	.word	0x06000B80
.L080630D0:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x48]
	ldr	r1, [r7]
	mov	r5, sl
	subs	r0, r5, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x44]
	add	r2, sp, #0x48
	add	r0, sp, #0x44
	cmp	r4, #1
	bhs	.L080630EA
	adds	r0, r2, #0
.L080630EA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806310A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08063106
	mov	r0, r8
	bl	func_080D3378
.L08063106:
	ldr	r1, [r7]
	b	.L0806310E
.L0806310A:
	movs	r0, #0
	mov	r8, r0
.L0806310E:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08063132
.L0806311A:
	cmp	r3, #0
	beq	.L0806312A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806312A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L0806311A
.L08063132:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x48]
	cmp	r0, #1
	bne	.L0806314E
	cmp	r5, #0
	beq	.L0806314A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806314A:
	adds	r5, #0x10
	b	.L08063170
.L0806314E:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806316E
.L08063156:
	cmp	r2, #0
	beq	.L08063166
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063166:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08063156
.L0806316E:
	adds	r5, r2, #0
.L08063170:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08063180
.L0806317A:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L0806317A
.L08063180:
	cmp	r1, #0
	beq	.L0806318A
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0806318A:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r1, [sp, #0xf0]
	str	r1, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L08063196:
	ldr	r2, [pc, #0x48]
	movs	r1, #2
	add	r0, sp, #0x4c
	strh	r1, [r0]
	ldr	r3, [sp, #0xb8]
	strh	r1, [r3, #2]
	ldr	r0, [sp, #0x4c]
	str	r2, [sp]
	ldr	r1, [sp, #0xe4]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	add	r0, sp, #4
	ldr	r1, [sp, #0xe4]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #4
	mov	sb, r4
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L080631E8
	cmp	r1, #0
	beq	.L080631D8
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080631D8:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L080632AE
	.word	0x080FB160
	.word	0x06000C00
.L080631E8:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x54]
	ldr	r1, [r7]
	mov	r3, sl
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x50]
	add	r2, sp, #0x54
	add	r0, sp, #0x50
	cmp	r4, #1
	bhs	.L08063202
	adds	r0, r2, #0
.L08063202:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08063222
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806321E
	mov	r0, r8
	bl	func_080D3378
.L0806321E:
	ldr	r1, [r7]
	b	.L08063226
.L08063222:
	movs	r0, #0
	mov	r8, r0
.L08063226:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L0806324A
.L08063232:
	cmp	r3, #0
	beq	.L08063242
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063242:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08063232
.L0806324A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x54]
	cmp	r0, #1
	bne	.L08063266
	cmp	r5, #0
	beq	.L08063262
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063262:
	adds	r5, #0x10
	b	.L08063288
.L08063266:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08063286
.L0806326E:
	cmp	r2, #0
	beq	.L0806327E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806327E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806326E
.L08063286:
	adds	r5, r2, #0
.L08063288:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08063298
.L08063292:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08063292
.L08063298:
	cmp	r1, #0
	beq	.L080632A2
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080632A2:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r6, [sp, #0xf0]
	str	r6, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L080632AE:
	ldr	r2, [pc, #0x48]
	movs	r1, #2
	add	r0, sp, #0x58
	strh	r1, [r0]
	ldr	r0, [sp, #0xbc]
	strh	r1, [r0, #2]
	ldr	r0, [sp, #0x58]
	str	r2, [sp]
	ldr	r1, [sp, #0xcc]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	add	r0, sp, #4
	ldr	r1, [sp, #0xcc]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r1, sp, #4
	mov	sb, r1
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L08063300
	cmp	r1, #0
	beq	.L080632F0
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080632F0:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L080633C6
	.word	0x080FB164
	.word	0x06000C80
.L08063300:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x60]
	ldr	r1, [r7]
	mov	r5, sl
	subs	r0, r5, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x5c]
	add	r2, sp, #0x60
	add	r0, sp, #0x5c
	cmp	r4, #1
	bhs	.L0806331A
	adds	r0, r2, #0
.L0806331A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806333A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08063336
	mov	r0, r8
	bl	func_080D3378
.L08063336:
	ldr	r1, [r7]
	b	.L0806333E
.L0806333A:
	movs	r0, #0
	mov	r8, r0
.L0806333E:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08063362
.L0806334A:
	cmp	r3, #0
	beq	.L0806335A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806335A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L0806334A
.L08063362:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x60]
	cmp	r0, #1
	bne	.L0806337E
	cmp	r5, #0
	beq	.L0806337A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806337A:
	adds	r5, #0x10
	b	.L080633A0
.L0806337E:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806339E
.L08063386:
	cmp	r2, #0
	beq	.L08063396
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063396:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08063386
.L0806339E:
	adds	r5, r2, #0
.L080633A0:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080633B0
.L080633AA:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080633AA
.L080633B0:
	cmp	r1, #0
	beq	.L080633BA
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080633BA:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r1, [sp, #0xf0]
	str	r1, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L080633C6:
	ldr	r2, [pc, #0x48]
	movs	r1, #2
	add	r0, sp, #0x64
	strh	r1, [r0]
	ldr	r3, [sp, #0xc0]
	strh	r1, [r3, #2]
	ldr	r0, [sp, #0x64]
	str	r2, [sp]
	ldr	r1, [sp, #0xd0]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	add	r0, sp, #4
	ldr	r1, [sp, #0xd0]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #4
	mov	sb, r4
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L08063418
	cmp	r1, #0
	beq	.L08063408
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063408:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L080634DE
	.word	0x080FB168
	.word	0x06000D00
.L08063418:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x6c]
	ldr	r1, [r7]
	mov	r3, sl
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x68]
	add	r2, sp, #0x6c
	add	r0, sp, #0x68
	cmp	r4, #1
	bhs	.L08063432
	adds	r0, r2, #0
.L08063432:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08063452
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806344E
	mov	r0, r8
	bl	func_080D3378
.L0806344E:
	ldr	r1, [r7]
	b	.L08063456
.L08063452:
	movs	r0, #0
	mov	r8, r0
.L08063456:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L0806347A
.L08063462:
	cmp	r3, #0
	beq	.L08063472
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063472:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08063462
.L0806347A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x6c]
	cmp	r0, #1
	bne	.L08063496
	cmp	r5, #0
	beq	.L08063492
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063492:
	adds	r5, #0x10
	b	.L080634B8
.L08063496:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080634B6
.L0806349E:
	cmp	r2, #0
	beq	.L080634AE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080634AE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806349E
.L080634B6:
	adds	r5, r2, #0
.L080634B8:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080634C8
.L080634C2:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080634C2
.L080634C8:
	cmp	r1, #0
	beq	.L080634D2
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080634D2:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r6, [sp, #0xf0]
	str	r6, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L080634DE:
	ldr	r2, [pc, #0x48]
	movs	r1, #2
	add	r0, sp, #0x70
	strh	r1, [r0]
	ldr	r0, [sp, #0xc4]
	strh	r1, [r0, #2]
	ldr	r0, [sp, #0x70]
	str	r2, [sp]
	ldr	r1, [sp, #0xd4]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	add	r0, sp, #4
	ldr	r1, [sp, #0xd4]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r1, sp, #4
	mov	sb, r1
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L08063530
	cmp	r1, #0
	beq	.L08063520
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063520:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L080635F6
	.word	0x080FB16C
	.word	0x06000D80
.L08063530:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x78]
	ldr	r1, [r7]
	mov	r5, sl
	subs	r0, r5, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x74]
	add	r2, sp, #0x78
	add	r0, sp, #0x74
	cmp	r4, #1
	bhs	.L0806354A
	adds	r0, r2, #0
.L0806354A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806356A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08063566
	mov	r0, r8
	bl	func_080D3378
.L08063566:
	ldr	r1, [r7]
	b	.L0806356E
.L0806356A:
	movs	r0, #0
	mov	r8, r0
.L0806356E:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08063592
.L0806357A:
	cmp	r3, #0
	beq	.L0806358A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806358A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L0806357A
.L08063592:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x78]
	cmp	r0, #1
	bne	.L080635AE
	cmp	r5, #0
	beq	.L080635AA
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080635AA:
	adds	r5, #0x10
	b	.L080635D0
.L080635AE:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080635CE
.L080635B6:
	cmp	r2, #0
	beq	.L080635C6
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080635C6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080635B6
.L080635CE:
	adds	r5, r2, #0
.L080635D0:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080635E0
.L080635DA:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080635DA
.L080635E0:
	cmp	r1, #0
	beq	.L080635EA
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080635EA:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r1, [sp, #0xf0]
	str	r1, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L080635F6:
	ldr	r2, [pc, #0x48]
	movs	r1, #2
	add	r0, sp, #0x7c
	strh	r1, [r0]
	ldr	r3, [sp, #0xc8]
	strh	r1, [r3, #2]
	ldr	r0, [sp, #0x7c]
	str	r2, [sp]
	ldr	r1, [sp, #0xdc]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	add	r0, sp, #4
	ldr	r1, [sp, #0xdc]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #4
	mov	sb, r4
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L08063648
	cmp	r1, #0
	beq	.L08063638
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063638:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L08063716
	.word	0x080FB170
	.word	0x06000E00
.L08063648:
	str	r1, [sp, #0xec]
	movs	r0, #1
	add	r1, sp, #0x84
	str	r0, [r1]
	ldr	r0, [r7]
	ldr	r3, [sp, #0xec]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x80]
	ldr	r0, [r1]
	add	r2, sp, #0x80
	mov	sl, r1
	cmp	r4, r0
	bhs	.L08063666
	mov	r2, sl
.L08063666:
	ldr	r0, [r2]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08063684
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08063688
	mov	r0, r8
	bl	func_080D3378
	b	.L08063688
.L08063684:
	movs	r0, #0
	mov	r8, r0
.L08063688:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r7]
	adds	r3, r5, #0
	ldr	r4, [sp, #0xec]
	cmp	r2, r4
	beq	.L080636B0
.L08063696:
	cmp	r3, #0
	beq	.L080636A6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080636A6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0xec]
	cmp	r2, r5
	bne	.L08063696
.L080636B0:
	adds	r5, r3, #0
	mov	r6, sl
	ldr	r1, [r6]
	cmp	r1, #1
	bne	.L080636CE
	cmp	r5, #0
	beq	.L080636CA
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080636CA:
	adds	r5, #0x10
	b	.L080636F0
.L080636CE:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080636EE
.L080636D6:
	cmp	r2, #0
	beq	.L080636E6
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080636E6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080636D6
.L080636EE:
	adds	r5, r2, #0
.L080636F0:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08063700
.L080636FA:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080636FA
.L08063700:
	cmp	r1, #0
	beq	.L0806370A
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0806370A:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r6, [sp, #0xf0]
	str	r6, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L08063716:
	ldr	r1, [pc, #0x30]
	add	r0, sp, #4
	ldr	r2, [pc, #0x30]
	movs	r3, #0x80
	bl	func_08008F14
	add	r0, sp, #4
	mov	sb, r0
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L08063750
	cmp	r1, #0
	beq	.L0806373E
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806373E:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L0806381E
	.word	0x79180000
	.word	0x0E80084D
	.byte	0x00
	.byte	0x06
.L08063750:
	str	r1, [sp, #0xec]
	movs	r0, #1
	add	r1, sp, #0x8c
	str	r0, [r1]
	ldr	r0, [r7]
	ldr	r5, [sp, #0xec]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x88
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L0806376E
	mov	r0, sl
.L0806376E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806378C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08063790
	mov	r0, r8
	bl	func_080D3378
	b	.L08063790
.L0806378C:
	movs	r0, #0
	mov	r8, r0
.L08063790:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r7]
	adds	r3, r5, #0
	ldr	r6, [sp, #0xec]
	cmp	r2, r6
	beq	.L080637B8
.L0806379E:
	cmp	r3, #0
	beq	.L080637AE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080637AE:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xec]
	cmp	r2, r0
	bne	.L0806379E
.L080637B8:
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080637D6
	cmp	r5, #0
	beq	.L080637D2
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080637D2:
	adds	r5, #0x10
	b	.L080637F8
.L080637D6:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080637F6
.L080637DE:
	cmp	r2, #0
	beq	.L080637EE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080637EE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080637DE
.L080637F6:
	adds	r5, r2, #0
.L080637F8:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08063808
.L08063802:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08063802
.L08063808:
	cmp	r1, #0
	beq	.L08063812
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08063812:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r1, [sp, #0xf0]
	str	r1, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L0806381E:
	ldr	r1, [pc, #0x30]
	add	r0, sp, #4
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r2, sp, #4
	mov	sb, r2
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L08063858
	cmp	r1, #0
	beq	.L08063846
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063846:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L08063922
	.word	0x79980000
	.word	0x0020084D
	.byte	0x00
	.byte	0x05
.L08063858:
	str	r1, [sp, #0xec]
	movs	r0, #1
	add	r1, sp, #0x94
	str	r0, [r1]
	ldr	r0, [r7]
	ldr	r6, [sp, #0xec]
	subs	r0, r6, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x90
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08063876
	mov	r0, sl
.L08063876:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08063894
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08063898
	mov	r0, r8
	bl	func_080D3378
	b	.L08063898
.L08063894:
	movs	r0, #0
	mov	r8, r0
.L08063898:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r7]
	adds	r3, r5, #0
	b	.L080638B6
.L080638A2:
	cmp	r3, #0
	beq	.L080638B2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080638B2:
	adds	r2, #0x10
	adds	r3, #0x10
.L080638B6:
	ldr	r0, [sp, #0xec]
	cmp	r2, r0
	bne	.L080638A2
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080638DA
	cmp	r5, #0
	beq	.L080638D6
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080638D6:
	adds	r5, #0x10
	b	.L080638FC
.L080638DA:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080638FA
.L080638E2:
	cmp	r2, #0
	beq	.L080638F2
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080638F2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080638E2
.L080638FA:
	adds	r5, r2, #0
.L080638FC:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L0806390C
.L08063906:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08063906
.L0806390C:
	cmp	r1, #0
	beq	.L08063916
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08063916:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r1, [sp, #0xf0]
	str	r1, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L08063922:
	ldr	r1, [pc, #0x30]
	add	r0, sp, #4
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r2, sp, #4
	mov	sb, r2
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L0806395C
	cmp	r1, #0
	beq	.L0806394A
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806394A:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L08063A26
	.word	0x84F80000
	.word	0x0F00084D
	.byte	0x00
	.byte	0x06
.L0806395C:
	str	r1, [sp, #0xec]
	movs	r0, #1
	add	r1, sp, #0x9c
	str	r0, [r1]
	ldr	r0, [r7]
	ldr	r6, [sp, #0xec]
	subs	r0, r6, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x98
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L0806397A
	mov	r0, sl
.L0806397A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08063998
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806399C
	mov	r0, r8
	bl	func_080D3378
	b	.L0806399C
.L08063998:
	movs	r0, #0
	mov	r8, r0
.L0806399C:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r7]
	adds	r3, r5, #0
	b	.L080639BA
.L080639A6:
	cmp	r3, #0
	beq	.L080639B6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080639B6:
	adds	r2, #0x10
	adds	r3, #0x10
.L080639BA:
	ldr	r0, [sp, #0xec]
	cmp	r2, r0
	bne	.L080639A6
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080639DE
	cmp	r5, #0
	beq	.L080639DA
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080639DA:
	adds	r5, #0x10
	b	.L08063A00
.L080639DE:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080639FE
.L080639E6:
	cmp	r2, #0
	beq	.L080639F6
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080639F6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080639E6
.L080639FE:
	adds	r5, r2, #0
.L08063A00:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08063A10
.L08063A0A:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08063A0A
.L08063A10:
	cmp	r1, #0
	beq	.L08063A1A
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08063A1A:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r1, [sp, #0xf0]
	str	r1, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L08063A26:
	ldr	r1, [pc, #0x30]
	add	r0, sp, #4
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r2, sp, #4
	mov	sb, r2
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L08063A60
	cmp	r1, #0
	beq	.L08063A4E
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063A4E:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L08063B2A
	.word	0x85780000
	.word	0x0040084D
	.byte	0x00
	.byte	0x05
.L08063A60:
	str	r1, [sp, #0xec]
	movs	r0, #1
	add	r1, sp, #0xa4
	str	r0, [r1]
	ldr	r0, [r7]
	ldr	r6, [sp, #0xec]
	subs	r0, r6, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08063A7E
	mov	r0, sl
.L08063A7E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08063A9C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08063AA0
	mov	r0, r8
	bl	func_080D3378
	b	.L08063AA0
.L08063A9C:
	movs	r0, #0
	mov	r8, r0
.L08063AA0:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r7]
	adds	r3, r5, #0
	b	.L08063ABE
.L08063AAA:
	cmp	r3, #0
	beq	.L08063ABA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063ABA:
	adds	r2, #0x10
	adds	r3, #0x10
.L08063ABE:
	ldr	r0, [sp, #0xec]
	cmp	r2, r0
	bne	.L08063AAA
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L08063AE2
	cmp	r5, #0
	beq	.L08063ADE
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063ADE:
	adds	r5, #0x10
	b	.L08063B04
.L08063AE2:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08063B02
.L08063AEA:
	cmp	r2, #0
	beq	.L08063AFA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063AFA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08063AEA
.L08063B02:
	adds	r5, r2, #0
.L08063B04:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08063B14
.L08063B0E:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08063B0E
.L08063B14:
	cmp	r1, #0
	beq	.L08063B1E
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08063B1E:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r1, [sp, #0xf0]
	str	r1, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L08063B2A:
	ldr	r0, [sp, #0xa8]
	add	sp, #0xf4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08062BE0, .-func_08062BE0

@ ------------------------------------------------------------
@ func_08063B3C  @ ROM 0x063B3C  (84 bytes, 40 ins)  [Stan: func_08063E04 @ 08063E04]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08063B3C
	.type func_08063B3C, %function
func_08063B3C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r7, r2, #0
	cmp	r1, #0xf
	bls	.L08063B4A
	movs	r0, #0
	b	.L08063B88
.L08063B4A:
	lsls	r4, r1, #1
	adds	r4, r4, r1
	lsls	r4, r4, #6
	adds	r4, r4, r1
	lsls	r4, r4, #2
	adds	r4, r4, r0
	add	r1, sp, #4
	movs	r5, #0xc
	movs	r6, #2
	adds	r0, r1, #0
	strh	r5, [r0]
	strh	r6, [r1, #2]
	ldr	r0, [sp, #4]
	movs	r1, #0xd6
	lsls	r1, r1, #4
	adds	r4, r4, r1
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	add	r0, sp, #8
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #8]
	str	r7, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	adds	r0, r4, #0
.L08063B88:
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08063B3C, .-func_08063B3C

@ ------------------------------------------------------------
@ func_08063B90  @ ROM 0x063B90  (12 bytes, 5 ins)  [Stan: func_08063E58 @ 08063E58]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08063B90
	.type func_08063B90, %function
func_08063B90:
	push	{lr}
	bl	func_08076AE0
	movs	r0, #1
	pop	{r1}
	bx	r1
	.size func_08063B90, .-func_08063B90

@ ------------------------------------------------------------
@ func_08063B9C  @ ROM 0x063B9C  (40 bytes, 18 ins)  [Stan: func_08063E64 @ 08063E64]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08063B9C
	.type func_08063B9C, %function
func_08063B9C:
	push	{lr}
	sub	sp, #8
	movs	r1, #0xa
	str	r1, [sp]
	bl	func_0809AC60
	movs	r1, #0x19
	bl	func_080D0692
	str	r0, [sp, #4]
	add	r2, sp, #4
	ldr	r1, [sp]
	mov	r3, sp
	cmp	r1, r0
	bls	.L08063BBC
	adds	r3, r2, #0
.L08063BBC:
	ldr	r0, [r3]
	add	sp, #8
	pop	{r1}
	bx	r1
	.size func_08063B9C, .-func_08063B9C

@ ------------------------------------------------------------
@ func_08063BC4  @ ROM 0x063BC4  (42 bytes, 19 ins)  [Stan: func_08063E8C @ 08063E8C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08063BC4
	.type func_08063BC4, %function
func_08063BC4:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809AF44
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08063BD6
	movs	r0, #0x50
	b	.L08063BE8
.L08063BD6:
	adds	r0, r4, #0
	bl	func_0809AF3C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08063BE6
	movs	r0, #0x38
	b	.L08063BE8
.L08063BE6:
	movs	r0, #0x44
.L08063BE8:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08063BC4, .-func_08063BC4

@ ------------------------------------------------------------
@ func_08063BF0  @ ROM 0x063BF0  (1120 bytes, 527 ins)  [Stan: func_08063EB8 @ 08063EB8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08063BF0
	.type func_08063BF0, %function
func_08063BF0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	str	r0, [sp, #0x3c]
	str	r1, [sp, #0x40]
	str	r2, [sp, #0x44]
	ldr	r1, [sp, #0x8c]
	ldr	r2, [sp, #0x40]
	lsls	r0, r2, #2
	adds	r4, r0, r2
	adds	r5, r4, #5
	mov	sl, r5
	add	r0, sp, #8
	lsls	r2, r5, #3
	strh	r2, [r0]
	movs	r0, #8
	str	r0, [sp, #0xc]
	str	r3, [sp, #0x10]
	str	r1, [sp, #0x14]
	ldr	r7, [sp, #0x3c]
	ldr	r0, [pc, #0x40]
	adds	r6, r7, r0
	mov	r1, sp
	adds	r1, #8
	str	r1, [sp, #0x48]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08063C64
	cmp	r1, #0
	beq	.L08063C40
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r5, r7}
	stm	r0!, {r3, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063C40:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	str	r2, [sp, #0x58]
	adds	r4, #7
	str	r4, [sp, #0x54]
	add	r0, sp, #0x18
	mov	r8, r0
	mov	r1, sl
	lsls	r1, r1, #6
	str	r1, [sp, #0x5c]
	mov	r2, sp
	adds	r2, #0x38
	str	r2, [sp, #0x60]
	b	.L08063D4A
	.word	0x05940000
	.byte	0x00
	.byte	0x00
.L08063C64:
	str	r1, [sp, #0x64]
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r1, [r6]
	ldr	r3, [sp, #0x64]
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r2, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L08063C7E
	adds	r0, r2, #0
.L08063C7E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08063C9E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08063C9A
	mov	r0, sb
	bl	func_080D3378
.L08063C9A:
	ldr	r1, [r6]
	b	.L08063CA2
.L08063C9E:
	movs	r0, #0
	mov	sb, r0
.L08063CA2:
	adds	r5, r0, #0
	str	r5, [sp, #0x68]
	adds	r2, r1, #0
	adds	r3, r5, #0
	mov	r4, sl
	lsls	r4, r4, #3
	str	r4, [sp, #0x58]
	mov	r5, sl
	adds	r5, #2
	str	r5, [sp, #0x54]
	add	r7, sp, #0x18
	mov	r8, r7
	mov	r0, sl
	lsls	r0, r0, #6
	str	r0, [sp, #0x5c]
	mov	r1, sp
	adds	r1, #0x38
	str	r1, [sp, #0x60]
	ldr	r4, [sp, #0x64]
	cmp	r2, r4
	beq	.L08063CE6
.L08063CCC:
	cmp	r3, #0
	beq	.L08063CDC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063CDC:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x64]
	cmp	r2, r5
	bne	.L08063CCC
.L08063CE6:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L08063D02
	cmp	r5, #0
	beq	.L08063CFE
	adds	r0, r5, #0
	ldr	r1, [sp, #0x48]
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063CFE:
	adds	r5, #0x10
	b	.L08063D24
.L08063D02:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08063D22
.L08063D0A:
	cmp	r2, #0
	beq	.L08063D1A
	adds	r0, r2, #0
	ldr	r1, [sp, #0x48]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063D1A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08063D0A
.L08063D22:
	adds	r5, r2, #0
.L08063D24:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08063D34
.L08063D2E:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08063D2E
.L08063D34:
	cmp	r1, #0
	beq	.L08063D3E
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08063D3E:
	ldr	r0, [sp, #0x68]
	add	r0, sb
	ldr	r1, [sp, #0x68]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08063D4A:
	ldr	r2, [sp, #0x3c]
	ldr	r2, [r2, #4]
	str	r2, [sp, #0x4c]
	ldr	r0, [sp, #0x44]
	bl	func_0809AC50
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08063D7C
	mov	r1, sl
	subs	r1, #2
	ldr	r3, [sp, #0x4c]
	ldr	r0, [r3, #0x18]
	lsls	r1, r1, #6
	adds	r0, r0, r1
	adds	r0, #2
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	movs	r1, #0x74
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
.L08063D7C:
	ldr	r0, [sp, #0x44]
	bl	func_08063B9C
	adds	r6, r0, #0
	movs	r4, #0
	cmp	r4, r6
	bhs	.L08063DB2
	movs	r5, #0xa
.L08063D8C:
	ldr	r7, [sp, #0x4c]
	ldr	r0, [r7, #0x18]
	ldr	r2, [sp, #0x54]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r5
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	movs	r1, #0x78
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #2
	adds	r4, #1
	cmp	r4, r6
	blo	.L08063D8C
.L08063DB2:
	movs	r5, #0
	add	r3, sp, #0x58
	ldrh	r4, [r3]
	mov	r3, r8
	strh	r4, [r3]
	ldr	r0, [sp, #0x44]
	bl	func_0809AC2C
	adds	r2, r0, #0
	ldr	r0, [sp, #0x3c]
	ldr	r1, [sp, #0x40]
	bl	func_08063B3C
	mov	r4, r8
	str	r0, [r4, #4]
	movs	r0, #3
	ldr	r7, [sp, #0x40]
	ands	r0, r7
	lsls	r4, r0, #1
	adds	r4, r4, r0
	lsls	r4, r4, #3
	movs	r0, #0xc0
	lsls	r0, r0, #1
	adds	r4, r4, r0
	ldr	r1, [sp, #0x4c]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x5c]
	adds	r0, r0, r2
	adds	r0, #6
	str	r5, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	adds	r1, r4, #0
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	lsls	r4, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r4, r4, r0
	mov	r3, r8
	str	r4, [r3, #8]
	movs	r0, #0xc0
	lsls	r0, r0, #2
	str	r0, [r3, #0xc]
	ldr	r4, [sp, #0x3c]
	ldr	r5, [pc, #0x20]
	adds	r6, r4, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08063E38
	cmp	r1, #0
	beq	.L08063E2C
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x24]
	str	r1, [r0]
.L08063E2C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08063EFE
	.word	0x000005A4
.L08063E38:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x34]
	ldr	r1, [r6]
	mov	r4, sl
	subs	r0, r4, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x30]
	add	r2, sp, #0x34
	add	r0, sp, #0x30
	cmp	r4, #1
	bhs	.L08063E52
	adds	r0, r2, #0
.L08063E52:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08063E72
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08063E6E
	mov	r0, sb
	bl	func_080D3378
.L08063E6E:
	ldr	r1, [r6]
	b	.L08063E76
.L08063E72:
	movs	r0, #0
	mov	sb, r0
.L08063E76:
	adds	r5, r0, #0
	str	r5, [sp, #0x68]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08063E9A
.L08063E82:
	cmp	r3, #0
	beq	.L08063E92
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08063E92:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08063E82
.L08063E9A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x34]
	cmp	r0, #1
	bne	.L08063EB6
	cmp	r5, #0
	beq	.L08063EB2
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x24]
	str	r1, [r0]
.L08063EB2:
	adds	r5, #0x10
	b	.L08063ED8
.L08063EB6:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08063ED6
.L08063EBE:
	cmp	r2, #0
	beq	.L08063ECE
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x24]
	str	r1, [r0]
.L08063ECE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08063EBE
.L08063ED6:
	adds	r5, r2, #0
.L08063ED8:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08063EE8
.L08063EE2:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08063EE2
.L08063EE8:
	cmp	r1, #0
	beq	.L08063EF2
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08063EF2:
	ldr	r0, [sp, #0x68]
	add	r0, sb
	ldr	r1, [sp, #0x68]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08063EFE:
	ldr	r2, [sp, #0x4c]
	ldr	r4, [r2, #0x18]
	ldr	r3, [sp, #0x5c]
	adds	r4, r4, r3
	adds	r4, #0x20
	ldr	r0, [sp, #0x44]
	bl	func_08063BC4
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r6, #0
	str	r6, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	adds	r0, r4, #0
	movs	r2, #6
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [sp, #0x44]
	bl	func_0809AC58
	movs	r1, #0x78
	bl	func_080D0692
	ldr	r4, [sp, #0x4c]
	ldr	r1, [r4, #0x18]
	ldr	r7, [sp, #0x5c]
	adds	r1, r1, r7
	adds	r1, #0x34
	movs	r2, #0x90
	lsls	r2, r2, #1
	str	r5, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r4, #0x18]
	adds	r0, r0, r7
	adds	r0, #0x36
	str	r6, [sp]
	str	r5, [sp, #4]
	movs	r1, #0x6c
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	movs	r5, #0
	ldr	r0, [sp, #0x3c]
	ldr	r1, [pc, #0x2c]
	adds	r4, r0, r1
	ldr	r0, [r4]
	ldrb	r0, [r0, #0x12]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	cmp	r0, #5
	bhi	.L08063F72
	movs	r5, #1
.L08063F72:
	ldr	r0, [sp, #0x44]
	bl	func_0809AC58
	ldr	r1, [r4]
	adds	r4, r0, r5
	ldrb	r0, [r1, #0x11]
	ldr	r2, [sp, #0x60]
	strb	r0, [r2]
	add	r6, sp, #0x38
	cmp	r4, #0x1d
	bhi	.L08063F94
	adds	r5, r4, #0
	movs	r3, #0
	b	.L08063FA8
	.word	0x058C0000
	.byte	0x00
	.byte	0x00
.L08063F94:
	adds	r0, r4, #0
	movs	r1, #0x1e
	bl	func_080D0706
	adds	r5, r0, #0
	adds	r0, r4, #0
	movs	r1, #0x1e
	bl	func_080D0692
	adds	r3, r0, #0
.L08063FA8:
	ldrb	r0, [r6]
	lsls	r1, r0, #0x19
	lsrs	r1, r1, #0x1b
	adds	r2, r5, #0
	subs	r2, #0x1e
	subs	r2, r1, r2
	cmp	r2, #0x1d
	bhi	.L08063FBC
	adds	r3, #1
	b	.L08063FBE
.L08063FBC:
	subs	r2, #0x1e
.L08063FBE:
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r4, #4
	rsbs	r4, r4, #0
	subs	r0, r0, r3
	movs	r1, #3
	ands	r0, r1
	ldrb	r1, [r6]
	ands	r4, r1
	orrs	r4, r0
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r1, r2, #2
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r4, r0
	orrs	r4, r1
	strb	r4, [r6]
	ldr	r3, [sp, #0x4c]
	ldr	r0, [r3, #0x18]
	ldr	r5, [sp, #0x54]
	lsls	r6, r5, #6
	adds	r0, r0, r6
	adds	r0, #0x2a
	lsls	r1, r4, #0x1e
	lsrs	r1, r1, #0xc
	movs	r7, #0xb8
	lsls	r7, r7, #0xf
	adds	r1, r1, r7
	lsrs	r1, r1, #0x10
	movs	r2, #0
	mov	r8, r2
	str	r2, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	lsls	r4, r4, #0x19
	lsrs	r4, r4, #0x1b
	adds	r4, #1
	ldr	r3, [sp, #0x4c]
	ldr	r1, [r3, #0x18]
	adds	r1, r1, r6
	adds	r1, #0x34
	movs	r2, #0x90
	lsls	r2, r2, #1
	str	r5, [sp]
	adds	r0, r4, #0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r4, [sp, #0x4c]
	ldr	r0, [r4, #0x18]
	adds	r0, r0, r6
	adds	r0, #0x36
	mov	r7, r8
	str	r7, [sp]
	str	r5, [sp, #4]
	movs	r1, #0x70
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08063BF0, .-func_08063BF0

@ ------------------------------------------------------------
@ func_08064050  @ ROM 0x064050  (178 bytes, 70 ins)  [Stan: func_08064320 @ 08064320]
@   refs: 0x080E6E88, 0x080FB174, 0x084D8638, 0x084D86B8, 0x084D86D8, 0x084D8758
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08064050
	.type func_08064050, %function
func_08064050:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r0, [pc, #0x58]
	str	r0, [sp]
	adds	r0, r5, #0
	movs	r3, #0x2d
	bl	func_08062BE0
	ldr	r0, [pc, #0x50]
	adds	r1, r5, r0
	ldr	r0, [pc, #0x50]
	str	r0, [r1]
	movs	r6, #0
	movs	r7, #0
	ldr	r1, [pc, #0x4c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800C550
	mov	r8, r0
	cmp	r6, r8
	bhs	.L080640E4
.L08064088:
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r1, r7, #0
	bl	func_0800C5AC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L080640DE
	bl	func_0809B6E4
	cmp	r0, #0
	beq	.L080640CC
	cmp	r0, #1
	bne	.L080640CC
	ldr	r3, [pc, #0x14]
	ldr	r0, [pc, #0x18]
	b	.L080640D0
	.word	0xB1740000
	.word	0x05B4080F
	.word	0x6E880000
	.word	0x058C080E
	.word	0x86380000
	.word	0x86B8084D
	.byte	0x4D
	.byte	0x08
.L080640CC:
	ldr	r3, [pc, #0x34]
	ldr	r0, [pc, #0x38]
.L080640D0:
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_08063BF0
	adds	r6, #1
.L080640DE:
	adds	r7, #1
	cmp	r7, r8
	blo	.L08064088
.L080640E4:
	ldr	r0, [r5, #4]
	lsls	r1, r6, #2
	adds	r1, r1, r6
	adds	r1, #5
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	adds	r0, r5, #0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x084D86D8
	.word	0x084D8758
	.size func_08064050, .-func_08064050

@ ------------------------------------------------------------
@ func_0806410C  @ ROM 0x06410C  (266 bytes, 99 ins)  [Stan: func_080643DC @ 080643DC]
@   refs: 0x080E6E78, 0x080FB17C, 0x084D7AF8, 0x084D7B78, 0x084D7B98, 0x084D7C18, 0x084D7C38, 0x084D7CB8 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806410C
	.type func_0806410C, %function
func_0806410C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r7, r0, #0
	ldr	r0, [pc, #0x6c]
	str	r0, [sp]
	adds	r0, r7, #0
	movs	r3, #0x55
	bl	func_08062BE0
	ldr	r0, [pc, #0x64]
	adds	r1, r7, r0
	ldr	r0, [pc, #0x64]
	str	r0, [r1]
	movs	r1, #0
	mov	r8, r1
	mov	sb, r1
	ldr	r2, [pc, #0x5c]
	adds	r0, r7, r2
	ldr	r0, [r0]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800CE54
	mov	sl, r0
	cmp	r8, sl
	bhs	.L080641F2
.L0806414A:
	ldr	r2, [pc, #0x48]
	adds	r0, r7, r2
	ldr	r0, [r0]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	mov	r1, sb
	bl	func_0800CEF0
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L080641EA
	bl	func_0809B7C8
	cmp	r0, #1
	beq	.L080641C4
	cmp	r0, #1
	blo	.L080641D4
	cmp	r0, #2
	bne	.L080641D4
	ldr	r6, [pc, #0x24]
	ldr	r5, [pc, #0x24]
	adds	r0, r4, #0
	bl	func_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080641A8
	ldr	r6, [pc, #0x1c]
	ldr	r5, [pc, #0x1c]
	b	.L080641D8
	.word	0x080FB17C
	.word	0x000005B4
	.word	0x080E6E78
	.word	0x0000058C
	.word	0x084D7AF8
	.word	0x084D7B78
	.word	0x084D7C38
	.word	0x084D7CB8
.L080641A8:
	adds	r0, r4, #0
	bl	func_0809B870
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080641D8
	ldr	r6, [pc, #4]
	ldr	r5, [pc, #8]
	b	.L080641D8
	.word	0x7D780000
	.word	0x7DF8084D
	.byte	0x4D
	.byte	0x08
.L080641C4:
	ldr	r6, [pc, #4]
	ldr	r5, [pc, #8]
	b	.L080641D8
	.word	0x7B980000
	.word	0x7C18084D
	.byte	0x4D
	.byte	0x08
.L080641D4:
	ldr	r6, [pc, #0x40]
	ldr	r5, [pc, #0x44]
.L080641D8:
	str	r5, [sp]
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	adds	r3, r6, #0
	bl	func_08063BF0
	movs	r2, #1
	add	r8, r2
.L080641EA:
	movs	r0, #1
	add	sb, r0
	cmp	sb, sl
	blo	.L0806414A
.L080641F2:
	ldr	r0, [r7, #4]
	mov	r2, r8
	lsls	r1, r2, #2
	add	r1, r8
	adds	r1, #5
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	adds	r0, r7, #0
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x084D7CD8
	.word	0x084D7D58
	.size func_0806410C, .-func_0806410C

@ ------------------------------------------------------------
@ func_08064220  @ ROM 0x064220  (246 bytes, 94 ins)  [Stan: func_080644F0 @ 080644F0]
@   refs: 0x080E6E68, 0x080FB184, 0x084D91B8, 0x084D9238, 0x084D9258, 0x084D92D8, 0x084D92F8, 0x084D9378 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08064220
	.type func_08064220, %function
func_08064220:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r7, r0, #0
	ldr	r0, [pc, #0x68]
	str	r0, [sp]
	adds	r0, r7, #0
	movs	r3, #0x55
	bl	func_08062BE0
	ldr	r0, [pc, #0x60]
	adds	r1, r7, r0
	ldr	r0, [pc, #0x60]
	str	r0, [r1]
	movs	r1, #0
	mov	r8, r1
	mov	sb, r1
	ldr	r2, [pc, #0x58]
	adds	r0, r7, r2
	ldr	r0, [r0]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800CE54
	mov	sl, r0
	cmp	r8, sl
	bhs	.L080642F2
.L0806425E:
	ldr	r2, [pc, #0x44]
	adds	r0, r7, r2
	ldr	r0, [r0]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	mov	r1, sb
	bl	func_0800CF18
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L080642EA
	bl	func_0809B914
	cmp	r0, #0
	beq	.L080642D4
	cmp	r0, #1
	bne	.L080642D4
	ldr	r6, [pc, #0x24]
	ldr	r5, [pc, #0x24]
	adds	r0, r4, #0
	bl	func_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080642B8
	ldr	r6, [pc, #0x1c]
	ldr	r5, [pc, #0x1c]
	b	.L080642D8
	.word	0x080FB184
	.word	0x000005B4
	.word	0x080E6E68
	.word	0x0000058C
	.word	0x084D91B8
	.word	0x084D9238
	.word	0x084D92F8
	.word	0x084D9378
.L080642B8:
	adds	r0, r4, #0
	bl	func_0809B938
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080642D8
	ldr	r6, [pc, #4]
	ldr	r5, [pc, #8]
	b	.L080642D8
	.word	0x92580000
	.word	0x92D8084D
	.byte	0x4D
	.byte	0x08
.L080642D4:
	ldr	r6, [pc, #0x40]
	ldr	r5, [pc, #0x44]
.L080642D8:
	str	r5, [sp]
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	adds	r3, r6, #0
	bl	func_08063BF0
	movs	r2, #1
	add	r8, r2
.L080642EA:
	movs	r0, #1
	add	sb, r0
	cmp	sb, sl
	blo	.L0806425E
.L080642F2:
	ldr	r0, [r7, #4]
	mov	r2, r8
	lsls	r1, r2, #2
	add	r1, r8
	adds	r1, #5
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	adds	r0, r7, #0
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x084D9398
	.word	0x084D9418
	.size func_08064220, .-func_08064220

@ ------------------------------------------------------------
@ func_08064320  @ ROM 0x064320  (5412 bytes, 2529 ins)  [Stan: func_080645F0 @ 080645F0]
@   refs: 0x080E6E58, 0x080FB170, 0x080FB18C, 0x080FB1A0, 0x080FB1A8, 0x080FB1B4, 0x084D6BF8, 0x084D6C18 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08064320
	.type func_08064320, %function
func_08064320:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x168
	str	r0, [sp, #0xf0]
	ldr	r0, [pc, #0xbc]
	str	r0, [sp]
	ldr	r0, [sp, #0xf0]
	movs	r3, #0x35
	bl	func_0807685C
	ldr	r0, [sp, #0xf0]
	ldr	r2, [pc, #0xb0]
	adds	r1, r0, r2
	ldr	r0, [pc, #0xb0]
	str	r0, [r1]
	movs	r0, #6
	add	r3, sp, #0x28
	mov	r4, sp
	adds	r4, #0x34
	str	r4, [sp, #0x110]
	mov	r5, sp
	adds	r5, #0x40
	str	r5, [sp, #0x114]
	mov	r7, sp
	adds	r7, #0x4c
	str	r7, [sp, #0x118]
	movs	r1, #1
	rsbs	r1, r1, #0
.L0806435E:
	subs	r0, #1
	cmp	r0, r1
	bne	.L0806435E
	ldr	r0, [sp, #0xf0]
	ldr	r2, [pc, #0x90]
	adds	r1, r0, r2
	movs	r0, #0
	str	r0, [r1]
	ldr	r4, [sp, #0xf0]
	ldr	r4, [r4, #4]
	str	r4, [sp, #0xf4]
	ldr	r2, [pc, #0x84]
	movs	r1, #2
	add	r0, sp, #0x28
	strh	r1, [r0]
	strh	r1, [r3, #2]
	ldr	r0, [sp, #0x28]
	ldr	r5, [sp, #0xf0]
	ldr	r7, [pc, #0x7c]
	adds	r4, r5, r7
	str	r2, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r0, [r5]
	bl	func_08008918
	adds	r6, r0, #0
	movs	r0, #0x38
	lsls	r2, r0, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	adds	r1, r4, #0
	movs	r3, #0x80
	bl	func_08008F14
	add	r1, sp, #8
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806440C
	cmp	r1, #0
	beq	.L080643CA
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080643CA:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r5, [sp, #0xf0]
	movs	r7, #0xc8
	lsls	r7, r7, #3
	adds	r5, r5, r7
	mov	sl, r5
	ldr	r1, [pc, #0x28]
	ldr	r0, [sp, #0xf0]
	adds	r1, r0, r1
	str	r1, [sp, #0x10c]
	ldr	r2, [pc, #0x24]
	adds	r2, r0, r2
	str	r2, [sp, #0x130]
	b	.L080644F2
	.word	0xB18C0000
	.word	0x05B4080F
	.word	0x6E580000
	.word	0x2164080E
	.word	0xB1700000
	.word	0x05BC080F
	.word	0x07440000
	.word	0x09480000
	.byte	0x00
	.byte	0x00
.L0806440C:
	str	r1, [sp, #0x160]
	movs	r0, #1
	str	r0, [sp, #0x30]
	ldr	r0, [r6]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x2c]
	add	r1, sp, #0x30
	add	r0, sp, #0x2c
	cmp	r4, #1
	bhs	.L08064426
	adds	r0, r1, #0
.L08064426:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08064444
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08064448
	mov	r0, r8
	bl	func_080D3378
	b	.L08064448
.L08064444:
	movs	r0, #0
	mov	r8, r0
.L08064448:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0xf0]
	movs	r5, #0xc8
	lsls	r5, r5, #3
	adds	r4, r4, r5
	mov	sl, r4
	ldr	r0, [pc, #0x48]
	ldr	r7, [sp, #0xf0]
	adds	r0, r7, r0
	str	r0, [sp, #0x10c]
	ldr	r1, [pc, #0x44]
	adds	r1, r7, r1
	str	r1, [sp, #0x130]
	ldr	r4, [sp, #0x160]
	cmp	r2, r4
	beq	.L08064488
.L0806446E:
	cmp	r3, #0
	beq	.L0806447E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806447E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x160]
	cmp	r2, r5
	bne	.L0806446E
.L08064488:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x30]
	cmp	r0, #1
	bne	.L080644AC
	cmp	r5, #0
	beq	.L080644A0
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080644A0:
	adds	r5, #0x10
	b	.L080644CE
	.word	0x00000744
	.word	0x00000948
.L080644AC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080644CC
.L080644B4:
	cmp	r2, #0
	beq	.L080644C4
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080644C4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080644B4
.L080644CC:
	adds	r5, r2, #0
.L080644CE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080644DE
.L080644D8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080644D8
.L080644DE:
	cmp	r0, #0
	beq	.L080644E6
	bl	func_080CFAE4
.L080644E6:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r1, [sp, #0x164]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080644F2:
	ldr	r3, [pc, #0x60]
	movs	r1, #4
	movs	r2, #2
	add	r0, sp, #0x34
	strh	r1, [r0]
	ldr	r4, [sp, #0x110]
	strh	r2, [r4, #2]
	ldr	r0, [sp, #0x34]
	str	r3, [sp]
	mov	r1, sl
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r5, [sp, #0xf0]
	ldr	r0, [r5]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	movs	r7, #0x3c
	lsls	r2, r7, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	mov	r1, sl
	bl	func_08008F14
	add	r0, sp, #8
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08064558
	cmp	r1, #0
	beq	.L0806454A
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806454A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08064618
	.word	0xB1A00000
	.byte	0x0F
	.byte	0x08
.L08064558:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x3c]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x38]
	add	r1, sp, #0x3c
	add	r0, sp, #0x38
	cmp	r4, #1
	bhs	.L08064570
	adds	r0, r1, #0
.L08064570:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806458E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08064592
	mov	r0, r8
	bl	func_080D3378
	b	.L08064592
.L0806458E:
	movs	r0, #0
	mov	r8, r0
.L08064592:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080645B6
.L0806459E:
	cmp	r3, #0
	beq	.L080645AE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080645AE:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L0806459E
.L080645B6:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L080645D2
	cmp	r5, #0
	beq	.L080645CE
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080645CE:
	adds	r5, #0x10
	b	.L080645F4
.L080645D2:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080645F2
.L080645DA:
	cmp	r2, #0
	beq	.L080645EA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080645EA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080645DA
.L080645F2:
	adds	r5, r2, #0
.L080645F4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08064604
.L080645FE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080645FE
.L08064604:
	cmp	r0, #0
	beq	.L0806460C
	bl	func_080CFAE4
.L0806460C:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r1, [sp, #0x164]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08064618:
	ldr	r3, [pc, #0x5c]
	movs	r1, #8
	movs	r2, #2
	add	r0, sp, #0x40
	strh	r1, [r0]
	ldr	r4, [sp, #0x114]
	strh	r2, [r4, #2]
	ldr	r0, [sp, #0x40]
	str	r3, [sp]
	ldr	r1, [sp, #0x10c]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r5, [sp, #0xf0]
	ldr	r0, [r5]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #2
	adds	r6, r0, #0
	movs	r7, #0x44
	lsls	r2, r7, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	ldr	r1, [sp, #0x10c]
	bl	func_08008F14
	add	r0, sp, #8
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806467C
	cmp	r1, #0
	beq	.L08064670
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064670:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806473C
	.word	0x080FB1A8
.L0806467C:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x48]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x44]
	add	r1, sp, #0x48
	add	r0, sp, #0x44
	cmp	r4, #1
	bhs	.L08064694
	adds	r0, r1, #0
.L08064694:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080646B2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080646B6
	mov	r0, r8
	bl	func_080D3378
	b	.L080646B6
.L080646B2:
	movs	r0, #0
	mov	r8, r0
.L080646B6:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080646DA
.L080646C2:
	cmp	r3, #0
	beq	.L080646D2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080646D2:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080646C2
.L080646DA:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x48]
	cmp	r0, #1
	bne	.L080646F6
	cmp	r5, #0
	beq	.L080646F2
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080646F2:
	adds	r5, #0x10
	b	.L08064718
.L080646F6:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08064716
.L080646FE:
	cmp	r2, #0
	beq	.L0806470E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806470E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080646FE
.L08064716:
	adds	r5, r2, #0
.L08064718:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08064728
.L08064722:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08064722
.L08064728:
	cmp	r0, #0
	beq	.L08064730
	bl	func_080CFAE4
.L08064730:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r1, [sp, #0x164]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806473C:
	ldr	r3, [pc, #0x5c]
	movs	r1, #0xc
	movs	r2, #2
	add	r0, sp, #0x4c
	strh	r1, [r0]
	ldr	r4, [sp, #0x118]
	strh	r2, [r4, #2]
	ldr	r0, [sp, #0x4c]
	str	r3, [sp]
	ldr	r1, [sp, #0x130]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r5, [sp, #0xf0]
	ldr	r0, [r5]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r6, r0, #0
	movs	r7, #0x54
	lsls	r2, r7, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	ldr	r1, [sp, #0x130]
	bl	func_08008F14
	add	r0, sp, #8
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080647A0
	cmp	r1, #0
	beq	.L08064794
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064794:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08064860
	.word	0x080FB1B4
.L080647A0:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x54]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x50]
	add	r1, sp, #0x54
	add	r0, sp, #0x50
	cmp	r4, #1
	bhs	.L080647B8
	adds	r0, r1, #0
.L080647B8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080647D6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080647DA
	mov	r0, r8
	bl	func_080D3378
	b	.L080647DA
.L080647D6:
	movs	r0, #0
	mov	r8, r0
.L080647DA:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080647FE
.L080647E6:
	cmp	r3, #0
	beq	.L080647F6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080647F6:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080647E6
.L080647FE:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x54]
	cmp	r0, #1
	bne	.L0806481A
	cmp	r5, #0
	beq	.L08064816
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064816:
	adds	r5, #0x10
	b	.L0806483C
.L0806481A:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806483A
.L08064822:
	cmp	r2, #0
	beq	.L08064832
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064832:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08064822
.L0806483A:
	adds	r5, r2, #0
.L0806483C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806484C
.L08064846:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08064846
.L0806484C:
	cmp	r0, #0
	beq	.L08064854
	bl	func_080CFAE4
.L08064854:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r1, [sp, #0x164]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08064860:
	ldr	r2, [sp, #0xf0]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x38]
	movs	r3, #0x6c
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080648A8
	cmp	r1, #0
	beq	.L0806489A
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806489A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806496E
	.word	0x84F80000
	.byte	0x4D
	.byte	0x08
.L080648A8:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x5c]
	ldr	r1, [r6]
	mov	r3, sl
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x58]
	add	r2, sp, #0x5c
	add	r0, sp, #0x58
	cmp	r4, #1
	bhs	.L080648C2
	adds	r0, r2, #0
.L080648C2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080648E2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080648DE
	mov	r0, r8
	bl	func_080D3378
.L080648DE:
	ldr	r1, [r6]
	b	.L080648E6
.L080648E2:
	movs	r0, #0
	mov	r8, r0
.L080648E6:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L0806490A
.L080648F2:
	cmp	r3, #0
	beq	.L08064902
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064902:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080648F2
.L0806490A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x5c]
	cmp	r0, #1
	bne	.L08064926
	cmp	r5, #0
	beq	.L08064922
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064922:
	adds	r5, #0x10
	b	.L08064948
.L08064926:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08064946
.L0806492E:
	cmp	r2, #0
	beq	.L0806493E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806493E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806492E
.L08064946:
	adds	r5, r2, #0
.L08064948:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08064958
.L08064952:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08064952
.L08064958:
	cmp	r1, #0
	beq	.L08064962
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08064962:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806496E:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x2c]
	add	r0, sp, #8
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x20
	bl	func_08008F14
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080649B0
	cmp	r1, #0
	beq	.L080649A0
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080649A0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08064A76
	.word	0x084D8578
	.word	0x05000020
.L080649B0:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x64]
	ldr	r1, [r6]
	mov	r7, sl
	subs	r0, r7, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x60]
	add	r2, sp, #0x64
	add	r0, sp, #0x60
	cmp	r4, #1
	bhs	.L080649CA
	adds	r0, r2, #0
.L080649CA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080649EA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080649E6
	mov	r0, r8
	bl	func_080D3378
.L080649E6:
	ldr	r1, [r6]
	b	.L080649EE
.L080649EA:
	movs	r0, #0
	mov	r8, r0
.L080649EE:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08064A12
.L080649FA:
	cmp	r3, #0
	beq	.L08064A0A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064A0A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080649FA
.L08064A12:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x64]
	cmp	r0, #1
	bne	.L08064A2E
	cmp	r5, #0
	beq	.L08064A2A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064A2A:
	adds	r5, #0x10
	b	.L08064A50
.L08064A2E:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08064A4E
.L08064A36:
	cmp	r2, #0
	beq	.L08064A46
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064A46:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08064A36
.L08064A4E:
	adds	r5, r2, #0
.L08064A50:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08064A60
.L08064A5A:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08064A5A
.L08064A60:
	cmp	r1, #0
	beq	.L08064A6A
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08064A6A:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08064A76:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x70
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08064ABC
	cmp	r1, #0
	beq	.L08064AB0
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064AB0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08064B82
	.word	0x084D8D78
.L08064ABC:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x6c]
	ldr	r1, [r6]
	mov	r3, sl
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x68]
	add	r2, sp, #0x6c
	add	r0, sp, #0x68
	cmp	r4, #1
	bhs	.L08064AD6
	adds	r0, r2, #0
.L08064AD6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08064AF6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08064AF2
	mov	r0, r8
	bl	func_080D3378
.L08064AF2:
	ldr	r1, [r6]
	b	.L08064AFA
.L08064AF6:
	movs	r0, #0
	mov	r8, r0
.L08064AFA:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08064B1E
.L08064B06:
	cmp	r3, #0
	beq	.L08064B16
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064B16:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08064B06
.L08064B1E:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x6c]
	cmp	r0, #1
	bne	.L08064B3A
	cmp	r5, #0
	beq	.L08064B36
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064B36:
	adds	r5, #0x10
	b	.L08064B5C
.L08064B3A:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08064B5A
.L08064B42:
	cmp	r2, #0
	beq	.L08064B52
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064B52:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08064B42
.L08064B5A:
	adds	r5, r2, #0
.L08064B5C:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08064B6C
.L08064B66:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08064B66
.L08064B6C:
	cmp	r1, #0
	beq	.L08064B76
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08064B76:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08064B82:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x71
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08064BC8
	cmp	r1, #0
	beq	.L08064BBC
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064BBC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08064C8E
	.word	0x084D8AF8
.L08064BC8:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x74]
	ldr	r1, [r6]
	mov	r3, sl
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x70]
	add	r2, sp, #0x74
	add	r0, sp, #0x70
	cmp	r4, #1
	bhs	.L08064BE2
	adds	r0, r2, #0
.L08064BE2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08064C02
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08064BFE
	mov	r0, r8
	bl	func_080D3378
.L08064BFE:
	ldr	r1, [r6]
	b	.L08064C06
.L08064C02:
	movs	r0, #0
	mov	r8, r0
.L08064C06:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08064C2A
.L08064C12:
	cmp	r3, #0
	beq	.L08064C22
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064C22:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08064C12
.L08064C2A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x74]
	cmp	r0, #1
	bne	.L08064C46
	cmp	r5, #0
	beq	.L08064C42
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064C42:
	adds	r5, #0x10
	b	.L08064C68
.L08064C46:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08064C66
.L08064C4E:
	cmp	r2, #0
	beq	.L08064C5E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064C5E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08064C4E
.L08064C66:
	adds	r5, r2, #0
.L08064C68:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08064C78
.L08064C72:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08064C72
.L08064C78:
	cmp	r1, #0
	beq	.L08064C82
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08064C82:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08064C8E:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x72
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08064CD4
	cmp	r1, #0
	beq	.L08064CC8
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064CC8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08064D9A
	.word	0x084D8958
.L08064CD4:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x7c]
	ldr	r1, [r6]
	mov	r3, sl
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x78]
	add	r2, sp, #0x7c
	add	r0, sp, #0x78
	cmp	r4, #1
	bhs	.L08064CEE
	adds	r0, r2, #0
.L08064CEE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08064D0E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08064D0A
	mov	r0, r8
	bl	func_080D3378
.L08064D0A:
	ldr	r1, [r6]
	b	.L08064D12
.L08064D0E:
	movs	r0, #0
	mov	r8, r0
.L08064D12:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08064D36
.L08064D1E:
	cmp	r3, #0
	beq	.L08064D2E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064D2E:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08064D1E
.L08064D36:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x7c]
	cmp	r0, #1
	bne	.L08064D52
	cmp	r5, #0
	beq	.L08064D4E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064D4E:
	adds	r5, #0x10
	b	.L08064D74
.L08064D52:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08064D72
.L08064D5A:
	cmp	r2, #0
	beq	.L08064D6A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064D6A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08064D5A
.L08064D72:
	adds	r5, r2, #0
.L08064D74:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08064D84
.L08064D7E:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08064D7E
.L08064D84:
	cmp	r1, #0
	beq	.L08064D8E
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08064D8E:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08064D9A:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x73
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08064DE0
	cmp	r1, #0
	beq	.L08064DD4
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064DD4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08064EA6
	.word	0x084D8CF8
.L08064DE0:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x84]
	ldr	r1, [r6]
	mov	r3, sl
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x80]
	add	r2, sp, #0x84
	add	r0, sp, #0x80
	cmp	r4, #1
	bhs	.L08064DFA
	adds	r0, r2, #0
.L08064DFA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08064E1A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08064E16
	mov	r0, r8
	bl	func_080D3378
.L08064E16:
	ldr	r1, [r6]
	b	.L08064E1E
.L08064E1A:
	movs	r0, #0
	mov	r8, r0
.L08064E1E:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08064E42
.L08064E2A:
	cmp	r3, #0
	beq	.L08064E3A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064E3A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08064E2A
.L08064E42:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x84]
	cmp	r0, #1
	bne	.L08064E5E
	cmp	r5, #0
	beq	.L08064E5A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064E5A:
	adds	r5, #0x10
	b	.L08064E80
.L08064E5E:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08064E7E
.L08064E66:
	cmp	r2, #0
	beq	.L08064E76
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064E76:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08064E66
.L08064E7E:
	adds	r5, r2, #0
.L08064E80:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08064E90
.L08064E8A:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08064E8A
.L08064E90:
	cmp	r1, #0
	beq	.L08064E9A
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08064E9A:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08064EA6:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x77
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08064EEC
	cmp	r1, #0
	beq	.L08064EE0
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064EE0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08064FB8
	.word	0x084D8A78
.L08064EEC:
	str	r1, [sp, #0x160]
	movs	r0, #1
	add	r1, sp, #0x8c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0x160]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x88
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08064F0A
	mov	r0, sl
.L08064F0A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08064F28
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08064F2C
	mov	r0, r8
	bl	func_080D3378
	b	.L08064F2C
.L08064F28:
	movs	r0, #0
	mov	r8, r0
.L08064F2C:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x160]
	cmp	r2, r4
	beq	.L08064F54
.L08064F3A:
	cmp	r3, #0
	beq	.L08064F4A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064F4A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x160]
	cmp	r2, r5
	bne	.L08064F3A
.L08064F54:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L08064F72
	cmp	r5, #0
	beq	.L08064F6E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064F6E:
	adds	r5, #0x10
	b	.L08064F94
.L08064F72:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08064F92
.L08064F7A:
	cmp	r2, #0
	beq	.L08064F8A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064F8A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08064F7A
.L08064F92:
	adds	r5, r2, #0
.L08064F94:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08064FA4
.L08064F9E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08064F9E
.L08064FA4:
	cmp	r0, #0
	beq	.L08064FAC
	bl	func_080CFAE4
.L08064FAC:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08064FB8:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x38]
	movs	r3, #0x7b
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08065000
	cmp	r1, #0
	beq	.L08064FF2
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08064FF2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080650CC
	.word	0x88B80000
	.byte	0x4D
	.byte	0x08
.L08065000:
	str	r1, [sp, #0x160]
	movs	r0, #1
	add	r1, sp, #0x94
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0x160]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x90
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L0806501E
	mov	r0, sl
.L0806501E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806503C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08065040
	mov	r0, r8
	bl	func_080D3378
	b	.L08065040
.L0806503C:
	movs	r0, #0
	mov	r8, r0
.L08065040:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x160]
	cmp	r2, r4
	beq	.L08065068
.L0806504E:
	cmp	r3, #0
	beq	.L0806505E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806505E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x160]
	cmp	r2, r5
	bne	.L0806504E
.L08065068:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L08065086
	cmp	r5, #0
	beq	.L08065082
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065082:
	adds	r5, #0x10
	b	.L080650A8
.L08065086:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080650A6
.L0806508E:
	cmp	r2, #0
	beq	.L0806509E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806509E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806508E
.L080650A6:
	adds	r5, r2, #0
.L080650A8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080650B8
.L080650B2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080650B2
.L080650B8:
	cmp	r0, #0
	beq	.L080650C0
	bl	func_080CFAE4
.L080650C0:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080650CC:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x30]
	add	r0, sp, #8
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08065110
	cmp	r1, #0
	beq	.L080650FE
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080650FE:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080651D8
	.word	0x89380000
	.word	0x0040084D
	.byte	0x00
	.byte	0x05
.L08065110:
	str	r1, [sp, #0x160]
	movs	r0, #1
	add	r1, sp, #0x9c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x160]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x98
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L0806512E
	mov	r0, sl
.L0806512E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806514C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08065150
	mov	r0, r8
	bl	func_080D3378
	b	.L08065150
.L0806514C:
	movs	r0, #0
	mov	r8, r0
.L08065150:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L0806516E
.L0806515A:
	cmp	r3, #0
	beq	.L0806516A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806516A:
	adds	r2, #0x10
	adds	r3, #0x10
.L0806516E:
	ldr	r0, [sp, #0x160]
	cmp	r2, r0
	bne	.L0806515A
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L08065192
	cmp	r5, #0
	beq	.L0806518E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806518E:
	adds	r5, #0x10
	b	.L080651B4
.L08065192:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080651B2
.L0806519A:
	cmp	r2, #0
	beq	.L080651AA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080651AA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806519A
.L080651B2:
	adds	r5, r2, #0
.L080651B4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080651C4
.L080651BE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080651BE
.L080651C4:
	cmp	r0, #0
	beq	.L080651CC
	bl	func_080CFAE4
.L080651CC:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r1, [sp, #0x164]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080651D8:
	ldr	r2, [sp, #0xf0]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x38]
	movs	r3, #0x80
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	adds	r3, #0xa0
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08065220
	cmp	r1, #0
	beq	.L08065212
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065212:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080652EC
	.word	0x77580000
	.byte	0x4D
	.byte	0x08
.L08065220:
	str	r1, [sp, #0x160]
	movs	r0, #1
	add	r1, sp, #0xa4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0x160]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L0806523E
	mov	r0, sl
.L0806523E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806525C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08065260
	mov	r0, r8
	bl	func_080D3378
	b	.L08065260
.L0806525C:
	movs	r0, #0
	mov	r8, r0
.L08065260:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x160]
	cmp	r2, r4
	beq	.L08065288
.L0806526E:
	cmp	r3, #0
	beq	.L0806527E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806527E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x160]
	cmp	r2, r5
	bne	.L0806526E
.L08065288:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L080652A6
	cmp	r5, #0
	beq	.L080652A2
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080652A2:
	adds	r5, #0x10
	b	.L080652C8
.L080652A6:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080652C6
.L080652AE:
	cmp	r2, #0
	beq	.L080652BE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080652BE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080652AE
.L080652C6:
	adds	r5, r2, #0
.L080652C8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080652D8
.L080652D2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080652D2
.L080652D8:
	cmp	r0, #0
	beq	.L080652E0
	bl	func_080CFAE4
.L080652E0:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080652EC:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x38]
	movs	r3, #0x89
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	adds	r3, #0x97
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08065334
	cmp	r1, #0
	beq	.L08065326
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065326:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08065400
	.word	0x6F380000
	.byte	0x4D
	.byte	0x08
.L08065334:
	str	r1, [sp, #0x160]
	movs	r0, #1
	add	r1, sp, #0xac
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0x160]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08065352
	mov	r0, sl
.L08065352:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08065370
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08065374
	mov	r0, r8
	bl	func_080D3378
	b	.L08065374
.L08065370:
	movs	r0, #0
	mov	r8, r0
.L08065374:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x160]
	cmp	r2, r4
	beq	.L0806539C
.L08065382:
	cmp	r3, #0
	beq	.L08065392
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065392:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x160]
	cmp	r2, r5
	bne	.L08065382
.L0806539C:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L080653BA
	cmp	r5, #0
	beq	.L080653B6
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080653B6:
	adds	r5, #0x10
	b	.L080653DC
.L080653BA:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080653DA
.L080653C2:
	cmp	r2, #0
	beq	.L080653D2
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080653D2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080653C2
.L080653DA:
	adds	r5, r2, #0
.L080653DC:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080653EC
.L080653E6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080653E6
.L080653EC:
	cmp	r0, #0
	beq	.L080653F4
	bl	func_080CFAE4
.L080653F4:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08065400:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x38]
	movs	r3, #0x92
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	adds	r3, #0x8e
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08065448
	cmp	r1, #0
	beq	.L0806543A
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806543A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08065514
	.word	0x6DF80000
	.byte	0x4D
	.byte	0x08
.L08065448:
	str	r1, [sp, #0x160]
	movs	r0, #1
	add	r1, sp, #0xb4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0x160]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08065466
	mov	r0, sl
.L08065466:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08065484
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08065488
	mov	r0, r8
	bl	func_080D3378
	b	.L08065488
.L08065484:
	movs	r0, #0
	mov	r8, r0
.L08065488:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x160]
	cmp	r2, r4
	beq	.L080654B0
.L08065496:
	cmp	r3, #0
	beq	.L080654A6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080654A6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x160]
	cmp	r2, r5
	bne	.L08065496
.L080654B0:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L080654CE
	cmp	r5, #0
	beq	.L080654CA
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080654CA:
	adds	r5, #0x10
	b	.L080654F0
.L080654CE:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080654EE
.L080654D6:
	cmp	r2, #0
	beq	.L080654E6
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080654E6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080654D6
.L080654EE:
	adds	r5, r2, #0
.L080654F0:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08065500
.L080654FA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080654FA
.L08065500:
	cmp	r0, #0
	beq	.L08065508
	bl	func_080CFAE4
.L08065508:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08065514:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x30]
	add	r0, sp, #8
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08065558
	cmp	r1, #0
	beq	.L08065546
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065546:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08065620
	.word	0x6F180000
	.word	0x0060084D
	.byte	0x00
	.byte	0x05
.L08065558:
	str	r1, [sp, #0x160]
	movs	r0, #1
	add	r1, sp, #0xbc
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x160]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08065576
	mov	r0, sl
.L08065576:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08065594
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08065598
	mov	r0, r8
	bl	func_080D3378
	b	.L08065598
.L08065594:
	movs	r0, #0
	mov	r8, r0
.L08065598:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080655B6
.L080655A2:
	cmp	r3, #0
	beq	.L080655B2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080655B2:
	adds	r2, #0x10
	adds	r3, #0x10
.L080655B6:
	ldr	r0, [sp, #0x160]
	cmp	r2, r0
	bne	.L080655A2
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080655DA
	cmp	r5, #0
	beq	.L080655D6
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080655D6:
	adds	r5, #0x10
	b	.L080655FC
.L080655DA:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080655FA
.L080655E2:
	cmp	r2, #0
	beq	.L080655F2
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080655F2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080655E2
.L080655FA:
	adds	r5, r2, #0
.L080655FC:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806560C
.L08065606:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08065606
.L0806560C:
	cmp	r0, #0
	beq	.L08065614
	bl	func_080CFAE4
.L08065614:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r1, [sp, #0x164]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08065620:
	ldr	r2, [sp, #0xf0]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x30]
	add	r0, sp, #8
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r3, sp, #8
	mov	sb, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08065664
	cmp	r1, #0
	beq	.L08065652
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065652:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08065730
	.word	0x6BF80000
	.word	0x00A0084D
	.byte	0x01
	.byte	0x06
.L08065664:
	str	r1, [sp, #0x160]
	movs	r0, #1
	add	r1, sp, #0xc4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x160]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08065682
	mov	r0, sl
.L08065682:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080656A0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080656A4
	mov	r0, r8
	bl	func_080D3378
	b	.L080656A4
.L080656A0:
	movs	r0, #0
	mov	r8, r0
.L080656A4:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x160]
	cmp	r2, r4
	beq	.L080656CC
.L080656B2:
	cmp	r3, #0
	beq	.L080656C2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080656C2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x160]
	cmp	r2, r5
	bne	.L080656B2
.L080656CC:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L080656EA
	cmp	r5, #0
	beq	.L080656E6
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080656E6:
	adds	r5, #0x10
	b	.L0806570C
.L080656EA:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806570A
.L080656F2:
	cmp	r2, #0
	beq	.L08065702
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065702:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080656F2
.L0806570A:
	adds	r5, r2, #0
.L0806570C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806571C
.L08065716:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08065716
.L0806571C:
	cmp	r0, #0
	beq	.L08065724
	bl	func_080CFAE4
.L08065724:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08065730:
	ldr	r1, [sp, #0xf0]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x30]
	add	r0, sp, #8
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08065774
	cmp	r1, #0
	beq	.L08065762
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065762:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806583C
	.word	0x6C180000
	.word	0x0220084D
	.byte	0x00
	.byte	0x05
.L08065774:
	str	r1, [sp, #0x160]
	movs	r0, #1
	add	r1, sp, #0xcc
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x160]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08065792
	mov	r0, sl
.L08065792:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080657B0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080657B4
	mov	r0, r8
	bl	func_080D3378
	b	.L080657B4
.L080657B0:
	movs	r0, #0
	mov	r8, r0
.L080657B4:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080657D2
.L080657BE:
	cmp	r3, #0
	beq	.L080657CE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080657CE:
	adds	r2, #0x10
	adds	r3, #0x10
.L080657D2:
	ldr	r0, [sp, #0x160]
	cmp	r2, r0
	bne	.L080657BE
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080657F6
	cmp	r5, #0
	beq	.L080657F2
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080657F2:
	adds	r5, #0x10
	b	.L08065818
.L080657F6:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08065816
.L080657FE:
	cmp	r2, #0
	beq	.L0806580E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806580E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080657FE
.L08065816:
	adds	r5, r2, #0
.L08065818:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08065828
.L08065822:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08065822
.L08065828:
	cmp	r0, #0
	beq	.L08065830
	bl	func_080CFAE4
.L08065830:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r1, [sp, #0x164]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806583C:
	movs	r2, #4
	mov	r8, r2
	movs	r3, #0
	str	r3, [sp, #0xf8]
	.size func_08064320, .-func_08064320

@ ------------------------------------------------------------
@ func_08065844  @ ROM 0x065844  (2314 bytes, 998 ins)  [Stan: sub_08065B14 @ 08065B14]
@   refs: 0x08065894, 0x084D6BF8, 0x084D6C18, 0x084D8138, 0x084D81B8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08065844
	.type func_08065844, %function
func_08065844:
	ldr	r4, [sp, #0xf0]
	ldr	r5, [pc, #0x40]
	adds	r0, r4, r5
	ldr	r0, [r0]
	ldr	r7, [pc, #0x3c]
	adds	r0, r0, r7
	ldr	r1, [sp, #0xf8]
	bl	func_0809FD54
	str	r0, [sp, #0xfc]
	ldr	r0, [sp, #0xf8]
	adds	r0, #1
	str	r0, [sp, #0x138]
	ldr	r1, [sp, #0xfc]
	cmp	r1, #0
	bne	.L08065868
	bl	func_0806614E
.L08065868:
	movs	r0, #8
	str	r0, [sp, #0xc]
	add	r1, sp, #8
	mov	r2, r8
	lsls	r0, r2, #3
	strh	r0, [r1]
	str	r0, [sp, #0x150]
	ldr	r3, [sp, #0xf8]
	cmp	r3, #6
	bhi	.L080658B0
	lsls	r0, r3, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000058C
	.word	0x00001CD4
	.word	0x08065894
	.word	0x08065910
	.word	0x080658C8
	.word	0x08065928
	.word	0x080658B0
	.word	0x08065940
	.word	0x080658F8
	.word	0x080658E0
.L080658B0:
	ldr	r0, [pc, #0xc]
	str	r0, [sp, #0x10]
	ldr	r0, [pc, #0xc]
	str	r0, [sp, #0x14]
	movs	r4, #0x27
	str	r4, [sp, #0x100]
	b	.L0806594C
	.word	0x81380000
	.word	0x81B8084D
	.word	0x4803084D
	.word	0x48039004
	.word	0x25259005
	.word	0xE03A9540
	.word	0x7FF80000
	.word	0x8078084D
	.word	0x4803084D
	.word	0x48039004
	.word	0x272A9005
	.word	0xE02E9740
	.word	0x7F580000
	.word	0x7FD8084D
	.word	0x4803084D
	.word	0x48039004
	.word	0x20299005
	.word	0xE0229040
	.word	0x82780000
	.word	0x82F8084D
	.word	0x4803084D
	.word	0x48039004
	.word	0x21249005
	.word	0xE0169140
	.word	0x7EB80000
	.word	0x7F38084D
	.word	0x4803084D
	.word	0x48039004
	.word	0x22269005
	.word	0xE00A9240
	.word	0x80980000
	.word	0x8118084D
	.word	0x4826084D
	.word	0x48269004
	.word	0x23289005
	.byte	0x40
	.byte	0x93
.L0806594C:
	ldr	r4, [sp, #0xf0]
	ldr	r5, [pc, #0x94]
	adds	r6, r4, r5
	mov	r7, sp
	adds	r7, #8
	str	r7, [sp, #0x104]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080659E8
	cmp	r1, #0
	beq	.L08065970
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065970:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	add	r5, sp, #0x18
	mov	sb, r5
	ldr	r7, [sp, #0xf8]
	lsls	r7, r7, #1
	str	r7, [sp, #0x14c]
	mov	r0, sp
	adds	r0, #0xd8
	str	r0, [sp, #0x11c]
	mov	r1, sp
	adds	r1, #0xdc
	str	r1, [sp, #0x120]
	mov	r2, r8
	lsls	r2, r2, #6
	str	r2, [sp, #0x154]
	mov	r3, sp
	adds	r3, #0xe8
	str	r3, [sp, #0x124]
	mov	r4, sp
	adds	r4, #0xec
	str	r4, [sp, #0x128]
	mov	r5, r8
	adds	r5, #2
	str	r5, [sp, #0x134]
	mov	r7, r8
	adds	r7, #3
	str	r7, [sp, #0x13c]
	movs	r0, #0x70
	lsls	r0, r0, #0x10
	str	r0, [sp, #0x158]
	mov	r1, r8
	adds	r1, #4
	str	r1, [sp, #0x140]
	movs	r2, #0x71
	lsls	r2, r2, #0x10
	str	r2, [sp, #0x15c]
	mov	r3, r8
	adds	r3, #5
	str	r3, [sp, #0x144]
	movs	r4, #0x72
	lsls	r4, r4, #0x10
	str	r4, [sp, #0x108]
	movs	r5, #0x44
	lsls	r5, r5, #0x10
	str	r5, [sp, #0x12c]
	adds	r7, #3
	str	r7, [sp, #0x148]
	ldr	r0, [sp, #0xf8]
	adds	r0, #1
	str	r0, [sp, #0x138]
	b	.L08065B16
	.word	0x81D80000
	.word	0x8258084D
	.word	0x0594084D
	.byte	0x00
	.byte	0x00
.L080659E8:
	str	r1, [sp, #0x160]
	movs	r0, #1
	add	r1, sp, #0xd4
	str	r0, [r1]
	ldr	r3, [r6]
	ldr	r2, [sp, #0x160]
	subs	r0, r2, r3
	asrs	r4, r0, #4
	add	r0, sp, #0xd0
	str	r4, [r0]
	ldr	r2, [r1]
	adds	r1, r3, #0
	cmp	r4, r2
	bhs	.L08065A06
	add	r0, sp, #0xd4
.L08065A06:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08065A26
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08065A22
	mov	r0, sl
	bl	func_080D3378
.L08065A22:
	ldr	r1, [r6]
	b	.L08065A2A
.L08065A26:
	movs	r0, #0
	mov	sl, r0
.L08065A2A:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	adds	r3, r1, #0
	adds	r2, r5, #0
	add	r4, sp, #0x18
	mov	sb, r4
	ldr	r5, [sp, #0xf8]
	lsls	r5, r5, #1
	str	r5, [sp, #0x14c]
	mov	r7, sp
	adds	r7, #0xd8
	str	r7, [sp, #0x11c]
	mov	r0, sp
	adds	r0, #0xdc
	str	r0, [sp, #0x120]
	mov	r1, r8
	lsls	r1, r1, #6
	str	r1, [sp, #0x154]
	mov	r4, sp
	adds	r4, #0xe8
	str	r4, [sp, #0x124]
	mov	r5, sp
	adds	r5, #0xec
	str	r5, [sp, #0x128]
	mov	r7, r8
	adds	r7, #2
	str	r7, [sp, #0x134]
	mov	r0, r8
	adds	r0, #3
	str	r0, [sp, #0x13c]
	movs	r1, #0x70
	lsls	r1, r1, #0x10
	str	r1, [sp, #0x158]
	mov	r4, r8
	adds	r4, #4
	str	r4, [sp, #0x140]
	movs	r5, #0x71
	lsls	r5, r5, #0x10
	str	r5, [sp, #0x15c]
	adds	r7, #3
	str	r7, [sp, #0x144]
	movs	r0, #0x72
	lsls	r0, r0, #0x10
	str	r0, [sp, #0x108]
	movs	r1, #0x44
	lsls	r1, r1, #0x10
	str	r1, [sp, #0x12c]
	adds	r4, #2
	str	r4, [sp, #0x148]
	ldr	r5, [sp, #0xf8]
	adds	r5, #1
	str	r5, [sp, #0x138]
	ldr	r7, [sp, #0x160]
	cmp	r3, r7
	beq	.L08065AB2
.L08065A98:
	cmp	r2, #0
	beq	.L08065AA8
	adds	r0, r2, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065AA8:
	adds	r3, #0x10
	adds	r2, #0x10
	ldr	r0, [sp, #0x160]
	cmp	r3, r0
	bne	.L08065A98
.L08065AB2:
	adds	r5, r2, #0
	ldr	r1, [sp, #0xd4]
	cmp	r1, #1
	bne	.L08065ACE
	cmp	r5, #0
	beq	.L08065ACA
	adds	r0, r5, #0
	ldr	r1, [sp, #0x104]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065ACA:
	adds	r5, #0x10
	b	.L08065AF0
.L08065ACE:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08065AEE
.L08065AD6:
	cmp	r2, #0
	beq	.L08065AE6
	adds	r0, r2, #0
	ldr	r1, [sp, #0x104]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065AE6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08065AD6
.L08065AEE:
	adds	r5, r2, #0
.L08065AF0:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08065B00
.L08065AFA:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08065AFA
.L08065B00:
	cmp	r1, #0
	beq	.L08065B0A
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08065B0A:
	ldr	r0, [sp, #0x164]
	add	r0, sl
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08065B16:
	movs	r0, #0
	mov	r8, r0
	add	r1, sp, #0x150
	ldrh	r2, [r1]
	mov	r1, sb
	strh	r2, [r1]
	ldr	r2, [sp, #0x14c]
	ldr	r3, [sp, #0xf8]
	adds	r4, r2, r3
	lsls	r4, r4, #6
	adds	r4, r4, r3
	lsls	r4, r4, #2
	ldr	r5, [sp, #0xf0]
	adds	r1, r4, r5
	movs	r5, #0xc
	movs	r6, #2
	add	r0, sp, #0xd8
	strh	r5, [r0]
	ldr	r7, [sp, #0x11c]
	strh	r6, [r7, #2]
	ldr	r0, [r0]
	ldr	r2, [pc, #0xa8]
	adds	r1, r1, r2
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r3, [sp, #0xf0]
	ldr	r7, [pc, #0xa0]
	adds	r0, r3, r7
	ldr	r0, [r0]
	ldr	r1, [pc, #0xa0]
	adds	r0, r0, r1
	ldr	r1, [sp, #0x100]
	bl	func_0809F874
	adds	r2, r0, #0
	ldr	r3, [sp, #0xf0]
	adds	r1, r4, r3
	add	r0, sp, #0xdc
	strh	r5, [r0]
	ldr	r5, [sp, #0x120]
	strh	r6, [r5, #2]
	ldr	r0, [r0]
	ldr	r7, [pc, #0x7c]
	adds	r1, r1, r7
	str	r2, [sp]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r0, [sp, #0xf0]
	adds	r4, r4, r0
	adds	r1, r7, #0
	adds	r4, r4, r1
	mov	r2, sb
	str	r4, [r2, #4]
	movs	r0, #3
	ldr	r3, [sp, #0xf8]
	ands	r0, r3
	lsls	r4, r0, #1
	adds	r4, r4, r0
	lsls	r4, r4, #3
	movs	r0, #0xc0
	lsls	r0, r0, #1
	adds	r4, r4, r0
	ldr	r5, [sp, #0xf4]
	ldr	r0, [r5, #0x18]
	ldr	r7, [sp, #0x154]
	adds	r0, r0, r7
	adds	r0, #6
	mov	r1, r8
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	adds	r1, r4, #0
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	lsls	r4, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r4, r4, r0
	mov	r2, sb
	str	r4, [r2, #8]
	movs	r0, #0xc0
	lsls	r0, r0, #2
	str	r0, [r2, #0xc]
	ldr	r3, [sp, #0xf0]
	ldr	r4, [pc, #0x2c]
	adds	r6, r3, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08065BFC
	cmp	r1, #0
	beq	.L08065BE4
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [sp, #0x24]
	str	r1, [r0]
.L08065BE4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08065CCE
	.word	0x00000C4C
	.word	0x0000058C
	.word	0x00001CD4
	.word	0x000005A4
.L08065BFC:
	str	r1, [sp, #0x160]
	movs	r0, #1
	add	r1, sp, #0xe4
	str	r0, [r1]
	ldr	r3, [r6]
	ldr	r4, [sp, #0x160]
	subs	r0, r4, r3
	asrs	r4, r0, #4
	add	r0, sp, #0xe0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	adds	r1, r3, #0
	cmp	r4, r2
	bhs	.L08065C1C
	mov	r0, sl
.L08065C1C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08065C3C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08065C38
	mov	r0, r8
	bl	func_080D3378
.L08065C38:
	ldr	r1, [r6]
	b	.L08065C40
.L08065C3C:
	movs	r0, #0
	mov	r8, r0
.L08065C40:
	adds	r5, r0, #0
	str	r5, [sp, #0x164]
	adds	r3, r1, #0
	adds	r2, r5, #0
	ldr	r5, [sp, #0x160]
	cmp	r3, r5
	beq	.L08065C68
.L08065C4E:
	cmp	r2, #0
	beq	.L08065C5E
	adds	r0, r2, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065C5E:
	adds	r3, #0x10
	adds	r2, #0x10
	ldr	r7, [sp, #0x160]
	cmp	r3, r7
	bne	.L08065C4E
.L08065C68:
	adds	r5, r2, #0
	mov	r0, sl
	ldr	r1, [r0]
	cmp	r1, #1
	bne	.L08065C86
	cmp	r5, #0
	beq	.L08065C82
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x24]
	str	r1, [r0]
.L08065C82:
	adds	r5, #0x10
	b	.L08065CA8
.L08065C86:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08065CA6
.L08065C8E:
	cmp	r2, #0
	beq	.L08065C9E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x24]
	str	r1, [r0]
.L08065C9E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08065C8E
.L08065CA6:
	adds	r5, r2, #0
.L08065CA8:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08065CB8
.L08065CB2:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08065CB2
.L08065CB8:
	cmp	r1, #0
	beq	.L08065CC2
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08065CC2:
	ldr	r0, [sp, #0x164]
	add	r0, r8
	ldr	r7, [sp, #0x164]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08065CCE:
	movs	r0, #0xa
	ldr	r1, [sp, #0x124]
	str	r0, [r1]
	ldr	r0, [sp, #0xfc]
	bl	func_0809DD74
	movs	r1, #0x19
	bl	func_080D0692
	ldr	r2, [sp, #0x128]
	str	r0, [r2]
	add	r1, sp, #0xe8
	add	r3, sp, #0xec
	ldr	r2, [r1]
	ldr	r0, [r3]
	cmp	r2, r0
	bls	.L08065CF2
	adds	r1, r3, #0
.L08065CF2:
	ldr	r6, [r1]
	movs	r4, #0
	cmp	r4, r6
	bhs	.L08065D26
	movs	r5, #0xa
	movs	r3, #0x6c
	lsls	r7, r3, #0x10
.L08065D00:
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x134]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r5
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r7, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #2
	adds	r4, #1
	cmp	r4, r6
	blo	.L08065D00
.L08065D26:
	movs	r0, #0x78
	str	r0, [sp, #0xc]
	ldr	r0, [pc, #0x4c]
	str	r0, [sp, #0x10]
	ldr	r0, [pc, #0x4c]
	str	r0, [sp, #0x14]
	movs	r5, #0
	ldr	r3, [sp, #0xf4]
	ldr	r0, [r3, #0x18]
	ldr	r4, [sp, #0x13c]
	lsls	r1, r4, #6
	adds	r0, r0, r1
	adds	r0, #8
	ldr	r7, [sp, #0x158]
	lsrs	r1, r7, #0x10
	movs	r2, #2
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	ldr	r0, [sp, #0xfc]
	movs	r1, #1
	bl	func_0809E0A4
	adds	r1, r0, #0
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	movs	r1, #0xff
	bl	func_080D0692
	adds	r4, r0, #0
	movs	r0, #0x80
	adds	r0, #8
	lsls	r7, r0, #0x10
	movs	r6, #0xa
	b	.L08065DA2
	.word	0x6BF80000
	.word	0x6C18084D
	.byte	0x4D
	.byte	0x08
.L08065D80:
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x13c]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r6
	movs	r1, #3
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r7, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r6, #2
	adds	r5, #1
.L08065DA2:
	adds	r1, r4, #0
	cmp	r4, #0
	bge	.L08065DAA
	adds	r1, r4, #7
.L08065DAA:
	asrs	r2, r1, #3
	cmp	r5, r2
	blt	.L08065D80
	cmp	r5, #9
	bgt	.L08065E16
	ldr	r3, [sp, #0xf4]
	ldr	r1, [r3, #0x18]
	ldr	r7, [sp, #0x13c]
	lsls	r0, r7, #6
	adds	r1, r1, r0
	adds	r0, r5, #5
	lsls	r0, r0, #1
	adds	r3, r1, r0
	lsls	r1, r2, #3
	subs	r1, r4, r1
	adds	r1, #0x80
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r0, #3
	str	r0, [sp]
	movs	r0, #0x20
	str	r0, [sp, #4]
	adds	r0, r3, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #1
	cmp	r5, #9
	bgt	.L08065E16
	lsls	r0, r5, #1
	adds	r4, r0, #0
	adds	r4, #0xa
	movs	r0, #0x80
	lsls	r6, r0, #0x10
.L08065DF0:
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x13c]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r4
	movs	r1, #3
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r6, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r4, #2
	adds	r5, #1
	cmp	r5, #9
	ble	.L08065DF0
.L08065E16:
	add	r1, sp, #8
	ldr	r3, [sp, #0x13c]
	lsls	r0, r3, #3
	adds	r0, #1
	strh	r0, [r1]
	ldr	r4, [sp, #0xf0]
	ldr	r5, [pc, #0x64]
	adds	r2, r4, r5
	ldr	r0, [r2]
	cmp	r0, #0x14
	bhi	.L08065E44
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L08065E3E
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065E3E:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L08065E44:
	movs	r5, #0
	ldr	r7, [sp, #0xf4]
	ldr	r0, [r7, #0x18]
	ldr	r2, [sp, #0x140]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, #8
	ldr	r3, [sp, #0x15c]
	lsrs	r1, r3, #0x10
	movs	r2, #2
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	ldr	r0, [sp, #0xfc]
	movs	r1, #0
	bl	func_0809E0A4
	adds	r1, r0, #0
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	movs	r1, #0xff
	bl	func_080D0692
	adds	r4, r0, #0
	movs	r0, #0x89
	adds	r0, #8
	lsls	r7, r0, #0x10
	movs	r6, #0xa
	b	.L08065EAE
	.word	0x00002164
.L08065E8C:
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x140]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r6
	movs	r1, #3
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r7, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r6, #2
	adds	r5, #1
.L08065EAE:
	adds	r1, r4, #0
	cmp	r4, #0
	bge	.L08065EB6
	adds	r1, r4, #7
.L08065EB6:
	asrs	r2, r1, #3
	cmp	r5, r2
	blt	.L08065E8C
	cmp	r5, #9
	bgt	.L08065F22
	ldr	r3, [sp, #0xf4]
	ldr	r1, [r3, #0x18]
	ldr	r7, [sp, #0x140]
	lsls	r0, r7, #6
	adds	r1, r1, r0
	adds	r0, r5, #5
	lsls	r0, r0, #1
	adds	r3, r1, r0
	lsls	r1, r2, #3
	subs	r1, r4, r1
	adds	r1, #0x89
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r0, #3
	str	r0, [sp]
	movs	r0, #0x20
	str	r0, [sp, #4]
	adds	r0, r3, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #1
	cmp	r5, #9
	bgt	.L08065F22
	lsls	r0, r5, #1
	adds	r4, r0, #0
	adds	r4, #0xa
	movs	r0, #0x89
	lsls	r6, r0, #0x10
.L08065EFC:
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x140]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r4
	movs	r1, #3
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r6, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r4, #2
	adds	r5, #1
	cmp	r5, #9
	ble	.L08065EFC
.L08065F22:
	add	r1, sp, #8
	ldr	r3, [sp, #0x140]
	lsls	r0, r3, #3
	adds	r0, #1
	strh	r0, [r1]
	ldr	r4, [sp, #0xf0]
	ldr	r5, [pc, #0x64]
	adds	r2, r4, r5
	ldr	r0, [r2]
	cmp	r0, #0x14
	bhi	.L08065F50
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L08065F4A
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08065F4A:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L08065F50:
	movs	r5, #0
	ldr	r7, [sp, #0xf4]
	ldr	r0, [r7, #0x18]
	ldr	r2, [sp, #0x144]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, #8
	ldr	r3, [sp, #0x108]
	lsrs	r1, r3, #0x10
	movs	r2, #2
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	ldr	r0, [sp, #0xfc]
	movs	r1, #2
	bl	func_0809E0A4
	adds	r1, r0, #0
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	movs	r1, #0xff
	bl	func_080D0692
	adds	r4, r0, #0
	movs	r0, #0x92
	adds	r0, #8
	lsls	r7, r0, #0x10
	movs	r6, #0xa
	b	.L08065FBA
	.word	0x00002164
.L08065F98:
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x144]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r6
	movs	r1, #3
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r7, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r6, #2
	adds	r5, #1
.L08065FBA:
	adds	r1, r4, #0
	cmp	r4, #0
	bge	.L08065FC2
	adds	r1, r4, #7
.L08065FC2:
	asrs	r2, r1, #3
	cmp	r5, r2
	blt	.L08065F98
	cmp	r5, #9
	bgt	.L0806602E
	ldr	r3, [sp, #0xf4]
	ldr	r1, [r3, #0x18]
	ldr	r7, [sp, #0x144]
	lsls	r0, r7, #6
	adds	r1, r1, r0
	adds	r0, r5, #5
	lsls	r0, r0, #1
	adds	r3, r1, r0
	lsls	r1, r2, #3
	subs	r1, r4, r1
	adds	r1, #0x92
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r0, #3
	str	r0, [sp]
	movs	r0, #0x20
	str	r0, [sp, #4]
	adds	r0, r3, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #1
	cmp	r5, #9
	bgt	.L0806602E
	lsls	r0, r5, #1
	adds	r4, r0, #0
	adds	r4, #0xa
	movs	r0, #0x92
	lsls	r6, r0, #0x10
.L08066008:
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x144]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r4
	movs	r1, #3
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r6, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r4, #2
	adds	r5, #1
	cmp	r5, #9
	ble	.L08066008
.L0806602E:
	add	r1, sp, #8
	ldr	r3, [sp, #0x144]
	lsls	r0, r3, #3
	adds	r0, #1
	strh	r0, [r1]
	ldr	r4, [sp, #0xf0]
	ldr	r5, [pc, #0x58]
	adds	r2, r4, r5
	ldr	r0, [r2]
	cmp	r0, #0x14
	bhi	.L0806605C
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L08066056
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066056:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0806605C:
	ldr	r5, [sp, #0xf4]
	ldr	r0, [r5, #0x18]
	ldr	r7, [sp, #0x134]
	lsls	r1, r7, #6
	adds	r0, r0, r1
	adds	r0, #0x22
	ldr	r2, [sp, #0x12c]
	lsrs	r1, r2, #0x10
	movs	r6, #0
	str	r6, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	movs	r2, #8
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [sp, #0xfc]
	bl	func_0809E094
	adds	r2, r0, #0
	cmp	r2, #1
	beq	.L080660A2
	cmp	r2, #1
	bgt	.L08066098
	cmp	r2, #0
	beq	.L080660B8
	b	.L0806614A
	.word	0x21640000
	.byte	0x00
	.byte	0x00
.L08066098:
	cmp	r2, #2
	beq	.L080660CE
	cmp	r2, #3
	beq	.L08066130
	b	.L0806614A
.L080660A2:
	ldr	r3, [sp, #0xf4]
	ldr	r0, [r3, #0x18]
	ldr	r7, [sp, #0x140]
	lsls	r4, r7, #6
	adds	r0, r0, r4
	adds	r0, #0x22
	movs	r1, #0x73
	movs	r2, #2
	str	r2, [sp]
	str	r5, [sp, #4]
	b	.L080660E2
.L080660B8:
	ldr	r4, [sp, #0xf4]
	ldr	r0, [r4, #0x18]
	ldr	r7, [sp, #0x140]
	lsls	r4, r7, #6
	adds	r0, r0, r4
	adds	r0, #0x22
	movs	r1, #0x77
	movs	r2, #2
	str	r2, [sp]
	str	r5, [sp, #4]
	b	.L080660E2
.L080660CE:
	ldr	r4, [sp, #0xf4]
	ldr	r0, [r4, #0x18]
	ldr	r7, [sp, #0x140]
	lsls	r4, r7, #6
	adds	r0, r0, r4
	adds	r0, #0x22
	movs	r1, #0x7b
	str	r2, [sp]
	str	r5, [sp, #4]
	movs	r2, #2
.L080660E2:
	movs	r3, #2
	bl	func_0804E81C
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x26
	movs	r1, #0x3c
	str	r6, [sp]
	str	r5, [sp, #4]
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [sp, #0xfc]
	bl	func_0809E09C
	ldr	r2, [sp, #0xf4]
	ldr	r1, [r2, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x30
	movs	r2, #0x90
	lsls	r2, r2, #1
	str	r5, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r3, [sp, #0xf4]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x32
	movs	r1, #0x38
	str	r6, [sp]
	str	r5, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	b	.L0806614A
.L08066130:
	ldr	r4, [sp, #0xf4]
	ldr	r0, [r4, #0x18]
	ldr	r7, [sp, #0x140]
	lsls	r1, r7, #6
	adds	r0, r0, r1
	adds	r0, #0x22
	movs	r1, #0x54
	str	r6, [sp]
	str	r5, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
.L0806614A:
	ldr	r0, [sp, #0x148]
	mov	r8, r0
	.size func_08065844, .-func_08065844

@ ------------------------------------------------------------
@ func_0806614E  @ ROM 0x06614E  (44 bytes, 20 ins)  [Stan: sub_0806641E @ 0806641E]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806614E
	.type func_0806614E, %function
func_0806614E:
	ldr	r1, [sp, #0x138]
	str	r1, [sp, #0xf8]
	cmp	r1, #6
	bhi	.L0806615A
	bl	func_08065844
.L0806615A:
	mov	r1, r8
	adds	r1, #1
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	ldr	r0, [sp, #0xf4]
	bl	func_08075A80
	ldr	r0, [sp, #0xf0]
	add	sp, #0x168
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0806614E, .-func_0806614E

@ ------------------------------------------------------------
@ func_0806617C  @ ROM 0x06617C  (8264 bytes, 3828 ins)  [Stan: func_0806644C @ 0806644C]
@   refs: 0x080E6E48, 0x080FB140, 0x080FB15C, 0x080FB160, 0x080FB164, 0x080FB168, 0x080FB170, 0x080FB1C4 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806617C
	.type func_0806617C, %function
func_0806617C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1a4
	str	r0, [sp, #0xf4]
	ldr	r0, [pc, #0x128]
	str	r0, [sp]
	ldr	r0, [sp, #0xf4]
	movs	r3, #0x96
	bl	func_0807685C
	ldr	r0, [sp, #0xf4]
	ldr	r2, [pc, #0x11c]
	adds	r1, r0, r2
	ldr	r0, [pc, #0x11c]
	str	r0, [r1]
	ldr	r3, [sp, #0xf4]
	ldr	r4, [pc, #0x11c]
	adds	r0, r3, r4
	movs	r1, #0
	str	r1, [r0]
	ldr	r5, [pc, #0x118]
	adds	r0, r3, r5
	str	r1, [r0]
	ldr	r6, [r3, #4]
	str	r6, [sp, #0xf8]
	ldr	r2, [pc, #0x110]
	add	r1, sp, #0x18
	movs	r0, #2
	strh	r0, [r1]
	strh	r0, [r1, #2]
	ldr	r0, [sp, #0x18]
	movs	r7, #0xe9
	lsls	r7, r7, #3
	adds	r4, r3, r7
	str	r2, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	movs	r3, #0x38
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	adds	r1, r4, #0
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080662EC
	cmp	r1, #0
	beq	.L0806620C
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806620C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r3, sp
	adds	r3, #0x24
	str	r3, [sp, #0x120]
	ldr	r4, [sp, #0xf4]
	ldr	r5, [pc, #0xb0]
	adds	r4, r4, r5
	mov	sl, r4
	mov	r6, sp
	adds	r6, #0x30
	str	r6, [sp, #0x124]
	movs	r0, #0xc8
	lsls	r0, r0, #3
	ldr	r7, [sp, #0xf4]
	adds	r0, r7, r0
	str	r0, [sp, #0x194]
	mov	r1, sp
	adds	r1, #0x3c
	str	r1, [sp, #0x128]
	ldr	r2, [pc, #0x98]
	adds	r2, r7, r2
	str	r2, [sp, #0x118]
	adds	r3, #0x24
	str	r3, [sp, #0x12c]
	ldr	r4, [pc, #0x90]
	adds	r4, r7, r4
	str	r4, [sp, #0x130]
	mov	r5, sp
	adds	r5, #0x54
	str	r5, [sp, #0x134]
	movs	r6, #0x85
	lsls	r6, r6, #4
	adds	r6, r7, r6
	str	r6, [sp, #0x154]
	mov	r7, sp
	adds	r7, #0x60
	str	r7, [sp, #0x138]
	ldr	r1, [pc, #0x7c]
	ldr	r0, [sp, #0xf4]
	adds	r1, r0, r1
	str	r1, [sp, #0x168]
	mov	r2, sp
	adds	r2, #0x6c
	str	r2, [sp, #0x140]
	ldr	r3, [pc, #0x70]
	adds	r3, r0, r3
	str	r3, [sp, #0x170]
	mov	r4, sp
	adds	r4, #0x78
	str	r4, [sp, #0x144]
	ldr	r5, [pc, #0x68]
	adds	r5, r0, r5
	str	r5, [sp, #0x174]
	mov	r6, sp
	adds	r6, #0x84
	str	r6, [sp, #0x148]
	movs	r7, #0xae
	lsls	r7, r7, #4
	adds	r7, r0, r7
	str	r7, [sp, #0x17c]
	mov	r0, sp
	adds	r0, #0x90
	str	r0, [sp, #0x14c]
	ldr	r2, [pc, #0x54]
	ldr	r1, [sp, #0xf4]
	adds	r2, r1, r2
	str	r2, [sp, #0x180]
	mov	r3, sp
	adds	r3, #0x9c
	str	r3, [sp, #0x150]
	ldr	r4, [pc, #0x48]
	adds	r4, r1, r4
	str	r4, [sp, #0x18c]
	mov	r5, sp
	adds	r5, #0xf0
	str	r5, [sp, #0x160]
	adds	r6, #0x64
	str	r6, [sp, #0x158]
	mov	r7, sp
	adds	r7, #0xec
	str	r7, [sp, #0x15c]
	b	.L0806645E
	.word	0x080FB1C4
	.word	0x000005B4
	.word	0x080E6E48
	.word	0x00000DE8
	.word	0x000011BC
	.word	0x080FB170
	.word	0x000005BC
	.word	0x000006C4
	.word	0x000007CC
	.word	0x000008D4
	.word	0x00000958
	.word	0x000009DC
	.word	0x00000BE4
	.word	0x00000CE8
.L080662EC:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	str	r0, [sp, #0x20]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x1c]
	add	r1, sp, #0x20
	add	r0, sp, #0x1c
	cmp	r4, #1
	bhs	.L08066304
	adds	r0, r1, #0
.L08066304:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08066322
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08066326
	mov	r0, r8
	bl	func_080D3378
	b	.L08066326
.L08066322:
	movs	r0, #0
	mov	r8, r0
.L08066326:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r4, sp
	adds	r4, #0x24
	str	r4, [sp, #0x120]
	ldr	r5, [sp, #0xf4]
	ldr	r7, [pc, #0xc0]
	adds	r5, r5, r7
	mov	sl, r5
	mov	r0, sp
	adds	r0, #0x30
	str	r0, [sp, #0x124]
	movs	r4, #0xc8
	lsls	r4, r4, #3
	ldr	r1, [sp, #0xf4]
	adds	r4, r1, r4
	str	r4, [sp, #0x194]
	mov	r5, sp
	adds	r5, #0x3c
	str	r5, [sp, #0x128]
	ldr	r7, [pc, #0xa8]
	adds	r7, r1, r7
	str	r7, [sp, #0x118]
	adds	r0, #0x18
	str	r0, [sp, #0x12c]
	ldr	r4, [pc, #0xa0]
	adds	r4, r1, r4
	str	r4, [sp, #0x130]
	adds	r5, #0x18
	str	r5, [sp, #0x134]
	movs	r7, #0x85
	lsls	r7, r7, #4
	adds	r7, r1, r7
	str	r7, [sp, #0x154]
	adds	r0, #0x18
	str	r0, [sp, #0x138]
	ldr	r4, [pc, #0x90]
	adds	r4, r1, r4
	str	r4, [sp, #0x168]
	adds	r5, #0x18
	str	r5, [sp, #0x140]
	ldr	r7, [pc, #0x88]
	adds	r7, r1, r7
	str	r7, [sp, #0x170]
	adds	r0, #0x18
	str	r0, [sp, #0x144]
	ldr	r4, [pc, #0x84]
	adds	r4, r1, r4
	str	r4, [sp, #0x174]
	adds	r5, #0x18
	str	r5, [sp, #0x148]
	movs	r7, #0xae
	lsls	r7, r7, #4
	adds	r7, r1, r7
	str	r7, [sp, #0x17c]
	adds	r0, #0x18
	str	r0, [sp, #0x14c]
	ldr	r4, [pc, #0x70]
	adds	r4, r1, r4
	str	r4, [sp, #0x180]
	adds	r5, #0x18
	str	r5, [sp, #0x150]
	ldr	r7, [pc, #0x6c]
	adds	r7, r1, r7
	str	r7, [sp, #0x18c]
	adds	r0, #0x60
	str	r0, [sp, #0x160]
	mov	r1, sp
	adds	r1, #0xe8
	str	r1, [sp, #0x158]
	mov	r4, sp
	adds	r4, #0xec
	str	r4, [sp, #0x15c]
	ldr	r5, [sp, #0x19c]
	cmp	r2, r5
	beq	.L080663DC
.L080663C2:
	cmp	r3, #0
	beq	.L080663D2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080663D2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x19c]
	cmp	r2, r7
	bne	.L080663C2
.L080663DC:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L08066418
	cmp	r5, #0
	beq	.L080663F4
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080663F4:
	adds	r5, #0x10
	b	.L0806643A
	.word	0x000005BC
	.word	0x000006C4
	.word	0x000007CC
	.word	0x000008D4
	.word	0x00000958
	.word	0x000009DC
	.word	0x00000BE4
	.word	0x00000CE8
.L08066418:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08066438
.L08066420:
	cmp	r2, #0
	beq	.L08066430
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066430:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08066420
.L08066438:
	adds	r5, r2, #0
.L0806643A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806644A
.L08066444:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08066444
.L0806644A:
	cmp	r0, #0
	beq	.L08066452
	bl	func_080CFAE4
.L08066452:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806645E:
	ldr	r2, [pc, #0x60]
	movs	r1, #2
	add	r0, sp, #0x24
	strh	r1, [r0]
	ldr	r0, [sp, #0x120]
	strh	r1, [r0, #2]
	ldr	r0, [sp, #0x24]
	str	r2, [sp]
	mov	r1, sl
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	movs	r3, #0x3c
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	mov	r1, sl
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080664C4
	cmp	r1, #0
	beq	.L080664B2
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080664B2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r3, #0x3c
	lsls	r3, r3, #0x10
	str	r3, [sp, #0x164]
	b	.L0806658A
	.word	0x080FB140
.L080664C4:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r1, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L080664DC
	adds	r0, r1, #0
.L080664DC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080664FA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080664FE
	mov	r0, r8
	bl	func_080D3378
	b	.L080664FE
.L080664FA:
	movs	r0, #0
	mov	r8, r0
.L080664FE:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	movs	r4, #0x3c
	lsls	r4, r4, #0x10
	str	r4, [sp, #0x164]
	cmp	r2, sl
	beq	.L08066528
.L08066510:
	cmp	r3, #0
	beq	.L08066520
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066520:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08066510
.L08066528:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L08066544
	cmp	r5, #0
	beq	.L08066540
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066540:
	adds	r5, #0x10
	b	.L08066566
.L08066544:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08066564
.L0806654C:
	cmp	r2, #0
	beq	.L0806655C
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806655C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806654C
.L08066564:
	adds	r5, r2, #0
.L08066566:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08066576
.L08066570:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08066570
.L08066576:
	cmp	r0, #0
	beq	.L0806657E
	bl	func_080CFAE4
.L0806657E:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806658A:
	movs	r2, #0x40
	mov	sl, r2
	ldr	r2, [pc, #0x60]
	movs	r1, #2
	add	r0, sp, #0x30
	strh	r1, [r0]
	ldr	r3, [sp, #0x124]
	strh	r1, [r3, #2]
	ldr	r0, [sp, #0x30]
	str	r2, [sp]
	ldr	r1, [sp, #0x194]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r4, [sp, #0xf4]
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	mov	r5, sl
	lsls	r2, r5, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	ldr	r1, [sp, #0x194]
	movs	r3, #0x80
	bl	func_08008F14
	add	r7, sp, #8
	mov	sb, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080665F4
	cmp	r1, #0
	beq	.L080665E2
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080665E2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r5, sl
	lsls	r5, r5, #0x10
	str	r5, [sp, #0x16c]
	b	.L080666C0
	.word	0x080FB1D0
.L080665F4:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	str	r0, [sp, #0x38]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x34]
	add	r1, sp, #0x38
	add	r0, sp, #0x34
	cmp	r4, #1
	bhs	.L0806660E
	adds	r0, r1, #0
.L0806660E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806662C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08066630
	mov	r0, r8
	bl	func_080D3378
	b	.L08066630
.L0806662C:
	movs	r0, #0
	mov	r8, r0
.L08066630:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r0, sl
	lsls	r0, r0, #0x10
	str	r0, [sp, #0x16c]
	ldr	r1, [sp, #0x19c]
	cmp	r2, r1
	beq	.L0806665E
.L08066644:
	cmp	r3, #0
	beq	.L08066654
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066654:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L08066644
.L0806665E:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x38]
	cmp	r0, #1
	bne	.L0806667A
	cmp	r5, #0
	beq	.L08066676
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066676:
	adds	r5, #0x10
	b	.L0806669C
.L0806667A:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806669A
.L08066682:
	cmp	r2, #0
	beq	.L08066692
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066692:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08066682
.L0806669A:
	adds	r5, r2, #0
.L0806669C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080666AC
.L080666A6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080666A6
.L080666AC:
	cmp	r0, #0
	beq	.L080666B4
	bl	func_080CFAE4
.L080666B4:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080666C0:
	movs	r0, #0x44
	mov	sl, r0
	ldr	r2, [pc, #0x60]
	movs	r1, #2
	add	r0, sp, #0x3c
	strh	r1, [r0]
	ldr	r3, [sp, #0x128]
	strh	r1, [r3, #2]
	ldr	r0, [sp, #0x3c]
	str	r2, [sp]
	ldr	r1, [sp, #0x118]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r4, [sp, #0xf4]
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	mov	r5, sl
	lsls	r2, r5, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	ldr	r1, [sp, #0x118]
	movs	r3, #0x80
	bl	func_08008F14
	add	r7, sp, #8
	mov	sb, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806672C
	cmp	r1, #0
	beq	.L08066718
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066718:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r5, sl
	lsls	r5, r5, #0x10
	str	r5, [sp, #0x178]
	b	.L080667F8
	.word	0xB1D40000
	.byte	0x0F
	.byte	0x08
.L0806672C:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	str	r0, [sp, #0x44]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x40]
	add	r1, sp, #0x44
	add	r0, sp, #0x40
	cmp	r4, #1
	bhs	.L08066746
	adds	r0, r1, #0
.L08066746:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08066764
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08066768
	mov	r0, r8
	bl	func_080D3378
	b	.L08066768
.L08066764:
	movs	r0, #0
	mov	r8, r0
.L08066768:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r0, sl
	lsls	r0, r0, #0x10
	str	r0, [sp, #0x178]
	ldr	r1, [sp, #0x19c]
	cmp	r2, r1
	beq	.L08066796
.L0806677C:
	cmp	r3, #0
	beq	.L0806678C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806678C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L0806677C
.L08066796:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x44]
	cmp	r0, #1
	bne	.L080667B2
	cmp	r5, #0
	beq	.L080667AE
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080667AE:
	adds	r5, #0x10
	b	.L080667D4
.L080667B2:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080667D2
.L080667BA:
	cmp	r2, #0
	beq	.L080667CA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080667CA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080667BA
.L080667D2:
	adds	r5, r2, #0
.L080667D4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080667E4
.L080667DE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080667DE
.L080667E4:
	cmp	r0, #0
	beq	.L080667EC
	bl	func_080CFAE4
.L080667EC:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080667F8:
	ldr	r2, [pc, #0x58]
	movs	r1, #2
	add	r0, sp, #0x48
	strh	r1, [r0]
	ldr	r0, [sp, #0x12c]
	strh	r1, [r0, #2]
	ldr	r0, [sp, #0x48]
	str	r2, [sp]
	ldr	r1, [sp, #0x130]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	movs	r3, #0x48
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	ldr	r1, [sp, #0x130]
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08066858
	cmp	r1, #0
	beq	.L0806684C
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806684C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08066918
	.word	0x080FB15C
.L08066858:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x50]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x4c]
	add	r1, sp, #0x50
	add	r0, sp, #0x4c
	cmp	r4, #1
	bhs	.L08066870
	adds	r0, r1, #0
.L08066870:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806688E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08066892
	mov	r0, r8
	bl	func_080D3378
	b	.L08066892
.L0806688E:
	movs	r0, #0
	mov	r8, r0
.L08066892:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080668B6
.L0806689E:
	cmp	r3, #0
	beq	.L080668AE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080668AE:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L0806689E
.L080668B6:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x50]
	cmp	r0, #1
	bne	.L080668D2
	cmp	r5, #0
	beq	.L080668CE
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080668CE:
	adds	r5, #0x10
	b	.L080668F4
.L080668D2:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080668F2
.L080668DA:
	cmp	r2, #0
	beq	.L080668EA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080668EA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080668DA
.L080668F2:
	adds	r5, r2, #0
.L080668F4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08066904
.L080668FE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080668FE
.L08066904:
	cmp	r0, #0
	beq	.L0806690C
	bl	func_080CFAE4
.L0806690C:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08066918:
	ldr	r2, [pc, #0x50]
	movs	r1, #2
	add	r0, sp, #0x54
	strh	r1, [r0]
	ldr	r0, [sp, #0x134]
	strh	r1, [r0, #2]
	ldr	r0, [sp, #0x54]
	str	r2, [sp]
	ldr	r1, [sp, #0x154]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r2, [pc, #0x30]
	add	r0, sp, #8
	ldr	r1, [sp, #0x154]
	movs	r3, #0x80
	bl	func_08008F14
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08066974
	cmp	r1, #0
	beq	.L08066964
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066964:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08066A34
	.word	0x080FB160
	.word	0x06000980
.L08066974:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x5c]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x58]
	add	r1, sp, #0x5c
	add	r0, sp, #0x58
	cmp	r4, #1
	bhs	.L0806698C
	adds	r0, r1, #0
.L0806698C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080669AA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080669AE
	mov	r0, r8
	bl	func_080D3378
	b	.L080669AE
.L080669AA:
	movs	r0, #0
	mov	r8, r0
.L080669AE:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080669D2
.L080669BA:
	cmp	r3, #0
	beq	.L080669CA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080669CA:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080669BA
.L080669D2:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x5c]
	cmp	r0, #1
	bne	.L080669EE
	cmp	r5, #0
	beq	.L080669EA
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080669EA:
	adds	r5, #0x10
	b	.L08066A10
.L080669EE:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08066A0E
.L080669F6:
	cmp	r2, #0
	beq	.L08066A06
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066A06:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080669F6
.L08066A0E:
	adds	r5, r2, #0
.L08066A10:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08066A20
.L08066A1A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08066A1A
.L08066A20:
	cmp	r0, #0
	beq	.L08066A28
	bl	func_080CFAE4
.L08066A28:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08066A34:
	ldr	r2, [pc, #0x50]
	movs	r1, #2
	add	r0, sp, #0x60
	strh	r1, [r0]
	ldr	r3, [sp, #0x138]
	strh	r1, [r3, #2]
	ldr	r0, [sp, #0x60]
	str	r2, [sp]
	ldr	r1, [sp, #0x168]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r4, [sp, #0xf4]
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r2, [pc, #0x30]
	add	r0, sp, #8
	ldr	r1, [sp, #0x168]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08066A90
	cmp	r1, #0
	beq	.L08066A80
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066A80:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08066B50
	.word	0x080FB164
	.word	0x06000A00
.L08066A90:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x68]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x64]
	add	r1, sp, #0x68
	add	r0, sp, #0x64
	cmp	r4, #1
	bhs	.L08066AA8
	adds	r0, r1, #0
.L08066AA8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08066AC6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08066ACA
	mov	r0, r8
	bl	func_080D3378
	b	.L08066ACA
.L08066AC6:
	movs	r0, #0
	mov	r8, r0
.L08066ACA:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08066AEE
.L08066AD6:
	cmp	r3, #0
	beq	.L08066AE6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066AE6:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08066AD6
.L08066AEE:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x68]
	cmp	r0, #1
	bne	.L08066B0A
	cmp	r5, #0
	beq	.L08066B06
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066B06:
	adds	r5, #0x10
	b	.L08066B2C
.L08066B0A:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08066B2A
.L08066B12:
	cmp	r2, #0
	beq	.L08066B22
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066B22:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08066B12
.L08066B2A:
	adds	r5, r2, #0
.L08066B2C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08066B3C
.L08066B36:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08066B36
.L08066B3C:
	cmp	r0, #0
	beq	.L08066B44
	bl	func_080CFAE4
.L08066B44:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08066B50:
	ldr	r2, [pc, #0x50]
	movs	r1, #2
	add	r0, sp, #0x6c
	strh	r1, [r0]
	ldr	r0, [sp, #0x140]
	strh	r1, [r0, #2]
	ldr	r0, [sp, #0x6c]
	str	r2, [sp]
	ldr	r1, [sp, #0x170]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r2, [pc, #0x30]
	add	r0, sp, #8
	ldr	r1, [sp, #0x170]
	movs	r3, #0x80
	bl	func_08008F14
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08066BAC
	cmp	r1, #0
	beq	.L08066B9C
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066B9C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08066C6C
	.word	0x080FB168
	.word	0x06000A80
.L08066BAC:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x74]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x70]
	add	r1, sp, #0x74
	add	r0, sp, #0x70
	cmp	r4, #1
	bhs	.L08066BC4
	adds	r0, r1, #0
.L08066BC4:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08066BE2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08066BE6
	mov	r0, r8
	bl	func_080D3378
	b	.L08066BE6
.L08066BE2:
	movs	r0, #0
	mov	r8, r0
.L08066BE6:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08066C0A
.L08066BF2:
	cmp	r3, #0
	beq	.L08066C02
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066C02:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08066BF2
.L08066C0A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x74]
	cmp	r0, #1
	bne	.L08066C26
	cmp	r5, #0
	beq	.L08066C22
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066C22:
	adds	r5, #0x10
	b	.L08066C48
.L08066C26:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08066C46
.L08066C2E:
	cmp	r2, #0
	beq	.L08066C3E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066C3E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08066C2E
.L08066C46:
	adds	r5, r2, #0
.L08066C48:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08066C58
.L08066C52:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08066C52
.L08066C58:
	cmp	r0, #0
	beq	.L08066C60
	bl	func_080CFAE4
.L08066C60:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08066C6C:
	movs	r2, #0x58
	mov	sl, r2
	ldr	r3, [pc, #0x64]
	movs	r1, #4
	movs	r2, #2
	add	r0, sp, #0x78
	strh	r1, [r0]
	ldr	r4, [sp, #0x144]
	strh	r2, [r4, #2]
	ldr	r0, [sp, #0x78]
	str	r3, [sp]
	ldr	r1, [sp, #0x174]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r5, [sp, #0xf4]
	ldr	r0, [r5]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	mov	r7, sl
	lsls	r2, r7, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	ldr	r1, [sp, #0x174]
	bl	func_08008F14
	add	r0, sp, #8
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08066CDC
	cmp	r1, #0
	beq	.L08066CC8
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066CC8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r5, sl
	lsls	r5, r5, #0x10
	str	r5, [sp, #0x190]
	b	.L08066DA8
	.word	0xB1D80000
	.byte	0x0F
	.byte	0x08
.L08066CDC:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	str	r0, [sp, #0x80]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x7c]
	add	r1, sp, #0x80
	add	r0, sp, #0x7c
	cmp	r4, #1
	bhs	.L08066CF6
	adds	r0, r1, #0
.L08066CF6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08066D14
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08066D18
	mov	r0, r8
	bl	func_080D3378
	b	.L08066D18
.L08066D14:
	movs	r0, #0
	mov	r8, r0
.L08066D18:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r0, sl
	lsls	r0, r0, #0x10
	str	r0, [sp, #0x190]
	ldr	r1, [sp, #0x19c]
	cmp	r2, r1
	beq	.L08066D46
.L08066D2C:
	cmp	r3, #0
	beq	.L08066D3C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066D3C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L08066D2C
.L08066D46:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x80]
	cmp	r0, #1
	bne	.L08066D62
	cmp	r5, #0
	beq	.L08066D5E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066D5E:
	adds	r5, #0x10
	b	.L08066D84
.L08066D62:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08066D82
.L08066D6A:
	cmp	r2, #0
	beq	.L08066D7A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066D7A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08066D6A
.L08066D82:
	adds	r5, r2, #0
.L08066D84:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08066D94
.L08066D8E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08066D8E
.L08066D94:
	cmp	r0, #0
	beq	.L08066D9C
	bl	func_080CFAE4
.L08066D9C:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08066DA8:
	movs	r0, #0x60
	mov	sl, r0
	ldr	r3, [pc, #0x64]
	movs	r1, #4
	movs	r2, #2
	add	r0, sp, #0x84
	strh	r1, [r0]
	ldr	r1, [sp, #0x148]
	strh	r2, [r1, #2]
	ldr	r0, [sp, #0x84]
	str	r3, [sp]
	ldr	r1, [sp, #0x17c]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r2, [sp, #0xf4]
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	mov	r4, sl
	lsls	r2, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	ldr	r1, [sp, #0x17c]
	bl	func_08008F14
	add	r5, sp, #8
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08066E18
	cmp	r1, #0
	beq	.L08066E04
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066E04:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r4, sl
	lsls	r4, r4, #0x10
	str	r4, [sp, #0x198]
	b	.L08066EE2
	.word	0xB1E00000
	.byte	0x0F
	.byte	0x08
.L08066E18:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0x8c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x19c]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x88
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08066E34
	adds	r0, r1, #0
.L08066E34:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08066E52
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08066E56
	mov	r0, r8
	bl	func_080D3378
	b	.L08066E56
.L08066E52:
	movs	r0, #0
	mov	r8, r0
.L08066E56:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r7, sl
	lsls	r7, r7, #0x10
	str	r7, [sp, #0x198]
	b	.L08066E7A
.L08066E66:
	cmp	r3, #0
	beq	.L08066E76
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066E76:
	adds	r2, #0x10
	adds	r3, #0x10
.L08066E7A:
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L08066E66
	adds	r5, r3, #0
	ldr	r1, [sp, #0x8c]
	cmp	r1, #1
	bne	.L08066E9C
	cmp	r5, #0
	beq	.L08066E98
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066E98:
	adds	r5, #0x10
	b	.L08066EBE
.L08066E9C:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08066EBC
.L08066EA4:
	cmp	r2, #0
	beq	.L08066EB4
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066EB4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08066EA4
.L08066EBC:
	adds	r5, r2, #0
.L08066EBE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08066ECE
.L08066EC8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08066EC8
.L08066ECE:
	cmp	r0, #0
	beq	.L08066ED6
	bl	func_080CFAE4
.L08066ED6:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08066EE2:
	movs	r0, #0x68
	mov	sl, r0
	ldr	r3, [pc, #0x64]
	movs	r1, #4
	movs	r2, #2
	add	r0, sp, #0x90
	strh	r1, [r0]
	ldr	r1, [sp, #0x14c]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x180]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r2, [sp, #0xf4]
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	mov	r4, sl
	lsls	r2, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	ldr	r1, [sp, #0x180]
	bl	func_08008F14
	add	r5, sp, #8
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08066F50
	cmp	r1, #0
	beq	.L08066F3E
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066F3E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r4, sl
	lsls	r4, r4, #0x10
	str	r4, [sp, #0x11c]
	b	.L0806701A
	.word	0x080FB1E8
.L08066F50:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0x98
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x19c]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x94
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08066F6C
	adds	r0, r1, #0
.L08066F6C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08066F8A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08066F8E
	mov	r0, r8
	bl	func_080D3378
	b	.L08066F8E
.L08066F8A:
	movs	r0, #0
	mov	r8, r0
.L08066F8E:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r7, sl
	lsls	r7, r7, #0x10
	str	r7, [sp, #0x11c]
	b	.L08066FB2
.L08066F9E:
	cmp	r3, #0
	beq	.L08066FAE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066FAE:
	adds	r2, #0x10
	adds	r3, #0x10
.L08066FB2:
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L08066F9E
	adds	r5, r3, #0
	ldr	r1, [sp, #0x98]
	cmp	r1, #1
	bne	.L08066FD4
	cmp	r5, #0
	beq	.L08066FD0
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066FD0:
	adds	r5, #0x10
	b	.L08066FF6
.L08066FD4:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08066FF4
.L08066FDC:
	cmp	r2, #0
	beq	.L08066FEC
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08066FEC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08066FDC
.L08066FF4:
	adds	r5, r2, #0
.L08066FF6:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08067006
.L08067000:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08067000
.L08067006:
	cmp	r0, #0
	beq	.L0806700E
	bl	func_080CFAE4
.L0806700E:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806701A:
	movs	r0, #0x70
	mov	sl, r0
	ldr	r3, [pc, #0x64]
	movs	r1, #4
	movs	r2, #2
	add	r0, sp, #0x9c
	strh	r1, [r0]
	ldr	r1, [sp, #0x150]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x18c]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r2, [sp, #0xf4]
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	mov	r4, sl
	lsls	r2, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	ldr	r1, [sp, #0x18c]
	bl	func_08008F14
	add	r5, sp, #8
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08067088
	cmp	r1, #0
	beq	.L08067076
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067076:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r4, sl
	lsls	r4, r4, #0x10
	str	r4, [sp, #0x13c]
	b	.L08067152
	.word	0x080FB1F0
.L08067088:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0xa4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x19c]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080670A4
	adds	r0, r1, #0
.L080670A4:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080670C2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080670C6
	mov	r0, r8
	bl	func_080D3378
	b	.L080670C6
.L080670C2:
	movs	r0, #0
	mov	r8, r0
.L080670C6:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r7, sl
	lsls	r7, r7, #0x10
	str	r7, [sp, #0x13c]
	b	.L080670EA
.L080670D6:
	cmp	r3, #0
	beq	.L080670E6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080670E6:
	adds	r2, #0x10
	adds	r3, #0x10
.L080670EA:
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080670D6
	adds	r5, r3, #0
	ldr	r1, [sp, #0xa4]
	cmp	r1, #1
	bne	.L0806710C
	cmp	r5, #0
	beq	.L08067108
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067108:
	adds	r5, #0x10
	b	.L0806712E
.L0806710C:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806712C
.L08067114:
	cmp	r2, #0
	beq	.L08067124
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067124:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08067114
.L0806712C:
	adds	r5, r2, #0
.L0806712E:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806713E
.L08067138:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08067138
.L0806713E:
	cmp	r0, #0
	beq	.L08067146
	bl	func_080CFAE4
.L08067146:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08067152:
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x2c]
	add	r0, sp, #8
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08067194
	cmp	r1, #0
	beq	.L08067184
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067184:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806725C
	.word	0x084D8F38
	.word	0x06010200
.L08067194:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0xac
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x19c]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080671B2
	mov	r0, sl
.L080671B2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080671D0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080671D4
	mov	r0, r8
	bl	func_080D3378
	b	.L080671D4
.L080671D0:
	movs	r0, #0
	mov	r8, r0
.L080671D4:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080671F2
.L080671DE:
	cmp	r3, #0
	beq	.L080671EE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080671EE:
	adds	r2, #0x10
	adds	r3, #0x10
.L080671F2:
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080671DE
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L08067216
	cmp	r5, #0
	beq	.L08067212
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067212:
	adds	r5, #0x10
	b	.L08067238
.L08067216:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08067236
.L0806721E:
	cmp	r2, #0
	beq	.L0806722E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806722E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806721E
.L08067236:
	adds	r5, r2, #0
.L08067238:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08067248
.L08067242:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08067242
.L08067248:
	cmp	r0, #0
	beq	.L08067250
	bl	func_080CFAE4
.L08067250:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806725C:
	ldr	r2, [sp, #0xf4]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x30]
	add	r0, sp, #8
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r3, sp, #8
	mov	sb, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080672A0
	cmp	r1, #0
	beq	.L0806728E
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806728E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806736C
	.word	0x8FB80000
	.word	0x0240084D
	.byte	0x00
	.byte	0x05
.L080672A0:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0xb4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x19c]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080672BE
	mov	r0, sl
.L080672BE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080672DC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080672E0
	mov	r0, r8
	bl	func_080D3378
	b	.L080672E0
.L080672DC:
	movs	r0, #0
	mov	r8, r0
.L080672E0:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x19c]
	cmp	r2, r4
	beq	.L08067308
.L080672EE:
	cmp	r3, #0
	beq	.L080672FE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080672FE:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x19c]
	cmp	r2, r5
	bne	.L080672EE
.L08067308:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L08067326
	cmp	r5, #0
	beq	.L08067322
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067322:
	adds	r5, #0x10
	b	.L08067348
.L08067326:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08067346
.L0806732E:
	cmp	r2, #0
	beq	.L0806733E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806733E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806732E
.L08067346:
	adds	r5, r2, #0
.L08067348:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08067358
.L08067352:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08067352
.L08067358:
	cmp	r0, #0
	beq	.L08067360
	bl	func_080CFAE4
.L08067360:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806736C:
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x30]
	add	r0, sp, #8
	ldr	r2, [pc, #0x30]
	movs	r3, #0xd0
	lsls	r3, r3, #1
	bl	func_08008F14
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080673B0
	cmp	r1, #0
	beq	.L080673A0
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080673A0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08067478
	.word	0x084D6C38
	.word	0x06002A00
.L080673B0:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0xbc
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x19c]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080673CE
	mov	r0, sl
.L080673CE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080673EC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080673F0
	mov	r0, r8
	bl	func_080D3378
	b	.L080673F0
.L080673EC:
	movs	r0, #0
	mov	r8, r0
.L080673F0:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L0806740E
.L080673FA:
	cmp	r3, #0
	beq	.L0806740A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806740A:
	adds	r2, #0x10
	adds	r3, #0x10
.L0806740E:
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080673FA
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L08067432
	cmp	r5, #0
	beq	.L0806742E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806742E:
	adds	r5, #0x10
	b	.L08067454
.L08067432:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08067452
.L0806743A:
	cmp	r2, #0
	beq	.L0806744A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806744A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806743A
.L08067452:
	adds	r5, r2, #0
.L08067454:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08067464
.L0806745E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806745E
.L08067464:
	cmp	r0, #0
	beq	.L0806746C
	bl	func_080CFAE4
.L0806746C:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08067478:
	ldr	r2, [sp, #0xf4]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x30]
	add	r0, sp, #8
	ldr	r2, [pc, #0x30]
	movs	r3, #0x90
	lsls	r3, r3, #1
	bl	func_08008F14
	add	r3, sp, #8
	mov	sb, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080674BC
	cmp	r1, #0
	beq	.L080674AC
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080674AC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08067588
	.word	0x084D7618
	.word	0x06001000
.L080674BC:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0xc4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x19c]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080674DA
	mov	r0, sl
.L080674DA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080674F8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080674FC
	mov	r0, r8
	bl	func_080D3378
	b	.L080674FC
.L080674F8:
	movs	r0, #0
	mov	r8, r0
.L080674FC:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x19c]
	cmp	r2, r4
	beq	.L08067524
.L0806750A:
	cmp	r3, #0
	beq	.L0806751A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806751A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x19c]
	cmp	r2, r5
	bne	.L0806750A
.L08067524:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L08067542
	cmp	r5, #0
	beq	.L0806753E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806753E:
	adds	r5, #0x10
	b	.L08067564
.L08067542:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08067562
.L0806754A:
	cmp	r2, #0
	beq	.L0806755A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806755A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806754A
.L08067562:
	adds	r5, r2, #0
.L08067564:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08067574
.L0806756E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806756E
.L08067574:
	cmp	r0, #0
	beq	.L0806757C
	bl	func_080CFAE4
.L0806757C:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08067588:
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x30]
	add	r0, sp, #8
	ldr	r2, [pc, #0x30]
	movs	r3, #0x90
	lsls	r3, r3, #1
	bl	func_08008F14
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080675CC
	cmp	r1, #0
	beq	.L080675BC
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080675BC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08067694
	.word	0x084D7058
	.word	0x06001120
.L080675CC:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0xcc
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x19c]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080675EA
	mov	r0, sl
.L080675EA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08067608
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806760C
	mov	r0, r8
	bl	func_080D3378
	b	.L0806760C
.L08067608:
	movs	r0, #0
	mov	r8, r0
.L0806760C:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L0806762A
.L08067616:
	cmp	r3, #0
	beq	.L08067626
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067626:
	adds	r2, #0x10
	adds	r3, #0x10
.L0806762A:
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L08067616
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L0806764E
	cmp	r5, #0
	beq	.L0806764A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806764A:
	adds	r5, #0x10
	b	.L08067670
.L0806764E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806766E
.L08067656:
	cmp	r2, #0
	beq	.L08067666
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067666:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08067656
.L0806766E:
	adds	r5, r2, #0
.L08067670:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08067680
.L0806767A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806767A
.L08067680:
	cmp	r0, #0
	beq	.L08067688
	bl	func_080CFAE4
.L08067688:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08067694:
	ldr	r2, [sp, #0xf4]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x30]
	add	r0, sp, #8
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r3, sp, #8
	mov	sb, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080676D8
	cmp	r1, #0
	beq	.L080676C6
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080676C6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080677A4
	.word	0x77380000
	.word	0x0040084D
	.byte	0x00
	.byte	0x05
.L080676D8:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0xd4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x19c]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xd0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080676F6
	mov	r0, sl
.L080676F6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08067714
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08067718
	mov	r0, r8
	bl	func_080D3378
	b	.L08067718
.L08067714:
	movs	r0, #0
	mov	r8, r0
.L08067718:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x19c]
	cmp	r2, r4
	beq	.L08067740
.L08067726:
	cmp	r3, #0
	beq	.L08067736
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067736:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x19c]
	cmp	r2, r5
	bne	.L08067726
.L08067740:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L0806775E
	cmp	r5, #0
	beq	.L0806775A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806775A:
	adds	r5, #0x10
	b	.L08067780
.L0806775E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806777E
.L08067766:
	cmp	r2, #0
	beq	.L08067776
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067776:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08067766
.L0806777E:
	adds	r5, r2, #0
.L08067780:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08067790
.L0806778A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806778A
.L08067790:
	cmp	r0, #0
	beq	.L08067798
	bl	func_080CFAE4
.L08067798:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080677A4:
	ldr	r1, [sp, #0xf4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x30]
	add	r0, sp, #8
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080677E8
	cmp	r1, #0
	beq	.L080677D6
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080677D6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080678B0
	.word	0x6BF80000
	.word	0x00A0084D
	.byte	0x01
	.byte	0x06
.L080677E8:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0xdc
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x19c]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xd8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08067806
	mov	r0, sl
.L08067806:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08067824
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08067828
	mov	r0, r8
	bl	func_080D3378
	b	.L08067828
.L08067824:
	movs	r0, #0
	mov	r8, r0
.L08067828:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L08067846
.L08067832:
	cmp	r3, #0
	beq	.L08067842
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067842:
	adds	r2, #0x10
	adds	r3, #0x10
.L08067846:
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L08067832
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L0806786A
	cmp	r5, #0
	beq	.L08067866
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067866:
	adds	r5, #0x10
	b	.L0806788C
.L0806786A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806788A
.L08067872:
	cmp	r2, #0
	beq	.L08067882
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067882:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08067872
.L0806788A:
	adds	r5, r2, #0
.L0806788C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806789C
.L08067896:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08067896
.L0806789C:
	cmp	r0, #0
	beq	.L080678A4
	bl	func_080CFAE4
.L080678A4:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080678B0:
	ldr	r2, [sp, #0xf4]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x30]
	add	r0, sp, #8
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r3, sp, #8
	mov	sb, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080678F4
	cmp	r1, #0
	beq	.L080678E2
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080678E2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080679C0
	.word	0x6C180000
	.word	0x0220084D
	.byte	0x00
	.byte	0x05
.L080678F4:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0xe4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x19c]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xe0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08067912
	mov	r0, sl
.L08067912:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08067930
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08067934
	mov	r0, r8
	bl	func_080D3378
	b	.L08067934
.L08067930:
	movs	r0, #0
	mov	r8, r0
.L08067934:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x19c]
	cmp	r2, r4
	beq	.L0806795C
.L08067942:
	cmp	r3, #0
	beq	.L08067952
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067952:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x19c]
	cmp	r2, r5
	bne	.L08067942
.L0806795C:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L0806797A
	cmp	r5, #0
	beq	.L08067976
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067976:
	adds	r5, #0x10
	b	.L0806799C
.L0806797A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806799A
.L08067982:
	cmp	r2, #0
	beq	.L08067992
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067992:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08067982
.L0806799A:
	adds	r5, r2, #0
.L0806799C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080679AC
.L080679A6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080679A6
.L080679AC:
	cmp	r0, #0
	beq	.L080679B4
	bl	func_080CFAE4
.L080679B4:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080679C0:
	movs	r0, #4
	str	r0, [sp, #0xfc]
	ldr	r1, [sp, #0xf4]
	ldr	r2, [pc, #0x68]
	adds	r4, r1, r2
	ldr	r0, [r4]
	ldrb	r0, [r0, #0x11]
	ldr	r3, [sp, #0x160]
	strb	r0, [r3]
	ldr	r1, [r4]
	movs	r0, #0xc8
	ldr	r5, [sp, #0x158]
	str	r0, [r5]
	ldrb	r1, [r1, #0x10]
	lsrs	r2, r1, #3
	lsls	r0, r2, #3
	subs	r0, r0, r2
	lsls	r1, r1, #0x1d
	lsrs	r1, r1, #0x1d
	adds	r0, r0, r1
	ldr	r6, [sp, #0x15c]
	str	r0, [r6]
	add	r1, sp, #0xe8
	add	r3, sp, #0xec
	ldr	r2, [r1]
	ldr	r0, [r3]
	cmp	r2, r0
	bls	.L080679FA
	adds	r1, r3, #0
.L080679FA:
	ldr	r3, [r1]
	ldr	r0, [r4]
	ldrb	r0, [r0, #0x12]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	cmp	r0, #5
	bhi	.L08067A5E
	ldr	r5, [sp, #0x160]
	add	r4, sp, #0xf0
	ldrb	r1, [r4]
	lsls	r0, r1, #0x19
	lsrs	r2, r0, #0x1b
	cmp	r2, #0
	bne	.L08067A34
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r2, #4
	rsbs	r2, r2, #0
	subs	r0, #1
	movs	r1, #3
	ands	r0, r1
	ldrb	r1, [r5]
	ands	r2, r1
	orrs	r2, r0
	strb	r2, [r4]
	movs	r2, #0x1d
	b	.L08067A36
	.word	0x0000058C
.L08067A34:
	subs	r2, #1
.L08067A36:
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r1, [r5]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5]
	ldr	r7, [sp, #0x160]
	ldrb	r1, [r7]
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #3
	bne	.L08067A5E
	lsls	r0, r1, #0x19
	lsrs	r0, r0, #0x1b
	cmp	r0, #0x1d
	bne	.L08067A5E
	subs	r3, #1
.L08067A5E:
	ldr	r0, [sp, #0xf8]
	ldr	r1, [r0, #0x18]
	ldr	r2, [sp, #0xfc]
	lsls	r4, r2, #6
	adds	r1, r1, r4
	adds	r1, #0xc
	movs	r6, #0x20
	str	r6, [sp]
	adds	r0, r3, #0
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r3, [sp, #0xf8]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r4
	adds	r0, #0xe
	ldr	r5, [sp, #0x198]
	lsrs	r1, r5, #0x10
	movs	r7, #0
	mov	r8, r7
	mov	r2, r8
	str	r2, [sp]
	str	r6, [sp, #4]
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0xf8]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x1a
	ldr	r5, [sp, #0x160]
	ldrb	r1, [r5]
	lsls	r1, r1, #0x1e
	lsrs	r1, r1, #0x1c
	adds	r1, #0x48
	str	r7, [sp]
	str	r6, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r1, [sp, #0xf8]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x1e
	ldr	r2, [sp, #0x190]
	lsrs	r1, r2, #0x10
	str	r7, [sp]
	str	r6, [sp, #4]
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0xfc]
	adds	r3, #3
	ldr	r4, [sp, #0xf8]
	ldr	r0, [r4, #0x18]
	lsls	r3, r3, #6
	mov	sl, r3
	add	r0, sl
	adds	r0, #0xa
	ldr	r5, [sp, #0x16c]
	lsrs	r1, r5, #0x10
	str	r7, [sp]
	str	r6, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r7, [sp, #0xfc]
	adds	r7, #5
	ldr	r0, [r4, #0x18]
	adds	r1, r7, #0
	lsls	r1, r1, #6
	mov	sb, r1
	add	r0, sb
	adds	r0, #0xa
	ldr	r2, [sp, #0x178]
	lsrs	r1, r2, #0x10
	mov	r3, r8
	str	r3, [sp]
	str	r6, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r4, [sp, #0xf4]
	ldr	r7, [pc, #0xfc]
	adds	r5, r4, r7
	ldr	r0, [r5]
	ldr	r4, [pc, #0xf8]
	adds	r0, r0, r4
	movs	r1, #0
	bl	func_0809AA70
	ldr	r7, [r0]
	ldr	r0, [r5]
	adds	r0, r0, r4
	movs	r1, #0
	bl	func_0809AA70
	ldr	r4, [r0, #4]
	ldr	r0, [sp, #0xf8]
	ldr	r1, [r0, #0x18]
	add	r1, sl
	adds	r1, #0x34
	str	r6, [sp]
	adds	r0, r7, #0
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r2, [sp, #0xf8]
	ldr	r1, [r2, #0x18]
	add	r1, sb
	adds	r1, #0x34
	str	r6, [sp]
	adds	r0, r4, #0
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r3, [sp, #0xf8]
	ldr	r0, [r3, #0x18]
	add	r0, sl
	adds	r0, #0x36
	ldr	r5, [sp, #0x164]
	lsrs	r4, r5, #0x10
	mov	r7, r8
	str	r7, [sp]
	str	r6, [sp, #4]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r1, [sp, #0xf8]
	ldr	r0, [r1, #0x18]
	add	r0, sb
	adds	r0, #0x36
	str	r7, [sp]
	str	r6, [sp, #4]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r2, [sp, #0xfc]
	adds	r2, #8
	str	r2, [sp, #0xfc]
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	add	r1, sp, #8
	lsls	r0, r2, #3
	strh	r0, [r1]
	ldr	r3, [sp, #0xf4]
	ldr	r4, [pc, #0x74]
	adds	r2, r3, r4
	ldr	r0, [r2]
	cmp	r0, #0x3c
	bhi	.L08067BC2
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L08067BBC
	ldm	r1!, {r5, r6, r7}
	stm	r0!, {r5, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067BBC:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L08067BC2:
	ldr	r1, [sp, #0xfc]
	adds	r1, #1
	ldr	r2, [sp, #0xf8]
	ldr	r0, [r2, #0x18]
	lsls	r4, r1, #6
	adds	r0, r0, r4
	adds	r0, #8
	ldr	r1, [pc, #0x48]
	movs	r2, #0
	str	r2, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	ldr	r3, [sp, #0xf4]
	ldr	r6, [pc, #0x28]
	adds	r0, r3, r6
	ldr	r0, [r0]
	ldr	r7, [pc, #0x28]
	adds	r0, r0, r7
	ldrb	r0, [r0, #4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	beq	.L08067C24
	ldr	r0, [sp, #0xf8]
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x14
	ldr	r0, [pc, #0x20]
	movs	r2, #0xa8
	lsls	r2, r2, #1
	str	r5, [sp]
	movs	r3, #0
	bl	func_0804EBDC
	b	.L08067C3A
	.word	0x058C0000
	.word	0x1AA80000
	.word	0x0DE80000
	.word	0x015B0000
	.word	0x86A00000
	.byte	0x01
	.byte	0x00
.L08067C24:
	ldr	r2, [sp, #0xf8]
	ldr	r1, [r2, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x12
	ldr	r0, [pc, #0x1ec]
	movs	r2, #0xa8
	lsls	r2, r2, #1
	str	r5, [sp]
	movs	r3, #0
	bl	func_0804EBDC
.L08067C3A:
	ldr	r4, [sp, #0xfc]
	adds	r4, #1
	ldr	r3, [sp, #0xf8]
	ldr	r0, [r3, #0x18]
	lsls	r4, r4, #6
	adds	r0, r0, r4
	adds	r0, #0x18
	ldr	r5, [sp, #0x11c]
	lsrs	r1, r5, #0x10
	movs	r6, #0
	str	r6, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r7, [sp, #0xf8]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x28
	ldr	r2, [sp, #0x13c]
	lsrs	r1, r2, #0x10
	str	r6, [sp]
	str	r5, [sp, #4]
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0xfc]
	adds	r3, #2
	str	r3, [sp, #0xfc]
	ldr	r4, [sp, #0xf4]
	ldr	r5, [pc, #0x1a0]
	adds	r0, r4, r5
	ldr	r1, [r0]
	ldr	r6, [pc, #0x1a0]
	adds	r0, r1, r6
	ldrb	r0, [r0, #4]
	lsls	r0, r0, #0x1f
	ldr	r7, [pc, #0x190]
	str	r7, [sp, #0x104]
	cmp	r0, #0
	beq	.L08067C96
	ldr	r0, [pc, #0x194]
	str	r0, [sp, #0x104]
.L08067C96:
	movs	r2, #0
	str	r2, [sp, #0x108]
	ldr	r3, [pc, #0x190]
	adds	r0, r1, r3
	ldr	r0, [r0]
	cmp	r2, r0
	blo	.L08067CA6
	b	.L0806805A
.L08067CA6:
	ldr	r4, [sp, #0x160]
	ldrb	r0, [r4]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	cmp	r2, r0
	blo	.L08067CB6
	b	.L0806805A
.L08067CB6:
	movs	r5, #0x20
	mov	sl, r5
	ldr	r7, [pc, #0x174]
	ldr	r6, [sp, #0xf4]
	adds	r7, r6, r7
	str	r7, [sp, #0x10c]
.L08067CC2:
	movs	r6, #0
	ldr	r1, [sp, #0x160]
	ldrb	r0, [r1]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	ldr	r2, [sp, #0x108]
	subs	r0, r0, r2
	ldr	r5, [sp, #0xfc]
	adds	r5, #1
	ldr	r3, [sp, #0xf8]
	ldr	r1, [r3, #0x18]
	lsls	r4, r5, #6
	adds	r1, r1, r4
	adds	r1, #8
	mov	r7, sl
	str	r7, [sp]
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r1, [sp, #0xf8]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r4
	adds	r0, #0xa
	movs	r2, #0x38
	lsls	r1, r2, #0x10
	str	r6, [sp]
	str	r7, [sp, #4]
	lsrs	r1, r1, #0x10
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #0x40
	str	r0, [sp, #0xc]
	add	r0, sp, #8
	ldr	r3, [sp, #0xfc]
	lsls	r1, r3, #3
	strh	r1, [r0]
	ldr	r4, [sp, #0x10c]
	ldr	r0, [r4]
	adds	r2, r1, #0
	str	r5, [sp, #0x184]
	cmp	r0, #0x3c
	bhi	.L08067D3C
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08067D34
	add	r1, sp, #8
	ldm	r1!, {r5, r6, r7}
	stm	r0!, {r5, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067D34:
	ldr	r1, [sp, #0x10c]
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08067D3C:
	movs	r0, #0xd0
	str	r0, [sp, #0xc]
	add	r0, sp, #8
	strh	r2, [r0]
	ldr	r3, [sp, #0xf4]
	ldr	r4, [pc, #0xe8]
	adds	r2, r3, r4
	ldr	r0, [r2]
	cmp	r0, #0x3c
	bhi	.L08067D6A
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L08067D64
	add	r1, sp, #8
	ldm	r1!, {r5, r6, r7}
	stm	r0!, {r5, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067D64:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L08067D6A:
	movs	r0, #0x40
	str	r0, [sp, #0xc]
	add	r1, sp, #8
	ldr	r2, [sp, #0xfc]
	adds	r2, #2
	lsls	r0, r2, #3
	strh	r0, [r1]
	ldr	r0, [sp, #0xf4]
	ldr	r1, [pc, #0xb8]
	adds	r3, r0, r1
	ldr	r0, [r3]
	mov	r8, r2
	cmp	r0, #0x3b
	bhi	.L08067DA0
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r3, r0
	cmp	r0, #0
	beq	.L08067D9A
	add	r1, sp, #8
	ldm	r1!, {r2, r4, r5}
	stm	r0!, {r2, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067D9A:
	ldr	r0, [r3]
	adds	r0, #1
	str	r0, [r3]
.L08067DA0:
	movs	r0, #0xe0
	str	r0, [sp, #0xc]
	ldr	r6, [sp, #0xf4]
	ldr	r7, [pc, #0x8c]
	adds	r2, r6, r7
	ldr	r0, [r2]
	cmp	r0, #0x3b
	bhi	.L08067DCA
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L08067DC4
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08067DC4:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L08067DCA:
	ldr	r6, [sp, #0xf4]
	ldr	r7, [pc, #0x50]
	adds	r0, r6, r7
	ldr	r0, [r0]
	ldr	r1, [pc, #0x50]
	adds	r0, r0, r1
	ldr	r1, [sp, #0x108]
	bl	func_0809AA50
	ldr	r7, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x104]
	bl	func_080D0692
	adds	r5, r0, #0
	cmp	r5, #0
	beq	.L08067E6A
	ldr	r2, [sp, #0xf8]
	ldr	r0, [r2, #0x18]
	ldr	r3, [sp, #0x184]
	lsls	r6, r3, #6
	adds	r0, r0, r6
	adds	r0, #0x14
	movs	r1, #0
	str	r1, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0xad
	lsls	r1, r1, #1
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	cmp	r5, #0x64
	ble	.L08067E38
	ldr	r0, [sp, #0xf8]
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r6
	adds	r1, #0x1e
	b	.L08067E44
	.word	0x27100000
	.word	0x058C0000
	.word	0x1AA80000
	.word	0x86A00000
	.word	0x1AB00001
	.word	0x0DE80000
	.word	0x11BC0000
	.byte	0x00
	.byte	0x00
.L08067E38:
	cmp	r5, #0xa
	ble	.L08067E54
	ldr	r2, [sp, #0xf8]
	ldr	r1, [r2, #0x18]
	adds	r1, r1, r6
	adds	r1, #0x1c
.L08067E44:
	str	r4, [sp]
	adds	r0, r5, #0
	movs	r2, #0xa8
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EBDC
	b	.L08067E6A
.L08067E54:
	ldr	r3, [sp, #0xf8]
	ldr	r1, [r3, #0x18]
	adds	r1, r1, r6
	adds	r1, #0x1a
	str	r4, [sp]
	adds	r0, r5, #0
	movs	r2, #0xa8
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EBDC
.L08067E6A:
	adds	r0, r7, #0
	ldr	r1, [sp, #0x104]
	bl	func_080D0706
	adds	r1, r0, #0
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	ldr	r1, [sp, #0x104]
	bl	func_080D0692
	adds	r4, r0, #0
	movs	r6, #0
	ldr	r5, [sp, #0xfc]
	adds	r5, #3
	str	r5, [sp, #0x188]
	ldr	r7, [sp, #0x108]
	adds	r7, #1
	mov	sb, r7
	b	.L08067EB8
.L08067E92:
	ldr	r1, [sp, #0xf8]
	ldr	r0, [r1, #0x18]
	mov	r2, r8
	lsls	r1, r2, #6
	adds	r0, r0, r1
	movs	r1, #0x11
	subs	r1, r1, r6
	lsls	r1, r1, #1
	adds	r0, r0, r1
	movs	r1, #2
	str	r1, [sp]
	mov	r3, sl
	str	r3, [sp, #4]
	movs	r1, #0x88
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r6, #1
.L08067EB8:
	adds	r1, r4, #0
	cmp	r4, #0
	bge	.L08067EC0
	adds	r1, r4, #7
.L08067EC0:
	asrs	r2, r1, #3
	cmp	r6, r2
	blt	.L08067E92
	cmp	r6, #9
	bgt	.L08067F1C
	ldr	r5, [sp, #0xf8]
	ldr	r1, [r5, #0x18]
	mov	r7, r8
	lsls	r0, r7, #6
	adds	r1, r1, r0
	movs	r0, #0x11
	subs	r0, r0, r6
	lsls	r0, r0, #1
	adds	r3, r1, r0
	lsls	r1, r2, #3
	subs	r1, r4, r1
	adds	r1, #0x80
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r0, #2
	str	r0, [sp]
	mov	r0, sl
	str	r0, [sp, #4]
	adds	r0, r3, #0
	b	.L08067F0E
.L08067EF2:
	ldr	r1, [sp, #0xf8]
	ldr	r0, [r1, #0x18]
	mov	r2, r8
	lsls	r1, r2, #6
	adds	r0, r0, r1
	movs	r1, #0x11
	subs	r1, r1, r6
	lsls	r1, r1, #1
	adds	r0, r0, r1
	movs	r1, #2
	str	r1, [sp]
	mov	r3, sl
	str	r3, [sp, #4]
	movs	r1, #0x80
.L08067F0E:
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r6, #1
	cmp	r6, #9
	ble	.L08067EF2
.L08067F1C:
	movs	r6, #0
	ldr	r4, [sp, #0xf4]
	ldr	r5, [pc, #0x70]
	adds	r0, r4, r5
	ldr	r0, [r0]
	ldr	r7, [pc, #0x70]
	adds	r0, r0, r7
	ldr	r1, [sp, #0x108]
	bl	func_0809AA50
	ldr	r0, [r0, #4]
	adds	r7, r0, #0
	ldr	r1, [sp, #0x104]
	bl	func_080D0692
	adds	r5, r0, #0
	cmp	r5, #0
	beq	.L08067F76
	ldr	r1, [sp, #0xf8]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x184]
	lsls	r4, r2, #6
	adds	r0, r0, r4
	adds	r0, #0x32
	str	r6, [sp]
	mov	r3, sl
	str	r3, [sp, #4]
	movs	r1, #0xad
	lsls	r1, r1, #1
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	ldr	r0, [sp, #0xf8]
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x30
	mov	r2, sl
	str	r2, [sp]
	adds	r0, r5, #0
	movs	r2, #0xa8
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EBDC
.L08067F76:
	adds	r0, r7, #0
	ldr	r1, [sp, #0x104]
	bl	func_080D0706
	adds	r1, r0, #0
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	ldr	r1, [sp, #0x104]
	bl	func_080D0692
	adds	r4, r0, #0
	movs	r5, #0x24
	b	.L08067FBE
	.word	0x058C0000
	.word	0x1AA80000
	.byte	0x00
	.byte	0x00
.L08067F9C:
	ldr	r3, [sp, #0xf8]
	ldr	r0, [r3, #0x18]
	mov	r7, r8
	lsls	r1, r7, #6
	adds	r0, r0, r1
	adds	r0, r0, r5
	movs	r1, #2
	str	r1, [sp]
	mov	r1, sl
	str	r1, [sp, #4]
	movs	r1, #0x91
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #2
	adds	r6, #1
.L08067FBE:
	adds	r1, r4, #0
	cmp	r4, #0
	bge	.L08067FC6
	adds	r1, r4, #7
.L08067FC6:
	asrs	r2, r1, #3
	cmp	r6, r2
	blt	.L08067F9C
	cmp	r6, #9
	bgt	.L08068030
	ldr	r3, [sp, #0xf8]
	ldr	r1, [r3, #0x18]
	mov	r5, r8
	lsls	r0, r5, #6
	adds	r1, r1, r0
	adds	r0, r6, #0
	adds	r0, #0x12
	lsls	r0, r0, #1
	adds	r3, r1, r0
	lsls	r1, r2, #3
	subs	r1, r4, r1
	adds	r1, #0x89
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r0, #2
	str	r0, [sp]
	mov	r7, sl
	str	r7, [sp, #4]
	adds	r0, r3, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r6, #1
	cmp	r6, #9
	bgt	.L08068030
	lsls	r0, r6, #1
	adds	r4, r0, #0
	adds	r4, #0x24
.L0806800A:
	ldr	r1, [sp, #0xf8]
	ldr	r0, [r1, #0x18]
	mov	r2, r8
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r4
	movs	r1, #2
	str	r1, [sp]
	mov	r3, sl
	str	r3, [sp, #4]
	movs	r1, #0x89
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r4, #2
	adds	r6, #1
	cmp	r6, #9
	ble	.L0806800A
.L08068030:
	ldr	r4, [sp, #0x188]
	str	r4, [sp, #0xfc]
	mov	r5, sb
	str	r5, [sp, #0x108]
	ldr	r6, [sp, #0xf4]
	ldr	r7, [pc, #0x188]
	adds	r0, r6, r7
	ldr	r0, [r0]
	ldr	r1, [pc, #0x184]
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	sb, r0
	bhs	.L0806805A
	ldr	r2, [sp, #0x160]
	ldrb	r0, [r2]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	cmp	sb, r0
	bhs	.L0806805A
	b	.L08067CC2
.L0806805A:
	ldr	r3, [sp, #0xfc]
	adds	r3, #1
	str	r3, [sp, #0xfc]
	movs	r4, #1
	mov	sb, r4
	ldr	r5, [sp, #0xf4]
	ldr	r6, [pc, #0x15c]
	adds	r0, r5, r6
	ldr	r0, [r0]
	ldr	r7, [pc, #0x15c]
	adds	r0, r0, r7
	ldr	r0, [r0]
	cmp	sb, r0
	blo	.L08068078
	b	.L080681A6
.L08068078:
	movs	r0, #0
	mov	sl, r0
	movs	r1, #0x20
	mov	r8, r1
	lsls	r0, r3, #6
	adds	r7, r0, #0
	adds	r7, #0x80
	adds	r2, r6, #0
	adds	r2, r5, r2
	str	r2, [sp, #0x114]
.L0806808C:
	ldr	r3, [sp, #0x160]
	ldrb	r0, [r3]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r4, #3
	ands	r0, r4
	movs	r1, #4
	rsbs	r1, r1, #0
	add	r5, sp, #0x110
	ldrb	r5, [r5]
	ands	r1, r5
	orrs	r1, r0
	add	r6, sp, #0x110
	strb	r1, [r6]
	lsls	r1, r1, #0x1e
	lsrs	r1, r1, #0x1e
	mov	r0, sb
	subs	r1, r1, r0
	ands	r1, r4
	ldr	r2, [sp, #0xf8]
	ldr	r0, [r2, #0x18]
	ldr	r3, [sp, #0xfc]
	lsls	r6, r3, #6
	adds	r0, r0, r6
	adds	r0, #4
	lsls	r1, r1, #2
	adds	r1, #0x48
	mov	r4, sl
	str	r4, [sp]
	mov	r5, r8
	str	r5, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r1, [sp, #0xf8]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r6
	adds	r0, #0xa
	str	r4, [sp]
	str	r5, [sp, #4]
	ldr	r2, [sp, #0x16c]
	lsrs	r1, r2, #0x10
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0xf8]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r7
	adds	r0, #0xa
	str	r4, [sp]
	str	r5, [sp, #4]
	ldr	r4, [sp, #0x178]
	lsrs	r1, r4, #0x10
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r5, [sp, #0x114]
	ldr	r0, [r5]
	ldr	r1, [pc, #0xc8]
	adds	r0, r0, r1
	mov	r1, sb
	bl	func_0809AA70
	ldr	r4, [r0]
	ldr	r0, [r5]
	ldr	r2, [pc, #0xb8]
	adds	r0, r0, r2
	mov	r1, sb
	bl	func_0809AA70
	ldr	r5, [r0, #4]
	ldr	r3, [sp, #0xf8]
	ldr	r1, [r3, #0x18]
	adds	r1, r1, r6
	adds	r1, #0x34
	mov	r0, r8
	str	r0, [sp]
	adds	r0, r4, #0
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r2, [sp, #0xf8]
	ldr	r1, [r2, #0x18]
	adds	r1, r1, r7
	adds	r1, #0x34
	mov	r3, r8
	str	r3, [sp]
	adds	r0, r5, #0
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r4, [sp, #0xf8]
	ldr	r0, [r4, #0x18]
	adds	r0, r0, r6
	adds	r0, #0x36
	ldr	r5, [sp, #0x164]
	lsrs	r4, r5, #0x10
	mov	r6, sl
	str	r6, [sp]
	mov	r1, r8
	str	r1, [sp, #4]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r2, [sp, #0xf8]
	ldr	r0, [r2, #0x18]
	adds	r0, r0, r7
	adds	r0, #0x36
	str	r6, [sp]
	mov	r3, r8
	str	r3, [sp, #4]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	movs	r4, #0xa0
	lsls	r4, r4, #1
	adds	r7, r7, r4
	ldr	r5, [sp, #0xfc]
	adds	r5, #5
	str	r5, [sp, #0xfc]
	movs	r6, #1
	add	sb, r6
	ldr	r1, [sp, #0x114]
	ldr	r0, [r1]
	ldr	r2, [pc, #0x30]
	adds	r0, r0, r2
	ldr	r0, [r0]
	cmp	sb, r0
	bhs	.L080681A6
	b	.L0806808C
.L080681A6:
	ldr	r3, [sp, #0xfc]
	lsls	r1, r3, #0x13
	asrs	r1, r1, #0x10
	ldr	r0, [sp, #0xf8]
	bl	func_08075A80
	ldr	r0, [sp, #0xf4]
	add	sp, #0x1a4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000058C
	.word	0x00001AB0
	.word	0x00001BA4
	.word	0x00001AA8
	.size func_0806617C, .-func_0806617C

@ ------------------------------------------------------------
@ func_080681D4  @ ROM 0x0681D4  (6386 bytes, 2728 ins)  [Stan: func_08068344 @ 08068344]
@   refs: 0x08069118, 0x080E6E38, 0x080FB1F8, 0x080FB20C, 0x080FB214, 0x080FB220, 0x083ED9FC, 0x084D7178 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080681D4
	.type func_080681D4, %function
func_080681D4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xf4
	str	r0, [sp, #0xbc]
	ldr	r0, [pc, #0xa8]
	str	r0, [sp]
	ldr	r0, [sp, #0xbc]
	movs	r3, #0x20
	bl	func_0807685C
	ldr	r0, [sp, #0xbc]
	ldr	r2, [pc, #0x9c]
	adds	r1, r0, r2
	ldr	r0, [pc, #0x9c]
	str	r0, [r1]
	ldr	r3, [sp, #0xbc]
	ldr	r4, [pc, #0x9c]
	adds	r0, r3, r4
	ldr	r1, [pc, #0x9c]
	bl	func_0805E410
	ldr	r5, [sp, #0xbc]
	ldr	r5, [r5, #4]
	str	r5, [sp, #0xc0]
	ldr	r3, [pc, #0x94]
	add	r2, sp, #0x38
	movs	r0, #6
	movs	r1, #2
	strh	r0, [r2]
	strh	r1, [r2, #2]
	ldr	r0, [sp, #0x38]
	ldr	r7, [sp, #0xbc]
	movs	r1, #0xc8
	lsls	r1, r1, #3
	adds	r4, r7, r1
	str	r3, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r0, [r7]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #1
	adds	r6, r0, #0
	movs	r5, #0x38
	lsls	r2, r5, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	adds	r1, r4, #0
	bl	func_08008F14
	add	r7, sp, #8
	mov	sb, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080682AC
	cmp	r1, #0
	beq	.L08068266
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068266:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r5, sp
	adds	r5, #0x44
	str	r5, [sp, #0xe0]
	ldr	r7, [sp, #0xbc]
	ldr	r0, [pc, #0x2c]
	adds	r7, r7, r0
	mov	sl, r7
	mov	r1, sp
	adds	r1, #0x50
	str	r1, [sp, #0xe4]
	ldr	r3, [pc, #0x24]
	ldr	r2, [sp, #0xbc]
	adds	r3, r2, r3
	str	r3, [sp, #0xdc]
	b	.L08068396
	.word	0xB1F80000
	.word	0x05B4080F
	.word	0x6E380000
	.word	0x09C4080E
	.word	0xD9FC0000
	.word	0xB20C083E
	.word	0x07C4080F
	.word	0x05BC0000
	.byte	0x00
	.byte	0x00
.L080682AC:
	str	r1, [sp, #0xec]
	movs	r0, #1
	str	r0, [sp, #0x40]
	ldr	r0, [r6]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x3c]
	add	r1, sp, #0x40
	add	r0, sp, #0x3c
	cmp	r4, #1
	bhs	.L080682C6
	adds	r0, r1, #0
.L080682C6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080682E4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080682E8
	mov	r0, r8
	bl	func_080D3378
	b	.L080682E8
.L080682E4:
	movs	r0, #0
	mov	r8, r0
.L080682E8:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r5, sp
	adds	r5, #0x44
	str	r5, [sp, #0xe0]
	ldr	r7, [sp, #0xbc]
	ldr	r0, [pc, #0x4c]
	adds	r7, r7, r0
	mov	sl, r7
	mov	r1, sp
	adds	r1, #0x50
	str	r1, [sp, #0xe4]
	ldr	r5, [pc, #0x44]
	ldr	r4, [sp, #0xbc]
	adds	r5, r4, r5
	str	r5, [sp, #0xdc]
	ldr	r7, [sp, #0xec]
	cmp	r2, r7
	beq	.L0806832C
.L08068312:
	cmp	r3, #0
	beq	.L08068322
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068322:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xec]
	cmp	r2, r0
	bne	.L08068312
.L0806832C:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x40]
	cmp	r0, #1
	bne	.L08068350
	cmp	r5, #0
	beq	.L08068344
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068344:
	adds	r5, #0x10
	b	.L08068372
	.word	0x000007C4
	.word	0x000005BC
.L08068350:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08068370
.L08068358:
	cmp	r2, #0
	beq	.L08068368
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068368:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08068358
.L08068370:
	adds	r5, r2, #0
.L08068372:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08068382
.L0806837C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806837C
.L08068382:
	cmp	r0, #0
	beq	.L0806838A
	bl	func_080CFAE4
.L0806838A:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08068396:
	ldr	r3, [pc, #0x60]
	movs	r1, #8
	movs	r2, #2
	add	r0, sp, #0x44
	strh	r1, [r0]
	ldr	r0, [sp, #0xe0]
	strh	r2, [r0, #2]
	ldr	r0, [sp, #0x44]
	str	r3, [sp]
	mov	r1, sl
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r1, [sp, #0xbc]
	ldr	r0, [r1]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #2
	adds	r6, r0, #0
	movs	r4, #0x44
	lsls	r2, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	mov	r1, sl
	bl	func_08008F14
	add	r5, sp, #8
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080683FC
	cmp	r1, #0
	beq	.L080683EE
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080683EE:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080684BC
	.word	0xB2140000
	.byte	0x0F
	.byte	0x08
.L080683FC:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x4c]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x48]
	add	r1, sp, #0x4c
	add	r0, sp, #0x48
	cmp	r4, #1
	bhs	.L08068414
	adds	r0, r1, #0
.L08068414:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08068432
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08068436
	mov	r0, r8
	bl	func_080D3378
	b	.L08068436
.L08068432:
	movs	r0, #0
	mov	r8, r0
.L08068436:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L0806845A
.L08068442:
	cmp	r3, #0
	beq	.L08068452
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068452:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08068442
.L0806845A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x4c]
	cmp	r0, #1
	bne	.L08068476
	cmp	r5, #0
	beq	.L08068472
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068472:
	adds	r5, #0x10
	b	.L08068498
.L08068476:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08068496
.L0806847E:
	cmp	r2, #0
	beq	.L0806848E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806848E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806847E
.L08068496:
	adds	r5, r2, #0
.L08068498:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080684A8
.L080684A2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080684A2
.L080684A8:
	cmp	r0, #0
	beq	.L080684B0
	bl	func_080CFAE4
.L080684B0:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080684BC:
	ldr	r2, [pc, #0x58]
	movs	r1, #2
	add	r0, sp, #0x50
	strh	r1, [r0]
	ldr	r0, [sp, #0xe4]
	strh	r1, [r0, #2]
	ldr	r0, [sp, #0x50]
	str	r2, [sp]
	ldr	r1, [sp, #0xdc]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r1, [sp, #0xbc]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	movs	r3, #0x54
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	ldr	r1, [sp, #0xdc]
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806851C
	cmp	r1, #0
	beq	.L08068510
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068510:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080685DC
	.word	0x080FB220
.L0806851C:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x58]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x54]
	add	r1, sp, #0x58
	add	r0, sp, #0x54
	cmp	r4, #1
	bhs	.L08068534
	adds	r0, r1, #0
.L08068534:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08068552
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08068556
	mov	r0, r8
	bl	func_080D3378
	b	.L08068556
.L08068552:
	movs	r0, #0
	mov	r8, r0
.L08068556:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L0806857A
.L08068562:
	cmp	r3, #0
	beq	.L08068572
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068572:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08068562
.L0806857A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x58]
	cmp	r0, #1
	bne	.L08068596
	cmp	r5, #0
	beq	.L08068592
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068592:
	adds	r5, #0x10
	b	.L080685B8
.L08068596:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080685B6
.L0806859E:
	cmp	r2, #0
	beq	.L080685AE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080685AE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806859E
.L080685B6:
	adds	r5, r2, #0
.L080685B8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080685C8
.L080685C2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080685C2
.L080685C8:
	cmp	r0, #0
	beq	.L080685D0
	bl	func_080CFAE4
.L080685D0:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080685DC:
	ldr	r1, [sp, #0xbc]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x3c]
	movs	r3, #0x58
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08068628
	cmp	r1, #0
	beq	.L08068616
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068616:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r3, #0x20
	mov	sl, r3
	b	.L080686F4
	.word	0x89D80000
	.byte	0x4D
	.byte	0x08
.L08068628:
	str	r1, [sp, #0xec]
	movs	r4, #1
	str	r4, [sp, #0x60]
	ldr	r1, [r6]
	ldr	r5, [sp, #0xec]
	subs	r0, r5, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x5c]
	add	r2, sp, #0x60
	add	r0, sp, #0x5c
	cmp	r4, #1
	bhs	.L08068642
	adds	r0, r2, #0
.L08068642:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08068662
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806865E
	mov	r0, r8
	bl	func_080D3378
.L0806865E:
	ldr	r1, [r6]
	b	.L08068666
.L08068662:
	movs	r0, #0
	mov	r8, r0
.L08068666:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	movs	r7, #1
	lsls	r7, r7, #5
	mov	sl, r7
	b	.L0806868A
.L08068676:
	cmp	r3, #0
	beq	.L08068686
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068686:
	adds	r2, #0x10
	adds	r3, #0x10
.L0806868A:
	ldr	r0, [sp, #0xec]
	cmp	r2, r0
	bne	.L08068676
	adds	r5, r3, #0
	ldr	r0, [sp, #0x60]
	cmp	r0, #1
	bne	.L080686AC
	cmp	r5, #0
	beq	.L080686A8
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080686A8:
	adds	r5, #0x10
	b	.L080686CE
.L080686AC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080686CC
.L080686B4:
	cmp	r2, #0
	beq	.L080686C4
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080686C4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080686B4
.L080686CC:
	adds	r5, r2, #0
.L080686CE:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080686DE
.L080686D8:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080686D8
.L080686DE:
	cmp	r1, #0
	beq	.L080686E8
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080686E8:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080686F4:
	ldr	r1, [sp, #0xbc]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r2, #0xa0
	lsls	r2, r2, #0x13
	add	r2, sl
	add	r0, sp, #8
	movs	r3, #0x20
	bl	func_08008F14
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08068738
	cmp	r1, #0
	beq	.L0806872A
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806872A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080687FE
	.word	0x8A580000
	.byte	0x4D
	.byte	0x08
.L08068738:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x68]
	ldr	r1, [r6]
	mov	r7, sl
	subs	r0, r7, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x64]
	add	r2, sp, #0x68
	add	r0, sp, #0x64
	cmp	r4, #1
	bhs	.L08068752
	adds	r0, r2, #0
.L08068752:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08068772
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806876E
	mov	r0, r8
	bl	func_080D3378
.L0806876E:
	ldr	r1, [r6]
	b	.L08068776
.L08068772:
	movs	r0, #0
	mov	r8, r0
.L08068776:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L0806879A
.L08068782:
	cmp	r3, #0
	beq	.L08068792
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068792:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08068782
.L0806879A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x68]
	cmp	r0, #1
	bne	.L080687B6
	cmp	r5, #0
	beq	.L080687B2
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080687B2:
	adds	r5, #0x10
	b	.L080687D8
.L080687B6:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080687D6
.L080687BE:
	cmp	r2, #0
	beq	.L080687CE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080687CE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080687BE
.L080687D6:
	adds	r5, r2, #0
.L080687D8:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080687E8
.L080687E2:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080687E2
.L080687E8:
	cmp	r1, #0
	beq	.L080687F2
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080687F2:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080687FE:
	ldr	r1, [sp, #0xbc]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x59
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08068844
	cmp	r1, #0
	beq	.L08068838
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068838:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806890A
	.word	0x084D8C78
.L08068844:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x70]
	ldr	r1, [r6]
	mov	r3, sl
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x6c]
	add	r2, sp, #0x70
	add	r0, sp, #0x6c
	cmp	r4, #1
	bhs	.L0806885E
	adds	r0, r2, #0
.L0806885E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806887E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806887A
	mov	r0, r8
	bl	func_080D3378
.L0806887A:
	ldr	r1, [r6]
	b	.L08068882
.L0806887E:
	movs	r0, #0
	mov	r8, r0
.L08068882:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080688A6
.L0806888E:
	cmp	r3, #0
	beq	.L0806889E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806889E:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L0806888E
.L080688A6:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x70]
	cmp	r0, #1
	bne	.L080688C2
	cmp	r5, #0
	beq	.L080688BE
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080688BE:
	adds	r5, #0x10
	b	.L080688E4
.L080688C2:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080688E2
.L080688CA:
	cmp	r2, #0
	beq	.L080688DA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080688DA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080688CA
.L080688E2:
	adds	r5, r2, #0
.L080688E4:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080688F4
.L080688EE:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080688EE
.L080688F4:
	cmp	r1, #0
	beq	.L080688FE
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080688FE:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806890A:
	ldr	r1, [sp, #0xbc]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x5a
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08068950
	cmp	r1, #0
	beq	.L08068944
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068944:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08068A16
	.word	0x084D8B78
.L08068950:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x78]
	ldr	r1, [r6]
	mov	r3, sl
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x74]
	add	r2, sp, #0x78
	add	r0, sp, #0x74
	cmp	r4, #1
	bhs	.L0806896A
	adds	r0, r2, #0
.L0806896A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806898A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08068986
	mov	r0, r8
	bl	func_080D3378
.L08068986:
	ldr	r1, [r6]
	b	.L0806898E
.L0806898A:
	movs	r0, #0
	mov	r8, r0
.L0806898E:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080689B2
.L0806899A:
	cmp	r3, #0
	beq	.L080689AA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080689AA:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L0806899A
.L080689B2:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x78]
	cmp	r0, #1
	bne	.L080689CE
	cmp	r5, #0
	beq	.L080689CA
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080689CA:
	adds	r5, #0x10
	b	.L080689F0
.L080689CE:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080689EE
.L080689D6:
	cmp	r2, #0
	beq	.L080689E6
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080689E6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080689D6
.L080689EE:
	adds	r5, r2, #0
.L080689F0:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08068A00
.L080689FA:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080689FA
.L08068A00:
	cmp	r1, #0
	beq	.L08068A0A
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08068A0A:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08068A16:
	ldr	r1, [sp, #0xbc]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x5b
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08068A5C
	cmp	r1, #0
	beq	.L08068A50
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068A50:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08068B22
	.word	0x084D8BF8
.L08068A5C:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x80]
	ldr	r1, [r6]
	mov	r3, sl
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x7c]
	add	r2, sp, #0x80
	add	r0, sp, #0x7c
	cmp	r4, #1
	bhs	.L08068A76
	adds	r0, r2, #0
.L08068A76:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08068A96
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08068A92
	mov	r0, r8
	bl	func_080D3378
.L08068A92:
	ldr	r1, [r6]
	b	.L08068A9A
.L08068A96:
	movs	r0, #0
	mov	r8, r0
.L08068A9A:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r2, r1, #0
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L08068ABE
.L08068AA6:
	cmp	r3, #0
	beq	.L08068AB6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068AB6:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08068AA6
.L08068ABE:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x80]
	cmp	r0, #1
	bne	.L08068ADA
	cmp	r5, #0
	beq	.L08068AD6
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068AD6:
	adds	r5, #0x10
	b	.L08068AFC
.L08068ADA:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08068AFA
.L08068AE2:
	cmp	r2, #0
	beq	.L08068AF2
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068AF2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08068AE2
.L08068AFA:
	adds	r5, r2, #0
.L08068AFC:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08068B0C
.L08068B06:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08068B06
.L08068B0C:
	cmp	r1, #0
	beq	.L08068B16
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08068B16:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08068B22:
	ldr	r1, [sp, #0xbc]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x38]
	movs	r3, #0x80
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	adds	r3, #0xa0
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08068B6C
	cmp	r1, #0
	beq	.L08068B5C
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068B5C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r3, #0x40
	str	r3, [sp, #0xd8]
	b	.L08068C3E
	.word	0x084D7178
.L08068B6C:
	str	r1, [sp, #0xec]
	movs	r0, #1
	add	r1, sp, #0x88
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0xec]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x84]
	ldr	r0, [r1]
	add	r2, sp, #0x84
	mov	sl, r1
	cmp	r4, r0
	bhs	.L08068B8A
	mov	r2, sl
.L08068B8A:
	ldr	r0, [r2]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08068BA8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08068BAC
	mov	r0, r8
	bl	func_080D3378
	b	.L08068BAC
.L08068BA8:
	movs	r0, #0
	mov	r8, r0
.L08068BAC:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	movs	r5, #2
	lsls	r5, r5, #5
	str	r5, [sp, #0xd8]
	ldr	r7, [sp, #0xec]
	cmp	r2, r7
	beq	.L08068BDA
.L08068BC0:
	cmp	r3, #0
	beq	.L08068BD0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068BD0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xec]
	cmp	r2, r0
	bne	.L08068BC0
.L08068BDA:
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L08068BF8
	cmp	r5, #0
	beq	.L08068BF4
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068BF4:
	adds	r5, #0x10
	b	.L08068C1A
.L08068BF8:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08068C18
.L08068C00:
	cmp	r2, #0
	beq	.L08068C10
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068C10:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08068C00
.L08068C18:
	adds	r5, r2, #0
.L08068C1A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08068C2A
.L08068C24:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08068C24
.L08068C2A:
	cmp	r0, #0
	beq	.L08068C32
	bl	func_080CFAE4
.L08068C32:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r1, [sp, #0xf0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08068C3E:
	ldr	r2, [sp, #0xbc]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r2, #0xa0
	lsls	r2, r2, #0x13
	ldr	r3, [sp, #0xd8]
	adds	r2, r3, r2
	add	r0, sp, #8
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08068C84
	cmp	r1, #0
	beq	.L08068C76
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068C76:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08068D50
	.word	0x72980000
	.byte	0x4D
	.byte	0x08
.L08068C84:
	str	r1, [sp, #0xec]
	movs	r0, #1
	add	r1, sp, #0x90
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0xec]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x8c
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08068CA2
	mov	r0, sl
.L08068CA2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08068CC0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08068CC4
	mov	r0, r8
	bl	func_080D3378
	b	.L08068CC4
.L08068CC0:
	movs	r0, #0
	mov	r8, r0
.L08068CC4:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0xec]
	cmp	r2, r4
	beq	.L08068CEC
.L08068CD2:
	cmp	r3, #0
	beq	.L08068CE2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068CE2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0xec]
	cmp	r2, r5
	bne	.L08068CD2
.L08068CEC:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L08068D0A
	cmp	r5, #0
	beq	.L08068D06
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068D06:
	adds	r5, #0x10
	b	.L08068D2C
.L08068D0A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08068D2A
.L08068D12:
	cmp	r2, #0
	beq	.L08068D22
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068D22:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08068D12
.L08068D2A:
	adds	r5, r2, #0
.L08068D2C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08068D3C
.L08068D36:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08068D36
.L08068D3C:
	cmp	r0, #0
	beq	.L08068D44
	bl	func_080CFAE4
.L08068D44:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08068D50:
	ldr	r1, [sp, #0xbc]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x38]
	movs	r3, #0x89
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	adds	r3, #0x97
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08068D98
	cmp	r1, #0
	beq	.L08068D8A
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068D8A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08068E64
	.word	0x74F80000
	.byte	0x4D
	.byte	0x08
.L08068D98:
	str	r1, [sp, #0xec]
	movs	r0, #1
	add	r1, sp, #0x98
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0xec]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x94
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08068DB6
	mov	r0, sl
.L08068DB6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08068DD4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08068DD8
	mov	r0, r8
	bl	func_080D3378
	b	.L08068DD8
.L08068DD4:
	movs	r0, #0
	mov	r8, r0
.L08068DD8:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0xec]
	cmp	r2, r4
	beq	.L08068E00
.L08068DE6:
	cmp	r3, #0
	beq	.L08068DF6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068DF6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0xec]
	cmp	r2, r5
	bne	.L08068DE6
.L08068E00:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L08068E1E
	cmp	r5, #0
	beq	.L08068E1A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068E1A:
	adds	r5, #0x10
	b	.L08068E40
.L08068E1E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08068E3E
.L08068E26:
	cmp	r2, #0
	beq	.L08068E36
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068E36:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08068E26
.L08068E3E:
	adds	r5, r2, #0
.L08068E40:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08068E50
.L08068E4A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08068E4A
.L08068E50:
	cmp	r0, #0
	beq	.L08068E58
	bl	func_080CFAE4
.L08068E58:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08068E64:
	ldr	r1, [sp, #0xbc]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x38]
	movs	r3, #0x92
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	adds	r3, #0x8e
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08068EAC
	cmp	r1, #0
	beq	.L08068E9E
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068E9E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08068F78
	.word	0x72B80000
	.byte	0x4D
	.byte	0x08
.L08068EAC:
	str	r1, [sp, #0xec]
	movs	r0, #1
	add	r1, sp, #0xa0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0xec]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x9c
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08068ECA
	mov	r0, sl
.L08068ECA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08068EE8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08068EEC
	mov	r0, r8
	bl	func_080D3378
	b	.L08068EEC
.L08068EE8:
	movs	r0, #0
	mov	r8, r0
.L08068EEC:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0xec]
	cmp	r2, r4
	beq	.L08068F14
.L08068EFA:
	cmp	r3, #0
	beq	.L08068F0A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068F0A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0xec]
	cmp	r2, r5
	bne	.L08068EFA
.L08068F14:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L08068F32
	cmp	r5, #0
	beq	.L08068F2E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068F2E:
	adds	r5, #0x10
	b	.L08068F54
.L08068F32:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08068F52
.L08068F3A:
	cmp	r2, #0
	beq	.L08068F4A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068F4A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08068F3A
.L08068F52:
	adds	r5, r2, #0
.L08068F54:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08068F64
.L08068F5E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08068F5E
.L08068F64:
	cmp	r0, #0
	beq	.L08068F6C
	bl	func_080CFAE4
.L08068F6C:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08068F78:
	ldr	r1, [sp, #0xbc]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x38]
	movs	r3, #0x9b
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #8
	adds	r3, #0x85
	bl	func_08008F14
	add	r4, sp, #8
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08068FC0
	cmp	r1, #0
	beq	.L08068FB2
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08068FB2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806908C
	.word	0x73D80000
	.byte	0x4D
	.byte	0x08
.L08068FC0:
	str	r1, [sp, #0xec]
	movs	r0, #1
	add	r1, sp, #0xa8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0xec]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa4
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08068FDE
	mov	r0, sl
.L08068FDE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08068FFC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08069000
	mov	r0, r8
	bl	func_080D3378
	b	.L08069000
.L08068FFC:
	movs	r0, #0
	mov	r8, r0
.L08069000:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0xec]
	cmp	r2, r4
	beq	.L08069028
.L0806900E:
	cmp	r3, #0
	beq	.L0806901E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806901E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0xec]
	cmp	r2, r5
	bne	.L0806900E
.L08069028:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L08069046
	cmp	r5, #0
	beq	.L08069042
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08069042:
	adds	r5, #0x10
	b	.L08069068
.L08069046:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08069066
.L0806904E:
	cmp	r2, #0
	beq	.L0806905E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806905E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806904E
.L08069066:
	adds	r5, r2, #0
.L08069068:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08069078
.L08069072:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08069072
.L08069078:
	cmp	r0, #0
	beq	.L08069080
	bl	func_080CFAE4
.L08069080:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806908C:
	movs	r1, #0
	ldr	r2, [sp, #0xbc]
	ldr	r3, [pc, #0x74]
	adds	r0, r2, r3
	ldr	r0, [r0]
	ldr	r4, [pc, #0x74]
	adds	r0, r0, r4
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L080690A6
	movs	r1, #1
.L080690A6:
	movs	r5, #4
	str	r5, [sp, #0xc4]
	cmp	r1, #0
	beq	.L080690B2
	movs	r7, #3
	str	r7, [sp, #0xc4]
.L080690B2:
	movs	r0, #5
	cmp	r1, #0
	beq	.L080690BA
	movs	r0, #6
.L080690BA:
	str	r0, [sp, #0xc8]
	movs	r0, #0
	str	r0, [sp, #0xcc]
	ldr	r1, [sp, #0xc8]
	cmp	r0, r1
	blt	.L080690CA
	bl	.L08069AA8
.L080690CA:
	ldr	r2, [sp, #0xbc]
	ldr	r3, [pc, #0x38]
	adds	r0, r2, r3
	ldr	r0, [r0]
	ldr	r4, [pc, #0x3c]
	adds	r0, r0, r4
	ldr	r1, [sp, #0xcc]
	bl	func_0800E528
	str	r0, [sp, #0xd0]
	bl	func_0800EF48
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	str	r0, [sp, #0xd4]
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF4C
	mov	sl, r0
	movs	r2, #1
	rsbs	r2, r2, #0
	ldr	r5, [sp, #0xcc]
	cmp	r5, #5
	bls	.L080690FC
	b	.L080692FE
.L080690FC:
	lsls	r0, r5, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000058C
	.word	0x00002185
	.word	0x00001BD8
	.word	0x08069118
	.word	0x08069234
	.word	0x08069130
	.word	0x0806918E
	.word	0x08069278
	.word	0x080691D4
	.word	0x080692BC
	.word	0x2F054657
	.word	0xE0E2D900
	.word	0x490200B8
	.word	0x68001840
	.word	0x00004687
	.word	0x08069148
	.word	0x08069160
	.word	0x08069168
	.word	0x0806916E
	.word	0x08069178
	.word	0x0806917E
	.word	0x08069188
	.word	0xE0CC4A00
	.word	0x00000193
	.word	0x005222CA
	.word	0x4A01E0C7
	.word	0x0000E0C5
	.word	0x00000195
	.word	0x005222CB
	.word	0x4A01E0BF
	.word	0x0000E0BD
	.word	0x00000197
	.word	0x005222CD
	.word	0x4650E0B7
	.word	0xD9002805
	.word	0x0080E0B3
	.word	0x18404901
	.word	0x46876800
	.word	0x080691A4
	.word	0x080691BC
	.word	0x080691C0
	.word	0x080691C4
	.word	0x080691C8
	.word	0x080691CC
	.word	0x080691D0
	.word	0xE09E220D
	.word	0xE09C220E
	.word	0xE09A220F
	.word	0xE0982210
	.word	0xE0962211
	.word	0xE0942214
	.word	0x29054651
	.word	0xE090D900
	.word	0x49020088
	.word	0x68001840
	.word	0x00004687
	.word	0x080691EC
	.word	0x08069204
	.word	0x0806920A
	.word	0x08069214
	.word	0x0806921A
	.word	0x08069224
	.word	0x0806922A
	.word	0x005222E7
	.word	0x4A01E079
	.word	0x0000E077
	.word	0x000001CF
	.word	0x005222E8
	.word	0x4A01E071
	.word	0x0000E06F
	.word	0x000001D1
	.word	0x005222E9
	.word	0x4A01E069
	.word	0x0000E067
	.word	0x000001D5
	.word	0x2B054653
	.word	0x0098D861
	.word	0x18404901
	.word	0x46876800
	.word	0x08069248
	.word	0x08069260
	.word	0x08069264
	.word	0x08069268
	.word	0x0806926C
	.word	0x08069270
	.word	0x08069274
	.word	0xE04C22EA
	.word	0xE04A22EB
	.word	0xE04822EC
	.word	0xE04622ED
	.word	0xE04422EE
	.word	0xE04222F1
	.word	0x2C054654
	.word	0x00A0D83F
	.word	0x18404901
	.word	0x46876800
	.word	0x0806928C
	.word	0x080692A4
	.word	0x080692A8
	.word	0x080692AC
	.word	0x080692B0
	.word	0x080692B4
	.word	0x080692B8
	.word	0xE02A22DF
	.word	0xE02822E0
	.word	0xE02622E1
	.word	0xE02422E2
	.word	0xE02222E3
	.word	0xE02022E6
	.word	0x2D054655
	.word	0x00A8D81D
	.word	0x18404901
	.word	0x46876800
	.word	0x080692D0
	.word	0x080692E8
	.word	0x080692EC
	.word	0x080692F0
	.word	0x080692F4
	.word	0x080692F8
	.word	0x080692FC
	.word	0xE0082294
	.word	0xE0062295
	.word	0xE0042296
	.word	0xE0022297
	.word	0xE0002298
	.byte	0x9B
	.byte	0x22
.L080692FE:
	movs	r0, #1
	rsbs	r0, r0, #0
	ldr	r7, [sp, #0xcc]
	adds	r7, #1
	str	r7, [sp, #0xe8]
	cmp	r2, r0
	bne	.L0806930E
	b	.L0806944C
.L0806930E:
	add	r0, sp, #0x18
	mov	r8, r0
	ldr	r1, [sp, #0xbc]
	ldr	r3, [pc, #0x5c]
	adds	r4, r1, r3
	ldr	r6, [r4]
	add	r5, sp, #0xac
	adds	r0, r5, #0
	ldr	r3, [r6, #0xc]
	adds	r1, r4, #0
	bl	func_080D30D0
	ldr	r0, [r5]
	ldrh	r2, [r0]
	mov	r0, r8
	ldr	r3, [r6, #0x10]
	adds	r1, r4, #0
	bl	func_080D30D0
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	add	r1, sp, #8
	ldr	r4, [sp, #0xc4]
	lsls	r0, r4, #3
	strh	r0, [r1]
	ldr	r0, [sp, #0x20]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x28]
	str	r0, [sp, #0x14]
	ldr	r5, [sp, #0xbc]
	ldr	r7, [pc, #0x2c]
	adds	r6, r5, r7
	add	r0, sp, #8
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806937C
	cmp	r1, #0
	beq	.L0806936A
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806936A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806944C
	.word	0x09C40000
	.word	0x05940000
	.byte	0x00
	.byte	0x00
.L0806937C:
	str	r1, [sp, #0xec]
	movs	r0, #1
	add	r1, sp, #0xb8
	str	r0, [r1]
	ldr	r3, [r6]
	ldr	r5, [sp, #0xec]
	subs	r0, r5, r3
	asrs	r4, r0, #4
	add	r0, sp, #0xb4
	str	r4, [r0]
	ldr	r2, [r1]
	adds	r1, r3, #0
	cmp	r4, r2
	bhs	.L0806939A
	add	r0, sp, #0xb8
.L0806939A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080693BA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080693B6
	mov	r0, r8
	bl	func_080D3378
.L080693B6:
	ldr	r1, [r6]
	b	.L080693BE
.L080693BA:
	movs	r0, #0
	mov	r8, r0
.L080693BE:
	adds	r5, r0, #0
	str	r5, [sp, #0xf0]
	adds	r3, r1, #0
	adds	r2, r5, #0
	ldr	r7, [sp, #0xcc]
	adds	r7, #1
	str	r7, [sp, #0xe8]
	b	.L080693E2
.L080693CE:
	cmp	r2, #0
	beq	.L080693DE
	adds	r0, r2, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080693DE:
	adds	r3, #0x10
	adds	r2, #0x10
.L080693E2:
	ldr	r0, [sp, #0xec]
	cmp	r3, r0
	bne	.L080693CE
	adds	r5, r2, #0
	ldr	r1, [sp, #0xb8]
	cmp	r1, #1
	bne	.L08069404
	cmp	r5, #0
	beq	.L08069400
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08069400:
	adds	r5, #0x10
	b	.L08069426
.L08069404:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08069424
.L0806940C:
	cmp	r2, #0
	beq	.L0806941C
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806941C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806940C
.L08069424:
	adds	r5, r2, #0
.L08069426:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08069436
.L08069430:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08069430
.L08069436:
	cmp	r1, #0
	beq	.L08069440
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08069440:
	ldr	r0, [sp, #0xf0]
	add	r0, r8
	ldr	r7, [sp, #0xf0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806944C:
	ldr	r0, [pc, #0x68]
	ldr	r1, [sp, #0xd4]
	cmp	r1, r0
	bne	.L080694E0
	movs	r7, #0
	ldr	r2, [sp, #0xc4]
	lsls	r5, r2, #6
	movs	r0, #0x9b
	adds	r0, #8
	movs	r3, #2
	lsls	r4, r3, #0x10
	lsls	r0, r0, #0x10
	mov	r8, r0
	movs	r6, #0xa
.L08069468:
	ldr	r1, [sp, #0xc0]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, r0, r6
	lsrs	r1, r4, #0x10
	str	r1, [sp]
	movs	r2, #0x20
	mov	sb, r2
	str	r2, [sp, #4]
	mov	r3, r8
	lsrs	r1, r3, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r6, #2
	adds	r7, #1
	cmp	r7, #0xe
	bls	.L08069468
	mov	r4, sl
	cmp	r4, #3
	bgt	.L080694BC
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	lsrs	r2, r0, #0x18
	cmp	r2, #0
	bne	.L080694BC
	ldr	r7, [sp, #0xc0]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x2a
	movs	r1, #0x44
	str	r2, [sp]
	mov	r2, sb
	str	r2, [sp, #4]
	movs	r2, #8
	b	.L080698EE
	.word	0xFFFF0000
	.byte	0x00
	.byte	0x00
.L080694BC:
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080694CA
	b	.L080699F6
.L080694CA:
	ldr	r3, [sp, #0xc0]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x2a
	movs	r1, #0x38
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #6
	b	.L080698EE
.L080694E0:
	ldr	r0, [pc, #0xe8]
	ldr	r4, [sp, #0xd4]
	cmp	r4, r0
	bhi	.L080694EA
	b	.L08069650
.L080694EA:
	ldr	r5, [pc, #0xe4]
	adds	r1, r4, r5
	lsls	r0, r1, #4
	subs	r0, r0, r1
	lsls	r0, r0, #3
	ldr	r1, [pc, #0xdc]
	bl	func_080D0692
	adds	r6, r0, #0
	movs	r7, #0
	lsrs	r1, r6, #3
	cmp	r7, r1
	bhs	.L0806953C
	movs	r0, #0x9b
	adds	r0, #8
	lsls	r0, r0, #0x10
	mov	sb, r0
	movs	r0, #2
	mov	r8, r0
	movs	r4, #0xa
	adds	r5, r1, #0
.L08069514:
	ldr	r1, [sp, #0xc0]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0xc4]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r4
	mov	r3, r8
	str	r3, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	mov	r2, sb
	lsrs	r1, r2, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r4, #2
	adds	r7, #1
	cmp	r7, r5
	blo	.L08069514
.L0806953C:
	cmp	r7, #0xe
	bhi	.L0806959E
	ldr	r3, [sp, #0xc0]
	ldr	r0, [r3, #0x18]
	ldr	r4, [sp, #0xc4]
	lsls	r5, r4, #6
	adds	r0, r0, r5
	adds	r1, r7, #5
	lsls	r1, r1, #1
	adds	r0, r0, r1
	movs	r1, #7
	ands	r1, r6
	adds	r1, #0x9b
	movs	r2, #2
	lsls	r4, r2, #0x10
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r7, #1
	cmp	r7, #0xe
	bhi	.L0806959E
	lsls	r0, r7, #1
	adds	r6, r0, #0
	adds	r6, #0xa
	movs	r3, #0x9b
	lsls	r3, r3, #0x10
	mov	r8, r3
.L0806957A:
	ldr	r1, [sp, #0xc0]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, r0, r6
	lsrs	r1, r4, #0x10
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	mov	r2, r8
	lsrs	r1, r2, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r6, #2
	adds	r7, #1
	cmp	r7, #0xe
	bls	.L0806957A
.L0806959E:
	mov	r3, sl
	cmp	r3, #2
	bgt	.L080695D8
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	lsrs	r2, r0, #0x18
	cmp	r2, #0
	bne	.L080695D8
	ldr	r4, [sp, #0xc0]
	ldr	r0, [r4, #0x18]
	ldr	r5, [sp, #0xc4]
	lsls	r1, r5, #6
	adds	r0, r0, r1
	adds	r0, #0x2a
	movs	r1, #0x44
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #8
	b	.L080698EE
	.word	0x8C9F0000
	.word	0x73600000
	.word	0x735FFFFF
	.byte	0x00
	.byte	0x00
.L080695D8:
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080695FE
	ldr	r7, [sp, #0xc0]
	ldr	r0, [r7, #0x18]
	ldr	r2, [sp, #0xc4]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, #0x2a
	movs	r1, #0x38
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #6
	b	.L080698EE
.L080695FE:
	mov	r3, sl
	cmp	r3, #3
	beq	.L08069606
	b	.L080699F6
.L08069606:
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	lsrs	r7, r0, #0x18
	cmp	r7, #0
	beq	.L08069616
	b	.L080699F6
.L08069616:
	ldr	r5, [sp, #0xc0]
	ldr	r4, [r5, #0x18]
	ldr	r0, [sp, #0xc4]
	lsls	r6, r0, #6
	adds	r4, r4, r6
	adds	r4, #0x32
	ldr	r2, [sp, #0xd4]
	ldr	r3, [pc, #0x20]
	adds	r1, r2, r3
	movs	r0, #0x64
	muls	r0, r1, r0
	ldr	r1, [pc, #0x1c]
	bl	func_080D0692
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r5, #0x20
	str	r5, [sp]
	adds	r1, r4, #0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r4, [sp, #0xc0]
	ldr	r0, [r4, #0x18]
	b	.L080698E2
	.word	0xFFFF7360
	.word	0x0000735F
.L08069650:
	ldr	r0, [pc, #0xdc]
	ldr	r5, [sp, #0xd4]
	cmp	r5, r0
	bhi	.L0806965A
	b	.L08069790
.L0806965A:
	ldr	r7, [pc, #0xd8]
	adds	r0, r5, r7
	movs	r1, #0x96
	bl	func_080D0692
	adds	r6, r0, #0
	movs	r7, #0
	lsrs	r0, r6, #3
	cmp	r7, r0
	bhs	.L080696A2
	movs	r0, #0x92
	adds	r0, #8
	lsls	r0, r0, #0x10
	mov	r8, r0
	movs	r5, #2
	movs	r4, #0xa
.L0806967A:
	ldr	r1, [sp, #0xc0]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0xc4]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r4
	str	r5, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	mov	r3, r8
	lsrs	r1, r3, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r4, #2
	adds	r7, #1
	lsrs	r0, r6, #3
	cmp	r7, r0
	blo	.L0806967A
.L080696A2:
	cmp	r7, #0xe
	bhi	.L08069704
	ldr	r4, [sp, #0xc0]
	ldr	r0, [r4, #0x18]
	ldr	r1, [sp, #0xc4]
	lsls	r5, r1, #6
	adds	r0, r0, r5
	adds	r1, r7, #5
	lsls	r1, r1, #1
	adds	r0, r0, r1
	movs	r1, #7
	ands	r1, r6
	adds	r1, #0x92
	movs	r2, #2
	lsls	r4, r2, #0x10
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r7, #1
	cmp	r7, #0xe
	bhi	.L08069704
	lsls	r0, r7, #1
	adds	r6, r0, #0
	adds	r6, #0xa
	movs	r3, #0x92
	lsls	r3, r3, #0x10
	mov	r8, r3
.L080696E0:
	ldr	r1, [sp, #0xc0]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, r0, r6
	lsrs	r1, r4, #0x10
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	mov	r2, r8
	lsrs	r1, r2, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r6, #2
	adds	r7, #1
	cmp	r7, #0xe
	bls	.L080696E0
.L08069704:
	mov	r3, sl
	cmp	r3, #1
	bgt	.L08069738
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	lsrs	r2, r0, #0x18
	cmp	r2, #0
	bne	.L08069738
	ldr	r4, [sp, #0xc0]
	ldr	r0, [r4, #0x18]
	ldr	r5, [sp, #0xc4]
	lsls	r1, r5, #6
	adds	r0, r0, r1
	adds	r0, #0x2a
	movs	r1, #0x44
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #8
	b	.L080698EE
	.word	0x0000464F
	.word	0xFFFFB9B0
.L08069738:
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0806975E
	ldr	r7, [sp, #0xc0]
	ldr	r0, [r7, #0x18]
	ldr	r2, [sp, #0xc4]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, #0x2a
	movs	r1, #0x38
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #6
	b	.L080698EE
.L0806975E:
	mov	r3, sl
	cmp	r3, #2
	beq	.L08069766
	b	.L080699F6
.L08069766:
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	lsrs	r7, r0, #0x18
	cmp	r7, #0
	beq	.L08069776
	b	.L080699F6
.L08069776:
	ldr	r5, [sp, #0xc0]
	ldr	r4, [r5, #0x18]
	ldr	r0, [sp, #0xc4]
	lsls	r6, r0, #6
	adds	r4, r4, r6
	adds	r4, #0x32
	ldr	r1, [sp, #0xd4]
	ldr	r2, [pc, #4]
	adds	r0, r1, r2
	movs	r1, #0xb4
	b	.L080698CA
	.word	0xFFFFB9B0
.L08069790:
	ldr	r0, [pc, #0xdc]
	ldr	r4, [sp, #0xd4]
	cmp	r4, r0
	bhi	.L0806979A
	b	.L080698FC
.L0806979A:
	ldr	r5, [pc, #0xd8]
	adds	r0, r4, r5
	movs	r1, #0x64
	bl	func_080D0692
	adds	r6, r0, #0
	movs	r7, #0
	lsrs	r0, r6, #3
	cmp	r7, r0
	bhs	.L080697E2
	movs	r0, #0x89
	adds	r0, #8
	lsls	r0, r0, #0x10
	mov	r8, r0
	movs	r5, #2
	movs	r4, #0xa
.L080697BA:
	ldr	r1, [sp, #0xc0]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0xc4]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r4
	str	r5, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	mov	r3, r8
	lsrs	r1, r3, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r4, #2
	adds	r7, #1
	lsrs	r0, r6, #3
	cmp	r7, r0
	blo	.L080697BA
.L080697E2:
	cmp	r7, #0xe
	bhi	.L08069844
	ldr	r4, [sp, #0xc0]
	ldr	r0, [r4, #0x18]
	ldr	r1, [sp, #0xc4]
	lsls	r5, r1, #6
	adds	r0, r0, r5
	adds	r1, r7, #5
	lsls	r1, r1, #1
	adds	r0, r0, r1
	movs	r1, #7
	ands	r1, r6
	adds	r1, #0x89
	movs	r2, #2
	lsls	r4, r2, #0x10
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r7, #1
	cmp	r7, #0xe
	bhi	.L08069844
	lsls	r0, r7, #1
	adds	r6, r0, #0
	adds	r6, #0xa
	movs	r3, #0x89
	lsls	r3, r3, #0x10
	mov	r8, r3
.L08069820:
	ldr	r1, [sp, #0xc0]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, r0, r6
	lsrs	r1, r4, #0x10
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	mov	r2, r8
	lsrs	r1, r2, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r6, #2
	adds	r7, #1
	cmp	r7, #0xe
	bls	.L08069820
.L08069844:
	mov	r3, sl
	cmp	r3, #0
	bgt	.L08069878
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	lsrs	r2, r0, #0x18
	cmp	r2, #0
	bne	.L08069878
	ldr	r4, [sp, #0xc0]
	ldr	r0, [r4, #0x18]
	ldr	r5, [sp, #0xc4]
	lsls	r1, r5, #6
	adds	r0, r0, r1
	adds	r0, #0x2a
	movs	r1, #0x44
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #8
	b	.L080698EE
	.word	0x0000176F
	.word	0xFFFFE890
.L08069878:
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0806989E
	ldr	r7, [sp, #0xc0]
	ldr	r0, [r7, #0x18]
	ldr	r2, [sp, #0xc4]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, #0x2a
	movs	r1, #0x38
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #6
	b	.L080698EE
.L0806989E:
	mov	r3, sl
	cmp	r3, #1
	beq	.L080698A6
	b	.L080699F6
.L080698A6:
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	lsrs	r7, r0, #0x18
	cmp	r7, #0
	beq	.L080698B6
	b	.L080699F6
.L080698B6:
	ldr	r5, [sp, #0xc0]
	ldr	r4, [r5, #0x18]
	ldr	r0, [sp, #0xc4]
	lsls	r6, r0, #6
	adds	r4, r4, r6
	adds	r4, #0x32
	ldr	r1, [sp, #0xd4]
	ldr	r2, [pc, #0x30]
	adds	r0, r1, r2
	movs	r1, #0x78
.L080698CA:
	bl	func_080D0692
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r5, #0x20
	str	r5, [sp]
	adds	r1, r4, #0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r3, [sp, #0xc0]
	ldr	r0, [r3, #0x18]
.L080698E2:
	adds	r0, r0, r6
	adds	r0, #0x34
	movs	r1, #0x54
	str	r7, [sp]
	str	r5, [sp, #4]
	movs	r2, #2
.L080698EE:
	movs	r3, #2
	bl	func_0804E81C
	b	.L080699F6
	.word	0xE8900000
	.byte	0xFF
	.byte	0xFF
.L080698FC:
	ldr	r0, [sp, #0xd4]
	movs	r1, #0x32
	bl	func_080D0692
	adds	r6, r0, #0
	movs	r7, #0
	lsrs	r0, r6, #3
	cmp	r7, r0
	bhs	.L08069942
	movs	r0, #0x80
	adds	r0, #8
	lsls	r0, r0, #0x10
	mov	r8, r0
	movs	r5, #2
	movs	r4, #0xa
.L0806991A:
	ldr	r1, [sp, #0xc0]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0xc4]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, r0, r4
	str	r5, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	mov	r3, r8
	lsrs	r1, r3, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r4, #2
	adds	r7, #1
	lsrs	r0, r6, #3
	cmp	r7, r0
	blo	.L0806991A
.L08069942:
	cmp	r7, #0xe
	bhi	.L080699A8
	ldr	r4, [sp, #0xc0]
	ldr	r0, [r4, #0x18]
	ldr	r1, [sp, #0xc4]
	lsls	r5, r1, #6
	adds	r0, r0, r5
	adds	r1, r7, #5
	lsls	r1, r1, #1
	adds	r0, r0, r1
	movs	r1, #7
	ands	r6, r1
	movs	r2, #0x80
	orrs	r6, r2
	movs	r3, #2
	lsls	r4, r3, #0x10
	str	r3, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	adds	r1, r6, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r7, #1
	cmp	r7, #0xe
	bhi	.L080699A8
	lsls	r0, r7, #1
	adds	r6, r0, #0
	adds	r6, #0xa
	movs	r0, #0x80
	lsls	r0, r0, #0x10
	mov	r8, r0
.L08069984:
	ldr	r1, [sp, #0xc0]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, r0, r6
	lsrs	r1, r4, #0x10
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	mov	r2, r8
	lsrs	r1, r2, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r6, #2
	adds	r7, #1
	cmp	r7, #0xe
	bls	.L08069984
.L080699A8:
	mov	r3, sl
	cmp	r3, #0
	bne	.L080699F6
	ldr	r0, [sp, #0xd0]
	bl	func_0800EF54
	lsls	r0, r0, #0x18
	lsrs	r7, r0, #0x18
	cmp	r7, #0
	bne	.L080699F6
	ldr	r5, [sp, #0xc0]
	ldr	r4, [r5, #0x18]
	ldr	r0, [sp, #0xc4]
	lsls	r6, r0, #6
	adds	r4, r4, r6
	adds	r4, #0x32
	ldr	r0, [sp, #0xd4]
	movs	r1, #0x3c
	bl	func_080D0692
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r5, #0x20
	str	r5, [sp]
	adds	r1, r4, #0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r1, [sp, #0xc0]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r6
	adds	r0, #0x34
	movs	r1, #0x54
	str	r7, [sp]
	str	r5, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
.L080699F6:
	ldr	r0, [pc, #0x8c]
	ldr	r2, [sp, #0xd4]
	cmp	r2, r0
	bls	.L08069A74
	ldr	r1, [sp, #0xc4]
	adds	r1, #1
	ldr	r3, [sp, #0xc0]
	ldr	r0, [r3, #0x18]
	lsls	r5, r1, #6
	adds	r0, r0, r5
	adds	r0, #0xa
	movs	r1, #0x58
	movs	r4, #1
	str	r4, [sp]
	movs	r6, #0x20
	str	r6, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	ldr	r0, [pc, #0x68]
	ldr	r7, [sp, #0xd4]
	cmp	r7, r0
	bls	.L08069A74
	ldr	r1, [sp, #0xc0]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, #0xc
	movs	r1, #0x59
	str	r4, [sp]
	str	r6, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	ldr	r0, [pc, #0x4c]
	cmp	r7, r0
	bls	.L08069A74
	ldr	r2, [sp, #0xc0]
	ldr	r0, [r2, #0x18]
	adds	r0, r0, r5
	adds	r0, #0xe
	movs	r1, #0x5a
	str	r4, [sp]
	str	r6, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	ldr	r0, [pc, #0x34]
	cmp	r7, r0
	bne	.L08069A74
	ldr	r3, [sp, #0xc0]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x10
	movs	r1, #0x5b
	str	r4, [sp]
	str	r6, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
.L08069A74:
	ldr	r4, [sp, #0xe8]
	ldr	r5, [sp, #0xc8]
	cmp	r4, r5
	bge	.L08069A94
	ldr	r7, [sp, #0xc4]
	adds	r7, #3
	str	r7, [sp, #0xc4]
	b	.L08069A9A
	.word	0x0000176F
	.word	0x0000464F
	.word	0x00008C9F
	.word	0x0000FFFF
.L08069A94:
	ldr	r0, [sp, #0xc4]
	adds	r0, #2
	str	r0, [sp, #0xc4]
.L08069A9A:
	ldr	r1, [sp, #0xe8]
	str	r1, [sp, #0xcc]
	ldr	r2, [sp, #0xc8]
	cmp	r1, r2
	bge	.L08069AA8
	bl	.L080690CA
.L08069AA8:
	ldr	r3, [sp, #0xc4]
	lsls	r1, r3, #0x13
	asrs	r1, r1, #0x10
	ldr	r0, [sp, #0xc0]
	bl	func_08075A80
	ldr	r0, [sp, #0xbc]
	add	sp, #0xf4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080681D4, .-func_080681D4

@ ------------------------------------------------------------
@ func_08069AC8  @ ROM 0x069AC8  (322 bytes, 35 ins)  [Stan: func_08069C34 @ 08069C34]
@   refs: 0x08069AE8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08069AC8
	.type func_08069AC8, %function
func_08069AC8:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r4, r0, #0
	movs	r0, #0
	str	r0, [sp]
	cmp	r1, #6
	bls	.L08069AD8
	b	.L08069BDC
.L08069AD8:
	lsls	r0, r1, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08069AE8
	.word	0x08069B04
	.word	0x08069B20
	.word	0x08069B3C
	.word	0x08069B58
	.word	0x08069B74
	.word	0x08069B90
	.word	0x08069BA8
	.word	0xF7964805
	.word	0x2290FD65
	.word	0x18A10052
	.word	0x1C21680A
	.word	0xF8A0F7F6
	.word	0x0000E050
	.word	0x00001B6C
	.word	0xF7964805
	.word	0x2290FD57
	.word	0x18A10052
	.word	0x1C21680A
	.word	0xFA8EF7FA
	.word	0x0000E042
	.word	0x00003D9C
	.word	0xF7964805
	.word	0x2290FD49
	.word	0x18A10052
	.word	0x1C21680A
	.word	0xFADEF7FA
	.word	0x0000E034
	.word	0x00003D9C
	.word	0xF7964805
	.word	0x2290FD3B
	.word	0x18A10052
	.word	0x1C21680A
	.word	0xFB5AF7FA
	.word	0x0000E026
	.word	0x00003D9C
	.word	0xF7964805
	.word	0x2290FD2D
	.word	0x18A10052
	.word	0x1C21680A
	.word	0xFBCCF7FA
	.word	0x0000E018
	.word	0x000022B8
	.word	0x014020AC
	.word	0xFD1EF796
	.word	0x00522290
	.word	0x680A18A1
	.word	0xF7FC1C21
	.word	0xE009FAEB
	.word	0xF7964818
	.word	0x2290FD13
	.word	0x18A10052
	.word	0x1C21680A
	.word	0xFB0CF7FE
	.word	0x1C05466E
	.word	0x428D9900
	.word	0x2900D009
	.word	0x4A11D007
	.word	0x68001888
	.word	0x1C086882
	.word	0xF0692103
	.word	0x6035FA79
.L08069BDC:
	ldr	r0, [sp]
	movs	r1, #0
	str	r1, [sp]
	str	r0, [sp, #4]
	add	r1, sp, #4
	adds	r0, r4, #0
	bl	func_080767F4
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L08069C02
	ldr	r2, [pc, #0x1c]
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08069C02:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000009F4
	.word	0x000005B4
	.size func_08069AC8, .-func_08069AC8

@ ------------------------------------------------------------
@ func_08069C14  @ ROM 0x069C14  (144 bytes, 68 ins)  [Stan: func_08069D84 @ 08069D84]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08069C14
	.type func_08069C14, %function
func_08069C14:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r6, r0, #0
	adds	r7, r1, #0
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r0, r0, r6
	mov	r8, r0
	movs	r1, #0xb0
	lsls	r1, r1, #1
	adds	r5, r6, r1
	ldr	r4, [r5]
	lsls	r4, r4, #3
	adds	r4, #4
	add	r4, r8
	adds	r0, r6, #0
	bl	func_0807684C
	strh	r0, [r4, #4]
	adds	r0, r6, #0
	bl	func_080767C4
	cmp	r7, #0
	beq	.L08069C4C
	cmp	r7, #1
	beq	.L08069C5E
	b	.L08069C6C
.L08069C4C:
	ldr	r0, [r5]
	adds	r0, #1
	str	r0, [r5]
	mov	r2, r8
	ldr	r1, [r2]
	cmp	r0, r1
	bne	.L08069C6C
	str	r7, [r5]
	b	.L08069C6C
.L08069C5E:
	ldr	r0, [r5]
	cmp	r0, #0
	bne	.L08069C68
	mov	r1, r8
	ldr	r0, [r1]
.L08069C68:
	subs	r0, #1
	str	r0, [r5]
.L08069C6C:
	movs	r2, #0x92
	lsls	r2, r2, #1
	adds	r4, r6, r2
	movs	r0, #0xb0
	lsls	r0, r0, #1
	adds	r5, r6, r0
	ldr	r0, [r5]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r4, r0
	ldr	r1, [r0]
	adds	r0, r6, #0
	bl	func_08069AC8
	ldr	r0, [r5]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r4, r4, r0
	movs	r2, #4
	ldrsh	r1, [r4, r2]
	adds	r0, r6, #0
	bl	func_08076840
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08069C14, .-func_08069C14

@ ------------------------------------------------------------
@ func_08069CA4  @ ROM 0x069CA4  (62 bytes, 29 ins)  [Stan: func_08069E14 @ 08069E14]
@   refs: 0x080E6EC8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08069CA4
	.type func_08069CA4, %function
func_08069CA4:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	adds	r5, r0, #0
	mov	r8, r1
	adds	r6, r2, #0
	lsls	r4, r3, #0x18
	lsrs	r4, r4, #0x18
	ldr	r0, [pc, #0x2c]
	str	r0, [r5]
	movs	r0, #0xb2
	lsls	r0, r0, #1
	bl	func_080005D4
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_0805FABC
	str	r0, [r5, #4]
	mov	r0, r8
	ldr	r1, [r0]
	movs	r0, #0
	mov	r2, r8
	str	r0, [r2]
	str	r1, [r5, #8]
	adds	r0, r5, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6EC8
	.size func_08069CA4, .-func_08069CA4

@ ------------------------------------------------------------
@ func_08069CE8  @ ROM 0x069CE8  (60 bytes, 27 ins)  [Stan: func_08069E58 @ 08069E58]
@   refs: 0x080E6EC8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08069CE8
	.type func_08069CE8, %function
func_08069CE8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08069D04
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08069D04:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08069D16
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08069D16:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6EC8
	.size func_08069CE8, .-func_08069CE8

@ ------------------------------------------------------------
@ func_08069D28  @ ROM 0x069D28  (28 bytes, 13 ins)  [Stan: func_08069E98 @ 08069E98]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08069D28
	.type func_08069D28, %function
func_08069D28:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_08076600
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x2190B500
	.word	0x18400049
	.word	0x21BE6800
	.word	0x184000C9
	.word	0xF93EF7A3
	.word	0x42481C01
	.word	0x0FC04308
	.word	0x4708BC02
	.word	0x2190B500
	.word	0x18400049
	.word	0x21BE6800
	.word	0x184000C9
	.word	0xF916F7A3
	.word	0x42481C01
	.word	0x0FC04308
	.word	0x4708BC02
	.word	0x2190B500
	.word	0x18400049
	.word	0x21826800
	.word	0x184000C9
	.word	0xFC3CF7A2
	.word	0x42481C01
	.word	0x0FC04308
	.word	0x4708BC02
	.size func_08069D28, .-func_08069D28

@ ------------------------------------------------------------
@ func_08069DA4  @ ROM 0x069DA4  (724 bytes, 308 ins)  [Stan: func_08069F14 @ 08069F14]
@   refs: 0x080E6ED8, 0x082AD1F0, 0x084AE370
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08069DA4
	.type func_08069DA4, %function
func_08069DA4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	mov	sb, r1
	adds	r5, r2, #0
	mov	sl, r3
	bl	func_0800844C
	ldr	r0, [pc, #0x1f4]
	str	r0, [r7, #4]
	mov	r1, sb
	ldr	r0, [r1]
	movs	r4, #0
	str	r4, [r1]
	str	r0, [r7, #8]
	str	r5, [r7, #0xc]
	mov	r2, sl
	str	r2, [r7, #0x10]
	str	r4, [r7, #0x14]
	movs	r0, #1
	rsbs	r0, r0, #0
	str	r0, [r7, #0x18]
	str	r4, [r7, #0x1c]
	movs	r5, #0
	strh	r4, [r7, #0x20]
	adds	r6, r7, #0
	adds	r6, #0x24
	ldr	r1, [pc, #0x1d4]
	adds	r0, r6, #0
	bl	func_0805E410
	movs	r1, #0x54
	adds	r1, r1, r7
	mov	r8, r1
	ldr	r1, [pc, #0x1c8]
	mov	r0, r8
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0x84
	strh	r4, [r0]
	strh	r4, [r0, #2]
	adds	r0, #4
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x9c
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	adds	r0, #0x1c
	strb	r5, [r0]
	adds	r0, #4
	strh	r4, [r0]
	strh	r4, [r0, #2]
	adds	r0, #4
	adds	r1, r6, #0
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0xd4
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	adds	r0, #0x1c
	strb	r5, [r0]
	adds	r6, #0xd0
	movs	r0, #0xc
	strh	r0, [r6]
	adds	r1, r7, #0
	adds	r1, #0xf8
	movs	r0, #0x18
	str	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0xfc
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r2, #0x88
	lsls	r2, r2, #1
	adds	r0, r7, r2
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r0, #0x96
	lsls	r0, r0, #1
	adds	r1, r7, r0
	movs	r0, #1
	strb	r0, [r1]
	str	r4, [r6, #0x3c]
	add	r0, sp, #0xc
	bl	func_08008364
	add	r5, sp, #0x10
	adds	r0, r5, #0
	bl	func_08007714
	movs	r1, #0x9a
	lsls	r1, r1, #1
	adds	r0, r7, r1
	str	r4, [sp]
	add	r2, sp, #0xc
	str	r2, [sp, #4]
	str	r5, [sp, #8]
	movs	r1, #0
	movs	r2, #0x1d
	movs	r3, #0
	bl	func_08050A4C
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	movs	r1, #0x9c
	lsls	r1, r1, #1
	adds	r0, r7, r1
	str	r4, [r0]
	movs	r0, #0xf
	movs	r1, #1
	rsbs	r1, r1, #0
.L08069EE2:
	subs	r0, #1
	cmp	r0, r1
	bne	.L08069EE2
	ldr	r2, [pc, #0xd4]
	adds	r0, r7, r2
	movs	r1, #0
	str	r1, [r0]
	ldr	r2, [pc, #0xd0]
	adds	r0, r7, r2
	str	r1, [r0]
	adds	r2, #0xc4
	adds	r0, r7, r2
	str	r1, [r0]
	adds	r2, #0x44
	adds	r0, r7, r2
	str	r1, [r0]
	ldr	r0, [pc, #0xc4]
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r1, [pc, #0xb4]
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r2, #0xed
	lsls	r2, r2, #6
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x90]
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x80]
	adds	r4, r7, r1
	movs	r5, #9
	movs	r2, #0
	mov	r8, r2
	movs	r6, #1
	rsbs	r6, r6, #0
.L08069F5E:
	adds	r0, r4, #0
	bl	func_0800787C
	mov	r0, r8
	str	r0, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	cmp	r5, r6
	bne	.L08069F5E
	ldr	r1, [pc, #0x64]
	adds	r4, r7, r1
	movs	r5, #9
	movs	r2, #0
	mov	r8, r2
	movs	r6, #1
	rsbs	r6, r6, #0
.L08069F7E:
	adds	r0, r4, #0
	bl	func_08007130
	mov	r0, r8
	str	r0, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	cmp	r5, r6
	bne	.L08069F7E
	ldr	r1, [pc, #0x48]
	adds	r0, r7, r1
	movs	r1, #1
	bl	func_08008B5C
	ldr	r2, [pc, #0x44]
	adds	r1, r7, r2
	movs	r0, #0
	str	r0, [r1]
	mov	r0, sl
	cmp	r0, #1
	beq	.L08069FEA
	cmp	r0, #1
	bgt	.L08069FE4
	cmp	r0, #0
	beq	.L0806A000
	b	.L08069FEA
	.word	0x6ED80000
	.word	0xD1F0080E
	.word	0xE370082A
	.word	0x3920084A
	.word	0x3A240000
	.word	0x3B300000
	.word	0x3B380000
	.word	0x3B480000
	.word	0x3B500000
	.word	0x3BA00000
	.word	0x3BF00000
	.word	0x3BF40000
	.byte	0x00
	.byte	0x00
.L08069FE4:
	mov	r1, sl
	cmp	r1, #2
	beq	.L08069FF2
.L08069FEA:
	movs	r2, #0x9a
	lsls	r2, r2, #1
	adds	r0, r7, r2
	b	.L08069FF8
.L08069FF2:
	movs	r1, #0x9a
	lsls	r1, r1, #1
	adds	r0, r7, r1
.L08069FF8:
	movs	r1, #0xb4
	bl	func_08050BDC
	b	.L0806A00C
.L0806A000:
	movs	r2, #0x9a
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r1, #0
	bl	func_08050BDC
.L0806A00C:
	movs	r0, #0
	mov	r8, r0
	ldr	r1, [pc, #0x64]
	adds	r6, r7, r1
.L0806A014:
	mov	r2, r8
	lsls	r5, r2, #3
	adds	r4, r5, r7
	ldr	r0, [pc, #0x60]
	adds	r4, r4, r0
	ldr	r1, [r6]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r6]
	adds	r5, r5, r7
	ldr	r1, [pc, #0x4c]
	adds	r5, r5, r1
	ldr	r1, [r6, #0x50]
	adds	r0, r5, #0
	bl	func_080073E8
	adds	r0, r5, #0
	bl	func_08007374
	str	r0, [r6, #0x50]
	adds	r6, #8
	movs	r2, #1
	add	r8, r2
	mov	r0, r8
	cmp	r0, #9
	ble	.L0806A014
	mov	r2, sb
	ldr	r1, [r2]
	cmp	r1, #0
	beq	.L0806A066
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0806A066:
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00003B54
	.word	0x00003B50
	.word	0x00003BA0
	.size func_08069DA4, .-func_08069DA4

@ ------------------------------------------------------------
@ func_0806A084  @ ROM 0x06A084  (8714 bytes, 4016 ins)  [Stan: func_0806A1F4 @ 0806A1F4]
@   refs: 0x080E4FC0, 0x080F97CC, 0x080F97D0, 0x080FB236, 0x080FB24C, 0x080FB254, 0x080FB25C, 0x080FB264 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806A084
	.type func_0806A084, %function
func_0806A084:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x264]
	add	sp, r4
	str	r0, [sp, #0x24c]
	adds	r7, r1, #0
	adds	r0, r7, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0x10
	movs	r3, #0xea
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #8]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0x10
	ldr	r4, [pc, #0x240]
	adds	r1, r4, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0x10
	ldr	r5, [pc, #0x234]
	adds	r1, r5, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	movs	r0, #1
	rsbs	r0, r0, #0
	ldr	r1, [pc, #0x22c]
	movs	r2, #0xc0
	lsls	r2, r2, #5
	bl	func_08008EC0
	ldr	r1, [pc, #0x224]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0x10
	movs	r6, #0xb2
	lsls	r6, r6, #5
	adds	r1, r6, #0
	strh	r1, [r2]
	strh	r1, [r0]
	ldr	r0, [pc, #0x20c]
	ldr	r0, [r0]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	ldr	r2, [pc, #0x208]
	ldr	r2, [r2]
	bl	func_08008E6C
	ldr	r0, [pc, #0x204]
	ldr	r1, [pc, #0x208]
	movs	r2, #0x80
	lsls	r2, r2, #4
	bl	func_08008EC0
	movs	r0, #0
	mov	sl, r0
	movs	r1, #0x9c
	lsls	r1, r1, #1
	add	r1, sp, r1
	mov	sb, r1
	mov	r2, sp
	adds	r2, #0x18
	str	r2, [sp, #0x2f4]
	mov	r3, sp
	adds	r3, #0x98
	str	r3, [sp, #0x2fc]
	movs	r4, #0x9e
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x348]
	movs	r5, #0xa0
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x34c]
	mov	r6, sp
	adds	r6, #0xa0
	str	r6, [sp, #0x300]
	movs	r0, #0xa6
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x350]
	movs	r1, #0xac
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x354]
	movs	r2, #0xae
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x358]
	movs	r3, #0xb4
	lsls	r3, r3, #1
	add	r3, sp, r3
	str	r3, [sp, #0x35c]
	movs	r4, #0xba
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x360]
	movs	r5, #0xc0
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x364]
	movs	r6, #0xc6
	lsls	r6, r6, #1
	add	r6, sp, r6
	str	r6, [sp, #0x368]
	movs	r0, #0xcc
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x36c]
	movs	r1, #0xd2
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x370]
	mov	r2, sp
	adds	r2, #0xbc
	str	r2, [sp, #0x320]
	mov	r3, sp
	adds	r3, #0xcc
	str	r3, [sp, #0x324]
	mov	r4, sp
	adds	r4, #0xdc
	str	r4, [sp, #0x330]
	mov	r5, sp
	adds	r5, #0xec
	str	r5, [sp, #0x338]
	mov	r6, sp
	adds	r6, #0xa4
	str	r6, [sp, #0x308]
	movs	r0, #2
	mov	r8, r0
	ldr	r5, [pc, #0x168]
	mov	r6, sb
	ldr	r4, [pc, #0x168]
.L0806A1B2:
	ldrh	r1, [r4]
	mov	r2, r8
	strh	r2, [r6]
	mov	r3, sb
	strh	r2, [r3, #2]
	ldr	r0, [r6]
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	add	r1, sp, #0x18
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E3D4
	ldr	r0, [sp, #0x2f4]
	adds	r1, r5, #0
	movs	r2, #0x80
	bl	func_08008E6C
	adds	r5, #0x80
	adds	r4, #2
	movs	r3, #1
	add	sl, r3
	mov	r0, sl
	cmp	r0, #9
	ble	.L0806A1B2
	ldr	r0, [sp, #0x2fc]
	movs	r1, #0
	movs	r2, #6
	bl	func_080D323C
	movs	r1, #0
	str	r1, [sp, #0x250]
	movs	r0, #0x20
	ldr	r2, [sp, #0x2fc]
	strh	r0, [r2]
	movs	r5, #6
	movs	r6, #2
	add	r0, sp, #0x13c
	strh	r5, [r0]
	ldr	r3, [sp, #0x348]
	strh	r6, [r3, #2]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r4, r7, r1
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r1, [pc, #0x104]
	movs	r2, #1
	mov	sb, r2
	add	r0, sp, #0x140
	strh	r5, [r0]
	ldr	r3, [sp, #0x34c]
	strh	r6, [r3, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	ldr	r5, [sp, #0x250]
	str	r5, [sp, #4]
	str	r2, [sp, #8]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	adds	r0, r7, #0
	bl	func_08008918
	ldr	r6, [sp, #0x2fc]
	ldrh	r2, [r6]
	movs	r3, #0xc0
	lsls	r3, r3, #1
	str	r0, [sp, #0x3bc]
	lsls	r2, r2, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0xa0
	adds	r1, r4, #0
	bl	func_08008F14
	ldr	r0, [sp, #0x300]
	mov	sl, r0
	ldr	r2, [sp, #0x3bc]
	ldr	r1, [r2, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L0806A330
	cmp	r1, #0
	beq	.L0806A27A
	adds	r0, r1, #0
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A27A:
	ldr	r6, [sp, #0x3bc]
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r0, #0xb1
	lsls	r0, r0, #2
	adds	r0, r7, r0
	str	r0, [sp, #0x39c]
	movs	r1, #0x89
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x3a0]
	ldr	r2, [pc, #0x90]
	adds	r2, r7, r2
	str	r2, [sp, #0x3a4]
	movs	r3, #0xca
	lsls	r3, r3, #3
	adds	r3, r7, r3
	str	r3, [sp, #0x3ac]
	ldr	r4, [pc, #0x84]
	adds	r4, r7, r4
	str	r4, [sp, #0x3b4]
	movs	r5, #0xeb
	lsls	r5, r5, #3
	adds	r5, r7, r5
	str	r5, [sp, #0x3b8]
	ldr	r6, [pc, #0x7c]
	adds	r6, r7, r6
	str	r6, [sp, #0x2cc]
	movs	r0, #0x86
	lsls	r0, r0, #4
	adds	r0, r7, r0
	str	r0, [sp, #0x2d0]
	adds	r1, r7, #0
	adds	r1, #0x1c
	str	r1, [sp, #0x2f8]
	adds	r2, r7, #0
	adds	r2, #0x84
	str	r2, [sp, #0x304]
	adds	r3, r7, #0
	adds	r3, #0x86
	str	r3, [sp, #0x30c]
	adds	r4, r7, #0
	adds	r4, #0xbc
	str	r4, [sp, #0x32c]
	adds	r5, r7, #0
	adds	r5, #0xbe
	str	r5, [sp, #0x334]
	adds	r6, r7, #0
	adds	r6, #0xfc
	str	r6, [sp, #0x340]
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r0, r7, r0
	str	r0, [sp, #0x344]
	adds	r1, #0x6c
	str	r1, [sp, #0x314]
	adds	r2, #8
	str	r2, [sp, #0x318]
	b	.L0806A480
	.word	0xFC3C0000
	.word	0x1E41FFFF
	.word	0x3F420000
	.word	0xE8000000
	.word	0x7FE00600
	.word	0x97CC0600
	.word	0x97D0080F
	.word	0x0003080F
	.word	0xF8000003
	.word	0x14000600
	.word	0xB2360600
	.word	0xB24C080F
	.word	0x05CC080F
	.word	0x06D40000
	.word	0x07DC0000
	.byte	0x00
	.byte	0x00
.L0806A330:
	mov	r8, r1
	add	r1, sp, #0x148
	mov	r3, sb
	str	r3, [r1]
	ldr	r4, [sp, #0x3bc]
	ldr	r0, [r4]
	mov	r5, r8
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x144
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x144
	cmp	r4, r0
	bhs	.L0806A352
	adds	r1, r2, #0
.L0806A352:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806A370
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806A374
	mov	r0, sb
	bl	func_080D3378
	b	.L0806A374
.L0806A370:
	movs	r0, #0
	mov	sb, r0
.L0806A374:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	ldr	r2, [r6]
	adds	r3, r5, #0
	movs	r0, #0xb1
	lsls	r0, r0, #2
	adds	r0, r7, r0
	str	r0, [sp, #0x39c]
	movs	r1, #0x89
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x3a0]
	ldr	r4, [pc, #0x94]
	adds	r4, r7, r4
	str	r4, [sp, #0x3a4]
	movs	r5, #0xca
	lsls	r5, r5, #3
	adds	r5, r7, r5
	str	r5, [sp, #0x3ac]
	ldr	r6, [pc, #0x88]
	adds	r6, r7, r6
	str	r6, [sp, #0x3b4]
	movs	r0, #0xeb
	lsls	r0, r0, #3
	adds	r0, r7, r0
	str	r0, [sp, #0x3b8]
	ldr	r1, [pc, #0x80]
	adds	r1, r7, r1
	str	r1, [sp, #0x2cc]
	movs	r4, #0x86
	lsls	r4, r4, #4
	adds	r4, r7, r4
	str	r4, [sp, #0x2d0]
	adds	r5, r7, #0
	adds	r5, #0x1c
	str	r5, [sp, #0x2f8]
	adds	r6, r7, #0
	adds	r6, #0x84
	str	r6, [sp, #0x304]
	adds	r0, r7, #0
	adds	r0, #0x86
	str	r0, [sp, #0x30c]
	adds	r1, r7, #0
	adds	r1, #0xbc
	str	r1, [sp, #0x32c]
	adds	r4, r7, #0
	adds	r4, #0xbe
	str	r4, [sp, #0x334]
	adds	r5, #0xe0
	str	r5, [sp, #0x340]
	movs	r6, #0x80
	lsls	r6, r6, #1
	adds	r6, r7, r6
	str	r6, [sp, #0x344]
	adds	r0, #2
	str	r0, [sp, #0x314]
	subs	r1, #0x30
	str	r1, [sp, #0x318]
	cmp	r2, r8
	beq	.L0806A406
.L0806A3EE:
	cmp	r3, #0
	beq	.L0806A3FE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A3FE:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806A3EE
.L0806A406:
	adds	r5, r3, #0
	add	r0, sp, #0x148
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806A430
	cmp	r5, #0
	beq	.L0806A420
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A420:
	adds	r5, #0x10
	b	.L0806A458
	.word	0x000005CC
	.word	0x000006D4
	.word	0x000007DC
.L0806A430:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806A456
.L0806A438:
	cmp	r2, #0
	beq	.L0806A448
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A448:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L0806A438
.L0806A456:
	adds	r5, r2, #0
.L0806A458:
	ldr	r6, [sp, #0x3bc]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806A46A
.L0806A464:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806A464
.L0806A46A:
	cmp	r0, #0
	beq	.L0806A472
	bl	func_080CFAE4
.L0806A472:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r1, [sp, #0x3c0]
	ldr	r2, [sp, #0x3bc]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L0806A480:
	movs	r3, #0xc
	str	r3, [sp, #0x250]
	movs	r0, #0x2c
	movs	r4, #0
	ldr	r5, [sp, #0x2fc]
	strh	r0, [r5, #2]
	ldr	r3, [pc, #0x68]
	movs	r5, #1
	movs	r1, #6
	movs	r2, #2
	add	r0, sp, #0x14c
	strh	r1, [r0]
	ldr	r6, [sp, #0x350]
	strh	r2, [r6, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	str	r4, [sp, #4]
	str	r5, [sp, #8]
	ldr	r1, [sp, #0x39c]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	adds	r0, r7, #0
	bl	func_08008918
	ldr	r1, [sp, #0x2fc]
	ldrh	r2, [r1, #2]
	movs	r3, #0xc0
	lsls	r3, r3, #1
	str	r0, [sp, #0x3bc]
	lsls	r2, r2, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0xa0
	ldr	r1, [sp, #0x39c]
	bl	func_08008F14
	ldr	r2, [sp, #0x300]
	mov	sl, r2
	ldr	r3, [sp, #0x3bc]
	ldr	r1, [r3, #4]
	ldr	r0, [r3, #0xc]
	cmp	r1, r0
	beq	.L0806A4FC
	cmp	r1, #0
	beq	.L0806A4EC
	adds	r0, r1, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A4EC:
	ldr	r1, [sp, #0x3bc]
	ldr	r0, [r1, #4]
	adds	r0, #0x10
	str	r0, [r1, #4]
	b	.L0806A5D2
	.word	0xB2540000
	.byte	0x0F
	.byte	0x08
.L0806A4FC:
	mov	r8, r1
	add	r1, sp, #0x154
	str	r5, [r1]
	ldr	r2, [sp, #0x3bc]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x150
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x150
	cmp	r4, r0
	bhs	.L0806A51C
	adds	r1, r2, #0
.L0806A51C:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806A53A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806A53E
	mov	r0, sb
	bl	func_080D3378
	b	.L0806A53E
.L0806A53A:
	movs	r0, #0
	mov	sb, r0
.L0806A53E:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r4, [sp, #0x3bc]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806A564
.L0806A54C:
	cmp	r3, #0
	beq	.L0806A55C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A55C:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806A54C
.L0806A564:
	adds	r5, r3, #0
	add	r0, sp, #0x154
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806A582
	cmp	r5, #0
	beq	.L0806A57E
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A57E:
	adds	r5, #0x10
	b	.L0806A5AA
.L0806A582:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806A5A8
.L0806A58A:
	cmp	r2, #0
	beq	.L0806A59A
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A59A:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L0806A58A
.L0806A5A8:
	adds	r5, r2, #0
.L0806A5AA:
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806A5BC
.L0806A5B6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806A5B6
.L0806A5BC:
	cmp	r0, #0
	beq	.L0806A5C4
	bl	func_080CFAE4
.L0806A5C4:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r4, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806A5D2:
	ldr	r0, [sp, #0x250]
	adds	r0, #0xc
	str	r0, [sp, #0x250]
	adds	r0, #0x20
	movs	r6, #0
	ldr	r1, [sp, #0x2fc]
	strh	r0, [r1, #4]
	movs	r4, #6
	movs	r5, #2
	add	r0, sp, #0x158
	strh	r4, [r0]
	ldr	r2, [sp, #0x354]
	strh	r5, [r2, #2]
	ldr	r0, [r0]
	ldr	r1, [sp, #0x3a0]
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r1, [pc, #0x6c]
	movs	r3, #1
	mov	sb, r3
	add	r0, sp, #0x15c
	strh	r4, [r0]
	ldr	r4, [sp, #0x358]
	strh	r5, [r4, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	ldr	r1, [sp, #0x3a0]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	adds	r0, r7, #0
	bl	func_08008918
	ldr	r5, [sp, #0x2fc]
	ldrh	r2, [r5, #4]
	movs	r3, #0xc0
	lsls	r3, r3, #1
	str	r0, [sp, #0x3bc]
	lsls	r2, r2, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0xa0
	ldr	r1, [sp, #0x3a0]
	bl	func_08008F14
	ldr	r6, [sp, #0x300]
	mov	sl, r6
	ldr	r0, [sp, #0x3bc]
	ldr	r1, [r0, #4]
	ldr	r0, [r0, #0xc]
	cmp	r1, r0
	beq	.L0806A668
	cmp	r1, #0
	beq	.L0806A654
	adds	r0, r1, #0
	adds	r1, r6, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A654:
	ldr	r5, [sp, #0x3bc]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r6, [sp, #0x250]
	adds	r6, #0xc
	str	r6, [sp, #0x31c]
	b	.L0806A746
	.word	0x080FB25C
.L0806A668:
	mov	r8, r1
	add	r1, sp, #0x164
	mov	r0, sb
	str	r0, [r1]
	ldr	r2, [sp, #0x3bc]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x160
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x160
	cmp	r4, r0
	bhs	.L0806A68A
	adds	r1, r2, #0
.L0806A68A:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806A6A8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806A6AC
	mov	r0, sb
	bl	func_080D3378
	b	.L0806A6AC
.L0806A6A8:
	movs	r0, #0
	mov	sb, r0
.L0806A6AC:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r4, [sp, #0x3bc]
	ldr	r2, [r4]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x250]
	adds	r5, #0xc
	str	r5, [sp, #0x31c]
	cmp	r2, r8
	beq	.L0806A6D8
.L0806A6C0:
	cmp	r3, #0
	beq	.L0806A6D0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A6D0:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806A6C0
.L0806A6D8:
	adds	r5, r3, #0
	add	r0, sp, #0x164
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806A6F6
	cmp	r5, #0
	beq	.L0806A6F2
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A6F2:
	adds	r5, #0x10
	b	.L0806A71E
.L0806A6F6:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806A71C
.L0806A6FE:
	cmp	r2, #0
	beq	.L0806A70E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A70E:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L0806A6FE
.L0806A71C:
	adds	r5, r2, #0
.L0806A71E:
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806A730
.L0806A72A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806A72A
.L0806A730:
	cmp	r0, #0
	beq	.L0806A738
	bl	func_080CFAE4
.L0806A738:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r4, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806A746:
	ldr	r0, [sp, #0x31c]
	str	r0, [sp, #0x250]
	adds	r1, r0, #0
	adds	r1, #0x20
	str	r1, [sp, #0x254]
	ldr	r2, [pc, #0x60]
	movs	r3, #0
	movs	r4, #1
	movs	r0, #2
	add	r1, sp, #0x168
	strh	r0, [r1]
	ldr	r5, [sp, #0x35c]
	strh	r0, [r5, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	str	r3, [sp, #4]
	str	r4, [sp, #8]
	ldr	r1, [sp, #0x3a4]
	movs	r2, #0
	bl	func_0804E780
	adds	r0, r7, #0
	bl	func_08008918
	str	r0, [sp, #0x3bc]
	ldr	r6, [sp, #0x254]
	lsls	r2, r6, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0xa0
	ldr	r1, [sp, #0x3a4]
	movs	r3, #0x80
	bl	func_08008F14
	ldr	r1, [sp, #0x300]
	mov	sl, r1
	ldr	r2, [sp, #0x3bc]
	ldr	r1, [r2, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L0806A7B8
	cmp	r1, #0
	beq	.L0806A7AA
	adds	r0, r1, #0
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A7AA:
	ldr	r6, [sp, #0x3bc]
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806A88E
	.word	0x080FB264
.L0806A7B8:
	mov	r8, r1
	add	r1, sp, #0x170
	str	r4, [r1]
	ldr	r2, [sp, #0x3bc]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x16c
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x16c
	cmp	r4, r0
	bhs	.L0806A7D8
	adds	r1, r2, #0
.L0806A7D8:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806A7F6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806A7FA
	mov	r0, sb
	bl	func_080D3378
	b	.L0806A7FA
.L0806A7F6:
	movs	r0, #0
	mov	sb, r0
.L0806A7FA:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r4, [sp, #0x3bc]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806A820
.L0806A808:
	cmp	r3, #0
	beq	.L0806A818
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A818:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806A808
.L0806A820:
	adds	r5, r3, #0
	add	r0, sp, #0x170
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806A83E
	cmp	r5, #0
	beq	.L0806A83A
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A83A:
	adds	r5, #0x10
	b	.L0806A866
.L0806A83E:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806A864
.L0806A846:
	cmp	r2, #0
	beq	.L0806A856
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A856:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L0806A846
.L0806A864:
	adds	r5, r2, #0
.L0806A866:
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806A878
.L0806A872:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806A872
.L0806A878:
	cmp	r0, #0
	beq	.L0806A880
	bl	func_080CFAE4
.L0806A880:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r4, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806A88E:
	ldr	r0, [sp, #0x250]
	adds	r0, #4
	str	r0, [sp, #0x250]
	adds	r4, r0, #0
	adds	r4, #0x20
	ldr	r2, [pc, #0x60]
	movs	r3, #0
	movs	r5, #1
	movs	r0, #2
	add	r1, sp, #0x174
	strh	r0, [r1]
	ldr	r6, [sp, #0x360]
	strh	r0, [r6, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	str	r3, [sp, #4]
	str	r5, [sp, #8]
	ldr	r1, [sp, #0x3ac]
	movs	r2, #0
	bl	func_0804E780
	adds	r0, r7, #0
	bl	func_08008918
	str	r0, [sp, #0x3bc]
	lsls	r4, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r4, r4, r0
	add	r0, sp, #0xa0
	ldr	r1, [sp, #0x3ac]
	adds	r2, r4, #0
	movs	r3, #0x80
	bl	func_08008F14
	ldr	r1, [sp, #0x300]
	mov	sl, r1
	ldr	r2, [sp, #0x3bc]
	ldr	r1, [r2, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L0806A900
	cmp	r1, #0
	beq	.L0806A8F2
	adds	r0, r1, #0
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A8F2:
	ldr	r6, [sp, #0x3bc]
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806A9D6
	.word	0x080FB268
.L0806A900:
	mov	r8, r1
	add	r1, sp, #0x17c
	str	r5, [r1]
	ldr	r2, [sp, #0x3bc]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x178
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x178
	cmp	r4, r0
	bhs	.L0806A920
	adds	r1, r2, #0
.L0806A920:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806A93E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806A942
	mov	r0, sb
	bl	func_080D3378
	b	.L0806A942
.L0806A93E:
	movs	r0, #0
	mov	sb, r0
.L0806A942:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r4, [sp, #0x3bc]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806A968
.L0806A950:
	cmp	r3, #0
	beq	.L0806A960
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A960:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806A950
.L0806A968:
	adds	r5, r3, #0
	add	r0, sp, #0x17c
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806A986
	cmp	r5, #0
	beq	.L0806A982
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A982:
	adds	r5, #0x10
	b	.L0806A9AE
.L0806A986:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806A9AC
.L0806A98E:
	cmp	r2, #0
	beq	.L0806A99E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806A99E:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L0806A98E
.L0806A9AC:
	adds	r5, r2, #0
.L0806A9AE:
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806A9C0
.L0806A9BA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806A9BA
.L0806A9C0:
	cmp	r0, #0
	beq	.L0806A9C8
	bl	func_080CFAE4
.L0806A9C8:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r4, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806A9D6:
	ldr	r0, [sp, #0x250]
	adds	r0, #4
	str	r0, [sp, #0x250]
	adds	r4, r0, #0
	adds	r4, #0x20
	ldr	r2, [pc, #0x60]
	movs	r3, #0
	movs	r5, #1
	movs	r0, #2
	add	r1, sp, #0x180
	strh	r0, [r1]
	ldr	r6, [sp, #0x364]
	strh	r0, [r6, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	str	r3, [sp, #4]
	str	r5, [sp, #8]
	ldr	r1, [sp, #0x3b4]
	movs	r2, #0
	bl	func_0804E780
	adds	r0, r7, #0
	bl	func_08008918
	str	r0, [sp, #0x3bc]
	lsls	r4, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r4, r4, r0
	add	r0, sp, #0xa0
	ldr	r1, [sp, #0x3b4]
	adds	r2, r4, #0
	movs	r3, #0x80
	bl	func_08008F14
	ldr	r1, [sp, #0x300]
	mov	sl, r1
	ldr	r2, [sp, #0x3bc]
	ldr	r1, [r2, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L0806AA48
	cmp	r1, #0
	beq	.L0806AA3A
	adds	r0, r1, #0
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AA3A:
	ldr	r6, [sp, #0x3bc]
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806AB1E
	.word	0x080FB26C
.L0806AA48:
	mov	r8, r1
	add	r1, sp, #0x188
	str	r5, [r1]
	ldr	r2, [sp, #0x3bc]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x184
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x184
	cmp	r4, r0
	bhs	.L0806AA68
	adds	r1, r2, #0
.L0806AA68:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806AA86
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806AA8A
	mov	r0, sb
	bl	func_080D3378
	b	.L0806AA8A
.L0806AA86:
	movs	r0, #0
	mov	sb, r0
.L0806AA8A:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r4, [sp, #0x3bc]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806AAB0
.L0806AA98:
	cmp	r3, #0
	beq	.L0806AAA8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AAA8:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806AA98
.L0806AAB0:
	adds	r5, r3, #0
	add	r0, sp, #0x188
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806AACE
	cmp	r5, #0
	beq	.L0806AACA
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AACA:
	adds	r5, #0x10
	b	.L0806AAF6
.L0806AACE:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806AAF4
.L0806AAD6:
	cmp	r2, #0
	beq	.L0806AAE6
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AAE6:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L0806AAD6
.L0806AAF4:
	adds	r5, r2, #0
.L0806AAF6:
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806AB08
.L0806AB02:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806AB02
.L0806AB08:
	cmp	r0, #0
	beq	.L0806AB10
	bl	func_080CFAE4
.L0806AB10:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r4, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806AB1E:
	ldr	r0, [sp, #0x250]
	adds	r0, #4
	str	r0, [sp, #0x250]
	adds	r4, r0, #0
	adds	r4, #0x20
	ldr	r2, [pc, #0x60]
	movs	r3, #0
	movs	r5, #1
	movs	r0, #2
	add	r1, sp, #0x18c
	strh	r0, [r1]
	ldr	r6, [sp, #0x368]
	strh	r0, [r6, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	str	r3, [sp, #4]
	str	r5, [sp, #8]
	ldr	r1, [sp, #0x3b8]
	movs	r2, #0
	bl	func_0804E780
	adds	r0, r7, #0
	bl	func_08008918
	str	r0, [sp, #0x3bc]
	lsls	r4, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r4, r4, r0
	add	r0, sp, #0xa0
	ldr	r1, [sp, #0x3b8]
	adds	r2, r4, #0
	movs	r3, #0x80
	bl	func_08008F14
	ldr	r1, [sp, #0x300]
	mov	sl, r1
	ldr	r2, [sp, #0x3bc]
	ldr	r1, [r2, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L0806AB90
	cmp	r1, #0
	beq	.L0806AB82
	adds	r0, r1, #0
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AB82:
	ldr	r6, [sp, #0x3bc]
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806AC66
	.word	0x080FB270
.L0806AB90:
	mov	r8, r1
	add	r1, sp, #0x194
	str	r5, [r1]
	ldr	r2, [sp, #0x3bc]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x190
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x190
	cmp	r4, r0
	bhs	.L0806ABB0
	adds	r1, r2, #0
.L0806ABB0:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806ABCE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806ABD2
	mov	r0, sb
	bl	func_080D3378
	b	.L0806ABD2
.L0806ABCE:
	movs	r0, #0
	mov	sb, r0
.L0806ABD2:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r4, [sp, #0x3bc]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806ABF8
.L0806ABE0:
	cmp	r3, #0
	beq	.L0806ABF0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806ABF0:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806ABE0
.L0806ABF8:
	adds	r5, r3, #0
	add	r0, sp, #0x194
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806AC16
	cmp	r5, #0
	beq	.L0806AC12
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AC12:
	adds	r5, #0x10
	b	.L0806AC3E
.L0806AC16:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806AC3C
.L0806AC1E:
	cmp	r2, #0
	beq	.L0806AC2E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AC2E:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L0806AC1E
.L0806AC3C:
	adds	r5, r2, #0
.L0806AC3E:
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806AC50
.L0806AC4A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806AC4A
.L0806AC50:
	cmp	r0, #0
	beq	.L0806AC58
	bl	func_080CFAE4
.L0806AC58:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r4, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806AC66:
	ldr	r0, [sp, #0x250]
	adds	r0, #4
	str	r0, [sp, #0x250]
	adds	r0, #0x20
	str	r0, [sp, #0x258]
	ldr	r2, [pc, #0x60]
	movs	r3, #0
	movs	r4, #1
	movs	r0, #2
	add	r1, sp, #0x198
	strh	r0, [r1]
	ldr	r5, [sp, #0x36c]
	strh	r0, [r5, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	str	r3, [sp, #4]
	str	r4, [sp, #8]
	ldr	r1, [sp, #0x2cc]
	movs	r2, #0
	bl	func_0804E780
	adds	r0, r7, #0
	bl	func_08008918
	str	r0, [sp, #0x3bc]
	ldr	r6, [sp, #0x258]
	lsls	r2, r6, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0xa0
	ldr	r1, [sp, #0x2cc]
	movs	r3, #0x80
	bl	func_08008F14
	ldr	r1, [sp, #0x300]
	mov	sl, r1
	ldr	r2, [sp, #0x3bc]
	ldr	r1, [r2, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L0806ACD8
	cmp	r1, #0
	beq	.L0806ACCA
	adds	r0, r1, #0
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806ACCA:
	ldr	r6, [sp, #0x3bc]
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806ADAE
	.word	0x080FB274
.L0806ACD8:
	mov	r8, r1
	add	r1, sp, #0x1a0
	str	r4, [r1]
	ldr	r2, [sp, #0x3bc]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x19c
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x19c
	cmp	r4, r0
	bhs	.L0806ACF8
	adds	r1, r2, #0
.L0806ACF8:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806AD16
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806AD1A
	mov	r0, sb
	bl	func_080D3378
	b	.L0806AD1A
.L0806AD16:
	movs	r0, #0
	mov	sb, r0
.L0806AD1A:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r4, [sp, #0x3bc]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806AD40
.L0806AD28:
	cmp	r3, #0
	beq	.L0806AD38
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AD38:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806AD28
.L0806AD40:
	adds	r5, r3, #0
	add	r0, sp, #0x1a0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806AD5E
	cmp	r5, #0
	beq	.L0806AD5A
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AD5A:
	adds	r5, #0x10
	b	.L0806AD86
.L0806AD5E:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806AD84
.L0806AD66:
	cmp	r2, #0
	beq	.L0806AD76
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AD76:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L0806AD66
.L0806AD84:
	adds	r5, r2, #0
.L0806AD86:
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806AD98
.L0806AD92:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806AD92
.L0806AD98:
	cmp	r0, #0
	beq	.L0806ADA0
	bl	func_080CFAE4
.L0806ADA0:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r4, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806ADAE:
	ldr	r0, [sp, #0x250]
	adds	r0, #4
	str	r0, [sp, #0x250]
	adds	r0, #0x20
	str	r0, [sp, #0x25c]
	ldr	r2, [pc, #0x60]
	movs	r3, #0
	movs	r4, #1
	movs	r0, #2
	add	r1, sp, #0x1a4
	strh	r0, [r1]
	ldr	r5, [sp, #0x370]
	strh	r0, [r5, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	str	r3, [sp, #4]
	str	r4, [sp, #8]
	ldr	r1, [sp, #0x2d0]
	movs	r2, #0
	bl	func_0804E780
	adds	r0, r7, #0
	bl	func_08008918
	str	r0, [sp, #0x3bc]
	ldr	r6, [sp, #0x25c]
	lsls	r2, r6, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0xa0
	ldr	r1, [sp, #0x2d0]
	movs	r3, #0x80
	bl	func_08008F14
	ldr	r1, [sp, #0x300]
	mov	sl, r1
	ldr	r2, [sp, #0x3bc]
	ldr	r1, [r2, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L0806AE20
	cmp	r1, #0
	beq	.L0806AE12
	adds	r0, r1, #0
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AE12:
	ldr	r6, [sp, #0x3bc]
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806AEF6
	.word	0x080FB278
.L0806AE20:
	mov	r8, r1
	add	r1, sp, #0x1ac
	str	r4, [r1]
	ldr	r2, [sp, #0x3bc]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1a8
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1a8
	cmp	r4, r0
	bhs	.L0806AE40
	adds	r1, r2, #0
.L0806AE40:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806AE5E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806AE62
	mov	r0, sb
	bl	func_080D3378
	b	.L0806AE62
.L0806AE5E:
	movs	r0, #0
	mov	sb, r0
.L0806AE62:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r4, [sp, #0x3bc]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806AE88
.L0806AE70:
	cmp	r3, #0
	beq	.L0806AE80
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AE80:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806AE70
.L0806AE88:
	adds	r5, r3, #0
	add	r0, sp, #0x1ac
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806AEA6
	cmp	r5, #0
	beq	.L0806AEA2
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AEA2:
	adds	r5, #0x10
	b	.L0806AECE
.L0806AEA6:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806AECC
.L0806AEAE:
	cmp	r2, #0
	beq	.L0806AEBE
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AEBE:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L0806AEAE
.L0806AECC:
	adds	r5, r2, #0
.L0806AECE:
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806AEE0
.L0806AEDA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806AEDA
.L0806AEE0:
	cmp	r0, #0
	beq	.L0806AEE8
	bl	func_080CFAE4
.L0806AEE8:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r4, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806AEF6:
	ldr	r0, [sp, #0x250]
	adds	r0, #4
	str	r0, [sp, #0x250]
	adds	r0, #0x20
	str	r0, [sp, #0x260]
	adds	r0, r7, #0
	bl	func_08008918
	str	r0, [sp, #0x3bc]
	ldr	r1, [pc, #0x40]
	ldr	r3, [sp, #0x260]
	lsls	r2, r3, #5
	movs	r4, #0xc0
	lsls	r4, r4, #0x13
	adds	r2, r2, r4
	add	r0, sp, #0xa0
	movs	r3, #0x80
	bl	func_08008F14
	ldr	r5, [sp, #0x300]
	mov	sl, r5
	ldr	r6, [sp, #0x3bc]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806AF50
	cmp	r1, #0
	beq	.L0806AF3A
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AF3A:
	ldr	r5, [sp, #0x3bc]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r6, [sp, #0x250]
	adds	r6, #4
	str	r6, [sp, #0x310]
	b	.L0806B02E
	.word	0x79180000
	.byte	0x4D
	.byte	0x08
.L0806AF50:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x1b4
	str	r0, [r1]
	ldr	r2, [sp, #0x3bc]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1b0
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1b0
	cmp	r4, r0
	bhs	.L0806AF72
	adds	r1, r2, #0
.L0806AF72:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806AF90
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806AF94
	mov	r0, sb
	bl	func_080D3378
	b	.L0806AF94
.L0806AF90:
	movs	r0, #0
	mov	sb, r0
.L0806AF94:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r4, [sp, #0x3bc]
	ldr	r2, [r4]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x250]
	adds	r5, #4
	str	r5, [sp, #0x310]
	cmp	r2, r8
	beq	.L0806AFC0
.L0806AFA8:
	cmp	r3, #0
	beq	.L0806AFB8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AFB8:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806AFA8
.L0806AFC0:
	adds	r5, r3, #0
	add	r0, sp, #0x1b4
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806AFDE
	cmp	r5, #0
	beq	.L0806AFDA
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AFDA:
	adds	r5, #0x10
	b	.L0806B006
.L0806AFDE:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806B004
.L0806AFE6:
	cmp	r2, #0
	beq	.L0806AFF6
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806AFF6:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L0806AFE6
.L0806B004:
	adds	r5, r2, #0
.L0806B006:
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806B018
.L0806B012:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806B012
.L0806B018:
	cmp	r0, #0
	beq	.L0806B020
	bl	func_080CFAE4
.L0806B020:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r4, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806B02E:
	adds	r0, r7, #0
	bl	func_08008918
	str	r0, [sp, #0x3bc]
	ldr	r1, [pc, #0x34]
	add	r0, sp, #0xa0
	ldr	r2, [pc, #0x34]
	movs	r3, #0x20
	bl	func_08008F14
	ldr	r0, [sp, #0x300]
	mov	sl, r0
	ldr	r2, [sp, #0x3bc]
	ldr	r1, [r2, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L0806B074
	cmp	r1, #0
	beq	.L0806B060
	adds	r0, r1, #0
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B060:
	ldr	r6, [sp, #0x3bc]
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806B14C
	.word	0x79980000
	.word	0x0020084D
	.byte	0x00
	.byte	0x05
.L0806B074:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x1bc
	str	r0, [r1]
	ldr	r2, [sp, #0x3bc]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1b8
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1b8
	cmp	r4, r0
	bhs	.L0806B096
	adds	r1, r2, #0
.L0806B096:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806B0B4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806B0B8
	mov	r0, sb
	bl	func_080D3378
	b	.L0806B0B8
.L0806B0B4:
	movs	r0, #0
	mov	sb, r0
.L0806B0B8:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r4, [sp, #0x3bc]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806B0DE
.L0806B0C6:
	cmp	r3, #0
	beq	.L0806B0D6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B0D6:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806B0C6
.L0806B0DE:
	adds	r5, r3, #0
	add	r0, sp, #0x1bc
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806B0FC
	cmp	r5, #0
	beq	.L0806B0F8
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B0F8:
	adds	r5, #0x10
	b	.L0806B124
.L0806B0FC:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806B122
.L0806B104:
	cmp	r2, #0
	beq	.L0806B114
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B114:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L0806B104
.L0806B122:
	adds	r5, r2, #0
.L0806B124:
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806B136
.L0806B130:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806B130
.L0806B136:
	cmp	r0, #0
	beq	.L0806B13E
	bl	func_080CFAE4
.L0806B13E:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r4, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806B14C:
	ldr	r0, [sp, #0x310]
	adds	r0, #0x20
	str	r0, [sp, #0x264]
	adds	r0, r7, #0
	bl	func_08008918
	str	r0, [sp, #0x3bc]
	ldr	r1, [pc, #0x3c]
	ldr	r3, [sp, #0x264]
	lsls	r2, r3, #5
	movs	r4, #0xc0
	lsls	r4, r4, #0x13
	adds	r2, r2, r4
	add	r0, sp, #0xa0
	movs	r3, #0x20
	bl	func_08008F14
	ldr	r5, [sp, #0x300]
	mov	sl, r5
	ldr	r6, [sp, #0x3bc]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806B19C
	cmp	r1, #0
	beq	.L0806B18C
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B18C:
	ldr	r5, [sp, #0x3bc]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0806B274
	.word	0x84F80000
	.byte	0x4D
	.byte	0x08
.L0806B19C:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x1c4
	str	r0, [r1]
	ldr	r6, [sp, #0x3bc]
	ldr	r0, [r6]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1c0
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1c0
	cmp	r4, r0
	bhs	.L0806B1BE
	adds	r1, r2, #0
.L0806B1BE:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806B1DC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806B1E0
	mov	r0, sb
	bl	func_080D3378
	b	.L0806B1E0
.L0806B1DC:
	movs	r0, #0
	mov	sb, r0
.L0806B1E0:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806B206
.L0806B1EE:
	cmp	r3, #0
	beq	.L0806B1FE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B1FE:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806B1EE
.L0806B206:
	adds	r5, r3, #0
	add	r0, sp, #0x1c4
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806B224
	cmp	r5, #0
	beq	.L0806B220
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B220:
	adds	r5, #0x10
	b	.L0806B24C
.L0806B224:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806B24A
.L0806B22C:
	cmp	r2, #0
	beq	.L0806B23C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B23C:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L0806B22C
.L0806B24A:
	adds	r5, r2, #0
.L0806B24C:
	ldr	r6, [sp, #0x3bc]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806B25E
.L0806B258:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806B258
.L0806B25E:
	cmp	r0, #0
	beq	.L0806B266
	bl	func_080CFAE4
.L0806B266:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r1, [sp, #0x3c0]
	ldr	r2, [sp, #0x3bc]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L0806B274:
	adds	r0, r7, #0
	bl	func_08008918
	str	r0, [sp, #0x3bc]
	ldr	r1, [pc, #0x30]
	add	r0, sp, #0xa0
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	ldr	r3, [sp, #0x300]
	mov	sl, r3
	ldr	r4, [sp, #0x3bc]
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L0806B2B8
	cmp	r1, #0
	beq	.L0806B2A6
	adds	r0, r1, #0
	adds	r1, r3, #0
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B2A6:
	ldr	r3, [sp, #0x3bc]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L0806B390
	.word	0x084D8578
	.word	0x05000040
.L0806B2B8:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x1cc
	str	r0, [r1]
	ldr	r4, [sp, #0x3bc]
	ldr	r0, [r4]
	mov	r5, r8
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1c8
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1c8
	cmp	r4, r0
	bhs	.L0806B2DA
	adds	r1, r2, #0
.L0806B2DA:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806B2F8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806B2FC
	mov	r0, sb
	bl	func_080D3378
	b	.L0806B2FC
.L0806B2F8:
	movs	r0, #0
	mov	sb, r0
.L0806B2FC:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r6, [sp, #0x3bc]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806B322
.L0806B30A:
	cmp	r3, #0
	beq	.L0806B31A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B31A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806B30A
.L0806B322:
	adds	r5, r3, #0
	add	r0, sp, #0x1cc
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806B340
	cmp	r5, #0
	beq	.L0806B33C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B33C:
	adds	r5, #0x10
	b	.L0806B368
.L0806B340:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806B366
.L0806B348:
	cmp	r2, #0
	beq	.L0806B358
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B358:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L0806B348
.L0806B366:
	adds	r5, r2, #0
.L0806B368:
	ldr	r6, [sp, #0x3bc]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806B37A
.L0806B374:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806B374
.L0806B37A:
	cmp	r0, #0
	beq	.L0806B382
	bl	func_080CFAE4
.L0806B382:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r1, [sp, #0x3c0]
	ldr	r2, [sp, #0x3bc]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L0806B390:
	ldr	r0, [pc, #0x90]
	ldr	r6, [pc, #0x94]
	movs	r2, #0x80
	lsls	r2, r2, #4
	adds	r1, r6, #0
	bl	func_08008EC0
	movs	r0, #0x4c
	bl	func_080005D4
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r3, r0, #0
	str	r6, [sp]
	adds	r0, r5, #0
	movs	r1, #0x64
	adds	r2, r4, #0
	bl	func_0807575C
	ldr	r6, [sp, #0x2f8]
	adds	r5, r0, #0
	ldr	r4, [r7, #0x1c]
	cmp	r5, r4
	beq	.L0806B3FC
	cmp	r4, #0
	beq	.L0806B3FC
	adds	r0, r4, #0
	adds	r0, #0x28
	movs	r1, #2
	bl	func_08075A48
	adds	r0, r4, #0
	adds	r0, #0x18
	ldr	r2, [r0, #4]
	ldr	r1, [r4, #0x18]
	cmp	r1, r2
	beq	.L0806B3EC
.L0806B3E6:
	adds	r1, #0x40
	cmp	r1, r2
	bne	.L0806B3E6
.L0806B3EC:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L0806B3F6
	bl	func_080CFAE4
.L0806B3F6:
	adds	r0, r4, #0
	bl	func_08000608
.L0806B3FC:
	str	r5, [r6]
	movs	r3, #0
	str	r3, [sp, #0x268]
	movs	r4, #0
	str	r4, [sp, #0x26c]
	movs	r5, #0
	str	r5, [sp, #0x270]
	movs	r6, #0
	str	r6, [sp, #0x274]
	ldr	r0, [r7, #0x10]
	cmp	r0, #1
	bne	.L0806B416
	b	.L0806B7E6
.L0806B416:
	cmp	r0, #1
	bgt	.L0806B42C
	cmp	r0, #0
	beq	.L0806B436
	bl	.L0806BF56
	movs	r0, r0
	.word	0x03FF03FF
	.word	0x0600F000
.L0806B42C:
	cmp	r0, #2
	bne	.L0806B432
	b	.L0806BB9C
.L0806B432:
	bl	.L0806BF56
.L0806B436:
	movs	r0, #0
	str	r0, [sp, #0x27c]
	ldr	r0, [r7, #0xc]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800C550
	str	r0, [sp, #0x278]
	movs	r1, #0
	ldr	r2, [sp, #0x268]
	cmp	r2, r0
	blo	.L0806B454
	bl	.L0806BF56
.L0806B454:
	ldr	r0, [r7, #0xc]
	movs	r3, #0x82
	lsls	r3, r3, #3
	adds	r0, r0, r3
	bl	func_0800C874
	mov	sb, r0
	cmp	r0, #0
	bne	.L0806B468
	b	.L0806B7D4
.L0806B468:
	ldr	r4, [pc, #0x4c]
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0xf
	bhi	.L0806B486
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0806B480
	ldr	r5, [sp, #0x27c]
	str	r5, [r0]
.L0806B480:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0806B486:
	ldr	r6, [sp, #0x26c]
	lsls	r0, r6, #1
	adds	r0, r0, r6
	lsls	r0, r0, #1
	adds	r0, #2
	str	r0, [sp, #0x268]
	lsls	r0, r0, #3
	ldr	r1, [sp, #0x300]
	strh	r0, [r1]
	movs	r0, #8
	str	r0, [r1, #4]
	mov	r0, sb
	bl	func_0809B6E4
	cmp	r0, #0
	beq	.L0806B4C4
	cmp	r0, #1
	bne	.L0806B4C4
	ldr	r0, [pc, #0x10]
	ldr	r2, [sp, #0x300]
	str	r0, [r2, #8]
	ldr	r0, [pc, #0xc]
	str	r0, [r2, #0xc]
	b	.L0806B4CE
	.word	0x3AE80000
	.word	0x86380000
	.word	0x86B8084D
	.byte	0x4D
	.byte	0x08
.L0806B4C4:
	ldr	r0, [pc, #0x9c]
	ldr	r3, [sp, #0x300]
	str	r0, [r3, #8]
	ldr	r0, [pc, #0x9c]
	str	r0, [r3, #0xc]
.L0806B4CE:
	ldr	r4, [pc, #0x9c]
	adds	r2, r7, r4
	ldr	r0, [r2]
	cmp	r0, #0xf
	bhi	.L0806B4F2
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L0806B4EC
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B4EC:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0806B4F2:
	mov	r0, sb
	bl	func_0809AC50
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0806B522
	ldr	r0, [r7, #0x1c]
	ldr	r1, [sp, #0x268]
	subs	r1, #2
	ldr	r0, [r0, #0x18]
	lsls	r1, r1, #6
	adds	r0, r0, r1
	adds	r0, #2
	ldr	r4, [sp, #0x260]
	lsls	r1, r4, #0x10
	movs	r5, #1
	str	r5, [sp]
	movs	r6, #0x20
	str	r6, [sp, #4]
	lsrs	r1, r1, #0x10
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
.L0806B522:
	movs	r4, #0
	ldr	r0, [sp, #0x268]
	lsls	r0, r0, #3
	mov	r8, r0
	ldr	r1, [sp, #0x268]
	adds	r1, #2
	str	r1, [sp, #0x2d8]
	add	r6, sp, #0xb0
	movs	r2, #0xe8
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x374]
	movs	r3, #0xea
	lsls	r3, r3, #1
	add	r3, sp, r3
	str	r3, [sp, #0x378]
	ldr	r5, [sp, #0x268]
	lsls	r5, r5, #6
	mov	sl, r5
	ldr	r0, [sp, #0x258]
	lsls	r0, r0, #0x10
	str	r0, [sp, #0x3a8]
	movs	r1, #0xec
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x37c]
	ldr	r2, [sp, #0x25c]
	lsls	r2, r2, #0x10
	str	r2, [sp, #0x3b0]
	ldr	r3, [sp, #0x26c]
	adds	r3, #1
	str	r3, [sp, #0x2dc]
	b	.L0806B598
	.word	0x084D86D8
	.word	0x084D8758
	.word	0x00003920
.L0806B570:
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r5, [sp, #0x2d8]
	lsls	r1, r5, #6
	adds	r0, r0, r1
	adds	r1, r4, #5
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r2, [sp, #0x264]
	lsls	r1, r2, #0x10
	movs	r3, #2
	str	r3, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	lsrs	r1, r1, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r4, #1
.L0806B598:
	mov	r0, sb
	bl	func_0809AC60
	movs	r1, #0x19
	bl	func_080D0692
	cmp	r4, r0
	blo	.L0806B570
	mov	r0, r8
	strh	r0, [r6]
	ldr	r1, [sp, #0x27c]
	lsls	r4, r1, #1
	adds	r4, r4, r1
	lsls	r4, r4, #6
	adds	r4, r4, r1
	lsls	r4, r4, #2
	adds	r1, r4, r7
	movs	r2, #0x8e
	lsls	r2, r2, #4
	adds	r1, r1, r2
	movs	r5, #0xc
	add	r0, sp, #0x1d0
	strh	r5, [r0]
	movs	r2, #2
	ldr	r3, [sp, #0x374]
	strh	r2, [r3, #2]
	ldr	r0, [r0]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	mov	r0, sb
	bl	func_0809AC2C
	adds	r2, r0, #0
	adds	r1, r4, r7
	movs	r3, #0x8e
	lsls	r3, r3, #4
	adds	r1, r1, r3
	add	r0, sp, #0x1d4
	strh	r5, [r0]
	movs	r3, #2
	ldr	r5, [sp, #0x378]
	strh	r3, [r5, #2]
	ldr	r0, [r0]
	adds	r1, #4
	str	r2, [sp]
	movs	r5, #0
	str	r5, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	adds	r4, r4, r7
	movs	r3, #0x8e
	lsls	r3, r3, #4
	adds	r4, r4, r3
	adds	r4, #4
	str	r4, [r6, #4]
	movs	r0, #3
	ldr	r4, [sp, #0x26c]
	ands	r0, r4
	lsls	r4, r0, #1
	adds	r4, r4, r0
	lsls	r4, r4, #3
	movs	r5, #0x80
	lsls	r5, r5, #1
	adds	r4, r4, r5
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	add	r0, sl
	adds	r0, #6
	movs	r1, #0
	str	r1, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	adds	r1, r4, #0
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	lsls	r4, r4, #5
	movs	r3, #0xc0
	lsls	r3, r3, #0x13
	adds	r4, r4, r3
	str	r4, [r6, #8]
	ldr	r4, [pc, #0x3c]
	adds	r2, r7, r4
	ldr	r1, [r2]
	cmp	r1, #0xf
	bhi	.L0806B66C
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r1, r2, r0
	cmp	r1, #0
	beq	.L0806B666
	adds	r0, r6, #0
	ldm	r0!, {r3, r5, r6}
	stm	r1!, {r3, r5, r6}
.L0806B666:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0806B66C:
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	add	r0, sl
	adds	r5, r0, #0
	adds	r5, #0x20
	ldr	r4, [sp, #0x2fc]
	mov	r0, sb
	bl	func_0809AF44
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0806B68C
	movs	r0, #2
	b	.L0806B69C
	.word	0x00003A24
.L0806B68C:
	mov	r0, sb
	bl	func_0809AF3C
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r0, r1, #0x1f
.L0806B69C:
	lsls	r0, r0, #1
	adds	r0, r4, r0
	ldrh	r1, [r0]
	movs	r4, #0
	str	r4, [sp]
	movs	r6, #0x20
	str	r6, [sp, #4]
	adds	r0, r5, #0
	movs	r2, #6
	movs	r3, #2
	bl	func_0804E81C
	mov	r0, sb
	bl	func_0809AC58
	movs	r1, #0x78
	bl	func_080D0692
	ldr	r1, [r7, #0x1c]
	ldr	r1, [r1, #0x18]
	add	r1, sl
	adds	r1, #0x34
	str	r6, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	add	r0, sl
	adds	r0, #0x36
	ldr	r2, [sp, #0x3a8]
	lsrs	r1, r2, #0x10
	str	r4, [sp]
	str	r6, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	mov	r0, sb
	bl	func_0809AC58
	adds	r4, r0, #0
	ldr	r0, [r7, #0xc]
	ldrb	r1, [r0, #0x11]
	add	r0, sp, #0x1d8
	strb	r1, [r0]
	ldr	r3, [sp, #0x37c]
	mov	r8, r3
	cmp	r4, #0x1d
	bhi	.L0806B708
	adds	r5, r4, #0
	movs	r3, #0
	b	.L0806B71C
.L0806B708:
	adds	r0, r4, #0
	movs	r1, #0x1e
	bl	func_080D0706
	adds	r5, r0, #0
	adds	r0, r4, #0
	movs	r1, #0x1e
	bl	func_080D0692
	adds	r3, r0, #0
.L0806B71C:
	mov	r4, r8
	ldrb	r0, [r4]
	lsls	r1, r0, #0x19
	lsrs	r1, r1, #0x1b
	adds	r2, r5, #0
	subs	r2, #0x1e
	subs	r2, r1, r2
	cmp	r2, #0x1d
	bhi	.L0806B732
	adds	r3, #1
	b	.L0806B734
.L0806B732:
	subs	r2, #0x1e
.L0806B734:
	lsls	r1, r0, #0x1e
	lsrs	r1, r1, #0x1e
	movs	r5, #3
	ands	r1, r5
	movs	r4, #4
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	add	r6, sp, #0x280
	ldrb	r6, [r6]
	ands	r0, r6
	orrs	r0, r1
	subs	r1, r1, r3
	ands	r1, r5
	ands	r0, r4
	orrs	r0, r1
	add	r1, sp, #0x280
	strb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	ands	r0, r5
	mov	r3, r8
	ldrb	r1, [r3]
	ands	r4, r1
	orrs	r4, r0
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r1, r2, #2
	subs	r5, #0x80
	adds	r0, r5, #0
	ands	r4, r0
	orrs	r4, r1
	strb	r4, [r3]
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r6, [sp, #0x2d8]
	lsls	r5, r6, #6
	adds	r0, r0, r5
	adds	r0, #0x2a
	lsls	r1, r4, #0x1e
	lsrs	r1, r1, #0x1c
	ldr	r2, [sp, #0x254]
	adds	r1, r2, r1
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r3, #0
	str	r3, [sp]
	movs	r6, #0x20
	str	r6, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	lsls	r4, r4, #0x19
	lsrs	r4, r4, #0x1b
	adds	r4, #1
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r5
	adds	r1, #0x34
	str	r6, [sp]
	adds	r0, r4, #0
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x36
	ldr	r2, [sp, #0x3b0]
	lsrs	r1, r2, #0x10
	movs	r3, #0
	str	r3, [sp]
	str	r6, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r4, [sp, #0x2dc]
	str	r4, [sp, #0x26c]
.L0806B7D4:
	ldr	r5, [sp, #0x27c]
	adds	r5, #1
	str	r5, [sp, #0x27c]
	adds	r1, r5, #0
	ldr	r6, [sp, #0x278]
	cmp	r1, r6
	bhs	.L0806B7E4
	b	.L0806B454
.L0806B7E4:
	b	.L0806BF56
.L0806B7E6:
	movs	r0, #0
	str	r0, [sp, #0x288]
	ldr	r0, [r7, #0xc]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800CE54
	str	r0, [sp, #0x284]
	movs	r1, #0
	ldr	r2, [sp, #0x268]
	cmp	r2, r0
	blo	.L0806B802
	b	.L0806BF56
.L0806B802:
	ldr	r0, [r7, #0xc]
	movs	r3, #0xbe
	lsls	r3, r3, #3
	adds	r0, r0, r3
	bl	func_0800D3B0
	mov	sb, r0
	cmp	r0, #0
	bne	.L0806B816
	b	.L0806BB8A
.L0806B816:
	ldr	r4, [pc, #0x68]
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0xf
	bhi	.L0806B834
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0806B82E
	ldr	r5, [sp, #0x288]
	str	r5, [r0]
.L0806B82E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0806B834:
	ldr	r6, [sp, #0x270]
	lsls	r4, r6, #1
	adds	r0, r4, r6
	lsls	r0, r0, #1
	adds	r0, #2
	str	r0, [sp, #0x268]
	lsls	r0, r0, #3
	ldr	r1, [sp, #0x300]
	strh	r0, [r1]
	movs	r0, #8
	str	r0, [r1, #4]
	mov	r0, sb
	bl	func_0809B7C8
	cmp	r0, #1
	beq	.L0806B894
	cmp	r0, #1
	blo	.L0806B8A8
	cmp	r0, #2
	bne	.L0806B8A8
	ldr	r0, [pc, #0x24]
	ldr	r2, [sp, #0x300]
	str	r0, [r2, #8]
	ldr	r0, [pc, #0x24]
	str	r0, [r2, #0xc]
	mov	r0, sb
	bl	func_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0806B8B2
	ldr	r0, [pc, #0x18]
	ldr	r3, [sp, #0x300]
	str	r0, [r3, #8]
	ldr	r0, [pc, #0x14]
	str	r0, [r3, #0xc]
	b	.L0806B8B2
	.word	0x3AE80000
	.word	0x7AF80000
	.word	0x7B78084D
	.word	0x7C38084D
	.word	0x7CB8084D
	.byte	0x4D
	.byte	0x08
.L0806B894:
	ldr	r0, [pc, #8]
	ldr	r5, [sp, #0x300]
	str	r0, [r5, #8]
	ldr	r0, [pc, #8]
	str	r0, [r5, #0xc]
	b	.L0806B8B2
	.word	0x084D7B98
	.word	0x084D7C18
.L0806B8A8:
	ldr	r0, [pc, #0x6c]
	ldr	r6, [sp, #0x300]
	str	r0, [r6, #8]
	ldr	r0, [pc, #0x6c]
	str	r0, [r6, #0xc]
.L0806B8B2:
	ldr	r0, [pc, #0x6c]
	adds	r2, r7, r0
	ldr	r0, [r2]
	cmp	r0, #0xf
	bhi	.L0806B8D6
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L0806B8D0
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806B8D0:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0806B8D6:
	movs	r5, #0
	ldr	r0, [sp, #0x268]
	lsls	r0, r0, #3
	mov	r8, r0
	ldr	r1, [sp, #0x268]
	adds	r1, #2
	str	r1, [sp, #0x2d8]
	add	r6, sp, #0xb0
	ldr	r2, [sp, #0x268]
	lsls	r2, r2, #6
	mov	sl, r2
	ldr	r3, [sp, #0x258]
	lsls	r3, r3, #0x10
	str	r3, [sp, #0x3a8]
	ldr	r0, [sp, #0x25c]
	lsls	r0, r0, #0x10
	str	r0, [sp, #0x3b0]
	movs	r1, #0xee
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x380]
	movs	r2, #0xf0
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x384]
	movs	r3, #0xf2
	lsls	r3, r3, #1
	add	r3, sp, r3
	str	r3, [sp, #0x388]
	ldr	r0, [sp, #0x270]
	adds	r0, #1
	str	r0, [sp, #0x2e0]
	b	.L0806B94C
	.word	0x084D7CD8
	.word	0x084D7D58
	.word	0x00003920
.L0806B924:
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r2, [sp, #0x2d8]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r1, r5, #5
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r3, [sp, #0x264]
	lsls	r1, r3, #0x10
	movs	r2, #2
	str	r2, [sp]
	movs	r3, #0x20
	str	r3, [sp, #4]
	lsrs	r1, r1, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #1
.L0806B94C:
	mov	r0, sb
	bl	func_0809AC60
	movs	r1, #0x19
	bl	func_080D0692
	cmp	r5, r0
	blo	.L0806B924
	mov	r5, r8
	strh	r5, [r6]
	ldr	r0, [sp, #0x270]
	adds	r4, r4, r0
	lsls	r4, r4, #6
	adds	r4, r4, r0
	lsls	r4, r4, #2
	adds	r1, r4, r7
	movs	r2, #0x8e
	lsls	r2, r2, #4
	adds	r1, r1, r2
	movs	r5, #0xc
	add	r0, sp, #0x1dc
	strh	r5, [r0]
	movs	r2, #2
	ldr	r3, [sp, #0x380]
	strh	r2, [r3, #2]
	ldr	r0, [r0]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	mov	r0, sb
	bl	func_0809AC2C
	mov	r8, r0
	adds	r1, r4, r7
	movs	r3, #0x8e
	lsls	r3, r3, #4
	adds	r1, r1, r3
	movs	r2, #1
	add	r0, sp, #0x1e0
	strh	r5, [r0]
	movs	r3, #2
	ldr	r5, [sp, #0x384]
	strh	r3, [r5, #2]
	ldr	r0, [r0]
	adds	r1, #4
	mov	r5, r8
	str	r5, [sp]
	movs	r3, #0
	str	r3, [sp, #4]
	str	r2, [sp, #8]
	movs	r2, #0
	bl	func_0804E780
	adds	r4, r4, r7
	movs	r5, #0x8e
	lsls	r5, r5, #4
	adds	r4, r4, r5
	adds	r4, #4
	str	r4, [r6, #4]
	movs	r0, #3
	ldr	r1, [sp, #0x270]
	ands	r0, r1
	lsls	r4, r0, #1
	adds	r4, r4, r0
	lsls	r4, r4, #3
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r4, r4, r2
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	add	r0, sl
	adds	r0, #6
	movs	r3, #0
	str	r3, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	adds	r1, r4, #0
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	lsls	r4, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r4, r4, r0
	str	r4, [r6, #8]
	ldr	r1, [pc, #0x40]
	adds	r2, r7, r1
	ldr	r1, [r2]
	cmp	r1, #0xf
	bhi	.L0806BA1E
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r1, r2, r0
	cmp	r1, #0
	beq	.L0806BA18
	adds	r0, r6, #0
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
.L0806BA18:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0806BA1E:
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	add	r0, sl
	adds	r5, r0, #0
	adds	r5, #0x20
	ldr	r4, [sp, #0x2fc]
	mov	r0, sb
	bl	func_0809AF44
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0806BA40
	movs	r0, #2
	b	.L0806BA50
	.word	0x3A240000
	.byte	0x00
	.byte	0x00
.L0806BA40:
	mov	r0, sb
	bl	func_0809AF3C
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r0, r1, #0x1f
.L0806BA50:
	lsls	r0, r0, #1
	adds	r0, r4, r0
	ldrh	r1, [r0]
	movs	r6, #0
	str	r6, [sp]
	movs	r0, #0x20
	str	r0, [sp, #4]
	adds	r0, r5, #0
	movs	r2, #6
	movs	r3, #2
	bl	func_0804E81C
	mov	r0, sb
	bl	func_0809AC58
	movs	r1, #0x78
	bl	func_080D0692
	ldr	r1, [r7, #0x1c]
	ldr	r1, [r1, #0x18]
	add	r1, sl
	adds	r1, #0x34
	movs	r2, #0x20
	str	r2, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	add	r0, sl
	adds	r0, #0x36
	ldr	r3, [sp, #0x3a8]
	lsrs	r1, r3, #0x10
	str	r6, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	mov	r0, sb
	bl	func_0809AC58
	adds	r4, r0, #0
	ldr	r0, [r7, #0xc]
	ldrb	r1, [r0, #0x11]
	add	r0, sp, #0x1e4
	strb	r1, [r0]
	ldr	r6, [sp, #0x388]
	cmp	r4, #0x1d
	bhi	.L0806BABE
	adds	r5, r4, #0
	movs	r3, #0
	b	.L0806BAD2
.L0806BABE:
	adds	r0, r4, #0
	movs	r1, #0x1e
	bl	func_080D0706
	adds	r5, r0, #0
	adds	r0, r4, #0
	movs	r1, #0x1e
	bl	func_080D0692
	adds	r3, r0, #0
.L0806BAD2:
	ldrb	r0, [r6]
	lsls	r1, r0, #0x19
	lsrs	r1, r1, #0x1b
	adds	r2, r5, #0
	subs	r2, #0x1e
	subs	r2, r1, r2
	cmp	r2, #0x1d
	bhi	.L0806BAE6
	adds	r3, #1
	b	.L0806BAE8
.L0806BAE6:
	subs	r2, #0x1e
.L0806BAE8:
	lsls	r1, r0, #0x1e
	lsrs	r1, r1, #0x1e
	movs	r5, #3
	ands	r1, r5
	movs	r0, #4
	rsbs	r0, r0, #0
	add	r4, sp, #0x28c
	ldrb	r4, [r4]
	ands	r0, r4
	orrs	r0, r1
	subs	r1, r1, r3
	ands	r1, r5
	subs	r5, #7
	ands	r0, r5
	orrs	r0, r1
	add	r1, sp, #0x28c
	strb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r3, #3
	ands	r0, r3
	ldrb	r1, [r6]
	adds	r4, r5, #0
	ands	r4, r1
	orrs	r4, r0
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r1, r2, #2
	subs	r5, #0x79
	adds	r0, r5, #0
	ands	r4, r0
	orrs	r4, r1
	strb	r4, [r6]
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r6, [sp, #0x2d8]
	lsls	r5, r6, #6
	adds	r0, r0, r5
	adds	r0, #0x2a
	lsls	r1, r4, #0x1e
	lsrs	r1, r1, #0x1c
	ldr	r2, [sp, #0x254]
	adds	r1, r2, r1
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r3, #0
	str	r3, [sp]
	movs	r6, #0x20
	str	r6, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	lsls	r4, r4, #0x19
	lsrs	r4, r4, #0x1b
	adds	r4, #1
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r5
	adds	r1, #0x34
	str	r6, [sp]
	adds	r0, r4, #0
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x36
	ldr	r2, [sp, #0x3b0]
	lsrs	r1, r2, #0x10
	movs	r3, #0
	str	r3, [sp]
	str	r6, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r4, [sp, #0x2e0]
	str	r4, [sp, #0x270]
.L0806BB8A:
	ldr	r5, [sp, #0x288]
	adds	r5, #1
	str	r5, [sp, #0x288]
	adds	r1, r5, #0
	ldr	r6, [sp, #0x284]
	cmp	r1, r6
	bhs	.L0806BB9A
	b	.L0806B802
.L0806BB9A:
	b	.L0806BF56
.L0806BB9C:
	movs	r0, #0
	str	r0, [sp, #0x294]
	ldr	r0, [r7, #0xc]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800CE54
	str	r0, [sp, #0x290]
	movs	r1, #0
	ldr	r2, [sp, #0x268]
	cmp	r2, r0
	blo	.L0806BBB8
	b	.L0806BF56
.L0806BBB8:
	ldr	r0, [r7, #0xc]
	movs	r3, #0xbe
	lsls	r3, r3, #3
	adds	r0, r0, r3
	bl	func_0800D3D8
	mov	sb, r0
	cmp	r0, #0
	bne	.L0806BBCC
	b	.L0806BF46
.L0806BBCC:
	ldr	r4, [pc, #0x78]
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0xf
	bhi	.L0806BBEA
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0806BBE4
	ldr	r5, [sp, #0x294]
	str	r5, [r0]
.L0806BBE4:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0806BBEA:
	ldr	r6, [sp, #0x274]
	lsls	r4, r6, #1
	adds	r0, r4, r6
	lsls	r0, r0, #1
	adds	r0, #2
	str	r0, [sp, #0x268]
	lsls	r0, r0, #3
	ldr	r1, [sp, #0x300]
	strh	r0, [r1]
	movs	r0, #8
	str	r0, [r1, #4]
	mov	r0, sb
	bl	func_0809B914
	cmp	r0, #0
	beq	.L0806BC64
	cmp	r0, #1
	bne	.L0806BC64
	ldr	r0, [pc, #0x3c]
	ldr	r2, [sp, #0x300]
	str	r0, [r2, #8]
	ldr	r0, [pc, #0x38]
	str	r0, [r2, #0xc]
	mov	r0, sb
	bl	func_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0806BC2E
	ldr	r0, [pc, #0x2c]
	ldr	r3, [sp, #0x300]
	str	r0, [r3, #8]
	ldr	r0, [pc, #0x2c]
	str	r0, [r3, #0xc]
.L0806BC2E:
	mov	r0, sb
	bl	func_0809B938
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0806BC6E
	ldr	r0, [pc, #0x20]
	ldr	r5, [sp, #0x300]
	str	r0, [r5, #8]
	ldr	r0, [pc, #0x1c]
	str	r0, [r5, #0xc]
	b	.L0806BC6E
	.word	0x3AE80000
	.word	0x91B80000
	.word	0x9238084D
	.word	0x92F8084D
	.word	0x9378084D
	.word	0x9258084D
	.word	0x92D8084D
	.byte	0x4D
	.byte	0x08
.L0806BC64:
	ldr	r0, [pc, #0x6c]
	ldr	r6, [sp, #0x300]
	str	r0, [r6, #8]
	ldr	r0, [pc, #0x6c]
	str	r0, [r6, #0xc]
.L0806BC6E:
	ldr	r0, [pc, #0x6c]
	adds	r2, r7, r0
	ldr	r0, [r2]
	cmp	r0, #0xf
	bhi	.L0806BC92
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L0806BC8C
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806BC8C:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0806BC92:
	movs	r5, #0
	ldr	r0, [sp, #0x268]
	lsls	r0, r0, #3
	mov	r8, r0
	ldr	r1, [sp, #0x268]
	adds	r1, #2
	str	r1, [sp, #0x2d8]
	add	r6, sp, #0xb0
	ldr	r2, [sp, #0x268]
	lsls	r2, r2, #6
	mov	sl, r2
	ldr	r3, [sp, #0x258]
	lsls	r3, r3, #0x10
	str	r3, [sp, #0x3a8]
	ldr	r0, [sp, #0x25c]
	lsls	r0, r0, #0x10
	str	r0, [sp, #0x3b0]
	movs	r1, #0xf4
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x38c]
	movs	r2, #0xf6
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x390]
	movs	r3, #0xf8
	lsls	r3, r3, #1
	add	r3, sp, r3
	str	r3, [sp, #0x394]
	ldr	r0, [sp, #0x274]
	adds	r0, #1
	str	r0, [sp, #0x2e4]
	b	.L0806BD08
	.word	0x084D9398
	.word	0x084D9418
	.word	0x00003920
.L0806BCE0:
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r2, [sp, #0x2d8]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r1, r5, #5
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r3, [sp, #0x264]
	lsls	r1, r3, #0x10
	movs	r2, #2
	str	r2, [sp]
	movs	r3, #0x20
	str	r3, [sp, #4]
	lsrs	r1, r1, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #1
.L0806BD08:
	mov	r0, sb
	bl	func_0809AC60
	movs	r1, #0x19
	bl	func_080D0692
	cmp	r5, r0
	blo	.L0806BCE0
	mov	r5, r8
	strh	r5, [r6]
	ldr	r0, [sp, #0x274]
	adds	r4, r4, r0
	lsls	r4, r4, #6
	adds	r4, r4, r0
	lsls	r4, r4, #2
	adds	r1, r4, r7
	movs	r2, #0x8e
	lsls	r2, r2, #4
	adds	r1, r1, r2
	movs	r5, #0xc
	add	r0, sp, #0x1e8
	strh	r5, [r0]
	movs	r2, #2
	ldr	r3, [sp, #0x38c]
	strh	r2, [r3, #2]
	ldr	r0, [r0]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	mov	r0, sb
	bl	func_0809AC2C
	mov	r8, r0
	adds	r1, r4, r7
	movs	r3, #0x8e
	lsls	r3, r3, #4
	adds	r1, r1, r3
	movs	r2, #1
	add	r0, sp, #0x1ec
	strh	r5, [r0]
	movs	r3, #2
	ldr	r5, [sp, #0x390]
	strh	r3, [r5, #2]
	ldr	r0, [r0]
	adds	r1, #4
	mov	r5, r8
	str	r5, [sp]
	movs	r3, #0
	str	r3, [sp, #4]
	str	r2, [sp, #8]
	movs	r2, #0
	bl	func_0804E780
	adds	r4, r4, r7
	movs	r5, #0x8e
	lsls	r5, r5, #4
	adds	r4, r4, r5
	adds	r4, #4
	str	r4, [r6, #4]
	movs	r0, #3
	ldr	r1, [sp, #0x274]
	ands	r0, r1
	lsls	r4, r0, #1
	adds	r4, r4, r0
	lsls	r4, r4, #3
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r4, r4, r2
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	add	r0, sl
	adds	r0, #6
	movs	r3, #0
	str	r3, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	adds	r1, r4, #0
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	lsls	r4, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r4, r4, r0
	str	r4, [r6, #8]
	ldr	r1, [pc, #0x40]
	adds	r2, r7, r1
	ldr	r1, [r2]
	cmp	r1, #0xf
	bhi	.L0806BDDA
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r1, r2, r0
	cmp	r1, #0
	beq	.L0806BDD4
	adds	r0, r6, #0
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
.L0806BDD4:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0806BDDA:
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	add	r0, sl
	adds	r5, r0, #0
	adds	r5, #0x20
	ldr	r4, [sp, #0x2fc]
	mov	r0, sb
	bl	func_0809AF44
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0806BDFC
	movs	r0, #2
	b	.L0806BE0C
	.word	0x3A240000
	.byte	0x00
	.byte	0x00
.L0806BDFC:
	mov	r0, sb
	bl	func_0809AF3C
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r0, r1, #0x1f
.L0806BE0C:
	lsls	r0, r0, #1
	adds	r0, r4, r0
	ldrh	r1, [r0]
	movs	r6, #0
	str	r6, [sp]
	movs	r0, #0x20
	str	r0, [sp, #4]
	adds	r0, r5, #0
	movs	r2, #6
	movs	r3, #2
	bl	func_0804E81C
	mov	r0, sb
	bl	func_0809AC58
	movs	r1, #0x78
	bl	func_080D0692
	ldr	r1, [r7, #0x1c]
	ldr	r1, [r1, #0x18]
	add	r1, sl
	adds	r1, #0x34
	movs	r2, #0x20
	str	r2, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	add	r0, sl
	adds	r0, #0x36
	ldr	r3, [sp, #0x3a8]
	lsrs	r1, r3, #0x10
	str	r6, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	mov	r0, sb
	bl	func_0809AC58
	adds	r4, r0, #0
	ldr	r0, [r7, #0xc]
	ldrb	r1, [r0, #0x11]
	add	r0, sp, #0x1f0
	strb	r1, [r0]
	ldr	r6, [sp, #0x394]
	cmp	r4, #0x1d
	bhi	.L0806BE7A
	adds	r5, r4, #0
	movs	r3, #0
	b	.L0806BE8E
.L0806BE7A:
	adds	r0, r4, #0
	movs	r1, #0x1e
	bl	func_080D0706
	adds	r5, r0, #0
	adds	r0, r4, #0
	movs	r1, #0x1e
	bl	func_080D0692
	adds	r3, r0, #0
.L0806BE8E:
	ldrb	r0, [r6]
	lsls	r1, r0, #0x19
	lsrs	r1, r1, #0x1b
	adds	r2, r5, #0
	subs	r2, #0x1e
	subs	r2, r1, r2
	cmp	r2, #0x1d
	bhi	.L0806BEA2
	adds	r3, #1
	b	.L0806BEA4
.L0806BEA2:
	subs	r2, #0x1e
.L0806BEA4:
	lsls	r1, r0, #0x1e
	lsrs	r1, r1, #0x1e
	movs	r5, #3
	ands	r1, r5
	movs	r0, #4
	rsbs	r0, r0, #0
	add	r4, sp, #0x298
	ldrb	r4, [r4]
	ands	r0, r4
	orrs	r0, r1
	subs	r1, r1, r3
	ands	r1, r5
	subs	r5, #7
	ands	r0, r5
	orrs	r0, r1
	add	r1, sp, #0x298
	strb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r3, #3
	ands	r0, r3
	ldrb	r1, [r6]
	adds	r4, r5, #0
	ands	r4, r1
	orrs	r4, r0
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r1, r2, #2
	subs	r5, #0x79
	adds	r0, r5, #0
	ands	r4, r0
	orrs	r4, r1
	strb	r4, [r6]
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r6, [sp, #0x2d8]
	lsls	r5, r6, #6
	adds	r0, r0, r5
	adds	r0, #0x2a
	lsls	r1, r4, #0x1e
	lsrs	r1, r1, #0x1c
	ldr	r2, [sp, #0x254]
	adds	r1, r2, r1
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r3, #0
	str	r3, [sp]
	movs	r6, #0x20
	str	r6, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	lsls	r4, r4, #0x19
	lsrs	r4, r4, #0x1b
	adds	r4, #1
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r5
	adds	r1, #0x34
	str	r6, [sp]
	adds	r0, r4, #0
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x36
	ldr	r2, [sp, #0x3b0]
	lsrs	r1, r2, #0x10
	movs	r3, #0
	str	r3, [sp]
	str	r6, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r4, [sp, #0x2e4]
	str	r4, [sp, #0x274]
.L0806BF46:
	ldr	r5, [sp, #0x294]
	adds	r5, #1
	str	r5, [sp, #0x294]
	adds	r1, r5, #0
	ldr	r6, [sp, #0x290]
	cmp	r1, r6
	bhs	.L0806BF56
	b	.L0806BBB8
.L0806BF56:
	ldr	r0, [r7, #0x1c]
	ldr	r1, [sp, #0x268]
	adds	r1, #6
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r0, [r7, #0x1c]
	ldrh	r1, [r7, #0x20]
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x14
	bl	func_080758E4
	movs	r1, #0xe8
	ldr	r0, [sp, #0x304]
	strh	r1, [r0]
	movs	r0, #8
	ldr	r2, [sp, #0x30c]
	strh	r0, [r2]
	ldr	r3, [sp, #0x32c]
	strh	r1, [r3]
	movs	r0, #0x90
	ldr	r4, [sp, #0x334]
	strh	r0, [r4]
	ldr	r5, [sp, #0x340]
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r6, [sp, #0x344]
	ldr	r0, [r6]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r0, [sp, #0x320]
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r0, [sp, #0x324]
	ldr	r5, [r0]
	ldr	r1, [pc, #0x4c]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r3, [sp, #0x324]
	ldr	r0, [r3]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0806BFC6
	ldr	r6, [sp, #0x324]
	ldrh	r3, [r6, #4]
.L0806BFC6:
	str	r4, [sp, #0x3bc]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x34]
	adds	r2, r2, r0
	add	r0, sp, #0xa0
	adds	r1, r5, #0
	bl	func_08008F14
	ldr	r1, [sp, #0x300]
	mov	sl, r1
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L0806C004
	cmp	r1, #0
	beq	.L0806BFF2
	adds	r0, r1, #0
	ldr	r1, [sp, #0x300]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806BFF2:
	ldr	r5, [sp, #0x3bc]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0806C0DC
	.word	0x00003B38
	.word	0x05000200
.L0806C004:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x1f8
	str	r0, [r1]
	ldr	r6, [sp, #0x3bc]
	ldr	r0, [r6]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1f4
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1f4
	cmp	r4, r0
	bhs	.L0806C026
	adds	r1, r2, #0
.L0806C026:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806C044
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806C048
	mov	r0, sb
	bl	func_080D3378
	b	.L0806C048
.L0806C044:
	movs	r0, #0
	mov	sb, r0
.L0806C048:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806C06E
.L0806C056:
	cmp	r3, #0
	beq	.L0806C066
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806C066:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806C056
.L0806C06E:
	adds	r5, r3, #0
	add	r0, sp, #0x1f8
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806C08C
	cmp	r5, #0
	beq	.L0806C088
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806C088:
	adds	r5, #0x10
	b	.L0806C0B4
.L0806C08C:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806C0B2
.L0806C094:
	cmp	r2, #0
	beq	.L0806C0A4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806C0A4:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L0806C094
.L0806C0B2:
	adds	r5, r2, #0
.L0806C0B4:
	ldr	r6, [sp, #0x3bc]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806C0C6
.L0806C0C0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806C0C0
.L0806C0C6:
	cmp	r0, #0
	beq	.L0806C0CE
	bl	func_080CFAE4
.L0806C0CE:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r1, [sp, #0x3c0]
	ldr	r2, [sp, #0x3bc]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L0806C0DC:
	ldr	r3, [sp, #0x314]
	ldr	r1, [r3]
	ldr	r3, [r1]
	ldr	r4, [sp, #0x314]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r5, [sp, #0x318]
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r0, [sp, #0x330]
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r6, [sp, #0x338]
	ldr	r5, [r6]
	ldr	r1, [pc, #0x4c]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [r6]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0806C11A
	ldrh	r3, [r6, #4]
.L0806C11A:
	str	r4, [sp, #0x3bc]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	add	r0, sp, #0xa0
	adds	r1, r5, #0
	bl	func_08008F14
	ldr	r5, [sp, #0x300]
	mov	sl, r5
	ldr	r6, [sp, #0x3bc]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806C15C
	cmp	r1, #0
	beq	.L0806C148
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806C148:
	ldr	r5, [sp, #0x3bc]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0806C234
	.word	0x3B480000
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L0806C15C:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x200
	str	r0, [r1]
	ldr	r6, [sp, #0x3bc]
	ldr	r0, [r6]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1fc
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1fc
	cmp	r4, r0
	bhs	.L0806C17E
	adds	r1, r2, #0
.L0806C17E:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806C19C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806C1A0
	mov	r0, sb
	bl	func_080D3378
	b	.L0806C1A0
.L0806C19C:
	movs	r0, #0
	mov	sb, r0
.L0806C1A0:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r3, [sp, #0x3bc]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0806C1C6
.L0806C1AE:
	cmp	r3, #0
	beq	.L0806C1BE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806C1BE:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0806C1AE
.L0806C1C6:
	adds	r5, r3, #0
	add	r0, sp, #0x200
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806C1E4
	cmp	r5, #0
	beq	.L0806C1E0
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806C1E0:
	adds	r5, #0x10
	b	.L0806C20C
.L0806C1E4:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806C20A
.L0806C1EC:
	cmp	r2, #0
	beq	.L0806C1FC
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806C1FC:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L0806C1EC
.L0806C20A:
	adds	r5, r2, #0
.L0806C20C:
	ldr	r6, [sp, #0x3bc]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806C21E
.L0806C218:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806C218
.L0806C21E:
	cmp	r0, #0
	beq	.L0806C226
	bl	func_080CFAE4
.L0806C226:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r1, [sp, #0x3c0]
	ldr	r2, [sp, #0x3bc]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L0806C234:
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0x10
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xb8]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	ldr	r3, [sp, #0x300]
	str	r4, [r3]
	ldr	r1, [pc, #0xa8]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r4, [sp, #0x300]
	ldr	r1, [r4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r5, #0
	str	r5, [sp, #0x29c]
	.size func_0806A084, .-func_0806A084

@ ------------------------------------------------------------
@ func_0806C28E  @ ROM 0x06C28E  (270 bytes, 113 ins)  [Stan: sub_0806C492 @ 0806C492]
@   refs: 0x0806C3A4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806C28E
	.type func_0806C28E, %function
func_0806C28E:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	adds	r0, r7, #0
	bl	func_080088E4
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_08008928
	adds	r6, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	movs	r1, #0x9a
	lsls	r1, r1, #1
	adds	r2, r7, r1
	ldr	r3, [pc, #0x54]
	adds	r1, r7, r3
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	adds	r0, r2, #0
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	mov	r8, r0
	ldr	r4, [sp, #0x300]
	ldr	r0, [r4]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r3, r0, #0x1f
	ldr	r5, [sp, #0x29c]
	cmp	r5, #0
	beq	.L0806C320
	cmp	r3, #0
	bne	.L0806C320
	ldr	r1, [r7, #8]
	ldr	r0, [r7, #0x18]
	str	r0, [r1, #0xc]
	ldr	r2, [r7, #8]
	str	r3, [r7, #8]
	add	r1, sp, #0x204
	adds	r0, r1, #0
	ldr	r6, [sp, #0x308]
	str	r6, [r0]
	str	r2, [r1, #4]
	str	r3, [r6]
	ldr	r0, [sp, #0x24c]
	str	r2, [r0]
	ldr	r1, [r4]
	b	.L0806C364
	.word	0x4FC00000
	.word	0x0889080E
	.word	0x3BF00000
	.byte	0x00
	.byte	0x00
.L0806C320:
	ldr	r1, [pc, #0x14]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #1
	beq	.L0806C37C
	cmp	r0, #1
	blo	.L0806C33C
	cmp	r0, #2
	beq	.L0806C380
	movs	r6, #0x78
	b	.L0806C382
	.word	0x3AE80000
	.byte	0x00
	.byte	0x00
.L0806C33C:
	ldr	r0, [r7, #0x10]
	str	r0, [r7, #0x14]
	movs	r1, #1
	rsbs	r1, r1, #0
	str	r1, [r7, #0x18]
	ldr	r0, [r7, #8]
	str	r1, [r0, #0xc]
	ldr	r3, [r7, #8]
	movs	r2, #0
	str	r2, [r7, #8]
	add	r1, sp, #0x20c
	adds	r0, r1, #0
	ldr	r4, [sp, #0x308]
	str	r4, [r0]
	str	r3, [r1, #4]
	str	r2, [r4]
	ldr	r5, [sp, #0x24c]
	str	r3, [r5]
	ldr	r6, [sp, #0x300]
	ldr	r1, [r6]
.L0806C364:
	cmp	r1, #0
	bne	.L0806C36C
	bl	func_0806D6AA
.L0806C36C:
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
	bl	func_0806D6AA
.L0806C37C:
	movs	r6, #0x18
	b	.L0806C382
.L0806C380:
	movs	r6, #0x48
.L0806C382:
	ldr	r1, [pc, #0x18]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #9
	bls	.L0806C390
	bl	func_0806CBE0
.L0806C390:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00003BF4
	.word	0x0806C3A4
	.word	0x0806C3CC
	.word	0x0806C6A0
	.word	0x0806C86C
	.word	0x0806C894
	.word	0x0806C988
	.word	0x0806CA34
	.word	0x0806CB28
	.word	0x0806CB48
	.word	0x0806CB98
	.word	0x0806CBE0
	.word	0x00522298
	.word	0x682518BC
	.word	0xD01F2D00
	.word	0xDD0A2D00
	.word	0x30048C38
	.word	0x84382100
	.word	0x30016820
	.word	0x280C6020
	.word	0x6021D10D
	.word	0x8C38E00B
	.word	0x22003804
	.word	0x68218438
	.word	0x60213901
	.word	0x4240200C
	.word	0xD1004281
	.word	0x69F86022
	.word	0x5EF92320
	.word	0xFA68F009
	.word	0xFBE4F000
	.word	0xF79C1C38
	.word	0x2140FA5F
	.word	0x28004008
	.word	0x1C39D02A
	.word	0x680831F8
	.word	0xDD112818
	.word	0xD0042848
	.word	0xDD062848
	.word	0xD0022878
	.word	0x2018E003
	.word	0x2048E000
	.word	0x4C026008
	.word	0x68011938
	.word	0xE0353901
	.word	0x00003B2C
	.word	0x26208C39
	.word	0x28005FB8
	.word	0x843DDC01
	.word	0x1F08E050
	.word	0x68208438
	.word	0x60203801
	.word	0x18394802
	.word	0x38016808
	.word	0x0000E040
	.word	0x00003B2C
	.word	0xF79C1C38
	.word	0x2180FA2D
	.word	0x28004008
	.word	0x69F8D046
	.word	0x5EC0230E
	.word	0x040038A0
	.word	0x1C390C03
	.word	0x680831F8
	.word	0xDA1942B0
	.word	0xD0052848
	.word	0xDC052848
	.word	0xD1032818
	.word	0xE0002048
	.word	0x60082078
	.word	0x19384C05
	.word	0x31016801
	.word	0x4D046001
	.word	0x21CB1978
	.word	0xFB56F79C
	.word	0x0000E01C
	.word	0x00003B2C
	.word	0x00003BF0
	.word	0x26208C3A
	.word	0x04185FB9
	.word	0x42811400
	.word	0x843BDB01
	.word	0x1D10E00E
	.word	0x68208438
	.word	0x60203001
	.word	0x18394807
	.word	0x30016808
	.word	0x49066008
	.word	0x21CB1878
	.word	0xFB38F79C
	.word	0x222069F8
	.word	0xF0095EB9
	.word	0xE367F9EB
	.word	0x00003B2C
	.word	0x00003BF0
	.word	0xF79C1C38
	.word	0x2101F9DB
	.word	0x28004008
	.word	0xE0A7D100
	.word	0x28016938
	.word	0x2801D030
	.word	0x2800DC02
	.word	0xE093D003
	.word	0xD0592802
	.word	0x68F8E090
	.word	0x00DB2382
	.word	0x4C0A18C0
	.word	0x68091939
	.word	0x19C90089
	.word	0x19494D08
	.word	0xF7A06809
	.word	0x1C04F98D
	.word	0xD1002C00
	.word	0xF02FE07E
	.word	0x2800F8BF
	.word	0x2102D106
	.word	0x0000E00C
	.word	0x00003B2C
	.word	0x00003AEC
	.word	0xF02E1C20
	.word	0x0600FCE3
	.word	0x28002101
	.word	0x2103D000
	.word	0x0076269C
	.word	0xE06619B8
	.word	0x21BE68F8
	.word	0x184000C9
	.word	0x18B94A09
	.word	0x00896809
	.word	0x4B0819C9
	.word	0x680918C9
	.word	0xFF02F7A0
	.word	0x2C001C04
	.word	0xF02FD056
	.word	0x2801F909
	.word	0x2102D806
	.word	0x0000E014
	.word	0x00003B2C
	.word	0x00003AEC
	.word	0xF02E1C20
	.word	0x0600FCBB
	.word	0xD0012800
	.word	0xE0072103
	.word	0xF02E1C20
	.word	0x0600FE85
	.word	0x28002101
	.word	0x2104D000
	.word	0x0064249C
	.word	0xE0361938
	.word	0x25BE68F8
	.word	0x194000ED
	.word	0x19B94E09
	.word	0x00896809
	.word	0x4A0819C9
	.word	0x68091889
	.word	0xFEE6F7A0
	.word	0x2C001C04
	.word	0xF02FD026
	.word	0x2800F97F
	.word	0x2102D106
	.word	0x0000E01C
	.word	0x00003B2C
	.word	0x00003AEC
	.word	0xF02E1C20
	.word	0x0600FC8B
	.word	0xD0012800
	.word	0xE00F2103
	.word	0xF02E1C20
	.word	0x0600FE55
	.word	0xD0012800
	.word	0xE0072104
	.word	0xF02F1C20
	.word	0x0600F975
	.word	0x28002101
	.word	0x2105D000
	.word	0x005B239C
	.word	0x600118F8
	.word	0x0064249A
	.word	0xF7E41938
	.word	0x4D02FA3F
	.word	0x20011979
	.word	0x0000E2B5
	.word	0x00003BF4
	.word	0xF79C1C38
	.word	0x2102F92B
	.word	0x28004008
	.word	0xE2ABD100
	.word	0x0076269A
	.word	0xF7E419B8
	.word	0x4802FA2B
	.word	0x20041839
	.word	0x0000E2A1
	.word	0x00003BF4
	.word	0x29034641
	.word	0xE29BD000
	.word	0x0052229C
	.word	0x680018B8
	.word	0xD9002805
	.word	0x0080E294
	.word	0x18404901
	.word	0x46876800
	.word	0x0806C6C4
	.word	0x0806CBE0
	.word	0x0806C6DC
	.word	0x0806C764
	.word	0x0806C7BC
	.word	0x0806C814
	.word	0x0806C850
	.word	0x2C01693C
	.word	0x2C01D014
	.word	0x2C00DC02
	.word	0xE02FD003
	.word	0xD0212C02
	.word	0x239AE02C
	.word	0x18F8005B
	.word	0x4A024901
	.word	0xE00C4B02
	.word	0x080FB27C
	.word	0x080FB294
	.word	0x080FB29C
	.word	0x0064249A
	.word	0x49051938
	.word	0x4B064A05
	.word	0x94002400
	.word	0x94029401
	.word	0xFA4CF7E4
	.word	0x0000E012
	.word	0x080FB2A4
	.word	0x080FB294
	.word	0x080FB29C
	.word	0x006D259A
	.word	0x49061978
	.word	0x4B074A06
	.word	0x94002400
	.word	0x94029401
	.word	0xFA38F7E4
	.word	0x19B94E04
	.word	0xE2442003
	.word	0x080FB2BC
	.word	0x080FB294
	.word	0x080FB29C
	.word	0x00003BF4
	.word	0x28016938
	.word	0x2801D010
	.word	0x2800DC02
	.word	0xE01BD003
	.word	0xD0132802
	.word	0x219AE018
	.word	0x18780049
	.word	0xF7E44901
	.word	0xE011F9C9
	.word	0x080FB2D4
	.word	0x0052229A
	.word	0x490218B8
	.word	0xF9C0F7E4
	.word	0x0000E008
	.word	0x080FB308
	.word	0x005B239A
	.word	0x490318F8
	.word	0xF9B6F7E4
	.word	0x19394C02
	.word	0xE2142002
	.word	0x080FB338
	.word	0x00003BF4
	.word	0x28016938
	.word	0x2801D010
	.word	0x2800DC02
	.word	0xE01BD003
	.word	0xD0132802
	.word	0x259AE018
	.word	0x1978006D
	.word	0xF7E44901
	.word	0xE011F99D
	.word	0x080FB368
	.word	0x0076269A
	.word	0x490219B8
	.word	0xF994F7E4
	.word	0x0000E008
	.word	0x080FB39C
	.word	0x0049219A
	.word	0x49031878
	.word	0xF98AF7E4
	.word	0x18B94A02
	.word	0xE1E82002
	.word	0x080FB3CC
	.word	0x00003BF4
	.word	0x28016938
	.word	0x2802D002
	.word	0xE00FD00A
	.word	0x005B239A
	.word	0x490218F8
	.word	0xF976F7E4
	.word	0x0000E008
	.word	0x080FB3FC
	.word	0x0064249A
	.word	0x49031938
	.word	0xF96CF7E4
	.word	0x19794D02
	.word	0xE1CA2002
	.word	0x080FB42C
	.word	0x00003BF4
	.word	0x0076269A
	.word	0x490319B8
	.word	0xF95EF7E4
	.word	0x18394802
	.word	0xE1BC2002
	.word	0x080FB45C
	.word	0x00003BF4
	.word	0x29034641
	.word	0xE1B5D000
	.word	0x0052229C
	.word	0x210018B8
	.word	0x4B046001
	.word	0x600118F8
	.word	0x0064249A
	.word	0xF7E41938
	.word	0xE1A7F939
	.word	0x00003BF4
	.word	0x2D034645
	.word	0xE1A1D000
	.word	0x28016938
	.word	0x2801D02A
	.word	0x2800DC02
	.word	0xE199D003
	.word	0xD0472802
	.word	0x269AE196
	.word	0x19BC0076
	.word	0xF7E41C20
	.word	0x2801F95F
	.word	0x2802D002
	.word	0xE18BD00C
	.word	0x1C204903
	.word	0xF924F7E4
	.word	0x18394802
	.word	0xE1822008
	.word	0x080FB490
	.word	0x00003BF4
	.word	0x1C204903
	.word	0xF918F7E4
	.word	0x18B94A02
	.word	0xE1762006
	.word	0x080FB4BC
	.word	0x00003BF4
	.word	0x005B239A
	.word	0x1C2018FC
	.word	0xF93CF7E4
	.word	0xD0022801
	.word	0xD00D2802
	.word	0x4904E168
	.word	0xF7E41C20
	.word	0x4C03F901
	.word	0x20081939
	.word	0x0000E15F
	.word	0x080FB4E4
	.word	0x00003BF4
	.word	0x1C204903
	.word	0xF8F4F7E4
	.word	0x19794D02
	.word	0xE1522006
	.size func_0806C28E, .-func_0806C28E

@ ------------------------------------------------------------
@ func_0806C938  @ ROM 0x06C938  (46 bytes, 21 ins)
@   refs: 0x080FB53C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806C938
	.type func_0806C938, %function
func_0806C938:
	push	{r4, lr}
	lsrs	r7, r1, #0x20
	subs	r3, #0xf4
	movs	r0, r0
	movs	r6, #0x9a
	lsls	r6, r6, #1
	adds	r4, r7, r6
	adds	r0, r4, #0
	bl	func_08050B7C
	cmp	r0, #1
	beq	.L0806C956
	cmp	r0, #2
	beq	func_0806C970
	b	func_0806CBE0
.L0806C956:
	ldr	r1, [pc, #0x10]
	adds	r0, r4, #0
	bl	func_08050B18
	ldr	r0, [pc, #0xc]
	adds	r1, r7, r0
	movs	r0, #8
	b	func_0806CBDE
	.size func_0806C938, .-func_0806C938

@ ------------------------------------------------------------
@ func_0806C968  @ ROM 0x06C968  (24 bytes, 11 ins)
@   refs: 0x080FB568
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806C968
	.type func_0806C968, %function
func_0806C968:
	push	{r2, r3, r4, r5, lr}
	lsrs	r7, r1, #0x20
	subs	r3, #0xf4
	movs	r0, r0
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	bl	func_08050B18
	ldr	r2, [pc, #8]
	adds	r1, r7, r2
	movs	r0, #6
	b	func_0806CBDE
	.size func_0806C968, .-func_0806C968

@ ------------------------------------------------------------
@ func_0806C980  @ ROM 0x06C980  (68 bytes, 33 ins)
@   refs: 0x080FB294, 0x080FB29C, 0x080FB594
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806C980
	.type func_0806C980, %function
func_0806C980:
	push	{r3, r5, r6, lr}
	lsrs	r7, r1, #0x20
	subs	r3, #0xf4
	movs	r0, r0
	mov	r3, r8
	cmp	r3, #3
	beq	.L0806C990
	b	func_0806CBE0
.L0806C990:
	ldr	r4, [r7, #0x10]
	cmp	r4, #1
	beq	func_0806C9D4
	cmp	r4, #1
	bgt	.L0806C9A0
	cmp	r4, #0
	beq	.L0806C9A6
	b	func_0806CBE0
.L0806C9A0:
	cmp	r4, #2
	beq	func_0806CA04
	b	func_0806CBE0
.L0806C9A6:
	movs	r5, #0x9a
	lsls	r5, r5, #1
	adds	r0, r7, r5
	ldr	r1, [pc, #0x14]
	ldr	r2, [pc, #0x18]
	ldr	r3, [pc, #0x18]
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	bl	func_08050BBC
	ldr	r6, [pc, #0x10]
	adds	r1, r7, r6
	movs	r0, #5
	b	func_0806CBDE
	.size func_0806C980, .-func_0806C980

@ ------------------------------------------------------------
@ func_0806C9C4  @ ROM 0x06C9C4  (48 bytes, 23 ins)
@   refs: 0x080FB294, 0x080FB29C, 0x080FB5B0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806C9C4
	.type func_0806C9C4, %function
func_0806C9C4:
	push	{r2, r4, r7, lr}
	lsrs	r7, r1, #0x20
	uxth	r4, r2
	lsrs	r7, r1, #0x20
	uxth	r4, r3
	lsrs	r7, r1, #0x20
	subs	r3, #0xf4
	movs	r0, r0
	movs	r1, #0x9a
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [pc, #0x18]
	ldr	r2, [pc, #0x18]
	ldr	r3, [pc, #0x1c]
	movs	r4, #0
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	bl	func_08050BBC
	ldr	r2, [pc, #0x10]
	adds	r1, r7, r2
	movs	r0, #5
	b	func_0806CBDE
	.size func_0806C9C4, .-func_0806C9C4

@ ------------------------------------------------------------
@ func_0806C9F4  @ ROM 0x06C9F4  (48 bytes, 23 ins)
@   refs: 0x080FB294, 0x080FB29C, 0x080FB5B0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806C9F4
	.type func_0806C9F4, %function
func_0806C9F4:
	push	{r4, r5, r7, lr}
	lsrs	r7, r1, #0x20
	uxth	r4, r2
	lsrs	r7, r1, #0x20
	uxth	r4, r3
	lsrs	r7, r1, #0x20
	subs	r3, #0xf4
	movs	r0, r0
	movs	r3, #0x9a
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r1, [pc, #0x18]
	ldr	r2, [pc, #0x18]
	ldr	r3, [pc, #0x1c]
	movs	r4, #0
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	bl	func_08050BBC
	ldr	r4, [pc, #0x10]
	adds	r1, r7, r4
	movs	r0, #5
	b	func_0806CBDE
	.size func_0806C9F4, .-func_0806C9F4

@ ------------------------------------------------------------
@ func_0806CA24  @ ROM 0x06CA24  (84 bytes, 40 ins)
@   refs: 0x080FB5C4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806CA24
	.type func_0806CA24, %function
func_0806CA24:
	push	{r4, r5, r7, lr}
	lsrs	r7, r1, #0x20
	uxth	r4, r2
	lsrs	r7, r1, #0x20
	uxth	r4, r3
	lsrs	r7, r1, #0x20
	subs	r3, #0xf4
	movs	r0, r0
	mov	r5, r8
	cmp	r5, #3
	beq	.L0806CA3C
	b	func_0806CBE0
.L0806CA3C:
	ldr	r0, [r7, #0x10]
	cmp	r0, #1
	beq	func_0806CA98
	cmp	r0, #1
	bgt	.L0806CA4C
	cmp	r0, #0
	beq	.L0806CA52
	b	func_0806CBE0
.L0806CA4C:
	cmp	r0, #2
	beq	func_0806CAE0
	b	func_0806CBE0
.L0806CA52:
	movs	r6, #0x9a
	lsls	r6, r6, #1
	adds	r4, r7, r6
	adds	r0, r4, #0
	bl	func_08050B7C
	cmp	r0, #1
	beq	.L0806CA68
	cmp	r0, #2
	beq	func_0806CA80
	b	func_0806CBE0
.L0806CA68:
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	bl	func_08050B18
	ldr	r0, [pc, #8]
	adds	r1, r7, r0
	movs	r0, #7
	b	func_0806CBDE
	.size func_0806CA24, .-func_0806CA24

@ ------------------------------------------------------------
@ func_0806CA78  @ ROM 0x06CA78  (24 bytes, 11 ins)
@   refs: 0x080FB4BC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806CA78
	.type func_0806CA78, %function
func_0806CA78:
	push	{r2, r6, r7, lr}
	lsrs	r7, r1, #0x20
	subs	r3, #0xf4
	movs	r0, r0
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	bl	func_08050B18
	ldr	r2, [pc, #8]
	adds	r1, r7, r2
	movs	r0, #6
	b	func_0806CBDE
	.word	0x080FB4BC
	.word	0x00003BF4
	.word	0x005B239A
	.word	0x1C2018FC
	.word	0xF86CF7E4
	.word	0xD0022801
	.word	0xD00D2802
	.word	0x4904E098
	.word	0xF7E41C20
	.word	0x4C03F831
	.word	0x20071939
	.word	0x0000E08F
	.size func_0806CA78, .-func_0806CA78

@ ------------------------------------------------------------
@ func_0806CAC0  @ ROM 0x06CAC0  (24 bytes, 11 ins)
@   refs: 0x080FB510
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806CAC0
	.type func_0806CAC0, %function
func_0806CAC0:
	push	{r4, r5, r6, r7, lr}
	lsrs	r7, r1, #0x20
	subs	r3, #0xf4
	movs	r0, r0
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	bl	func_08050B18
	ldr	r5, [pc, #8]
	adds	r1, r7, r5
	movs	r0, #6
	b	func_0806CBDE
	.size func_0806CAC0, .-func_0806CAC0

@ ------------------------------------------------------------
@ func_0806CAD8  @ ROM 0x06CAD8  (46 bytes, 21 ins)
@   refs: 0x080FB5F0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806CAD8
	.type func_0806CAD8, %function
func_0806CAD8:
	push	{r4, lr}
	lsrs	r7, r1, #0x20
	subs	r3, #0xf4
	movs	r0, r0
	movs	r6, #0x9a
	lsls	r6, r6, #1
	adds	r4, r7, r6
	adds	r0, r4, #0
	bl	func_08050B7C
	cmp	r0, #1
	beq	.L0806CAF6
	cmp	r0, #2
	beq	func_0806CB10
	b	func_0806CBE0
.L0806CAF6:
	ldr	r1, [pc, #0x10]
	adds	r0, r4, #0
	bl	func_08050B18
	ldr	r0, [pc, #0xc]
	adds	r1, r7, r0
	movs	r0, #7
	b	func_0806CBDE
	.size func_0806CAD8, .-func_0806CAD8

@ ------------------------------------------------------------
@ func_0806CB08  @ ROM 0x06CB08  (24 bytes, 11 ins)
@   refs: 0x080FB568
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806CB08
	.type func_0806CB08, %function
func_0806CB08:
	push	{r4, r5, r6, r7, lr}
	lsrs	r7, r1, #0x20
	subs	r3, #0xf4
	movs	r0, r0
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	bl	func_08050B18
	ldr	r2, [pc, #8]
	adds	r1, r7, r2
	movs	r0, #6
	b	func_0806CBDE
	.size func_0806CB08, .-func_0806CB08

@ ------------------------------------------------------------
@ func_0806CB20  @ ROM 0x06CB20  (2954 bytes, 1291 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806CB20
	.type func_0806CB20, %function
func_0806CB20:
	push	{r3, r5, r6, lr}
	lsrs	r7, r1, #0x20
	subs	r3, #0xf4
	movs	r0, r0
	mov	r3, r8
	cmp	r3, #3
	bne	.L0806CBE0
	ldr	r4, [pc, #0x14]
	adds	r0, r7, r4
	movs	r1, #0
	str	r1, [r0]
	movs	r5, #0x9a
	lsls	r5, r5, #1
	adds	r0, r7, r5
	bl	func_08050B00
	b	.L0806CBE0
	.word	0x3BF40000
	.word	0x46460000
	.word	0xD1482E03
	.word	0x18394810
	.word	0x60082009
	.word	0x0049219A
	.word	0xF7E31878
	.word	0x6938FFD0
	.word	0x20016178
	.word	0x61B84240
	.word	0x92A72201
	.word	0x68189BC0
	.word	0x300C4908
	.word	0xF79C2301
	.word	0x1C38FC02
	.word	0xFEE3F79B
	.word	0x9CC06882
	.word	0x69126821
	.word	0xFA9FF066
	.word	0x3BF4E027
	.word	0x08890000
	.word	0x46450000
	.word	0xD1202D03
	.word	0x61786938
	.word	0x19B84E1D
	.word	0x00806800
	.word	0x491B19C0
	.word	0x68001840
	.word	0x220161B8
	.word	0x9BC092A7
	.word	0x49186818
	.word	0x2301300C
	.word	0xFBDDF79C
	.word	0xF79B1C38
	.word	0x6882FEBE
	.word	0x68219CC0
	.word	0xF0666912
	.word	0x4D12FA7A
	.word	0x20091979
	.byte	0x08
	.byte	0x60
.L0806CBE0:
	add	r1, sp, #0xfc
	movs	r3, #0
	movs	r0, #0
	strh	r0, [r1]
	strh	r0, [r1, #2]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	str	r0, [r1, #0xc]
	strb	r3, [r1, #0x10]
	strb	r3, [r1, #0x11]
	str	r0, [r1, #0x14]
	strb	r3, [r1, #0x18]
	movs	r6, #0x20
	ldrsh	r2, [r7, r6]
	ldr	r0, [r7, #0x1c]
	movs	r4, #0xe
	ldrsh	r0, [r0, r4]
	subs	r0, #0xa0
	mov	sl, r1
	cmp	r2, r0
	blt	.L0806CC28
	adds	r0, r7, #0
	adds	r0, #0xf0
	strb	r3, [r0]
	str	r0, [sp, #0x33c]
	b	.L0806CC32
	.word	0x3B2C0000
	.word	0x3AEC0000
	.word	0x08890000
	.word	0x3BF40000
	.byte	0x00
	.byte	0x00
.L0806CC28:
	adds	r1, r7, #0
	adds	r1, #0xf0
	movs	r0, #1
	strb	r0, [r1]
	str	r1, [sp, #0x33c]
.L0806CC32:
	movs	r5, #0x20
	ldrsh	r1, [r7, r5]
	cmp	r1, #0
	bne	.L0806CC44
	adds	r0, r7, #0
	adds	r0, #0xb8
	strb	r1, [r0]
	str	r0, [sp, #0x328]
	b	.L0806CC4E
.L0806CC44:
	adds	r1, r7, #0
	adds	r1, #0xb8
	movs	r0, #1
	strb	r0, [r1]
	str	r1, [sp, #0x328]
.L0806CC4E:
	movs	r6, #0
	str	r6, [sp, #0x2a0]
	mov	r0, r8
	cmp	r0, #0
	bne	.L0806CC5C
	movs	r1, #1
	str	r1, [sp, #0x2a0]
.L0806CC5C:
	movs	r2, #0x96
	lsls	r2, r2, #1
	adds	r0, r7, r2
	ldrb	r0, [r0]
	ldr	r3, [pc, #0xf8]
	adds	r3, r7, r3
	str	r3, [sp, #0x2c8]
	ldr	r4, [pc, #0xf8]
	adds	r4, r7, r4
	str	r4, [sp, #0x2d4]
	cmp	r0, #0
	bne	.L0806CC76
	b	.L0806CE5C
.L0806CC76:
	ldr	r5, [sp, #0x2a0]
	cmp	r5, #0
	beq	.L0806CC82
	ldr	r0, [sp, #0x340]
	bl	func_0805E634
.L0806CC82:
	add	r6, sp, #0x118
	ldr	r0, [sp, #0x340]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x344]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	movs	r5, #0x88
	lsls	r5, r5, #1
	mov	r8, r5
	mov	r1, sl
	adds	r0, r7, r5
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0xf4
	ldrh	r0, [r0]
	mov	r4, sl
	strh	r0, [r4]
	adds	r0, r7, #0
	adds	r0, #0xf8
	ldr	r0, [r0]
	strh	r0, [r4, #2]
	movs	r4, #1
	movs	r5, #1
	mov	sb, r5
	mov	r1, sb
	mov	r0, sl
	strh	r1, [r0, #8]
	ldr	r2, [pc, #0x94]
	adds	r0, r7, r2
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r3, sl
	strh	r0, [r3, #4]
	ldr	r0, [pc, #0x88]
	adds	r5, r7, r0
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	mov	r1, sl
	strh	r0, [r1, #6]
	strb	r4, [r1, #0x18]
	adds	r0, r7, #0
	bl	func_08008928
	ldr	r1, [r6]
	movs	r2, #0
	cmp	r1, #0
	beq	.L0806CD02
	ldrh	r2, [r6, #4]
.L0806CD02:
	mov	r3, sl
	bl	func_0805E6E0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r6, r0, #0
	mov	r4, sp
	add	r4, r8
	adds	r4, #0x10
	ldr	r2, [r4]
	mov	r8, r2
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0806CD2E
	ldrh	r3, [r4, #4]
.L0806CD2E:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x3c]
	adds	r2, r2, r4
	add	r0, sp, #0xa4
	mov	r1, r8
	bl	func_08008F14
	ldr	r5, [sp, #0x308]
	str	r5, [sp, #0x2a4]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806CD74
	cmp	r1, #0
	beq	.L0806CD58
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806CD58:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806CE5C
	.word	0x00003924
	.word	0x00003A28
	.word	0x00003B38
	.word	0x00003B30
	.word	0x06010000
.L0806CD74:
	mov	r8, r1
	add	r1, sp, #0x218
	mov	r5, sb
	str	r5, [r1]
	ldr	r0, [r6]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x214
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x214
	cmp	r4, r0
	bhs	.L0806CD94
	adds	r1, r2, #0
.L0806CD94:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806CDB2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806CDB6
	mov	r0, sb
	bl	func_080D3378
	b	.L0806CDB6
.L0806CDB2:
	movs	r0, #0
	mov	sb, r0
.L0806CDB6:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r2, [r6]
	mov	ip, r5
	ldr	r3, [pc, #0x48]
	adds	r3, r7, r3
	str	r3, [sp, #0x2c8]
	ldr	r4, [pc, #0x44]
	adds	r4, r7, r4
	str	r4, [sp, #0x2d4]
	cmp	r2, r8
	beq	.L0806CDEA
.L0806CDCE:
	mov	r5, ip
	cmp	r5, #0
	beq	.L0806CDE0
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806CDE0:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L0806CDCE
.L0806CDEA:
	mov	r5, ip
	add	r0, sp, #0x218
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806CE10
	cmp	r5, #0
	beq	.L0806CE04
	adds	r0, r5, #0
	ldr	r1, [sp, #0x2a4]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806CE04:
	adds	r5, #0x10
	b	.L0806CE38
	.word	0x00003924
	.word	0x00003A28
.L0806CE10:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806CE36
.L0806CE18:
	cmp	r2, #0
	beq	.L0806CE28
	adds	r0, r2, #0
	ldr	r1, [sp, #0x2a4]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806CE28:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L0806CE18
.L0806CE36:
	adds	r5, r2, #0
.L0806CE38:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806CE48
.L0806CE42:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806CE42
.L0806CE48:
	cmp	r0, #0
	beq	.L0806CE50
	bl	func_080CFAE4
.L0806CE50:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r1, [sp, #0x3c0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806CE5C:
	ldr	r2, [sp, #0x328]
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L0806CE66
	b	.L0806D01C
.L0806CE66:
	ldr	r3, [sp, #0x2a0]
	cmp	r3, #0
	beq	.L0806CE72
	ldr	r0, [sp, #0x314]
	bl	func_0805E634
.L0806CE72:
	add	r4, sp, #0x118
	ldr	r5, [sp, #0x314]
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r6, [sp, #0x318]
	ldr	r0, [r6]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r1, sl
	adds	r0, r7, #0
	adds	r0, #0x9c
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r5, [sp, #0x304]
	ldrh	r0, [r5]
	mov	r6, sl
	strh	r0, [r6]
	ldr	r1, [sp, #0x30c]
	ldrh	r0, [r1]
	strh	r0, [r6, #2]
	movs	r2, #1
	mov	sb, r2
	mov	r3, sb
	strh	r3, [r6, #8]
	ldr	r5, [pc, #0x88]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r6, #4]
	movs	r6, #0xed
	lsls	r6, r6, #6
	adds	r5, r7, r6
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	mov	r1, sl
	strh	r0, [r1, #6]
	adds	r0, r7, #0
	bl	func_08008928
	ldr	r1, [r4]
	movs	r2, #0
	cmp	r1, #0
	beq	.L0806CEE4
	ldrh	r2, [r4, #4]
.L0806CEE4:
	mov	r3, sl
	bl	func_0805E6E0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r6, r0, #0
	add	r4, sp, #0x120
	ldr	r2, [r4]
	mov	r8, r2
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0806CF0C
	ldrh	r3, [r4, #4]
.L0806CF0C:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	add	r0, sp, #0xa4
	mov	r1, r8
	bl	func_08008F14
	ldr	r5, [sp, #0x308]
	str	r5, [sp, #0x2a8]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806CF48
	cmp	r1, #0
	beq	.L0806CF36
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806CF36:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806D01C
	.word	0x3B480000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L0806CF48:
	mov	r8, r1
	add	r1, sp, #0x220
	mov	r5, sb
	str	r5, [r1]
	ldr	r0, [r6]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x21c
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x21c
	cmp	r4, r0
	bhs	.L0806CF68
	adds	r1, r2, #0
.L0806CF68:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806CF86
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806CF8A
	mov	r0, sb
	bl	func_080D3378
	b	.L0806CF8A
.L0806CF86:
	movs	r0, #0
	mov	sb, r0
.L0806CF8A:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L0806CFB2
.L0806CF96:
	mov	r3, ip
	cmp	r3, #0
	beq	.L0806CFA8
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806CFA8:
	adds	r2, #0x10
	movs	r4, #0x10
	add	ip, r4
	cmp	r2, r8
	bne	.L0806CF96
.L0806CFB2:
	mov	r5, ip
	add	r0, sp, #0x220
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806CFD0
	cmp	r5, #0
	beq	.L0806CFCC
	adds	r0, r5, #0
	ldr	r1, [sp, #0x2a8]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806CFCC:
	adds	r5, #0x10
	b	.L0806CFF8
.L0806CFD0:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806CFF6
.L0806CFD8:
	cmp	r2, #0
	beq	.L0806CFE8
	adds	r0, r2, #0
	ldr	r1, [sp, #0x2a8]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806CFE8:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L0806CFD8
.L0806CFF6:
	adds	r5, r2, #0
.L0806CFF8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806D008
.L0806D002:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806D002
.L0806D008:
	cmp	r0, #0
	beq	.L0806D010
	bl	func_080CFAE4
.L0806D010:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r1, [sp, #0x3c0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806D01C:
	ldr	r2, [sp, #0x33c]
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L0806D026
	b	.L0806D1DC
.L0806D026:
	adds	r4, r7, #0
	adds	r4, #0xc0
	ldr	r3, [sp, #0x2a0]
	cmp	r3, #0
	beq	.L0806D036
	adds	r0, r4, #0
	bl	func_0805E634
.L0806D036:
	add	r6, sp, #0x118
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	adds	r0, r7, #0
	adds	r0, #0xc4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r4, sl
	adds	r1, r4, #0
	adds	r0, r7, #0
	adds	r0, #0xd4
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r5, [sp, #0x32c]
	ldrh	r0, [r5]
	strh	r0, [r4]
	ldr	r1, [sp, #0x334]
	ldrh	r0, [r1]
	strh	r0, [r4, #2]
	movs	r2, #1
	mov	sb, r2
	mov	r3, sb
	strh	r3, [r4, #8]
	ldr	r5, [pc, #0x84]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	movs	r0, #0xed
	lsls	r0, r0, #6
	adds	r5, r7, r0
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	adds	r0, r7, #0
	bl	func_08008928
	ldr	r1, [r6]
	movs	r2, #0
	cmp	r1, #0
	beq	.L0806D0A6
	ldrh	r2, [r6, #4]
.L0806D0A6:
	mov	r3, sl
	bl	func_0805E6E0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r6, r0, #0
	add	r4, sp, #0x120
	ldr	r1, [r4]
	mov	r8, r1
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0806D0CE
	ldrh	r3, [r4, #4]
.L0806D0CE:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x30]
	adds	r2, r2, r4
	add	r0, sp, #0xa4
	mov	r1, r8
	bl	func_08008F14
	ldr	r5, [sp, #0x308]
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806D108
	cmp	r1, #0
	beq	.L0806D0F8
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D0F8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806D1DC
	.word	0x00003B48
	.word	0x06010000
.L0806D108:
	mov	r8, r1
	add	r1, sp, #0x228
	mov	r5, sb
	str	r5, [r1]
	ldr	r0, [r6]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x224
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x224
	cmp	r4, r0
	bhs	.L0806D128
	adds	r1, r2, #0
.L0806D128:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806D146
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806D14A
	mov	r0, sb
	bl	func_080D3378
	b	.L0806D14A
.L0806D146:
	movs	r0, #0
	mov	sb, r0
.L0806D14A:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L0806D172
.L0806D156:
	mov	r3, ip
	cmp	r3, #0
	beq	.L0806D168
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D168:
	adds	r2, #0x10
	movs	r4, #0x10
	add	ip, r4
	cmp	r2, r8
	bne	.L0806D156
.L0806D172:
	mov	r5, ip
	add	r0, sp, #0x228
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806D190
	cmp	r5, #0
	beq	.L0806D18C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D18C:
	adds	r5, #0x10
	b	.L0806D1B8
.L0806D190:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806D1B6
.L0806D198:
	cmp	r2, #0
	beq	.L0806D1A8
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D1A8:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L0806D198
.L0806D1B6:
	adds	r5, r2, #0
.L0806D1B8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806D1C8
.L0806D1C2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806D1C2
.L0806D1C8:
	cmp	r0, #0
	beq	.L0806D1D0
	bl	func_080CFAE4
.L0806D1D0:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r1, [sp, #0x3c0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806D1DC:
	movs	r2, #0
	mov	sb, r2
	ldr	r3, [sp, #0x2c8]
	movs	r4, #0
	ldrsh	r0, [r3, r4]
	adds	r0, #0x30
	movs	r5, #0x20
	ldrsh	r1, [r7, r5]
	cmp	r0, r1
	bge	.L0806D206
	adds	r2, r1, #0
	ldr	r6, [pc, #0xc0]
	adds	r1, r7, r6
.L0806D1F6:
	adds	r1, #0x10
	movs	r0, #1
	add	sb, r0
	movs	r3, #0
	ldrsh	r0, [r1, r3]
	adds	r0, #0x30
	cmp	r0, r2
	blt	.L0806D1F6
.L0806D206:
	movs	r4, #0
	str	r4, [sp, #0x2ac]
	ldr	r5, [pc, #0xac]
	adds	r0, r7, r5
	ldr	r0, [r0]
	cmp	sb, r0
	blo	.L0806D216
	b	.L0806D522
.L0806D216:
	adds	r6, r5, #0
	adds	r6, r7, r6
	str	r6, [sp, #0x2b0]
.L0806D21C:
	mov	r0, sb
	lsls	r1, r0, #4
	adds	r0, r1, #4
	ldr	r2, [sp, #0x2b0]
	adds	r5, r2, r0
	movs	r3, #0
	ldrsh	r2, [r5, r3]
	movs	r4, #0x20
	ldrsh	r0, [r7, r4]
	adds	r0, #0xa0
	mov	r6, sb
	adds	r6, #1
	str	r6, [sp, #0x2e8]
	str	r1, [sp, #0x2f0]
	cmp	r2, r0
	ble	.L0806D23E
	b	.L0806D514
.L0806D23E:
	ldr	r0, [sp, #0x2ac]
	lsls	r4, r0, #3
	adds	r0, r4, r7
	ldr	r1, [pc, #0x74]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	str	r0, [sp, #0x2b4]
	adds	r4, r4, r7
	ldr	r2, [pc, #0x6c]
	adds	r4, r4, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	str	r0, [sp, #0x2b8]
	adds	r0, r7, #0
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [r5, #8]
	ldr	r3, [sp, #0x2b4]
	lsls	r2, r3, #5
	ldr	r4, [pc, #0x54]
	adds	r2, r2, r4
	add	r0, sp, #0xa4
	movs	r3, #0x80
	bl	func_08008F14
	ldr	r5, [sp, #0x308]
	str	r5, [sp, #0x2bc]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806D2C8
	cmp	r1, #0
	beq	.L0806D296
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D296:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r5, [sp, #0x2b8]
	lsls	r5, r5, #5
	mov	sb, r5
	movs	r6, #0x8f
	lsls	r6, r6, #2
	add	r6, sp, r6
	str	r6, [sp, #0x398]
	ldr	r0, [sp, #0x2ac]
	adds	r0, #1
	str	r0, [sp, #0x2ec]
	b	.L0806D3AE
	.word	0x39240000
	.word	0x39200000
	.word	0x3B500000
	.word	0x3BA00000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L0806D2C8:
	mov	r8, r1
	movs	r0, #1
	add	r2, sp, #0x230
	str	r0, [r2]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x22c
	str	r4, [r0]
	ldr	r1, [r2]
	cmp	r4, r1
	bhs	.L0806D2E2
	adds	r0, r2, #0
.L0806D2E2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806D300
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L0806D304
	mov	r0, sl
	bl	func_080D3378
	b	.L0806D304
.L0806D300:
	movs	r0, #0
	mov	sl, r0
.L0806D304:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r2, [r6]
	mov	ip, r5
	mov	r1, sb
	adds	r1, #1
	str	r1, [sp, #0x2e8]
	ldr	r3, [sp, #0x2b8]
	lsls	r3, r3, #5
	mov	sb, r3
	movs	r4, #0x8f
	lsls	r4, r4, #2
	add	r4, sp, r4
	str	r4, [sp, #0x398]
	ldr	r5, [sp, #0x2ac]
	adds	r5, #1
	str	r5, [sp, #0x2ec]
	cmp	r2, r8
	beq	.L0806D344
.L0806D32A:
	mov	r0, ip
	cmp	r0, #0
	beq	.L0806D33A
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D33A:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L0806D32A
.L0806D344:
	mov	r5, ip
	add	r0, sp, #0x230
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806D362
	cmp	r5, #0
	beq	.L0806D35E
	adds	r0, r5, #0
	ldr	r1, [sp, #0x2bc]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D35E:
	adds	r5, #0x10
	b	.L0806D38A
.L0806D362:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806D388
.L0806D36A:
	cmp	r2, #0
	beq	.L0806D37A
	adds	r0, r2, #0
	ldr	r1, [sp, #0x2bc]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D37A:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L0806D36A
.L0806D388:
	adds	r5, r2, #0
.L0806D38A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806D39A
.L0806D394:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806D394
.L0806D39A:
	cmp	r0, #0
	beq	.L0806D3A2
	bl	func_080CFAE4
.L0806D3A2:
	ldr	r0, [sp, #0x3c0]
	add	r0, sl
	ldr	r1, [sp, #0x3c0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806D3AE:
	adds	r0, r7, #0
	bl	func_08008918
	ldr	r1, [sp, #0x2f0]
	adds	r1, #4
	ldr	r2, [sp, #0x2b0]
	adds	r1, r2, r1
	adds	r6, r0, #0
	ldr	r1, [r1, #0xc]
	ldr	r2, [pc, #0x2c]
	add	r2, sb
	add	r0, sp, #0xa4
	movs	r3, #0x20
	bl	func_08008F14
	ldr	r3, [sp, #0x308]
	mov	sl, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806D3F4
	cmp	r1, #0
	beq	.L0806D3E8
	adds	r0, r1, #0
	adds	r1, r3, #0
	ldm	r1!, {r2, r4, r5}
	stm	r0!, {r2, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D3E8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806D4C2
	.word	0x05000200
.L0806D3F4:
	mov	r8, r1
	movs	r0, #1
	add	r2, sp, #0x238
	str	r0, [r2]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x234
	str	r4, [r0]
	ldr	r1, [r2]
	cmp	r4, r1
	bhs	.L0806D40E
	adds	r0, r2, #0
.L0806D40E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806D42C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0806D430
	mov	r0, sb
	bl	func_080D3378
	b	.L0806D430
.L0806D42C:
	movs	r0, #0
	mov	sb, r0
.L0806D430:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L0806D458
.L0806D43C:
	mov	r3, ip
	cmp	r3, #0
	beq	.L0806D44E
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D44E:
	adds	r2, #0x10
	movs	r4, #0x10
	add	ip, r4
	cmp	r2, r8
	bne	.L0806D43C
.L0806D458:
	mov	r5, ip
	add	r0, sp, #0x238
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806D476
	cmp	r5, #0
	beq	.L0806D472
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D472:
	adds	r5, #0x10
	b	.L0806D49E
.L0806D476:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806D49C
.L0806D47E:
	cmp	r2, #0
	beq	.L0806D48E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D48E:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L0806D47E
.L0806D49C:
	adds	r5, r2, #0
.L0806D49E:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806D4AE
.L0806D4A8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806D4A8
.L0806D4AE:
	cmp	r0, #0
	beq	.L0806D4B6
	bl	func_080CFAE4
.L0806D4B6:
	ldr	r0, [sp, #0x3c0]
	add	r0, sb
	ldr	r1, [sp, #0x3c0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806D4C2:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r1, [sp, #0x2f0]
	adds	r1, #4
	ldr	r2, [sp, #0x2b0]
	adds	r1, r2, r1
	movs	r3, #0
	ldrsh	r2, [r1, r3]
	movs	r5, #0x20
	ldrsh	r0, [r7, r5]
	subs	r2, r2, r0
	ldr	r1, [r1, #4]
	ldr	r6, [sp, #0x2b8]
	str	r6, [sp]
	movs	r0, #1
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	movs	r0, #0
	str	r0, [sp, #0xc]
	ldr	r0, [sp, #0x398]
	ldr	r3, [sp, #0x2b4]
	bl	func_0804E8BC
	ldrb	r2, [r4]
	cmp	r2, #0x7f
	bhi	.L0806D510
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r4, r0
	add	r1, sp, #0x23c
	ldr	r1, [r1]
	str	r1, [r0]
	ldr	r3, [sp, #0x398]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r4]
.L0806D510:
	ldr	r4, [sp, #0x2ec]
	str	r4, [sp, #0x2ac]
.L0806D514:
	ldr	r5, [sp, #0x2e8]
	mov	sb, r5
	ldr	r6, [sp, #0x2b0]
	ldr	r0, [r6]
	cmp	sb, r0
	bhs	.L0806D522
	b	.L0806D21C
.L0806D522:
	movs	r0, #0
	mov	sb, r0
	ldr	r1, [sp, #0x2d4]
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	adds	r0, #0x30
	movs	r3, #0x20
	ldrsh	r1, [r7, r3]
	cmp	r0, r1
	bge	.L0806D54C
	adds	r2, r1, #0
	ldr	r4, [pc, #0x80]
	adds	r1, r7, r4
.L0806D53C:
	adds	r1, #0xc
	movs	r5, #1
	add	sb, r5
	movs	r6, #0
	ldrsh	r0, [r1, r6]
	adds	r0, #0x30
	cmp	r0, r2
	blt	.L0806D53C
.L0806D54C:
	ldr	r1, [pc, #0x70]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	sb, r0
	blo	.L0806D55A
	bl	func_0806C28E
.L0806D55A:
	adds	r2, r1, #0
	adds	r2, r7, r2
	str	r2, [sp, #0x2c0]
.L0806D560:
	mov	r3, sb
	lsls	r0, r3, #1
	add	r0, sb
	lsls	r0, r0, #2
	adds	r0, #4
	ldr	r5, [sp, #0x2c0]
	adds	r4, r5, r0
	movs	r6, #0
	ldrsh	r1, [r4, r6]
	movs	r2, #0x20
	ldrsh	r0, [r7, r2]
	adds	r0, #0xa0
	adds	r3, #1
	str	r3, [sp, #0x2e8]
	cmp	r1, r0
	ble	.L0806D582
	b	.L0806D698
.L0806D582:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [r4, #4]
	ldr	r2, [r4, #8]
	add	r0, sp, #0xa4
	movs	r3, #0xc0
	lsls	r3, r3, #2
	bl	func_08008F14
	ldr	r3, [sp, #0x308]
	str	r3, [sp, #0x2c4]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806D5C4
	cmp	r1, #0
	beq	.L0806D5B4
	adds	r0, r1, #0
	adds	r1, r3, #0
	ldm	r1!, {r2, r4, r5}
	stm	r0!, {r2, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D5B4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806D698
	.word	0x00003A28
	.word	0x00003A24
.L0806D5C4:
	mov	r8, r1
	movs	r0, #1
	add	r2, sp, #0x248
	str	r0, [r2]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x244
	str	r4, [r0]
	ldr	r1, [r2]
	cmp	r4, r1
	bhs	.L0806D5DE
	adds	r0, r2, #0
.L0806D5DE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806D5FC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L0806D600
	mov	r0, sl
	bl	func_080D3378
	b	.L0806D600
.L0806D5FC:
	movs	r0, #0
	mov	sl, r0
.L0806D600:
	adds	r5, r0, #0
	str	r5, [sp, #0x3c0]
	ldr	r2, [r6]
	mov	ip, r5
	mov	r3, sb
	adds	r3, #1
	str	r3, [sp, #0x2e8]
	cmp	r2, r8
	beq	.L0806D62E
.L0806D612:
	mov	r4, ip
	cmp	r4, #0
	beq	.L0806D624
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D624:
	adds	r2, #0x10
	movs	r5, #0x10
	add	ip, r5
	cmp	r2, r8
	bne	.L0806D612
.L0806D62E:
	mov	r5, ip
	add	r0, sp, #0x248
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806D64C
	cmp	r5, #0
	beq	.L0806D648
	adds	r0, r5, #0
	ldr	r1, [sp, #0x2c4]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D648:
	adds	r5, #0x10
	b	.L0806D674
.L0806D64C:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0806D672
.L0806D654:
	cmp	r2, #0
	beq	.L0806D664
	adds	r0, r2, #0
	ldr	r1, [sp, #0x2c4]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806D664:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L0806D654
.L0806D672:
	adds	r5, r2, #0
.L0806D674:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806D684
.L0806D67E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806D67E
.L0806D684:
	cmp	r0, #0
	beq	.L0806D68C
	bl	func_080CFAE4
.L0806D68C:
	ldr	r0, [sp, #0x3c0]
	add	r0, sl
	ldr	r1, [sp, #0x3c0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806D698:
	ldr	r2, [sp, #0x2e8]
	mov	sb, r2
	ldr	r3, [sp, #0x2c0]
	ldr	r0, [r3]
	cmp	sb, r0
	bhs	.L0806D6A6
	b	.L0806D560
.L0806D6A6:
	bl	func_0806C28E
	.size func_0806CB20, .-func_0806CB20

@ ------------------------------------------------------------
@ func_0806D6AA  @ ROM 0x06D6AA  (22 bytes, 11 ins)  [Stan: sub_0806D8B2 @ 0806D8B2]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806D6AA
	.type func_0806D6AA, %function
func_0806D6AA:
	ldr	r0, [sp, #0x24c]
	movs	r3, #0xf1
	lsls	r3, r3, #2
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0806D6AA, .-func_0806D6AA

@ ------------------------------------------------------------
@ func_0806D6C0  @ ROM 0x06D6C0  (70 bytes, 32 ins)  [Stan: func_0806D8C8 @ 0806D8C8]
@   refs: 0x080E6EE4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806D6C0
	.type func_0806D6C0, %function
func_0806D6C0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r7, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	adds	r6, r3, #0
	ldr	r0, [pc, #0x38]
	str	r0, [r7]
	ldr	r1, [r4]
	movs	r0, #0
	str	r0, [r4]
	str	r1, [sp]
	ldr	r0, [pc, #0x30]
	bl	func_080005D4
	mov	r1, sp
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_08069DA4
	str	r0, [r7, #4]
	ldr	r4, [r4]
	cmp	r4, #0
	beq	.L0806D6FC
	ldr	r0, [r4]
	ldr	r2, [r0, #8]
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_080D30CC
.L0806D6FC:
	adds	r0, r7, #0
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6EE4
	.word	0x00003BF8
	.size func_0806D6C0, .-func_0806D6C0

@ ------------------------------------------------------------
@ func_0806D710  @ ROM 0x06D710  (42 bytes, 19 ins)  [Stan: func_0806D918 @ 0806D918]
@   refs: 0x080E6EE4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806D710
	.type func_0806D710, %function
func_0806D710:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0806D72C
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0806D72C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6EE4
	.size func_0806D710, .-func_0806D710

@ ------------------------------------------------------------
@ func_0806D740  @ ROM 0x06D740  (58 bytes, 27 ins)  [Stan: func_0806D948 @ 0806D948]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806D740
	.type func_0806D740, %function
func_0806D740:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_0806A084
	ldr	r2, [sp]
	mov	r0, sp
	str	r0, [sp, #4]
	str	r2, [sp, #8]
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r1]
	str	r2, [r4]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L0806D770
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0806D770:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x698A6849
	.word	0x60016949
	.word	0x47706042
	.size func_0806D740, .-func_0806D740

@ ------------------------------------------------------------
@ func_0806D788  @ ROM 0x06D788  (418 bytes, 179 ins)  [Stan: func_0806D990 @ 0806D990]
@   refs: 0x080E6EF4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806D788
	.type func_0806D788, %function
func_0806D788:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	adds	r6, r1, #0
	add	r1, sp, #0x14
	movs	r0, #0x1e
	movs	r2, #1
	movs	r3, #0
	mov	r8, r3
	strh	r0, [r1]
	strh	r2, [r1, #2]
	adds	r0, r7, #0
	bl	func_080084E4
	ldr	r0, [pc, #0xfc]
	str	r0, [r7, #4]
	mov	r0, r8
	str	r0, [r7, #8]
	movs	r0, #4
	bl	func_080005D4
	adds	r5, r0, #0
	add	r0, sp, #0xc
	bl	func_08008364
	add	r4, sp, #0x10
	adds	r0, r4, #0
	bl	func_08007714
	ldr	r0, [r7, #8]
	str	r0, [sp]
	add	r1, sp, #0xc
	str	r1, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0
	movs	r2, #0x1f
	movs	r3, #0xf
	bl	func_08050A4C
	str	r0, [r7, #0xc]
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	adds	r0, r7, #0
	adds	r0, #0x10
	movs	r1, #1
	bl	func_08008B5C
	adds	r0, r7, #0
	adds	r0, #0x14
	movs	r1, #2
	bl	func_08008B5C
	adds	r4, r7, #0
	adds	r4, #0x18
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #7
	bl	func_08007B5C
	str	r0, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	lsls	r1, r6, #0x1e
	lsls	r6, r6, #0x19
	movs	r2, #0x9e
	lsls	r2, r2, #2
	adds	r4, r7, r2
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r4]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	lsrs	r2, r6, #0x1b
	cmp	r2, #0x1d
	bls	.L0806D870
	adds	r0, r2, #0
	movs	r1, #0x1e
	bl	func_080D0706
	adds	r2, r0, #0
.L0806D870:
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r1, [r4]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	movs	r3, #0x9f
	lsls	r3, r3, #2
	adds	r0, r7, r3
	mov	r1, r8
	strh	r1, [r0]
	ldr	r2, [pc, #0x1c]
	adds	r1, r7, r2
	movs	r0, #2
	strh	r0, [r1]
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1e
	lsrs	r1, r0, #0x1e
	cmp	r1, #1
	beq	.L0806D8C8
	cmp	r1, #1
	bgt	.L0806D8B0
	cmp	r1, #0
	beq	.L0806D8BA
	b	.L0806D8EE
	.word	0x080E6EF4
	.word	0x0000027E
.L0806D8B0:
	cmp	r1, #2
	beq	.L0806D8D8
	cmp	r1, #3
	beq	.L0806D8E8
	b	.L0806D8EE
.L0806D8BA:
	ldr	r3, [pc, #8]
	adds	r1, r7, r3
	movs	r0, #0
	strb	r0, [r1]
	b	.L0806D8EE
	.word	0x00000279
.L0806D8C8:
	ldr	r0, [pc, #8]
	adds	r1, r7, r0
	movs	r0, #1
	strb	r0, [r1]
	b	.L0806D8EE
	.word	0x02790000
	.byte	0x00
	.byte	0x00
.L0806D8D8:
	ldr	r2, [pc, #8]
	adds	r1, r7, r2
	movs	r0, #2
	strb	r0, [r1]
	b	.L0806D8EE
	.word	0x02790000
	.byte	0x00
	.byte	0x00
.L0806D8E8:
	ldr	r3, [pc, #0x40]
	adds	r0, r7, r3
	strb	r1, [r0]
.L0806D8EE:
	movs	r1, #0x9e
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	ldr	r2, [pc, #0x30]
	adds	r1, r7, r2
	movs	r2, #0
	strb	r0, [r1]
	ldr	r3, [pc, #0x24]
	adds	r0, r7, r3
	ldrb	r1, [r0]
	adds	r0, r7, #0
	adds	r0, #0x38
	strb	r1, [r0]
	adds	r0, #1
	strb	r2, [r0]
	adds	r0, #1
	strb	r2, [r0]
	adds	r0, #0xa
	strb	r2, [r0]
	adds	r0, r7, #0
	add	sp, #0x18
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000279
	.word	0x0000027A
	.size func_0806D788, .-func_0806D788

@ ------------------------------------------------------------
@ func_0806D934  @ ROM 0x06D934  (606 bytes, 118 ins)  [Stan: func_0806DB38 @ 0806DB38]
@   refs: 0x0806D9F0, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806D934
	.type func_0806D934, %function
func_0806D934:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	mov	sl, r0
	adds	r5, r1, #0
	adds	r0, r5, #0
	bl	func_0800872C
	adds	r0, r5, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x70]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xc
	bl	func_08009308
	str	r4, [sp, #4]
	adds	r0, r5, #0
	bl	func_0806DFAC
	adds	r0, r5, #0
	bl	func_0806E1B0
	adds	r0, r5, #0
	bl	func_0806E2F4
	ldr	r0, [sp, #4]
	ldr	r1, [pc, #0x54]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r5, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r0, #0
	mov	r8, r0
	add	r1, sp, #8
	mov	sb, r1
	mov	r0, sp
	adds	r0, #0xc
	str	r0, [sp, #0x14]
.L0806D9BC:
	adds	r0, r5, #0
	bl	func_080087D0
	adds	r0, r5, #0
	bl	func_080088C0
	movs	r1, #0x9f
	lsls	r1, r1, #2
	adds	r0, r5, r1
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	cmp	r0, #4
	bls	.L0806D9D8
	b	.L0806DB34
.L0806D9D8:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x0806D9F0
	.word	0x0806DA04
	.word	0x0806DA1C
	.word	0x0806DA4C
	.word	0x0806DAF2
	.word	0x0806DB24
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0x1C29E090
	.word	0x20013144
	.word	0xE0797008
	.word	0xF0001C28
	.word	0x1C28F94B
	.word	0xF9F0F000
	.word	0xF0001C28
	.word	0x0600FA59
	.word	0xD0072800
	.word	0x18294802
	.word	0x80082000
	.word	0x0000E068
	.word	0x0000027E
	.word	0xF0001C28
	.word	0xE073FA8B
	.word	0x1868490C
	.word	0x5E402100
	.word	0xD16D2802
	.word	0x008921A0
	.word	0x21001868
	.word	0x28005E40
	.word	0x4907D13E
	.word	0x78001868
	.word	0x16000600
	.word	0xD00E2801
	.word	0xDC072801
	.word	0xD0082800
	.word	0x0000E00D
	.word	0x0000027E
	.word	0x00000279
	.word	0xD0042802
	.word	0x2200E005
	.word	0x2201E004
	.word	0x2202E002
	.word	0x2203E000
	.word	0x0080209E
	.word	0x490F182E
	.word	0x78001868
	.word	0x16000600
	.word	0x42642404
	.word	0x4314403C
	.word	0x291D1E41
	.word	0x1C08D904
	.word	0xF062211E
	.word	0x1C01FE22
	.word	0x4001201F
	.word	0x207D0089
	.word	0x40204240
	.word	0x1C074308
	.word	0x1C297030
	.word	0x20003144
	.word	0xE0177008
	.word	0x0000027A
	.word	0x0080209F
	.word	0x88081829
	.word	0x80083801
	.word	0x9801E020
	.word	0x300C490A
	.word	0x23012201
	.word	0xFC40F79B
	.word	0xF79A1C28
	.word	0x6882FF21
	.word	0x69129901
	.word	0xFADEF065
	.word	0x0080209F
	.word	0x88081829
	.word	0x80083001
	.word	0x0000E00A
	.word	0x00000889
	.word	0x68019801
	.word	0x43084248
	.word	0xDB012800
	.word	0x46882101
.L0806DB34:
	adds	r0, r5, #0
	bl	func_0806DB94
	adds	r0, r5, #0
	bl	func_0806E4C8
	mov	r0, r8
	cmp	r0, #0
	bne	.L0806DB48
	b	.L0806D9BC
.L0806DB48:
	movs	r0, #0
	str	r0, [sp, #8]
	mov	r1, sb
	str	r1, [sp, #0xc]
	ldr	r1, [sp, #0x14]
	str	r0, [r1, #4]
	mov	r1, sb
	str	r0, [r1]
	mov	r1, sl
	str	r0, [r1]
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L0806DB6E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0806DB6E:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L0806DB80
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0806DB80:
	mov	r0, sl
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0806D934, .-func_0806D934

@ ------------------------------------------------------------
@ func_0806DB94  @ ROM 0x06DB94  (278 bytes, 47 ins)  [Stan: func_0806DD9C @ 0806DD9C]
@   refs: 0x0806DBF4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806DB94
	.type func_0806DB94, %function
func_0806DB94:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	ldr	r0, [r7, #0xc]
	mov	sb, r0
	adds	r0, r7, #0
	bl	func_080088E4
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_08008928
	adds	r6, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	adds	r1, r7, #0
	adds	r1, #0x10
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bhi	.L0806DC9C
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0806DBF4
	.word	0x0806DC10
	.word	0x0806DC9C
	.word	0x0806DC9C
	.word	0x0806DC32
	.word	0x0806DC9C
	.word	0x0806DC9C
	.word	0x0806DC9C
	.word	0x187C4905
	.word	0x5E602100
	.word	0xD1072800
	.word	0xF7E268F8
	.word	0x2003FF63
	.word	0xE0398020
	.word	0x0000027E
	.word	0x80202002
	.word	0x4805E034
	.word	0x2100183D
	.word	0x28055E68
	.word	0x68F8D106
	.word	0xFF5EF7E2
	.word	0xE0282001
	.word	0x0000027E
	.word	0xD1152804
	.word	0xF7E268F8
	.word	0x1C01FF93
	.word	0x80282005
	.word	0xD1052901
	.word	0x008020A0
	.word	0x20001839
	.word	0xE0178008
	.word	0xD1152902
	.word	0x008020A0
	.word	0x20011839
	.word	0xE00F8008
	.word	0xD10D2803
	.word	0x20052400
	.word	0x68F88028
	.word	0x4A094908
	.word	0x94004B09
	.word	0x94029401
	.word	0xFF92F7E2
	.word	0x80282004
.L0806DC9C:
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FB624
	.word	0x080FB634
	.word	0x080FB63C
	.size func_0806DB94, .-func_0806DB94

@ ------------------------------------------------------------
@ func_0806DCB8  @ ROM 0x06DCB8  (336 bytes, 163 ins)  [Stan: func_0806DEC0 @ 0806DEC0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806DCB8
	.type func_0806DCB8, %function
func_0806DCB8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	bl	func_080088DC
	adds	r1, r0, #0
	movs	r0, #0x40
	ands	r0, r1
	cmp	r0, #0
	beq	.L0806DD12
	adds	r5, r4, #0
	adds	r5, #0x39
	movs	r0, #0
	ldrsb	r0, [r5, r0]
	cmp	r0, #0
	bne	.L0806DCD8
	b	.L0806DE02
.L0806DCD8:
	adds	r0, r4, #0
	adds	r0, #0x14
	movs	r1, #0xcb
	bl	func_08008B74
	ldrb	r0, [r5]
	movs	r1, #0
	ldrsb	r1, [r5, r1]
	cmp	r1, #1
	ble	.L0806DCF2
	subs	r0, #1
	strb	r0, [r5]
	b	.L0806DE02
.L0806DCF2:
	cmp	r1, #1
	beq	.L0806DCF8
	b	.L0806DE02
.L0806DCF8:
	adds	r0, r4, #0
	adds	r0, #0x38
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #1
	ble	.L0806DD0C
	movs	r0, #4
	strb	r0, [r5]
	b	.L0806DE02
.L0806DD0C:
	movs	r0, #5
	strb	r0, [r5]
	b	.L0806DE02
.L0806DD12:
	movs	r0, #0x80
	ands	r0, r1
	cmp	r0, #0
	beq	.L0806DD56
	adds	r5, r4, #0
	adds	r5, #0x39
	movs	r0, #0
	ldrsb	r0, [r5, r0]
	cmp	r0, #0
	beq	.L0806DE02
	adds	r0, r4, #0
	adds	r0, #0x14
	movs	r1, #0xcb
	bl	func_08008B74
	ldrb	r0, [r5]
	adds	r0, #1
	strb	r0, [r5]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #6
	beq	.L0806DD50
	cmp	r0, #5
	bne	.L0806DE02
	adds	r0, r4, #0
	adds	r0, #0x38
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #1
	ble	.L0806DE02
.L0806DD50:
	movs	r0, #1
	strb	r0, [r5]
	b	.L0806DE02
.L0806DD56:
	movs	r0, #0x20
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r5, r0, #0x18
	cmp	r5, #0
	beq	.L0806DDB0
	adds	r0, r4, #0
	adds	r0, #0x14
	movs	r1, #0xcb
	bl	func_08008B74
	adds	r3, r4, #0
	adds	r3, #0x38
	ldrb	r0, [r3]
	subs	r1, r0, #1
	strb	r1, [r3]
	adds	r2, r4, #0
	adds	r2, #0x39
	ldrb	r4, [r2]
	movs	r0, #0
	ldrsb	r0, [r2, r0]
	cmp	r0, #0
	bne	.L0806DD90
	lsls	r0, r1, #0x18
	cmp	r0, #0
	bge	.L0806DE02
	movs	r0, #3
	strb	r0, [r3]
	b	.L0806DE02
.L0806DD90:
	lsls	r0, r1, #0x18
	cmp	r0, #0
	bge	.L0806DE02
	subs	r0, r4, #1
	strb	r0, [r2]
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bgt	.L0806DDAA
	movs	r0, #5
	strb	r0, [r2]
	movs	r0, #1
	strb	r0, [r3]
	b	.L0806DE02
.L0806DDAA:
	movs	r0, #6
	strb	r0, [r3]
	b	.L0806DE02
.L0806DDB0:
	movs	r0, #0x10
	ands	r0, r1
	cmp	r0, #0
	beq	.L0806DE02
	adds	r0, r4, #0
	adds	r0, #0x14
	movs	r1, #0xcb
	bl	func_08008B74
	adds	r3, r4, #0
	adds	r3, #0x38
	ldrb	r0, [r3]
	adds	r0, #1
	strb	r0, [r3]
	adds	r2, r4, #0
	adds	r2, #0x39
	ldrb	r4, [r2]
	movs	r1, #0
	ldrsb	r1, [r2, r1]
	cmp	r1, #0
	bne	.L0806DDE4
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #3
	ble	.L0806DE02
	b	.L0806DE00
.L0806DDE4:
	cmp	r1, #5
	bne	.L0806DDF4
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #1
	ble	.L0806DE02
	movs	r0, #1
	b	.L0806DDFE
.L0806DDF4:
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #6
	ble	.L0806DE02
	adds	r0, r4, #1
.L0806DDFE:
	strb	r0, [r2]
.L0806DE00:
	strb	r5, [r3]
.L0806DE02:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x1C05B5F0
	.word	0x78003038
	.word	0x16000600
	.word	0x00400141
	.word	0x18093002
	.word	0x1C104A0B
	.word	0x8FEA4001
	.word	0x4010480A
	.word	0x87E84308
	.word	0x31391C29
	.word	0x56082000
	.word	0xDD0D2800
	.word	0x00C13801
	.word	0x00491809
	.word	0x1C283140
	.word	0x7001303C
	.word	0x0000E008
	.word	0x000001FF
	.word	0xFFFFFE00
	.word	0x313C1C29
	.word	0x70082028
	.word	0x31391C29
	.word	0x56082000
	.word	0xD10F2800
	.word	0x32381C2A
	.word	0x4B057811
	.word	0x700118E8
	.word	0x56102000
	.word	0x1C29300A
	.word	0x8008314A
	.word	0x0000E028
	.word	0x00000279
	.word	0x32381C2A
	.word	0x06097809
	.word	0x39011609
	.word	0x1A4000C8
	.word	0x18807812
	.word	0x4A0F3001
	.word	0x700818A9
	.word	0x570C2400
	.word	0x210A1C20
	.word	0xFBECF062
	.word	0x16060600
	.word	0x210A1C20
	.word	0xFBE2F062
	.word	0x16000600
	.word	0x21141C07
	.word	0xD0002800
	.word	0x1C281C39
	.word	0x80013052
	.word	0x80063008
	.word	0xBC01BCF0
	.word	0x00004700
	.word	0x0000027A
	.size func_0806DCB8, .-func_0806DCB8

@ ------------------------------------------------------------
@ func_0806DEE0  @ ROM 0x06DEE0  (126 bytes, 55 ins)  [Stan: func_0806E164 @ 0806E164]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806DEE0
	.type func_0806DEE0, %function
func_0806DEE0:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	movs	r7, #0
	movs	r5, #0
	bl	func_080088DC
	movs	r1, #1
	ands	r0, r1
	cmp	r0, #0
	bne	.L0806DF02
	adds	r0, r4, #0
	bl	func_080088DC
	movs	r1, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L0806DF04
.L0806DF02:
	movs	r5, #1
.L0806DF04:
	cmp	r5, #0
	beq	.L0806DF56
	adds	r0, r4, #0
	adds	r0, #0x14
	movs	r1, #0x6a
	bl	func_08008B74
	adds	r6, r4, #0
	adds	r6, #0x39
	movs	r0, #0
	ldrsb	r0, [r6, r0]
	cmp	r0, #0
	bne	.L0806DF54
	adds	r5, r4, #0
	adds	r5, #0x38
	ldrb	r0, [r5]
	adds	r1, r4, #0
	adds	r1, #0x3a
	strb	r0, [r1]
	ldr	r0, [pc, #0x24]
	adds	r4, r4, r0
	movs	r0, #0
	ldrsb	r0, [r4, r0]
	subs	r0, #1
	movs	r1, #7
	bl	func_080D0680
	adds	r0, #1
	strb	r0, [r6]
	movs	r0, #0
	ldrsb	r0, [r4, r0]
	subs	r0, #1
	movs	r1, #7
	bl	func_080D0688
	strb	r0, [r5]
	b	.L0806DF56
	.word	0x027A0000
	.byte	0x00
	.byte	0x00
.L0806DF54:
	movs	r7, #1
.L0806DF56:
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0806DEE0, .-func_0806DEE0

@ ------------------------------------------------------------
@ func_0806DF60  @ ROM 0x06DF60  (74 bytes, 35 ins)  [Stan: func_0806E1E8 @ 0806E1E8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806DF60
	.type func_0806DF60, %function
func_0806DF60:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	movs	r5, #0
	bl	func_080088DC
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L0806DFA2
	adds	r0, r4, #0
	adds	r0, #0x14
	movs	r1, #0x6c
	bl	func_08008B74
	adds	r2, r4, #0
	adds	r2, #0x39
	movs	r0, #0
	ldrsb	r0, [r2, r0]
	cmp	r0, #0
	ble	.L0806DFA0
	adds	r0, r4, #0
	adds	r0, #0x3a
	ldrb	r1, [r0]
	subs	r0, #2
	strb	r1, [r0]
	strb	r5, [r2]
	adds	r0, #0x1a
	movs	r1, #0x13
	strh	r1, [r0]
	adds	r0, #8
	strh	r1, [r0]
	b	.L0806DFA2
.L0806DFA0:
	movs	r5, #1
.L0806DFA2:
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0806DF60, .-func_0806DF60

@ ------------------------------------------------------------
@ func_0806DFAC  @ ROM 0x06DFAC  (456 bytes, 203 ins)  [Stan: func_0806E234 @ 0806E234]
@   refs: 0x080F97CC, 0x080F97D0, 0x080F97D4, 0x080FB644
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806DFAC
	.type func_0806DFAC, %function
func_0806DFAC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x98
	adds	r7, r0, #0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r4, #0
	strh	r4, [r1]
	strh	r4, [r0, #0x18]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1a]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1c]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	ldr	r1, [pc, #0x188]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r0, [pc, #0x17c]
	mov	r8, r0
	movs	r6, #0x80
	lsls	r6, r6, #4
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r6, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x170]
	mov	sb, r1
	adds	r0, r4, #0
	adds	r2, r6, #0
	bl	func_08008EC0
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r3, #0xc2
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r5, #0
	strh	r2, [r0]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x14c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	ldr	r0, [pc, #0x148]
	ldr	r0, [r0]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	ldr	r2, [pc, #0x144]
	ldr	r2, [r2]
	bl	func_08008E6C
	ldr	r0, [pc, #0x140]
	mov	r1, r8
	adds	r2, r6, #0
	bl	func_08008EC0
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x1c]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x1e]
	movs	r0, #3
	str	r0, [sp]
	str	r5, [sp, #4]
	str	r5, [sp, #8]
	mov	r0, sb
	movs	r1, #0
	movs	r2, #0
	movs	r3, #0x20
	bl	func_080510AC
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x18]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x1a]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x14]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x16]
	ldr	r0, [pc, #0xdc]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r0, [pc, #0xd4]
	movs	r1, #0xf8
	lsls	r1, r1, #2
	adds	r6, r1, #0
	strh	r6, [r0]
	adds	r0, #2
	strh	r5, [r0]
	adds	r0, #2
	ldr	r3, [pc, #0xc8]
	mov	r8, r3
	strh	r3, [r0]
	adds	r4, r7, #0
	adds	r4, #0x20
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r1, [pc, #0xb8]
	adds	r0, r0, r1
	strh	r6, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r3, [pc, #0xac]
	adds	r0, r0, r3
	strh	r5, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r1, [pc, #0xa0]
	adds	r0, r0, r1
	mov	r3, r8
	strh	r3, [r0]
	movs	r4, #0
	add	r5, sp, #0x94
	add	r0, sp, #0x14
	mov	sb, r0
	movs	r1, #1
	mov	sl, r1
	movs	r3, #2
	mov	r8, r3
	adds	r6, r5, #0
.L0806E11C:
	ldr	r1, [pc, #0x88]
	lsls	r0, r4, #1
	adds	r0, r0, r1
	ldrh	r1, [r0]
	mov	r0, r8
	strh	r0, [r6]
	strh	r0, [r5, #2]
	ldr	r0, [r6]
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	mov	r3, sl
	str	r3, [sp, #8]
	add	r1, sp, #0x14
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E3D4
	adds	r0, r7, #0
	adds	r0, #0x18
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r0, r4, #2
	adds	r1, r1, r0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0x58]
	adds	r1, r1, r0
	mov	r0, sb
	movs	r2, #0x80
	bl	func_08008E6C
	adds	r4, #1
	cmp	r4, #0x14
	ble	.L0806E11C
	add	sp, #0x98
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x06007FE0
	.word	0x0600E000
	.word	0x0600E800
	.word	0x00001C03
	.word	0x080F97CC
	.word	0x080F97D0
	.word	0x00030003
	.word	0x080F97D4
	.word	0x05000040
	.word	0x00004218
	.word	0x05000200
	.word	0x05000202
	.word	0x05000204
	.word	0x080FB644
	.word	0x06010000
	.size func_0806DFAC, .-func_0806DFAC

@ ------------------------------------------------------------
@ func_0806E1B0  @ ROM 0x06E1B0  (284 bytes, 135 ins)  [Stan: func_0806E43C @ 0806E43C]
@   refs: 0x080F97D4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E1B0
	.type func_0806E1B0, %function
func_0806E1B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	mov	r8, r0
	ldr	r0, [pc, #0x10c]
	ldr	r4, [r0]
	mov	r5, r8
	adds	r5, #0x30
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_080074C8
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0xfc]
	adds	r1, r1, r0
	adds	r0, r4, #0
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r1, [pc, #0xec]
	adds	r0, r0, r1
	ldr	r2, [pc, #0xec]
	adds	r1, r2, #0
	strh	r1, [r0]
	mov	r6, r8
	adds	r6, #0x3c
	movs	r0, #0
	adds	r1, r6, #0
	movs	r2, #8
	bl	func_08008EC0
	mov	r3, r8
	adds	r3, #0x3f
	ldrb	r2, [r3]
	movs	r1, #0x3f
	adds	r0, r1, #0
	ands	r0, r2
	movs	r2, #0x80
	orrs	r0, r2
	strb	r0, [r3]
	mov	r2, r8
	adds	r2, #0x3d
	ldrb	r0, [r2]
	ands	r1, r0
	movs	r0, #0x40
	orrs	r1, r0
	movs	r0, #0xd
	rsbs	r0, r0, #0
	ands	r1, r0
	movs	r0, #4
	orrs	r1, r0
	strb	r1, [r2]
	mov	r4, r8
	adds	r4, #0x28
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r3, r8
	adds	r3, #0x40
	ldr	r2, [pc, #0xa0]
	adds	r1, r2, #0
	ands	r0, r1
	ldrh	r2, [r3]
	ldr	r1, [pc, #0x9c]
	ands	r1, r2
	orrs	r1, r0
	strh	r1, [r3]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_080074C8
	mov	r3, r8
	adds	r3, #0x41
	lsls	r0, r0, #4
	ldrb	r2, [r3]
	movs	r1, #0xf
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0xc
	orrs	r1, r0
	strb	r1, [r3]
	movs	r7, #0
	mov	sl, r6
	movs	r0, #0x38
	add	r0, r8
	mov	sb, r0
.L0806E26E:
	movs	r5, #0
	adds	r6, r7, #1
.L0806E272:
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r0, r0, r7
	lsls	r0, r0, #5
	lsls	r1, r5, #2
	adds	r0, r0, r1
	ldr	r1, [pc, #0x60]
	adds	r0, r0, r1
	ldr	r1, [pc, #0x60]
	str	r1, [r0]
	adds	r5, #1
	cmp	r5, #7
	ble	.L0806E272
	adds	r7, r6, #0
	cmp	r7, #7
	ble	.L0806E26E
	mov	r2, sb
	movs	r0, #0
	ldrsb	r0, [r2, r0]
	lsls	r1, r0, #5
	lsls	r0, r0, #1
	adds	r0, #2
	adds	r1, r1, r0
	ldr	r2, [pc, #0x44]
	adds	r0, r2, #0
	ands	r1, r0
	mov	r0, r8
	ldrh	r2, [r0, #0x3e]
	ldr	r0, [pc, #0x40]
	ands	r0, r2
	orrs	r0, r1
	mov	r1, r8
	strh	r0, [r1, #0x3e]
	movs	r0, #0x28
	mov	r2, sl
	strb	r0, [r2]
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080F97D4
	.word	0x05000200
	.word	0x0500020E
	.word	0x0000027F
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x06010000
	.word	0x77777777
	.word	0x000001FF
	.word	0xFFFFFE00
	.size func_0806E1B0, .-func_0806E1B0

@ ------------------------------------------------------------
@ func_0806E2F4  @ ROM 0x06E2F4  (372 bytes, 172 ins)  [Stan: func_0806E578 @ 0806E578]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E2F4
	.type func_0806E2F4, %function
func_0806E2F4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	adds	r6, r0, #0
	ldr	r0, [pc, #0x164]
	adds	r1, r6, r0
	movs	r0, #0
	strh	r0, [r1]
	ldr	r1, [pc, #0x160]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	adds	r0, #0xa
	str	r0, [sp, #4]
	add	r4, sp, #4
	ldr	r2, [pc, #0x154]
	adds	r0, r6, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	movs	r1, #0xa
	bl	func_080D0680
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0806E334
	movs	r0, #0x14
.L0806E334:
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x138]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	movs	r1, #0xa
	bl	func_080D0688
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	str	r0, [sp, #0xc]
	ldr	r3, [sp, #4]
	movs	r4, #1
	str	r4, [sp]
	adds	r0, r6, #0
	movs	r1, #0x90
	movs	r2, #8
	bl	func_0806E474
	ldr	r3, [sp, #8]
	str	r4, [sp]
	adds	r0, r6, #0
	movs	r1, #0xc0
	movs	r2, #8
	bl	func_0806E474
	ldr	r3, [sp, #0xc]
	str	r4, [sp]
	adds	r0, r6, #0
	movs	r1, #0xd0
	movs	r2, #8
	bl	func_0806E474
	movs	r4, #0
	movs	r7, #1
	movs	r5, #0x50
.L0806E37E:
	adds	r3, r4, #0
	adds	r3, #0xe
	str	r7, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r2, #8
	bl	func_0806E474
	adds	r5, #0x10
	adds	r4, #1
	cmp	r4, #2
	ble	.L0806E37E
	movs	r4, #1
	str	r4, [sp]
	adds	r0, r6, #0
	movs	r1, #0xa0
	movs	r2, #8
	movs	r3, #0x11
	bl	func_0806E474
	str	r4, [sp]
	adds	r0, r6, #0
	movs	r1, #0xb0
	movs	r2, #8
	movs	r3, #0x12
	bl	func_0806E474
	str	r4, [sp]
	adds	r0, r6, #0
	movs	r1, #0xe0
	movs	r2, #8
	movs	r3, #0x10
	bl	func_0806E474
	movs	r4, #0
	movs	r5, #0x12
.L0806E3C6:
	adds	r3, r4, #0
	adds	r3, #0xa
	movs	r0, #3
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r2, #0x28
	bl	func_0806E474
	adds	r5, #0x22
	adds	r4, #1
	cmp	r4, #3
	ble	.L0806E3C6
	movs	r4, #1
	movs	r1, #0
.L0806E3E4:
	movs	r2, #0
	mov	sb, r2
	lsls	r0, r1, #3
	adds	r2, r1, #1
	mov	sl, r2
	adds	r0, r0, r1
	lsls	r5, r0, #1
	movs	r0, #0x12
	mov	r8, r0
	movs	r7, #2
.L0806E3F8:
	cmp	r4, #9
	bls	.L0806E41A
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_080D0692
	adds	r3, r0, #0
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	movs	r1, #3
	str	r1, [sp]
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r5, #0
	adds	r2, #0x40
	bl	func_0806E474
.L0806E41A:
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_080D0706
	adds	r3, r0, #0
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	movs	r2, #3
	str	r2, [sp]
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r5, #0
	adds	r2, #0x40
	bl	func_0806E474
	adds	r0, r4, #1
	lsls	r0, r0, #0x18
	lsrs	r4, r0, #0x18
	cmp	r4, #0x1e
	bhi	.L0806E452
	movs	r0, #0x22
	add	r8, r0
	adds	r7, #0x22
	movs	r1, #1
	add	sb, r1
	mov	r2, sb
	cmp	r2, #6
	ble	.L0806E3F8
.L0806E452:
	mov	r1, sl
	cmp	r1, #4
	ble	.L0806E3E4
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000276
	.word	0x00000279
	.word	0x0000027A
	.size func_0806E2F4, .-func_0806E2F4

@ ------------------------------------------------------------
@ func_0806E474  @ ROM 0x06E474  (78 bytes, 39 ins)  [Stan: func_0806E78C @ 0806E78C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E474
	.type func_0806E474, %function
func_0806E474:
	push	{r4, r5, r6, lr}
	mov	ip, r0
	ldr	r6, [sp, #0x10]
	ldr	r5, [pc, #0x48]
	add	r5, ip
	movs	r0, #0
	ldrsh	r4, [r5, r0]
	lsls	r4, r4, #3
	mov	r0, ip
	adds	r0, #0x46
	adds	r0, r0, r4
	strh	r1, [r0]
	movs	r0, #0
	ldrsh	r1, [r5, r0]
	lsls	r1, r1, #3
	mov	r0, ip
	adds	r0, #0x48
	adds	r0, r0, r1
	strh	r2, [r0]
	movs	r0, #0
	ldrsh	r1, [r5, r0]
	lsls	r1, r1, #3
	mov	r0, ip
	adds	r0, #0x4a
	adds	r0, r0, r1
	strh	r3, [r0]
	movs	r0, #0
	ldrsh	r1, [r5, r0]
	lsls	r1, r1, #3
	mov	r0, ip
	adds	r0, #0x4c
	adds	r0, r0, r1
	strh	r6, [r0]
	ldrh	r0, [r5]
	adds	r0, #1
	strh	r0, [r5]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00000276
	.size func_0806E474, .-func_0806E474

@ ------------------------------------------------------------
@ func_0806E4C8  @ ROM 0x06E4C8  (302 bytes, 147 ins)  [Stan: func_0806E7E0 @ 0806E7E0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E4C8
	.type func_0806E4C8, %function
func_0806E4C8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r5, r0, #0
	ldr	r1, [pc, #0x128]
	ldr	r0, [sp]
	ands	r0, r1
	ldr	r1, [pc, #0x124]
	ands	r0, r1
	ldr	r1, [pc, #0x124]
	ands	r0, r1
	ldr	r1, [pc, #0x124]
	ands	r0, r1
	ldr	r1, [pc, #0x124]
	ands	r0, r1
	ldr	r1, [pc, #0x124]
	ands	r0, r1
	ldr	r1, [pc, #0x124]
	ands	r0, r1
	ldr	r1, [pc, #0x124]
	ands	r0, r1
	adds	r1, #1
	orrs	r0, r1
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r0, #0x20
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x10c]
	ldr	r1, [sp, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x108]
	ands	r1, r0
	str	r1, [sp, #4]
	movs	r1, #0x80
	lsls	r1, r1, #5
	ldr	r0, [sp]
	orrs	r0, r1
	str	r0, [sp]
	ldr	r1, [pc, #0xfc]
	adds	r0, r5, r1
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	subs	r7, r0, #1
	cmp	r7, #0
	blt	.L0806E5C0
	mov	r6, sp
.L0806E532:
	lsls	r4, r7, #3
	adds	r0, r5, #0
	adds	r0, #0x4c
	adds	r0, r0, r4
	ldrh	r1, [r0]
	movs	r0, #3
	ands	r1, r0
	lsls	r1, r1, #0xa
	ldr	r2, [pc, #0xb8]
	ldr	r0, [r6, #4]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r6, #4]
	adds	r0, r5, #0
	adds	r0, #0x46
	adds	r0, r0, r4
	movs	r1, #0
	ldrsh	r2, [r0, r1]
	ldr	r0, [pc, #0xcc]
	ands	r2, r0
	lsls	r2, r2, #0x10
	ldr	r0, [pc, #0xc8]
	ldr	r1, [sp]
	ands	r1, r0
	orrs	r1, r2
	adds	r0, r5, #0
	adds	r0, #0x48
	adds	r0, r0, r4
	ldrb	r2, [r0]
	ldr	r0, [pc, #0xbc]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp]
	adds	r0, r5, #0
	adds	r0, #0x18
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r5, #0
	adds	r1, #0x4a
	adds	r1, r1, r4
	movs	r2, #0
	ldrsh	r1, [r1, r2]
	lsls	r1, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x9c]
	ldr	r1, [r6, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r6, #4]
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L0806E5BA
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [sp]
	str	r0, [r1]
	ldrh	r0, [r6, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L0806E5BA:
	subs	r7, #1
	cmp	r7, #0
	bge	.L0806E532
.L0806E5C0:
	adds	r0, r5, #0
	adds	r0, #0x44
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0806E5EE
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L0806E5EE
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r1, [r5, #0x3c]
	str	r1, [r0]
	adds	r1, r5, #0
	adds	r1, #0x40
	ldrh	r1, [r1]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L0806E5EE:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFCFF
	.word	0xFFFFF3FF
	.word	0xFFFFDFFF
	.word	0xFFFF3FFF
	.word	0xF1FFFFFF
	.word	0xEFFFFFFF
	.word	0xDFFFFFFF
	.word	0x3FFFFFFF
	.word	0xFFFF0FFF
	.word	0x0000FFFF
	.word	0x00000276
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFF00
	.word	0xFFFFFC00
	.word	0x1C04B530
	.word	0x48071C0D
	.word	0x20A16020
	.word	0xF7910080
	.word	0x1C29FFC7
	.word	0xF89EF7FF
	.word	0x1C206060
	.word	0xBC02BC30
	.word	0x00004708
	.word	0x080E6F00
	.size func_0806E4C8, .-func_0806E4C8

@ ------------------------------------------------------------
@ func_0806E65C  @ ROM 0x06E65C  (42 bytes, 19 ins)  [Stan: func_0806EA00 @ 0806EA00]
@   refs: 0x080E6F00
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E65C
	.type func_0806E65C, %function
func_0806E65C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0806E678
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0806E678:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6F00
	.size func_0806E65C, .-func_0806E65C

@ ------------------------------------------------------------
@ func_0806E68C  @ ROM 0x06E68C  (58 bytes, 27 ins)  [Stan: func_0806EA30 @ 0806EA30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E68C
	.type func_0806E68C, %function
func_0806E68C:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_0806D934
	ldr	r2, [sp]
	mov	r0, sp
	str	r0, [sp, #4]
	str	r2, [sp, #8]
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r1]
	str	r2, [r4]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L0806E6BC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0806E6BC:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0806E68C, .-func_0806E68C

@ ------------------------------------------------------------
@ func_0806E6C8  @ ROM 0x06E6C8  (12 bytes, 6 ins)  [Stan: func_0806EA6C @ 0806EA6C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E6C8
	.type func_0806E6C8, %function
func_0806E6C8:
	ldr	r0, [r0, #4]
	movs	r1, #0x9e
	lsls	r1, r1, #2
	adds	r0, r0, r1
	ldrb	r0, [r0]
	bx	lr
	.size func_0806E6C8, .-func_0806E6C8

@ ------------------------------------------------------------
@ func_0806E6D4  @ ROM 0x06E6D4  (122 bytes, 48 ins)  [Stan: func_0806EA78 @ 0806EA78]
@   refs: 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E6D4
	.type func_0806E6D4, %function
func_0806E6D4:
	push	{r4, r5, lr}
	sub	sp, #0x14
	adds	r5, r0, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	adds	r0, r5, #0
	bl	func_08008920
	adds	r1, r0, #0
	add	r4, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #0xc]
	add	r0, sp, #0x10
	bl	func_08009308
	ldr	r1, [pc, #0x20]
	add	r0, sp, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r5, #0
	bl	func_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	func_080D30CC
	b	.L0806E734
	.word	0x080E4FC0
	.word	0x00000889
.L0806E728:
	adds	r0, r5, #0
	bl	func_0806FD9C
	adds	r0, r5, #0
	bl	func_080087D0
.L0806E734:
	ldr	r1, [sp, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0806E728
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080094C0
	add	sp, #0x14
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0806E6D4, .-func_0806E6D4

@ ------------------------------------------------------------
@ func_0806E750  @ ROM 0x06E750  (122 bytes, 48 ins)  [Stan: func_0806EAF4 @ 0806EAF4]
@   refs: 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E750
	.type func_0806E750, %function
func_0806E750:
	push	{r4, r5, lr}
	sub	sp, #0x14
	adds	r5, r0, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	adds	r0, r5, #0
	bl	func_08008920
	adds	r1, r0, #0
	add	r4, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #0xc]
	add	r0, sp, #0x10
	bl	func_08009308
	ldr	r1, [pc, #0x20]
	add	r0, sp, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r5, #0
	bl	func_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	func_080D30CC
	b	.L0806E7B0
	.word	0x080E4FC0
	.word	0x00000889
.L0806E7A4:
	adds	r0, r5, #0
	bl	func_0806FD9C
	adds	r0, r5, #0
	bl	func_080087D0
.L0806E7B0:
	ldr	r1, [sp, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0806E7A4
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080094C0
	add	sp, #0x14
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0806E750, .-func_0806E750

@ ------------------------------------------------------------
@ func_0806E7CC  @ ROM 0x06E7CC  (182 bytes, 87 ins)  [Stan: func_0806EB70 @ 0806EB70]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E7CC
	.type func_0806E7CC, %function
func_0806E7CC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x18
	mov	r8, r1
	adds	r5, r2, #0
	cmp	r5, #0
	beq	.L0806E876
	mov	r6, sp
	movs	r4, #0
	str	r4, [sp]
	str	r4, [sp, #4]
	add	r0, sp, #8
	str	r4, [r0, #4]
	movs	r0, #0xb0
	lsls	r0, r0, #5
	bl	func_080CFA7C
	adds	r1, r0, #0
	cmp	r1, #0
	bne	.L0806E800
	movs	r0, #0xb0
	lsls	r0, r0, #5
	bl	func_080D3378
	adds	r1, r0, #0
.L0806E800:
	str	r1, [sp]
	str	r1, [sp, #4]
	movs	r2, #0xb0
	lsls	r2, r2, #5
	adds	r0, r1, r2
	str	r0, [sp, #0xc]
	add	r0, sp, #0x14
	strh	r4, [r0]
	adds	r3, r0, #0
	movs	r2, #0xb0
	lsls	r2, r2, #4
.L0806E816:
	ldrh	r0, [r3]
	strh	r0, [r1]
	subs	r2, #1
	adds	r1, #2
	cmp	r2, #0
	bne	.L0806E816
	str	r1, [r6, #4]
	ldr	r1, [sp]
	adds	r0, r5, #0
	bl	func_080D07E4
	ldr	r3, [sp]
	movs	r1, #0
	mov	ip, r3
	movs	r7, #0x1f
.L0806E834:
	movs	r2, #0
	lsrs	r0, r1, #5
	adds	r6, r1, #1
	lsls	r5, r0, #1
	ands	r1, r7
	lsls	r0, r1, #6
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	adds	r4, r0, r1
.L0806E846:
	lsrs	r0, r2, #5
	adds	r0, r5, r0
	add	r0, r8
	lsls	r0, r0, #0xb
	adds	r0, r0, r4
	adds	r1, r2, #0
	ands	r1, r7
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldrh	r1, [r3]
	strh	r1, [r0]
	adds	r3, #2
	adds	r2, #1
	cmp	r2, #0x3f
	bls	.L0806E846
	adds	r1, r6, #0
	cmp	r1, #0x2b
	bls	.L0806E834
	mov	r2, ip
	cmp	r2, #0
	beq	.L0806E876
	mov	r0, ip
	bl	func_080CFAE4
.L0806E876:
	add	sp, #0x18
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0806E7CC, .-func_0806E7CC

@ ------------------------------------------------------------
@ func_0806E884  @ ROM 0x06E884  (106 bytes, 53 ins)  [Stan: func_0806EC28 @ 0806EC28]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E884
	.type func_0806E884, %function
func_0806E884:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	mov	sl, r1
	mov	sb, r2
	ldr	r0, [sp, #0x20]
	ldr	r1, [sp, #0x24]
	ldr	r4, [sp, #0x28]
	adds	r7, r2, r0
	adds	r1, r1, r3
	mov	r8, r1
	cmp	r3, r8
	bhs	.L0806E8E0
.L0806E8A2:
	mov	r2, sb
	adds	r0, r3, #1
	mov	ip, r0
	cmp	r2, r7
	bhs	.L0806E8DA
	lsrs	r0, r3, #5
	lsls	r5, r0, #1
	movs	r6, #0x1f
	ands	r3, r6
	lsls	r0, r3, #6
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	adds	r3, r0, r1
.L0806E8BC:
	lsrs	r0, r2, #5
	adds	r0, r5, r0
	add	r0, sl
	lsls	r0, r0, #0xb
	adds	r0, r0, r3
	adds	r1, r2, #0
	ands	r1, r6
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldrh	r1, [r4]
	strh	r1, [r0]
	adds	r4, #2
	adds	r2, #1
	cmp	r2, r7
	blo	.L0806E8BC
.L0806E8DA:
	mov	r3, ip
	cmp	r3, r8
	blo	.L0806E8A2
.L0806E8E0:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0806E884, .-func_0806E884

@ ------------------------------------------------------------
@ func_0806E8F0  @ ROM 0x06E8F0  (750 bytes, 330 ins)  [Stan: func_0806EC94 @ 0806EC94]
@   refs: 0x080FB68C, 0x080FB6DC, 0x080FB70C, 0x080FB72C, 0x080FB74C, 0x080FB74F, 0x082AD394, 0x082AD4A4 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806E8F0
	.type func_0806E8F0, %function
func_0806E8F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
	mov	sb, r0
	ldr	r0, [r0, #8]
	adds	r0, #0x10
	bl	func_0800E304
	movs	r1, #0
	cmp	r0, #3
	bne	.L0806E90E
	movs	r1, #1
.L0806E90E:
	str	r1, [sp, #0xc]
	ldr	r0, [pc, #0xb4]
	cmp	r1, #0
	beq	.L0806E918
	ldr	r0, [pc, #0xb4]
.L0806E918:
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	ldr	r0, [pc, #0xac]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L0806E92A
	ldr	r0, [pc, #0xa8]
.L0806E92A:
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x80
	lsls	r2, r2, #2
	bl	func_08008E6C
	ldr	r2, [pc, #0xa0]
	ldr	r3, [sp, #0xc]
	cmp	r3, #0
	beq	.L0806E940
	ldr	r2, [pc, #0x9c]
.L0806E940:
	mov	r0, sb
	movs	r1, #0x1c
	bl	func_0806E7CC
	ldr	r2, [pc, #0x94]
	ldr	r0, [sp, #0xc]
	cmp	r0, #0
	beq	.L0806E952
	ldr	r2, [pc, #0x90]
.L0806E952:
	mov	r0, sb
	movs	r1, #0x18
	bl	func_0806E7CC
	ldr	r2, [pc, #0x8c]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L0806E964
	ldr	r2, [pc, #0x88]
.L0806E964:
	mov	r0, sb
	movs	r1, #0x14
	bl	func_0806E7CC
	movs	r1, #0
	ldr	r2, [sp, #0xc]
	lsls	r2, r2, #2
	str	r2, [sp, #0x1c]
	ldr	r3, [sp, #0xc]
	lsls	r3, r3, #1
	str	r3, [sp, #0x18]
	mov	r2, sb
	ldr	r0, [r2, #8]
	ldr	r3, [pc, #0x70]
	adds	r3, r0, r3
	str	r3, [sp, #0x10]
	movs	r0, #0x1f
	mov	ip, r0
.L0806E988:
	movs	r2, #0
	mov	r8, r2
	adds	r7, r1, #0
	adds	r7, #0xb
	adds	r3, r1, #1
	str	r3, [sp, #0x14]
	lsrs	r0, r7, #5
	lsls	r5, r0, #1
	mov	sl, r5
	adds	r0, r7, #0
	mov	r2, ip
	ands	r0, r2
	lsls	r0, r0, #6
	movs	r3, #0xc0
	lsls	r3, r3, #0x13
	adds	r6, r0, r3
	movs	r0, #0xac
	muls	r0, r1, r0
	ldr	r1, [sp, #0x10]
	adds	r4, r0, r1
.L0806E9B0:
	mov	r2, r8
	adds	r2, #0x11
	ldr	r0, [r4]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	beq	.L0806E9F4
	cmp	r0, #1
	ble	.L0806EA3E
	cmp	r0, #2
	beq	.L0806EA24
	b	.L0806EA3E
	.word	0x082AD72C
	.word	0x082B0BC8
	.word	0x082AF8F0
	.word	0x082B2B9C
	.word	0x082AD394
	.word	0x082B0834
	.word	0x082AD4A4
	.word	0x082B0948
	.word	0x082AD67C
	.word	0x082B0B18
	.word	0x000009DC
.L0806E9F4:
	lsrs	r1, r2, #5
	add	r1, sl
	adds	r1, #0x1c
	lsls	r1, r1, #0xb
	adds	r0, r7, #0
	mov	r3, ip
	ands	r0, r3
	lsls	r0, r0, #6
	movs	r3, #0xc0
	lsls	r3, r3, #0x13
	adds	r0, r0, r3
	adds	r1, r1, r0
	adds	r0, r2, #0
	mov	r3, ip
	ands	r0, r3
	lsls	r0, r0, #1
	adds	r1, r1, r0
	ldr	r3, [pc, #8]
	adds	r0, r3, #0
	strh	r0, [r1]
	b	.L0806EA3E
	.word	0x91860000
	.byte	0x00
	.byte	0x00
.L0806EA24:
	lsrs	r0, r2, #5
	adds	r0, r5, r0
	adds	r0, #0x1c
	lsls	r0, r0, #0xb
	adds	r0, r0, r6
	adds	r1, r2, #0
	mov	r3, ip
	ands	r1, r3
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r3, [pc, #0x1a4]
	adds	r1, r3, #0
	strh	r1, [r0]
.L0806EA3E:
	ldr	r1, [r4]
	lsls	r0, r1, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #8
	bgt	.L0806EA70
	cmp	r0, #1
	blt	.L0806EA70
	lsls	r0, r1, #0x18
	lsrs	r3, r0, #0x1a
	cmp	r3, #0x26
	bhi	.L0806EA70
	lsrs	r1, r2, #5
	adds	r1, r5, r1
	adds	r1, #0x18
	lsls	r1, r1, #0xb
	adds	r1, r1, r6
	mov	r0, ip
	ands	r2, r0
	lsls	r0, r2, #1
	adds	r1, r1, r0
	ldr	r2, [pc, #0x17c]
	lsls	r0, r3, #1
	adds	r0, r0, r2
	ldrh	r0, [r0]
	strh	r0, [r1]
.L0806EA70:
	adds	r4, #4
	movs	r1, #1
	add	r8, r1
	mov	r2, r8
	cmp	r2, #0x2a
	bls	.L0806E9B0
	ldr	r1, [sp, #0x14]
	cmp	r1, #0x18
	bhi	.L0806EA84
	b	.L0806E988
.L0806EA84:
	mov	r3, sb
	ldr	r0, [r3, #8]
	movs	r6, #0xfa
	lsls	r6, r6, #1
	adds	r0, r0, r6
	bl	func_0800BEF4
	lsls	r0, r0, #4
	ldr	r1, [pc, #0x150]
	adds	r0, r0, r1
	ldrh	r2, [r0, #8]
	ldrh	r3, [r0, #0xa]
	ldrb	r1, [r0, #0xc]
	str	r1, [sp]
	ldrb	r1, [r0, #0xd]
	str	r1, [sp, #4]
	ldr	r1, [sp, #0x1c]
	adds	r0, r0, r1
	ldr	r0, [r0]
	str	r0, [sp, #8]
	mov	r0, sb
	movs	r1, #0x18
	bl	func_0806E884
	mov	r2, sb
	ldr	r0, [r2, #8]
	movs	r3, #0x82
	lsls	r3, r3, #3
	adds	r0, r0, r3
	bl	func_0800C540
	lsls	r0, r0, #4
	ldr	r1, [pc, #0x124]
	adds	r0, r0, r1
	ldrh	r2, [r0, #8]
	ldrh	r3, [r0, #0xa]
	ldrb	r1, [r0, #0xc]
	str	r1, [sp]
	ldrb	r1, [r0, #0xd]
	str	r1, [sp, #4]
	ldr	r1, [sp, #0x1c]
	adds	r0, r0, r1
	ldr	r0, [r0]
	str	r0, [sp, #8]
	mov	r0, sb
	movs	r1, #0x18
	bl	func_0806E884
	mov	r2, sb
	ldr	r0, [r2, #8]
	movs	r3, #0xbe
	lsls	r3, r3, #3
	adds	r0, r0, r3
	bl	func_0800CE44
	lsls	r0, r0, #4
	ldr	r1, [pc, #0xf8]
	adds	r0, r0, r1
	ldrh	r2, [r0, #8]
	ldrh	r3, [r0, #0xa]
	ldrb	r1, [r0, #0xc]
	str	r1, [sp]
	ldrb	r1, [r0, #0xd]
	str	r1, [sp, #4]
	ldr	r1, [sp, #0x1c]
	adds	r0, r0, r1
	ldr	r0, [r0]
	str	r0, [sp, #8]
	mov	r0, sb
	movs	r1, #0x18
	bl	func_0806E884
	mov	r2, sb
	ldr	r0, [r2, #8]
	adds	r0, r0, r6
	bl	func_0800BF5C
	adds	r4, r0, #0
	ldr	r1, [pc, #0xd0]
	ldr	r3, [sp, #0xc]
	cmp	r3, #0
	beq	.L0806EB2A
	ldr	r1, [pc, #0xcc]
.L0806EB2A:
	adds	r0, r1, #4
	ldrh	r2, [r1]
	adds	r1, r2, #0
	muls	r1, r4, r1
	lsls	r1, r1, #5
	adds	r0, r0, r1
	ldr	r1, [pc, #0xc4]
	lsls	r2, r2, #5
	bl	func_08008E6C
	movs	r5, #2
	str	r5, [sp]
	str	r5, [sp, #4]
	ldr	r0, [pc, #0xb8]
	adds	r0, r4, r0
	ldrb	r0, [r0]
	str	r0, [sp, #8]
	mov	r0, sb
	movs	r1, #0x14
	movs	r2, #0x18
	movs	r3, #3
	bl	func_0806FD14
	mov	r1, sb
	ldr	r0, [r1, #8]
	adds	r0, r0, r6
	bl	func_0800BF54
	adds	r4, r0, #0
	ldr	r1, [pc, #0x9c]
	ldr	r2, [sp, #0xc]
	cmp	r2, #0
	beq	.L0806EB6E
	ldr	r1, [pc, #0x98]
.L0806EB6E:
	adds	r0, r1, #4
	ldrh	r2, [r1]
	adds	r1, r2, #0
	muls	r1, r4, r1
	lsls	r1, r1, #5
	adds	r0, r0, r1
	ldr	r1, [pc, #0x90]
	lsls	r2, r2, #5
	bl	func_08008E6C
	movs	r0, #1
	str	r0, [sp]
	str	r5, [sp, #4]
	ldr	r1, [pc, #0x84]
	ldr	r3, [sp, #0x18]
	ldr	r2, [sp, #0xc]
	adds	r0, r3, r2
	adds	r0, r4, r0
	adds	r0, r0, r1
	ldrb	r0, [r0]
	str	r0, [sp, #8]
	mov	r0, sb
	movs	r1, #0x14
	movs	r2, #0x11
	movs	r3, #3
	bl	func_0806FD14
	ldr	r4, [pc, #0x6c]
	ldr	r3, [sp, #0xc]
	cmp	r3, #0
	beq	.L0806EBAE
	ldr	r4, [pc, #0x68]
.L0806EBAE:
	mov	r1, sb
	ldr	r0, [r1, #8]
	adds	r0, r0, r6
	bl	func_0800BF4C
	adds	r1, r0, #0
	adds	r0, r4, #4
	ldrh	r2, [r4]
	muls	r1, r2, r1
	lsls	r1, r1, #5
	adds	r0, r0, r1
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	lsls	r2, r2, #5
	bl	func_08008E6C
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00009187
	.word	0x080FB68C
	.word	0x080FB6DC
	.word	0x080FB70C
	.word	0x080FB72C
	.word	0x082AFAF0
	.word	0x082B2D9C
	.word	0x060002C0
	.word	0x080FB74C
	.word	0x082AFD04
	.word	0x082B2FB0
	.word	0x06000340
	.word	0x080FB74F
	.word	0x082AFF00
	.word	0x082B31AC
	.size func_0806E8F0, .-func_0806E8F0

@ ------------------------------------------------------------
@ func_0806EC1C  @ ROM 0x06EC1C  (416 bytes, 190 ins)  [Stan: func_0806EFC0 @ 0806EFC0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806EC1C
	.type func_0806EC1C, %function
func_0806EC1C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	adds	r5, r0, #0
	ldr	r0, [r5, #0x10]
	adds	r7, r0, r2
	cmp	r7, #0
	bge	.L0806EC36
	movs	r7, #0
	b	.L0806EC40
.L0806EC36:
	movs	r0, #0xc0
	lsls	r0, r0, #8
	cmp	r7, r0
	ble	.L0806EC40
	adds	r7, r0, #0
.L0806EC40:
	ldr	r0, [r5, #0x14]
	adds	r6, r0, r1
	cmp	r6, #0
	bge	.L0806EC4C
	movs	r6, #0
	b	.L0806EC56
.L0806EC4C:
	movs	r0, #0x88
	lsls	r0, r0, #9
	cmp	r6, r0
	ble	.L0806EC56
	adds	r6, r0, #0
.L0806EC56:
	adds	r0, r5, #0
	bl	func_08008920
	adds	r3, r0, #0
	adds	r0, r7, #0
	cmp	r7, #0
	bge	.L0806EC66
	adds	r0, #0xff
.L0806EC66:
	lsls	r0, r0, #8
	lsrs	r2, r0, #0x10
	adds	r1, r6, #0
	cmp	r6, #0
	bge	.L0806EC72
	adds	r1, #0xff
.L0806EC72:
	lsls	r1, r1, #8
	lsrs	r1, r1, #0x10
	add	r0, sp, #4
	strh	r2, [r0]
	strh	r2, [r3, #0x1e]
	strh	r2, [r0]
	strh	r2, [r3, #0x1a]
	strh	r2, [r0]
	strh	r2, [r3, #0x16]
	strh	r1, [r0]
	strh	r1, [r3, #0x1c]
	strh	r1, [r0]
	strh	r1, [r3, #0x18]
	strh	r1, [r0]
	strh	r1, [r3, #0x14]
	adds	r4, r5, #0
	adds	r4, #0x50
	adds	r0, r4, #0
	bl	func_0805E634
	movs	r0, #0x64
	adds	r0, r0, r5
	mov	sl, r0
	bl	func_0805E634
	adds	r0, r5, #0
	adds	r0, #0x78
	str	r0, [sp, #0x28]
	bl	func_0805E634
	movs	r0, #0x8c
	adds	r0, r0, r5
	mov	sb, r0
	bl	func_0805E634
	adds	r0, r5, #0
	bl	func_08008928
	mov	r8, r0
	cmp	r7, #0
	ble	.L0806ECF8
	ldr	r1, [r5, #0x50]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0x54]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #8
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #8
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r0, r5, #0
	adds	r0, #0x18
	movs	r1, #0
	str	r1, [sp]
	mov	r1, r8
	adds	r2, r4, #0
	movs	r3, #0x74
	bl	func_08075744
.L0806ECF8:
	ldr	r0, [pc, #0xc0]
	cmp	r7, r0
	bgt	.L0806ED32
	ldr	r1, [r5, #0x64]
	ldr	r3, [r1]
	mov	r0, sl
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0x68]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #4
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r0, r5, #0
	adds	r0, #0x18
	movs	r1, #0x98
	str	r1, [sp]
	mov	r1, r8
	add	r2, sp, #4
	movs	r3, #0x74
	bl	func_08075744
.L0806ED32:
	ldr	r0, [pc, #0x8c]
	cmp	r6, r0
	bgt	.L0806ED6C
	ldr	r1, [r5, #0x78]
	ldr	r3, [r1]
	ldr	r0, [sp, #0x28]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0x7c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #4
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r0, r5, #0
	adds	r0, #0x18
	movs	r1, #0x4c
	str	r1, [sp]
	mov	r1, r8
	add	r2, sp, #4
	movs	r3, #0xe8
	bl	func_08075744
.L0806ED6C:
	cmp	r6, #0
	ble	.L0806EDA8
	mov	r0, sb
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	adds	r0, r5, #0
	adds	r0, #0x90
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #4
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r0, r5, #0
	adds	r0, #0x18
	movs	r1, #0x4c
	str	r1, [sp]
	mov	r1, r8
	add	r2, sp, #4
	movs	r3, #0
	bl	func_08075744
.L0806EDA8:
	str	r7, [r5, #0x10]
	str	r6, [r5, #0x14]
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000BFFF
	.word	0x00010FFF
	.size func_0806EC1C, .-func_0806EC1C

@ ------------------------------------------------------------
@ func_0806EDC4  @ ROM 0x06EDC4  (52 bytes, 24 ins)  [Stan: func_0806F168 @ 0806F168]
@   refs: 0x0806EDFC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806EDC4
	.type func_0806EDC4, %function
func_0806EDC4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xb0
	adds	r7, r0, #0
	adds	r4, r2, #0
	ldr	r2, [sp, #0xd0]
	adds	r0, #0xa0
	ldrh	r0, [r0, #0x20]
	cmp	r2, r0
	blo	.L0806EDE2
	bl	func_0806F7EE
.L0806EDE2:
	subs	r0, r1, #2
	cmp	r0, #0x23
	bls	.L0806EDEC
	bl	func_0806F7EE
.L0806EDEC:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0806EDFC
	.word	0x0806EE8C
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F5D2
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F1EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806EFF6
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F7EE
	.word	0x0806F3DA
	.word	0x18200FE0
	.word	0x0FD81046
	.word	0x10451818
	.word	0xDA012E00
	.word	0xE0042600
	.word	0x00802080
	.word	0xD9004286
	.word	0x2D001C06
	.word	0x2500DA01
	.word	0x20B0E004
	.word	0x42850040
	.word	0x1C05D900
	.word	0x1C39AC07
	.word	0x238031A0
	.word	0x1C20005B
	.word	0xFB4EF7EF
	.word	0x95019600
	.word	0xCC0EA802
	.word	0xCC22C00E
	.word	0x1C3EC022
	.word	0x46E936D0
	.word	0x68F06871
	.word	0xD00E4281
	.word	0xD0072900
	.word	0x46691C08
	.word	0xC01CC91C
	.word	0xC0A4C9A4
	.word	0x60016809
	.word	0x301C6870
	.word	0xF0006070
	.word	0x912AFC74
	.word	0x900D2001
	.word	0x1C0B6832
	.word	0x480F1A99
	.word	0x10844348
	.word	0xAB0D940C
	.word	0x1C11A80C
	.word	0xD2002C01
	.word	0x68001C18
	.word	0x46A01824
	.word	0xD0112C00
	.word	0x464500E4
	.word	0x00851B60
	.word	0xF0601C28
	.word	0x46A2FD9F
	.word	0xD1022800
	.word	0xF0641C28
	.word	0x6831FA17
	.word	0x0000E004
	.word	0xB6DB6DB7
	.word	0x46822000
	.word	0x942B1C04
	.word	0x1C231C0A
	.word	0x42BA9F2A
	.word	0x2B00D00E
	.word	0x1C18D007
	.word	0xC9B01C11
	.word	0xC9B0C0B0
	.word	0x6809C0B0
	.word	0x321C6001
	.word	0x982A331C
	.word	0xD1F04282
	.word	0x980D1C1C
	.word	0xD10B2801
	.word	0xD0072C00
	.word	0x46491C20
	.word	0xC02CC92C
	.word	0xC08CC98C
	.word	0x60016809
	.word	0xE012341C
	.word	0x1C221C03
	.word	0xD00D2B00
	.word	0xD0072A00
	.word	0x46491C10
	.word	0xC0B0C9B0
	.word	0xC0B0C9B0
	.word	0x60016809
	.word	0x321C3B01
	.word	0xD1F12B00
	.word	0x68731C14
	.word	0x1C086831
	.word	0xD0024299
	.word	0x4298301C
	.word	0x2900D1FC
	.word	0x1C08D002
	.word	0xFD80F060
	.word	0x46424651
	.word	0x00801A88
	.word	0x18C09B2B
	.word	0xF0006033
	.word	0x1C3DFBFA
	.word	0x920E35E0
	.word	0xD9012A10
	.word	0xFBF5F000
	.word	0x49020090
	.word	0x68001840
	.word	0x00004687
	.word	0x0806F014
	.word	0x0806F058
	.word	0x0806F058
	.word	0x0806F058
	.word	0x0806F058
	.word	0x0806F058
	.word	0x0806F16A
	.word	0x0806F16A
	.word	0x0806F0E6
	.word	0x0806F0E6
	.word	0x0806F16A
	.word	0x0806F058
	.word	0x0806F058
	.word	0x0806F058
	.word	0x0806F058
	.word	0x0806F058
	.word	0x0806F058
	.word	0x0806F058
	.word	0x46A1AC0E
	.word	0x68E8686C
	.word	0x42811C21
	.word	0x2900D004
	.word	0xE2EFD100
	.word	0xE2EC980E
	.word	0x20011C27
	.word	0x68289010
	.word	0x10841A38
	.word	0xA910940F
	.word	0x2C01A80F
	.word	0x1C08D200
	.word	0x18206800
	.word	0xD00A2800
	.word	0x1C200084
	.word	0xFCF2F060
	.word	0x280046A0
	.word	0x4640D105
	.word	0xF96AF064
	.word	0x2000E001
	.word	0x1C064680
	.word	0x428F6829
	.word	0x1A7CD005
	.word	0xF0641C22
	.word	0x1900F87B
	.word	0x1C30E000
	.word	0x99101C04
	.word	0x2900682A
	.word	0x464FD005
	.word	0xC4016838
	.word	0x29003901
	.word	0x2A00D1F9
	.word	0x1C10D002
	.word	0xFD02F060
	.word	0x19884641
	.word	0x1C2EE2F2
	.word	0xAA0E3610
	.word	0x68744691
	.word	0x428468F0
	.word	0x2C00D004
	.word	0xE334D100
	.word	0xE331980E
	.word	0x20011C27
	.word	0x69289012
	.word	0x10811A38
	.word	0xAA129111
	.word	0x2901A811
	.word	0x1C10D200
	.word	0x18086800
	.word	0xD00A2800
	.word	0x1C200084
	.word	0xFCAAF060
	.word	0x280046A0
	.word	0x4640D105
	.word	0xF922F064
	.word	0x2000E001
	.word	0x1C054680
	.word	0x428F6831
	.word	0x1A7CD005
	.word	0xF0641C22
	.word	0x1900F833
	.word	0x1C28E000
	.word	0x99121C04
	.word	0x29006832
	.word	0xE33ED100
	.word	0x6818464B
	.word	0x3901C401
	.word	0xD1F92900
	.word	0x1C2EE337
	.word	0xA80E3620
	.word	0x68744681
	.word	0x428468F0
	.word	0x2C00D004
	.word	0xE2F2D100
	.word	0xE2EF980E
	.word	0x20011C27
	.word	0x6A289014
	.word	0x10811A38
	.word	0xAA149113
	.word	0x2901A813
	.word	0x1C10D200
	.word	0x18086800
	.word	0xD00A2800
	.word	0x1C200084
	.word	0xFC68F060
	.word	0x280046A0
	.word	0x4640D105
	.word	0xF8E0F064
	.word	0x2000E001
	.word	0x1C054680
	.word	0x428F6831
	.word	0x1A7CD005
	.word	0xF0631C22
	.word	0x1900FFF1
	.word	0x1C28E000
	.word	0x99141C04
	.word	0x29006832
	.word	0xE2FCD100
	.word	0x6818464B
	.word	0x3901C401
	.word	0xD1F92900
	.word	0x2088E2F5
	.word	0x183D0040
	.word	0x2A109215
	.word	0xE2F8D900
	.word	0x49020090
	.word	0x68001840
	.word	0x00004687
	.word	0x0806F20C
	.word	0x0806F250
	.word	0x0806F250
	.word	0x0806F250
	.word	0x0806F250
	.word	0x0806F250
	.word	0x0806F356
	.word	0x0806F356
	.word	0x0806F2D2
	.word	0x0806F2D2
	.word	0x0806F356
	.word	0x0806F250
	.word	0x0806F250
	.word	0x0806F250
	.word	0x0806F250
	.word	0x0806F250
	.word	0x0806F250
	.word	0x0806F250
	.word	0x4689A915
	.word	0x68E8686C
	.word	0x42811C21
	.word	0x2900D004
	.word	0xE1F3D100
	.word	0xE1F09815
	.word	0x20011C27
	.word	0x68289017
	.word	0x10841A38
	.word	0xA9179416
	.word	0x2C01A816
	.word	0x1C08D200
	.word	0x18206800
	.word	0xD00A2800
	.word	0x1C200084
	.word	0xFBF6F060
	.word	0x280046A0
	.word	0x4640D105
	.word	0xF86EF064
	.word	0x2000E001
	.word	0x1C064680
	.word	0x428F6829
	.word	0x1A7CD005
	.word	0xF0631C22
	.word	0x1900FF7F
	.word	0x1C30E000
	.word	0x99171C04
	.word	0x2900682A
	.word	0xE1FCD100
	.word	0x6818464B
	.word	0x3901C401
	.word	0xD1F92900
	.word	0x1C2EE1F5
	.word	0xA8153610
	.word	0x68744681
	.word	0x428468F0
	.word	0x2C00D004
	.word	0xE23ED100
	.word	0xE23B9815
	.word	0x20011C27
	.word	0x69289019
	.word	0x10811A38
	.word	0xAA199118
	.word	0x2901A818
	.word	0x1C10D200
	.word	0x18086800
	.word	0xD00A2800
	.word	0x1C200084
	.word	0xFBB4F060
	.word	0x280046A0
	.word	0x4640D105
	.word	0xF82CF064
	.word	0x2000E001
	.word	0x1C054680
	.word	0x428F6831
	.word	0x1A7CD005
	.word	0xF0631C22
	.word	0x1900FF3D
	.word	0x1C28E000
	.word	0x99191C04
	.word	0x29006832
	.word	0xE248D100
	.word	0x6818464B
	.word	0x3901C401
	.word	0xD1F92900
	.word	0x1C2EE241
	.word	0xA8153620
	.word	0x68744681
	.word	0x428468F0
	.word	0x2C00D004
	.word	0xE1FCD100
	.word	0xE1F99815
	.word	0x20011C27
	.word	0x6A28901B
	.word	0x10811A38
	.word	0xAA1B911A
	.word	0x2901A81A
	.word	0x1C10D200
	.word	0x18086800
	.word	0xD00A2800
	.word	0x1C200084
	.word	0xFB72F060
	.word	0x280046A0
	.word	0x4640D105
	.word	0xFFEAF063
	.word	0x2000E001
	.word	0x1C054680
	.word	0x428F6831
	.word	0x1A7CD005
	.word	0xF0631C22
	.word	0x1900FEFB
	.word	0x1C28E000
	.word	0x991B1C04
	.word	0x29006832
	.word	0xE206D100
	.word	0x6818464B
	.word	0x3901C401
	.word	0xD1F92900
	.word	0x20A0E1FF
	.word	0x183D0040
	.word	0x2A10921C
	.word	0xE202D900
	.word	0x49020090
	.word	0x68001840
	.word	0x00004687
	.word	0x0806F3F8
	.word	0x0806F43C
	.word	0x0806F43C
	.word	0x0806F43C
	.word	0x0806F43C
	.word	0x0806F43C
	.word	0x0806F548
	.word	0x0806F548
	.word	0x0806F4BE
	.word	0x0806F4BE
	.word	0x0806F548
	.word	0x0806F43C
	.word	0x0806F43C
	.word	0x0806F43C
	.word	0x0806F43C
	.word	0x0806F43C
	.word	0x0806F43C
	.word	0x0806F43C
	.word	0x4689A91C
	.word	0x68E8686C
	.word	0x42811C21
	.word	0x2900D004
	.word	0xE0FDD100
	.word	0xE0FA981C
	.word	0x20011C27
	.word	0x6828901E
	.word	0x10841A38
	.word	0xA91E941D
	.word	0x2C01A81D
	.word	0x1C08D200
	.word	0x18206800
	.word	0xD00A2800
	.word	0x1C200084
	.word	0xFB00F060
	.word	0x280046A0
	.word	0x4640D105
	.word	0xFF78F063
	.word	0x2000E001
	.word	0x1C064680
	.word	0x428F6829
	.word	0x1A7CD005
	.word	0xF0631C22
	.word	0x1900FE89
	.word	0x1C30E000
	.word	0x991E1C04
	.word	0x2900682A
	.word	0xE106D100
	.word	0x6818464B
	.word	0x3901C401
	.word	0xD1F92900
	.word	0x1C2EE0FF
	.word	0xA81C3610
	.word	0x68744681
	.word	0x428468F0
	.word	0x2C00D004
	.word	0xE148D100
	.word	0xE145981C
	.word	0x20011C27
	.word	0x6008A920
	.word	0x1A386928
	.word	0x921F1082
	.word	0xAB1F6808
	.word	0x4282468A
	.word	0x4653D200
	.word	0x18106818
	.word	0xD00A2800
	.word	0x1C200084
	.word	0xFABCF060
	.word	0x280046A0
	.word	0x4640D105
	.word	0xFF34F063
	.word	0x2000E001
	.word	0x1C054680
	.word	0x428F6831
	.word	0x1A7CD005
	.word	0xF0631C22
	.word	0x1900FE45
	.word	0x1C28E000
	.word	0x46521C04
	.word	0x68326811
	.word	0xD1002900
	.word	0x464BE14F
	.word	0xC4016818
	.word	0x29003901
	.word	0xE148D1F9
	.word	0x36201C2E
	.word	0x4681A81C
	.word	0x68F06874
	.word	0xD0044284
	.word	0xD1002C00
	.word	0x981CE103
	.word	0x1C27E100
	.word	0xA9222001
	.word	0x6A286008
	.word	0x10841A38
	.word	0x6004A821
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0084D00A
	.word	0xF0601C20
	.word	0x46A0FA77
	.word	0xD1052800
	.word	0xF0634640
	.word	0xE001FEEF
	.word	0x46802000
	.word	0x68311C05
	.word	0xD005428F
	.word	0x1C221A7C
	.word	0xFE00F063
	.word	0xE0001900
	.word	0x1C041C28
	.word	0x68114652
	.word	0x29006832
	.word	0xE10AD100
	.word	0x6818464B
	.word	0x3901C401
	.word	0xD1F92900
	.word	0x20B8E103
	.word	0x183D0040
	.word	0x6002A823
	.word	0x2A101C03
	.word	0xE104D900
	.word	0x49020090
	.word	0x68001840
	.word	0x00004687
	.word	0x0806F5F4
	.word	0x0806F638
	.word	0x0806F638
	.word	0x0806F638
	.word	0x0806F638
	.word	0x0806F638
	.word	0x0806F750
	.word	0x0806F750
	.word	0x0806F6D4
	.word	0x0806F6D4
	.word	0x0806F750
	.word	0x0806F638
	.word	0x0806F638
	.word	0x0806F638
	.word	0x0806F638
	.word	0x0806F638
	.word	0x0806F638
	.word	0x0806F638
	.word	0x686C4699
	.word	0x1C2168E8
	.word	0xD0064281
	.word	0xD0012900
	.word	0x60086818
	.word	0x60681D08
	.word	0x1C27E0CD
	.word	0xA9252001
	.word	0x68286008
	.word	0x10841A38
	.word	0x6004A824
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0084D00A
	.word	0xF0601C20
	.word	0x46A0F9FF
	.word	0xD1052800
	.word	0xF0634640
	.word	0xE001FE77
	.word	0x46802000
	.word	0x68291C06
	.word	0xD005428F
	.word	0x1C221A7C
	.word	0xFD88F063
	.word	0xE0001900
	.word	0x1C041C30
	.word	0x68114652
	.word	0x2900682A
	.word	0x464BD005
	.word	0xC4016818
	.word	0x29003901
	.word	0x2A00D1F9
	.word	0x1C10D002
	.word	0xFA0EF060
	.word	0x19B84647
	.word	0x606C602E
	.word	0xE08C60E8
	.word	0x36101C2E
	.word	0x68744699
	.word	0x428468F0
	.word	0x1C27D13D
	.word	0xA9272001
	.word	0x69286008
	.word	0x10841A38
	.word	0x6004A826
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0084D00A
	.word	0xF0601C20
	.word	0x46A0F9B7
	.word	0xD1052800
	.word	0xF0634640
	.word	0xE001FE2F
	.word	0x46802000
	.word	0x68311C05
	.word	0xD005428F
	.word	0x1C221A7C
	.word	0xFD40F063
	.word	0xE0001900
	.word	0x1C041C28
	.word	0x68014650
	.word	0x29006832
	.word	0x464BD04B
	.word	0xC4016818
	.word	0x29003901
	.word	0xE044D1F9
	.word	0x36201C2E
	.word	0x68744699
	.word	0x428468F0
	.word	0x2C00D007
	.word	0x6818D001
	.word	0x68706020
	.word	0x60703004
	.word	0x1C27E03F
	.word	0xA9292001
	.word	0x6A286008
	.word	0x10841A38
	.word	0x6004A828
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0084D00A
	.word	0xF0601C20
	.word	0x46A0F971
	.word	0xD1052800
	.word	0xF0634640
	.word	0xE001FDE9
	.word	0x46802000
	.word	0x68311C05
	.word	0xD005428F
	.word	0x1C221A7C
	.word	0xFCFAF063
	.word	0xE0001900
	.word	0x1C041C28
	.word	0x68014650
	.word	0x29006832
	.word	0x464BD005
	.word	0xC4016818
	.word	0x29003901
	.word	0x2A00D1F9
	.word	0x1C10D002
	.word	0xF980F060
	.word	0x19784647
	.size func_0806EDC4, .-func_0806EDC4

@ ------------------------------------------------------------
@ func_0806F7EA  @ ROM 0x06F7EA  (20 bytes, 10 ins)  [Stan: sub_0806FB8E @ 0806FB8E]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806F7EA
	.type func_0806F7EA, %function
func_0806F7EA:
	str	r4, [r6, #4]
	str	r0, [r6, #0xc]
	add	sp, #0xb0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0806F7EA, .-func_0806F7EA

@ ------------------------------------------------------------
@ func_0806F800  @ ROM 0x06F800  (1298 bytes, 627 ins)  [Stan: func_0806FBA4 @ 0806FBA4]
@   refs: 0x080FB67C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806F800
	.type func_0806F800, %function
func_0806F800:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xa0
	str	r0, [sp, #0x48]
	lsls	r2, r1, #2
	ldr	r0, [pc, #0xb0]
	adds	r2, r2, r0
	str	r2, [sp, #0x4c]
	ldrh	r0, [r2, #2]
	str	r0, [sp, #0x50]
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #4
	adds	r0, #0xe0
	ldr	r1, [sp, #0x48]
	adds	r0, r1, r0
	str	r0, [sp, #0x54]
	movs	r1, #0
	ldr	r2, [r0]
	ldr	r0, [r0, #4]
	cmp	r2, r0
	bne	.L0806F834
	movs	r1, #1
.L0806F834:
	ldr	r3, [sp, #0x54]
	adds	r3, #0x10
	str	r3, [sp, #0x80]
	ldr	r4, [sp, #0x54]
	adds	r4, #0x20
	str	r4, [sp, #0x84]
	cmp	r1, #0
	beq	.L0806F846
	b	.L0806F9D2
.L0806F846:
	ldr	r5, [sp, #0x4c]
	ldrh	r5, [r5]
	mov	sl, r5
	adds	r6, r2, #0
	str	r0, [sp, #0x58]
	ldr	r7, [sp, #0x48]
	adds	r7, #0xa0
	str	r7, [sp, #0x90]
	mov	r0, sp
	adds	r0, #8
	str	r0, [sp, #0x74]
	ldr	r1, [sp, #0x48]
	adds	r1, #0xd0
	str	r1, [sp, #0x94]
	ldr	r2, [sp, #0x50]
	adds	r2, #0xc
	str	r2, [sp, #0x7c]
	str	r1, [sp, #0x98]
	mov	r3, sp
	str	r3, [sp, #0x60]
	mov	r4, sp
	adds	r4, #0x1c
	str	r4, [sp, #0x5c]
.L0806F874:
	ldr	r2, [r6]
	ldr	r0, [sp, #0x5c]
	ldr	r1, [sp, #0x90]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	mov	r5, sl
	str	r5, [sp]
	ldr	r7, [sp, #0x50]
	str	r7, [sp, #4]
	ldr	r1, [sp, #0x74]
	ldr	r0, [sp, #0x5c]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r5, r7}
	stm	r1!, {r5, r7}
	ldr	r0, [sp, #0x98]
	ldr	r1, [r0, #4]
	ldr	r0, [r0, #0xc]
	cmp	r1, r0
	beq	.L0806F8C8
	cmp	r1, #0
	beq	.L0806F8B4
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806F8B4:
	ldr	r3, [sp, #0x98]
	ldr	r0, [r3, #4]
	adds	r0, #0x1c
	str	r0, [r3, #4]
	movs	r4, #4
	add	sl, r4
	adds	r6, #4
	b	.L0806F9C6
	.word	0x080FB67C
.L0806F8C8:
	ldr	r5, [sp, #0x94]
	ldr	r5, [r5, #4]
	mov	r8, r5
	movs	r0, #1
	str	r0, [sp, #0x34]
	ldr	r7, [sp, #0x94]
	ldr	r2, [r7]
	subs	r1, r5, r2
	ldr	r0, [pc, #0x3c]
	muls	r0, r1, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x30]
	add	r3, sp, #0x34
	add	r0, sp, #0x30
	adds	r1, r2, #0
	cmp	r4, #1
	bhs	.L0806F8EC
	adds	r0, r3, #0
.L0806F8EC:
	ldr	r0, [r0]
	adds	r4, r4, r0
	mov	sb, r4
	cmp	r4, #0
	beq	.L0806F91C
	lsls	r4, r4, #3
	mov	r1, sb
	subs	r0, r4, r1
	lsls	r5, r0, #2
	adds	r0, r5, #0
	bl	func_080CFA7C
	str	r4, [sp, #0x88]
	cmp	r0, #0
	bne	.L0806F910
	adds	r0, r5, #0
	bl	func_080D3378
.L0806F910:
	ldr	r2, [sp, #0x98]
	ldr	r1, [r2]
	b	.L0806F922
	.word	0x6DB70000
	.byte	0xDB
	.byte	0xB6
.L0806F91C:
	movs	r0, #0
	movs	r3, #0
	str	r3, [sp, #0x88]
.L0806F922:
	adds	r4, r0, #0
	str	r4, [sp, #0x9c]
	adds	r2, r1, #0
	adds	r3, r4, #0
	movs	r4, #4
	add	sl, r4
	adds	r6, #4
	cmp	r2, r8
	beq	.L0806F950
.L0806F934:
	cmp	r3, #0
	beq	.L0806F948
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806F948:
	adds	r2, #0x1c
	adds	r3, #0x1c
	cmp	r2, r8
	bne	.L0806F934
.L0806F950:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x34]
	cmp	r0, #1
	bne	.L0806F970
	cmp	r4, #0
	beq	.L0806F96C
	adds	r0, r4, #0
	ldr	r1, [sp, #0x60]
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldm	r1!, {r3, r5, r7}
	stm	r0!, {r3, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806F96C:
	adds	r4, #0x1c
	b	.L0806F996
.L0806F970:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L0806F994
.L0806F978:
	cmp	r2, #0
	beq	.L0806F98C
	adds	r0, r2, #0
	ldr	r1, [sp, #0x60]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806F98C:
	subs	r3, #1
	adds	r2, #0x1c
	cmp	r3, #0
	bne	.L0806F978
.L0806F994:
	adds	r4, r2, #0
.L0806F996:
	ldr	r0, [sp, #0x98]
	ldr	r2, [r0, #4]
	ldr	r1, [r0]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L0806F9A8
.L0806F9A2:
	adds	r0, #0x1c
	cmp	r0, r2
	bne	.L0806F9A2
.L0806F9A8:
	cmp	r1, #0
	beq	.L0806F9B2
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0806F9B2:
	ldr	r1, [sp, #0x88]
	mov	r2, sb
	subs	r0, r1, r2
	lsls	r0, r0, #2
	ldr	r3, [sp, #0x9c]
	adds	r0, r0, r3
	ldr	r5, [sp, #0x98]
	str	r3, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0806F9C6:
	ldr	r7, [sp, #0x58]
	cmp	r6, r7
	beq	.L0806F9CE
	b	.L0806F874
.L0806F9CE:
	ldr	r0, [sp, #0x7c]
	str	r0, [sp, #0x50]
.L0806F9D2:
	movs	r1, #0
	ldr	r3, [sp, #0x54]
	ldr	r2, [r3, #0x10]
	ldr	r4, [sp, #0x80]
	ldr	r0, [r4, #4]
	cmp	r2, r0
	bne	.L0806F9E2
	movs	r1, #1
.L0806F9E2:
	cmp	r1, #0
	beq	.L0806F9E8
	b	.L0806FB6E
.L0806F9E8:
	ldr	r5, [sp, #0x4c]
	ldrh	r5, [r5]
	mov	sl, r5
	adds	r6, r2, #0
	str	r0, [sp, #0x58]
	ldr	r7, [sp, #0x48]
	adds	r7, #0xa0
	str	r7, [sp, #0x90]
	mov	r0, sp
	adds	r0, #8
	str	r0, [sp, #0x74]
	ldr	r1, [sp, #0x48]
	adds	r1, #0xd0
	str	r1, [sp, #0x94]
	ldr	r2, [sp, #0x50]
	adds	r2, #0xc
	str	r2, [sp, #0x7c]
	str	r1, [sp, #0x98]
	mov	r3, sp
	str	r3, [sp, #0x68]
	mov	r4, sp
	adds	r4, #0x1c
	str	r4, [sp, #0x64]
.L0806FA16:
	ldr	r2, [r6]
	ldr	r0, [sp, #0x64]
	ldr	r1, [sp, #0x90]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	mov	r5, sl
	str	r5, [sp]
	ldr	r7, [sp, #0x50]
	str	r7, [sp, #4]
	ldr	r1, [sp, #0x74]
	ldr	r0, [sp, #0x64]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r5, r7}
	stm	r1!, {r5, r7}
	ldr	r0, [sp, #0x98]
	ldr	r1, [r0, #4]
	ldr	r0, [r0, #0xc]
	cmp	r1, r0
	beq	.L0806FA66
	cmp	r1, #0
	beq	.L0806FA56
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806FA56:
	ldr	r3, [sp, #0x98]
	ldr	r0, [r3, #4]
	adds	r0, #0x1c
	str	r0, [r3, #4]
	adds	r6, #4
	movs	r4, #4
	add	sl, r4
	b	.L0806FB62
.L0806FA66:
	ldr	r5, [sp, #0x94]
	ldr	r5, [r5, #4]
	mov	r8, r5
	movs	r0, #1
	str	r0, [sp, #0x3c]
	ldr	r7, [sp, #0x94]
	ldr	r2, [r7]
	subs	r1, r5, r2
	ldr	r0, [pc, #0x3c]
	muls	r0, r1, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x38]
	add	r3, sp, #0x3c
	add	r0, sp, #0x38
	adds	r1, r2, #0
	cmp	r4, #1
	bhs	.L0806FA8A
	adds	r0, r3, #0
.L0806FA8A:
	ldr	r0, [r0]
	adds	r4, r4, r0
	mov	sb, r4
	cmp	r4, #0
	beq	.L0806FAB8
	lsls	r4, r4, #3
	mov	r1, sb
	subs	r0, r4, r1
	lsls	r5, r0, #2
	adds	r0, r5, #0
	bl	func_080CFA7C
	str	r4, [sp, #0x78]
	cmp	r0, #0
	bne	.L0806FAAE
	adds	r0, r5, #0
	bl	func_080D3378
.L0806FAAE:
	ldr	r2, [sp, #0x98]
	ldr	r1, [r2]
	b	.L0806FABE
	.word	0xB6DB6DB7
.L0806FAB8:
	movs	r0, #0
	movs	r3, #0
	str	r3, [sp, #0x78]
.L0806FABE:
	adds	r4, r0, #0
	str	r4, [sp, #0x9c]
	adds	r2, r1, #0
	adds	r3, r4, #0
	adds	r6, #4
	movs	r4, #4
	add	sl, r4
	cmp	r2, r8
	beq	.L0806FAEC
.L0806FAD0:
	cmp	r3, #0
	beq	.L0806FAE4
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806FAE4:
	adds	r2, #0x1c
	adds	r3, #0x1c
	cmp	r2, r8
	bne	.L0806FAD0
.L0806FAEC:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L0806FB0C
	cmp	r4, #0
	beq	.L0806FB08
	adds	r0, r4, #0
	ldr	r1, [sp, #0x68]
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldm	r1!, {r3, r5, r7}
	stm	r0!, {r3, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806FB08:
	adds	r4, #0x1c
	b	.L0806FB32
.L0806FB0C:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L0806FB30
.L0806FB14:
	cmp	r2, #0
	beq	.L0806FB28
	adds	r0, r2, #0
	ldr	r1, [sp, #0x68]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806FB28:
	subs	r3, #1
	adds	r2, #0x1c
	cmp	r3, #0
	bne	.L0806FB14
.L0806FB30:
	adds	r4, r2, #0
.L0806FB32:
	ldr	r0, [sp, #0x98]
	ldr	r2, [r0, #4]
	ldr	r1, [r0]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L0806FB44
.L0806FB3E:
	adds	r0, #0x1c
	cmp	r0, r2
	bne	.L0806FB3E
.L0806FB44:
	cmp	r1, #0
	beq	.L0806FB4E
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0806FB4E:
	ldr	r1, [sp, #0x78]
	mov	r2, sb
	subs	r0, r1, r2
	lsls	r0, r0, #2
	ldr	r3, [sp, #0x9c]
	adds	r0, r0, r3
	ldr	r5, [sp, #0x98]
	str	r3, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0806FB62:
	ldr	r7, [sp, #0x58]
	cmp	r6, r7
	beq	.L0806FB6A
	b	.L0806FA16
.L0806FB6A:
	ldr	r0, [sp, #0x7c]
	str	r0, [sp, #0x50]
.L0806FB6E:
	movs	r1, #0
	ldr	r3, [sp, #0x54]
	ldr	r2, [r3, #0x20]
	ldr	r4, [sp, #0x84]
	ldr	r0, [r4, #4]
	cmp	r2, r0
	bne	.L0806FB7E
	movs	r1, #1
.L0806FB7E:
	cmp	r1, #0
	beq	.L0806FB84
	b	.L0806FD02
.L0806FB84:
	ldr	r5, [sp, #0x4c]
	ldrh	r5, [r5]
	mov	sl, r5
	adds	r6, r2, #0
	str	r0, [sp, #0x58]
	ldr	r7, [sp, #0x48]
	adds	r7, #0xa0
	str	r7, [sp, #0x90]
	mov	r0, sp
	adds	r0, #8
	str	r0, [sp, #0x74]
	ldr	r1, [sp, #0x48]
	adds	r1, #0xd0
	str	r1, [sp, #0x94]
	str	r1, [sp, #0x98]
	mov	r2, sp
	str	r2, [sp, #0x70]
	mov	r3, sp
	adds	r3, #0x1c
	str	r3, [sp, #0x6c]
.L0806FBAC:
	ldr	r2, [r6]
	ldr	r0, [sp, #0x6c]
	ldr	r1, [sp, #0x90]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	mov	r4, sl
	str	r4, [sp]
	ldr	r5, [sp, #0x50]
	str	r5, [sp, #4]
	ldr	r1, [sp, #0x74]
	ldr	r0, [sp, #0x6c]
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r4, r5}
	stm	r1!, {r4, r5}
	ldr	r7, [sp, #0x98]
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L0806FBFC
	cmp	r1, #0
	beq	.L0806FBEC
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806FBEC:
	ldr	r3, [sp, #0x98]
	ldr	r0, [r3, #4]
	adds	r0, #0x1c
	str	r0, [r3, #4]
	adds	r6, #4
	movs	r4, #4
	add	sl, r4
	b	.L0806FCFA
.L0806FBFC:
	ldr	r5, [sp, #0x94]
	ldr	r5, [r5, #4]
	mov	r8, r5
	movs	r0, #1
	str	r0, [sp, #0x44]
	ldr	r7, [sp, #0x94]
	ldr	r2, [r7]
	subs	r1, r5, r2
	ldr	r0, [pc, #0x3c]
	muls	r0, r1, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x40]
	add	r3, sp, #0x44
	add	r0, sp, #0x40
	adds	r1, r2, #0
	cmp	r4, #1
	bhs	.L0806FC20
	adds	r0, r3, #0
.L0806FC20:
	ldr	r0, [r0]
	adds	r4, r4, r0
	mov	sb, r4
	cmp	r4, #0
	beq	.L0806FC50
	lsls	r4, r4, #3
	mov	r1, sb
	subs	r0, r4, r1
	lsls	r5, r0, #2
	adds	r0, r5, #0
	bl	func_080CFA7C
	str	r4, [sp, #0x8c]
	cmp	r0, #0
	bne	.L0806FC44
	adds	r0, r5, #0
	bl	func_080D3378
.L0806FC44:
	ldr	r2, [sp, #0x98]
	ldr	r1, [r2]
	b	.L0806FC56
	.word	0x6DB70000
	.byte	0xDB
	.byte	0xB6
.L0806FC50:
	movs	r0, #0
	movs	r3, #0
	str	r3, [sp, #0x8c]
.L0806FC56:
	adds	r4, r0, #0
	str	r4, [sp, #0x9c]
	adds	r2, r1, #0
	adds	r3, r4, #0
	adds	r6, #4
	movs	r4, #4
	add	sl, r4
	cmp	r2, r8
	beq	.L0806FC84
.L0806FC68:
	cmp	r3, #0
	beq	.L0806FC7C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806FC7C:
	adds	r2, #0x1c
	adds	r3, #0x1c
	cmp	r2, r8
	bne	.L0806FC68
.L0806FC84:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x44]
	cmp	r0, #1
	bne	.L0806FCA4
	cmp	r4, #0
	beq	.L0806FCA0
	adds	r0, r4, #0
	ldr	r1, [sp, #0x70]
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldm	r1!, {r3, r5, r7}
	stm	r0!, {r3, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806FCA0:
	adds	r4, #0x1c
	b	.L0806FCCA
.L0806FCA4:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L0806FCC8
.L0806FCAC:
	cmp	r2, #0
	beq	.L0806FCC0
	adds	r0, r2, #0
	ldr	r1, [sp, #0x70]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806FCC0:
	subs	r3, #1
	adds	r2, #0x1c
	cmp	r3, #0
	bne	.L0806FCAC
.L0806FCC8:
	adds	r4, r2, #0
.L0806FCCA:
	ldr	r0, [sp, #0x98]
	ldr	r2, [r0, #4]
	ldr	r1, [r0]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L0806FCDC
.L0806FCD6:
	adds	r0, #0x1c
	cmp	r0, r2
	bne	.L0806FCD6
.L0806FCDC:
	cmp	r1, #0
	beq	.L0806FCE6
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0806FCE6:
	ldr	r1, [sp, #0x8c]
	mov	r2, sb
	subs	r0, r1, r2
	lsls	r0, r0, #2
	ldr	r3, [sp, #0x9c]
	adds	r0, r0, r3
	ldr	r5, [sp, #0x98]
	str	r3, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0806FCFA:
	ldr	r7, [sp, #0x58]
	cmp	r6, r7
	beq	.L0806FD02
	b	.L0806FBAC
.L0806FD02:
	add	sp, #0xa0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0806F800, .-func_0806F800

@ ------------------------------------------------------------
@ func_0806FD14  @ ROM 0x06FD14  (132 bytes, 66 ins)  [Stan: func_080700B8 @ 080700B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806FD14
	.type func_0806FD14, %function
func_0806FD14:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	str	r1, [sp]
	mov	sl, r2
	ldr	r0, [sp, #0x24]
	ldr	r1, [sp, #0x28]
	adds	r6, r2, r0
	adds	r1, r1, r3
	mov	sb, r1
	cmp	r3, sb
	bhs	.L0806FD88
	ldr	r0, [sp, #0x2c]
	lsls	r5, r0, #0xc
	movs	r1, #0xf0
	lsls	r1, r1, #8
	adds	r0, r1, #0
	ands	r5, r0
.L0806FD3E:
	mov	r2, sl
	adds	r7, r3, #1
	mov	ip, r7
	cmp	r2, r6
	bhs	.L0806FD82
	lsrs	r0, r3, #5
	lsls	r4, r0, #1
	movs	r0, #0x1f
	ands	r3, r0
	lsls	r0, r3, #6
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	adds	r3, r0, r1
	ldr	r7, [pc, #0x3c]
	mov	r8, r7
.L0806FD5C:
	lsrs	r0, r2, #5
	adds	r0, r4, r0
	ldr	r1, [sp]
	adds	r0, r1, r0
	lsls	r0, r0, #0xb
	adds	r0, r0, r3
	adds	r1, r2, #0
	movs	r7, #0x1f
	ands	r1, r7
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldrh	r1, [r0]
	mov	r7, r8
	ands	r1, r7
	orrs	r1, r5
	strh	r1, [r0]
	adds	r2, #1
	cmp	r2, r6
	blo	.L0806FD5C
.L0806FD82:
	mov	r3, ip
	cmp	r3, sb
	blo	.L0806FD3E
.L0806FD88:
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000FFF
	.size func_0806FD14, .-func_0806FD14

@ ------------------------------------------------------------
@ func_0806FD9C  @ ROM 0x06FD9C  (124 bytes, 58 ins)  [Stan: func_08070140 @ 08070140]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806FD9C
	.type func_0806FD9C, %function
func_0806FD9C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x24
	adds	r5, r0, #0
	adds	r0, #0xd0
	ldr	r4, [r0]
	ldr	r7, [r0, #4]
	cmp	r4, r7
	beq	.L0806FE0C
	movs	r0, #0x18
	adds	r0, r0, r5
	mov	r8, r0
.L0806FDB6:
	adds	r0, r5, #0
	bl	func_08008928
	adds	r6, r0, #0
	ldr	r1, [r4, #8]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0x14]
	lsls	r2, r2, #2
	ldr	r0, [r4, #0xc]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #4
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r1, [r5, #0x14]
	cmp	r1, #0
	bge	.L0806FDE6
	adds	r1, #0xff
.L0806FDE6:
	asrs	r1, r1, #8
	ldr	r0, [r4]
	subs	r3, r0, r1
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	bge	.L0806FDF4
	adds	r1, #0xff
.L0806FDF4:
	asrs	r1, r1, #8
	ldr	r0, [r4, #4]
	subs	r0, r0, r1
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r6, #0
	add	r2, sp, #4
	bl	func_08075744
	adds	r4, #0x1c
	cmp	r4, r7
	bne	.L0806FDB6
.L0806FE0C:
	add	sp, #0x24
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0806FD9C, .-func_0806FD9C

@ ------------------------------------------------------------
@ func_0806FE18  @ ROM 0x06FE18  (2070 bytes, 903 ins)  [Stan: func_080701BC @ 080701BC]
@   refs: 0x080E6F10, 0x080E6F1C, 0x082AD1F0, 0x084D977C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0806FE18
	.type func_0806FE18, %function
func_0806FE18:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	str	r0, [sp, #0x30]
	adds	r4, r1, #0
	str	r2, [sp, #0x34]
	ldr	r0, [pc, #0x31c]
	ldr	r1, [sp, #0x30]
	str	r0, [r1]
	movs	r0, #0xd0
	lsls	r0, r0, #1
	bl	func_080005D4
	ldr	r2, [sp, #0x34]
	ldr	r1, [r2]
	movs	r5, #0
	str	r5, [r2]
	str	r1, [sp, #4]
	adds	r7, r0, #0
	bl	func_0800844C
	ldr	r0, [pc, #0x300]
	str	r0, [r7, #4]
	str	r4, [r7, #8]
	ldr	r0, [sp, #4]
	str	r5, [sp, #4]
	str	r0, [r7, #0xc]
	str	r5, [r7, #0x10]
	str	r5, [r7, #0x14]
	adds	r0, r7, #0
	adds	r0, #0x18
	bl	func_0807530C
	adds	r4, r7, #0
	adds	r4, #0x20
	ldr	r1, [pc, #0x2e8]
	adds	r0, r4, #0
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0x50
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x64
	adds	r1, r4, #0
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x78
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x8c
	adds	r1, r4, #0
	movs	r2, #3
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0xa0
	ldr	r1, [pc, #0x2a0]
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0xd0
	str	r5, [r0]
	str	r5, [r0, #4]
	adds	r0, #8
	str	r5, [r0, #4]
	adds	r4, #0xc0
	movs	r5, #3
	add	r6, sp, #0xc
	movs	r3, #1
	rsbs	r3, r3, #0
	mov	r8, r3
.L0806FECE:
	adds	r0, r4, #0
	bl	func_080E1834
	adds	r4, #0x30
	subs	r5, #1
	cmp	r5, r8
	bne	.L0806FECE
	movs	r4, #0
	adds	r0, r7, #0
	adds	r0, #0x20
	ldrh	r5, [r0, #0x22]
	mov	sb, r0
	movs	r0, #0xa0
	adds	r0, r0, r7
	mov	r8, r0
	cmp	r4, r5
	bhs	.L0806FF0A
.L0806FEF0:
	add	r0, sp, #0xc
	mov	r1, sb
	adds	r2, r4, #0
	bl	func_0805E4D4
	adds	r0, r7, #0
	adds	r0, #0x18
	add	r1, sp, #0xc
	bl	func_08075444
	adds	r4, #1
	cmp	r4, r5
	blo	.L0806FEF0
.L0806FF0A:
	movs	r4, #0
	mov	r1, r8
	ldrh	r5, [r1, #0x22]
	cmp	r4, r5
	bhs	.L0806FF2E
.L0806FF14:
	add	r0, sp, #0xc
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_0805E4D4
	adds	r0, r7, #0
	adds	r0, #0x18
	add	r1, sp, #0xc
	bl	func_08075444
	adds	r4, #1
	cmp	r4, r5
	blo	.L0806FF14
.L0806FF2E:
	ldr	r0, [r7, #8]
	ldr	r2, [pc, #0x224]
	adds	r2, r2, r0
	mov	r8, r2
	movs	r4, #0
	add	r0, sp, #0x14
	mov	r1, r8
	bl	func_0800E904
	add	r0, sp, #0xc
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ldr	r5, [pc, #0x204]
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r4, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
	ldr	r2, [r7, #8]
	ldr	r3, [pc, #0x1e0]
	adds	r0, r2, r3
	ldrb	r1, [r0]
	movs	r0, #0x10
	ands	r0, r1
	cmp	r0, #0
	bne	.L0806FFCE
	movs	r4, #1
	ldr	r0, [pc, #0x1d4]
	adds	r1, r2, r0
	add	r0, sp, #0x14
	bl	func_0809AB4C
	adds	r0, r6, #0
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r4, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
.L0806FFCE:
	ldr	r0, [r7, #8]
	adds	r0, #0x14
	bl	func_08009C44
	adds	r3, r0, #0
	cmp	r3, #0
	beq	.L0807003C
	ldr	r2, [r7, #8]
	ldr	r1, [pc, #0x188]
	adds	r0, r2, r1
	ldrb	r1, [r0]
	movs	r0, #2
	ands	r0, r1
	cmp	r0, #0
	bne	.L0807003C
	ldr	r4, [pc, #0x17c]
	adds	r0, r2, r4
	ldrb	r1, [r0]
	movs	r4, #4
	adds	r0, r4, #0
	ands	r0, r1
	cmp	r0, #0
	bne	.L0807003C
	add	r0, sp, #0x14
	adds	r1, r3, #0
	bl	func_0809AB4C
	adds	r0, r6, #0
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r4, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
.L0807003C:
	mov	r0, r8
	bl	func_0800E914
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080700A2
	mov	r4, r8
	adds	r4, #0x54
	adds	r0, r4, #0
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08070062
	adds	r0, r4, #0
	bl	func_0800F1E4
	cmp	r0, #4
	beq	.L080700A2
.L08070062:
	movs	r5, #3
	ldr	r1, [r7, #8]
	movs	r0, #0xe5
	lsls	r0, r0, #5
	adds	r1, r1, r0
	add	r0, sp, #0xc
	bl	func_0800FFC0
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ldr	r4, [pc, #0xdc]
	ands	r2, r4
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r4
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r5, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
.L080700A2:
	mov	r0, r8
	bl	func_0800E920
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08070184
	mov	r4, r8
	adds	r4, #0x54
	adds	r0, r4, #0
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080700DC
	adds	r0, r4, #0
	bl	func_0800F1E4
	cmp	r0, #1
	bne	.L080700DC
	adds	r0, r4, #0
	bl	func_0800F238
	adds	r1, r0, #0
	add	r0, sp, #0x2c
	strb	r1, [r0]
	bl	func_0800DF34
	cmp	r0, #0x35
	beq	.L08070184
.L080700DC:
	mov	r0, r8
	adds	r0, #0x60
	movs	r1, #0x35
	bl	func_0800F6F4
	cmp	r0, #0
	bge	.L08070184
	ldr	r0, [r7, #8]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800C040
	cmp	r0, #0
	beq	.L08070104
	movs	r1, #0x35
	bl	func_0800BA24
	cmp	r0, #0
	bge	.L08070174
.L08070104:
	movs	r5, #2
	ldr	r1, [r7, #8]
	ldr	r2, [pc, #0x64]
	adds	r1, r1, r2
	add	r0, sp, #0xc
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ldr	r4, [pc, #0x38]
	ands	r2, r4
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r4
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r5, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
	b	.L08070184
	.word	0x6F1C0000
	.word	0x6F10080E
	.word	0xD1F0080E
	.word	0x977C082A
	.word	0x1BD8084D
	.word	0x03FF0000
	.word	0x219C0000
	.word	0x1C700000
	.word	0x219A0000
	.word	0x21A10000
	.word	0x1CCC0000
	.byte	0x00
	.byte	0x00
.L08070174:
	movs	r0, #2
	str	r0, [sp]
	adds	r0, r7, #0
	movs	r1, #0x1d
	movs	r2, #0
	movs	r3, #0
	bl	func_0806EDC4
.L08070184:
	movs	r4, #0xe
	ldr	r1, [r7, #8]
	ldr	r3, [pc, #0x3b4]
	adds	r1, r1, r3
	add	r0, sp, #0x14
	bl	func_0809DD64
	add	r0, sp, #0xc
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ldr	r5, [pc, #0x398]
	mov	sl, r5
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r4, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
	movs	r4, #0xb
	ldr	r1, [r7, #8]
	ldr	r0, [pc, #0x374]
	adds	r1, r1, r0
	add	r0, sp, #0x14
	bl	func_0809DD64
	adds	r0, r6, #0
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r4, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
	movs	r4, #0xf
	ldr	r1, [r7, #8]
	ldr	r2, [pc, #0x330]
	adds	r1, r1, r2
	add	r0, sp, #0x14
	bl	func_0809DD64
	adds	r0, r6, #0
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r4, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
	movs	r4, #0xa
	ldr	r1, [r7, #8]
	ldr	r3, [pc, #0x2f0]
	adds	r1, r1, r3
	add	r0, sp, #0x14
	bl	func_0809DD64
	adds	r0, r6, #0
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r4, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
	movs	r4, #0x10
	ldr	r1, [r7, #8]
	ldr	r5, [pc, #0x2ac]
	adds	r1, r1, r5
	add	r0, sp, #0x14
	bl	func_0809DD64
	adds	r0, r6, #0
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	mov	r3, sl
	ands	r2, r3
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	mov	r5, sl
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r4, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
	movs	r4, #0xd
	ldr	r1, [r7, #8]
	ldr	r0, [pc, #0x268]
	adds	r1, r1, r0
	add	r0, sp, #0x14
	bl	func_0809DD64
	adds	r0, r6, #0
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r4, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
	movs	r4, #0xc
	ldr	r1, [r7, #8]
	ldr	r2, [pc, #0x224]
	adds	r1, r1, r2
	add	r0, sp, #0x14
	bl	func_0809DD64
	adds	r0, r6, #0
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r4, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
	ldr	r0, [r7, #8]
	movs	r3, #0xbe
	lsls	r3, r3, #3
	adds	r3, r3, r0
	mov	r8, r3
	mov	r0, r8
	bl	func_0800CE54
	str	r0, [sp, #0x38]
	mov	r0, r8
	bl	func_0800D038
	mov	sb, r0
	movs	r5, #0
	ldr	r4, [sp, #0x38]
	cmp	r5, r4
	bhs	.L08070418
	adds	r4, r6, #0
.L0807039A:
	mov	r0, sb
	cmp	r0, #0
	blt	.L080703A4
	cmp	r5, sb
	beq	.L08070410
.L080703A4:
	movs	r1, #7
	mov	sl, r1
	mov	r0, r8
	adds	r1, r5, #0
	bl	func_0800CEF0
	adds	r1, r0, #0
	cmp	r1, #0
	bne	.L080703C8
	movs	r2, #8
	mov	sl, r2
	mov	r0, r8
	adds	r1, r5, #0
	bl	func_0800CF18
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L08070410
.L080703C8:
	add	r0, sp, #0x14
	bl	func_0809AB4C
	add	r0, sp, #0xc
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r4]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r4, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r4, #2]
	ldr	r3, [pc, #0x15c]
	ands	r2, r3
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	mov	ip, r2
	ldrb	r0, [r4, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r4, #4]
	ldr	r2, [pc, #0x148]
	ands	r3, r2
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	mov	r0, sl
	str	r0, [sp]
	adds	r0, r7, #0
	mov	r2, ip
	bl	func_0806EDC4
.L08070410:
	adds	r5, #1
	ldr	r1, [sp, #0x38]
	cmp	r5, r1
	blo	.L0807039A
.L08070418:
	ldr	r0, [r7, #8]
	movs	r2, #0x82
	lsls	r2, r2, #3
	adds	r2, r0, r2
	str	r2, [sp, #0x3c]
	adds	r0, r2, #0
	bl	func_0800C550
	str	r0, [sp, #0x40]
	ldr	r0, [sp, #0x3c]
	bl	func_0800C6B8
	str	r0, [sp, #0x44]
	movs	r3, #0
	mov	r8, r3
	ldr	r4, [sp, #0x40]
	cmp	r8, r4
	bhs	.L08070502
	adds	r5, r6, #0
	ldr	r0, [pc, #0x104]
	mov	sl, r0
.L08070442:
	ldr	r1, [sp, #0x44]
	cmp	r1, #0
	blt	.L0807044C
	cmp	r8, r1
	beq	.L080704AE
.L0807044C:
	ldr	r0, [sp, #0x3c]
	mov	r1, r8
	bl	func_0800C5AC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L080704AE
	bl	func_0809B6E4
	movs	r2, #6
	mov	sb, r2
	cmp	r0, #1
	bne	.L0807046A
	movs	r3, #5
	mov	sb, r3
.L0807046A:
	add	r0, sp, #0x14
	adds	r1, r4, #0
	bl	func_0809AB4C
	add	r0, sp, #0xc
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r5]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r5, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r5, #2]
	mov	r4, sl
	ands	r2, r4
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r5, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r5, #4]
	ands	r3, r4
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	mov	r0, sb
	str	r0, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
.L080704AE:
	ldr	r0, [sp, #0x3c]
	mov	r1, r8
	bl	func_0800C680
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L080704F8
	add	r0, sp, #0xc
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r5]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r5, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r5, #2]
	mov	r3, sl
	ands	r2, r3
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r5, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r5, #4]
	mov	r4, sl
	ands	r3, r4
	lsls	r3, r3, #6
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	movs	r0, #9
	str	r0, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
.L080704F8:
	movs	r1, #1
	add	r8, r1
	ldr	r2, [sp, #0x40]
	cmp	r8, r2
	blo	.L08070442
.L08070502:
	movs	r5, #0x13
	ldr	r1, [r7, #8]
	ldr	r3, [pc, #0x58]
	adds	r1, r1, r3
	add	r0, sp, #0x14
	bl	func_0809AB4C
	add	r0, sp, #0xc
	add	r1, sp, #0x14
	movs	r2, #6
	bl	func_080D314C
	ldrh	r1, [r6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ldr	r4, [pc, #0x1c]
	ands	r2, r4
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r0, [r6, #3]
	lsrs	r0, r0, #2
	ldrh	r3, [r6, #4]
	ands	r3, r4
	lsls	r3, r3, #6
	b	.L08070564
	.word	0x20100000
	.word	0x03FF0000
	.word	0x20340000
	.word	0x20580000
	.word	0x207C0000
	.word	0x20A00000
	.word	0x20C40000
	.word	0x20E80000
	.word	0x34DC0000
	.byte	0x00
	.byte	0x00
.L08070564:
	orrs	r3, r0
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	str	r5, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
	ldr	r0, [r7, #8]
	adds	r0, #0x10
	bl	func_0800E304
	cmp	r0, #2
	bne	.L080705C2
	ldr	r0, [r7, #8]
	ldr	r4, [pc, #0xac]
	adds	r4, r4, r0
	mov	r8, r4
	movs	r4, #0x5b
	adds	r5, r6, #0
.L0807058A:
	mov	r0, r8
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080A190C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080705BC
	add	r0, sp, #0xc
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080A16F4
	ldr	r1, [sp, #0x10]
	movs	r0, #8
	ldrsh	r2, [r5, r0]
	adds	r2, #8
	movs	r0, #0xa
	ldrsh	r3, [r5, r0]
	adds	r3, #8
	movs	r0, #0x11
	str	r0, [sp]
	adds	r0, r7, #0
	bl	func_0806EDC4
.L080705BC:
	adds	r4, #1
	cmp	r4, #0x5d
	bls	.L0807058A
.L080705C2:
	ldr	r0, [r7, #8]
	adds	r0, #0x14
	bl	func_08009B20
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080705E2
	movs	r0, #0x12
	str	r0, [sp]
	adds	r0, r7, #0
	movs	r1, #2
	movs	r2, #0x88
	movs	r3, #0xb4
	lsls	r3, r3, #1
	bl	func_0806EDC4
.L080705E2:
	movs	r4, #0
.L080705E4:
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_0806F800
	adds	r4, #1
	cmp	r4, #3
	bls	.L080705E4
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L08070604
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08070604:
	ldr	r1, [sp, #0x30]
	str	r7, [r1, #4]
	ldr	r2, [sp, #0x34]
	ldr	r1, [r2]
	cmp	r1, #0
	beq	.L0807061C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807061C:
	ldr	r0, [sp, #0x30]
	add	sp, #0x48
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000034C8
	.size func_0806FE18, .-func_0806FE18
