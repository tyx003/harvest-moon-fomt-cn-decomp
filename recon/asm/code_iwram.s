@ ============================================================
@  IWRAM resident code image (interrupt / VBlank handlers etc.)
@  ROM offset : 0x0877F610  (file 0x77F610)
@  load addr  : 0x03000490, size 0x848
@  loaded by  : crt0 DMA (see func_080000C0)
@ ============================================================

	.syntax unified
	.thumb
	.section .text

func_03000490:
	.global func_03000490
	.type func_03000490, %function
	push	{lr}
	ldr	r1, [pc, #0x20]
	movs	r0, #0
	strb	r0, [r1]
	ldr	r0, [pc, #0x1c]
	movs	r2, #0
	strh	r2, [r0]
	movs	r1, #0x80
	lsls	r1, r1, #0x13
	movs	r0, #0x80
	strh	r0, [r1]
	ldr	r0, [pc, #0x14]
	strb	r2, [r0]
	movs	r0, #0
	svc	#0x19
	svc	#3
	b	loc_030004AE
	movs	r0, r0
	lsls	r0, r1, #8
	lsls	r0, r0, #0x10
	lsls	r0, r0, #8
	lsls	r0, r0, #0x10
	lsls	r4, r0, #2
	lsls	r0, r0, #0x10
	movs	r0, r0
	movs	r0, r0
	lsrs	r0, r1, #0x20
	asrs	r0, r2, #0x20
	movs	r0, #0x20
	eors	r0, r0
	lsrs	r0, r2, #0x20
	lsrs	r0, r4, #0x20
	asrs	r0, r4, #0x20
	movs	r0, #0x40
	asrs	r0, r1, #0x20
	movs	r0, #8
	movs	r0, #0x10
	ands	r0, r4
	blx	lr
	.byte	0x2D
	lsls	r1, r5, #3
	adr	r0, #0x300
	adds	r4, #0xe3
	ldr	r5, [pc, #0x340]
	movs	r4, #0xe2
	ldrh	r0, [r0, #0x2e]
	cmp	r0, #0xe5
	ldrh	r0, [r0, #0x2e]
	cmp	r4, #0xe5
	ldrh	r0, [r0, #0x2e]
	ldr	r5, [r4, r3]
	ldr	r5, [sp, #0x100]
	lsrs	r5, r4, #3
	ldrh	r0, [r0, #0x2e]
	lsls	r5, r4, #3
	str	r4, [sp, #0x180]
	adds	r0, #0xe5
	ldrh	r0, [r0, #0x2e]
	adds	r5, r4, r3
	ldrh	r0, [r2, #0x28]
	lsls	r5, r4, #3
	adr	r0, #0x1c0
	asrs	r1, r4, #0x13
	ldrh	r0, [r4, #0x28]
	movs	r4, #0xe5
	ldrh	r0, [r0, #0x28]
	asrs	r2, r4, #3
	ldrh	r0, [r6, #0x28]
	lsrs	r5, r4, #0x13
	adr	r0, #0x380
	lsrs	r1, r4, #0x13
	ldrh	r0, [r0, #0x28]
	lsrs	r5, r4, #0x13
	ldrsb	r0, [r0, r0]
	push	{r0, r5, r6, r7}
	bmi	loc_030004E9
	ldrh	r1, [r2, #0x30]
	strh	r1, [r4, #0x36]
	lsls	r0, r4, #0x13
	ldrh	r0, [r4, #0x2e]
	lsrs	r5, r4, #0x1b
	ldrsb	r0, [r0, r0]
	strb	r1, [r4, #3]
	movs	r0, r0
	adds	r2, r1, #0
	ldrh	r0, [r2, #0x28]
	lsls	r2, r4, #3
	ldrh	r0, [r2, #0x28]
	lsrs	r5, r4, #0x13
	str	r6, [sp]
	lsls	r0, r5, #7
	adr	r0, #0
	lsrs	r1, r4, #0x13
	strh	r0, [r0]
	adds	r0, r5, r3
	ldrh	r0, [r2, #0x28]
	lsls	r2, r4, #0x1b
	str	r1, [sp]
	lsls	r0, r5, #0xb
	adr	r0, #0x200
	strh	r1, [r4, #0x16]
	adr	r0, #0xcc
	stm	r3!, {r0, r5, r6, r7}
	strh	r3, [r1, #0xe]
	.byte	0xE0
	lsls	r7, r5, #3
	b	loc_03000C1E
	str	r0, [sp, #0x30]
	b	loc_030008AA
	lsls	r7, r3, #1
	.byte	0x00
	asrs	r2, r1, #0x13
	ldr	r5, [sp, #0x40]
	lsls	r5, r4, #0xb
	adr	r0, #0xf0
	mvns	r1, r4
	strh	r4, [r1, #8]
	ldr	r7, [sp, #0x380]
	str	r0, [r0, r0]
	lsls	r3, r4, #3
	adr	r0, #0x280
	ldr	r1, [r4, r7]
	movs	r0, r0
	movs	r2, #0xca
	adr	r0, #0xfc
	lsls	r1, r4, #0xf
	lsls	r1, r5, #8
	adr	r2, #0x388
	adr	r0, #0x94
	ldr	r1, [r4, #0x4c]
	ldr	r7, [sp, #0x44]
	strh	r5, [r4, #0x1e]
	strh	r0, [r4, #0x10]
	uxtb	r1, r4
	str	r1, [sp, #0x80]
	vrshr.u32	d16, d16, #0x1f
	lsls	r2, r4, #0xf
	ldrh	r0, [r6, #0x20]
	lsls	r0, r4, #3
	strh	r0, [r0, r4]
	ldr	r7, [pc, #0x38c]
	movs	r0, r0
	movs	r2, #0xda
	strh	r4, [r6]
	lsls	r0, r4, #3
	strh	r0, [r0, r4]
	ldr	r4, [pc, #0x38c]
	movs	r0, r0
	movs	r0, #0xda
	ldr	r5, [sp, #0xc0]
	lsls	r5, r4, #0xf
	adr	r0, #0x140
	lsrs	r1, r4, #0x1f
	lsls	r2, r5, #0x14
	movs	r2, #0xe2
	adr	r0, #0x118
	lsrs	r1, r4, #0x13
	ldr	r5, [sp, #0x80]
	lsls	r5, r4, #0x13
	bhs	loc_03000631
	asrs	r7, r4, #3
	strh	r0, [r0, r7]
	lsrs	r2, r4, #0x13
	movs	r0, r0
	ldrb	r2, [r3, r1]
	ldr	r5, [sp]
	lsls	r5, r4, #3
	str	r0, [sp, #0xc0]
	str	r5, [r4, #0x4c]
	ldr	r5, [sp]
	lsls	r5, r4, #0x13
	strh	r0, [r4, #0x20]
	lsls	r2, r4, #0xb
	beq	loc_0300060D
	ldrb	r7, [r4, r3]
	ldr	r5, [sp]
	str	r5, [r4, r3]
	str	r3, [sp, #0x300]
	lsrs	r5, r4, #0x1f
	adr	r0, #0x380
	adds	r1, r4, #3
	cmp	r7, #0xff
	lsls	r1, r4, #3
	adr	r0, #0x300
	lsrs	r1, r4, #0x13
	ldr	r5, [sp, #0x40]
	asrs	r5, r4, #3
	ldrh	r0, [r6, #0x20]
	lsls	r2, r4, #0x13
	stm	r1!, {r4, r5}
	vmlal.u32	q14, d7, d22
	blx	func_03FE3A64
	vsubl.u32	q14, d3, d30
	lsrs	r3, r4, #0x1f
	stm	r2!, {r5}
	lsls	r3, r4, #0x17
	adr	r0, #0x6c
	lsls	r1, r4, #7
	strh	r2, [r5, #0x10]
	lsrs	r3, r4, #0xb
	adr	r0, #0x30
	ldrh	r1, [r4, #0xe]
	adr	r0, #0xec
	adr	r3, #0x384
	adr	r0, #0xcc
	movs	r0, #0xe1
	strh	r4, [r7, #0x18]
	lsls	r1, r4, #0xf
	strh	r0, [r4, #0x10]
	adds	r1, r4, #3
	ldrh	r0, [r4, #0x28]
	movs	r1, #0xe5
	adr	r0, #0x6c
	str	r1, [r4, #0xc]
	ldr	r5, [sp, #0x80]
	lsls	r5, r4, #0xf
	lsls	r3, r7, #0x14
	asrs	r2, r4, #3
	ldr	r5, [sp]
	adr	r3, #0x394
	adr	r0, #0xd0
	lsls	r1, r4, #3
	ldr	r5, [sp, #0x380]
	lsls	r5, r4, #0xb
	strh	r0, [r2, #8]
	lsrs	r0, r4, #0x13
	strh	r6, [r2, #8]
	adds	r0, #0xe1
	adr	r0, #0xcc
	lsls	r1, r4, #0xf
	adr	r0, #0xd4
	lsls	r1, r4, #0xf
	lsls	r3, r7, #0xc
	lsls	r2, r4, #3
	bvc	loc_0300066D
	lsls	r5, r4, #0xf
	strh	r0, [r2, #8]
	movs	r0, #0xe1
	ldrh	r0, [r2, #0x28]
	ldrb	r5, [r4, #0x1f]
	str	r0, [r0, r0]
	adds	r3, r4, r3
	movs	r0, r0
	lsls	r2, r1, #0x16
	udf	#0x30
	strb	r5, [r4, r3]
	ldr	r5, [sp, #0x80]
	movs	r3, #0xe5
	adr	r0, #0xc4
	lsls	r1, r4, #0xf
	lsls	r0, r6, #0xc
	strh	r2, [r4, #0x1e]
	strh	r3, [r6, #0x18]
	lsls	r1, r4, #0xf
	strh	r1, [r2, #0x38]
	lsls	r0, r4, #0x13
	cbz	r0, #0x30006a5
	strh	r5, [r4, #0x16]
	strh	r3, [r0, #6]
	ldrb	r1, [r4, #0x1f]
	strh	r0, [r0, r4]
	lsls	r3, r4, #0x1f
	movs	r0, r0
	lsls	r2, r1, #0xe
	adr	r0, #0xc4
	lsls	r1, r4, #0x13
	strh	r0, [r6, #0x18]
	lsls	r2, r4, #0xf
	strh	r0, [r4, #8]
	lsls	r0, r4, #3
	strh	r0, [r0, r0]
	lsls	r3, r4, #0xf
	strh	r0, [r0, #0xe]
	movs	r7, r2
	str	r1, [sp, #0xc0]
	lsls	r5, r4, #7
	strh	r0, [r6, #0x18]
	lsls	r2, r4, #3
	strh	r0, [r6, #8]
	strh	r5, [r4, #6]
	strh	r1, [r6, #0x38]
	strh	r0, [r4, #0xe]
	strh	r6, [r7, #0x18]
	lsls	r2, r4, #0x1b
	ldr	r6, [sp]
	lsls	r0, r5, #0x13
	strh	r0, [r6, #0x18]
	lsls	r2, r4, #0x1b
	strh	r0, [r0, #0x18]
	lsls	r0, r5, #7
	strh	r0, [r4]
	lsls	r2, r4, #3
	stm	r7!, {r5}
	lsrs	r5, r4, #3
	ldr	r5, [sp, #0x80]
	lsls	r5, r4, #7
	strh	r0, [r4, #0x10]
	lsrs	r2, r4, #3
	ldrh	r0, [r4, #0x28]
	lsls	r5, r4, #0x13
	ldr	r5, [sp, #0xc0]
	lsrs	r5, r4, #3
	strh	r0, [r4, #0x32]
	lsls	r2, r4, #0xf
	ldrsb	r0, [r0, r0]
	ldrh	r1, [r4, #0x36]
	vqshrun.s64	d16, q5, #1
	ldr	r5, [sp]
	lsls	r5, r4, #3
	movs	r0, r0
	stm	r4!, {r1, r3, r5, r6, r7}
	movs	r4, r0
	adds	r4, #3
	ldrh	r0, [r2, #0x2e]
	b.w	func_030E319D
	subs	r0, r5, #3
	cmp	r7, #0xff
	.byte	0xE1
	blx	lr
	.byte	0x2D
	lsls	r1, r5, #0x13
	ldr	r5, [pc, #0x340]
	lsls	r2, r4, #3
	adr	r0, #0x280
	lsls	r1, r4, #7
	adr	r0, #0x380
	lsls	r1, r4, #3
	adr	r0, #0x240
	lsrs	r3, r4, #7
	adr	r0, #0x80
	lsrs	r1, r4, #7
	adr	r0, #0x140
	lsls	r1, r4, #0x17
	adr	r0, #0xc0
	movs	r0, #0xe1
	ldrh	r0, [r6, #0x30]
	lsls	r5, r4, #7
	strh	r0, [r2, #0x2a]
	lsls	r2, r4, #0x13
	ldrh	r0, [r6, #0x30]
	lsls	r4, r4, #7
	strb	r0, [r0, r4]
	.byte	0xE3
	.byte	0xFA
	vsra.u64	d16, d10, #1
	adr	r0, #0x40
	strh	r3, [r4, #6]
	adr	r0, #0x100
	lsls	r3, r4, #3
	adr	r0, #0x300
	lsrs	r3, r4, #0x13
	adr	r0, #0
	lsls	r1, r4, #0xf
	subs	r0, r0, r0
	lsls	r3, r4, #3
	ldr	r2, [sp, #0x180]
	movs	r6, #5
	adr	r0, #0x1a0
	lsls	r1, r2, #8
	ldrh	r0, [r4, #0x14]
	movs	r2, #0xe2
	adr	r0, #0x1f8
	lsrs	r1, r4, #7
	adr	r0, #0x248
	lsls	r1, r4, #0xb
	adr	r0, #0x88
	lsls	r1, r4, #3
	ldrh	r0, [r4, #0x28]
	lsls	r5, r4, #0x13
	asrs	r0, r0, #0x18
	lsls	r1, r4, #7
	ldrh	r0, [r6, #0x20]
	lsls	r1, r4, #0xf
	adr	r0, #0x300
	lsls	r1, r2, #0x10
	asrs	r4, r4, #0x18
	lsls	r0, r4, #7
	strh	r0, [r6]
	lsls	r1, r4, #0xf
	adr	r0, #0
	lsls	r1, r2, #4
	adr	r0, #0x48
	adr	r4, #0x384
	add	sp, #0x100
	bl	func_02EE2799
	cmp	r4, #0x1a
	adr	r0, #0xf8
	lsls	r1, r4, #3
	strh	r2, [r0, #0x18]
	lsrs	r1, r4, #0x13
	adr	r0, #0x308
	lsls	r1, r4, #3
	adr	r0, #0x208
	lsls	r1, r4, #0x1f
	ldrh	r0, [r4]
	cmp	r4, #0xe1
	adr	r0, #0x1f8
	lsrs	r1, r4, #7
	strh	r0, [r6, #0x38]
	lsls	r1, r4, #0xf
	strh	r0, [r6, #0x10]
	lsls	r1, r4, #3
	stm	r3!, {r4, r5}
	strh	r1, [r4, #0x1e]
	strh	r0, [r2]
	lsls	r1, r4, #3
	adr	r0, #0x240
	lsls	r1, r4, #7
	strh	r0, [r2, #0x2a]
	lsls	r2, r4, #3
	ldr	r5, [sp, #0x80]
	lsrs	r5, r4, #3
	strb	r0, [r0, r4]
	lsrs	r3, r4, #0x13
	strh	r2, [r6, #0x10]
	lsrs	r1, r4, #0x13
	stm	r3!, {r4, r5}
	movs	r0, #0xe1
	ldrh	r0, [r2, #0x30]
	strh	r5, [r4, #0x1e]
	ldrh	r0, [r6, #0x20]
	lsls	r1, r4, #0x13
	ldrh	r0, [r6, #0x30]
	lsrs	r4, r4, #0x13
	adr	r0, #0x80
	movs	r0, #0xe1
	ldrh	r0, [r6, #0x30]
	lsls	r2, r4, #0xf
	adr	r0, #0x380
	lsrs	r1, r0, #0x14
	strb	r0, [r0, r4]
	bhs	loc_030007C1
	vqshl.u64	d16, d10, #0x3f
	ldrh	r0, [r6]
	lsls	r1, r4, #0x13
	adr	r0, #0x240
	strh	r1, [r4, #0x1e]
	adr	r0, #0xc0
	strh	r1, [r4, #0x16]
	adr	r0, #0x88
	movs	r0, #0xe1
	ldrh	r0, [r6, #0x30]
	lsls	r5, r4, #7
	strh	r0, [r2, #0x2a]
	lsls	r2, r4, #0x13
	ldrh	r0, [r4, #0x30]
	lsrs	r4, r4, #3
	strb	r0, [r0, r4]
	movs	r0, #0xe3
	ldrh	r0, [r6, #0x30]
	lsls	r2, r4, #0xf
	adr	r0, #0x380
	lsrs	r1, r0, #0x1c
	strb	r0, [r0, r4]
	lsrs	r3, r4, #3
	movs	r0, r0
	lsrs	r2, r1, #6
	adr	r0, #0x80
	movs	r0, #0xe1
	ldrh	r0, [r4, #0x30]
	lsls	r5, r4, #7
	strh	r0, [r2, #0x2a]
	lsls	r2, r4, #0x13
	ldrh	r0, [r4, #0x30]
	lsrs	r4, r4, #3
	strb	r0, [r0, r4]
	movs	r0, #0xe3
	ldrh	r0, [r6, #0x30]
	lsls	r2, r4, #0xf
	adr	r0, #0x380
	lsrs	r1, r0, #0x1c
	strb	r0, [r0, r4]
	bl	func_02FE484D
	lsls	r2, r3, #0x12
	ldrh	r0, [r2, #0x2e]
	b.w	func_030E32E5
	subs	r0, r5, #3
	cmp	r7, #0xff
	.byte	0xE1
	rors	r0, r6
	stmdb	sp!, {lr}
	b	loc_03000BA6
	movs	r0, r0
	b	func_03000FAA
	strh	r0, [r0]
	b	loc_03000BAE
	adds	r0, #0
	b	loc_03000BB2
	adds	r0, #0x20
	b	func_03000378
	movs	r1, r0
	b	func_03000D7A
	adds	r0, #4
	b	func_03000180
	movs	r1, r0
	b	func_03000F22
	.byte	0xFA
	vsra.u64	d16, d10, #1
	adr	r0, #0x380
	strh	r3, [r4, #6]
	adr	r0, #0x180
	lsls	r3, r4, #3
	adr	r0, #0x300
	lsls	r3, r4, #0xf
	asrs	r0, r0, #0x10
	lsls	r3, r4, #3
	str	r4, [sp, #0x140]
	movs	r5, #5
	adr	r0, #0x150
	lsls	r1, r2, #4
	strh	r0, [r0, #0x22]
	cmp	r0, #0xe2
	adr	r0, #0x1f8
	lsrs	r1, r4, #3
	adr	r0, #0x88
	lsls	r1, r4, #0x1b
	asrs	r0, r0, #0x14
	lsrs	r1, r4, #0x1b
	ldrh	r0, [r6, #0x20]
	lsls	r1, r4, #0xf
	adr	r0, #0x300
	lsrs	r1, r2, #0x18
	adr	r0, #0x388
	adr	r6, #0x384
	add	sp, #0x180
	vld4.32	{d31[], d1[], d3[], d5[]}, [r1:0x80]
	lsrs	r2, r3, #0x10
	adr	r0, #0x308
	lsrs	r1, r4, #0x13
	strh	r2, [r6, #0x10]
	lsrs	r1, r4, #0x13
	stm	r3!, {r4, r5}
	lsrs	r1, r4, #0x13
	adr	r0, #0x200
	cmp	r4, #0xe1
	adr	r0, #0x3b8
	lsls	r1, r4, #0x1f
	ldrh	r0, [r4, #0x30]
	strh	r1, [r4, #0x16]
	adr	r0, #0x80
	strh	r1, [r4, #0x1e]
	ldrh	r0, [r6, #0x20]
	movs	r0, #0xe1
	strh	r0, [r4, #8]
	lsls	r5, r4, #7
	strh	r0, [r0]
	lsls	r2, r4, #0x13
	strh	r0, [r6, #8]
	lsrs	r4, r4, #3
	str	r0, [r0, r0]
	movs	r0, #0xe3
	strh	r0, [r6, #8]
	lsls	r2, r4, #0xf
	adr	r0, #0x40
	lsrs	r1, r0, #0x14
	str	r0, [r0, r0]
	b	loc_03000AC5
	.byte	0xFF
	ldr	r2, [sp, #0x3fc]
	adds	r0, #0x8e
	b	loc_03000C46
	movs	r2, #0x88
	b	loc_03000C4A
	strh	r6, [r0]
	b	loc_03000C4E
	adds	r0, #0x20
	b	func_03000414
	movs	r1, r0
	b	func_03000E16
	movs	r0, #4
	b	func_0300021C
	movs	r0, r1
	b	func_03000FBE
	adds	r0, #0x20
	b	func_03000E24
	asrs	r3, r0, #0x20
	lsls	r0, r4, #6
	movs	r7, r1
	b	func_03000FCA
	movs	r0, r1
	ldrh	r0, [r0, #0x10]
	movs	r0, #8
	b	loc_03000C72
	movs	r0, #0x20
	b	func_03000438
	movs	r1, r0
	b	func_03000E3A
	movs	r0, #4
	b	func_03000240
	movs	r0, r1
	b	func_03000FE2
	adds	r0, #0x20
	b	func_03000E48
	asrs	r3, r0, #0x20
	lsls	r0, r4, #6
	movs	r7, r1
	b	func_03000FEE
	.byte	0xF7
	vshr.u64	d31, d10, #1
	pop	{r0, r6, pc}
	subs	r0, r5, #3
	cmp	r7, #0xff
	lsls	r1, r4, #7
	adr	r0, #0x8c
	lsls	r3, r4, #0xb
	strh	r4, [r5, #0x10]
	lsrs	r2, r4, #3
	bhs	loc_03000985
	lsls	r5, r4, #3
	ldr	r7, [pc, #0]
	lsls	r1, r4, #3
	str	r2, [sp, #0xc0]
	lsrs	r5, r4, #0x1f
	cmp	r5, #0x40
	lsls	r1, r5, #3
	adr	r0, #0x300
	lsls	r3, r4, #7
	adr	r0, #0
	movs	r3, #0xe3
	lsls	r0, r3, #0xc
	lsls	r0, r4, #3
	asrs	r0, r0, #4
	lsls	r1, r4, #0xf
	movs	r0, r0
	lsls	r2, r3, #8
	ldrh	r0, [r0, #0x26]
	lsls	r2, r4, #3
	str	r0, [sp]
	.byte	0xE0
	.byte	0xFA
	vqshrn.u64	d17, q5, #1
	movs	r0, r0
	strb	r2, [r5, #0x13]
	ldr	r7, [sp, #0x40]
	pop	{r0, r2, r5, r6, r7}
	str	r1, [sp, #0x40]
	lsls	r1, r4, #0xf
	lsls	r0, r2, #4
	lsls	r0, r4, #3
	strh	r0, [r3, #8]
	ldr	r1, [r4, #0xc]
	ldr	r7, [sp, #0xc0]
	ldrh	r5, [r4, #0x26]
	str	r3, [sp, #0xc0]
	lsls	r7, r4, #0xb
	strh	r3, [r0, r4]
	lsls	r3, r4, #0xb
	strh	r2, [r3, #8]
	movs	r3, r4
	strh	r0, [r2, #0x10]
	lsls	r5, r4, #7
	adr	r0, #0x40
	lsrs	r3, r4, #3
	stm	r2!, {r4}
	str	r5, [r4, r3]
	ldr	r7, [sp, #0x80]
	sub	sp, #0x194
	bhs	loc_030009E9
	lsls	r1, r4, #3
	strh	r0, [r2, #8]
	sub	sp, #0x184
	stm	r2!, {r4}
	lsls	r1, r4, #3
	lsrs	r0, r0, #0x1c
	lsls	r1, r4, #3
	adr	r0, #0x40
	svc	#0xe1
	stm	r1!, {r4}
	subs	r3, r4, #7
	strh	r0, [r2, #8]
	lsls	r3, r4, #7
	cmp	r1, #0xf0
	lsls	r1, r4, #7
	cmp	r5, #0x40
	lsls	r1, r5, #3
	strh	r0, [r0, r4]
	lsrs	r3, r4, #0x1f
	adr	r0, #0x380
	asrs	r1, r4, #0xf
	cmp	r7, #0xff
	lsls	r1, r2, #4
	pop	{r6, pc}
	lsls	r0, r5, #3
	cmp	r1, #0xf0
	lsrs	r1, r4, #0x1f
	pop	{r6, pc}
	sub	sp, #0x1a0
	stm	r2!, {r4, r5}
	lsls	r1, r4, #3
	ldr	r0, [r6, #0x1c]
	lsrs	r1, r4, #3
	stm	r2!, {r4}
	subs	r5, r4, #3
	cmp	r7, #0xff
	adds	r0, #0xe1
	movs	r4, r0
	str	r3, [r0, r0]
	movs	r4, r0
	.byte	0x03
	ldrb	r0, [r7, #0x1f]
	lsls	r0, r0, #0xc
	lsls	r2, r0, #0xc
	b	func_030010DE
	adds	r0, #0x24
	b	loc_03000564
	movs	r0, #8
	adds	r5, #0xd3
	movs	r0, #1
	movs	r3, #0xa0
	stm	r2!, {r1}
	movs	r3, #0x80
	adds	r0, #8
	b	loc_030005BC
	lsls	r0, r6, #2
	b	func_03000DE0
	asrs	r4, r1, #0x20
	b	func_03000DBE
	adds	r4, r5, r0
	b	func_03000D44
	asrs	r0, r6, #2
	b	func_03000DCC
	movs	r0, #8
	b	loc_030005D0
	vrhadd.u16	d14, d14, d31
	lsls	r0, r0, #8
	lsls	r0, r0, #0x10
	movs	r1, r0
	movs	r0, r0
	lsrs	r0, r6
	push.w	{r0, ip}
	b	loc_03000B1E
	asrs	r1, r0, #5
	b	func_03000DA2
	movs	r1, r0
	b	func_03001108
	movs	r3, r5
	bge	loc_03000A6A
	str	r1, [r0]
	b	func_03000DAE
	adds	r0, #2
	b	func_03000EFE
	subs	r7, #0xa3
	b	loc_03000B7C
	lsrs	r3, r0
	b	func_03000DBA
	b	loc_03000A84
	b	func_03000DBE
	adds	r0, #0x84
	b	func_03000DC2
	stm	r0!, {r1}
	b	func_03000F8C
	movs	r6, r0
	b	func_03000D42
	str	r4, [r0, r4]
	b	loc_030009AE
	strb	r4, [r0]
	b	func_03000DD2
	movs	r3, r1
	add	r2, sp, #0
	asrs	r4, r1, #4
	b	loc_030009BA
	adds	r1, #0xc
	b	loc_03000B9E
	movs	r0, #4
	b	loc_030004C8
	movs	r2, r0
	b	func_03000D48
	stm	r0!, {r0}
	adds	r2, #0x4c
	adds	r1, #0xc
	b	loc_030009CE
	adds	r1, #0xe
	b	loc_030009B2
	b	loc_03000ACC
	b	func_03000DF6
	adds	r0, #1
	b	func_03000FD6
	stm	r0!, {r0, r1, r7}
	b	func_03000DFE
	movs	r6, r0
	b	func_03000D7A
	.byte	0xF3
	vqshlu.s64	d16, d26, #0x3f
	ldrb	r0, [r0, r0]
	lsrs	r1, r4, #0x13
	strh	r1, [r6]
	lsls	r0, r0, #0x10
	asrs	r0, r4, #0xc
	lsrs	r5, r0, #0x18
	strh	r1, [r4]
	lsls	r7, r0, #4
	ldr	r4, [pc, #0x380]
	lsrs	r2, r0, #0x18
	adr	r0, #0x40
	lsls	r1, r4, #7
	movs	r0, r0
	lsls	r2, r5, #7
	strh	r1, [r4]
	lsls	r7, r4, #0xf
	adr	r0, #0x40
	lsls	r1, r4, #7
	asrs	r0, r6
	adr	r3, #0x388
	strh	r7, [r7, #0x18]
	stm	r3!, {r5, r6, r7}
	adr	r0, #0xc0
	lsls	r1, r4, #0x1f
	str	r0, [r0, r4]
	lsls	r1, r4, #0xb
	movs	r0, r0
	lsls	r2, r3, #0xf
	str	r0, [sp, #0x84]
	lsls	r7, r4, #0x17
	strh	r0, [r0, r0]
	bl	func_02DE2B05
	lsls	r2, r7, #4
	strh	r1, [r2, #2]
	lsls	r7, r4, #3
	strb	r0, [r0, r0]
	lsls	r3, r4, #7
	add	r0, r8
	bvc	loc_03000B3B
	vshr.u32	d31, d10, #1
	pop	{r6, pc}
	subs	r0, r5, #3
	cmp	r7, #0xff
	.byte	0xE1
	lsrs	r0, r6
	.byte	0x2D
	lsls	r1, r5, #7
	adr	r0, #0x180
	lsls	r1, r4, #0x1b
	str	r0, [r6]
	mvns	r0, r4
	adr	r0, #0xc4
	lsls	r1, r4, #7
	strh	r0, [r0, r4]
	adds	r1, #0xe3
	movs	r0, r0
	lsls	r2, r3, #3
	adr	r0, #0x1c0
	lsls	r3, r4, #0x1b
	adr	r0, #0xc0
	lsls	r1, r4, #0x13
	asrs	r0, r2, #0xd
	lsls	r5, r4, #0x13
	mov	r0, ip
	lsls	r2, r4, #3
	str	r0, [sp, #0x80]
	lsls	r5, r4, #3
	adr	r0, #0x100
	lsls	r3, r4, #0x13
	movs	r3, #0x20
	lsls	r5, r4, #0xb
	adr	r0, #0x300
	lsls	r3, r4, #0xf
	str	r0, [r6]
	strh	r0, [r4, r7]
	adr	r0, #0x3b0
	lsrs	r1, r4, #0x1b
	ldrb	r0, [r0, r0]
	lsrs	r1, r4, #0xf
	movs	r0, r0
	lsrs	r2, r5, #0x12
	str	r0, [sp, #0x44]
	lsrs	r7, r4, #0x13
	strh	r1, [r6]
	lsls	r0, r4, #0x13
	asrs	r0, r4, #0xc
	lsls	r5, r4, #0xb
	str	r0, [r0, r4]
	lsls	r1, r4, #7
	ldr	r4, [pc, #0x300]
	lsrs	r2, r6, #0x10
	str	r0, [sp, #0xc4]
	lsls	r7, r4, #0x13
	strh	r1, [r6]
	lsrs	r7, r4, #0x13
	adr	r0, #0x100
	lsls	r1, r4, #7
	strh	r0, [r6, #0x20]
	strh	r2, [r4, #0x1e]
	adr	r0, #0x300
	lsrs	r1, r4, #0x1b
	ldrb	r0, [r0, r0]
	bl	func_033E2B95
	lsrs	r2, r7, #0x1a
	ldrb	r0, [r0, r0]
	lsrs	r1, r4, #0x13
	strh	r1, [r6]
	lsls	r0, r0, #0x10
	asrs	r0, r4, #0xc
	lsls	r5, r0, #0x10
	strh	r1, [r4]
	lsls	r7, r0, #4
	ldr	r4, [pc, #0x100]
	lsls	r2, r0, #0x10
	adr	r0, #0x40
	lsls	r1, r4, #7
	asrs	r0, r6
	adr	r3, #0x388
	strh	r7, [r7, #0x18]
	stm	r3!, {r5, r6, r7}
	adr	r0, #0xc0
	lsls	r1, r4, #0x1f
	str	r0, [r0, r4]
	lsls	r1, r4, #0x1b
	str	r0, [r0, #0xc]
	lsls	r0, r4, #0x17
	movs	r0, r0
	lsls	r2, r5, #7
	strh	r1, [r4]
	lsls	r7, r4, #0xf
	adr	r0, #0x40
	lsls	r1, r4, #7
	asrs	r0, r6
	adr	r3, #0x388
	strh	r7, [r7, #0x18]
	stm	r3!, {r5, r6, r7}
	adr	r0, #0xc0
	lsls	r1, r4, #0x1f
	str	r0, [r0, r4]
	lsls	r1, r4, #0xb
	movs	r0, r0
	lsls	r2, r3, #0xf
	str	r0, [sp, #0x84]
	lsls	r7, r4, #0x17
	strh	r0, [r0, r0]
	bl	func_02DE2BED
	ldr	r4, [pc, #0xe8]
	adr	r0, #0xc4
	lsls	r1, r4, #7
	strh	r1, [r2, #2]
	lsls	r7, r4, #7
	strh	r0, [r0, r4]
	ldm	r6, {r0, r1, r5, r6, r7}
	.byte	0xFF
	ldm	r2, {r0, r1, r2, r3, r4, r5, r6, r7}
	lsrs	r0, r6
	pop.w	{r1, r2, r3, r4, r8, sb, sl, fp, ip, sp, lr, pc}
	b	func_03000E68
	ands	r0, r6
	push.w	{ip, lr}
	b	func_03000F52
	ands	r1, r0
	b	func_03000F56
	.byte	0x8E
	.byte	0xFF
	.byte	0xFF
	lsls	r3, r5, #0x17
	adr	r0, #0
	lsls	r1, r4, #0x13
	adr	r0, #0x40
	bkpt	func_000000E1
	.byte	0xFF
	.byte	0xFF
	adds	r0, #0xeb
	pop	{r6, pc}
	subs	r0, r5, #3
	cmp	r7, #0xff
	.byte	0xE1
	ldr	r7, [pc, #0x3c0]
	.byte	0x2D
	subs	r1, r5, #7
	lsls	r0, r2, #0xe
	lsls	r2, r4, #7
	ldrh	r0, [r0, #0xc]
	adr	r3, #0x388
	adr	r0, #0xc8
	subs	r1, r4, #7
	lsls	r0, r6, #0xc
	lsls	r2, r4, #7
	strh	r0, [r4, #0x1a]
	movs	r0, #0xe2
	strh	r0, [r4, #4]
	subs	r2, r4, #7
	adr	r0, #0x14c
	subs	r3, r4, #7
	strh	r0, [r3, #0x2a]
	movs	r5, #0xe2
	adr	r0, #0x120
	lsls	r1, r4, #0x13
	str	r2, [sp, #0x1c0]
	lsls	r4, r4, #0x17
	lsls	r0, r2, #0x1e
	subs	r6, #0xe0
	lsls	r6, r6, #0x1c
	cmp	r1, #0xe2
	strh	r0, [r7, #0x18]
	str	r6, [sp, #0x384]
	lsrs	r3, r0, #0x10
	lsls	r0, r4, #0x13
	str	r1, [sp, #0x2c0]
	lsls	r4, r4, #0x17
	lsrs	r0, r2, #0xe
	subs	r6, #0xe0
	lsrs	r6, r6, #0xc
	cmp	r1, #0xe2
	strh	r0, [r5, #0x1e]
	lsls	r1, r4, #0x13
	lsls	r0, r6, #0x1c
	subs	r6, #0xe0
	lsls	r6, r7, #0x1d
	lsls	r2, r4, #0x1f
	strh	r0, [r7, #0x18]
	str	r6, [sp, #0x384]
	lsrs	r3, r0, #4
	ldr	r0, [sp, #0x380]
	cmp	r4, #0xce
	lsls	r0, r4, #0x13
	lsrs	r0, r6, #0xc
	subs	r6, #0xe0
	lsrs	r6, r7, #0xe
	lsrs	r2, r4, #0xf
	strh	r0, [r5, #0x1e]
	ldrh	r1, [r4, #0x26]
	lsls	r5, r6, #0x15
	add	r4, sp, #0x380
	adr	r0, #0xc8
	ldr	r0, [sp, #0x384]
	cmp	r4, #0x9e
	subs	r6, #0xe0
	lsls	r6, r6, #0xc
	lsls	r2, r4, #0xf
	strh	r0, [r6, #0x3a]
	add	r4, sp, #0x384
	lsls	r2, r2, #0x12
	add	r4, sp, #0x380
	adr	r0, #0xe8
	subs	r6, #0xe1
	lsls	r6, r7, #0xc
	lsls	r2, r4, #0xf
	ldrh	r0, [r2, #0xc]
	lsrs	r1, r4, #7
	strh	r0, [r6, #0x3a]
	lsls	r1, r4, #0x13
	strh	r0, [r6, #2]
	lsrs	r4, r4, #0xb
	str	r0, [r0, r0]
	b	func_0300108D
	vshr.u32	d31, d10, #1
	pop	{r0, r1, r2, r3, r6, pc}
	subs	r0, r5, #3
	cmp	r7, #0xff
	lsls	r1, r4, #3
	movs	r0, r0
	movs	r0, r0
	.size func_03000490, .-func_03000490
