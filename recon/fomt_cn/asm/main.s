@ reconstruction of main.s
@ functions: 3   rom range: 0x0000C0 - 0x0002C6
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ sub_080000C0   no stan match   ours 0x080000C0 (rom 0x0000C0)
@ ============================================================
	.arm
	.global sub_080000C0
	.type sub_080000C0, %function
sub_080000C0:
	mov	r0, #0x12
	msr	cpsr_fc, r0
	ldr	sp, [pc, #0x84]
	mov	r0, #0x1f
	msr	cpsr_fc, r0
	ldr	sp, [pc, #0x7c]
	mov	r0, #3
	svc	#0x10000
	ldr	r3, [pc, #0x74]
	mov	r1, #0x4000000
	str	r3, [r1, #0xd8]
	ldr	r2, [pc, #0x6c]
	sub	r3, r2, r3
	add	r3, r3, #3
	lsrs	r3, r3, #2
	orrne	r2, r3, #0x84000000
	ldrne	r3, [pc, #0x5c]
	strne	r3, [r1, #0xd4]
	strne	r2, [r1, #0xdc]
	ldr	r0, [pc, #0x54]
	ldr	r1, [pc, #0x54]
	sub	r1, r1, r0
	ldr	r2, [pc, #0x50]
	mov	lr, pc
	bx	r2
	ldr	r4, [pc, #0x48]
	ldr	r5, [r4], #4
	cmp	r5, #0
.L08000130:
	ldrne	r6, [r4], #4
	cmpne	r6, #0
	movne	lr, pc
	bxne	r6
	subsne	r5, r5, #1
	bne	.L08000130
	ldr	r1, [pc, #0x28]
	ldr	lr, [pc, #0x28]
	bx	r1
	.word	0x03007FA0
	.word	0x03007F00
	.word	0x03000490
	.word	0x03000CD8
	.word	0x0877F610
	.word	0x02001F10
	.word	0x02040000
	.word	0x080CFA65
	.word	0x080E7A40
	.word	0x0800018D
	.word	0x08000181
	.word	0xDF0120E0
	.word	0x0000DF00
	.word	0x00004770
	.size sub_080000C0, .-sub_080000C0

@ ============================================================
@ AgbMain   stan 0x0800018C   ours 0x0800018C (rom 0x00018C)
@ ============================================================
	.thumb
	.thumb_func
	.global AgbMain
	.type AgbMain, %function
AgbMain:
	push	{r4, lr}
	sub	sp, #0x1c
	ldr	r1, [pc, #0x94]
	ldr	r2, [pc, #0x98]
	adds	r0, r2, #0
	strh	r0, [r1]
	bl	func_080004C4
	ldr	r1, [pc, #0x90]
	movs	r0, #0xd
	bl	func_080D100C
	movs	r0, #0x80
	lsls	r0, r0, #6
	bl	func_0800050C
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_08000640
	adds	r0, r4, #0
	bl	func_080002E0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080001C6
	adds	r0, r4, #0
	bl	func_08000358
.L080001C6:
	ldr	r1, [pc, #0x6c]
	movs	r0, #0xc
	bl	func_080D100C
	ldr	r1, [pc, #0x68]
	ldr	r2, [pc, #0x68]
	adds	r0, r2, #0
	strh	r0, [r1]
	movs	r0, #0x80
	lsls	r0, r0, #5
	bl	func_0800050C
	bl	func_08008AFC
	mov	r0, sp
	bl	func_08008980
	movs	r0, #8
	bl	sub_080005D4
	bl	func_080036F8
	add	r1, sp, #8
	str	r1, [sp, #0x14]
	str	r0, [sp, #0x18]
	movs	r1, #0
	str	r1, [sp, #8]
	str	r0, [sp, #4]
	add	r0, sp, #4
	bl	func_0800082C
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L08000216
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08000216:
	mov	r0, sp
	movs	r1, #2
	bl	func_08008A68
	add	sp, #0x1c
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x04000204
	.word	0x00004014
	.word	0x03000491
	.word	0x08000241
	.word	0x04000132
	.word	0x0000C00F
	.size AgbMain, .-AgbMain

@ ============================================================
@ func_08000240   stan 0x08000240   ours 0x08000240 (rom 0x000240)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000240
	.type func_08000240, %function
func_08000240:
	push	{r4, lr}
	ldr	r0, [pc, #0x84]
	bl	func_08000528
	movs	r1, #0x80
	lsls	r1, r1, #0x13
	movs	r0, #0x80
	strh	r0, [r1]
	adds	r1, #0x84
	movs	r0, #0
	strb	r0, [r1]
	ldr	r2, [pc, #0x74]
	ldrh	r1, [r2]
	movs	r0, #0xf
	bics	r0, r1
	cmp	r0, #0
	beq	.L0800026E
	movs	r3, #0xf
.L08000264:
	ldrh	r1, [r2]
	adds	r0, r3, #0
	bics	r0, r1
	cmp	r0, #0
	bne	.L08000264
.L0800026E:
	ldr	r1, [pc, #0x60]
	ldrh	r2, [r1, #0xa]
	ldr	r4, [pc, #0x60]
	adds	r0, r4, #0
	ands	r0, r2
	strh	r0, [r1, #0xa]
	ldrh	r2, [r1, #0xa]
	ldr	r3, [pc, #0x58]
	adds	r0, r3, #0
	ands	r0, r2
	strh	r0, [r1, #0xa]
	ldrh	r0, [r1, #0xa]
	adds	r1, #0xc
	ldrh	r2, [r1, #0xa]
	adds	r0, r4, #0
	ands	r0, r2
	strh	r0, [r1, #0xa]
	ldrh	r2, [r1, #0xa]
	adds	r0, r3, #0
	ands	r0, r2
	strh	r0, [r1, #0xa]
	ldrh	r0, [r1, #0xa]
	adds	r1, #0xc
	ldrh	r2, [r1, #0xa]
	adds	r0, r4, #0
	ands	r0, r2
	strh	r0, [r1, #0xa]
	ldrh	r2, [r1, #0xa]
	adds	r0, r3, #0
	ands	r0, r2
	strh	r0, [r1, #0xa]
	ldrh	r0, [r1, #0xa]
	ldr	r0, [pc, #0x2c]
	ldrh	r1, [r0, #0xa]
	ands	r4, r1
	strh	r4, [r0, #0xa]
	ldrh	r1, [r0, #0xa]
	ands	r3, r1
	strh	r3, [r0, #0xa]
	ldrh	r0, [r0, #0xa]
	movs	r0, #0xff
	bl	SoftReset
.L080002C4:
	b	.L080002C4
	.word	0x0000FFFF
	.word	0x04000130
	.word	0x040000B0
	.word	0x0000C5FF
	.word	0x00007FFF
	.word	0x040000D4
	.size func_08000240, .-func_08000240
