@ reconstruction of hardware.s
@ functions: 289   rom range: 0x007374 - 0x00FE80
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_08007374   stan 0x0800736C   ours 0x08007374 (rom 0x007374)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007374
	.type func_08007374, %function
func_08007374:
	push	{r4, r5, lr}
	ldr	r0, [pc, #0x5c]
	ldr	r2, [r0]
	ldr	r3, [r2]
	adds	r5, r3, #0
	cmp	r3, #0
	beq	.L080073DC
	ldr	r0, [r3]
	str	r0, [r2]
	cmp	r3, #0
	beq	.L080073DC
	subs	r0, r3, #4
	subs	r0, r0, r2
	asrs	r4, r0, #2
	cmp	r4, #0xf
	bhi	.L080073A2
	movs	r0, #0x1f
	ands	r0, r4
	movs	r1, #1
	lsls	r1, r0
	ldr	r0, [r2, #0x44]
	orrs	r0, r1
	str	r0, [r2, #0x44]
.L080073A2:
	adds	r1, r2, #0
	adds	r1, #0x48
	ldrh	r0, [r1]
	adds	r0, #1
	strh	r0, [r1]
	movs	r0, #1
	strh	r0, [r3]
	adds	r1, #2
	ldrh	r0, [r1]
	adds	r0, #1
	ldr	r2, [pc, #0x20]
	cmp	r0, r2
	bls	.L080073BE
	movs	r0, #1
.L080073BE:
	strh	r0, [r5, #2]
	strh	r0, [r1]
	movs	r1, #0xf
	ldrh	r0, [r5, #2]
	ands	r0, r2
	lsls	r0, r0, #4
	adds	r2, r4, #0
	ands	r2, r1
	orrs	r2, r0
	b	.L080073DE
	.word	0x04040000
	.word	0xFFFF0300
	.byte	0x00
	.byte	0x00
.L080073DC:
	movs	r2, #0
.L080073DE:
	adds	r0, r2, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08007374, .-func_08007374

@ ============================================================
@ func_080073E8   stan 0x080073E0   ours 0x080073E8 (rom 0x0073E8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080073E8
	.type func_080073E8, %function
func_080073E8:
	push	{r4, r5, lr}
	adds	r4, r1, #0
	ldr	r0, [pc, #0x70]
	ldr	r3, [r0]
	cmp	r4, #0
	beq	.L08007458
	lsls	r0, r4, #0x1c
	lsrs	r2, r0, #0x1c
	adds	r5, r2, #0
	movs	r0, #0
	cmp	r2, #0xf
	bhi	.L0800740E
	movs	r0, #1
	lsls	r0, r2
	ldr	r1, [r3, #0x44]
	ands	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L0800740E:
	cmp	r0, #0
	beq	.L08007458
	lsls	r0, r2, #2
	adds	r0, #4
	adds	r1, r3, r0
	movs	r2, #0
	lsls	r0, r4, #0xc
	lsrs	r0, r0, #0x10
	ldrh	r4, [r1, #2]
	cmp	r0, r4
	bne	.L08007426
	movs	r2, #1
.L08007426:
	cmp	r2, #0
	beq	.L08007458
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #0
	bne	.L08007458
	strh	r0, [r1, #2]
	ldr	r0, [r3]
	str	r0, [r1]
	str	r1, [r3]
	cmp	r5, #0xf
	bhi	.L0800744E
	movs	r1, #1
	lsls	r1, r5
	ldr	r0, [r3, #0x44]
	bics	r0, r1
	str	r0, [r3, #0x44]
.L0800744E:
	adds	r1, r3, #0
	adds	r1, #0x48
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
.L08007458:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x03000404
	.size func_080073E8, .-func_080073E8

@ ============================================================
@ func_08007464   stan 0x0800745C   ours 0x08007464 (rom 0x007464)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007464
	.type func_08007464, %function
func_08007464:
	push	{r4, lr}
	adds	r3, r1, #0
	ldr	r0, [pc, #0x4c]
	ldr	r2, [r0]
	cmp	r3, #0
	beq	.L080074BE
	lsls	r0, r3, #0x1c
	lsrs	r1, r0, #0x1c
	adds	r4, r1, #0
	movs	r0, #0
	cmp	r1, #0xf
	bhi	.L0800748A
	movs	r0, #1
	lsls	r0, r1
	ldr	r1, [r2, #0x44]
	ands	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L0800748A:
	cmp	r0, #0
	beq	.L080074BE
	lsls	r0, r4, #2
	adds	r0, #4
	adds	r1, r2, r0
	movs	r2, #0
	lsls	r0, r3, #0xc
	lsrs	r0, r0, #0x10
	ldrh	r4, [r1, #2]
	cmp	r0, r4
	bne	.L080074A2
	movs	r2, #1
.L080074A2:
	cmp	r2, #0
	beq	.L080074BE
	ldrh	r2, [r1]
	adds	r0, r2, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	beq	.L080074BC
	adds	r0, r3, #0
	b	.L080074C0
	.word	0x04040000
	.byte	0x00
	.byte	0x03
.L080074BC:
	strh	r2, [r1]
.L080074BE:
	movs	r0, #0
.L080074C0:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08007464, .-func_08007464

@ ============================================================
@ func_080074C8   stan 0x080074C0   ours 0x080074C8 (rom 0x0074C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080074C8
	.type func_080074C8, %function
func_080074C8:
	push	{r4, r5, lr}
	adds	r3, r1, #0
	ldr	r0, [pc, #0x44]
	ldr	r4, [r0]
	cmp	r3, #0
	beq	.L0800750A
	lsls	r0, r3, #0x1c
	lsrs	r2, r0, #0x1c
	adds	r5, r2, #0
	movs	r0, #0
	cmp	r2, #0xf
	bhi	.L080074EE
	movs	r0, #1
	lsls	r0, r2
	ldr	r1, [r4, #0x44]
	ands	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L080074EE:
	cmp	r0, #0
	beq	.L0800750A
	lsls	r1, r2, #2
	adds	r1, r1, r4
	movs	r2, #0
	lsls	r0, r3, #0xc
	lsrs	r0, r0, #0x10
	ldrh	r1, [r1, #6]
	cmp	r0, r1
	bne	.L08007504
	movs	r2, #1
.L08007504:
	adds	r0, r5, #0
	cmp	r2, #0
	bne	.L0800750E
.L0800750A:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800750E:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x03000404
	.size func_080074C8, .-func_080074C8

@ ============================================================
@ func_08007518   stan 0x08007510   ours 0x08007518 (rom 0x007518)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007518
	.type func_08007518, %function
func_08007518:
	push	{r4, lr}
	adds	r2, r1, #0
	ldr	r0, [pc, #0x40]
	ldr	r3, [r0]
	cmp	r2, #0
	beq	.L08007564
	lsls	r0, r2, #0x1c
	lsrs	r1, r0, #0x1c
	adds	r4, r1, #0
	movs	r0, #0
	cmp	r1, #0xf
	bhi	.L0800753E
	movs	r0, #1
	lsls	r0, r1
	ldr	r1, [r3, #0x44]
	ands	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L0800753E:
	cmp	r0, #0
	beq	.L08007564
	lsls	r0, r4, #2
	adds	r0, #4
	adds	r1, r3, r0
	movs	r3, #0
	lsls	r0, r2, #0xc
	lsrs	r0, r0, #0x10
	ldrh	r2, [r1, #2]
	cmp	r0, r2
	bne	.L08007556
	movs	r3, #1
.L08007556:
	cmp	r3, #0
	beq	.L08007564
	ldrh	r0, [r1]
	b	.L08007566
	.word	0x04040000
	.byte	0x00
	.byte	0x03
.L08007564:
	movs	r0, #0
.L08007566:
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x68004802
	.word	0x88003048
	.word	0x00004770
	.word	0x03000404
	.word	0x47702010
	.size func_08007518, .-func_08007518

@ ============================================================
@ sub_08007580   no stan match   ours 0x08007580 (rom 0x007580)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08007580
	.type sub_08007580, %function
sub_08007580:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
	str	r0, [sp, #0x14]
	adds	r4, r1, #0
	movs	r0, #0x14
	bl	sub_080005D4
	adds	r7, r0, #0
	movs	r0, #0
	str	r0, [r7]
	str	r0, [r7, #4]
	adds	r1, r7, #0
	adds	r1, #8
	str	r0, [r1, #4]
	ldrb	r6, [r4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_080D6570
	subs	r0, r6, #1
	lsls	r0, r0, #0x18
	lsrs	r6, r0, #0x18
	cmp	r6, #0xff
	bne	.L080075BA
	b	.L080076FA
.L080075BA:
	add	r0, sp, #4
	mov	sb, r0
.L080075BE:
	mov	r0, sb
	bl	sub_08007130
	mov	r0, sb
	bl	func_08007374
	str	r0, [sp, #8]
	ldr	r4, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r4, r0
	beq	.L080075F6
	cmp	r4, #0
	beq	.L080075EA
	adds	r0, r4, #0
	bl	sub_08007130
	mov	r2, sb
	ldr	r1, [r2, #4]
	adds	r0, r4, #0
	bl	func_08007464
	str	r0, [r4, #4]
.L080075EA:
	ldr	r0, [r7, #4]
	adds	r0, #8
	str	r0, [r7, #4]
	subs	r6, #1
	str	r6, [sp, #0x1c]
	b	.L080076DE
.L080075F6:
	mov	r8, r4
	movs	r0, #1
	str	r0, [sp, #0x10]
	ldr	r1, [r7]
	subs	r0, r4, r1
	asrs	r4, r0, #3
	str	r4, [sp, #0xc]
	add	r2, sp, #0x10
	add	r0, sp, #0xc
	cmp	r4, #1
	bhs	.L0800760E
	adds	r0, r2, #0
.L0800760E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0800762E
	lsls	r4, r0, #3
	adds	r0, r4, #0
	bl	malloc
	str	r4, [sp, #0x18]
	cmp	r0, #0
	bne	.L0800762A
	adds	r0, r4, #0
	bl	func_080D3378
.L0800762A:
	ldr	r1, [r7]
	b	.L08007634
.L0800762E:
	movs	r0, #0
	movs	r2, #0
	str	r2, [sp, #0x18]
.L08007634:
	adds	r5, r0, #0
	mov	sl, r5
	adds	r5, r1, #0
	mov	r4, sl
	subs	r6, #1
	str	r6, [sp, #0x1c]
	cmp	r5, r8
	beq	.L08007660
.L08007644:
	cmp	r4, #0
	beq	.L08007658
	adds	r0, r4, #0
	bl	sub_08007130
	ldr	r1, [r5, #4]
	adds	r0, r4, #0
	bl	func_08007464
	str	r0, [r4, #4]
.L08007658:
	adds	r5, #8
	adds	r4, #8
	cmp	r5, r8
	bne	.L08007644
.L08007660:
	adds	r5, r4, #0
	ldr	r0, [sp, #0x10]
	cmp	r0, #1
	bne	.L08007682
	cmp	r5, #0
	beq	.L0800767E
	adds	r0, r5, #0
	bl	sub_08007130
	mov	r0, sb
	ldr	r1, [r0, #4]
	adds	r0, r5, #0
	bl	func_08007464
	str	r0, [r5, #4]
.L0800767E:
	adds	r5, #8
	b	.L080076AA
.L08007682:
	adds	r6, r0, #0
	adds	r4, r5, #0
	cmp	r6, #0
	beq	.L080076A8
.L0800768A:
	cmp	r4, #0
	beq	.L080076A0
	adds	r0, r4, #0
	bl	sub_08007130
	mov	r2, sb
	ldr	r1, [r2, #4]
	adds	r0, r4, #0
	bl	func_08007464
	str	r0, [r4, #4]
.L080076A0:
	subs	r6, #1
	adds	r4, #8
	cmp	r6, #0
	bne	.L0800768A
.L080076A8:
	adds	r5, r4, #0
.L080076AA:
	ldr	r6, [r7, #4]
	ldr	r4, [r7]
	cmp	r4, r6
	beq	.L080076C8
.L080076B2:
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	adds	r4, #8
	cmp	r4, r6
	bne	.L080076B2
.L080076C8:
	ldr	r0, [r7]
	cmp	r0, #0
	beq	.L080076D2
	bl	free
.L080076D2:
	ldr	r0, [sp, #0x18]
	add	r0, sl
	mov	r1, sl
	str	r1, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L080076DE:
	ldr	r1, [sp, #8]
	mov	r0, sb
	bl	func_080073E8
	mov	r0, sb
	movs	r1, #2
	bl	sub_0800718C
	ldr	r2, [sp, #0x1c]
	lsls	r0, r2, #0x18
	lsrs	r6, r0, #0x18
	cmp	r6, #0xff
	beq	.L080076FA
	b	.L080075BE
.L080076FA:
	ldr	r0, [r7]
	str	r0, [r7, #0x10]
	ldr	r0, [sp, #0x14]
	str	r7, [r0]
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x60012100
	.word	0x00004770
	.size sub_08007580, .-sub_08007580

@ ============================================================
@ func_0800771C   stan 0x08007714   ours 0x0800771C (rom 0x00771C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800771C
	.type func_0800771C, %function
func_0800771C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r7, r0, #0
	mov	r8, r1
	ldr	r0, [r7]
	cmp	r0, #0
	beq	.L0800775C
	adds	r6, r0, #0
	ldr	r5, [r6, #4]
	ldr	r4, [r6]
	cmp	r4, r5
	beq	.L0800774C
.L08007736:
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	adds	r4, #8
	cmp	r4, r5
	bne	.L08007736
.L0800774C:
	ldr	r0, [r6]
	cmp	r0, #0
	beq	.L08007756
	bl	free
.L08007756:
	adds	r0, r6, #0
	bl	sub_08000608
.L0800775C:
	movs	r0, #1
	mov	r1, r8
	ands	r0, r1
	cmp	r0, #0
	beq	.L0800776C
	adds	r0, r7, #0
	bl	sub_08000608
.L0800776C:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0800771C, .-func_0800771C

@ ============================================================
@ func_08007778   stan 0x08007770   ours 0x08007778 (rom 0x007778)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007778
	.type func_08007778, %function
func_08007778:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r7, r0, #0
	ldr	r1, [r1]
	cmp	r1, #0
	beq	.L080077C6
	adds	r6, r1, #0
	ldr	r0, [r6, #4]
	mov	r8, r0
	ldr	r4, [r6, #0x10]
	cmp	r4, r8
	beq	.L080077B0
	mov	sb, r4
.L08007796:
	adds	r5, r4, #0
	adds	r4, #8
	cmp	r4, r8
	bne	.L080077A0
	ldr	r4, [r6]
.L080077A0:
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007518
	cmp	r0, #1
	beq	.L080077C0
	cmp	r4, sb
	bne	.L08007796
.L080077B0:
	adds	r0, r7, #0
	bl	sub_08007130
	ldr	r1, [r4, #4]
	adds	r0, r7, #0
	bl	func_08007464
	b	.L080077D2
.L080077C0:
	str	r4, [r6, #0x10]
	adds	r4, r5, #0
	b	.L080077B0
.L080077C6:
	adds	r0, r7, #0
	bl	sub_08007130
	adds	r0, r7, #0
	bl	func_08007374
.L080077D2:
	str	r0, [r7, #4]
	adds	r0, r7, #0
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08007778, .-func_08007778

@ ============================================================
@ func_080077E4   stan 0x080077DC   ours 0x080077E4 (rom 0x0077E4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080077E4
	.type func_080077E4, %function
func_080077E4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	movs	r1, #0
	ldr	r3, [r5]
	adds	r0, r3, #1
	cmp	r0, #0
	bne	.L080077F6
	movs	r1, #1
.L080077F6:
	cmp	r1, #0
	bne	.L08007842
	movs	r0, #0
	cmp	r3, #0
	bne	.L08007802
	movs	r0, #1
.L08007802:
	cmp	r0, #0
	beq	.L08007822
	movs	r0, #1
	adds	r1, r0, #0
	lsls	r1, r4
	lsls	r0, r1
	subs	r0, #1
	orrs	r3, r0
	str	r3, [r5]
	movs	r0, #0
	b	.L08007844
.L08007818:
	ldr	r0, [r5]
	orrs	r0, r1
	str	r0, [r5]
	adds	r0, r4, #0
	b	.L08007844
.L08007822:
	cmp	r4, #4
	bhi	.L08007842
	movs	r0, #1
	adds	r2, r0, #0
	lsls	r2, r4
	movs	r4, #0
	lsls	r0, r2
	subs	r1, r0, #1
.L08007832:
	adds	r0, r3, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L08007818
	adds	r4, r4, r2
	lsls	r1, r2
	cmp	r1, #0
	bne	.L08007832
.L08007842:
	movs	r0, #0x20
.L08007844:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080077E4, .-func_080077E4

@ ============================================================
@ func_0800784C   stan 0x08007844   ours 0x0800784C (rom 0x00784C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800784C
	.type func_0800784C, %function
func_0800784C:
	push	{r4, lr}
	adds	r3, r0, #0
	adds	r4, r1, #0
	cmp	r2, #4
	bhi	.L0800786C
	movs	r1, #1
	adds	r0, r1, #0
	lsls	r0, r2
	lsls	r1, r0
	subs	r1, #1
	movs	r0, #0x1f
	ands	r0, r4
	lsls	r1, r0
	ldr	r0, [r3]
	bics	r0, r1
	b	.L08007872
.L0800786C:
	cmp	r2, #5
	bne	.L08007874
	movs	r0, #0
.L08007872:
	str	r0, [r3]
.L08007874:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0800784C, .-func_0800784C

@ ============================================================
@ func_0800787C   stan 0x08007874   ours 0x0800787C (rom 0x00787C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800787C
	.type func_0800787C, %function
func_0800787C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x130]
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.L08007894
	b	.L0800799A
.L08007894:
	ldr	r0, [pc, #0x128]
	bl	sub_080005D4
	mov	r8, r0
	str	r4, [sp]
	mov	r1, r8
	adds	r1, #0x20
	mov	r2, sp
	adds	r2, #4
	str	r2, [sp, #0x2c]
	cmp	r8, r1
	beq	.L080078B4
	movs	r2, #0
.L080078AE:
	stm	r0!, {r2}
	cmp	r0, r1
	bne	.L080078AE
.L080078B4:
	mov	r0, r8
	adds	r0, #0x24
	movs	r1, #0x80
	lsls	r1, r1, #1
	movs	r2, #0
	bl	func_080D6EC4
	mov	r1, r8
	str	r0, [r1, #0x20]
	ldr	r1, [pc, #0xfc]
	add	r1, r8
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r1, #1]
	ldr	r2, [pc, #0xf4]
	add	r2, r8
	movs	r4, #1
	mov	r0, r8
	adds	r0, #0x20
	str	r0, [sp, #0x20]
	str	r1, [sp, #0xc]
	movs	r1, #0x92
	lsls	r1, r1, #4
	add	r1, r8
	str	r1, [sp, #0x10]
	ldr	r0, [pc, #0xe0]
	add	r0, r8
	str	r0, [sp, #0x14]
	ldr	r1, [pc, #0xe0]
	add	r1, r8
	str	r1, [sp, #0x18]
	ldr	r0, [pc, #0xdc]
	add	r0, r8
	str	r0, [sp, #0x1c]
	movs	r7, #0
	mov	ip, r4
	movs	r6, #1
	rsbs	r6, r6, #0
.L08007902:
	strb	r7, [r2]
	mov	r1, ip
	strb	r1, [r2, #1]
	adds	r0, r2, #4
	movs	r3, #1
	adds	r2, #0x7c
	str	r2, [sp, #0x28]
	subs	r4, #1
	str	r4, [sp, #0x24]
.L08007914:
	strb	r7, [r0]
	mov	r2, ip
	strb	r2, [r0, #1]
	adds	r2, r0, #4
	movs	r1, #1
	adds	r0, #0x3c
	mov	sb, r0
	subs	r3, #1
	mov	sl, r3
.L08007926:
	strb	r7, [r2]
	mov	r0, ip
	strb	r0, [r2, #1]
	adds	r0, r2, #4
	movs	r3, #1
	adds	r4, r2, #0
	adds	r4, #0x1c
	subs	r5, r1, #1
.L08007936:
	strb	r7, [r0]
	mov	r1, ip
	strb	r1, [r0, #1]
	adds	r1, r0, #4
	movs	r2, #1
	adds	r0, #0xc
	subs	r3, #1
.L08007944:
	stm	r1!, {r7}
	subs	r2, #1
	cmp	r2, r6
	bne	.L08007944
	cmp	r3, r6
	bne	.L08007936
	adds	r2, r4, #0
	adds	r1, r5, #0
	cmp	r1, r6
	bne	.L08007926
	mov	r0, sb
	mov	r3, sl
	cmp	r3, r6
	bne	.L08007914
	ldr	r2, [sp, #0x28]
	ldr	r4, [sp, #0x24]
	cmp	r4, r6
	bne	.L08007902
	movs	r0, #0
	ldr	r2, [sp, #0x10]
	strh	r0, [r2]
	ldr	r1, [sp, #0x14]
	str	r0, [r1]
	ldr	r2, [sp, #0x18]
	strh	r0, [r2]
	ldr	r1, [sp, #0x1c]
	strh	r0, [r1]
	str	r0, [sp, #4]
	mov	r0, r8
	ldr	r2, [sp, #0x20]
	cmp	r8, r2
	beq	.L0800798E
	ldr	r1, [sp, #0x2c]
	ldr	r3, [r1]
.L08007988:
	stm	r0!, {r3}
	cmp	r0, r2
	bne	.L08007988
.L0800798E:
	ldr	r0, [sp, #0xc]
	bl	func_08007ED0
	mov	r2, r8
	ldr	r0, [pc, #0x24]
	str	r2, [r0]
.L0800799A:
	ldr	r0, [pc, #0x20]
	ldr	r1, [r0]
	ldr	r2, [pc, #0x2c]
	adds	r1, r1, r2
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
	ldr	r0, [sp, #8]
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x03000408
	.word	0x0000092C
	.word	0x00000824
	.word	0x00000828
	.word	0x00000924
	.word	0x00000928
	.word	0x0000092A
	.word	0x680A4903
	.word	0x18524903
	.word	0x31016811
	.word	0x47706011
	.word	0x03000408
	.word	0x00000924
	.size func_0800787C, .-func_0800787C

@ ============================================================
@ func_080079F0   stan 0x080079E8   ours 0x080079F0 (rom 0x0079F0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080079F0
	.type func_080079F0, %function
func_080079F0:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r5, r1, #0
	ldr	r6, [pc, #0x30]
	ldr	r2, [r6]
	ldr	r0, [pc, #0x30]
	adds	r1, r2, r0
	ldr	r0, [r1]
	subs	r4, r0, #1
	str	r4, [r1]
	cmp	r4, #0
	bne	.L08007A14
	cmp	r2, #0
	beq	.L08007A12
	adds	r0, r2, #0
	bl	sub_08000608
.L08007A12:
	str	r4, [r6]
.L08007A14:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L08007A22
	adds	r0, r7, #0
	bl	sub_08000608
.L08007A22:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x03000408
	.word	0x00000924
	.size func_080079F0, .-func_080079F0

@ ============================================================
@ func_08007A30   stan 0x08007A28   ours 0x08007A30 (rom 0x007A30)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007A30
	.type func_08007A30, %function
func_08007A30:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	str	r1, [sp]
	str	r2, [sp, #4]
	ldr	r0, [pc, #0x108]
	ldr	r5, [r0]
	ldr	r0, [pc, #0x108]
	adds	r4, r5, r0
	ldrh	r0, [r4]
	cmp	r0, #0
	beq	.L08007A62
	ldr	r1, [pc, #0x104]
	adds	r0, r5, r1
	ldr	r2, [pc, #0x104]
	adds	r1, r5, r2
	ldrh	r1, [r1]
	ldrh	r2, [r4]
	bl	func_08007F8C
	movs	r0, #0
	strh	r0, [r4]
.L08007A62:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L08007B3A
	ldr	r1, [sp]
	adds	r1, r1, r0
	str	r1, [sp, #8]
	movs	r7, #0
	movs	r2, #0x92
	lsls	r2, r2, #4
	adds	r0, r5, r2
	ldrh	r1, [r0]
	str	r4, [sp, #0x14]
	subs	r2, #0xfc
	adds	r2, r5, r2
	str	r2, [sp, #0xc]
	ldr	r2, [pc, #0xd4]
	adds	r2, r5, r2
	str	r2, [sp, #0x10]
	mov	sl, r0
	cmp	r1, #0
	beq	.L08007B20
	movs	r0, #0x24
	adds	r0, r0, r5
	mov	r8, r0
	mov	r6, r8
.L08007A94:
	movs	r0, #0
	cmp	r7, #0xff
	bhi	.L08007AB2
	lsrs	r1, r7, #5
	lsls	r1, r1, #2
	adds	r1, r5, r1
	movs	r0, #0x1f
	ands	r0, r7
	movs	r2, #1
	lsls	r2, r0
	ldr	r1, [r1]
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L08007AB2:
	cmp	r0, #0
	beq	.L08007B0C
	ldrh	r0, [r6]
	lsls	r4, r0, #0x16
	lsrs	r3, r4, #0x16
	ldrb	r0, [r6, #1]
	lsls	r2, r0, #0x1a
	lsrs	r1, r2, #0x1c
	movs	r0, #1
	mov	sb, r0
	lsls	r0, r1
	adds	r0, r3, r0
	ldr	r1, [sp]
	cmp	r1, r0
	bhs	.L08007B0C
	ldr	r0, [sp, #8]
	cmp	r3, r0
	bhs	.L08007B0C
	adds	r1, r3, #0
	lsrs	r2, r2, #0x1c
	ldr	r0, [sp, #0xc]
	bl	func_080080A8
	movs	r0, #0
	strh	r0, [r6, #4]
	ldr	r0, [r5, #0x20]
	str	r0, [r6]
	mov	r1, r8
	str	r1, [r5, #0x20]
	cmp	r7, #0xff
	bhi	.L08007B04
	lsrs	r2, r7, #5
	lsls	r2, r2, #2
	adds	r2, r5, r2
	movs	r0, #0x1f
	ands	r0, r7
	mov	r1, sb
	lsls	r1, r0
	ldr	r0, [r2]
	bics	r0, r1
	str	r0, [r2]
.L08007B04:
	mov	r2, sl
	ldrh	r0, [r2]
	subs	r0, #1
	strh	r0, [r2]
.L08007B0C:
	adds	r6, #8
	movs	r0, #8
	add	r8, r0
	adds	r7, #1
	mov	r1, sl
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L08007B20
	cmp	r7, #0xff
	bls	.L08007A94
.L08007B20:
	ldr	r0, [sp, #0xc]
	ldr	r1, [sp]
	ldr	r2, [sp, #4]
	bl	func_08007EF0
	mov	r2, sp
	ldrh	r0, [r2]
	ldr	r2, [sp, #0x10]
	strh	r0, [r2]
	mov	r1, sp
	ldrh	r2, [r1, #4]
	ldr	r1, [sp, #0x14]
	strh	r2, [r1]
.L08007B3A:
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x03000408
	.word	0x0000092A
	.word	0x00000824
	.word	0x00000928
	.size func_08007A30, .-func_08007A30

@ ============================================================
@ func_08007B5C   stan 0x08007B54   ours 0x08007B5C (rom 0x007B5C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007B5C
	.type func_08007B5C, %function
func_08007B5C:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r1, #0
	ldr	r0, [pc, #0xa0]
	ldr	r4, [r0]
	ldr	r0, [pc, #0xa0]
	adds	r6, r4, r0
	adds	r0, r6, #0
	bl	func_08008028
	adds	r5, r0, #0
	adds	r1, r5, #0
	movs	r0, #0
	ldr	r2, [pc, #0x94]
	mov	ip, r2
	cmp	r5, ip
	bhi	.L08007B7E
	movs	r0, #1
.L08007B7E:
	cmp	r0, #0
	beq	.L08007C24
	adds	r2, r4, #0
	adds	r2, #0x20
	ldr	r3, [r4, #0x20]
	cmp	r3, #0
	beq	.L08007C1C
	ldr	r0, [r3]
	str	r0, [r4, #0x20]
	cmp	r3, #0
	beq	.L08007C1C
	subs	r0, r3, #4
	subs	r0, r0, r2
	asrs	r6, r0, #3
	cmp	r6, #0xff
	bhi	.L08007BB2
	lsrs	r2, r6, #5
	lsls	r2, r2, #2
	adds	r2, r4, r2
	movs	r0, #0x1f
	ands	r0, r6
	movs	r1, #1
	lsls	r1, r0
	ldr	r0, [r2]
	orrs	r0, r1
	str	r0, [r2]
.L08007BB2:
	movs	r0, #0x92
	lsls	r0, r0, #4
	adds	r1, r4, r0
	ldrh	r0, [r1]
	adds	r0, #1
	strh	r0, [r1]
	mov	r2, ip
	ands	r5, r2
	ldrh	r1, [r3]
	ldr	r0, [pc, #0x48]
	ands	r0, r1
	orrs	r0, r5
	strh	r0, [r3]
	movs	r0, #0xf
	ands	r7, r0
	lsls	r2, r7, #2
	ldrb	r1, [r3, #1]
	movs	r0, #0x3d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3, #1]
	movs	r0, #1
	strh	r0, [r3, #2]
	ldr	r0, [pc, #0x30]
	adds	r1, r4, r0
	ldrh	r0, [r1]
	adds	r0, #1
	ldr	r2, [pc, #0x2c]
	cmp	r0, r2
	bls	.L08007BF2
	movs	r0, #1
.L08007BF2:
	strh	r0, [r3, #4]
	strh	r0, [r1]
	lsls	r1, r6, #0x18
	ldrh	r0, [r3, #4]
	ands	r0, r2
	lsls	r0, r0, #8
	lsrs	r1, r1, #0x18
	orrs	r1, r0
	b	.L08007C26
	.word	0x03000408
	.word	0x00000824
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x00000922
	.word	0x0000FFFF
.L08007C1C:
	adds	r0, r6, #0
	adds	r2, r7, #0
	bl	func_080080A8
.L08007C24:
	movs	r1, #0
.L08007C26:
	adds	r0, r1, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08007B5C, .-func_08007B5C

@ ============================================================
@ func_08007C30   stan 0x08007C28   ours 0x08007C30 (rom 0x007C30)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007C30
	.type func_08007C30, %function
func_08007C30:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r3, r1, #0
	ldr	r0, [pc, #0xa0]
	ldr	r6, [r0]
	cmp	r3, #0
	beq	.L08007CD0
	str	r3, [sp]
	mov	r0, sp
	ldrb	r5, [r0]
	movs	r0, #0
	cmp	r5, #0xff
	bhi	.L08007C62
	lsrs	r1, r5, #5
	lsls	r1, r1, #2
	adds	r1, r6, r1
	movs	r0, #0x1f
	ands	r0, r5
	movs	r2, #1
	lsls	r2, r0
	ldr	r1, [r1]
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L08007C62:
	cmp	r0, #0
	beq	.L08007CD0
	adds	r0, r6, #0
	adds	r0, #0x20
	lsls	r1, r5, #3
	adds	r1, #4
	adds	r4, r0, r1
	movs	r1, #0
	lsls	r0, r3, #8
	lsrs	r0, r0, #0x10
	ldrh	r2, [r4, #4]
	cmp	r0, r2
	bne	.L08007C7E
	movs	r1, #1
.L08007C7E:
	cmp	r1, #0
	beq	.L08007CD0
	ldrh	r0, [r4, #2]
	subs	r0, #1
	strh	r0, [r4, #2]
	lsls	r0, r0, #0x10
	lsrs	r7, r0, #0x10
	cmp	r7, #0
	bne	.L08007CD0
	ldr	r1, [pc, #0x48]
	adds	r0, r6, r1
	ldrh	r1, [r4]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrb	r2, [r4, #1]
	lsls	r2, r2, #0x1a
	lsrs	r2, r2, #0x1c
	bl	func_080080A8
	strh	r7, [r4, #4]
	ldr	r0, [r6, #0x20]
	str	r0, [r4]
	str	r4, [r6, #0x20]
	cmp	r5, #0xff
	bhi	.L08007CC4
	lsrs	r2, r5, #5
	lsls	r2, r2, #2
	adds	r2, r6, r2
	movs	r0, #0x1f
	ands	r5, r0
	movs	r1, #1
	lsls	r1, r5
	ldr	r0, [r2]
	bics	r0, r1
	str	r0, [r2]
.L08007CC4:
	movs	r2, #0x92
	lsls	r2, r2, #4
	adds	r1, r6, r2
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
.L08007CD0:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x03000408
	.word	0x00000824
	.size func_08007C30, .-func_08007C30

@ ============================================================
@ func_08007CE0   stan 0x08007CD8   ours 0x08007CE0 (rom 0x007CE0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007CE0
	.type func_08007CE0, %function
func_08007CE0:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r1, #0
	ldr	r0, [pc, #0x5c]
	ldr	r5, [r0]
	cmp	r4, #0
	beq	.L08007D4A
	str	r4, [sp]
	mov	r0, sp
	ldrb	r3, [r0]
	movs	r0, #0
	cmp	r3, #0xff
	bhi	.L08007D12
	lsrs	r1, r3, #5
	lsls	r1, r1, #2
	adds	r1, r5, r1
	movs	r0, #0x1f
	ands	r0, r3
	movs	r2, #1
	lsls	r2, r0
	ldr	r1, [r1]
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L08007D12:
	cmp	r0, #0
	beq	.L08007D4A
	adds	r0, r5, #0
	adds	r0, #0x20
	lsls	r1, r3, #3
	adds	r1, #4
	adds	r1, r0, r1
	movs	r2, #0
	lsls	r0, r4, #8
	lsrs	r0, r0, #0x10
	ldrh	r3, [r1, #4]
	cmp	r0, r3
	bne	.L08007D2E
	movs	r2, #1
.L08007D2E:
	cmp	r2, #0
	beq	.L08007D4A
	ldrh	r2, [r1, #2]
	adds	r0, r2, #1
	strh	r0, [r1, #2]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	beq	.L08007D48
	adds	r0, r4, #0
	b	.L08007D4C
	.word	0x04080000
	.byte	0x00
	.byte	0x03
.L08007D48:
	strh	r2, [r1, #2]
.L08007D4A:
	movs	r0, #0
.L08007D4C:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08007CE0, .-func_08007CE0

@ ============================================================
@ func_08007D54   stan 0x08007D4C   ours 0x08007D54 (rom 0x007D54)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007D54
	.type func_08007D54, %function
func_08007D54:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r1, #0
	ldr	r0, [pc, #0x54]
	ldr	r5, [r0]
	cmp	r4, #0
	beq	.L08007DB4
	str	r4, [sp]
	mov	r0, sp
	ldrb	r3, [r0]
	movs	r0, #0
	cmp	r3, #0xff
	bhi	.L08007D86
	lsrs	r1, r3, #5
	lsls	r1, r1, #2
	adds	r1, r5, r1
	movs	r0, #0x1f
	ands	r0, r3
	movs	r2, #1
	lsls	r2, r0
	ldr	r1, [r1]
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L08007D86:
	cmp	r0, #0
	beq	.L08007DB4
	adds	r0, r5, #0
	adds	r0, #0x20
	lsls	r1, r3, #3
	adds	r1, #4
	adds	r1, r0, r1
	movs	r2, #0
	lsls	r0, r4, #8
	lsrs	r0, r0, #0x10
	ldrh	r3, [r1, #4]
	cmp	r0, r3
	bne	.L08007DA2
	movs	r2, #1
.L08007DA2:
	cmp	r2, #0
	beq	.L08007DB4
	ldrh	r0, [r1]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	b	.L08007DB8
	.word	0x04080000
	.byte	0x00
	.byte	0x03
.L08007DB4:
	movs	r0, #1
	rsbs	r0, r0, #0
.L08007DB8:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08007D54, .-func_08007D54

@ ============================================================
@ func_08007DC0   stan 0x08007DB8   ours 0x08007DC0 (rom 0x007DC0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007DC0
	.type func_08007DC0, %function
func_08007DC0:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r1, #0
	ldr	r0, [pc, #0x54]
	ldr	r5, [r0]
	cmp	r4, #0
	beq	.L08007E20
	str	r4, [sp]
	mov	r0, sp
	ldrb	r3, [r0]
	movs	r0, #0
	cmp	r3, #0xff
	bhi	.L08007DF2
	lsrs	r1, r3, #5
	lsls	r1, r1, #2
	adds	r1, r5, r1
	movs	r0, #0x1f
	ands	r0, r3
	movs	r2, #1
	lsls	r2, r0
	ldr	r1, [r1]
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L08007DF2:
	cmp	r0, #0
	beq	.L08007E20
	adds	r0, r5, #0
	adds	r0, #0x20
	lsls	r1, r3, #3
	adds	r1, #4
	adds	r1, r0, r1
	movs	r2, #0
	lsls	r0, r4, #8
	lsrs	r0, r0, #0x10
	ldrh	r3, [r1, #4]
	cmp	r0, r3
	bne	.L08007E0E
	movs	r2, #1
.L08007E0E:
	cmp	r2, #0
	beq	.L08007E20
	ldrb	r0, [r1, #1]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1c
	b	.L08007E22
	.word	0x04080000
	.byte	0x00
	.byte	0x03
.L08007E20:
	movs	r0, #0xb
.L08007E22:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08007DC0, .-func_08007DC0

@ ============================================================
@ func_08007E2C   stan 0x08007E24   ours 0x08007E2C (rom 0x007E2C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007E2C
	.type func_08007E2C, %function
func_08007E2C:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r1, #0
	ldr	r0, [pc, #0x50]
	ldr	r5, [r0]
	cmp	r4, #0
	beq	.L08007E88
	str	r4, [sp]
	mov	r0, sp
	ldrb	r3, [r0]
	movs	r0, #0
	cmp	r3, #0xff
	bhi	.L08007E5E
	lsrs	r1, r3, #5
	lsls	r1, r1, #2
	adds	r1, r5, r1
	movs	r0, #0x1f
	ands	r0, r3
	movs	r2, #1
	lsls	r2, r0
	ldr	r1, [r1]
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L08007E5E:
	cmp	r0, #0
	beq	.L08007E88
	adds	r0, r5, #0
	adds	r0, #0x20
	lsls	r1, r3, #3
	adds	r1, #4
	adds	r1, r0, r1
	movs	r2, #0
	lsls	r0, r4, #8
	lsrs	r0, r0, #0x10
	ldrh	r3, [r1, #4]
	cmp	r0, r3
	bne	.L08007E7A
	movs	r2, #1
.L08007E7A:
	cmp	r2, #0
	beq	.L08007E88
	ldrh	r0, [r1, #2]
	b	.L08007E8A
	.word	0x04080000
	.byte	0x00
	.byte	0x03
.L08007E88:
	movs	r0, #0
.L08007E8A:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x68004803
	.word	0x01092192
	.word	0x88001840
	.word	0x00004770
	.word	0x03000408
	.word	0x00402080
	.word	0x00004770
	.size func_08007E2C, .-func_08007E2C

@ ============================================================
@ func_08007EB0   stan 0x08007EA8   ours 0x08007EB0 (rom 0x007EB0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007EB0
	.type func_08007EB0, %function
func_08007EB0:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, r4, #4
	bl	func_080D66A4
	adds	r0, r4, #0
	adds	r0, #0x80
	bl	func_080D66A4
	movs	r1, #0
	movs	r0, #1
	strb	r0, [r4]
	strb	r1, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08007EB0, .-func_08007EB0

@ ============================================================
@ func_08007ED0   stan 0x08007EC8   ours 0x08007ED0 (rom 0x007ED0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007ED0
	.type func_08007ED0, %function
func_08007ED0:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x80
	bl	func_080D6714
	adds	r0, r4, #4
	bl	func_080D6714
	movs	r0, #0
	strb	r0, [r4]
	movs	r0, #1
	strb	r0, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08007ED0, .-func_08007ED0

@ ============================================================
@ func_08007EF0   stan 0x08007EE8   ours 0x08007EF0 (rom 0x007EF0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007EF0
	.type func_08007EF0, %function
func_08007EF0:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	ldr	r1, [pc, #0x1c]
	cmp	r4, r1
	bhi	.L08007F7A
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L08007F7A
	cmp	r4, #0
	bne	.L08007F1C
	cmp	r0, r1
	bls	.L08007F1C
	adds	r0, r5, #0
	bl	func_08007EB0
	b	.L08007F7A
	.word	0x03FF0000
	.byte	0x00
	.byte	0x00
.L08007F1C:
	ldr	r0, [pc, #0x64]
	cmp	r4, r0
	bhi	.L08007F3E
	adds	r0, #1
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L08007F34
	adds	r2, r3, #0
.L08007F34:
	ldr	r2, [r2]
	adds	r0, r5, #4
	adds	r1, r4, #0
	bl	func_080D68D0
.L08007F3E:
	ldr	r0, [sp]
	adds	r2, r4, r0
	movs	r3, #0x80
	lsls	r3, r3, #2
	cmp	r2, r3
	bls	.L08007F62
	ldr	r0, [pc, #0x38]
	movs	r1, #0
	cmp	r4, r0
	bls	.L08007F56
	ldr	r0, [pc, #0x34]
	adds	r1, r4, r0
.L08007F56:
	subs	r2, r2, r3
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x80
	bl	func_080D68D0
.L08007F62:
	movs	r1, #0
	ldrb	r0, [r5, #4]
	cmp	r0, #0
	beq	.L08007F74
	adds	r0, r5, #0
	adds	r0, #0x80
	ldrb	r0, [r0]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L08007F74:
	movs	r0, #0
	strb	r1, [r5]
	strb	r0, [r5, #1]
.L08007F7A:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000001FF
	.word	0xFFFFFE00
	.size func_08007EF0, .-func_08007EF0

@ ============================================================
@ func_08007F8C   stan 0x08007F84   ours 0x08007F8C (rom 0x007F8C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007F8C
	.type func_08007F8C, %function
func_08007F8C:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	ldr	r1, [pc, #0x1c]
	cmp	r4, r1
	bhi	.L08008018
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L08008018
	cmp	r4, #0
	bne	.L08007FB8
	cmp	r0, r1
	bls	.L08007FB8
	adds	r0, r5, #0
	bl	func_08007ED0
	b	.L08008018
	.word	0x03FF0000
	.byte	0x00
	.byte	0x00
.L08007FB8:
	ldr	r0, [pc, #0x64]
	adds	r6, r5, #4
	cmp	r4, r0
	bhi	.L08007FDC
	adds	r0, #1
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L08007FD2
	adds	r2, r3, #0
.L08007FD2:
	ldr	r2, [r2]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080D6B04
.L08007FDC:
	ldr	r0, [sp]
	adds	r2, r4, r0
	movs	r3, #0x80
	lsls	r3, r3, #2
	cmp	r2, r3
	bls	.L08008000
	ldr	r0, [pc, #0x34]
	movs	r1, #0
	cmp	r4, r0
	bls	.L08007FF4
	ldr	r0, [pc, #0x30]
	adds	r1, r4, r0
.L08007FF4:
	subs	r2, r2, r3
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x80
	bl	func_080D6B04
.L08008000:
	movs	r0, #0
	strb	r0, [r5]
	movs	r1, #0
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L08008016
	adds	r0, r5, #0
	adds	r0, #0x80
	ldrb	r0, [r0, #1]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L08008016:
	strb	r1, [r5, #1]
.L08008018:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000001FF
	.word	0xFFFFFE00
	.size func_08007F8C, .-func_08007F8C

@ ============================================================
@ func_08008028   stan 0x08008020   ours 0x08008028 (rom 0x008028)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008028
	.type func_08008028, %function
func_08008028:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r7, r1, #0
	cmp	r7, #9
	bhi	.L08008086
	movs	r3, #0
	adds	r4, r6, #4
.L08008038:
	ldrb	r5, [r4]
	cmp	r5, #0
	bne	.L0800807C
	adds	r0, r4, #0
	adds	r1, r7, #0
	str	r3, [sp]
	bl	func_080D6D20
	adds	r2, r0, #0
	movs	r1, #0
	ldr	r0, [pc, #0x28]
	ldr	r3, [sp]
	cmp	r2, r0
	bhi	.L08008056
	movs	r1, #1
.L08008056:
	cmp	r1, #0
	beq	.L0800807C
	strb	r5, [r6, #1]
	movs	r1, #0
	ldrb	r0, [r6, #4]
	cmp	r0, #0
	beq	.L0800806E
	adds	r0, r6, #0
	adds	r0, #0x80
	ldrb	r0, [r0]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L0800806E:
	strb	r1, [r6]
	lsls	r0, r3, #9
	orrs	r0, r2
	b	.L0800809E
	.word	0x01FF0000
	.byte	0x00
	.byte	0x00
.L0800807C:
	adds	r4, #0x7c
	adds	r3, #1
	cmp	r3, #1
	ble	.L08008038
	b	.L0800809A
.L08008086:
	cmp	r7, #0xa
	bne	.L0800809A
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L0800809A
	adds	r0, r6, #0
	bl	func_08007EB0
	movs	r0, #0
	b	.L0800809E
.L0800809A:
	movs	r0, #0x80
	lsls	r0, r0, #3
.L0800809E:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08008028, .-func_08008028

@ ============================================================
@ func_080080A8   stan 0x080080A0   ours 0x080080A8 (rom 0x0080A8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080080A8
	.type func_080080A8, %function
func_080080A8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	cmp	r2, #9
	bhi	.L080080E2
	movs	r0, #0x80
	lsls	r0, r0, #2
	ands	r0, r1
	adds	r5, r4, #4
	adds	r3, r5, #0
	cmp	r0, #0
	beq	.L080080C2
	adds	r3, r4, #0
	adds	r3, #0x80
.L080080C2:
	adds	r0, r3, #0
	bl	func_080D6E78
	movs	r0, #0
	strb	r0, [r4]
	movs	r1, #0
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	beq	.L080080DE
	adds	r0, r4, #0
	adds	r0, #0x80
	ldrb	r0, [r0, #1]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080080DE:
	strb	r1, [r4, #1]
	b	.L080080EC
.L080080E2:
	cmp	r2, #0xa
	bne	.L080080EC
	adds	r0, r4, #0
	bl	func_08007ED0
.L080080EC:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x47707840
	.word	0x47707800
	.size func_080080A8, .-func_080080A8

@ ============================================================
@ sub_080080FC   no stan match   ours 0x080080FC (rom 0x0080FC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080080FC
	.type sub_080080FC, %function
sub_080080FC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	str	r0, [sp]
	movs	r0, #0
	ldr	r1, [sp]
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r1, #1]
	adds	r1, #4
	movs	r3, #1
	movs	r7, #0
	mov	ip, r3
	movs	r6, #1
	rsbs	r6, r6, #0
.L08008120:
	strb	r7, [r1]
	mov	r0, ip
	strb	r0, [r1, #1]
	adds	r0, r1, #4
	movs	r2, #1
	adds	r1, #0x7c
	mov	sl, r1
	subs	r3, #1
	str	r3, [sp, #4]
.L08008132:
	strb	r7, [r0]
	mov	r1, ip
	strb	r1, [r0, #1]
	adds	r1, r0, #4
	movs	r3, #1
	adds	r0, #0x3c
	mov	r8, r0
	subs	r2, #1
	mov	sb, r2
.L08008144:
	strb	r7, [r1]
	mov	r0, ip
	strb	r0, [r1, #1]
	adds	r0, r1, #4
	movs	r2, #1
	adds	r4, r1, #0
	adds	r4, #0x1c
	subs	r5, r3, #1
.L08008154:
	strb	r7, [r0]
	mov	r1, ip
	strb	r1, [r0, #1]
	adds	r3, r0, #4
	movs	r1, #1
	adds	r0, #0xc
	subs	r2, #1
.L08008162:
	stm	r3!, {r7}
	subs	r1, #1
	cmp	r1, r6
	bne	.L08008162
	cmp	r2, r6
	bne	.L08008154
	adds	r1, r4, #0
	adds	r3, r5, #0
	cmp	r3, r6
	bne	.L08008144
	mov	r0, r8
	mov	r2, sb
	cmp	r2, r6
	bne	.L08008132
	mov	r1, sl
	ldr	r3, [sp, #4]
	cmp	r3, r6
	bne	.L08008120
	ldr	r0, [sp]
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB08CB4E0
	.word	0x91069005
	.word	0xF7F820A0
	.word	0x9007FA13
	.word	0x23071C01
	.word	0x24012200
	.word	0x600A4264
	.word	0x1C08604A
	.word	0x60423008
	.word	0x3B013114
	.word	0xD1F642A3
	.word	0x90082000
	.word	0x9A089906
	.word	0x00911888
	.word	0x00891889
	.word	0x188F9A07
	.word	0x1C387806
	.word	0xF0CE1C31
	.word	0x1E70FE7D
	.word	0x0E060600
	.word	0x30019808
	.word	0x2EFF9009
	.word	0xE0A0D100
	.word	0x4689A901
	.word	0xF7FF4648
	.word	0x4648FB3B
	.word	0xF7FF9908
	.word	0x9002FCA7
	.word	0x68F8687C
	.word	0xD0104284
	.word	0xD0082C00
	.word	0xF7FF1C20
	.word	0x464AFB2D
	.word	0x1C206851
	.word	0xFD5AF7FF
	.word	0x68786060
	.word	0x60783008
	.word	0x960A3E01
	.word	0x46A0E073
	.word	0x90042001
	.word	0x1A606839
	.word	0x940310C4
	.word	0xA803AA04
	.word	0xD2002C01
	.word	0x68001C10
	.word	0x28001820
	.word	0x00C4D00B
	.word	0xF0C71C20
	.word	0x940BFC0D
	.word	0xD1022800
	.word	0xF0CB1C20
	.word	0x6839F885
	.word	0x2000E002
	.word	0x920B2200
	.word	0x46AA1C05
	.word	0x46541C0D
	.word	0x960A3E01
	.word	0xD00D4545
	.word	0xD0072C00
	.word	0xF7FF1C20
	.word	0x6869FAF5
	.word	0xF7FF1C20
	.word	0x6060FD23
	.word	0x34083508
	.word	0xD1F14545
	.word	0x98041C25
	.word	0xD10C2801
	.word	0xD0082D00
	.word	0xF7FF1C28
	.word	0x4648FAE3
	.word	0x1C286841
	.word	0xFD10F7FF
	.word	0x35086068
	.word	0x1C06E013
	.word	0x2E001C2C
	.word	0x2C00D00E
	.word	0x1C20D008
	.word	0xFAD2F7FF
	.word	0x6851464A
	.word	0xF7FF1C20
	.word	0x6060FCFF
	.word	0x34083E01
	.word	0xD1F02E00
	.word	0x687E1C25
	.word	0x42B4683C
	.word	0x6861D00A
	.word	0xF7FF1C20
	.word	0x1C20FC99
	.word	0xF7FF2102
	.word	0x3408FB75
	.word	0xD1F442B4
	.word	0x28006838
	.word	0xF0C7D001
	.word	0x980BFBE7
	.word	0x46514450
	.word	0x607D6039
	.word	0x990260F8
	.word	0xF7FF4648
	.word	0x4648FC83
	.word	0xF7FF2102
	.word	0x9A0AFB5F
	.word	0x0E060610
	.word	0xD0002EFF
	.word	0x6838E760
	.word	0x98096138
	.word	0x28079008
	.word	0xE741D800
	.word	0x9A059907
	.word	0x1C106011
	.word	0xBC38B00C
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4708BC02
	.word	0x60012100
	.word	0x00004770
	.size sub_080080FC, .-sub_080080FC

@ ============================================================
@ func_0800836C   stan 0x08008364   ours 0x0800836C (rom 0x00836C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800836C
	.type func_0800836C, %function
func_0800836C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	mov	r8, r0
	mov	sb, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080083BA
	adds	r7, r0, #0
	adds	r5, r7, #0
	adds	r5, #0xa0
.L08008384:
	cmp	r7, r5
	beq	.L080083B4
	subs	r5, #0x14
	ldr	r6, [r5, #4]
	ldr	r4, [r5]
	cmp	r4, r6
	beq	.L080083A8
.L08008392:
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r4, #8
	cmp	r4, r6
	bne	.L08008392
.L080083A8:
	ldr	r0, [r5]
	cmp	r0, #0
	beq	.L08008384
	bl	free
	b	.L08008384
.L080083B4:
	adds	r0, r7, #0
	bl	sub_08000608
.L080083BA:
	movs	r0, #1
	mov	r1, sb
	ands	r0, r1
	cmp	r0, #0
	beq	.L080083CA
	mov	r0, r8
	bl	sub_08000608
.L080083CA:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0800836C, .-func_0800836C

@ ============================================================
@ func_080083D8   stan 0x080083D0   ours 0x080083D8 (rom 0x0083D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080083D8
	.type func_080083D8, %function
func_080083D8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r7, r0, #0
	adds	r4, r2, #0
	ldr	r1, [r1]
	cmp	r1, #0
	beq	.L0800842E
	lsls	r0, r4, #2
	adds	r0, r0, r4
	lsls	r0, r0, #2
	adds	r6, r0, r1
	ldr	r0, [r6, #4]
	mov	r8, r0
	ldr	r4, [r6, #0x10]
	cmp	r4, r8
	beq	.L08008418
	mov	sb, r4
.L080083FE:
	adds	r5, r4, #0
	adds	r4, #8
	cmp	r4, r8
	bne	.L08008408
	ldr	r4, [r6]
.L08008408:
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007E2C
	cmp	r0, #1
	beq	.L08008428
	cmp	r4, sb
	bne	.L080083FE
.L08008418:
	adds	r0, r7, #0
	bl	func_0800787C
	ldr	r1, [r4, #4]
	adds	r0, r7, #0
	bl	func_08007CE0
	b	.L0800843C
.L08008428:
	str	r4, [r6, #0x10]
	adds	r4, r5, #0
	b	.L08008418
.L0800842E:
	adds	r0, r7, #0
	bl	func_0800787C
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_08007B5C
.L0800843C:
	str	r0, [r7, #4]
	adds	r0, r7, #0
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080083D8, .-func_080083D8

@ ============================================================
@ func_0800844C   stan 0x08008444   ours 0x0800844C (rom 0x00844C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800844C
	.type func_0800844C, %function
func_0800844C:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r6, r0, #0
	ldr	r0, [pc, #0x78]
	str	r0, [r6, #4]
	movs	r0, #0x96
	lsls	r0, r0, #3
	bl	sub_080005D4
	adds	r4, r0, #0
	movs	r1, #0x1e
	movs	r2, #4
	bl	func_080091AC
	movs	r5, #0
	str	r5, [r4, #0x24]
	str	r5, [r4, #0x28]
	adds	r0, r4, #0
	adds	r0, #0x2c
	str	r5, [r0, #4]
	adds	r0, #8
	bl	func_080096B8
	adds	r0, r4, #0
	adds	r0, #0x8c
	movs	r1, #0
	movs	r2, #0x20
	bl	func_0800974C
	movs	r1, #0x92
	lsls	r1, r1, #3
	adds	r0, r4, r1
	bl	func_08008988
	ldr	r3, [pc, #0x3c]
	adds	r2, r4, r3
	str	r5, [r2]
	str	r5, [r2, #4]
	ldr	r0, [pc, #0x38]
	str	r0, [r2, #8]
	ldr	r0, [pc, #0x38]
	adds	r1, r4, r0
	str	r1, [r2, #0xc]
	str	r5, [r1]
	str	r5, [r1, #4]
	ldr	r0, [pc, #0x34]
	str	r0, [r1, #8]
	adds	r3, #0xc
	adds	r0, r4, r3
	str	r0, [r2, #0x10]
	str	r1, [r2, #0x14]
	ldrh	r0, [r4, #0x38]
	movs	r1, #8
	orrs	r0, r1
	strh	r0, [r4, #0x38]
	ldr	r1, [pc, #0x24]
	strh	r0, [r1]
	str	r4, [r6]
	adds	r0, r6, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E4F40
	.word	0x00000494
	.word	0x080E4FF4
	.word	0x000004A4
	.word	0x080E5018
	.word	0x04000004
	.size func_0800844C, .-func_0800844C

@ ============================================================
@ func_080084E4   stan 0x080084DC   ours 0x080084E4 (rom 0x0084E4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080084E4
	.type func_080084E4, %function
func_080084E4:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [pc, #0x74]
	str	r0, [r6, #4]
	movs	r0, #0x96
	lsls	r0, r0, #3
	bl	sub_080005D4
	adds	r5, r0, #0
	ldrh	r1, [r4]
	ldrh	r2, [r4, #2]
	bl	func_080091AC
	movs	r4, #0
	str	r4, [r5, #0x24]
	str	r4, [r5, #0x28]
	adds	r0, r5, #0
	adds	r0, #0x2c
	str	r4, [r0, #4]
	adds	r0, #8
	bl	func_080096B8
	adds	r0, r5, #0
	adds	r0, #0x8c
	movs	r1, #0
	movs	r2, #0x20
	bl	func_0800974C
	movs	r1, #0x92
	lsls	r1, r1, #3
	adds	r0, r5, r1
	bl	func_08008988
	ldr	r3, [pc, #0x3c]
	adds	r2, r5, r3
	str	r4, [r2]
	str	r4, [r2, #4]
	ldr	r0, [pc, #0x38]
	str	r0, [r2, #8]
	ldr	r0, [pc, #0x38]
	adds	r1, r5, r0
	str	r1, [r2, #0xc]
	str	r4, [r1]
	str	r4, [r1, #4]
	ldr	r0, [pc, #0x30]
	str	r0, [r1, #8]
	adds	r3, #0xc
	adds	r0, r5, r3
	str	r0, [r2, #0x10]
	str	r1, [r2, #0x14]
	ldrh	r0, [r5, #0x38]
	movs	r1, #8
	orrs	r0, r1
	strh	r0, [r5, #0x38]
	ldr	r1, [pc, #0x20]
	strh	r0, [r1]
	str	r5, [r6]
	adds	r0, r6, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E4F40
	.word	0x00000494
	.word	0x080E4FF4
	.word	0x000004A4
	.word	0x080E5018
	.word	0x04000004
	.size func_080084E4, .-func_080084E4

@ ============================================================
@ func_0800857C   stan 0x08008574   ours 0x0800857C (rom 0x00857C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800857C
	.type func_0800857C, %function
func_0800857C:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #4
	adds	r6, r0, #0
	mov	r8, r1
	ldr	r0, [pc, #0x7c]
	str	r0, [r6, #4]
	movs	r0, #0x96
	lsls	r0, r0, #3
	bl	sub_080005D4
	adds	r4, r0, #0
	movs	r1, #0x1e
	movs	r2, #4
	bl	func_080091AC
	movs	r5, #0
	str	r5, [r4, #0x24]
	str	r5, [r4, #0x28]
	adds	r0, r4, #0
	adds	r0, #0x2c
	str	r5, [r0, #4]
	adds	r0, #8
	bl	func_080096B8
	adds	r0, r4, #0
	adds	r0, #0x8c
	mov	r2, r8
	ldrb	r1, [r2]
	ldrb	r2, [r2, #1]
	bl	func_0800974C
	movs	r3, #0x92
	lsls	r3, r3, #3
	adds	r0, r4, r3
	bl	func_08008988
	ldr	r0, [pc, #0x40]
	adds	r2, r4, r0
	str	r5, [r2]
	str	r5, [r2, #4]
	ldr	r0, [pc, #0x3c]
	str	r0, [r2, #8]
	ldr	r3, [pc, #0x3c]
	adds	r1, r4, r3
	str	r1, [r2, #0xc]
	str	r5, [r1]
	str	r5, [r1, #4]
	ldr	r0, [pc, #0x38]
	str	r0, [r1, #8]
	subs	r3, #4
	adds	r0, r4, r3
	str	r0, [r2, #0x10]
	str	r1, [r2, #0x14]
	ldrh	r0, [r4, #0x38]
	movs	r1, #8
	orrs	r0, r1
	strh	r0, [r4, #0x38]
	ldr	r1, [pc, #0x28]
	strh	r0, [r1]
	str	r4, [r6]
	adds	r0, r6, #0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E4F40
	.word	0x00000494
	.word	0x080E4FF4
	.word	0x000004A4
	.word	0x080E5018
	.word	0x04000004
	.word	0x4646B570
	.word	0xB081B440
	.word	0x1C0D1C06
	.word	0x481F4690
	.word	0x20966070
	.word	0xF7F700C0
	.word	0x1C04FFCD
	.word	0x886A8829
	.word	0xFDB4F000
	.word	0x62652500
	.word	0x1C2062A5
	.word	0x6045302C
	.word	0xF0013008
	.word	0x1C20F831
	.word	0x4642308C
	.word	0x78527811
	.word	0xF874F001
	.word	0x00DB2392
	.word	0xF00018E0
	.word	0x4810F98D
	.word	0x60151822
	.word	0x480F6055
	.word	0x4B0F6090
	.word	0x60D118E1
	.word	0x604D600D
	.word	0x6088480D
	.word	0x18E03B04
	.word	0x61516110
	.word	0x21088F20
	.word	0x87204308
	.word	0x80084909
	.word	0x1C306034
	.word	0xBC08B001
	.word	0xBC704698
	.word	0x4708BC02
	.word	0x080E4F40
	.word	0x00000494
	.word	0x080E4FF4
	.word	0x000004A4
	.word	0x080E5018
	.word	0x04000004
	.size func_0800857C, .-func_0800857C

@ ============================================================
@ func_080086C4   stan 0x080086BC   ours 0x080086C4 (rom 0x0086C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080086C4
	.type func_080086C4, %function
func_080086C4:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x58]
	str	r0, [r5, #4]
	ldr	r0, [r5]
	cmp	r0, #0
	beq	.L0800870E
	adds	r4, r0, #0
	ldr	r1, [pc, #0x50]
	adds	r0, r4, r1
	movs	r1, #2
	bl	func_080098E4
	movs	r1, #0x92
	lsls	r1, r1, #3
	adds	r0, r4, r1
	movs	r1, #2
	bl	func_08008A70
	adds	r0, r4, #0
	adds	r0, #0x24
	ldr	r2, [r0, #4]
	ldr	r1, [r4, #0x24]
	cmp	r1, r2
	beq	.L080086FE
.L080086F8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080086F8
.L080086FE:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08008708
	bl	free
.L08008708:
	adds	r0, r4, #0
	bl	sub_08000608
.L0800870E:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L0800871C
	adds	r0, r5, #0
	bl	sub_08000608
.L0800871C:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E4F40
	.word	0x00000494
	.size func_080086C4, .-func_080086C4

@ ============================================================
@ func_0800872C   stan 0x08008724   ours 0x0800872C (rom 0x00872C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800872C
	.type func_0800872C, %function
func_0800872C:
	push	{r4, lr}
	sub	sp, #0x10
	ldr	r4, [r0]
	adds	r3, r4, #0
	adds	r3, #0x34
	movs	r2, #0
	ldrh	r0, [r4, #0x34]
	movs	r1, #0x80
	orrs	r0, r1
	strh	r0, [r4, #0x34]
	str	r2, [sp]
	str	r2, [sp, #4]
	ldr	r0, [pc, #0x30]
	str	r0, [sp, #8]
	str	r3, [sp, #0xc]
	movs	r0, #0x92
	lsls	r0, r0, #3
	adds	r4, r4, r0
	adds	r0, r4, #0
	bl	sub_08008AE8
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	mov	r1, sp
	bl	sub_080D30CC
	adds	r0, r4, #0
	bl	func_08008AF8
	mov	r0, sp
	movs	r1, #2
	bl	func_080098B4
	add	sp, #0x10
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080E4F30
	.word	0xB084B510
	.word	0x1C236804
	.word	0x22003334
	.word	0x480F8EA1
	.word	0x86A04008
	.word	0x92019200
	.word	0x9002480D
	.word	0x20929303
	.word	0x182400C0
	.word	0xF0001C20
	.word	0x6881F9A1
	.word	0x4669690A
	.word	0xFC8EF0CA
	.word	0xF0001C20
	.word	0x4668F9A1
	.word	0xF0012102
	.word	0xB004F87B
	.word	0xBC01BC10
	.word	0x00004700
	.word	0x0000FF7F
	.word	0x080E4F30
	.size func_0800872C, .-func_0800872C

@ ============================================================
@ func_080087D0   stan 0x080087C8   ours 0x080087D0 (rom 0x0087D0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080087D0
	.type func_080087D0, %function
func_080087D0:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0x4c
	ldr	r5, [r0]
	adds	r2, r5, #0
	adds	r2, #0x34
	ldr	r3, [pc, #0xc4]
	movs	r1, #0
	str	r1, [sp]
	str	r1, [sp, #4]
	ldr	r0, [pc, #0xc0]
	str	r0, [sp, #8]
	str	r2, [sp, #0xc]
	add	r0, sp, #0x10
	mov	r8, r0
	adds	r2, #0x58
	str	r1, [sp, #0x10]
	str	r1, [r0, #4]
	ldr	r0, [pc, #0xb4]
	str	r0, [sp, #0x18]
	str	r2, [sp, #0x1c]
	add	r6, sp, #0x20
	subs	r2, #0x68
	str	r1, [sp, #0x20]
	str	r1, [r6, #4]
	ldr	r0, [pc, #0xa8]
	str	r0, [sp, #0x28]
	str	r2, [sp, #0x2c]
	add	r4, sp, #0x30
	str	r1, [sp, #0x30]
	str	r1, [r4, #4]
	ldr	r0, [pc, #0xa0]
	str	r0, [sp, #0x38]
	add	r2, sp, #0x40
	str	r2, [r4, #0xc]
	str	r3, [sp, #0x48]
	str	r1, [sp, #0x40]
	str	r1, [r2, #4]
	ldr	r0, [pc, #0x98]
	str	r0, [r2, #8]
	add	r0, sp, #0x3c
	str	r0, [r4, #0x10]
	str	r2, [r4, #0x14]
	ldr	r0, [pc, #0x90]
	adds	r1, r5, r0
	adds	r0, r4, #0
	bl	func_08009948
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_08009948
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_08009948
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_08009948
	movs	r0, #0x92
	lsls	r0, r0, #3
	adds	r5, r5, r0
	adds	r0, r5, #0
	bl	sub_08008AE8
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	sub_080D30CC
	adds	r0, r5, #0
	bl	func_08008AF8
	adds	r0, r5, #0
	bl	sub_08008AE8
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x14]
	adds	r1, r4, #0
	bl	sub_080D30CC
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080098E4
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_080098B4
	mov	r0, r8
	movs	r1, #2
	bl	func_080098B4
	mov	r0, sp
	movs	r1, #2
	bl	func_080098B4
	add	sp, #0x4c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E5028
	.word	0x080E4F30
	.word	0x080E4F20
	.word	0x080E4F10
	.word	0x080E4FF4
	.word	0x080E5018
	.word	0x00000494
	.size func_080087D0, .-func_080087D0

@ ============================================================
@ func_080088C0   stan 0x080088B8   ours 0x080088C0 (rom 0x0088C0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080088C0
	.type func_080088C0, %function
func_080088C0:
	push	{lr}
	ldr	r0, [r0]
	bl	func_08009270
	pop	{r0}
	bx	r0
	.word	0x88006800
	.word	0x00004770
	.word	0x88806800
	.word	0x00004770
	.word	0x89006800
	.word	0x00004770
	.word	0x47706800
	.size func_080088C0, .-func_080088C0

@ ============================================================
@ sub_080088E8   no stan match   ours 0x080088E8 (rom 0x0088E8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080088E8
	.type sub_080088E8, %function
sub_080088E8:
	push	{lr}
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r0, [r0]
	bl	func_080092D0
	pop	{r0}
	bx	r0
	.word	0x0409B500
	.word	0x68000C09
	.word	0xFD00F000
	.word	0x4700BC01
	.word	0x89406800
	.word	0x00004770
	.word	0x89806800
	.word	0x00004770
	.word	0x30246800
	.word	0x00004770
	.word	0x30346800
	.word	0x00004770
	.word	0x308C6800
	.word	0x00004770
	.word	0x30246800
	.word	0x00004770
	.word	0x30346800
	.word	0x00004770
	.word	0x308C6800
	.word	0x00004770
	.word	0x49016800
	.word	0x47701840
	.word	0x00000494
	.size sub_080088E8, .-sub_080088E8

@ ============================================================
@ func_08008954   stan 0x0800894C   ours 0x08008954 (rom 0x008954)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008954
	.type func_08008954, %function
func_08008954:
	push	{lr}
	ldr	r0, [r0]
	movs	r1, #0x92
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	sub_08008AE8
	pop	{r1}
	bx	r1
	.word	0x49016800
	.word	0x47701840
	.word	0x00000494
	.size func_08008954, .-func_08008954

@ ============================================================
@ sub_08008974   no stan match   ours 0x08008974 (rom 0x008974)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08008974
	.type sub_08008974, %function
sub_08008974:
	push	{lr}
	ldr	r0, [r0]
	movs	r1, #0x92
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	sub_08008AE8
	pop	{r1}
	bx	r1
	.size sub_08008974, .-sub_08008974

@ ============================================================
@ func_08008988   stan 0x08008980   ours 0x08008988 (rom 0x008988)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008988
	.type func_08008988, %function
func_08008988:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	mov	sb, r0
	movs	r0, #0x6c
	bl	sub_080005D4
	adds	r6, r0, #0
	movs	r2, #0
	str	r2, [r6]
	str	r2, [r6, #4]
	ldr	r0, [pc, #0xb0]
	str	r0, [r6, #8]
	adds	r5, r6, #0
	adds	r5, #0xc
	str	r2, [r6, #0xc]
	str	r2, [r5, #4]
	ldr	r0, [pc, #0xa8]
	mov	ip, r0
	str	r0, [r5, #8]
	adds	r1, r6, #0
	adds	r1, #0x1c
	str	r1, [r5, #0xc]
	str	r2, [r6, #0x1c]
	str	r2, [r1, #4]
	ldr	r4, [pc, #0x9c]
	str	r4, [r1, #8]
	adds	r0, r6, #0
	adds	r0, #0x18
	str	r0, [r5, #0x10]
	str	r1, [r5, #0x14]
	ldr	r3, [pc, #0x94]
	str	r3, [r5, #8]
	movs	r1, #0x28
	adds	r1, r1, r6
	mov	r8, r1
	str	r2, [r6, #0x28]
	str	r2, [r1, #4]
	ldr	r0, [pc, #0x88]
	str	r0, [r1, #8]
	adds	r7, r6, #0
	adds	r7, #0x34
	str	r2, [r6, #0x34]
	str	r2, [r7, #4]
	mov	r0, ip
	str	r0, [r7, #8]
	adds	r1, r6, #0
	adds	r1, #0x44
	str	r1, [r7, #0xc]
	str	r2, [r6, #0x44]
	str	r2, [r1, #4]
	str	r4, [r1, #8]
	adds	r0, r6, #0
	adds	r0, #0x40
	str	r0, [r7, #0x10]
	str	r1, [r7, #0x14]
	str	r3, [r7, #8]
	adds	r0, #0x10
	str	r7, [sp]
	mov	r1, sp
	bl	func_080D70B0
	ldr	r0, [pc, #0x5c]
	str	r0, [r7, #0x30]
	ldr	r0, [pc, #0x5c]
	str	r0, [r7, #8]
	adds	r4, r6, #0
	adds	r4, #0x68
	bl	sub_08008DA4
	movs	r1, #1
	eors	r0, r1
	strb	r0, [r4]
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08008A28
	bl	sub_08008D8C
.L08008A28:
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_080095C8
	adds	r0, r7, #0
	adds	r1, r5, #0
	bl	func_080095C8
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_080095C8
	mov	r1, sb
	str	r6, [r1]
	mov	r0, sb
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E4FB0
	.word	0x080E4FF4
	.word	0x080E5018
	.word	0x080E4FD0
	.word	0x080E4FA0
	.word	0x080E4F4C
	.word	0x080E4F58
	.size func_08008988, .-func_08008988

@ ============================================================
@ func_08008A70   stan 0x08008A68   ours 0x08008A70 (rom 0x008A70)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008A70
	.type func_08008A70, %function
func_08008A70:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r7, r1, #0
	ldr	r5, [r6]
	cmp	r5, #0
	beq	.L08008ACA
	adds	r0, r5, #0
	adds	r0, #0x68
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08008A8A
	bl	sub_08008D98
.L08008A8A:
	adds	r4, r5, #0
	adds	r4, #0x34
	ldr	r0, [pc, #0x50]
	str	r0, [r4, #0x30]
	ldr	r0, [pc, #0x50]
	str	r0, [r4, #8]
	adds	r0, r5, #0
	adds	r0, #0x50
	movs	r1, #0
	bl	func_080D70FC
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080095A4
	adds	r0, r5, #0
	adds	r0, #0x28
	movs	r1, #2
	bl	func_080098B4
	adds	r0, r5, #0
	adds	r0, #0xc
	movs	r1, #2
	bl	func_080095A4
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_080098B4
	adds	r0, r5, #0
	bl	sub_08000608
.L08008ACA:
	movs	r0, #1
	ands	r0, r7
	cmp	r0, #0
	beq	.L08008AD8
	adds	r0, r6, #0
	bl	sub_08000608
.L08008AD8:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4F4C
	.word	0x080E4F58
	.word	0x300C6800
	.word	0x00004770
	.word	0x300C6800
	.word	0x00004770
	.size func_08008A70, .-func_08008A70

@ ============================================================
@ func_08008AF8   stan 0x08008AF0   ours 0x08008AF8 (rom 0x008AF8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008AF8
	.type func_08008AF8, %function
func_08008AF8:
	push	{lr}
	movs	r0, #1
	bl	func_08000568
	pop	{r0}
	bx	r0
	.size func_08008AF8, .-func_08008AF8

@ ============================================================
@ func_08008B04   stan 0x08008AFC   ours 0x08008B04 (rom 0x008B04)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008B04
	.type func_08008B04, %function
func_08008B04:
	push	{lr}
	bl	sub_080D1A0C
	bl	sub_080D2094
	pop	{r0}
	bx	r0
	.size func_08008B04, .-func_08008B04

@ ============================================================
@ func_08008B14   stan 0x08008B0C   ours 0x08008B14 (rom 0x008B14)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008B14
	.type func_08008B14, %function
func_08008B14:
	push	{lr}
	bl	sub_080D13B0
	movs	r0, #1
	pop	{r1}
	bx	r1
	.size func_08008B14, .-func_08008B14

@ ============================================================
@ func_08008B20   stan 0x08008B18   ours 0x08008B20 (rom 0x008B20)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008B20
	.type func_08008B20, %function
func_08008B20:
	push	{lr}
	bl	sub_080D1A84
	movs	r0, #1
	pop	{r1}
	bx	r1
	.size func_08008B20, .-func_08008B20

@ ============================================================
@ func_08008B2C   stan 0x08008B24   ours 0x08008B2C (rom 0x008B2C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008B2C
	.type func_08008B2C, %function
func_08008B2C:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x20]
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	cmp	r2, r1
	blo	.L08008B42
	adds	r0, r2, #0
	bl	__umodsi3
	adds	r2, r0, #0
.L08008B42:
	ldr	r0, [pc, #0x14]
	lsls	r1, r2, #1
	adds	r1, r1, r2
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r0, [r1]
	pop	{r1}
	bx	r1
	.word	0x00000005
	.word	0x0813BCF8
	.size func_08008B2C, .-func_08008B2C

@ ============================================================
@ func_08008B5C   stan 0x08008B54   ours 0x08008B5C (rom 0x008B5C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008B5C
	.type func_08008B5C, %function
func_08008B5C:
	push	{r4, lr}
	adds	r4, r0, #0
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x18
	bl	func_08008B2C
	str	r0, [r4]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08008B5C, .-func_08008B5C

@ ============================================================
@ func_08008B74   stan 0x08008B6C   ours 0x08008B74 (rom 0x008B74)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008B74
	.type func_08008B74, %function
func_08008B74:
	push	{lr}
	lsls	r1, r1, #0x10
	ldr	r0, [r0]
	ldr	r2, [pc, #0x10]
	lsrs	r1, r1, #0xd
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D21C4
	pop	{r0}
	bx	r0
	.word	0x0813BD34
	.size func_08008B74, .-func_08008B74

@ ============================================================
@ func_08008B90   stan 0x08008B88   ours 0x08008B90 (rom 0x008B90)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008B90
	.type func_08008B90, %function
func_08008B90:
	push	{lr}
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x1c]
	lsrs	r1, r1, #0xd
	adds	r1, r1, r2
	ldr	r1, [r1]
	ldr	r2, [r0]
	ldr	r0, [r2]
	cmp	r0, r1
	bne	.L08008BAA
	ldr	r0, [r2, #4]
	cmp	r0, #0
	bge	.L08008BB0
.L08008BAA:
	adds	r0, r2, #0
	bl	sub_080D21C4
.L08008BB0:
	pop	{r0}
	bx	r0
	.word	0x0813BD34
	.size func_08008B90, .-func_08008B90

@ ============================================================
@ func_08008BB8   stan 0x08008BB0   ours 0x08008BB8 (rom 0x008BB8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008BB8
	.type func_08008BB8, %function
func_08008BB8:
	push	{lr}
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x14]
	lsrs	r1, r1, #0xd
	adds	r1, r1, r2
	ldr	r1, [r1]
	ldr	r2, [r0]
	ldr	r0, [r2]
	cmp	r0, r1
	beq	.L08008BD8
	adds	r0, r2, #0
	bl	sub_080D21C4
	b	.L08008BE4
	.word	0x0813BD34
.L08008BD8:
	ldr	r0, [r2, #4]
	cmp	r0, #0
	bge	.L08008BE4
	adds	r0, r2, #0
	bl	sub_080D1BF0
.L08008BE4:
	pop	{r0}
	bx	r0
	.size func_08008BB8, .-func_08008BB8

@ ============================================================
@ func_08008BE8   stan 0x08008BE0   ours 0x08008BE8 (rom 0x008BE8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008BE8
	.type func_08008BE8, %function
func_08008BE8:
	push	{lr}
	ldr	r0, [r0]
	bl	sub_080D22A8
	pop	{r0}
	bx	r0
	.word	0x6800B500
	.word	0xFFFAF0C8
	.word	0x4700BC01
	.size func_08008BE8, .-func_08008BE8

@ ============================================================
@ func_08008C00   stan 0x08008BF8   ours 0x08008C00 (rom 0x008C00)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008C00
	.type func_08008C00, %function
func_08008C00:
	push	{lr}
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r0, [r0]
	bl	sub_080D1C28
	pop	{r0}
	bx	r0
	.word	0x0409B500
	.word	0x68000C09
	.word	0xF80EF0C9
	.word	0x4700BC01
	.word	0x0409B500
	.word	0x68000C09
	.word	0xF816F0C9
	.word	0x4700BC01
	.size func_08008C00, .-func_08008C00

@ ============================================================
@ func_08008C30   stan 0x08008C28   ours 0x08008C30 (rom 0x008C30)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008C30
	.type func_08008C30, %function
func_08008C30:
	push	{lr}
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r0, [r0]
	bl	sub_080D2A10
	pop	{r0}
	bx	r0
	.size func_08008C30, .-func_08008C30

@ ============================================================
@ func_08008C40   stan 0x08008C38   ours 0x08008C40 (rom 0x008C40)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008C40
	.type func_08008C40, %function
func_08008C40:
	push	{lr}
	adds	r3, r1, #0
	adds	r1, r2, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r0, [r0]
	adds	r2, r3, #0
	bl	sub_080D2A38
	pop	{r0}
	bx	r0
	.size func_08008C40, .-func_08008C40

@ ============================================================
@ func_08008C5C   stan 0x08008C54   ours 0x08008C5C (rom 0x008C5C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008C5C
	.type func_08008C5C, %function
func_08008C5C:
	push	{lr}
	adds	r3, r1, #0
	adds	r1, r2, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r0, [r0]
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	adds	r2, r3, #0
	bl	sub_080D2AA0
	pop	{r0}
	bx	r0
	.size func_08008C5C, .-func_08008C5C

@ ============================================================
@ func_08008C78   stan 0x08008C70   ours 0x08008C78 (rom 0x008C78)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008C78
	.type func_08008C78, %function
func_08008C78:
	push	{lr}
	adds	r3, r1, #0
	adds	r1, r2, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r0, [r0]
	lsls	r3, r3, #0x18
	asrs	r3, r3, #0x18
	adds	r2, r3, #0
	bl	sub_080D2B14
	pop	{r0}
	bx	r0
	.size func_08008C78, .-func_08008C78

@ ============================================================
@ func_08008C94   stan 0x08008C8C   ours 0x08008C94 (rom 0x008C94)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008C94
	.type func_08008C94, %function
func_08008C94:
	push	{lr}
	adds	r3, r1, #0
	adds	r1, r2, #0
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r0, [r0]
	adds	r2, r3, #0
	bl	sub_080D2B9C
	pop	{r0}
	bx	r0
	.size func_08008C94, .-func_08008C94

@ ============================================================
@ func_08008CB0   stan 0x08008CA8   ours 0x08008CB0 (rom 0x008CB0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008CB0
	.type func_08008CB0, %function
func_08008CB0:
	push	{lr}
	adds	r3, r1, #0
	adds	r1, r2, #0
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r0, [r0]
	adds	r2, r3, #0
	bl	sub_080D2C10
	pop	{r0}
	bx	r0
	.size func_08008CB0, .-func_08008CB0

@ ============================================================
@ func_08008CCC   stan 0x08008CC4   ours 0x08008CCC (rom 0x008CCC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008CCC
	.type func_08008CCC, %function
func_08008CCC:
	push	{lr}
	ldr	r0, [r0]
	bl	sub_080D1C80
	pop	{r0}
	bx	r0
	.size func_08008CCC, .-func_08008CCC

@ ============================================================
@ func_08008CD8   stan 0x08008CD0   ours 0x08008CD8 (rom 0x008CD8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008CD8
	.type func_08008CD8, %function
func_08008CD8:
	ldr	r0, [r0]
	ldr	r0, [r0, #4]
	lsrs	r0, r0, #0x1f
	movs	r1, #1
	eors	r0, r1
	bx	lr
	ldr	r0, [r0]
	ldrh	r0, [r0, #4]
	bx	lr
	movs	r0, r0
	ldr	r0, [r0]
	ldrb	r0, [r0, #8]
	bx	lr
	movs	r0, r0
	ldr	r0, [r0]
	ldrb	r0, [r0, #9]
	bx	lr
	movs	r0, r0
	ldr	r0, [r0]
	ldr	r0, [r0, #0xc]
	bx	lr
	movs	r0, r0
	.size func_08008CD8, .-func_08008CD8

@ ============================================================
@ sub_08008D04   no stan match   ours 0x08008D04 (rom 0x008D04)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08008D04
	.type sub_08008D04, %function
sub_08008D04:
	push	{lr}
	sub	sp, #4
	mov	r0, sp
	movs	r1, #0
	bl	func_08008B5C
	ldr	r0, [sp]
	add	sp, #4
	pop	{r1}
	bx	r1
	.word	0xB081B500
	.word	0x06094904
	.word	0x46680E09
	.word	0xFF1AF7FF
	.word	0xB0019800
	.word	0x4708BC02
	.word	0x00000005
	.word	0x31406801
	.word	0x47706001
	.word	0x39406801
	.word	0x47706001
	.size sub_08008D04, .-sub_08008D04

@ ============================================================
@ func_08008D44   stan 0x08008D3C   ours 0x08008D44 (rom 0x008D44)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008D44
	.type func_08008D44, %function
func_08008D44:
	push	{lr}
	sub	sp, #4
	lsls	r0, r0, #0x10
	ldr	r1, [pc, #0x14]
	lsrs	r0, r0, #0xd
	adds	r0, r0, r1
	ldrb	r1, [r0, #4]
	mov	r0, sp
	bl	func_08008B5C
	ldr	r0, [sp]
	add	sp, #4
	pop	{r1}
	bx	r1
	.word	0x0813BD34
	.word	0x49030400
	.word	0x18400B40
	.word	0x78006800
	.word	0x00004770
	.word	0x0813BD34
	.word	0x49030400
	.word	0x18400B40
	.word	0x78806800
	.word	0x00004770
	.word	0x0813BD34
	.word	0xF0C9B500
	.word	0xBC01F9BF
	.word	0x00004700
	.size func_08008D44, .-func_08008D44

@ ============================================================
@ sub_08008D98   no stan match   ours 0x08008D98 (rom 0x008D98)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08008D98
	.type sub_08008D98, %function
sub_08008D98:
	push	{lr}
	bl	sub_080D2094
	pop	{r0}
	bx	r0
	.word	0x68004801
	.word	0x47700FC0
	.word	0x040000C4
	.size sub_08008D98, .-sub_08008D98

@ ============================================================
@ func_08008DB0   stan 0x08008DA8   ours 0x08008DB0 (rom 0x008DB0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008DB0
	.type func_08008DB0, %function
func_08008DB0:
	push	{lr}
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	bl	sub_080D1A90
	pop	{r0}
	bx	r0
	.size func_08008DB0, .-func_08008DB0

@ ============================================================
@ func_08008DC0   stan 0x08008DB8   ours 0x08008DC0 (rom 0x008DC0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008DC0
	.type func_08008DC0, %function
func_08008DC0:
	push	{lr}
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	bl	sub_080D1ABC
	pop	{r0}
	bx	r0
	.size func_08008DC0, .-func_08008DC0

@ ============================================================
@ sub_08008DD0   no stan match   ours 0x08008DD0 (rom 0x008DD0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08008DD0
	.type sub_08008DD0, %function
sub_08008DD0:
	push	{lr}
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	bl	sub_080D1B08
	pop	{r0}
	bx	r0
	.size sub_08008DD0, .-sub_08008DD0

@ ============================================================
@ sub_08008DE0   no stan match   ours 0x08008DE0 (rom 0x008DE0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08008DE0
	.type sub_08008DE0, %function
sub_08008DE0:
	push	{lr}
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	bl	sub_080D1B5C
	pop	{r0}
	bx	r0
	.size sub_08008DE0, .-sub_08008DE0

@ ============================================================
@ sub_08008DF0   no stan match   ours 0x08008DF0 (rom 0x008DF0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08008DF0
	.type sub_08008DF0, %function
sub_08008DF0:
	push	{lr}
	bl	sub_080D1BC4
	pop	{r0}
	bx	r0
	.size sub_08008DF0, .-sub_08008DF0

@ ============================================================
@ sub_08008DFC   no stan match   ours 0x08008DFC (rom 0x008DFC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08008DFC
	.type sub_08008DFC, %function
sub_08008DFC:
	push	{lr}
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	bl	sub_080D1B90
	pop	{r0}
	bx	r0
	.size sub_08008DFC, .-sub_08008DFC

@ ============================================================
@ sub_08008E0C   no stan match   ours 0x08008E0C (rom 0x008E0C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08008E0C
	.type sub_08008E0C, %function
sub_08008E0C:
	push	{lr}
	bl	sub_080D1BFC
	pop	{r0}
	bx	r0
	.word	0x06004801
	.word	0x47700E00
	.word	0x00000005
	.word	0x06004801
	.word	0x47700E00
	.word	0x000000D3
	.size sub_08008E0C, .-sub_08008E0C

@ ============================================================
@ sub_08008E30   no stan match   ours 0x08008E30 (rom 0x008E30)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08008E30
	.type sub_08008E30, %function
sub_08008E30:
	push	{lr}
	cmp	r2, #0
	beq	.L08008E62
	orrs	r1, r0
	orrs	r1, r2
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	bne	.L08008E62
	movs	r0, #3
	ands	r1, r0
	cmp	r1, #0
	bne	.L08008E56
	lsls	r0, r2, #0xe
	lsrs	r2, r0, #0x10
	movs	r0, #0x84
	lsls	r0, r0, #0x18
	orrs	r2, r0
	b	.L08008E64
.L08008E56:
	lsls	r0, r2, #0xf
	lsrs	r2, r0, #0x10
	movs	r0, #0x80
	lsls	r0, r0, #0x18
	orrs	r2, r0
	b	.L08008E64
.L08008E62:
	movs	r2, #0
.L08008E64:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size sub_08008E30, .-sub_08008E30

@ ============================================================
@ func_08008E6C   stan 0x08008E64   ours 0x08008E6C (rom 0x008E6C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008E6C
	.type func_08008E6C, %function
func_08008E6C:
	push	{r4, lr}
	cmp	r0, #0
	beq	.L08008EB4
	cmp	r1, #0
	beq	.L08008EB4
	adds	r4, r0, #0
	cmp	r2, #0
	beq	.L08008EAA
	adds	r3, r4, #0
	orrs	r3, r1
	orrs	r3, r2
	movs	r0, #1
	ands	r0, r3
	cmp	r0, #0
	bne	.L08008EAA
	movs	r0, #3
	ands	r3, r0
	cmp	r3, #0
	bne	.L08008E9E
	lsls	r0, r2, #0xe
	lsrs	r2, r0, #0x10
	movs	r0, #0x84
	lsls	r0, r0, #0x18
	orrs	r2, r0
	b	.L08008EAC
.L08008E9E:
	lsls	r0, r2, #0xf
	lsrs	r2, r0, #0x10
	movs	r0, #0x80
	lsls	r0, r0, #0x18
	orrs	r2, r0
	b	.L08008EAC
.L08008EAA:
	movs	r2, #0
.L08008EAC:
	ldr	r3, [pc, #0xc]
	adds	r0, r4, #0
	bl	func_080D0674
.L08008EB4:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x040000D4
	.size func_08008E6C, .-func_08008E6C

@ ============================================================
@ func_08008EC0   stan 0x08008EB8   ours 0x08008EC0 (rom 0x008EC0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008EC0
	.type func_08008EC0, %function
func_08008EC0:
	push	{lr}
	sub	sp, #4
	str	r0, [sp]
	cmp	r1, #0
	beq	.L08008F0A
	cmp	r2, #0
	beq	.L08008EFA
	adds	r3, r1, #0
	orrs	r3, r2
	movs	r0, #1
	ands	r0, r3
	cmp	r0, #0
	bne	.L08008EFA
	movs	r0, #3
	ands	r3, r0
	cmp	r3, #0
	bne	.L08008EEE
	lsls	r0, r2, #0xe
	lsrs	r2, r0, #0x10
	movs	r0, #0x84
	lsls	r0, r0, #0x18
	orrs	r2, r0
	b	.L08008EFC
.L08008EEE:
	lsls	r0, r2, #0xf
	lsrs	r2, r0, #0x10
	movs	r0, #0x80
	lsls	r0, r0, #0x18
	orrs	r2, r0
	b	.L08008EFC
.L08008EFA:
	movs	r2, #0
.L08008EFC:
	movs	r0, #0x80
	lsls	r0, r0, #0x11
	orrs	r2, r0
	ldr	r3, [pc, #0xc]
	mov	r0, sp
	bl	func_080D0674
.L08008F0A:
	add	sp, #4
	pop	{r0}
	bx	r0
	.word	0x040000D4
	.size func_08008EC0, .-func_08008EC0

@ ============================================================
@ func_08008F14   stan 0x08008F0C   ours 0x08008F14 (rom 0x008F14)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008F14
	.type func_08008F14, %function
func_08008F14:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	cmp	r5, #0
	beq	.L08008F52
	cmp	r2, #0
	beq	.L08008F52
	cmp	r3, #0
	beq	.L08008F52
	orrs	r1, r2
	orrs	r1, r3
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	bne	.L08008F52
	movs	r0, #3
	ands	r1, r0
	cmp	r1, #0
	bne	.L08008F46
	lsls	r0, r3, #0xe
	lsrs	r3, r0, #0x10
	movs	r0, #0x84
	lsls	r0, r0, #0x18
	orrs	r3, r0
	b	.L08008F54
.L08008F46:
	lsls	r0, r3, #0xf
	lsrs	r3, r0, #0x10
	movs	r0, #0x80
	lsls	r0, r0, #0x18
	orrs	r3, r0
	b	.L08008F54
.L08008F52:
	movs	r3, #0
.L08008F54:
	movs	r0, #0
	str	r0, [r4]
	str	r5, [r4, #4]
	str	r2, [r4, #8]
	str	r3, [r4, #0xc]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08008F14, .-func_08008F14

@ ============================================================
@ func_08008F68   stan 0x08008F60   ours 0x08008F68 (rom 0x008F68)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008F68
	.type func_08008F68, %function
func_08008F68:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	cmp	r2, #0
	beq	.L08008FAC
	cmp	r3, #0
	beq	.L08008FA2
	adds	r1, r2, #0
	orrs	r1, r3
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	bne	.L08008FA2
	movs	r0, #3
	ands	r1, r0
	cmp	r1, #0
	bne	.L08008F96
	lsls	r0, r3, #0xe
	lsrs	r3, r0, #0x10
	movs	r0, #0x84
	lsls	r0, r0, #0x18
	orrs	r3, r0
	b	.L08008FA4
.L08008F96:
	lsls	r0, r3, #0xf
	lsrs	r3, r0, #0x10
	movs	r0, #0x80
	lsls	r0, r0, #0x18
	orrs	r3, r0
	b	.L08008FA4
.L08008FA2:
	movs	r3, #0
.L08008FA4:
	movs	r1, #0x80
	lsls	r1, r1, #0x11
	orrs	r1, r3
	b	.L08008FAE
.L08008FAC:
	movs	r1, #0
.L08008FAE:
	movs	r0, #1
	str	r0, [r4]
	str	r5, [r4, #4]
	str	r2, [r4, #8]
	str	r1, [r4, #0xc]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xB081B510
	.word	0x68541C02
	.word	0x28016810
	.word	0x9400D101
	.word	0x6891466C
	.word	0x4B0468D2
	.word	0xF0C71C20
	.word	0xB001FB4B
	.word	0xBC01BC10
	.word	0x00004700
	.word	0x040000D4
	.size func_08008F68, .-func_08008F68

@ ============================================================
@ func_08008FEC   stan 0x08008FE4   ours 0x08008FEC (rom 0x008FEC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08008FEC
	.type func_08008FEC, %function
func_08008FEC:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r1, #0
	ldr	r6, [pc, #0x2c]
	adds	r4, r0, #0
	cmp	r4, r5
	beq	.L08009018
.L08008FFA:
	ldr	r3, [r4, #4]
	ldr	r0, [r4]
	cmp	r0, #1
	bne	.L08009006
	str	r3, [sp]
	mov	r3, sp
.L08009006:
	ldr	r1, [r4, #8]
	ldr	r2, [r4, #0xc]
	adds	r0, r3, #0
	adds	r3, r6, #0
	bl	func_080D0674
	adds	r4, #0x10
	cmp	r4, r5
	bne	.L08008FFA
.L08009018:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x040000D4
	.word	0xB082B5F0
	.word	0x684C1C01
	.word	0x28016808
	.word	0x9400D101
	.word	0x68CE466C
	.word	0x2080688F
	.word	0x403004C0
	.word	0xD0212800
	.word	0x40354D0F
	.word	0x402B2307
	.word	0x2D001AED
	.word	0x2B00D101
	.word	0x1AF2D110
	.word	0x1C391C20
	.word	0xF0C99301
	.word	0x00A9FF51
	.word	0x2080187F
	.word	0x40300440
	.word	0x28009B01
	.word	0x1864D100
	.word	0xD00C2B00
	.word	0x1C201B72
	.word	0xF0C91C39
	.word	0xE006FF43
	.word	0x0000FFFF
	.word	0x1C391C20
	.word	0xF0C91C32
	.word	0xB002FF3B
	.word	0xBC01BCF0
	.word	0x00004700
	.size func_08008FEC, .-func_08008FEC

@ ============================================================
@ func_0800909C   stan 0x08009094   ours 0x0800909C (rom 0x00909C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800909C
	.type func_0800909C, %function
func_0800909C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #8
	mov	sb, r1
	adds	r7, r0, #0
	cmp	r7, sb
	beq	.L08009124
.L080090AE:
	ldr	r4, [r7, #4]
	ldr	r0, [r7]
	cmp	r0, #1
	bne	.L080090BA
	str	r4, [sp]
	mov	r4, sp
.L080090BA:
	ldr	r6, [r7, #0xc]
	ldr	r3, [r7, #8]
	movs	r0, #0x80
	lsls	r0, r0, #0x13
	ands	r0, r6
	cmp	r0, #0
	beq	.L08009114
	ldr	r5, [pc, #0x44]
	ands	r5, r6
	movs	r0, #7
	mov	r8, r0
	ands	r0, r5
	mov	r8, r0
	subs	r5, r5, r0
	cmp	r5, #0
	bne	.L080090DE
	cmp	r0, #0
	bne	.L08009104
.L080090DE:
	mov	r0, r8
	subs	r2, r6, r0
	adds	r0, r4, #0
	adds	r1, r3, #0
	str	r3, [sp, #4]
	bl	sub_080D2F04
	lsls	r1, r5, #2
	ldr	r3, [sp, #4]
	adds	r3, r3, r1
	movs	r0, #0x80
	lsls	r0, r0, #0x11
	ands	r0, r6
	cmp	r0, #0
	bne	.L080090FE
	adds	r4, r4, r1
.L080090FE:
	mov	r0, r8
	cmp	r0, #0
	beq	.L0800911E
.L08009104:
	subs	r2, r6, r5
	adds	r0, r4, #0
	adds	r1, r3, #0
	bl	sub_080D2F08
	b	.L0800911E
	.word	0x0000FFFF
.L08009114:
	adds	r0, r4, #0
	adds	r1, r3, #0
	adds	r2, r6, #0
	bl	sub_080D2F08
.L0800911E:
	adds	r7, #0x10
	cmp	r7, sb
	bne	.L080090AE
.L08009124:
	add	sp, #8
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0800909C, .-func_0800909C

@ ============================================================
@ func_08009134   stan 0x0800912C   ours 0x08009134 (rom 0x009134)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009134
	.type func_08009134, %function
func_08009134:
	ldr	r0, [pc, #8]
	ldrh	r1, [r0]
	ldr	r0, [pc, #8]
	bics	r0, r1
	bx	lr
	movs	r0, r0
	.word	0x04000130
	.word	0x000003FF
	.size func_08009134, .-func_08009134

@ ============================================================
@ func_08009148   stan 0x08009140   ours 0x08009148 (rom 0x009148)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009148
	.type func_08009148, %function
func_08009148:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_08009134
	strh	r0, [r4]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x47708001
	.size func_08009148, .-func_08009148

@ ============================================================
@ func_08009160   stan 0x08009158   ours 0x08009160 (rom 0x009160)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009160
	.type func_08009160, %function
func_08009160:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_08009134
	strh	r0, [r4]
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08009160, .-func_08009160

@ ============================================================
@ func_08009170   stan 0x08009168   ours 0x08009170 (rom 0x009170)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009170
	.type func_08009170, %function
func_08009170:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_08009148
	ldrh	r0, [r4]
	strh	r0, [r4, #4]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08009170, .-func_08009170

@ ============================================================
@ func_08009184   stan 0x0800917C   ours 0x08009184 (rom 0x009184)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009184
	.type func_08009184, %function
func_08009184:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	sub_0800915C
	ldrh	r0, [r4]
	strh	r0, [r4, #4]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08009184, .-func_08009184

@ ============================================================
@ func_08009198   stan 0x08009190   ours 0x08009198 (rom 0x009198)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009198
	.type func_08009198, %function
func_08009198:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	ldrh	r5, [r4]
	bl	func_08009160
	bics	r0, r5
	strh	r0, [r4, #4]
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08009198, .-func_08009198

@ ============================================================
@ func_080091AC   stan 0x080091A4   ours 0x080091AC (rom 0x0091AC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080091AC
	.type func_080091AC, %function
func_080091AC:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	lsls	r5, r5, #0x10
	lsrs	r5, r5, #0x10
	bl	func_08009170
	ldrh	r0, [r6, #4]
	movs	r1, #0
	strh	r0, [r6, #8]
	strh	r4, [r6, #0xa]
	strh	r5, [r6, #0xc]
	str	r1, [sp]
	adds	r0, r6, #0
	adds	r0, #0xe
	adds	r1, r6, #0
	adds	r1, #0x22
	cmp	r0, r1
	beq	.L080091E4
	movs	r2, #0
.L080091DC:
	strh	r2, [r0]
	adds	r0, #2
	cmp	r0, r1
	bne	.L080091DC
.L080091E4:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080091AC, .-func_080091AC

@ ============================================================
@ func_080091F0   stan 0x080091E8   ours 0x080091F0 (rom 0x0091F0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080091F0
	.type func_080091F0, %function
func_080091F0:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	bl	func_08009184
	ldrh	r0, [r4, #4]
	movs	r1, #0
	strh	r0, [r4, #8]
	movs	r0, #0x1e
	strh	r0, [r4, #0xa]
	movs	r0, #4
	strh	r0, [r4, #0xc]
	str	r1, [sp]
	adds	r0, r4, #0
	adds	r0, #0xe
	adds	r1, r4, #0
	adds	r1, #0x22
	cmp	r0, r1
	beq	.L08009220
	movs	r2, #0
.L08009218:
	strh	r2, [r0]
	adds	r0, #2
	cmp	r0, r1
	bne	.L08009218
.L08009220:
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080091F0, .-func_080091F0

@ ============================================================
@ sub_0800922C   no stan match   ours 0x0800922C (rom 0x00922C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800922C
	.type sub_0800922C, %function
sub_0800922C:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	adds	r1, r3, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	lsls	r5, r5, #0x10
	lsrs	r5, r5, #0x10
	bl	func_08009184
	ldrh	r0, [r6, #4]
	movs	r1, #0
	strh	r0, [r6, #8]
	strh	r4, [r6, #0xa]
	strh	r5, [r6, #0xc]
	str	r1, [sp]
	adds	r0, r6, #0
	adds	r0, #0xe
	adds	r1, r6, #0
	adds	r1, #0x22
	cmp	r0, r1
	beq	.L08009266
	movs	r2, #0
.L0800925E:
	strh	r2, [r0]
	adds	r0, #2
	cmp	r0, r1
	bne	.L0800925E
.L08009266:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size sub_0800922C, .-sub_0800922C

@ ============================================================
@ func_08009270   stan 0x08009268   ours 0x08009270 (rom 0x009270)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009270
	.type func_08009270, %function
func_08009270:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	bl	func_08009198
	mov	ip, r0
	ldrh	r0, [r4]
	mov	r8, r0
	ldrh	r6, [r4, #0xc]
	ldrh	r5, [r4, #0xa]
	movs	r3, #0
	movs	r2, #0x80
	lsls	r2, r2, #2
	adds	r1, r4, #0
	adds	r1, #0x20
.L08009290:
	mov	r0, r8
	ands	r0, r2
	cmp	r0, #0
	beq	.L080092B8
	mov	r0, ip
	ands	r0, r2
	cmp	r0, #0
	bne	.L080092B2
	movs	r7, #0
	ldrsh	r0, [r1, r7]
	cmp	r0, r5
	beq	.L080092AC
	adds	r0, #1
	b	.L080092B6
.L080092AC:
	orrs	r3, r2
	subs	r0, r0, r6
	b	.L080092B6
.L080092B2:
	orrs	r3, r2
	movs	r0, #0
.L080092B6:
	strh	r0, [r1]
.L080092B8:
	subs	r1, #2
	lsrs	r2, r2, #1
	cmp	r2, #0
	bne	.L08009290
	strh	r3, [r4, #8]
	adds	r0, r3, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08009270, .-func_08009270

@ ============================================================
@ func_080092D0   stan 0x080092C8   ours 0x080092D0 (rom 0x0092D0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080092D0
	.type func_080092D0, %function
func_080092D0:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r6, r1, #0x10
	ldrh	r5, [r4]
	movs	r3, #0x80
	lsls	r3, r3, #2
	adds	r2, r4, #0
	adds	r2, #0x20
	ldrh	r0, [r4, #0xa]
	subs	r1, r6, r0
.L080092E6:
	adds	r0, r5, #0
	ands	r0, r3
	cmp	r0, #0
	beq	.L080092F4
	ldrh	r0, [r2]
	adds	r0, r0, r1
	strh	r0, [r2]
.L080092F4:
	subs	r2, #2
	lsrs	r3, r3, #1
	cmp	r3, #0
	bne	.L080092E6
	strh	r6, [r4, #0xa]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x47708181
	.size func_080092D0, .-func_080092D0

@ ============================================================
@ func_08009308   stan 0x08009300   ours 0x08009308 (rom 0x009308)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009308
	.type func_08009308, %function
func_08009308:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	movs	r0, #0x10
	bl	sub_080005D4
	str	r4, [r0]
	movs	r2, #0
	movs	r1, #0
	strh	r1, [r0, #4]
	str	r1, [r0, #8]
	strb	r2, [r0, #0xc]
	strh	r1, [r0, #0xe]
	str	r0, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08009308, .-func_08009308

@ ============================================================
@ func_0800932C   stan 0x08009324   ours 0x0800932C (rom 0x00932C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800932C
	.type func_0800932C, %function
func_0800932C:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r5]
	bl	sub_08000608
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L08009346
	adds	r0, r5, #0
	bl	sub_08000608
.L08009346:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0800932C, .-func_0800932C

@ ============================================================
@ func_0800934C   stan 0x08009344   ours 0x0800934C (rom 0x00934C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800934C
	.type func_0800934C, %function
func_0800934C:
	ldr	r2, [r0]
	ldr	r0, [r2]
	str	r1, [r2]
	bx	lr
	.size func_0800934C, .-func_0800934C

@ ============================================================
@ func_08009354   stan 0x0800934C   ours 0x08009354 (rom 0x009354)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009354
	.type func_08009354, %function
func_08009354:
	push	{r4, lr}
	adds	r4, r2, #0
	ldr	r2, [r0]
	lsls	r1, r1, #0x10
	asrs	r0, r1, #0x10
	cmp	r0, #0
	bge	.L08009364
	rsbs	r0, r0, #0
.L08009364:
	rsbs	r0, r0, #0
	rsbs	r1, r3, #0
	orrs	r1, r3
	lsrs	r1, r1, #0x1f
	strh	r0, [r2, #4]
	str	r4, [r2, #8]
	strb	r1, [r2, #0xc]
	ldr	r0, [pc, #8]
	strh	r0, [r2, #0xe]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.size func_08009354, .-func_08009354

@ ============================================================
@ func_08009380   stan 0x08009378   ours 0x08009380 (rom 0x009380)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009380
	.type func_08009380, %function
func_08009380:
	push	{r4, r5, lr}
	adds	r5, r2, #0
	adds	r4, r3, #0
	ldr	r3, [r0]
	lsls	r1, r1, #0x10
	asrs	r2, r1, #0x10
	cmp	r2, #0
	bge	.L08009392
	rsbs	r2, r2, #0
.L08009392:
	rsbs	r0, r4, #0
	orrs	r0, r4
	lsrs	r0, r0, #0x1f
	movs	r1, #0
	strh	r2, [r3, #4]
	str	r5, [r3, #8]
	strb	r0, [r3, #0xc]
	strh	r1, [r3, #0xe]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08009380, .-func_08009380

@ ============================================================
@ func_080093A8   stan 0x080093A0   ours 0x080093A8 (rom 0x0093A8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080093A8
	.type func_080093A8, %function
func_080093A8:
	ldr	r2, [r0]
	ldrh	r0, [r2, #4]
	strh	r1, [r2, #4]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	bx	lr
	.size func_080093A8, .-func_080093A8

@ ============================================================
@ func_080093B4   stan 0x080093AC   ours 0x080093B4 (rom 0x0093B4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080093B4
	.type func_080093B4, %function
func_080093B4:
	push	{r4, r5, r6, r7, lr}
	ldr	r5, [r0]
	movs	r0, #4
	ldrsh	r7, [r5, r0]
	cmp	r7, #0
	beq	.L080094A4
	ldrh	r4, [r5, #0xe]
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0800942A
	movs	r6, #0
	cmp	r0, #1
	beq	.L080093D6
	cmp	r0, #2
	bne	.L080093D8
	movs	r6, #0xc0
	b	.L080093D8
.L080093D6:
	movs	r6, #0x80
.L080093D8:
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L080093E4
	adds	r2, r3, #0
	adds	r2, #0x50
	b	.L080093E6
.L080093E4:
	ldr	r2, [pc, #0x14]
.L080093E6:
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x14]
	ands	r0, r1
	orrs	r0, r6
	strh	r0, [r2]
	cmp	r3, #0
	beq	.L08009404
	adds	r1, r3, #0
	adds	r1, #0x54
	b	.L08009406
	.word	0x00500000
	.word	0xFF3F0400
	.byte	0x00
	.byte	0x00
.L08009404:
	ldr	r1, [pc, #8]
.L08009406:
	ldr	r0, [pc, #0xc]
	cmp	r4, r0
	bls	.L08009418
	movs	r0, #0x10
	b	.L08009428
	.word	0x04000054
	.word	0x0000FFFE
.L08009418:
	cmp	r4, #0
	bne	.L08009420
	movs	r0, #0
	b	.L08009428
.L08009420:
	lsls	r0, r4, #4
	subs	r0, r0, r4
	lsrs	r0, r0, #0x10
	adds	r0, #1
.L08009428:
	strh	r0, [r1]
.L0800942A:
	ldrb	r0, [r5, #0xc]
	cmp	r0, #0
	beq	.L08009468
	ldr	r0, [pc, #8]
	cmp	r4, r0
	bls	.L08009440
	movs	r1, #0xf
	b	.L08009452
	.word	0xFFFE0000
	.byte	0x00
	.byte	0x00
.L08009440:
	cmp	r4, #0
	bne	.L08009448
	movs	r1, #0
	b	.L08009452
.L08009448:
	lsls	r0, r4, #3
	subs	r0, r0, r4
	lsls	r0, r0, #1
	lsrs	r0, r0, #0x10
	adds	r1, r0, #1
.L08009452:
	lsls	r0, r1, #4
	orrs	r1, r0
	lsls	r0, r1, #8
	orrs	r1, r0
	ldr	r0, [r5]
	cmp	r0, #0
	beq	.L08009464
	adds	r0, #0x4c
	b	.L08009466
.L08009464:
	ldr	r0, [pc, #0xc]
.L08009466:
	strh	r1, [r0]
.L08009468:
	cmp	r7, #0
	blt	.L0800947C
	ldr	r0, [pc, #8]
	cmp	r4, r0
	beq	.L08009480
	b	.L08009486
	.word	0x0400004C
	.word	0x0000FFFF
.L0800947C:
	cmp	r4, #0
	bne	.L08009486
.L08009480:
	movs	r0, #0
	strh	r0, [r5, #4]
	b	.L080094A6
.L08009486:
	adds	r0, r4, r7
	cmp	r0, #0
	bge	.L08009490
	movs	r0, #0
	b	.L08009498
.L08009490:
	ldr	r1, [pc, #0xc]
	cmp	r0, r1
	ble	.L08009498
	adds	r0, r1, #0
.L08009498:
	strh	r0, [r5, #0xe]
	movs	r0, #1
	b	.L080094A6
	.word	0xFFFF0000
	.byte	0x00
	.byte	0x00
.L080094A4:
	movs	r0, #0
.L080094A6:
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080093B4, .-func_080093B4

@ ============================================================
@ func_080094AC   stan 0x080094A4   ours 0x080094AC (rom 0x0094AC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080094AC
	.type func_080094AC, %function
func_080094AC:
	ldr	r0, [r0]
	movs	r1, #4
	ldrsh	r0, [r0, r1]
	bx	lr
	.size func_080094AC, .-func_080094AC

@ ============================================================
@ func_080094B4   stan 0x080094AC   ours 0x080094B4 (rom 0x0094B4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080094B4
	.type func_080094B4, %function
func_080094B4:
	push	{lr}
	adds	r0, #0xc
	bl	func_080093B4
	pop	{r1}
	bx	r1
	.size func_080094B4, .-func_080094B4

@ ============================================================
@ func_080094C0   stan 0x080094B8   ours 0x080094C0 (rom 0x0094C0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080094C0
	.type func_080094C0, %function
func_080094C0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x1c]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xc
	movs	r1, #2
	bl	func_0800932C
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080098B4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4FC0
	.word	0x300CB500
	.word	0xFFDEF7FF
	.word	0x04091C01
	.word	0x42481409
	.word	0x0FC04308
	.word	0x4708BC02
	.word	0x300CB500
	.word	0xFFD2F7FF
	.word	0x14000400
	.word	0x4708BC02
	.word	0x300CB500
	.word	0x14090409
	.word	0xFF46F7FF
	.size func_080094C0, .-func_080094C0

@ ============================================================
@ func_0800951C   stan 0x08009514   ours 0x0800951C (rom 0x00951C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800951C
	.type func_0800951C, %function
func_0800951C:
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	pop	{r1}
	bx	r1
	.word	0x300CB500
	.word	0x14090409
	.word	0xFF28F7FF
	.word	0x4700BC01
	.word	0x300CB500
	.word	0x14090409
	.word	0xFF0AF7FF
	.word	0x4700BC01
	.word	0x300CB500
	.word	0xFF00F7FF
	.word	0x4708BC02
	.word	0x1C04B510
	.word	0x60202000
	.word	0x48056060
	.word	0x1C2060A0
	.word	0xF7FF300C
	.word	0x1C20FED1
	.word	0xBC02BC10
	.word	0x00004708
	.word	0x080E4FC0
	.size func_0800951C, .-func_0800951C

@ ============================================================
@ func_08009574   stan 0x0800956C   ours 0x08009574 (rom 0x009574)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009574
	.type func_08009574, %function
func_08009574:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r6, r0, #0
	mov	r5, sp
	movs	r4, #1
	movs	r0, #1
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5]
	adds	r0, r6, #0
	bl	func_0800998C
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L0800959A
	bl	func_080004F4
.L0800959A:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08009574, .-func_08009574

@ ============================================================
@ func_080095A4   stan 0x0800959C   ours 0x080095A4 (rom 0x0095A4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080095A4
	.type func_080095A4, %function
func_080095A4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	bl	func_08009574
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080098E4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4FD0
	.size func_080095A4, .-func_080095A4

@ ============================================================
@ func_080095C8   stan 0x080095C0   ours 0x080095C8 (rom 0x0095C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080095C8
	.type func_080095C8, %function
func_080095C8:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #4
	adds	r6, r0, #0
	mov	r8, r1
	mov	r5, sp
	movs	r4, #1
	movs	r0, #1
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5]
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_08009948
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L080095F6
	bl	func_080004F4
.L080095F6:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080095C8, .-func_080095C8

@ ============================================================
@ func_08009604   stan 0x080095FC   ours 0x08009604 (rom 0x009604)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009604
	.type func_08009604, %function
func_08009604:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #4
	adds	r6, r0, #0
	mov	r8, r1
	mov	r5, sp
	movs	r4, #1
	movs	r0, #1
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5]
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_08009970
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L08009632
	bl	func_080004F4
.L08009632:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08009604, .-func_08009604

@ ============================================================
@ func_08009640   stan 0x08009638   ours 0x08009640 (rom 0x009640)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009640
	.type func_08009640, %function
func_08009640:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #4
	adds	r6, r0, #0
	mov	r8, r1
	mov	r5, sp
	movs	r4, #1
	movs	r0, #1
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5]
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_080099B8
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L0800966E
	bl	func_080004F4
.L0800966E:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08009640, .-func_08009640

@ ============================================================
@ func_0800967C   stan 0x08009674   ours 0x0800967C (rom 0x00967C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800967C
	.type func_0800967C, %function
func_0800967C:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #4
	adds	r6, r0, #0
	mov	r8, r1
	mov	r5, sp
	movs	r4, #1
	movs	r0, #1
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5]
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_080099DC
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L080096AA
	bl	func_080004F4
.L080096AA:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0800967C, .-func_0800967C

@ ============================================================
@ func_080096B8   stan 0x080096B0   ours 0x080096B8 (rom 0x0096B8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080096B8
	.type func_080096B8, %function
func_080096B8:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	mov	r1, sp
	movs	r0, #0
	strh	r0, [r1]
	ldr	r2, [pc, #0x2c]
	mov	r0, sp
	adds	r1, r4, #0
	bl	sub_080D2F08
	movs	r0, #0x80
	str	r0, [r4]
	movs	r0, #0
	movs	r1, #0x80
	lsls	r1, r1, #1
	strh	r1, [r4, #0x20]
	strh	r0, [r4, #0x22]
	strh	r0, [r4, #0x24]
	strh	r1, [r4, #0x26]
	strh	r1, [r4, #0x30]
	strh	r0, [r4, #0x32]
	strh	r0, [r4, #0x34]
	strh	r1, [r4, #0x36]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x0100002B
	.size func_080096B8, .-func_080096B8

@ ============================================================
@ func_080096F8   stan 0x080096F0   ours 0x080096F8 (rom 0x0096F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080096F8
	.type func_080096F8, %function
func_080096F8:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r1, #0x80
	lsls	r1, r1, #0x13
	movs	r2, #0x54
	bl	func_08008E6C
	ldr	r1, [pc, #0xc]
	adds	r4, #0x54
	ldrh	r0, [r4]
	strh	r0, [r1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x04000054
	.word	0x1C04B510
	.word	0x04C92180
	.word	0xF0C92210
	.word	0x1C20FBEF
	.word	0x49053040
	.word	0xF0C94A05
	.word	0x4905FBEB
	.word	0x80088AA0
	.word	0xBC01BC10
	.word	0x00004700
	.word	0x04000040
	.word	0x04000005
	.word	0x04000014
	.size func_080096F8, .-func_080096F8

@ ============================================================
@ func_0800974C   stan 0x08009744   ours 0x0800974C (rom 0x00974C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800974C
	.type func_0800974C, %function
func_0800974C:
	push	{lr}
	adds	r3, r0, #0
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	movs	r0, #0x7f
	ands	r1, r0
	strb	r1, [r3, #1]
	strb	r1, [r3]
	movs	r0, #0x1f
	ands	r2, r0
	strb	r2, [r3, #3]
	strb	r2, [r3, #2]
	adds	r0, r3, #4
	ldr	r2, [pc, #0x14]
	adds	r1, r3, r2
	movs	r2, #2
.L08009770:
	strb	r2, [r0, #1]
	adds	r0, #8
	cmp	r0, r1
	bne	.L08009770
	adds	r0, r3, #0
	pop	{r1}
	bx	r1
	.word	0x00000404
	.size func_0800974C, .-func_0800974C

@ ============================================================
@ func_08009784   stan 0x0800977C   ours 0x08009784 (rom 0x009784)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009784
	.type func_08009784, %function
func_08009784:
	push	{lr}
	adds	r0, #4
	movs	r1, #0xe0
	lsls	r1, r1, #0x13
	movs	r2, #0x80
	lsls	r2, r2, #3
	bl	func_08008E6C
	pop	{r0}
	bx	r0
	.word	0x3004B500
	.word	0x04C921E0
	.word	0x00522280
	.word	0xFBAEF0C9
	.word	0x4700BC01
	.size func_08009784, .-func_08009784

@ ============================================================
@ func_080097AC   stan 0x080097A4   ours 0x080097AC (rom 0x0097AC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080097AC
	.type func_080097AC, %function
func_080097AC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	mov	sl, r0
	mov	r3, sl
	adds	r3, #4
	movs	r4, #0xe0
	lsls	r4, r4, #0x13
	mov	r1, sl
	ldrb	r0, [r1]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r6, r1, r0
	movs	r5, #0
	movs	r7, #0x80
	lsls	r7, r7, #3
	mov	sb, r7
	ldr	r0, [pc, #0x60]
	mov	r8, r0
.L080097D6:
	mov	r1, sl
	adds	r1, #4
	cmp	r1, r6
	beq	.L08009804
	movs	r7, #0xc0
	lsls	r7, r7, #4
	mov	ip, r7
.L080097E4:
	ldrh	r2, [r1, #4]
	adds	r0, r2, #0
	mov	r7, ip
	ands	r0, r7
	cmp	r0, r5
	bne	.L080097FE
	ldr	r0, [r1]
	str	r0, [r4]
	strh	r2, [r4, #4]
	ldrh	r0, [r3, #6]
	strh	r0, [r4, #6]
	adds	r3, #8
	adds	r4, #8
.L080097FE:
	adds	r1, #8
	cmp	r1, r6
	bne	.L080097E4
.L08009804:
	add	r5, sb
	cmp	r5, r8
	bls	.L080097D6
	ldr	r0, [pc, #0x2c]
	cmp	r4, r0
	beq	.L08009824
	movs	r2, #0x80
	lsls	r2, r2, #2
	adds	r1, r0, #0
.L08009816:
	str	r2, [r4]
	ldrh	r0, [r3, #6]
	strh	r0, [r4, #6]
	adds	r3, #8
	adds	r4, #8
	cmp	r4, r1
	bne	.L08009816
.L08009824:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000FFF
	.word	0x07000400
	.size func_080097AC, .-func_080097AC

@ ============================================================
@ func_0800983C   stan 0x08009834   ours 0x0800983C (rom 0x00983C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800983C
	.type func_0800983C, %function
func_0800983C:
	push	{r4, lr}
	adds	r2, r0, #0
	ldrb	r4, [r2]
	ldrb	r3, [r2, #1]
	cmp	r4, r3
	bls	.L0800985E
	lsls	r0, r3, #3
	adds	r0, #4
	adds	r1, r2, r0
	lsls	r0, r4, #3
	adds	r0, #4
	adds	r0, r2, r0
	movs	r4, #2
.L08009856:
	strb	r4, [r1, #1]
	adds	r1, #8
	cmp	r1, r0
	bne	.L08009856
.L0800985E:
	strb	r3, [r2]
	ldrb	r0, [r2, #3]
	strb	r0, [r2, #2]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0800983C, .-func_0800983C

@ ============================================================
@ func_0800986C   stan 0x08009864   ours 0x0800986C (rom 0x00986C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800986C
	.type func_0800986C, %function
func_0800986C:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_08009784
	adds	r0, r4, #0
	bl	func_0800983C
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x1C04B510
	.word	0x21E01D20
	.word	0x228004C9
	.word	0xF0C90052
	.word	0x1C20FB39
	.word	0xFFD2F7FF
	.word	0xBC01BC10
	.word	0x00004700
	.size func_0800986C, .-func_0800986C

@ ============================================================
@ sub_080098A0   no stan match   ours 0x080098A0 (rom 0x0098A0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080098A0
	.type sub_080098A0, %function
sub_080098A0:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080097AC
	adds	r0, r4, #0
	bl	func_0800983C
	pop	{r4}
	pop	{r0}
	bx	r0
	.size sub_080098A0, .-sub_080098A0

@ ============================================================
@ func_080098B4   stan 0x080098AC   ours 0x080098B4 (rom 0x0098B4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080098B4
	.type func_080098B4, %function
func_080098B4:
	push	{lr}
	adds	r3, r0, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r3, #8]
	ldr	r2, [r3]
	cmp	r2, #0
	beq	.L080098CA
	ldr	r0, [r3, #4]
	str	r0, [r2]
	ldr	r0, [r3, #4]
	str	r2, [r0]
.L080098CA:
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080098D8
	adds	r0, r3, #0
	bl	sub_08000608
.L080098D8:
	pop	{r0}
	bx	r0
	.word	0x080E5028
	.word	0x47702001
	.size func_080098B4, .-func_080098B4

@ ============================================================
@ func_080098E4   stan 0x080098DC   ours 0x080098E4 (rom 0x0098E4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080098E4
	.type func_080098E4, %function
func_080098E4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	bl	func_0800998C
	adds	r0, r4, #0
	adds	r0, #0x10
	movs	r1, #2
	bl	func_080098B4
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080098B4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4FF4
	.size func_080098E4, .-func_080098E4

@ ============================================================
@ func_08009910   stan 0x08009908   ours 0x08009910 (rom 0x009910)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009910
	.type func_08009910, %function
func_08009910:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	ldr	r5, [r6, #0xc]
	adds	r7, r6, #0
	adds	r7, #0x10
.L0800991A:
	cmp	r5, r7
	beq	.L08009940
	adds	r4, r5, #0
	ldr	r5, [r5, #4]
	ldr	r0, [r4, #8]
	ldr	r1, [r0, #8]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800991A
	ldr	r0, [r6, #8]
	ldr	r2, [r0, #0x14]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	sub_080D30CC
	b	.L0800991A
.L08009940:
	movs	r0, #1
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08009910, .-func_08009910

@ ============================================================
@ func_08009948   stan 0x08009940   ours 0x08009948 (rom 0x009948)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009948
	.type func_08009948, %function
func_08009948:
	push	{lr}
	adds	r3, r0, #0
	ldr	r2, [r1]
	cmp	r2, #0
	beq	.L0800995A
	ldr	r0, [r1, #4]
	str	r0, [r2]
	ldr	r0, [r1, #4]
	str	r2, [r0]
.L0800995A:
	ldr	r0, [r3, #0x10]
	str	r1, [r0]
	str	r0, [r1]
	adds	r0, r3, #0
	adds	r0, #0x10
	str	r0, [r1, #4]
	adds	r0, r1, #4
	str	r0, [r3, #0x10]
	pop	{r0}
	bx	r0
	.size func_08009948, .-func_08009948

@ ============================================================
@ func_08009970   stan 0x08009968   ours 0x08009970 (rom 0x009970)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08009970
	.type func_08009970, %function
func_08009970:
	push	{lr}
	ldr	r2, [r1]
	cmp	r2, #0
	beq	.L08009986
	ldr	r0, [r1, #4]
	str	r0, [r2]
	ldr	r0, [r1, #4]
	str	r2, [r0]
	movs	r0, #0
	str	r0, [r1]
	str	r0, [r1, #4]
.L08009986:
	pop	{r0}
	bx	r0
	.size func_08009970, .-func_08009970

@ ============================================================
@ func_0800998C   stan 0x08009984   ours 0x0800998C (rom 0x00998C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800998C
	.type func_0800998C, %function
func_0800998C:
	push	{r4, lr}
	adds	r2, r0, #0
	ldr	r1, [r2, #0xc]
	adds	r3, r2, #0
	adds	r3, #0x10
	cmp	r1, r3
	beq	.L080099A8
	movs	r4, #0
.L0800999C:
	adds	r0, r1, #0
	ldr	r1, [r1, #4]
	str	r4, [r0]
	str	r4, [r0, #4]
	cmp	r1, r3
	bne	.L0800999C
.L080099A8:
	adds	r0, r2, #0
	adds	r0, #0x10
	str	r0, [r2, #0xc]
	subs	r0, #4
	str	r0, [r2, #0x10]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0800998C, .-func_0800998C

@ ============================================================
@ func_080099B8   stan 0x080099B0   ours 0x080099B8 (rom 0x0099B8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080099B8
	.type func_080099B8, %function
func_080099B8:
	adds	r3, r1, #0
	ldr	r2, [r0, #0x10]
	ldr	r1, [r3, #0xc]
	str	r1, [r2]
	ldr	r1, [r3, #0xc]
	str	r2, [r1]
	ldr	r2, [r3, #0x10]
	adds	r1, r0, #0
	adds	r1, #0x10
	str	r1, [r2]
	str	r2, [r0, #0x10]
	adds	r0, r3, #0
	adds	r0, #0x10
	str	r0, [r3, #0xc]
	subs	r0, #4
	str	r0, [r3, #0x10]
	bx	lr
	movs	r0, r0
	.size func_080099B8, .-func_080099B8

@ ============================================================
@ func_080099DC   stan 0x080099D4   ours 0x080099DC (rom 0x0099DC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080099DC
	.type func_080099DC, %function
func_080099DC:
	ldr	r3, [r0, #0xc]
	ldr	r2, [r1, #0xc]
	str	r2, [r0, #0xc]
	str	r3, [r1, #0xc]
	ldr	r2, [r0, #0x10]
	ldr	r1, [r1, #0x10]
	ldr	r3, [r2]
	ldr	r0, [r1]
	str	r0, [r2]
	str	r3, [r1]
	bx	lr
	movs	r0, r0
	.size func_080099DC, .-func_080099DC

@ ============================================================
@ sub_080099F4   no stan match   ours 0x080099F4 (rom 0x0099F4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080099F4
	.type sub_080099F4, %function
sub_080099F4:
	push	{lr}
	movs	r2, #0
	adds	r1, r0, #0
	adds	r1, #0x10
	ldr	r0, [r0, #0xc]
	cmp	r0, r1
	bne	.L08009A04
	movs	r2, #1
.L08009A04:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.word	0x60032300
	.word	0x49066043
	.word	0x1C026081
	.word	0x60C23210
	.word	0x49046053
	.word	0x1C016091
	.word	0x6101310C
	.word	0x47706142
	.word	0x080E4FF4
	.word	0x080E5018
	.word	0x42486801
	.word	0x0FC04308
	.word	0x00004770
	.word	0x60814902
	.word	0x60012100
	.word	0x47706041
	.word	0x080E5028
	.word	0x1C06B5F0
	.word	0x1C281C0D
	.word	0xFC6AF0C9
	.word	0x2C0C1C04
	.word	0x240CD900
	.word	0x1C291C30
	.word	0xF0C91C22
	.word	0x1931FB6F
	.word	0x70082000
	.word	0x48178A31
	.word	0x82304008
	.word	0x20057C71
	.word	0x40084240
	.word	0x43082108
	.word	0x42492111
	.word	0x74704008
	.word	0x30401C30
	.word	0xFB12F001
	.word	0x004921F0
	.word	0xF0021870
	.word	0x21FFF9D7
	.word	0x18700089
	.word	0xFCC2F002
	.word	0x1870490A
	.word	0xF974F003
	.word	0x18344809
	.word	0x27014D09
	.word	0x1C20427F
	.word	0xFA68F000
	.word	0x3D013404
	.word	0xD1F842BD
	.word	0xBCF01C30
	.word	0x4708BC02
	.word	0xFFFFFC00
	.word	0x000005DC
	.word	0x000009C8
	.word	0x00000432
	.word	0x004921FC
	.word	0x80012284
	.word	0x47708042
	.word	0x2283218F
	.word	0x80010092
	.word	0x47708042
	.word	0x00004770
	.word	0x05808A00
	.word	0x47700D80
	.size sub_080099F4, .-sub_080099F4

@ ============================================================
@ sub_08009B08   no stan match   ours 0x08009B08 (rom 0x009B08)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08009B08
	.type sub_08009B08, %function
sub_08009B08:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #0x11]
	lsls	r0, r0, #0x1d
	movs	r2, #0
	cmp	r0, #0
	bge	.L08009B1A
	adds	r2, r1, #0
	adds	r2, #0x14
.L08009B1A:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.word	0x07007C40
	.word	0x47700FC0
	.size sub_08009B08, .-sub_08009B08

@ ============================================================
@ sub_08009B28   no stan match   ours 0x08009B28 (rom 0x009B28)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08009B28
	.type sub_08009B28, %function
sub_08009B28:
	push	{r4, r5, r6, lr}
	movs	r5, #0
	ldr	r1, [pc, #0x1c]
	adds	r6, r0, r1
	movs	r4, #0
.L08009B32:
	movs	r3, #0
	adds	r2, r4, r6
.L08009B36:
	ldr	r1, [r2]
	lsls	r0, r1, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08009B50
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x1a
	cmp	r0, #0x1a
	bne	.L08009B50
	movs	r0, #1
	b	.L08009B62
	.word	0x000009C8
.L08009B50:
	adds	r2, #4
	adds	r3, #1
	cmp	r3, #0x2a
	bls	.L08009B36
	adds	r4, #0xac
	adds	r5, #1
	cmp	r5, #0x18
	bls	.L08009B32
	movs	r0, #0
.L08009B62:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x06C07C40
	.word	0x47700FC0
	.size sub_08009B28, .-sub_08009B28

@ ============================================================
@ sub_08009B70   no stan match   ours 0x08009B70 (rom 0x009B70)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08009B70
	.type sub_08009B70, %function
sub_08009B70:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	ldr	r2, [pc, #0x30]
	str	r2, [sp]
	ldrh	r4, [r5, #0x10]
	lsls	r0, r4, #0x16
	lsrs	r0, r0, #0x16
	adds	r0, r0, r1
	str	r0, [sp, #4]
	add	r3, sp, #4
	mov	r1, sp
	cmp	r2, r0
	bls	.L08009B8E
	adds	r1, r3, #0
.L08009B8E:
	ldr	r1, [r1]
	ldr	r2, [pc, #0x18]
	adds	r0, r2, #0
	ands	r1, r0
	ldr	r0, [pc, #0x18]
	ands	r0, r4
	orrs	r0, r1
	strh	r0, [r5, #0x10]
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000003E7
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x1C03B510
	.word	0x05908A1A
	.word	0x42880D80
	.word	0x4801D804
	.word	0xE0084010
	.word	0xFFFFFC00
	.word	0x4C051A41
	.word	0x40011C20
	.word	0x40104804
	.word	0x82184308
	.word	0xBC01BC10
	.word	0x00004700
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x1C06B570
	.word	0x7C701C0D
	.word	0x28000740
	.word	0x1C34DB21
	.word	0x2C003414
	.word	0x1C20D019
	.word	0xF9FEF0CC
	.word	0x77207F28
	.word	0x07D97F6B
	.word	0x7F620FC9
	.word	0x42402002
	.word	0x43084010
	.word	0x40192102
	.word	0x42522203
	.word	0x43084010
	.word	0x6A287760
	.word	0x6A686220
	.word	0x62606AA9
	.word	0x7C7062A1
	.word	0x43082104
	.word	0xBC707470
	.word	0x4700BC01
	.word	0x1C01B500
	.word	0x07407C48
	.word	0x28002200
	.word	0x1C0ADA01
	.word	0x1C103214
	.word	0x4708BC02
	.word	0x21057C42
	.word	0x40114249
	.word	0x47707441
	.word	0x21097C42
	.word	0x40114249
	.word	0x47707441
	.size sub_08009B70, .-sub_08009B70

@ ============================================================
@ sub_08009C74   no stan match   ours 0x08009C74 (rom 0x009C74)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08009C74
	.type sub_08009C74, %function
sub_08009C74:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	adds	r5, r0, #0
	adds	r7, r1, #0
	adds	r6, r2, #0
	ldrb	r0, [r5, #0x11]
	movs	r1, #8
	orrs	r0, r1
	strb	r0, [r5, #0x11]
	adds	r0, r5, #0
	bl	sub_08009C44
	cmp	r0, #0
	beq	.L08009C9C
	bl	sub_0809B680
.L08009C9C:
	movs	r1, #0xf0
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldrb	r1, [r6]
	lsls	r1, r1, #0x1e
	lsrs	r1, r1, #0x1e
	bl	sub_0800C370
	movs	r2, #0xff
	lsls	r2, r2, #2
	adds	r0, r5, r2
	bl	sub_0800C9CC
	ldr	r1, [pc, #0x7c]
	adds	r0, r5, r1
	bl	sub_0800D590
	ldr	r2, [pc, #0x78]
	adds	r2, r2, r5
	mov	r8, r2
	mov	r4, r8
	ldr	r1, [pc, #0x74]
	adds	r0, r5, r1
	subs	r2, r7, #3
	mov	sb, r2
	cmp	r8, r0
	bhs	.L08009CE4
	adds	r5, r0, #0
.L08009CD4:
	adds	r0, r4, #0
	adds	r1, r7, #0
	adds	r2, r6, #0
	bl	sub_0800A7B8
	adds	r4, #4
	cmp	r4, r5
	blo	.L08009CD4
.L08009CE4:
	mov	r0, sb
	cmp	r0, #1
	bls	.L08009CEC
	b	.L08009F76
.L08009CEC:
	bl	sub_080D099C
	movs	r1, #1
	ands	r1, r0
	movs	r2, #0x23
	str	r2, [sp, #0x10]
	cmp	r1, #0
	beq	.L08009D00
	movs	r0, #0x1f
	str	r0, [sp, #0x10]
.L08009D00:
	mov	r1, sp
	str	r1, [sp, #0x14]
	movs	r0, #0
	ldr	r2, [sp, #0x10]
	cmp	r2, #0x1a
	ble	.L08009D0E
	movs	r0, #1
.L08009D0E:
	mov	sl, r0
	movs	r0, #0
	str	r0, [sp, #0x18]
	mov	r1, sp
	adds	r1, #8
	str	r1, [sp, #0x24]
.L08009D1A:
	mov	r2, sl
	cmp	r2, #0
	beq	.L08009D40
	bl	sub_080D099C
	movs	r1, #0x2a
	bl	__umodsi3
	adds	r6, r0, #0
	bl	sub_080D099C
	movs	r1, #0x18
	b	.L08009D52
	.word	0x000005DC
	.word	0x000009C8
	.word	0x00001A94
.L08009D40:
	bl	sub_080D099C
	movs	r1, #0x2b
	bl	__umodsi3
	adds	r6, r0, #0
	bl	sub_080D099C
	movs	r1, #0x19
.L08009D52:
	bl	__umodsi3
	adds	r5, r0, #0
	movs	r0, #0x2b
	mov	sb, r0
	mov	r4, sb
	muls	r4, r5, r4
	adds	r0, r6, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	sub_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08009DB8
	mov	r1, sl
	cmp	r1, #0
	beq	.L08009DAE
	adds	r7, r6, #1
	adds	r0, r7, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	sub_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08009DB8
	adds	r0, r5, #1
	mov	r4, sb
	muls	r4, r0, r4
	adds	r0, r6, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	sub_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08009DB8
	adds	r0, r7, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	sub_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08009DB8
.L08009DAE:
	ldr	r2, [sp, #0x14]
	str	r6, [r2]
	str	r5, [r2, #4]
	movs	r0, #1
	b	.L08009DC4
.L08009DB8:
	ldr	r0, [sp, #0x18]
	adds	r0, #1
	str	r0, [sp, #0x18]
	cmp	r0, #0x63
	bls	.L08009D1A
	movs	r0, #0
.L08009DC4:
	cmp	r0, #0
	beq	.L08009E36
	movs	r5, #0
	ldr	r1, [sp, #0x10]
	cmp	r1, #0x1a
	ble	.L08009DD2
	movs	r5, #1
.L08009DD2:
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	movs	r4, #0x2b
	muls	r1, r4, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [sp, #0x10]
	movs	r2, #8
	bl	sub_0800A13C
	cmp	r5, #0
	beq	.L08009E36
	ldr	r0, [sp]
	adds	r0, #1
	ldr	r1, [sp, #4]
	muls	r1, r4, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [sp, #0x10]
	adds	r1, #1
	movs	r2, #8
	bl	sub_0800A13C
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	adds	r1, #1
	muls	r1, r4, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [sp, #0x10]
	adds	r1, #2
	movs	r2, #8
	bl	sub_0800A13C
	ldr	r0, [sp]
	adds	r0, #1
	ldr	r1, [sp, #4]
	adds	r1, #1
	muls	r1, r4, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [sp, #0x10]
	adds	r1, #3
	movs	r2, #8
	bl	sub_0800A13C
.L08009E36:
	bl	sub_080D099C
	movs	r1, #1
	ands	r1, r0
	movs	r2, #0x23
	str	r2, [sp, #0x10]
	cmp	r1, #0
	beq	.L08009E4A
	movs	r0, #0x1f
	str	r0, [sp, #0x10]
.L08009E4A:
	ldr	r1, [sp, #0x24]
	str	r1, [sp, #0x1c]
	movs	r0, #0
	ldr	r2, [sp, #0x10]
	cmp	r2, #0x1a
	ble	.L08009E58
	movs	r0, #1
.L08009E58:
	mov	sl, r0
	movs	r0, #0
	str	r0, [sp, #0x20]
.L08009E5E:
	mov	r1, sl
	cmp	r1, #0
	beq	.L08009E78
	bl	sub_080D099C
	movs	r1, #0x2a
	bl	__umodsi3
	adds	r6, r0, #0
	bl	sub_080D099C
	movs	r1, #0x18
	b	.L08009E8A
.L08009E78:
	bl	sub_080D099C
	movs	r1, #0x2b
	bl	__umodsi3
	adds	r6, r0, #0
	bl	sub_080D099C
	movs	r1, #0x19
.L08009E8A:
	bl	__umodsi3
	adds	r5, r0, #0
	movs	r2, #0x2b
	mov	sb, r2
	mov	r4, sb
	muls	r4, r5, r4
	adds	r0, r6, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	sub_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08009EF0
	mov	r0, sl
	cmp	r0, #0
	beq	.L08009EE6
	adds	r7, r6, #1
	adds	r0, r7, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	sub_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08009EF0
	adds	r0, r5, #1
	mov	r4, sb
	muls	r4, r0, r4
	adds	r0, r6, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	sub_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08009EF0
	adds	r0, r7, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	sub_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08009EF0
.L08009EE6:
	ldr	r1, [sp, #0x1c]
	str	r6, [r1]
	str	r5, [r1, #4]
	movs	r0, #1
	b	.L08009EFC
.L08009EF0:
	ldr	r2, [sp, #0x20]
	adds	r2, #1
	str	r2, [sp, #0x20]
	cmp	r2, #0x63
	bls	.L08009E5E
	movs	r0, #0
.L08009EFC:
	cmp	r0, #0
	beq	.L08009F76
	movs	r5, #0
	ldr	r0, [sp, #0x10]
	cmp	r0, #0x1a
	ble	.L08009F0A
	movs	r5, #1
.L08009F0A:
	ldr	r0, [sp, #8]
	ldr	r2, [sp, #0x24]
	ldr	r1, [r2, #4]
	movs	r4, #0x2b
	muls	r1, r4, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [sp, #0x10]
	movs	r2, #8
	bl	sub_0800A13C
	cmp	r5, #0
	beq	.L08009F76
	ldr	r0, [sp, #8]
	adds	r0, #1
	ldr	r2, [sp, #0x24]
	ldr	r1, [r2, #4]
	muls	r1, r4, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [sp, #0x10]
	adds	r1, #1
	movs	r2, #8
	bl	sub_0800A13C
	ldr	r0, [sp, #8]
	ldr	r2, [sp, #0x24]
	ldr	r1, [r2, #4]
	adds	r1, #1
	muls	r1, r4, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [sp, #0x10]
	adds	r1, #2
	movs	r2, #8
	bl	sub_0800A13C
	ldr	r0, [sp, #8]
	adds	r0, #1
	ldr	r2, [sp, #0x24]
	ldr	r1, [r2, #4]
	adds	r1, #1
	muls	r1, r4, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [sp, #0x10]
	adds	r1, #3
	movs	r2, #8
	bl	sub_0800A13C
.L08009F76:
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x22107C41
	.word	0x74414311
	.word	0x00004770
	.size sub_08009C74, .-sub_08009C74

@ ============================================================
@ sub_08009F94   no stan match   ours 0x08009F94 (rom 0x009F94)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08009F94
	.type sub_08009F94, %function
sub_08009F94:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0
	strb	r0, [r4]
	ldrb	r1, [r4, #1]
	subs	r0, #0x10
	ands	r0, r1
	strb	r0, [r4, #1]
	ldr	r0, [r4]
	ldr	r1, [pc, #0x24]
	ands	r0, r1
	str	r0, [r4]
	adds	r0, r4, #0
	bl	sub_0800A01C
	movs	r1, #7
	ands	r0, r1
	lsls	r0, r0, #1
	ldrb	r2, [r4, #2]
	movs	r1, #0xf
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r4, #2]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xFFFE0FFF
	.word	0x1C04B510
	.word	0x00922003
	.word	0x430A4001
	.word	0x200F7022
	.word	0x78614003
	.word	0x42402010
	.word	0x43184008
	.word	0x68207060
	.word	0x40084909
	.word	0x1C206020
	.word	0xF810F000
	.word	0x40082107
	.word	0x78A20040
	.word	0x4249210F
	.word	0x43014011
	.word	0x1C2070A1
	.word	0xBC02BC10
	.word	0x00004708
	.word	0xFFFE0FFF
	.word	0x2201B500
	.word	0x05086801
	.word	0x28000F00
	.word	0x0608D029
	.word	0x381A0E80
	.word	0xD824280C
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x0800A044
	.word	0x0800A078
	.word	0x0800A078
	.word	0x0800A078
	.word	0x0800A078
	.word	0x0800A078
	.word	0x0800A07C
	.word	0x0800A07C
	.word	0x0800A07C
	.word	0x0800A07C
	.word	0x0800A078
	.word	0x0800A078
	.word	0x0800A078
	.word	0x0800A078
	.word	0xE0002206
	.word	0x1C102203
	.word	0x4708BC02
	.word	0x6801B500
	.word	0x0F000508
	.word	0xDB092800
	.word	0xDD072801
	.word	0xDC052808
	.word	0x0E800608
	.word	0xD0012814
	.word	0xE0002001
	.word	0xBC022000
	.word	0x00004708
	.size sub_08009F94, .-sub_08009F94

@ ============================================================
@ sub_0800A0AC   no stan match   ours 0x0800A0AC (rom 0x00A0AC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800A0AC
	.type sub_0800A0AC, %function
sub_0800A0AC:
	push	{lr}
	ldr	r1, [r0]
	lsls	r0, r1, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	blt	.L0800A120
	cmp	r0, #7
	ble	.L0800A120
	cmp	r0, #8
	bne	.L0800A120
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x1a
	subs	r0, #0x1b
	cmp	r0, #0xb
	bhi	.L0800A120
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0800A0D8
	.word	0x0800A108
	.word	0x0800A108
	.word	0x0800A108
	.word	0x0800A108
	.word	0x0800A118
	.word	0x0800A118
	.word	0x0800A118
	.word	0x0800A118
	.word	0x0800A10E
	.word	0x0800A10E
	.word	0x0800A10E
	.word	0x0800A10E
	.word	0x008020F3
	.word	0x4801E009
	.word	0x0000E007
	.word	0x000003CB
	.word	0xE0024800
	.word	0x000003CA
.L0800A120:
	movs	r0, #0
	pop	{r1}
	bx	r1
	.word	0x40112203
	.word	0x22047803
	.word	0x401A4252
	.word	0x7002430A
	.word	0x00004770
	.size sub_0800A0AC, .-sub_0800A0AC

@ ============================================================
@ sub_0800A13C   no stan match   ours 0x0800A13C (rom 0x00A13C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800A13C
	.type sub_0800A13C, %function
sub_0800A13C:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r2, #0
	lsls	r1, r1, #2
	ldrb	r2, [r5]
	movs	r0, #3
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r5]
	movs	r0, #0xf
	adds	r1, r4, #0
	ands	r1, r0
	ldrb	r2, [r5, #1]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r5, #1]
	adds	r0, r5, #0
	bl	sub_0800A01C
	movs	r1, #7
	ands	r0, r1
	lsls	r0, r0, #1
	ldrb	r2, [r5, #2]
	movs	r1, #0xf
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r5, #2]
	cmp	r4, #8
	bne	.L0800A190
	ldr	r0, [r5]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #3
	beq	.L0800A190
	ldrb	r1, [r5]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r5]
.L0800A190:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size sub_0800A13C, .-sub_0800A13C

@ ============================================================
@ sub_0800A198   no stan match   ours 0x0800A198 (rom 0x00A198)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800A198
	.type sub_0800A198, %function
sub_0800A198:
	push	{r4, r5, lr}
	adds	r3, r0, #0
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	adds	r5, r1, #0
	movs	r4, #0
	ldr	r2, [r3]
	lsls	r0, r2, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #0
	bne	.L0800A200
	lsls	r0, r2, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0800A1D6
	movs	r2, #2
	cmp	r1, #0
	beq	.L0800A1BE
	movs	r2, #1
.L0800A1BE:
	ldrb	r1, [r3]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3]
	ldrb	r1, [r3, #1]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r3, #1]
	movs	r4, #1
.L0800A1D6:
	cmp	r4, #1
	bne	.L0800A238
	bl	sub_080D099C
	adds	r1, r0, #0
	movs	r0, #0xff
	ands	r1, r0
	cmp	r1, #9
	bhi	.L0800A1EC
	movs	r4, #2
	b	.L0800A238
.L0800A1EC:
	subs	r1, #0xa
	cmp	r1, #2
	bhi	.L0800A1F6
	movs	r4, #4
	b	.L0800A238
.L0800A1F6:
	subs	r1, #3
	cmp	r1, #4
	bhi	.L0800A238
	movs	r4, #3
	b	.L0800A238
.L0800A200:
	subs	r0, #1
	cmp	r0, #1
	bhi	.L0800A238
	lsls	r0, r2, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #7
	beq	.L0800A218
	cmp	r0, #7
	bgt	.L0800A238
	cmp	r0, #1
	bne	.L0800A238
	b	.L0800A22C
.L0800A218:
	movs	r2, #2
	cmp	r5, #0
	beq	.L0800A220
	movs	r2, #1
.L0800A220:
	ldrb	r1, [r3]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3]
.L0800A22C:
	ldrb	r1, [r3, #1]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r3, #1]
	movs	r4, #1
.L0800A238:
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x1C03B510
	.word	0x68191C0A
	.word	0x0F000508
	.word	0xD10B2800
	.word	0x0F800788
	.word	0x28013801
	.word	0x7819D804
	.word	0x42402004
	.word	0x70184008
	.word	0xE06A2001
	.word	0x0E800608
	.word	0x28103816
	.word	0x0080D828
	.word	0x18404901
	.word	0x46876800
	.word	0x0800A280
	.word	0x0800A2C8
	.word	0x0800A2C4
	.word	0x0800A2CE
	.word	0x0800A2D4
	.word	0x0800A2DA
	.word	0x0800A2C4
	.word	0x0800A2C4
	.word	0x0800A2C4
	.word	0x0800A2C4
	.word	0x0800A2E0
	.word	0x0800A2E0
	.word	0x0800A2E0
	.word	0x0800A2E0
	.word	0x0800A2E6
	.word	0x0800A2E6
	.word	0x0800A2E6
	.word	0x0800A2E6
	.word	0xE03A2000
	.word	0x24032100
	.word	0x2100E00D
	.word	0xE00A2405
	.word	0x24062100
	.word	0x2103E007
	.word	0xE0042404
	.word	0x24072101
	.word	0x2102E001
	.word	0x1A522408
	.word	0xDD252A00
	.word	0x03016818
	.word	0x42820F48
	.word	0x7899D315
	.word	0x4240200F
	.word	0x70984008
	.word	0x20107859
	.word	0x40084240
	.word	0x68187058
	.word	0x0F800780
	.word	0xD0042803
	.word	0x20047819
	.word	0x40084240
	.word	0x1C207018
	.word	0x0F49E00B
	.word	0x20071A89
	.word	0x00494001
	.word	0x200F789A
	.word	0x40104240
	.word	0x70984308
	.word	0xBC102002
	.word	0x4708BC02
	.word	0x1C03B530
	.word	0x681A1C0C
	.word	0x0F000510
	.word	0xD0092800
	.word	0x0E800610
	.word	0xD0072817
	.word	0xDB032817
	.word	0xDC01281E
	.word	0xDA04281B
	.word	0xE02E2000
	.word	0x25012100
	.word	0x2101E001
	.word	0x1A622502
	.word	0xDD252A00
	.word	0x03016818
	.word	0x42820F48
	.word	0x7899D315
	.word	0x4240200F
	.word	0x70984008
	.word	0x20107859
	.word	0x40084240
	.word	0x68187058
	.word	0x0F800780
	.word	0xD0042803
	.word	0x20047819
	.word	0x40084240
	.word	0x1C287018
	.word	0x0F49E00B
	.word	0x20071A89
	.word	0x00494001
	.word	0x200F789A
	.word	0x40104240
	.word	0x70984308
	.word	0xBC302003
	.word	0x4708BC02
	.word	0x1C03B500
	.word	0x0510681A
	.word	0x29000F01
	.word	0x0610D02C
	.word	0x28140E80
	.word	0x2905D110
	.word	0x7859D126
	.word	0x42402010
	.word	0x21074008
	.word	0x70584308
	.word	0x49026818
	.word	0x60184008
	.word	0xE01A2001
	.word	0xFFFE0FFF
	.word	0xD00E2815
	.word	0x0F800790
	.word	0x28013801
	.word	0x2906D810
	.word	0x2902D007
	.word	0x2903D005
	.word	0x2904D003
	.word	0x2905D001
	.word	0x7859D106
	.word	0x42402010
	.word	0x70584008
	.word	0xE0002002
	.word	0xBC022000
	.word	0x00004708
	.size sub_0800A198, .-sub_0800A198

@ ============================================================
@ sub_0800A440   no stan match   ours 0x0800A440 (rom 0x00A440)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800A440
	.type sub_0800A440, %function
sub_0800A440:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [r2]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	beq	.L0800A452
	movs	r0, #0
	b	.L0800A462
.L0800A452:
	ldrb	r0, [r2]
	movs	r1, #4
	rsbs	r1, r1, #0
	ands	r1, r0
	movs	r0, #2
	orrs	r1, r0
	strb	r1, [r2]
	movs	r0, #1
.L0800A462:
	pop	{r1}
	bx	r1
	.size sub_0800A440, .-sub_0800A440

@ ============================================================
@ sub_0800A468   no stan match   ours 0x0800A468 (rom 0x00A468)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800A468
	.type sub_0800A468, %function
sub_0800A468:
	push	{lr}
	adds	r3, r0, #0
	adds	r2, r1, #0
	ldr	r1, [r3]
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	subs	r0, #1
	cmp	r0, #1
	bhi	.L0800A4A4
	lsls	r0, r1, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0800A4A4
	ldrb	r1, [r3, #1]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r3, #1]
	lsls	r2, r2, #2
	ldrb	r1, [r3]
	movs	r0, #3
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3]
	ldr	r0, [r3]
	ldr	r1, [pc, #8]
	ands	r0, r1
	str	r0, [r3]
.L0800A4A4:
	pop	{r0}
	bx	r0
	.word	0xFFFE0FFF
	.word	0xB082B530
	.word	0x1C0B1C05
	.word	0x05086819
	.word	0x28050F00
	.word	0x2808D003
	.word	0xE0C3D100
	.word	0x0608E0DC
	.word	0x38020E80
	.word	0xD9002812
	.word	0x0080E0AC
	.word	0x18404901
	.word	0x46876800
	.word	0x0800A4E0
	.word	0x0800A52C
	.word	0x0800A54C
	.word	0x0800A62C
	.word	0x0800A56C
	.word	0x0800A58C
	.word	0x0800A62C
	.word	0x0800A62C
	.word	0x0800A5AC
	.word	0x0800A5CC
	.word	0x0800A62C
	.word	0x0800A5EC
	.word	0x0800A62C
	.word	0x0800A60C
	.word	0x0800A62C
	.word	0x0800A62C
	.word	0x0800A62C
	.word	0x0800A62C
	.word	0x0800A62C
	.word	0x0800A680
	.word	0x20107859
	.word	0x40084240
	.word	0x43082102
	.word	0x68187058
	.word	0x40084902
	.word	0x01C92180
	.word	0xE0794308
	.word	0xFFFE0FFF
	.word	0x20107859
	.word	0x40084240
	.word	0x43082103
	.word	0x68187058
	.word	0x40084902
	.word	0x01C921C0
	.word	0xE0694308
	.word	0xFFFE0FFF
	.word	0x20107859
	.word	0x40084240
	.word	0x43082104
	.word	0x68187058
	.word	0x40084902
	.word	0x01C921C0
	.word	0xE0594308
	.word	0xFFFE0FFF
	.word	0x20107859
	.word	0x40084240
	.word	0x43082104
	.word	0x68187058
	.word	0x40084902
	.word	0x020921B0
	.word	0xE0494308
	.word	0xFFFE0FFF
	.word	0x20107859
	.word	0x40084240
	.word	0x43082104
	.word	0x68187058
	.word	0x40084902
	.word	0x020921F0
	.word	0xE0394308
	.word	0xFFFE0FFF
	.word	0x20107859
	.word	0x40084240
	.word	0x43082103
	.word	0x68187058
	.word	0x40084902
	.word	0x01C921C0
	.word	0xE0294308
	.word	0xFFFE0FFF
	.word	0x20107859
	.word	0x40084240
	.word	0x43082102
	.word	0x68187058
	.word	0x40084902
	.word	0x018921C0
	.word	0xE0194308
	.word	0xFFFE0FFF
	.word	0x20107859
	.word	0x40084240
	.word	0x43082104
	.word	0x68187058
	.word	0x40084902
	.word	0x01C921A0
	.word	0xE0094308
	.word	0xFFFE0FFF
	.word	0x20107859
	.word	0x40084240
	.word	0x68187058
	.word	0x40084902
	.word	0x4A026018
	.word	0x0000E013
	.word	0xFFFE0FFF
	.word	0x080E8898
	.word	0x06094A0E
	.word	0x00480E89
	.word	0x00801840
	.word	0x89401880
	.word	0xD00428FF
	.word	0x20107859
	.word	0x40084240
	.word	0x68187058
	.word	0x0E830600
	.word	0x18C00058
	.word	0x18800080
	.word	0x1C0A8941
	.word	0xD10529FF
	.word	0xF0041C28
	.word	0xE01EFCA3
	.word	0x080E8898
	.word	0xDC112B0E
	.word	0xF0034668
	.word	0x4668FAF9
	.word	0x30017801
	.word	0x02007800
	.word	0x46694308
	.word	0x78093102
	.word	0x43010409
	.word	0xF0041C28
	.word	0xE008FC99
	.word	0x1C20AC01
	.word	0xF0031C11
	.word	0x7821FC39
	.word	0xF0041C28
	.word	0x1C28FCAD
	.word	0xBC30B002
	.word	0x4708BC02
	.word	0x6800B500
	.word	0x0F000500
	.word	0xD10C2800
	.word	0xF0031C08
	.word	0x2831FC29
	.word	0x2832DB07
	.word	0x285ADD03
	.word	0x2859DC03
	.word	0x2001DB01
	.word	0x2000E000
	.word	0x4708BC02
	.word	0x1C04B530
	.word	0xF7FF1C0D
	.word	0x0600FFE5
	.word	0xD0402800
	.word	0xF0031C28
	.word	0x2832FC11
	.word	0x2832D018
	.word	0x2831DC02
	.word	0xE036D005
	.word	0xD0072859
	.word	0xD00A285A
	.word	0x7820E031
	.word	0x40012103
	.word	0xE00D2058
	.word	0x21037820
	.word	0x20604001
	.word	0x7820E008
	.word	0x40012103
	.word	0xE0032068
	.word	0x21037820
	.word	0x205C4001
	.word	0x70214301
	.word	0x20107861
	.word	0x40084240
	.word	0x43082108
	.word	0x68207060
	.word	0x0F800780
	.word	0xD0042803
	.word	0x20047821
	.word	0x40084240
	.word	0x1C207020
	.word	0xFC50F7FF
	.word	0x40082107
	.word	0x78A20040
	.word	0x4249210F
	.word	0x43014011
	.word	0xBC3070A1
	.word	0x4700BC01
	.word	0x6801B500
	.word	0x0F000508
	.word	0xD0072800
	.word	0x0E800608
	.word	0xDC032826
	.word	0xDB01281B
	.word	0xE0002001
	.word	0xBC022000
	.word	0x00004708
	.size sub_0800A468, .-sub_0800A468

@ ============================================================
@ sub_0800A7B8   no stan match   ours 0x0800A7B8 (rom 0x00A7B8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800A7B8
	.type sub_0800A7B8, %function
sub_0800A7B8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r0, #0
	mov	r8, r1
	adds	r7, r2, #0
	ldr	r1, [r5]
	lsls	r0, r1, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #1
	bne	.L0800A85E
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x1a
	cmp	r0, #0x13
	bhi	.L0800A85E
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0800A7E4
	.word	0x0800A834
	.word	0x0800A834
	.word	0x0800A834
	.word	0x0800A834
	.word	0x0800A834
	.word	0x0800A83E
	.word	0x0800A83E
	.word	0x0800A83E
	.word	0x0800A83E
	.word	0x0800A83E
	.word	0x0800A84A
	.word	0x0800A84A
	.word	0x0800A84A
	.word	0x0800A84A
	.word	0x0800A84A
	.word	0x0800A834
	.word	0x0800A83E
	.word	0x0800A84A
	.word	0x0800A84A
	.word	0x0800A834
	.word	0x07807838
	.word	0xD0102800
	.word	0x7838E00A
	.word	0x0F800780
	.word	0xD00A2801
	.word	0x7838E004
	.word	0x0F800780
	.word	0xD0042802
	.word	0x20107869
	.word	0x40084240
	.byte	0x68
	.byte	0x70
.L0800A85E:
	ldr	r1, [r5]
	lsls	r0, r1, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0800A86A
	b	.L0800A9B0
.L0800A86A:
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x1a
	cmp	r0, #0x26
	bls	.L0800A874
	b	.L0800A9B0
.L0800A874:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0800A884
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A920
	.word	0x0800A954
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0800A9B0
	.word	0x0510682A
	.word	0x28010F00
	.word	0x2804DB42
	.word	0x0790DC40
	.word	0x28020F80
	.word	0x03D0D148
	.word	0x30010EC0
	.word	0x4008211F
	.word	0x49030300
	.word	0x43014011
	.word	0x050B6029
	.word	0xE0150F1B
	.word	0xFFFE0FFF
	.word	0x0510682A
	.word	0x28050F00
	.word	0x03D0D028
	.word	0x30010EC0
	.word	0x4008211F
	.word	0x49200300
	.word	0x43014011
	.word	0x05086029
	.word	0x2B070F03
	.word	0x2301D100
	.word	0x03CC4E1C
	.word	0x00800EE0
	.word	0x0E890609
	.word	0x43512254
	.word	0x19801840
	.word	0x42836800
	.word	0x0EE0D00C
	.word	0x18400080
	.word	0x68011980
	.word	0x4001200F
	.word	0x2010786A
	.word	0x40104240
	.word	0x70684308
.L0800A9B0:
	ldr	r0, [r5]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L0800A9C8
	ldrb	r0, [r5]
	movs	r1, #4
	rsbs	r1, r1, #0
	ands	r1, r0
	movs	r0, #1
	orrs	r1, r0
	strb	r1, [r5]
.L0800A9C8:
	mov	r0, r8
	cmp	r0, #3
	beq	.L0800A9F8
	cmp	r0, #3
	ble	.L0800A9D6
	cmp	r0, #4
	beq	.L0800AA00
.L0800A9D6:
	ldrb	r0, [r7]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1a
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	mov	r1, r8
	cmp	r1, #0
	bne	.L0800A9E8
	adds	r0, #8
.L0800A9E8:
	adds	r4, r0, #0
	b	.L0800AA02
	.word	0xFFFE0FFF
	.word	0x080E81B4
	.word	0x080E8164
.L0800A9F8:
	ldr	r4, [pc, #0]
	b	.L0800AA02
	.word	0x080E81A4
.L0800AA00:
	ldr	r4, [pc, #0x28]
.L0800AA02:
	ldr	r1, [r5]
	lsls	r0, r1, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L0800AA4E
	cmp	r0, #1
	bne	.L0800AA30
	bl	sub_080D099C
	asrs	r0, r0, #3
	movs	r1, #0xff
	ands	r0, r1
	ldrb	r4, [r4, #7]
	cmp	r0, r4
	bhs	.L0800AACE
	ldrb	r1, [r5, #1]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r5, #1]
	b	.L0800AACE
	.word	0x080E81AC
.L0800AA30:
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x1a
	cmp	r0, #0x18
	bne	.L0800AACE
	bl	sub_080D099C
	asrs	r0, r0, #3
	movs	r1, #0xff
	ands	r0, r1
	ldrb	r4, [r4]
	cmp	r0, r4
	bhs	.L0800AACE
	adds	r0, r5, #0
	movs	r1, #0x19
	b	.L0800AAB2
.L0800AA4E:
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #0
	beq	.L0800AA5A
	cmp	r0, #3
	bne	.L0800AA88
.L0800AA5A:
	bl	sub_080D099C
	asrs	r1, r0, #3
	movs	r0, #0xff
	ands	r1, r0
	ldrb	r2, [r4, #4]
	cmp	r1, r2
	blt	.L0800AAAE
	ldrb	r3, [r4, #5]
	adds	r0, r3, r2
	cmp	r1, r0
	bge	.L0800AA78
	adds	r0, r5, #0
	movs	r1, #0x16
	b	.L0800AAB2
.L0800AA78:
	ldrb	r0, [r4, #6]
	adds	r0, r0, r3
	adds	r0, r0, r2
	cmp	r1, r0
	bge	.L0800AACE
	adds	r0, r5, #0
	movs	r1, #0x17
	b	.L0800AAB2
.L0800AA88:
	cmp	r0, #1
	bne	.L0800AACE
	bl	sub_080D099C
	asrs	r1, r0, #3
	movs	r0, #0xff
	ands	r1, r0
	ldrb	r2, [r4, #1]
	cmp	r1, r2
	bge	.L0800AAA6
	adds	r0, r5, #0
	movs	r1, #0
	bl	sub_0800A128
	b	.L0800AACE
.L0800AAA6:
	ldrb	r3, [r4, #2]
	adds	r0, r3, r2
	cmp	r1, r0
	bge	.L0800AABA
.L0800AAAE:
	adds	r0, r5, #0
	movs	r1, #0x15
.L0800AAB2:
	movs	r2, #8
	bl	sub_0800A13C
	b	.L0800AACE
.L0800AABA:
	ldrb	r0, [r4, #3]
	adds	r0, r0, r3
	adds	r0, r0, r2
	cmp	r1, r0
	bge	.L0800AACE
	adds	r0, r5, #0
	movs	r1, #0x16
	movs	r2, #8
	bl	sub_0800A13C
.L0800AACE:
	mov	r0, r8
	cmp	r0, #0
	bne	.L0800AAE8
	ldr	r0, [r5]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L0800AAFA
	adds	r0, r5, #0
	movs	r1, #1
	bl	sub_0800A128
	b	.L0800AAFA
.L0800AAE8:
	ldr	r0, [r5]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0800AAFA
	adds	r0, r5, #0
	movs	r1, #2
	bl	sub_0800A128
.L0800AAFA:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x1C04B510
	.word	0xD1002901
	.word	0x2901E0A0
	.word	0x2900DC02
	.word	0xE1F0D007
	.word	0xD1002902
	.word	0x2903E0FF
	.word	0xE183D100
	.word	0x1C20E1E9
	.word	0xF7FF2100
	.word	0x6821FAFD
	.word	0x0F000508
	.word	0xD0742800
	.word	0x0E800608
	.word	0xD8702826
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x0800AB50
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800AC18
	.word	0x0800ABEC
	.word	0x0800AC18
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x0800AC22
	.word	0x20107861
	.word	0x40084240
	.word	0x43082107
	.word	0x78217060
	.word	0x42402004
	.word	0x21014008
	.word	0x70204308
	.word	0x49026820
	.word	0x60204008
	.word	0x0000E007
	.word	0xFFFE0FFF
	.word	0x20107861
	.word	0x40084240
	.word	0x88217060
	.word	0x40084809
	.word	0xD0002800
	.word	0xF0C5E165
	.word	0x10C0FEB5
	.word	0x400821FF
	.word	0xD9002809
	.word	0x1C20E15D
	.word	0x22082115
	.word	0xFA7AF7FF
	.word	0x0000E157
	.word	0x00000F03
	.word	0x05086821
	.word	0x1C0A0F00
	.word	0xD1002800
	.word	0x0610E14D
	.word	0x28260E80
	.word	0xE148D900
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x0800AC78
	.word	0x0800AD14
	.word	0x0800AD14
	.word	0x0800AD14
	.word	0x0800AD14
	.word	0x0800AD14
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AD14
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AD14
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0F000510
	.word	0xD0652801
	.word	0x6821E06A
	.word	0x0F000508
	.word	0x28001C0A
	.word	0xE0E6D100
	.word	0x0E800610
	.word	0xD9002826
	.word	0x0080E0E1
	.word	0x18404901
	.word	0x46876800
	.word	0x0800AD44
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800ADE0
	.word	0x0800ADE0
	.word	0x0800ADE0
	.word	0x0800ADE0
	.word	0x0800ADE0
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800ADE0
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AE12
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0F000510
	.word	0xD1052801
	.word	0x20107861
	.word	0x40084240
	.word	0xE0067060
	.word	0x21107860
	.word	0x40014249
	.word	0x43012006
	.word	0x78207061
	.word	0x42492104
	.word	0x20014001
	.word	0x70214301
	.word	0x7861E073
	.word	0x42402010
	.word	0x70604008
	.word	0x20047821
	.word	0x40084240
	.word	0x43082101
	.word	0xE0667020
	.word	0x21037820
	.word	0x70204308
	.word	0x05086821
	.word	0x28000F00
	.word	0x0608D05D
	.word	0x28260E80
	.word	0x0080D859
	.word	0x18404901
	.word	0x46876800
	.word	0x0800AE54
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEF0
	.word	0x0800AEFA
	.word	0x0800AEF0
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x0800AEFA
	.word	0x20107861
	.word	0x40084240
	.word	0xBC107060
	.word	0x4700BC01
	.word	0x6800B500
	.word	0x0F800780
	.word	0xD00B2801
	.word	0xDC022801
	.word	0xD0032800
	.word	0x2802E00E
	.word	0xE00BD008
	.word	0xE00A4800
	.word	0x0845C674
	.word	0xE0064800
	.word	0x0845C67C
	.word	0xE0024800
	.word	0x0845C684
	.word	0xBC022000
	.word	0x00004708
	.size sub_0800A7B8, .-sub_0800A7B8

@ ============================================================
@ sub_0800AF3C   no stan match   ours 0x0800AF3C (rom 0x00AF3C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800AF3C
	.type sub_0800AF3C, %function
sub_0800AF3C:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r7, r1, #0
	adds	r6, r2, #0
	ldr	r2, [pc, #0x20]
	ldr	r1, [r5]
	lsls	r0, r1, #0x18
	lsrs	r3, r0, #0x1a
	lsls	r0, r3, #1
	adds	r0, r0, r3
	lsls	r0, r0, #2
	adds	r0, r0, r2
	ldr	r0, [r0]
	mov	ip, r0
	movs	r4, #0xff
	lsls	r1, r1, #0x14
	lsrs	r0, r1, #0x1c
	cmp	r0, #0
	bne	.L0800AF70
	ldr	r0, [pc, #8]
	b	.L0800B0B4
	.word	0x88980000
	.word	0xC5B4080E
	.byte	0x45
	.byte	0x08
.L0800AF70:
	cmp	r0, #1
	bne	.L0800AF7C
	ldr	r0, [pc, #0]
	b	.L0800B0B4
	.word	0x0845C764
.L0800AF7C:
	cmp	r3, #0x14
	beq	.L0800B01E
	subs	r0, #2
	cmp	r0, #6
	bls	.L0800AF88
	b	.L0800B0AC
.L0800AF88:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0800AF98
	.word	0x0800AFB4
	.word	0x0800AFC6
	.word	0x0800AFD8
	.word	0x0800AFEA
	.word	0x0800AFFC
	.word	0x0800B0AC
	.word	0x0800B00E
	.word	0x06096829
	.word	0x00480E89
	.word	0x00801840
	.word	0x79041880
	.word	0x6829E072
	.word	0x0E890609
	.word	0x18400048
	.word	0x18800080
	.word	0xE0697944
	.word	0x06096829
	.word	0x00480E89
	.word	0x00801840
	.word	0x79841880
	.word	0x6829E060
	.word	0x0E890609
	.word	0x18400048
	.word	0x18800080
	.word	0xE05779C4
	.word	0x06096829
	.word	0x00480E89
	.word	0x00801840
	.word	0x7A041880
	.word	0x6828E04E
	.word	0x0F800780
	.word	0x28032401
	.word	0x2400D048
	.byte	0x46
	.byte	0xE0
.L0800B01E:
	cmp	r0, #7
	bne	.L0800B026
	movs	r4, #0xc
	b	.L0800B0AC
.L0800B026:
	cmp	r0, #4
	beq	.L0800B03E
	cmp	r0, #4
	bgt	.L0800B034
	cmp	r0, #3
	beq	.L0800B03A
	b	.L0800B044
.L0800B034:
	cmp	r0, #5
	beq	.L0800B042
	b	.L0800B044
.L0800B03A:
	movs	r4, #0
	b	.L0800B044
.L0800B03E:
	movs	r4, #4
	b	.L0800B044
.L0800B042:
	movs	r4, #8
.L0800B044:
	cmp	r7, #0
	beq	.L0800B064
	ldr	r1, [r7]
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x1a
	cmp	r0, #0x14
	bne	.L0800B064
	lsls	r0, r1, #0x14
	lsrs	r1, r0, #0x1c
	cmp	r1, #7
	beq	.L0800B064
	ldr	r0, [r5]
	lsls	r0, r0, #0x14
	lsrs	r3, r0, #0x1c
	cmp	r1, r3
	bge	.L0800B088
.L0800B064:
	cmp	r6, #0
	beq	.L0800B0AC
	ldr	r2, [r6]
	lsls	r0, r2, #0x18
	lsrs	r0, r0, #0x1a
	cmp	r0, #0x14
	bne	.L0800B0AC
	lsls	r0, r2, #0x14
	lsrs	r2, r0, #0x1c
	cmp	r2, #7
	beq	.L0800B0AC
	ldr	r0, [r5]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r2, r0
	blt	.L0800B0AC
	adds	r0, r4, #1
	b	.L0800B0A8
.L0800B088:
	cmp	r6, #0
	beq	.L0800B0A2
	ldr	r2, [r6]
	lsls	r0, r2, #0x18
	lsrs	r0, r0, #0x1a
	cmp	r0, #0x14
	bne	.L0800B0A2
	lsls	r0, r2, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #7
	beq	.L0800B0A2
	cmp	r0, r3
	bge	.L0800B0A6
.L0800B0A2:
	adds	r0, r4, #2
	b	.L0800B0A8
.L0800B0A6:
	adds	r0, r4, #3
.L0800B0A8:
	lsls	r0, r0, #0x18
	lsrs	r4, r0, #0x18
.L0800B0AC:
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #2
	add	r0, ip
.L0800B0B4:
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800AF3C, .-sub_0800AF3C

@ ============================================================
@ sub_0800B0BC   no stan match   ours 0x0800B0BC (rom 0x00B0BC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B0BC
	.type sub_0800B0BC, %function
sub_0800B0BC:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	movs	r0, #0
	adds	r4, r6, #0
	stm	r4!, {r0}
	movs	r5, #0x66
	movs	r7, #1
	rsbs	r7, r7, #0
.L0800B0CC:
	adds	r0, r4, #0
	bl	sub_0800B24C
	adds	r4, #4
	subs	r5, #1
	cmp	r5, r7
	bne	.L0800B0CC
	movs	r4, #0
	ldr	r5, [pc, #0x1c]
.L0800B0DE:
	adds	r0, r4, r5
	ldrb	r0, [r0]
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r6, r0
	bl	sub_0800B2B4
	adds	r4, #1
	cmp	r4, #0x15
	bls	.L0800B0DE
	adds	r0, r6, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E8A6C
	.word	0x47706800
	.size sub_0800B0BC, .-sub_0800B0BC

@ ============================================================
@ sub_0800B104   no stan match   ours 0x0800B104 (rom 0x00B104)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B104
	.type sub_0800B104, %function
sub_0800B104:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #0x66
	ble	.L0800B110
	movs	r0, #0
	b	.L0800B11A
.L0800B110:
	lsls	r0, r1, #2
	adds	r0, #4
	adds	r0, r2, r0
	bl	sub_0800B260
.L0800B11A:
	pop	{r1}
	bx	r1
	.size sub_0800B104, .-sub_0800B104

@ ============================================================
@ sub_0800B120   no stan match   ours 0x0800B120 (rom 0x00B120)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B120
	.type sub_0800B120, %function
sub_0800B120:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #0x66
	ble	.L0800B12C
	movs	r0, #0
	b	.L0800B136
.L0800B12C:
	lsls	r0, r1, #2
	adds	r0, #4
	adds	r0, r2, r0
	bl	sub_0800B268
.L0800B136:
	pop	{r1}
	bx	r1
	.size sub_0800B120, .-sub_0800B120

@ ============================================================
@ sub_0800B13C   no stan match   ours 0x0800B13C (rom 0x00B13C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B13C
	.type sub_0800B13C, %function
sub_0800B13C:
	push	{r4, r5, lr}
	movs	r5, #0
	adds	r4, r0, #4
.L0800B142:
	adds	r0, r4, #0
	bl	sub_0800B260
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800B158
	adds	r0, r4, #0
	bl	sub_0800B268
	cmp	r0, #0
	bne	.L0800B15C
.L0800B158:
	movs	r0, #0
	b	.L0800B166
.L0800B15C:
	adds	r4, #4
	adds	r5, #1
	cmp	r5, #0x66
	bls	.L0800B142
	movs	r0, #1
.L0800B166:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x1C06B570
	.word	0x48092500
	.word	0x78001828
	.word	0x30040080
	.word	0x1C201834
	.word	0xF86EF000
	.word	0x28000600
	.word	0x1C20D004
	.word	0xF86CF000
	.word	0xD1032800
	.word	0xE0052000
	.word	0x080E8A82
	.word	0x2D0E3501
	.word	0x2001D9E7
	.word	0xBC02BC70
	.word	0x00004708
	.size sub_0800B13C, .-sub_0800B13C

@ ============================================================
@ sub_0800B1AC   no stan match   ours 0x0800B1AC (rom 0x00B1AC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B1AC
	.type sub_0800B1AC, %function
sub_0800B1AC:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	movs	r5, #0
.L0800B1B2:
	ldr	r0, [pc, #0x24]
	adds	r0, r5, r0
	ldrb	r0, [r0]
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r4, r6, r0
	adds	r0, r4, #0
	bl	sub_0800B260
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800B1D4
	adds	r0, r4, #0
	bl	sub_0800B268
	cmp	r0, #0
	bne	.L0800B1DC
.L0800B1D4:
	movs	r0, #0
	b	.L0800B1E4
	.word	0x080E8A91
.L0800B1DC:
	adds	r5, #1
	cmp	r5, #0x13
	bls	.L0800B1B2
	movs	r0, #1
.L0800B1E4:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size sub_0800B1AC, .-sub_0800B1AC

@ ============================================================
@ sub_0800B1EC   no stan match   ours 0x0800B1EC (rom 0x00B1EC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B1EC
	.type sub_0800B1EC, %function
sub_0800B1EC:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r5, r1, #0
	adds	r0, r5, #0
	bl	sub_0800E178
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L0800B220
	adds	r0, r5, #0
	bl	sub_0800E174
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r6, r0
	bl	sub_0800B27C
	ldr	r0, [r6]
	adds	r1, r0, #0
	ldr	r0, [pc, #0x14]
	subs	r0, r0, r1
	cmp	r0, r4
	bls	.L0800B21C
	adds	r0, r4, #0
.L0800B21C:
	adds	r0, r1, r0
	str	r0, [r6]
.L0800B220:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x3B9ACA00
	.word	0x60012100
	.word	0x00004770
	.size sub_0800B1EC, .-sub_0800B1EC

@ ============================================================
@ sub_0800B234   no stan match   ours 0x0800B234 (rom 0x00B234)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B234
	.type sub_0800B234, %function
sub_0800B234:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #0x66
	bgt	.L0800B246
	lsls	r0, r1, #2
	adds	r0, #4
	adds	r0, r2, r0
	bl	sub_0800B2B4
.L0800B246:
	pop	{r0}
	bx	r0
	.word	0x22806801
	.word	0x40110612
	.word	0x78C26001
	.word	0x4011217F
	.word	0x477070C1
	.word	0x0FC06800
	.word	0x00004770
	.size sub_0800B234, .-sub_0800B234

@ ============================================================
@ sub_0800B268   no stan match   ours 0x0800B268 (rom 0x00B268)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B268
	.type sub_0800B268, %function
sub_0800B268:
	push	{lr}
	ldr	r0, [r0]
	cmp	r0, #0
	blt	.L0800B274
	movs	r0, #0
	b	.L0800B278
.L0800B274:
	lsls	r0, r0, #1
	lsrs	r0, r0, #1
.L0800B278:
	pop	{r1}
	bx	r1
	.word	0x1C02B500
	.word	0x28006810
	.word	0x78D0DB03
	.word	0x43082180
	.word	0x681370D0
	.word	0x08410058
	.word	0x42814805
	.word	0x3101D806
	.word	0x40014804
	.word	0x40183001
	.word	0x60104308
	.word	0x4700BC01
	.word	0x3B9AC9FF
	.word	0x7FFFFFFF
	.word	0x1C02B500
	.word	0x28006810
	.word	0x78D0DB03
	.word	0x43082180
	.word	0xBC0170D0
	.word	0x00004700
	.size sub_0800B268, .-sub_0800B268

@ ============================================================
@ sub_0800B2CC   no stan match   ours 0x0800B2CC (rom 0x00B2CC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B2CC
	.type sub_0800B2CC, %function
sub_0800B2CC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r6, r0, #0
	adds	r4, r6, #0
	movs	r5, #0x3f
	add	r0, sp, #4
	mov	r8, r0
	movs	r0, #5
	add	r0, sp, r0
	mov	sb, r0
	movs	r0, #6
	add	r0, sp, r0
	mov	sl, r0
	mov	r0, sp
	adds	r0, #7
	str	r0, [sp, #0xc]
	adds	r0, #1
	str	r0, [sp, #0x10]
	adds	r0, #1
	str	r0, [sp, #0x14]
	movs	r7, #1
	rsbs	r7, r7, #0
.L0800B300:
	adds	r0, r4, #0
	bl	sub_0800DBA8
	adds	r4, #2
	subs	r5, #1
	cmp	r5, r7
	bne	.L0800B300
	mov	r0, r8
	movs	r1, #0
	bl	sub_0800DB0C
	add	r0, sp, #4
	ldrb	r1, [r0]
	mov	r0, sp
	movs	r2, #1
	bl	sub_0800DBC0
	adds	r0, r6, #0
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	adds	r4, r6, #2
	mov	r0, sb
	movs	r1, #0x10
	bl	sub_0800DB0C
	mov	r0, sp
	adds	r0, #5
	ldrb	r1, [r0]
	mov	r0, sp
	movs	r2, #1
	bl	sub_0800DBC0
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	adds	r4, r6, #4
	mov	r0, sl
	movs	r1, #8
	bl	sub_0800DB0C
	mov	r0, sp
	adds	r0, #6
	ldrb	r1, [r0]
	mov	r0, sp
	movs	r2, #1
	bl	sub_0800DBC0
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	adds	r4, r6, #6
	ldr	r0, [sp, #0xc]
	movs	r1, #0x18
	bl	sub_0800DB0C
	mov	r0, sp
	adds	r0, #7
	ldrb	r1, [r0]
	mov	r0, sp
	movs	r2, #1
	bl	sub_0800DBC0
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	adds	r4, #2
	ldr	r0, [sp, #0x10]
	movs	r1, #0x20
	bl	sub_0800DB0C
	add	r0, sp, #8
	ldrb	r1, [r0]
	mov	r0, sp
	movs	r2, #1
	bl	sub_0800DBC0
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	adds	r4, #2
	ldr	r0, [sp, #0x14]
	movs	r1, #0x4c
	bl	sub_0800DB0C
	mov	r0, sp
	adds	r0, #9
	ldrb	r1, [r0]
	mov	r0, sp
	movs	r2, #1
	bl	sub_0800DBC0
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	adds	r0, r6, #0
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x18400049
	.word	0x00004770
	.size sub_0800B2CC, .-sub_0800B2CC

@ ============================================================
@ sub_0800B3F0   no stan match   ours 0x0800B3F0 (rom 0x00B3F0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B3F0
	.type sub_0800B3F0, %function
sub_0800B3F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	mov	r8, r1
	movs	r5, #0
	adds	r6, r0, #0
	adds	r6, #0x80
	adds	r4, r0, #0
	cmp	r4, r6
	beq	.L0800B444
	mov	r7, sp
.L0800B408:
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800B418
	adds	r5, #0x63
	b	.L0800B43E
.L0800B418:
	adds	r0, r4, #0
	bl	sub_0800DBF0
	strb	r0, [r7]
	mov	r0, sp
	bl	sub_0800DB10
	movs	r1, #0
	cmp	r0, r8
	bne	.L0800B42E
	movs	r1, #1
.L0800B42E:
	cmp	r1, #0
	beq	.L0800B43E
	adds	r0, r4, #0
	bl	sub_0800DC28
	adds	r1, r5, #0
	adds	r1, #0x63
	subs	r5, r1, r0
.L0800B43E:
	adds	r4, #2
	cmp	r4, r6
	bne	.L0800B408
.L0800B444:
	adds	r0, r5, #0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800B3F0, .-sub_0800B3F0

@ ============================================================
@ sub_0800B454   no stan match   ours 0x0800B454 (rom 0x00B454)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B454
	.type sub_0800B454, %function
sub_0800B454:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	mov	r8, r1
	movs	r6, #0
	adds	r5, r0, #0
	adds	r5, #0x80
	adds	r4, r0, #0
	cmp	r4, r5
	beq	.L0800B4A0
	mov	r7, sp
.L0800B46C:
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800B49A
	adds	r0, r4, #0
	bl	sub_0800DBF0
	strb	r0, [r7]
	mov	r0, sp
	bl	sub_0800DB10
	movs	r1, #0
	cmp	r0, r8
	bne	.L0800B48E
	movs	r1, #1
.L0800B48E:
	cmp	r1, #0
	beq	.L0800B49A
	adds	r0, r4, #0
	bl	sub_0800DC28
	adds	r6, r6, r0
.L0800B49A:
	adds	r4, #2
	cmp	r4, r5
	bne	.L0800B46C
.L0800B4A0:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800B454, .-sub_0800B454

@ ============================================================
@ sub_0800B4B0   no stan match   ours 0x0800B4B0 (rom 0x00B4B0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B4B0
	.type sub_0800B4B0, %function
sub_0800B4B0:
	push	{r4, r5, r6, lr}
	movs	r6, #0
	adds	r5, r0, #0
	adds	r5, #0x80
	adds	r4, r0, #0
	cmp	r4, r5
	beq	.L0800B4D6
.L0800B4BE:
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800B4CE
	adds	r0, r6, #0
	b	.L0800B4DA
.L0800B4CE:
	adds	r4, #2
	adds	r6, #1
	cmp	r4, r5
	bne	.L0800B4BE
.L0800B4D6:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800B4DA:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xB084B510
	.word	0x9001243F
	.word	0x90033080
	.word	0x1E90E00B
	.word	0xFB90F002
	.word	0x28000600
	.word	0x1C20D001
	.word	0x9803E00D
	.word	0x90033802
	.word	0x9A033C01
	.word	0x21009801
	.word	0xD1004282
	.word	0x29002101
	.word	0x2001D0EB
	.word	0xB0044240
	.word	0xBC02BC10
	.word	0x00004708
	.size sub_0800B4B0, .-sub_0800B4B0

@ ============================================================
@ sub_0800B524   no stan match   ours 0x0800B524 (rom 0x00B524)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B524
	.type sub_0800B524, %function
sub_0800B524:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	mov	r8, r1
	movs	r6, #0
	adds	r5, r0, #0
	adds	r5, #0x80
	adds	r4, r0, #0
	cmp	r4, r5
	beq	.L0800B56E
	mov	r7, sp
.L0800B53C:
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800B566
	adds	r0, r4, #0
	bl	sub_0800DBF0
	strb	r0, [r7]
	mov	r0, sp
	bl	sub_0800DB10
	movs	r1, #0
	cmp	r0, r8
	bne	.L0800B55E
	movs	r1, #1
.L0800B55E:
	cmp	r1, #0
	beq	.L0800B566
	adds	r0, r6, #0
	b	.L0800B572
.L0800B566:
	adds	r4, #2
	adds	r6, #1
	cmp	r4, r5
	bne	.L0800B53C
.L0800B56E:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800B572:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x18400049
	.word	0x00004770
	.size sub_0800B524, .-sub_0800B524

@ ============================================================
@ sub_0800B588   no stan match   ours 0x0800B588 (rom 0x00B588)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B588
	.type sub_0800B588, %function
sub_0800B588:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	adds	r6, r1, #0
	str	r2, [sp, #4]
	cmp	r6, #0x50
	ble	.L0800B598
	adds	r0, r2, #0
	b	.L0800B638
.L0800B598:
	adds	r7, r0, #0
	adds	r7, #0x80
	adds	r5, r0, #0
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L0800B638
	cmp	r5, r7
	beq	.L0800B638
.L0800B5A8:
	adds	r0, r5, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800B5E6
	movs	r0, #0x63
	str	r0, [sp, #8]
	add	r1, sp, #8
	ldr	r0, [sp, #4]
	add	r4, sp, #4
	cmp	r0, #0x63
	bls	.L0800B5C4
	adds	r4, r1, #0
.L0800B5C4:
	ldr	r4, [r4]
	add	r0, sp, #0xc
	adds	r1, r6, #0
	bl	sub_0800DB0C
	add	r0, sp, #0xc
	ldrb	r1, [r0]
	mov	r0, sp
	adds	r2, r4, #0
	bl	sub_0800DBC0
	adds	r0, r5, #0
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	b	.L0800B626
.L0800B5E6:
	adds	r0, r5, #0
	bl	sub_0800DBF0
	mov	r1, sp
	adds	r1, #0xd
	strb	r0, [r1]
	adds	r0, r1, #0
	bl	sub_0800DB10
	movs	r1, #0
	cmp	r0, r6
	bne	.L0800B600
	movs	r1, #1
.L0800B600:
	cmp	r1, #0
	beq	.L0800B62C
	adds	r0, r5, #0
	bl	sub_0800DC28
	movs	r1, #0x63
	subs	r1, r1, r0
	str	r1, [sp, #0x10]
	add	r2, sp, #0x10
	ldr	r0, [sp, #4]
	add	r4, sp, #4
	cmp	r0, r1
	bls	.L0800B61C
	adds	r4, r2, #0
.L0800B61C:
	ldr	r4, [r4]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	sub_0800DC3C
.L0800B626:
	ldr	r0, [sp, #4]
	subs	r0, r0, r4
	str	r0, [sp, #4]
.L0800B62C:
	adds	r5, #2
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L0800B638
	cmp	r5, r7
	bne	.L0800B5A8
.L0800B638:
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x1C06B5F0
	.word	0x253F1C34
	.word	0x427F2701
	.word	0xF0021C20
	.word	0x3404FBFB
	.word	0x42BD3D01
	.word	0x1C30D1F8
	.word	0xBC02BCF0
	.word	0x00004708
	.word	0x18400089
	.word	0x00004770
	.size sub_0800B588, .-sub_0800B588

@ ============================================================
@ sub_0800B66C   no stan match   ours 0x0800B66C (rom 0x00B66C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B66C
	.type sub_0800B66C, %function
sub_0800B66C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r7, r1, #0
	movs	r5, #0
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r6, r0, r1
	adds	r4, r0, #0
	cmp	r4, r6
	beq	.L0800B6BC
.L0800B680:
	adds	r0, r4, #0
	bl	sub_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800B690
	adds	r5, #0x63
	b	.L0800B6B6
.L0800B690:
	mov	r0, sp
	adds	r1, r4, #0
	bl	sub_0800DE98
	mov	r0, sp
	bl	sub_0800DC94
	movs	r1, #0
	cmp	r0, r7
	bne	.L0800B6A6
	movs	r1, #1
.L0800B6A6:
	cmp	r1, #0
	beq	.L0800B6B6
	adds	r0, r4, #0
	bl	sub_0800DED0
	adds	r1, r5, #0
	adds	r1, #0x63
	subs	r5, r1, r0
.L0800B6B6:
	adds	r4, #4
	cmp	r4, r6
	bne	.L0800B680
.L0800B6BC:
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800B66C, .-sub_0800B66C

@ ============================================================
@ sub_0800B6C8   no stan match   ours 0x0800B6C8 (rom 0x00B6C8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B6C8
	.type sub_0800B6C8, %function
sub_0800B6C8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r7, r1, #0
	movs	r6, #0
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r5, r0, r1
	adds	r4, r0, #0
	cmp	r4, r5
	beq	.L0800B710
.L0800B6DC:
	adds	r0, r4, #0
	bl	sub_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800B70A
	mov	r0, sp
	adds	r1, r4, #0
	bl	sub_0800DE98
	mov	r0, sp
	bl	sub_0800DC94
	movs	r1, #0
	cmp	r0, r7
	bne	.L0800B6FE
	movs	r1, #1
.L0800B6FE:
	cmp	r1, #0
	beq	.L0800B70A
	adds	r0, r4, #0
	bl	sub_0800DED0
	adds	r6, r6, r0
.L0800B70A:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0800B6DC
.L0800B710:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800B6C8, .-sub_0800B6C8

@ ============================================================
@ sub_0800B71C   no stan match   ours 0x0800B71C (rom 0x00B71C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B71C
	.type sub_0800B71C, %function
sub_0800B71C:
	push	{r4, r5, r6, lr}
	movs	r6, #0
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r5, r0, r1
	adds	r4, r0, #0
	cmp	r4, r5
	beq	.L0800B744
.L0800B72C:
	adds	r0, r4, #0
	bl	sub_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800B73C
	adds	r0, r6, #0
	b	.L0800B748
.L0800B73C:
	adds	r4, #4
	adds	r6, #1
	cmp	r4, r5
	bne	.L0800B72C
.L0800B744:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800B748:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size sub_0800B71C, .-sub_0800B71C

@ ============================================================
@ sub_0800B750   no stan match   ours 0x0800B750 (rom 0x00B750)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B750
	.type sub_0800B750, %function
sub_0800B750:
	push	{r4, lr}
	sub	sp, #0x10
	movs	r4, #0x3f
	str	r0, [sp, #4]
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r0, r1
	str	r0, [sp, #0xc]
	b	.L0800B77A
.L0800B762:
	subs	r0, r2, #4
	bl	sub_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800B772
	adds	r0, r4, #0
	b	.L0800B78E
.L0800B772:
	ldr	r0, [sp, #0xc]
	subs	r0, #4
	str	r0, [sp, #0xc]
	subs	r4, #1
.L0800B77A:
	ldr	r2, [sp, #0xc]
	ldr	r0, [sp, #4]
	movs	r1, #0
	cmp	r2, r0
	bne	.L0800B786
	movs	r1, #1
.L0800B786:
	cmp	r1, #0
	beq	.L0800B762
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800B78E:
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size sub_0800B750, .-sub_0800B750

@ ============================================================
@ sub_0800B798   no stan match   ours 0x0800B798 (rom 0x00B798)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B798
	.type sub_0800B798, %function
sub_0800B798:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r7, r1, #0
	movs	r6, #0
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r5, r0, r1
	adds	r4, r0, #0
	cmp	r4, r5
	beq	.L0800B7DE
.L0800B7AC:
	adds	r0, r4, #0
	bl	sub_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800B7D6
	mov	r0, sp
	adds	r1, r4, #0
	bl	sub_0800DE98
	mov	r0, sp
	bl	sub_0800DC94
	movs	r1, #0
	cmp	r0, r7
	bne	.L0800B7CE
	movs	r1, #1
.L0800B7CE:
	cmp	r1, #0
	beq	.L0800B7D6
	adds	r0, r6, #0
	b	.L0800B7E2
.L0800B7D6:
	adds	r4, #4
	adds	r6, #1
	cmp	r4, r5
	bne	.L0800B7AC
.L0800B7DE:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800B7E2:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x18400089
	.word	0x00004770
	.size sub_0800B798, .-sub_0800B798

@ ============================================================
@ sub_0800B7F4   no stan match   ours 0x0800B7F4 (rom 0x00B7F4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B7F4
	.type sub_0800B7F4, %function
sub_0800B7F4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x14
	adds	r7, r1, #0
	str	r2, [sp, #8]
	cmp	r7, #0xaa
	ble	.L0800B808
	adds	r0, r2, #0
	b	.L0800B8B8
.L0800B808:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r1, r1, r0
	mov	r8, r1
	adds	r6, r0, #0
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq	.L0800B8B8
	cmp	r6, r8
	beq	.L0800B8B8
.L0800B81C:
	adds	r0, r6, #0
	bl	sub_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800B86A
	movs	r0, #0x63
	str	r0, [sp, #0xc]
	add	r1, sp, #0xc
	ldr	r0, [sp, #8]
	add	r5, sp, #8
	cmp	r0, #0x63
	bls	.L0800B838
	adds	r5, r1, #0
.L0800B838:
	ldr	r5, [r5]
	add	r4, sp, #4
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	sub_0800DC88
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #5
	ldrb	r2, [r0]
	lsls	r2, r2, #8
	orrs	r2, r1
	adds	r0, #1
	ldrb	r1, [r0]
	lsls	r1, r1, #0x10
	orrs	r1, r2
	mov	r0, sp
	adds	r2, r5, #0
	bl	sub_0800DE60
	ldr	r0, [sp]
	str	r0, [r6]
	ldr	r0, [sp, #8]
	subs	r0, r0, r5
	b	.L0800B8AA
.L0800B86A:
	mov	r0, sp
	adds	r1, r6, #0
	bl	sub_0800DE98
	mov	r0, sp
	bl	sub_0800DC94
	movs	r1, #0
	cmp	r0, r7
	bne	.L0800B880
	movs	r1, #1
.L0800B880:
	cmp	r1, #0
	beq	.L0800B8AC
	adds	r0, r6, #0
	bl	sub_0800DED0
	movs	r1, #0x63
	subs	r1, r1, r0
	str	r1, [sp, #0x10]
	add	r2, sp, #0x10
	ldr	r0, [sp, #8]
	add	r4, sp, #8
	cmp	r0, r1
	bls	.L0800B89C
	adds	r4, r2, #0
.L0800B89C:
	ldr	r4, [r4]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	sub_0800DEE4
	ldr	r0, [sp, #8]
	subs	r0, r0, r4
.L0800B8AA:
	str	r0, [sp, #8]
.L0800B8AC:
	adds	r6, #4
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq	.L0800B8B8
	cmp	r6, r8
	bne	.L0800B81C
.L0800B8B8:
	add	sp, #0x14
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x1C06B5F0
	.word	0x253F1C34
	.word	0x427F2701
	.word	0xF0021C20
	.word	0x3402FB8D
	.word	0x42BD3D01
	.word	0x1C30D1F8
	.word	0xBC02BCF0
	.word	0x00004708
	.word	0x18400049
	.word	0x00004770
	.size sub_0800B7F4, .-sub_0800B7F4

@ ============================================================
@ sub_0800B8F0   no stan match   ours 0x0800B8F0 (rom 0x00B8F0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B8F0
	.type sub_0800B8F0, %function
sub_0800B8F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	mov	r8, r1
	movs	r5, #0
	adds	r6, r0, #0
	adds	r6, #0x80
	adds	r4, r0, #0
	cmp	r4, r6
	beq	.L0800B944
	mov	r7, sp
.L0800B908:
	adds	r0, r4, #0
	bl	sub_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800B918
	adds	r5, #0x63
	b	.L0800B93E
.L0800B918:
	adds	r0, r4, #0
	bl	sub_0800E038
	strb	r0, [r7]
	mov	r0, sp
	bl	sub_0800DF34
	movs	r1, #0
	cmp	r0, r8
	bne	.L0800B92E
	movs	r1, #1
.L0800B92E:
	cmp	r1, #0
	beq	.L0800B93E
	adds	r0, r4, #0
	bl	sub_0800E070
	adds	r1, r5, #0
	adds	r1, #0x63
	subs	r5, r1, r0
.L0800B93E:
	adds	r4, #2
	cmp	r4, r6
	bne	.L0800B908
.L0800B944:
	adds	r0, r5, #0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800B8F0, .-sub_0800B8F0

@ ============================================================
@ sub_0800B954   no stan match   ours 0x0800B954 (rom 0x00B954)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B954
	.type sub_0800B954, %function
sub_0800B954:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	mov	r8, r1
	movs	r6, #0
	adds	r5, r0, #0
	adds	r5, #0x80
	adds	r4, r0, #0
	cmp	r4, r5
	beq	.L0800B9A0
	mov	r7, sp
.L0800B96C:
	adds	r0, r4, #0
	bl	sub_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800B99A
	adds	r0, r4, #0
	bl	sub_0800E038
	strb	r0, [r7]
	mov	r0, sp
	bl	sub_0800DF34
	movs	r1, #0
	cmp	r0, r8
	bne	.L0800B98E
	movs	r1, #1
.L0800B98E:
	cmp	r1, #0
	beq	.L0800B99A
	adds	r0, r4, #0
	bl	sub_0800E070
	adds	r6, r6, r0
.L0800B99A:
	adds	r4, #2
	cmp	r4, r5
	bne	.L0800B96C
.L0800B9A0:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800B954, .-sub_0800B954

@ ============================================================
@ sub_0800B9B0   no stan match   ours 0x0800B9B0 (rom 0x00B9B0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800B9B0
	.type sub_0800B9B0, %function
sub_0800B9B0:
	push	{r4, r5, r6, lr}
	movs	r6, #0
	adds	r5, r0, #0
	adds	r5, #0x80
	adds	r4, r0, #0
	cmp	r4, r5
	beq	.L0800B9D6
.L0800B9BE:
	adds	r0, r4, #0
	bl	sub_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800B9CE
	adds	r0, r6, #0
	b	.L0800B9DA
.L0800B9CE:
	adds	r4, #2
	adds	r6, #1
	cmp	r4, r5
	bne	.L0800B9BE
.L0800B9D6:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800B9DA:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xB084B510
	.word	0x9001243F
	.word	0x90033080
	.word	0x1E90E00B
	.word	0xFB34F002
	.word	0x28000600
	.word	0x1C20D001
	.word	0x9803E00D
	.word	0x90033802
	.word	0x9A033C01
	.word	0x21009801
	.word	0xD1004282
	.word	0x29002101
	.word	0x2001D0EB
	.word	0xB0044240
	.word	0xBC02BC10
	.word	0x00004708
	.size sub_0800B9B0, .-sub_0800B9B0

@ ============================================================
@ sub_0800BA24   no stan match   ours 0x0800BA24 (rom 0x00BA24)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800BA24
	.type sub_0800BA24, %function
sub_0800BA24:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	mov	r8, r1
	movs	r6, #0
	adds	r5, r0, #0
	adds	r5, #0x80
	adds	r4, r0, #0
	cmp	r4, r5
	beq	.L0800BA6E
	mov	r7, sp
.L0800BA3C:
	adds	r0, r4, #0
	bl	sub_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800BA66
	adds	r0, r4, #0
	bl	sub_0800E038
	strb	r0, [r7]
	mov	r0, sp
	bl	sub_0800DF34
	movs	r1, #0
	cmp	r0, r8
	bne	.L0800BA5E
	movs	r1, #1
.L0800BA5E:
	cmp	r1, #0
	beq	.L0800BA66
	adds	r0, r6, #0
	b	.L0800BA72
.L0800BA66:
	adds	r4, #2
	adds	r6, #1
	cmp	r4, r5
	bne	.L0800BA3C
.L0800BA6E:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800BA72:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x18400049
	.word	0x00004770
	.size sub_0800BA24, .-sub_0800BA24

@ ============================================================
@ sub_0800BA88   no stan match   ours 0x0800BA88 (rom 0x00BA88)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800BA88
	.type sub_0800BA88, %function
sub_0800BA88:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	adds	r6, r1, #0
	str	r2, [sp, #4]
	cmp	r6, #0x5e
	ble	.L0800BA98
	adds	r0, r2, #0
	b	.L0800BB38
.L0800BA98:
	adds	r7, r0, #0
	adds	r7, #0x80
	adds	r5, r0, #0
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L0800BB38
	cmp	r5, r7
	beq	.L0800BB38
.L0800BAA8:
	adds	r0, r5, #0
	bl	sub_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800BAE6
	movs	r0, #0x63
	str	r0, [sp, #8]
	add	r1, sp, #8
	ldr	r0, [sp, #4]
	add	r4, sp, #4
	cmp	r0, #0x63
	bls	.L0800BAC4
	adds	r4, r1, #0
.L0800BAC4:
	ldr	r4, [r4]
	add	r0, sp, #0xc
	adds	r1, r6, #0
	bl	sub_0800DF30
	add	r0, sp, #0xc
	ldrb	r1, [r0]
	mov	r0, sp
	adds	r2, r4, #0
	bl	sub_0800E008
	adds	r0, r5, #0
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	b	.L0800BB26
.L0800BAE6:
	adds	r0, r5, #0
	bl	sub_0800E038
	mov	r1, sp
	adds	r1, #0xd
	strb	r0, [r1]
	adds	r0, r1, #0
	bl	sub_0800DF34
	movs	r1, #0
	cmp	r0, r6
	bne	.L0800BB00
	movs	r1, #1
.L0800BB00:
	cmp	r1, #0
	beq	.L0800BB2C
	adds	r0, r5, #0
	bl	sub_0800E070
	movs	r1, #0x63
	subs	r1, r1, r0
	str	r1, [sp, #0x10]
	add	r2, sp, #0x10
	ldr	r0, [sp, #4]
	add	r4, sp, #4
	cmp	r0, r1
	bls	.L0800BB1C
	adds	r4, r2, #0
.L0800BB1C:
	ldr	r4, [r4]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	sub_0800E084
.L0800BB26:
	ldr	r0, [sp, #4]
	subs	r0, r0, r4
	str	r0, [sp, #4]
.L0800BB2C:
	adds	r5, #2
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L0800BB38
	cmp	r5, r7
	bne	.L0800BAA8
.L0800BB38:
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x21027802
	.word	0x40114249
	.word	0x4252221F
	.word	0x70014011
	.word	0x00004770
	.word	0x07C06800
	.word	0x47700FC0
	.size sub_0800BA88, .-sub_0800BA88

@ ============================================================
@ sub_0800BB5C   no stan match   ours 0x0800BB5C (rom 0x00BB5C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800BB5C
	.type sub_0800BB5C, %function
sub_0800BB5C:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	sub_0800BB54
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800BB7C
	ldr	r0, [pc, #0xc]
	ldr	r1, [r4]
	lsls	r1, r1, #0x1b
	lsrs	r1, r1, #0x1c
	adds	r1, r1, r0
	ldrb	r0, [r1]
	b	.L0800BB7E
	.word	0x080E8AA5
.L0800BB7C:
	movs	r0, #0xc7
.L0800BB7E:
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xB081B530
	.word	0x1C0C1C05
	.word	0xF7FF1C20
	.word	0x0600FFE1
	.word	0xD1032800
	.word	0xF0021C28
	.word	0xE011FA29
	.word	0x20027821
	.word	0x40084240
	.word	0x68217020
	.word	0x0F0906C9
	.word	0x46683140
	.word	0xF9BCF002
	.word	0x78014668
	.word	0x22011C28
	.word	0xFA22F002
	.word	0xB0011C28
	.word	0xBC02BC30
	.word	0x00004708
	.size sub_0800BB5C, .-sub_0800BB5C

@ ============================================================
@ sub_0800BBD0   no stan match   ours 0x0800BBD0 (rom 0x00BBD0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800BBD0
	.type sub_0800BBD0, %function
sub_0800BBD0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r5, r1, #0
	adds	r7, r2, #0
	adds	r0, r7, #0
	bl	sub_0800DF34
	cmp	r0, #0x4e
	bgt	.L0800BC28
	cmp	r0, #0x40
	blt	.L0800BC28
	ldrb	r0, [r5]
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r5]
	ldr	r4, [r5]
	lsls	r4, r4, #0x1b
	lsrs	r4, r4, #0x1c
	adds	r0, r7, #0
	bl	sub_0800DF34
	subs	r0, #0x40
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #1
	ldrb	r2, [r5]
	movs	r1, #0x1f
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r5]
	adds	r4, #0x40
	mov	r0, sp
	adds	r1, r4, #0
	bl	sub_0800DF30
	mov	r0, sp
	ldrb	r1, [r0]
	adds	r0, r6, #0
	movs	r2, #1
	bl	sub_0800E008
	b	.L0800BC2E
.L0800BC28:
	adds	r0, r6, #0
	bl	sub_0800DFF0
.L0800BC2E:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xB082B510
	.word	0x20001C03
	.word	0x1C189000
	.word	0x31081C19
	.word	0x428BAC01
	.word	0x2200D003
	.word	0x4288C004
	.word	0x6858D1FC
	.word	0x060921F0
	.word	0x60584008
	.word	0x32081C1A
	.word	0x90012000
	.word	0x1C111C10
	.word	0x428A3108
	.word	0x6824D003
	.word	0x4288C010
	.word	0x6850D1FC
	.word	0x060921F0
	.word	0x60504008
	.word	0xB0021C18
	.word	0xBC02BC10
	.word	0x00004708
	.size sub_0800BBD0, .-sub_0800BBD0

@ ============================================================
@ sub_0800BC90   no stan match   ours 0x0800BC90 (rom 0x00BC90)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800BC90
	.type sub_0800BC90, %function
sub_0800BC90:
	push	{lr}
	subs	r1, #0x4d
	cmp	r1, #0x3b
	bhi	.L0800BCAC
	lsrs	r2, r1, #5
	lsls	r2, r2, #2
	adds	r2, r0, r2
	movs	r0, #0x1f
	ands	r0, r1
	movs	r1, #1
	lsls	r1, r0
	ldr	r0, [r2]
	orrs	r0, r1
	str	r0, [r2]
.L0800BCAC:
	pop	{r0}
	bx	r0
	.word	0x1C04B510
	.word	0x1C0B394D
	.word	0xD809293B
	.word	0x0092094A
	.word	0x201F18A2
	.word	0x21014008
	.word	0x68104081
	.word	0x60104388
	.word	0x30081C20
	.word	0xD8092B3B
	.word	0x0092095A
	.word	0x201F1882
	.word	0x21014003
	.word	0x68104099
	.word	0x60104308
	.word	0xBC01BC10
	.word	0x00004700
	.size sub_0800BC90, .-sub_0800BC90

@ ============================================================
@ sub_0800BCF4   no stan match   ours 0x0800BCF4 (rom 0x00BCF4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800BCF4
	.type sub_0800BCF4, %function
sub_0800BCF4:
	push	{lr}
	adds	r3, r0, #0
	adds	r2, r1, #0
	subs	r2, #0x4d
	movs	r0, #0
	cmp	r2, #0x3b
	bhi	.L0800BD1A
	lsrs	r1, r2, #5
	lsls	r1, r1, #2
	adds	r1, r3, r1
	movs	r0, #0x1f
	ands	r0, r2
	movs	r2, #1
	lsls	r2, r0
	ldr	r1, [r1]
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L0800BD1A:
	pop	{r1}
	bx	r1
	.size sub_0800BCF4, .-sub_0800BCF4

@ ============================================================
@ sub_0800BD20   no stan match   ours 0x0800BD20 (rom 0x00BD20)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800BD20
	.type sub_0800BD20, %function
sub_0800BD20:
	push	{lr}
	adds	r2, r1, #0
	subs	r2, #0x4d
	adds	r3, r0, #0
	adds	r3, #8
	movs	r0, #0
	cmp	r2, #0x3b
	bhi	.L0800BD48
	lsrs	r1, r2, #5
	lsls	r1, r1, #2
	adds	r1, r3, r1
	movs	r0, #0x1f
	ands	r0, r2
	movs	r2, #1
	lsls	r2, r0
	ldr	r1, [r1]
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L0800BD48:
	pop	{r1}
	bx	r1
	.word	0x464FB5F0
	.word	0xB4C04646
	.word	0x20081C02
	.word	0x46801880
	.word	0x4F162500
	.word	0x481646BC
	.word	0x4E164681
	.word	0x4B174C16
	.word	0x1C01CA01
	.word	0x40394667
	.word	0x40380840
	.word	0x1C011808
	.word	0x4039464F
	.word	0x40380880
	.word	0x1C011808
	.word	0x09004031
	.word	0x18084030
	.word	0x40211C01
	.word	0x40200A00
	.word	0x1C011808
	.word	0x0C004019
	.word	0x18094018
	.word	0x4542186D
	.word	0x1C28D1E0
	.word	0x4698BC18
	.word	0xBCF046A1
	.word	0x4708BC02
	.word	0x55555555
	.word	0x33333333
	.word	0x0F0F0F0F
	.word	0x00FF00FF
	.word	0x0000FFFF
	.size sub_0800BD20, .-sub_0800BD20

@ ============================================================
@ sub_0800BDCC   no stan match   ours 0x0800BDCC (rom 0x00BDCC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800BDCC
	.type sub_0800BDCC, %function
sub_0800BDCC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r2, r0, #0
	adds	r2, #8
	movs	r0, #8
	adds	r0, r0, r2
	mov	r8, r0
	movs	r5, #0
	ldr	r7, [pc, #0x58]
	mov	ip, r7
	ldr	r0, [pc, #0x58]
	mov	sb, r0
	ldr	r6, [pc, #0x58]
	ldr	r4, [pc, #0x5c]
	ldr	r3, [pc, #0x5c]
.L0800BDEE:
	ldm	r2!, {r0}
	adds	r1, r0, #0
	mov	r7, ip
	ands	r1, r7
	lsrs	r0, r0, #1
	ands	r0, r7
	adds	r0, r1, r0
	adds	r1, r0, #0
	mov	r7, sb
	ands	r1, r7
	lsrs	r0, r0, #2
	ands	r0, r7
	adds	r0, r1, r0
	adds	r1, r0, #0
	ands	r1, r6
	lsrs	r0, r0, #4
	ands	r0, r6
	adds	r0, r1, r0
	adds	r1, r0, #0
	ands	r1, r4
	lsrs	r0, r0, #8
	ands	r0, r4
	adds	r0, r1, r0
	adds	r1, r0, #0
	ands	r1, r3
	lsrs	r0, r0, #0x10
	ands	r0, r3
	adds	r1, r1, r0
	adds	r5, r5, r1
	cmp	r2, r8
	bne	.L0800BDEE
	adds	r0, r5, #0
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x55555555
	.word	0x33333333
	.word	0x0F0F0F0F
	.word	0x00FF00FF
	.word	0x0000FFFF
	.size sub_0800BDCC, .-sub_0800BDCC

@ ============================================================
@ sub_0800BE50   no stan match   ours 0x0800BE50 (rom 0x00BE50)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800BE50
	.type sub_0800BE50, %function
sub_0800BE50:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	movs	r0, #0
	strb	r0, [r6]
	ldrb	r1, [r6, #1]
	subs	r0, #2
	ands	r0, r1
	movs	r1, #3
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #2
	ands	r0, r1
	movs	r2, #9
	rsbs	r2, r2, #0
	ands	r0, r2
	movs	r4, #0x11
	rsbs	r4, r4, #0
	ands	r0, r4
	movs	r3, #0x21
	rsbs	r3, r3, #0
	ands	r0, r3
	movs	r5, #0x41
	rsbs	r5, r5, #0
	ands	r0, r5
	strb	r0, [r6, #1]
	ldr	r0, [r6]
	ldr	r1, [pc, #0x68]
	ands	r0, r1
	movs	r1, #0xbe
	lsls	r1, r1, #0xe
	orrs	r0, r1
	str	r0, [r6]
	ldrb	r0, [r6, #3]
	ands	r2, r0
	ands	r2, r4
	ands	r2, r3
	movs	r0, #0xc0
	orrs	r2, r0
	strb	r2, [r6, #3]
	ldrb	r1, [r6, #4]
	movs	r0, #0x40
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x17
	orrs	r0, r1
	ands	r0, r5
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r6, #4]
	movs	r0, #0
	strb	r0, [r6, #5]
	adds	r0, r6, #0
	adds	r0, #8
	bl	sub_0800B640
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r6, r1
	bl	sub_0800B8C4
	movs	r1, #0xc4
	lsls	r1, r1, #1
	adds	r0, r6, r1
	bl	sub_0800BB40
	movs	r1, #0xc6
	lsls	r1, r1, #1
	adds	r0, r6, r1
	bl	sub_0800B2CC
	movs	r1, #0x83
	lsls	r1, r1, #2
	adds	r0, r6, r1
	bl	sub_0800BC38
	adds	r0, r6, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFF807FFF
	.word	0x07807800
	.word	0x47700F80
	.size sub_0800BE50, .-sub_0800BE50

@ ============================================================
@ sub_0800BEFC   no stan match   ours 0x0800BEFC (rom 0x00BEFC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800BEFC
	.type sub_0800BEFC, %function
sub_0800BEFC:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #1]
	lsls	r0, r0, #0x1e
	movs	r2, #0
	cmp	r0, #0
	bge	.L0800BF0E
	adds	r2, r1, #0
	adds	r2, #8
.L0800BF0E:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.word	0x1C01B500
	.word	0x07407848
	.word	0xDA032800
	.word	0x00522284
	.word	0xE0001888
	.word	0xBC022000
	.word	0x00004708
	.size sub_0800BEFC, .-sub_0800BEFC

@ ============================================================
@ sub_0800BF30   no stan match   ours 0x0800BF30 (rom 0x00BF30)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800BF30
	.type sub_0800BF30, %function
sub_0800BF30:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #1]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0800BF44
	movs	r2, #0xc4
	lsls	r2, r2, #1
	adds	r0, r1, r2
	b	.L0800BF46
.L0800BF44:
	movs	r0, #0
.L0800BF46:
	pop	{r1}
	bx	r1
	.word	0x07007800
	.word	0x47700F80
	.word	0x06807800
	.word	0x47700F80
	.word	0x09807800
	.word	0x00004770
	.word	0x07C07840
	.word	0x47700FC0
	.word	0x06C07840
	.word	0x47700FC0
	.word	0x06807840
	.word	0x47700FC0
	.word	0x06407840
	.word	0x47700FC0
	.word	0x02406800
	.word	0x47700E00
	.word	0x070078C0
	.word	0x47700FC0
	.word	0x06C078C0
	.word	0x47700FC0
	.word	0x068078C0
	.word	0x47700FC0
	.word	0x06407900
	.word	0x47700FC0
	.word	0x09C07900
	.word	0x00004770
	.word	0x07C07940
	.word	0x47700FC0
	.word	0x07807940
	.word	0x47700FC0
	.word	0x07407940
	.word	0x47700FC0
	.word	0x07007940
	.word	0x47700FC0
	.word	0x06C07940
	.word	0x47700FC0
	.word	0x06807940
	.word	0x47700FC0
	.word	0x06407940
	.word	0x47700FC0
	.word	0x09C07940
	.word	0x00004770
	.word	0x099278C2
	.word	0x213F7900
	.word	0x00804008
	.word	0x47704310
	.size sub_0800BF30, .-sub_0800BF30

@ ============================================================
@ sub_0800C004   no stan match   ours 0x0800C004 (rom 0x00C004)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C004
	.type sub_0800C004, %function
sub_0800C004:
	push	{lr}
	adds	r3, r0, #0
	ldrb	r2, [r3]
	lsls	r0, r2, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bhi	.L0800C022
	adds	r1, r0, #1
	movs	r0, #3
	ands	r1, r0
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
.L0800C022:
	pop	{r0}
	bx	r0
	.size sub_0800C004, .-sub_0800C004

@ ============================================================
@ sub_0800C028   no stan match   ours 0x0800C028 (rom 0x00C028)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C028
	.type sub_0800C028, %function
sub_0800C028:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #1]
	lsls	r0, r0, #0x1e
	movs	r2, #0
	cmp	r0, #0
	bge	.L0800C03A
	adds	r2, r1, #0
	adds	r2, #8
.L0800C03A:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.word	0x1C01B500
	.word	0x07407848
	.word	0xDA032800
	.word	0x00522284
	.word	0xE0001888
	.word	0xBC022000
	.word	0x00004708
	.size sub_0800C028, .-sub_0800C028

@ ============================================================
@ sub_0800C05C   no stan match   ours 0x0800C05C (rom 0x00C05C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C05C
	.type sub_0800C05C, %function
sub_0800C05C:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #1]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0800C070
	movs	r2, #0xc4
	lsls	r2, r2, #1
	adds	r0, r1, r2
	b	.L0800C072
.L0800C070:
	movs	r0, #0
.L0800C072:
	pop	{r1}
	bx	r1
	.size sub_0800C05C, .-sub_0800C05C

@ ============================================================
@ sub_0800C078   no stan match   ours 0x0800C078 (rom 0x00C078)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C078
	.type sub_0800C078, %function
sub_0800C078:
	push	{lr}
	adds	r3, r0, #0
	ldrb	r2, [r3]
	lsls	r0, r2, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bls	.L0800C096
	movs	r0, #3
	ands	r1, r0
	lsls	r1, r1, #2
	movs	r0, #0xd
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
.L0800C096:
	pop	{r0}
	bx	r0
	.size sub_0800C078, .-sub_0800C078

@ ============================================================
@ sub_0800C09C   no stan match   ours 0x0800C09C (rom 0x00C09C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C09C
	.type sub_0800C09C, %function
sub_0800C09C:
	push	{lr}
	adds	r3, r0, #0
	ldrb	r2, [r3]
	lsls	r0, r2, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bls	.L0800C0BA
	movs	r0, #3
	ands	r1, r0
	lsls	r1, r1, #4
	movs	r0, #0x31
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
.L0800C0BA:
	pop	{r0}
	bx	r0
	.size sub_0800C09C, .-sub_0800C09C

@ ============================================================
@ sub_0800C0C0   no stan match   ours 0x0800C0C0 (rom 0x00C0C0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C0C0
	.type sub_0800C0C0, %function
sub_0800C0C0:
	push	{lr}
	adds	r3, r0, #0
	ldrb	r2, [r3]
	lsls	r0, r2, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bls	.L0800C0D8
	lsls	r1, r1, #6
	movs	r0, #0x3f
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
.L0800C0D8:
	pop	{r0}
	bx	r0
	.word	0x1C02B500
	.word	0x20037811
	.word	0x28024008
	.word	0x7850D103
	.word	0x43082101
	.word	0xBC017050
	.word	0x00004700
	.size sub_0800C0C0, .-sub_0800C0C0

@ ============================================================
@ sub_0800C0F8   no stan match   ours 0x0800C0F8 (rom 0x00C0F8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C0F8
	.type sub_0800C0F8, %function
sub_0800C0F8:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2]
	movs	r0, #3
	ands	r0, r1
	cmp	r0, #0
	beq	.L0800C10E
	ldrb	r0, [r2, #1]
	movs	r1, #2
	orrs	r0, r1
	strb	r0, [r2, #1]
.L0800C10E:
	pop	{r0}
	bx	r0
	.size sub_0800C0F8, .-sub_0800C0F8

@ ============================================================
@ sub_0800C114   no stan match   ours 0x0800C114 (rom 0x00C114)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C114
	.type sub_0800C114, %function
sub_0800C114:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2]
	movs	r0, #3
	ands	r0, r1
	cmp	r0, #0
	beq	.L0800C12A
	ldrb	r0, [r2, #1]
	movs	r1, #4
	orrs	r0, r1
	strb	r0, [r2, #1]
.L0800C12A:
	pop	{r0}
	bx	r0
	.word	0x22087841
	.word	0x70414311
	.word	0x00004770
	.size sub_0800C114, .-sub_0800C114

@ ============================================================
@ sub_0800C13C   no stan match   ours 0x0800C13C (rom 0x00C13C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C13C
	.type sub_0800C13C, %function
sub_0800C13C:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r0, [r2]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bls	.L0800C152
	ldrb	r0, [r2, #1]
	movs	r1, #0x10
	orrs	r0, r1
	strb	r0, [r2, #1]
.L0800C152:
	pop	{r0}
	bx	r0
	.size sub_0800C13C, .-sub_0800C13C

@ ============================================================
@ sub_0800C158   no stan match   ours 0x0800C158 (rom 0x00C158)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C158
	.type sub_0800C158, %function
sub_0800C158:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2]
	movs	r0, #3
	ands	r0, r1
	cmp	r0, #0
	beq	.L0800C16E
	ldrb	r0, [r2, #1]
	movs	r1, #0x20
	orrs	r0, r1
	strb	r0, [r2, #1]
.L0800C16E:
	pop	{r0}
	bx	r0
	.word	0x22407841
	.word	0x70414311
	.word	0x00004770
	.size sub_0800C158, .-sub_0800C158

@ ============================================================
@ sub_0800C180   no stan match   ours 0x0800C180 (rom 0x00C180)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C180
	.type sub_0800C180, %function
sub_0800C180:
	push	{lr}
	adds	r3, r0, #0
	movs	r2, #0xff
	ands	r2, r1
	lsls	r2, r2, #0xf
	ldr	r0, [r3]
	ldr	r1, [pc, #0x18]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r3]
	lsls	r0, r0, #9
	lsrs	r0, r0, #0x18
	cmp	r0, #4
	bhi	.L0800C1C4
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0xFF807FFF
	.word	0x0800C1B0
	.word	0x0800C1D4
	.word	0x0800C1F4
	.word	0x0800C1E4
	.word	0x0800C1F4
	.word	0x0800C1F4
.L0800C1C4:
	ldrh	r1, [r3, #2]
	ldr	r0, [pc, #8]
	ands	r0, r1
	strh	r0, [r3, #2]
	b	.L0800C204
	.word	0xF87F0000
	.word	0x8858FFFF
	.word	0x40014902
	.word	0x009222E0
	.word	0xF87FE00E
	.word	0x8858FFFF
	.word	0x40014902
	.word	0x00D222A0
	.word	0xF87FE006
	.word	0x8858FFFF
	.word	0x40014904
	.word	0x009222A0
	.word	0x43011C10
	.byte	0x59
	.byte	0x80
.L0800C204:
	pop	{r0}
	bx	r0
	.word	0xFFFFF87F
	.word	0x220878C1
	.word	0x70C14311
	.word	0x00004770
	.word	0x221078C1
	.word	0x70C14311
	.word	0x00004770
	.word	0x222078C1
	.word	0x70C14311
	.word	0x00004770
	.word	0x212178C2
	.word	0x40114249
	.word	0x477070C1
	.size sub_0800C180, .-sub_0800C180

@ ============================================================
@ sub_0800C23C   no stan match   ours 0x0800C23C (rom 0x00C23C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C23C
	.type sub_0800C23C, %function
sub_0800C23C:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bls	.L0800C258
	ldrb	r2, [r1, #4]
	lsls	r0, r2, #0x19
	cmp	r0, #0
	blt	.L0800C258
	movs	r0, #0x40
	orrs	r0, r2
	strb	r0, [r1, #4]
.L0800C258:
	pop	{r0}
	bx	r0
	.word	0x1C04B510
	.word	0x20037821
	.word	0x28004008
	.word	0x1C20D008
	.word	0xFEDCF7FF
	.word	0xD0032800
	.word	0x21807920
	.word	0x71204308
	.word	0xBC01BC10
	.word	0x00004700
	.size sub_0800C23C, .-sub_0800C23C

@ ============================================================
@ sub_0800C284   no stan match   ours 0x0800C284 (rom 0x00C284)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C284
	.type sub_0800C284, %function
sub_0800C284:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r0, [r2, #4]
	lsrs	r0, r0, #7
	cmp	r0, #0
	beq	.L0800C298
	ldrb	r0, [r2, #5]
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r2, #5]
.L0800C298:
	pop	{r0}
	bx	r0
	.word	0x1C02B500
	.word	0x09C07910
	.word	0xD0032800
	.word	0x21027950
	.word	0x71504308
	.word	0x4700BC01
	.word	0x1C02B500
	.word	0x09C07910
	.word	0xD0032800
	.word	0x21047950
	.word	0x71504308
	.word	0x4700BC01
	.word	0x1C02B500
	.word	0x09C07910
	.word	0xD0032800
	.word	0x21087950
	.word	0x71504308
	.word	0x4700BC01
	.word	0x1C02B500
	.word	0x09C07910
	.word	0xD0032800
	.word	0x21107950
	.word	0x71504308
	.word	0x4700BC01
	.word	0x1C02B500
	.word	0x09C07910
	.word	0xD0032800
	.word	0x21207950
	.word	0x71504308
	.word	0x4700BC01
	.word	0x1C02B500
	.word	0x09C07910
	.word	0xD0032800
	.word	0x21407950
	.word	0x71504308
	.word	0x4700BC01
	.word	0x1C02B500
	.word	0x09C07910
	.word	0xD0032800
	.word	0x21807950
	.word	0x71504308
	.word	0x4700BC01
	.word	0x2303B530
	.word	0x019B400B
	.word	0x253F78C4
	.word	0x40221C2A
	.word	0x70C2431A
	.word	0x40290889
	.word	0x22407903
	.word	0x401A4252
	.word	0x7102430A
	.word	0xBC01BC30
	.word	0x00004700
	.size sub_0800C284, .-sub_0800C284

@ ============================================================
@ sub_0800C370   no stan match   ours 0x0800C370 (rom 0x00C370)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C370
	.type sub_0800C370, %function
sub_0800C370:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r3, r1, #0
	ldrb	r0, [r4, #4]
	movs	r1, #0x41
	rsbs	r1, r1, #0
	ands	r1, r0
	strb	r1, [r4, #4]
	ldrb	r0, [r4, #1]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	bge	.L0800C426
	ldr	r0, [r4]
	lsls	r0, r0, #9
	lsrs	r0, r0, #0x18
	cmp	r0, #0x5f
	beq	.L0800C426
	ldrh	r2, [r4, #2]
	movs	r0, #0xf0
	lsls	r0, r0, #3
	ands	r0, r2
	cmp	r0, #0
	beq	.L0800C3B2
	lsls	r0, r2, #0x15
	lsrs	r0, r0, #0x1c
	subs	r0, #1
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #7
	ldr	r1, [pc, #0x1c]
	ands	r1, r2
	orrs	r1, r0
	strh	r1, [r4, #2]
.L0800C3B2:
	ldr	r1, [r4]
	lsls	r0, r1, #9
	lsrs	r0, r0, #0x18
	adds	r2, r1, #0
	cmp	r0, #4
	bhi	.L0800C400
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0xFFFFF87F
	.word	0x0800C3D0
	.word	0x0800C3E4
	.word	0x0800C3EA
	.word	0x0800C3F0
	.word	0x0800C3F0
	.word	0x0800C3E4
	.word	0xD00B2B00
	.word	0x2B01E004
	.word	0xE001D008
	.word	0xD0052B02
	.word	0x4010480D
	.word	0x038921BE
	.word	0x60204308
.L0800C400:
	ldrh	r1, [r4, #2]
	movs	r0, #0xf0
	lsls	r0, r0, #3
	ands	r0, r1
	cmp	r0, #0
	bne	.L0800C426
	bl	sub_080D099C
	movs	r1, #0xff
	ands	r1, r0
	cmp	r1, #0x64
	bgt	.L0800C426
	ldr	r0, [r4]
	ldr	r1, [pc, #0x10]
	ands	r0, r1
	movs	r1, #0xbe
	lsls	r1, r1, #0xe
	orrs	r0, r1
	str	r0, [r4]
.L0800C426:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFF807FFF
	.word	0x4647B5F0
	.word	0x4684B480
	.word	0x23027801
	.word	0x1C18425B
	.word	0x46614008
	.word	0x88097008
	.word	0x40084837
	.word	0x80084661
	.word	0x20097849
	.word	0x40084240
	.word	0x70484661
	.word	0x49336808
	.word	0x46614008
	.word	0x78896008
	.word	0x42402011
	.word	0x46614008
	.word	0x22007088
	.word	0x790970CA
	.word	0x42402004
	.word	0x46614008
	.word	0x720A7108
	.word	0x32184662
	.word	0x1C1D2407
	.word	0x78113301
	.word	0x40081C28
	.word	0x32307010
	.word	0x429C3C01
	.word	0x22CCD1F7
	.word	0x44620052
	.word	0x208D2307
	.word	0x46800080
	.word	0x25034C20
	.word	0x427F2708
	.word	0x42762601
	.word	0x1C208811
	.word	0x46414008
	.word	0x80104308
	.word	0x1C287851
	.word	0x70504008
	.word	0x1C208851
	.word	0x80504008
	.word	0x1C2878D1
	.word	0x70D04008
	.word	0x1C208891
	.word	0x80904008
	.word	0x1C387991
	.word	0x71904008
	.word	0x3B013208
	.word	0xD1E142B3
	.word	0x005222EC
	.word	0x23014462
	.word	0x42762604
	.word	0x426D2505
	.word	0x42642401
	.word	0x1C307811
	.word	0x40284008
	.word	0x32047010
	.word	0x42A33B01
	.word	0x4660D1F6
	.word	0x4698BC08
	.word	0xBC02BCF0
	.word	0x00004708
	.word	0xFFFFF801
	.word	0xFFF00FFF
	.word	0xFFFFFC00
	.word	0x22D82178
	.word	0x80428001
	.word	0x00004770
	.word	0x07C07800
	.word	0x47700FC0
	.word	0x05408800
	.word	0x47700D80
	.size sub_0800C370, .-sub_0800C370

@ ============================================================
@ sub_0800C550   no stan match   ours 0x0800C550 (rom 0x00C550)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C550
	.type sub_0800C550, %function
sub_0800C550:
	push	{lr}
	sub	sp, #8
	movs	r1, #8
	str	r1, [sp]
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1f
	lsrs	r0, r0, #0x1f
	lsls	r0, r0, #2
	adds	r0, #4
	str	r0, [sp, #4]
	add	r2, sp, #4
	mov	r3, sp
	cmp	r1, r0
	bls	.L0800C56E
	adds	r3, r2, #0
.L0800C56E:
	ldr	r0, [r3]
	add	sp, #8
	pop	{r1}
	bx	r1
	.size sub_0800C550, .-sub_0800C550

@ ============================================================
@ sub_0800C578   no stan match   ours 0x0800C578 (rom 0x00C578)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C578
	.type sub_0800C578, %function
sub_0800C578:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	sub_0800C550
	cmp	r5, r0
	blo	.L0800C58A
	movs	r0, #0
	b	.L0800C59C
.L0800C58A:
	ldr	r1, [r4]
	lsls	r1, r1, #0xc
	lsrs	r1, r1, #0x18
	movs	r0, #1
	lsls	r0, r5
	ands	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L0800C59C:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x07007840
	.word	0x47700FC0
	.size sub_0800C578, .-sub_0800C578

@ ============================================================
@ sub_0800C5AC   no stan match   ours 0x0800C5AC (rom 0x00C5AC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C5AC
	.type sub_0800C5AC, %function
sub_0800C5AC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800C550
	cmp	r4, r0
	blo	.L0800C5BE
	movs	r0, #0
	b	.L0800C5CC
.L0800C5BE:
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #4
	adds	r0, #0x18
	adds	r0, r5, r0
	bl	sub_0800CC98
.L0800C5CC:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800C5AC, .-sub_0800C5AC

@ ============================================================
@ sub_0800C5D4   no stan match   ours 0x0800C5D4 (rom 0x00C5D4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C5D4
	.type sub_0800C5D4, %function
sub_0800C5D4:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800C550
	adds	r6, r0, #0
	cmp	r4, r6
	bhs	.L0800C606
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #4
	adds	r0, #0x18
	adds	r5, r0, r5
.L0800C5EE:
	adds	r0, r5, #0
	bl	sub_0800CC8C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800C5FE
	adds	r0, r4, #0
	b	.L0800C60A
.L0800C5FE:
	adds	r5, #0x30
	adds	r4, #1
	cmp	r4, r6
	blo	.L0800C5EE
.L0800C606:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800C60A:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x1C04B5F0
	.word	0xFF9CF7FF
	.word	0x27001C05
	.word	0x42AF2600
	.word	0x3418D20A
	.word	0xF0001C20
	.word	0x2800FB37
	.word	0x3701D000
	.word	0x36013430
	.word	0xD3F542AE
	.word	0xBCF01C38
	.word	0x4708BC02
	.word	0x7801B500
	.word	0x40082001
	.word	0x28002102
	.word	0x2101D100
	.word	0xBC021C08
	.word	0x00004708
	.size sub_0800C5D4, .-sub_0800C5D4

@ ============================================================
@ sub_0800C658   no stan match   ours 0x0800C658 (rom 0x00C658)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C658
	.type sub_0800C658, %function
sub_0800C658:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800C640
	cmp	r4, r0
	blo	.L0800C66A
	movs	r0, #0
	b	.L0800C678
.L0800C66A:
	lsls	r0, r4, #2
	movs	r1, #0xec
	lsls	r1, r1, #1
	adds	r0, r0, r1
	adds	r0, r5, r0
	bl	sub_0800CD18
.L0800C678:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800C658, .-sub_0800C658

@ ============================================================
@ sub_0800C680   no stan match   ours 0x0800C680 (rom 0x00C680)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C680
	.type sub_0800C680, %function
sub_0800C680:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800C550
	cmp	r4, r0
	bhs	.L0800C6B0
	lsls	r2, r4, #3
	adds	r0, r5, r2
	movs	r1, #0xcc
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldrh	r0, [r0]
	lsls	r0, r0, #0x16
	ldr	r1, [pc, #0xc]
	cmp	r0, r1
	bhi	.L0800C6B0
	movs	r1, #0xcc
	lsls	r1, r1, #1
	adds	r0, r2, r1
	adds	r0, r5, r0
	b	.L0800C6B2
	.word	0x8CC00000
.L0800C6B0:
	movs	r0, #0
.L0800C6B2:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x7881B500
	.word	0x280006C8
	.word	0x2001DB02
	.word	0xE0004240
	.word	0xBC020948
	.word	0x00004708
	.size sub_0800C680, .-sub_0800C680

@ ============================================================
@ sub_0800C6D0   no stan match   ours 0x0800C6D0 (rom 0x00C6D0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C6D0
	.type sub_0800C6D0, %function
sub_0800C6D0:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r0, r1, #0
	adds	r4, r2, #0
	bl	sub_0800C550
	adds	r1, r0, #0
	cmp	r4, r1
	blo	.L0800C6EA
	adds	r0, r4, #0
	bl	__umodsi3
	adds	r4, r0, #0
.L0800C6EA:
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #3
	adds	r0, #0x88
	movs	r1, #0x60
	strh	r0, [r5]
	strh	r1, [r5, #2]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x1C05B530
	.word	0xF7FF1C0C
	.word	0x4284FF9B
	.word	0x2000D301
	.word	0x00A0E006
	.word	0x004921EC
	.word	0x18281840
	.word	0xFB0CF000
	.word	0xBC02BC30
	.word	0x00004708
	.word	0x21980152
	.word	0x22281A89
	.word	0x80418002
	.word	0x00004770
	.word	0x790078C2
	.word	0x40082103
	.word	0x43100200
	.word	0x00004770
	.word	0x47703008
	.size sub_0800C6D0, .-sub_0800C6D0

@ ============================================================
@ sub_0800C74C   no stan match   ours 0x0800C74C (rom 0x00C74C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C74C
	.type sub_0800C74C, %function
sub_0800C74C:
	push	{lr}
	adds	r3, r0, #0
	ldrb	r2, [r3]
	movs	r0, #1
	ands	r0, r2
	cmp	r0, #0
	bne	.L0800C76E
	lsls	r0, r2, #0x1f
	lsrs	r0, r0, #0x1f
	adds	r0, #1
	movs	r1, #1
	ands	r0, r1
	movs	r1, #2
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r3]
.L0800C76E:
	pop	{r0}
	bx	r0
	.size sub_0800C74C, .-sub_0800C74C

@ ============================================================
@ sub_0800C774   no stan match   ours 0x0800C774 (rom 0x00C774)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C774
	.type sub_0800C774, %function
sub_0800C774:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	ldr	r2, [pc, #0x30]
	str	r2, [sp]
	ldrh	r4, [r5]
	lsls	r0, r4, #0x15
	lsrs	r0, r0, #0x16
	adds	r0, r0, r1
	str	r0, [sp, #4]
	add	r1, sp, #4
	mov	r3, sp
	cmp	r2, r0
	bls	.L0800C792
	adds	r3, r1, #0
.L0800C792:
	ldr	r0, [r3]
	ldr	r2, [pc, #0x18]
	adds	r1, r2, #0
	ands	r0, r1
	lsls	r0, r0, #1
	ldr	r1, [pc, #0x14]
	ands	r1, r4
	orrs	r1, r0
	strh	r1, [r5]
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000003E7
	.word	0x000003FF
	.word	0xFFFFF801
	.word	0x1C03B510
	.word	0x0550881A
	.word	0x42880D80
	.word	0x4802D806
	.word	0x80184010
	.word	0x0000E00B
	.word	0xFFFFF801
	.word	0x4C051A40
	.word	0x40081C21
	.word	0x49040040
	.word	0x43014011
	.word	0xBC108019
	.word	0x4700BC01
	.word	0x000003FF
	.word	0xFFFFF801
	.word	0x1C04B530
	.word	0xF7FF1C0D
	.word	0x4285FEA9
	.word	0x6823D210
	.word	0x0E010318
	.word	0x40AA2201
	.word	0x40101C08
	.word	0xD1072800
	.word	0x20FF4311
	.word	0x03094001
	.word	0x40184803
	.word	0x60204308
	.word	0xBC01BC30
	.word	0x00004700
	.word	0xFFF00FFF
	.word	0x1C04B530
	.word	0xF7FF1C0D
	.word	0x4285FE8B
	.word	0x6823D20E
	.word	0x0E010318
	.word	0x40AA2201
	.word	0x40101C08
	.word	0xD0052800
	.word	0x03094391
	.word	0x40184803
	.word	0x60204308
	.word	0xBC01BC30
	.word	0x00004700
	.word	0xFFF00FFF
	.word	0x22087841
	.word	0x70414311
	.word	0x00004770
	.size sub_0800C774, .-sub_0800C774

@ ============================================================
@ sub_0800C874   no stan match   ours 0x0800C874 (rom 0x00C874)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C874
	.type sub_0800C874, %function
sub_0800C874:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800C550
	cmp	r4, r0
	blo	.L0800C886
	movs	r0, #0
	b	.L0800C894
.L0800C886:
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #4
	adds	r0, #0x18
	adds	r0, r5, r0
	bl	sub_0800CCB0
.L0800C894:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800C874, .-sub_0800C874

@ ============================================================
@ sub_0800C89C   no stan match   ours 0x0800C89C (rom 0x00C89C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C89C
	.type sub_0800C89C, %function
sub_0800C89C:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r1, #0
	b	.L0800C8C4
.L0800C8A6:
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #4
	adds	r0, #0x18
	adds	r0, r5, r0
	adds	r1, r6, #0
	bl	sub_0800CCC8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800C8C0
	adds	r0, r4, #0
	b	.L0800C8D2
.L0800C8C0:
	adds	r1, r4, #1
	adds	r0, r5, #0
.L0800C8C4:
	bl	sub_0800C5D4
	adds	r4, r0, #0
	cmp	r4, #0
	bge	.L0800C8A6
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800C8D2:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x1C05B530
	.word	0xF7FF1C0C
	.word	0x4284FE37
	.word	0x0060D206
	.word	0x01001900
	.word	0x18283018
	.word	0xFA06F000
	.word	0xBC01BC30
	.word	0x00004700
	.size sub_0800C89C, .-sub_0800C89C

@ ============================================================
@ sub_0800C8FC   no stan match   ours 0x0800C8FC (rom 0x00C8FC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C8FC
	.type sub_0800C8FC, %function
sub_0800C8FC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r0, #0
	mov	r8, r1
	bl	sub_0800C874
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L0800C968
	bl	sub_0809AC58
	adds	r2, r0, #0
	ldrb	r1, [r5, #3]
	ldrb	r0, [r5, #4]
	movs	r3, #3
	ands	r0, r3
	lsls	r0, r0, #8
	orrs	r0, r1
	cmp	r0, r2
	bhs	.L0800C960
	strb	r2, [r5, #3]
	lsrs	r0, r2, #8
	ands	r0, r3
	ldrb	r2, [r5, #4]
	movs	r1, #4
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r5, #4]
	adds	r0, r4, #0
	bl	sub_0809AC2C
	adds	r6, r0, #0
	adds	r7, r5, #0
	adds	r7, #8
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L0800C950
	movs	r4, #0xc
.L0800C950:
	adds	r0, r7, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L0800C960:
	adds	r0, r5, #0
	mov	r1, r8
	bl	sub_0800C8D8
.L0800C968:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size sub_0800C8FC, .-sub_0800C8FC

@ ============================================================
@ sub_0800C974   no stan match   ours 0x0800C974 (rom 0x00C974)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C974
	.type sub_0800C974, %function
sub_0800C974:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800C640
	cmp	r4, r0
	bhs	.L0800C990
	lsls	r0, r4, #2
	movs	r1, #0xec
	lsls	r1, r1, #1
	adds	r0, r0, r1
	adds	r0, r5, r0
	bl	sub_0800CD58
.L0800C990:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size sub_0800C974, .-sub_0800C974

@ ============================================================
@ sub_0800C998   no stan match   ours 0x0800C998 (rom 0x00C998)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800C998
	.type sub_0800C998, %function
sub_0800C998:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800C550
	cmp	r4, r0
	bhs	.L0800C9C0
	lsls	r2, r4, #3
	adds	r2, r5, r2
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r2, r2, r0
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x14]
	ands	r0, r1
	movs	r3, #0x8d
	lsls	r3, r3, #2
	adds	r1, r3, #0
	orrs	r0, r1
	strh	r0, [r2]
.L0800C9C0:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFFFFC00
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB086B4E0
	.word	0x683B1C07
	.word	0x0E010318
	.word	0x40114A29
	.word	0x40100E40
	.word	0x4A281808
	.word	0x40111C01
	.word	0x40100880
	.word	0x4A261808
	.word	0x40111C01
	.word	0x40100900
	.word	0x4A241808
	.word	0x40111C01
	.word	0x40100A00
	.word	0x4A221808
	.word	0x40111C01
	.word	0x40100C00
	.word	0x468A1809
	.word	0x4003481F
	.word	0x1C38603B
	.word	0xFD94F7FF
	.word	0x26009004
	.word	0xD2764286
	.word	0x466846E9
	.word	0x90053008
	.word	0x004921CC
	.word	0x468819C9
	.word	0x35181C3D
	.word	0xF0001C28
	.word	0x0600F921
	.word	0xD15F2800
	.word	0xF0001C28
	.word	0x1C04F92D
	.word	0xD0592C00
	.word	0x06C878B9
	.word	0xDA022800
	.word	0x42860948
	.word	0x1C20D00A
	.word	0xFA62F08E
	.word	0x28000600
	.word	0x1C20D127
	.word	0xFE34F08E
	.word	0xD10F2800
	.word	0xF08E1C20
	.word	0xE01EFE51
	.word	0x55555555
	.word	0x33333333
	.word	0x0F0F0F0F
	.word	0x00FF00FF
	.word	0x0000FFFF
	.word	0xFFF00FFF
	.word	0x2A004652
	.word	0x4668D00F
	.word	0xF08E1C21
	.word	0x464BF84F
	.word	0x05808818
	.word	0x28110D80
	.word	0x2001D105
	.word	0x44824240
	.word	0xF08E1C20
	.word	0x1C20FE31
	.word	0xFE52F08E
	.word	0xF08E1C20
	.word	0x0600FE13
	.word	0xD01B2800
	.word	0x1C219805
	.word	0xF836F08E
	.word	0xF08E1C20
	.word	0x1C04FE27
	.word	0x99054668
	.word	0xF0C62206
	.word	0x2007FB2D
	.word	0x46494004
	.word	0x22087988
	.word	0x1C114252
	.word	0x43204008
	.word	0x7198464B
	.word	0x46684641
	.word	0xC10CC80C
	.word	0x44802008
	.word	0x36013530
	.word	0x428E9904
	.word	0x1C38D392
	.word	0xFD8EF7FF
	.word	0x25001C06
	.word	0xD20F42B5
	.word	0x005222EC
	.word	0x1C2018BC
	.word	0xF8F0F000
	.word	0x28000600
	.word	0x1C20D002
	.word	0xF912F000
	.word	0x35013404
	.word	0xD3F242B5
	.word	0xBC38B006
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.word	0x1C05B530
	.word	0xF7FF1C0C
	.word	0x1C01FCF5
	.word	0xD303428C
	.word	0xF0C31C20
	.word	0x1C04FDCA
	.word	0x19000060
	.word	0x30180100
	.word	0xF0001828
	.word	0x0600F885
	.word	0xD1072800
	.word	0x211078A8
	.word	0x01624308
	.word	0x4008211F
	.word	0x70A84310
	.word	0xBC01BC30
	.word	0x00004700
	.word	0x21117882
	.word	0x40114249
	.word	0x47707081
	.size sub_0800C998, .-sub_0800C998

@ ============================================================
@ sub_0800CBAC   no stan match   ours 0x0800CBAC (rom 0x00CBAC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CBAC
	.type sub_0800CBAC, %function
sub_0800CBAC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x44
	adds	r7, r0, #0
	adds	r4, r1, #0
	bl	sub_0800C700
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800CBCA
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L0800CC78
.L0800CBCA:
	lsls	r0, r4, #2
	movs	r1, #0xec
	lsls	r1, r1, #1
	adds	r0, r0, r1
	adds	r0, r7, r0
	bl	sub_0800CD90
	add	r0, sp, #0x3c
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	sub_0800C728
	ldr	r0, [sp, #0x3c]
	str	r0, [sp, #0x40]
	add	r0, sp, #0x40
	movs	r1, #0
	ldrsh	r5, [r0, r1]
	movs	r1, #2
	ldrsh	r6, [r0, r1]
	add	r1, sp, #8
	movs	r3, #0x11
	ldrh	r2, [r1]
	ldr	r4, [pc, #0x90]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r3
	strh	r0, [r1]
	lsls	r5, r5, #0x10
	lsrs	r2, r5, #0x10
	movs	r0, #0x3f
	mov	sb, r0
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r3, [r1, #1]
	movs	r0, #3
	mov	r8, r0
	ands	r0, r3
	orrs	r0, r2
	strb	r0, [r1, #1]
	lsrs	r5, r5, #0x16
	ldrh	r2, [r1, #2]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r5
	strh	r0, [r1, #2]
	lsls	r6, r6, #0x10
	lsrs	r2, r6, #0x10
	mov	r0, sb
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r3, [r1, #3]
	mov	r0, r8
	ands	r0, r3
	orrs	r0, r2
	strb	r0, [r1, #3]
	lsrs	r6, r6, #0x16
	ldrh	r0, [r1, #4]
	ands	r4, r0
	orrs	r4, r6
	strh	r4, [r1, #4]
	mov	r4, sp
	mov	r0, sp
	movs	r2, #6
	bl	memcpy
	mov	r1, r8
	strb	r1, [r4, #6]
	add	r4, sp, #0x10
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #0
	movs	r3, #0
	bl	sub_0809B6C4
	bl	sub_080D099C
	movs	r1, #0xa
	bl	sub_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0809ACE0
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	sub_0800C89C
.L0800CC78:
	add	sp, #0x44
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x07C07800
	.word	0x21010FC0
	.word	0x47704048
	.size sub_0800CBAC, .-sub_0800CBAC

@ ============================================================
@ sub_0800CC98   no stan match   ours 0x0800CC98 (rom 0x00CC98)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CC98
	.type sub_0800CC98, %function
sub_0800CC98:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1f
	movs	r2, #0
	cmp	r0, #0
	beq	.L0800CCA8
	adds	r2, r1, #4
.L0800CCA8:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size sub_0800CC98, .-sub_0800CC98

@ ============================================================
@ sub_0800CCB0   no stan match   ours 0x0800CCB0 (rom 0x00CCB0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CCB0
	.type sub_0800CCB0, %function
sub_0800CCB0:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1f
	movs	r2, #0
	cmp	r0, #0
	beq	.L0800CCC0
	adds	r2, r1, #4
.L0800CCC0:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size sub_0800CCB0, .-sub_0800CCB0

@ ============================================================
@ sub_0800CCC8   no stan match   ours 0x0800CCC8 (rom 0x00CCC8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CCC8
	.type sub_0800CCC8, %function
sub_0800CCC8:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r5, r1, #0
	ldrb	r0, [r6]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L0800CCF6
	adds	r4, r6, #4
	cmp	r4, #0
	beq	.L0800CCEA
	adds	r0, r4, #0
	bl	sub_080D73F8
	ldr	r0, [r5, #0x24]
	str	r0, [r4, #0x24]
	ldr	r0, [r5, #0x28]
	str	r0, [r4, #0x28]
.L0800CCEA:
	ldrb	r0, [r6]
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r6]
	movs	r0, #1
	b	.L0800CCF8
.L0800CCF6:
	movs	r0, #0
.L0800CCF8:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size sub_0800CCC8, .-sub_0800CCC8

@ ============================================================
@ sub_0800CD00   no stan match   ours 0x0800CD00 (rom 0x00CD00)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CD00
	.type sub_0800CD00, %function
sub_0800CD00:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2]
	lsls	r0, r1, #0x1f
	cmp	r0, #0
	beq	.L0800CD14
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r2]
.L0800CD14:
	pop	{r0}
	bx	r0
	.word	0x07406800
	.word	0x47700FC0
	.size sub_0800CD00, .-sub_0800CD00

@ ============================================================
@ sub_0800CD20   no stan match   ours 0x0800CD20 (rom 0x00CD20)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CD20
	.type sub_0800CD20, %function
sub_0800CD20:
	push	{lr}
	ldr	r1, [r0]
	lsls	r0, r1, #0x1d
	cmp	r0, #0
	bge	.L0800CD30
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	b	.L0800CD32
.L0800CD30:
	movs	r0, #0
.L0800CD32:
	pop	{r1}
	bx	r1
	.size sub_0800CD20, .-sub_0800CD20

@ ============================================================
@ sub_0800CD38   no stan match   ours 0x0800CD38 (rom 0x00CD38)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CD38
	.type sub_0800CD38, %function
sub_0800CD38:
	push	{lr}
	adds	r1, r0, #0
	movs	r2, #0
	ldr	r0, [r1]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0800CD52
	ldrb	r1, [r1]
	movs	r0, #3
	ands	r0, r1
	cmp	r0, #0
	bne	.L0800CD52
	movs	r2, #1
.L0800CD52:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.word	0x22047801
	.word	0x22034311
	.word	0x70014311
	.word	0x00004770
	.size sub_0800CD38, .-sub_0800CD38

@ ============================================================
@ sub_0800CD68   no stan match   ours 0x0800CD68 (rom 0x00CD68)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CD68
	.type sub_0800CD68, %function
sub_0800CD68:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r3, [r2]
	movs	r0, #3
	ands	r0, r3
	cmp	r0, #0
	beq	.L0800CD8C
	ldr	r0, [r2]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	subs	r0, #1
	movs	r1, #3
	ands	r0, r1
	movs	r1, #4
	rsbs	r1, r1, #0
	ands	r1, r3
	orrs	r1, r0
	strb	r1, [r2]
.L0800CD8C:
	pop	{r0}
	bx	r0
	.word	0x21057802
	.word	0x40114249
	.word	0x47707001
	.size sub_0800CD68, .-sub_0800CD68

@ ============================================================
@ sub_0800CD9C   no stan match   ours 0x0800CD9C (rom 0x00CD9C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CD9C
	.type sub_0800CD9C, %function
sub_0800CD9C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldrb	r1, [r5]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r5]
	ldrh	r1, [r5]
	ldr	r0, [pc, #0x78]
	ands	r0, r1
	strh	r0, [r5]
	ldrb	r1, [r5, #1]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x11
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r5, #1]
	ldr	r0, [r5]
	ldr	r1, [pc, #0x64]
	ands	r0, r1
	str	r0, [r5]
	ldrb	r1, [r5, #3]
	movs	r0, #0x61
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r5, #3]
	ldrh	r1, [r5, #4]
	ldr	r0, [pc, #0x50]
	ands	r0, r1
	strh	r0, [r5, #4]
	ldr	r0, [r5, #4]
	ldr	r1, [pc, #0x4c]
	ands	r0, r1
	str	r0, [r5, #4]
	movs	r0, #0
	strb	r0, [r5, #0xc]
	strb	r0, [r5, #0x1c]
	adds	r4, r5, #0
	adds	r4, #0x2c
	movs	r6, #0xf
	movs	r7, #1
	rsbs	r7, r7, #0
.L0800CDFA:
	adds	r0, r4, #0
	bl	sub_0800D9DC
	adds	r4, #0x3c
	subs	r6, #1
	cmp	r6, r7
	bne	.L0800CDFA
	movs	r0, #1
	rsbs	r0, r0, #0
	str	r0, [sp]
	adds	r1, r5, #7
	movs	r2, #2
.L0800CE12:
	strb	r0, [r1]
	subs	r2, #1
	adds	r1, #1
	cmp	r2, #0
	bgt	.L0800CE12
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFF801
	.word	0xE0001FFF
	.word	0xFFFFC00F
	.word	0xFF003FFF
	.word	0x228821B8
	.word	0x80010052
	.word	0x47708042
	.word	0x07C07800
	.word	0x47700FC0
	.word	0x05408800
	.word	0x47700D80
	.size sub_0800CD9C, .-sub_0800CD9C

@ ============================================================
@ sub_0800CE54   no stan match   ours 0x0800CE54 (rom 0x00CE54)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CE54
	.type sub_0800CE54, %function
sub_0800CE54:
	push	{lr}
	sub	sp, #8
	movs	r1, #0x10
	str	r1, [sp]
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1f
	lsrs	r0, r0, #0x1f
	lsls	r0, r0, #3
	adds	r0, #8
	str	r0, [sp, #4]
	add	r2, sp, #4
	mov	r3, sp
	cmp	r1, r0
	bls	.L0800CE72
	adds	r3, r2, #0
.L0800CE72:
	ldr	r0, [r3]
	add	sp, #8
	pop	{r1}
	bx	r1
	.word	0x07C07800
	.word	0x30010FC0
	.word	0x00004770
	.size sub_0800CE54, .-sub_0800CE54

@ ============================================================
@ sub_0800CE88   no stan match   ours 0x0800CE88 (rom 0x00CE88)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CE88
	.type sub_0800CE88, %function
sub_0800CE88:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	sub_0800CE54
	cmp	r5, r0
	blo	.L0800CE9A
	movs	r0, #0
	b	.L0800CEAC
.L0800CE9A:
	ldr	r1, [r4]
	lsls	r1, r1, #3
	lsrs	r1, r1, #0x10
	movs	r0, #1
	lsls	r0, r5
	ands	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L0800CEAC:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800CE88, .-sub_0800CE88

@ ============================================================
@ sub_0800CEB4   no stan match   ours 0x0800CEB4 (rom 0x00CEB4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CEB4
	.type sub_0800CEB4, %function
sub_0800CEB4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	sub_0800CE7C
	cmp	r5, r0
	blo	.L0800CEC6
	movs	r0, #0
	b	.L0800CED8
.L0800CEC6:
	ldrb	r1, [r4, #3]
	lsls	r1, r1, #0x19
	lsrs	r1, r1, #0x1e
	movs	r0, #1
	lsls	r0, r5
	ands	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L0800CED8:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x07007840
	.word	0x47700FC0
	.word	0x06C07840
	.word	0x47700FC0
	.size sub_0800CEB4, .-sub_0800CEB4

@ ============================================================
@ sub_0800CEF0   no stan match   ours 0x0800CEF0 (rom 0x00CEF0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CEF0
	.type sub_0800CEF0, %function
sub_0800CEF0:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800CE54
	cmp	r4, r0
	blo	.L0800CF02
	movs	r0, #0
	b	.L0800CF10
.L0800CF02:
	lsls	r0, r4, #4
	subs	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, #0x2c
	adds	r0, r5, r0
	bl	sub_0800DA0C
.L0800CF10:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800CEF0, .-sub_0800CEF0

@ ============================================================
@ sub_0800CF18   no stan match   ours 0x0800CF18 (rom 0x00CF18)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CF18
	.type sub_0800CF18, %function
sub_0800CF18:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800CE54
	cmp	r4, r0
	blo	.L0800CF2A
	movs	r0, #0
	b	.L0800CF38
.L0800CF2A:
	lsls	r0, r4, #4
	subs	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, #0x2c
	adds	r0, r5, r0
	bl	sub_0800DA28
.L0800CF38:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800CF18, .-sub_0800CF18

@ ============================================================
@ sub_0800CF40   no stan match   ours 0x0800CF40 (rom 0x00CF40)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CF40
	.type sub_0800CF40, %function
sub_0800CF40:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800CE54
	cmp	r4, r0
	blo	.L0800CF52
	movs	r0, #0
	b	.L0800CF60
.L0800CF52:
	lsls	r0, r4, #4
	subs	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, #0x2c
	adds	r0, r5, r0
	bl	sub_0800D9F4
.L0800CF60:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800CF40, .-sub_0800CF40

@ ============================================================
@ sub_0800CF68   no stan match   ours 0x0800CF68 (rom 0x00CF68)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800CF68
	.type sub_0800CF68, %function
sub_0800CF68:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800CE54
	adds	r6, r0, #0
	cmp	r4, r6
	bhs	.L0800CF9A
	lsls	r0, r4, #4
	subs	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, #0x2c
	adds	r5, r0, r5
.L0800CF82:
	adds	r0, r5, #0
	bl	sub_0800D9E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800CF92
	adds	r0, r4, #0
	b	.L0800CF9E
.L0800CF92:
	adds	r5, #0x3c
	adds	r4, #1
	cmp	r4, r6
	blo	.L0800CF82
.L0800CF9A:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800CF9E:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x1C04B5F0
	.word	0xFF54F7FF
	.word	0x27001C05
	.word	0x42AF2600
	.word	0x342CD20A
	.word	0xF0001C20
	.word	0x2800FD27
	.word	0x3701D000
	.word	0x3601343C
	.word	0xD3F542AE
	.word	0xBCF01C38
	.word	0x4708BC02
	.word	0x1C04B5F0
	.word	0xFF3CF7FF
	.word	0x27001C05
	.word	0x42AF2600
	.word	0x342CD20A
	.word	0xF0001C20
	.word	0x2800FD1D
	.word	0x3701D000
	.word	0x3601343C
	.word	0xD3F542AE
	.word	0xBCF01C38
	.word	0x4708BC02
	.word	0x1C04B5F0
	.word	0xFF24F7FF
	.word	0x27001C05
	.word	0x42AF2600
	.word	0x342CD20B
	.word	0xF0001C20
	.word	0x0600FCE5
	.word	0xD1002800
	.word	0x343C3701
	.word	0x42AE3601
	.word	0x1C38D3F4
	.word	0xBC02BCF0
	.word	0x00004708
	.size sub_0800CF68, .-sub_0800CF68

@ ============================================================
@ sub_0800D038   no stan match   ours 0x0800D038 (rom 0x00D038)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D038
	.type sub_0800D038, %function
sub_0800D038:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #3]
	lsrs	r0, r0, #7
	cmp	r0, #0
	bne	.L0800D04A
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L0800D050
.L0800D04A:
	ldrb	r0, [r1, #4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
.L0800D050:
	pop	{r1}
	bx	r1
	.word	0x1C05B530
	.word	0x1C141C08
	.word	0xFEFAF7FF
	.word	0x428C1C01
	.word	0x1C20D303
	.word	0xFB4DF0C3
	.word	0x21031C04
	.word	0x00884021
	.word	0x00C01840
	.word	0xD8022C07
	.word	0x31D81C01
	.word	0x22E4E002
	.word	0x18810052
	.word	0x40202007
	.word	0x28032290
	.word	0x2268D800
	.word	0x806A8029
	.word	0xBC301C28
	.word	0x4708BC02
	.word	0x00512320
	.word	0x01491889
	.word	0x80033170
	.word	0x47708041
	.size sub_0800D038, .-sub_0800D038

@ ============================================================
@ sub_0800D0B0   no stan match   ours 0x0800D0B0 (rom 0x00D0B0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D0B0
	.type sub_0800D0B0, %function
sub_0800D0B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r6, r0, #0
	bl	sub_0800CE54
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	sub_0800D004
	subs	r5, r4, r0
	cmp	r5, #0
	bgt	.L0800D0D2
.L0800D0CC:
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L0800D12A
.L0800D0D2:
	movs	r7, #1
	rsbs	r7, r7, #0
	adds	r0, r6, #0
	bl	sub_0800CE7C
	mov	sb, r0
	movs	r4, #0
	cmp	r4, sb
	bhs	.L0800D128
	mov	r8, r7
.L0800D0E6:
	adds	r0, r6, #7
	adds	r1, r0, r4
	movs	r0, #0
	ldrsb	r0, [r1, r0]
	cmp	r0, r8
	beq	.L0800D114
	ldrb	r1, [r1]
	lsls	r1, r1, #0x18
	asrs	r1, r1, #0x18
	lsls	r0, r1, #4
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #0x2c
	adds	r0, r6, r0
	bl	sub_0800D9F4
	cmp	r0, #0
	beq	.L0800D114
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800D11C
.L0800D114:
	cmp	r7, r8
	bne	.L0800D122
	adds	r7, r4, #0
	b	.L0800D122
.L0800D11C:
	subs	r5, #1
	cmp	r5, #0
	ble	.L0800D0CC
.L0800D122:
	adds	r4, #1
	cmp	r4, sb
	blo	.L0800D0E6
.L0800D128:
	adds	r0, r7, #0
.L0800D12A:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800D0B0, .-sub_0800D0B0

@ ============================================================
@ sub_0800D138   no stan match   ours 0x0800D138 (rom 0x00D138)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D138
	.type sub_0800D138, %function
sub_0800D138:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800CE7C
	cmp	r4, r0
	bhs	.L0800D18A
	adds	r0, r5, #7
	adds	r0, r0, r4
	movs	r4, #0
	ldrsb	r4, [r0, r4]
	cmp	r4, #0
	blt	.L0800D18A
	adds	r0, r5, #0
	bl	sub_0800CE54
	cmp	r4, r0
	bhs	.L0800D18A
	lsls	r0, r4, #4
	subs	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, #0x2c
	adds	r0, r5, r0
	bl	sub_0800D9F4
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L0800D18A
	movs	r5, #0
	bl	sub_0809B30C
	cmp	r0, #0x14
	bhi	.L0800D184
	adds	r0, r4, #0
	bl	sub_0809B2F4
	cmp	r0, #0x1d
	bls	.L0800D186
.L0800D184:
	movs	r5, #1
.L0800D186:
	adds	r0, r5, #0
	b	.L0800D18C
.L0800D18A:
	movs	r0, #0
.L0800D18C:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800D138, .-sub_0800D138

@ ============================================================
@ sub_0800D194   no stan match   ours 0x0800D194 (rom 0x00D194)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D194
	.type sub_0800D194, %function
sub_0800D194:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	sub_0800CE7C
	cmp	r5, r0
	blo	.L0800D1A8
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L0800D1B2
.L0800D1A8:
	adds	r0, r4, #7
	adds	r0, r0, r5
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
.L0800D1B2:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xB081B510
	.word	0x46681C04
	.word	0xFF6EF7FF
	.word	0x88004668
	.word	0x46693020
	.word	0x98008008
	.word	0x1C206020
	.word	0xBC10B001
	.word	0x4708BC02
	.word	0x04808880
	.word	0x47700D80
	.word	0x4770300C
	.word	0x02006840
	.word	0x47700D80
	.word	0x4770301C
	.size sub_0800D194, .-sub_0800D194

@ ============================================================
@ sub_0800D1F4   no stan match   ours 0x0800D1F4 (rom 0x00D1F4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D1F4
	.type sub_0800D1F4, %function
sub_0800D1F4:
	push	{lr}
	adds	r3, r0, #0
	ldrb	r2, [r3]
	movs	r0, #1
	ands	r0, r2
	cmp	r0, #0
	bne	.L0800D216
	lsls	r0, r2, #0x1f
	lsrs	r0, r0, #0x1f
	adds	r0, #1
	movs	r1, #1
	ands	r0, r1
	movs	r1, #2
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r3]
.L0800D216:
	pop	{r0}
	bx	r0
	.size sub_0800D1F4, .-sub_0800D1F4

@ ============================================================
@ sub_0800D21C   no stan match   ours 0x0800D21C (rom 0x00D21C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D21C
	.type sub_0800D21C, %function
sub_0800D21C:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	ldr	r2, [pc, #0x30]
	str	r2, [sp]
	ldrh	r4, [r5]
	lsls	r0, r4, #0x15
	lsrs	r0, r0, #0x16
	adds	r0, r0, r1
	str	r0, [sp, #4]
	add	r1, sp, #4
	mov	r3, sp
	cmp	r2, r0
	bls	.L0800D23A
	adds	r3, r1, #0
.L0800D23A:
	ldr	r0, [r3]
	ldr	r2, [pc, #0x18]
	adds	r1, r2, #0
	ands	r0, r1
	lsls	r0, r0, #1
	ldr	r1, [pc, #0x14]
	ands	r1, r4
	orrs	r1, r0
	strh	r1, [r5]
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000003E7
	.word	0x000003FF
	.word	0xFFFFF801
	.word	0x1C03B510
	.word	0x0550881A
	.word	0x42880D80
	.word	0x4802D806
	.word	0x80184010
	.word	0x0000E00B
	.word	0xFFFFF801
	.word	0x4C051A40
	.word	0x40081C21
	.word	0x49040040
	.word	0x43014011
	.word	0xBC108019
	.word	0x4700BC01
	.word	0x000003FF
	.word	0xFFFFF801
	.word	0x1C04B530
	.word	0xF7FF1C0D
	.word	0x4285FDD7
	.word	0x6823D210
	.word	0x0C0100D8
	.word	0x40AA2201
	.word	0x40101C08
	.word	0xD1072800
	.word	0x48054311
	.word	0x03494001
	.word	0x40184804
	.word	0x60204308
	.word	0xBC01BC30
	.word	0x00004700
	.word	0x0000FFFF
	.word	0xE0001FFF
	.size sub_0800D21C, .-sub_0800D21C

@ ============================================================
@ sub_0800D2DC   no stan match   ours 0x0800D2DC (rom 0x00D2DC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D2DC
	.type sub_0800D2DC, %function
sub_0800D2DC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	sub_0800CE54
	cmp	r5, r0
	bhs	.L0800D308
	ldr	r3, [r4]
	lsls	r0, r3, #3
	lsrs	r1, r0, #0x10
	movs	r2, #1
	lsls	r2, r5
	adds	r0, r1, #0
	ands	r0, r2
	cmp	r0, #0
	beq	.L0800D308
	bics	r1, r2
	lsls	r1, r1, #0xd
	ldr	r0, [pc, #0xc]
	ands	r0, r3
	orrs	r0, r1
	str	r0, [r4]
.L0800D308:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xE0001FFF
	.size sub_0800D2DC, .-sub_0800D2DC

@ ============================================================
@ sub_0800D314   no stan match   ours 0x0800D314 (rom 0x00D314)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D314
	.type sub_0800D314, %function
sub_0800D314:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	sub_0800CE7C
	cmp	r5, r0
	bhs	.L0800D346
	ldrb	r3, [r4, #3]
	lsls	r0, r3, #0x19
	lsrs	r1, r0, #0x1e
	movs	r2, #1
	lsls	r2, r5
	adds	r0, r1, #0
	ands	r0, r2
	cmp	r0, #0
	bne	.L0800D346
	orrs	r1, r2
	movs	r0, #3
	ands	r1, r0
	lsls	r1, r1, #5
	movs	r0, #0x61
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r4, #3]
.L0800D346:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x1C04B530
	.word	0xF7FF1C0D
	.word	0x4285FD93
	.word	0x78E3D20F
	.word	0x0F810658
	.word	0x40AA2201
	.word	0x40101C08
	.word	0xD0062800
	.word	0x01494391
	.word	0x42402061
	.word	0x43084018
	.word	0xBC3070E0
	.word	0x4700BC01
	.word	0x1C02B500
	.word	0x07087851
	.word	0xDB022800
	.word	0x43082008
	.word	0xBC017050
	.word	0x00004700
	.size sub_0800D314, .-sub_0800D314

@ ============================================================
@ sub_0800D398   no stan match   ours 0x0800D398 (rom 0x00D398)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D398
	.type sub_0800D398, %function
sub_0800D398:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2, #1]
	lsls	r0, r1, #0x1b
	cmp	r0, #0
	blt	.L0800D3AA
	movs	r0, #0x10
	orrs	r0, r1
	strb	r0, [r2, #1]
.L0800D3AA:
	pop	{r0}
	bx	r0
	.size sub_0800D398, .-sub_0800D398

@ ============================================================
@ sub_0800D3B0   no stan match   ours 0x0800D3B0 (rom 0x00D3B0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D3B0
	.type sub_0800D3B0, %function
sub_0800D3B0:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800CE54
	cmp	r4, r0
	blo	.L0800D3C2
	movs	r0, #0
	b	.L0800D3D0
.L0800D3C2:
	lsls	r0, r4, #4
	subs	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, #0x2c
	adds	r0, r5, r0
	bl	sub_0800DA5C
.L0800D3D0:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800D3B0, .-sub_0800D3B0

@ ============================================================
@ sub_0800D3D8   no stan match   ours 0x0800D3D8 (rom 0x00D3D8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D3D8
	.type sub_0800D3D8, %function
sub_0800D3D8:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800CE54
	cmp	r4, r0
	blo	.L0800D3EA
	movs	r0, #0
	b	.L0800D3F8
.L0800D3EA:
	lsls	r0, r4, #4
	subs	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, #0x2c
	adds	r0, r5, r0
	bl	sub_0800DA78
.L0800D3F8:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800D3D8, .-sub_0800D3D8

@ ============================================================
@ sub_0800D400   no stan match   ours 0x0800D400 (rom 0x00D400)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D400
	.type sub_0800D400, %function
sub_0800D400:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0800CE54
	cmp	r4, r0
	blo	.L0800D412
	movs	r0, #0
	b	.L0800D420
.L0800D412:
	lsls	r0, r4, #4
	subs	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, #0x2c
	adds	r0, r5, r0
	bl	sub_0800DA44
.L0800D420:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800D400, .-sub_0800D400

@ ============================================================
@ sub_0800D428   no stan match   ours 0x0800D428 (rom 0x00D428)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D428
	.type sub_0800D428, %function
sub_0800D428:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r1, #0
	b	.L0800D450
.L0800D432:
	lsls	r0, r4, #4
	subs	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, #0x2c
	adds	r0, r5, r0
	adds	r1, r6, #0
	bl	sub_0800DA94
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800D44C
	adds	r0, r4, #0
	b	.L0800D45E
.L0800D44C:
	adds	r1, r4, #1
	adds	r0, r5, #0
.L0800D450:
	bl	sub_0800CF68
	adds	r4, r0, #0
	cmp	r4, #0
	bge	.L0800D432
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800D45E:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x1C05B570
	.word	0x21001C0E
	.word	0x0120E00E
	.word	0x00801B00
	.word	0x1828302C
	.word	0xF0001C31
	.word	0x0600FB23
	.word	0xD0012800
	.word	0xE0081C20
	.word	0x1C281C61
	.word	0xFD6CF7FF
	.word	0x2C001C04
	.word	0x2001DAEB
	.word	0xBC704240
	.word	0x4708BC02
	.word	0x010AB500
	.word	0x00921A52
	.word	0x1880322C
	.word	0xFB22F000
	.word	0x4700BC01
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0x1C06B4E0
	.word	0xF7FF4688
	.word	0x1C07FF9D
	.word	0x2F0046BA
	.word	0xF08DD054
	.word	0x1C04FBC3
	.word	0x1C301C25
	.word	0xF7FF4641
	.word	0x4681FF69
	.word	0xD0252800
	.word	0x049088B2
	.word	0x42A00D80
	.word	0x490ED240
	.word	0x40041C08
	.word	0x480D0121
	.word	0x43084010
	.word	0x1C3880B0
	.word	0xFB94F08D
	.word	0x1C371C05
	.word	0xF0C5370C
	.word	0x1C04FF11
	.word	0xD9002C0C
	.word	0x1C38240C
	.word	0x1C221C29
	.word	0xFE16F0C5
	.word	0x20001939
	.word	0xE0237008
	.word	0x000003FF
	.word	0xFFFFC00F
	.word	0x02106872
	.word	0x42A80D80
	.word	0x4813D21A
	.word	0x03A94005
	.word	0x40104812
	.word	0x60704308
	.word	0xF08D4650
	.word	0x1C05FB6F
	.word	0x371C1C37
	.word	0xFEECF0C5
	.word	0x2C0C1C04
	.word	0x240CD900
	.word	0x1C291C38
	.word	0xF0C51C22
	.word	0x1938FDF1
	.word	0x70014649
	.word	0x46411C30
	.word	0xFF94F7FF
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC01BCF0
	.word	0x00004700
	.word	0x000003FF
	.word	0xFF003FFF
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB088B4E0
	.word	0x68044681
	.word	0x0C0100E0
	.word	0x40314E6E
	.word	0x40300C40
	.word	0x496D1808
	.word	0x1C014688
	.word	0x40114642
	.word	0x40100880
	.word	0x4D6A1808
	.word	0x40291C01
	.word	0x40280900
	.word	0x4B681808
	.word	0x40191C01
	.word	0x40180A00
	.word	0x4A661808
	.word	0x40111C01
	.word	0x40100C00
	.word	0x468A1809
	.word	0x40044863
	.word	0x60044648
	.word	0x064978C1
	.word	0x40300F88
	.word	0x40310FC9
	.word	0x46411840
	.word	0x40284008
	.word	0x40104018
	.word	0x46484482
	.word	0xFC38F7FF
	.word	0x26009006
	.word	0xD26F4286
	.word	0x4690AA05
	.word	0x4648AD02
	.word	0x19813007
	.word	0x56082000
	.word	0xDB612800
	.word	0x01081C01
	.word	0x00801A40
	.word	0x4448302C
	.word	0xFA06F000
	.word	0x1C271C04
	.word	0xD0552C00
	.word	0xFE52F08D
	.word	0x28000600
	.word	0x4648D050
	.word	0x064978C1
	.word	0x20010F89
	.word	0x400140B0
	.word	0xD0052900
	.word	0x42492101
	.word	0x1C20448A
	.word	0xFE60F08D
	.word	0x4649A804
	.word	0xF7FF1C32
	.word	0x9804FD17
	.word	0x46429005
	.word	0x5E132000
	.word	0x5E542102
	.word	0x88292225
	.word	0x4008483C
	.word	0x80284310
	.word	0x0C19041B
	.word	0x4011223F
	.word	0x786A0089
	.word	0x40102003
	.word	0x70684308
	.word	0x48360D9B
	.word	0x88694003
	.word	0x40084833
	.word	0x80684318
	.word	0x0C210424
	.word	0x4011223F
	.word	0x78EA0089
	.word	0x40102003
	.word	0x70E84308
	.word	0x482D0DA4
	.word	0x88A94004
	.word	0x4008482A
	.word	0x80A84320
	.word	0x4668466C
	.word	0x22061C29
	.word	0xFD36F0C5
	.word	0x71A12103
	.word	0x46691C38
	.word	0xFA38F08D
	.word	0x9A063601
	.word	0xD3924296
	.word	0x78C14648
	.word	0x42402061
	.word	0x46494008
	.word	0x464870C8
	.word	0xFBA6F7FF
	.word	0x22009007
	.word	0x45804690
	.word	0x464FD264
	.word	0x1C38372C
	.word	0xF966F000
	.word	0x28000600
	.word	0x1C38D156
	.word	0xF99AF000
	.word	0x1C381C05
	.word	0xF9A4F000
	.word	0x2D001C06
	.word	0x2E00D101
	.word	0x1C2CD04A
	.word	0xD1002D00
	.word	0x46491C34
	.word	0x09C078C8
	.word	0xD0192800
	.word	0x07007908
	.word	0x45800F00
	.word	0x1C20D114
	.word	0xFDE6F08D
	.word	0x0000E02F
	.word	0x55555555
	.word	0x33333333
	.word	0x0F0F0F0F
	.word	0x00FF00FF
	.word	0x0000FFFF
	.word	0xE0001FFF
	.word	0xFFFFFC00
	.word	0x000003FF
	.word	0xF08D1C20
	.word	0x0600FBD7
	.word	0xD1182800
	.word	0xF08D1C20
	.word	0x0600FDAB
	.word	0xD1122800
	.word	0x2A004652
	.word	0x4668D00F
	.word	0xF08D1C21
	.word	0x4668F9D3
	.word	0x05808800
	.word	0x28250D80
	.word	0x2001D105
	.word	0x44824240
	.word	0xF08D1C20
	.word	0x2D00FDB5
	.word	0x1C28D003
	.word	0xF872F08E
	.word	0x1C30E002
	.word	0xF90EF08E
	.word	0x2101373C
	.word	0x9A074488
	.word	0xD39C4590
	.word	0xBC38B008
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.word	0x1C05B530
	.word	0xF7FF1C0C
	.word	0x1C01FB2F
	.word	0xD303428C
	.word	0xF0C21C20
	.word	0x1C04FF82
	.word	0x1B000120
	.word	0x302C0080
	.word	0xF0001828
	.word	0x0600F8EB
	.word	0xD10B2800
	.word	0x218078E8
	.word	0x70E84308
	.word	0x4004200F
	.word	0x20107929
	.word	0x40084240
	.word	0x71284320
	.word	0xBC01BC30
	.word	0x00004700
	.word	0x217F78C2
	.word	0x70C14011
	.word	0x00004770
	.size sub_0800D428, .-sub_0800D428

@ ============================================================
@ sub_0800D844   no stan match   ours 0x0800D844 (rom 0x00D844)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D844
	.type sub_0800D844, %function
sub_0800D844:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	bl	sub_0800CE7C
	cmp	r6, r0
	bhs	.L0800D880
	adds	r0, r4, #0
	bl	sub_0800CE54
	cmp	r5, r0
	bhs	.L0800D880
	lsls	r0, r5, #4
	subs	r0, r0, r5
	lsls	r0, r0, #2
	adds	r0, #0x2c
	adds	r0, r4, r0
	bl	sub_0800DA44
	cmp	r0, #0
	beq	.L0800D880
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800D880
	adds	r0, r4, #7
	adds	r0, r0, r6
	strb	r5, [r0]
.L0800D880:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size sub_0800D844, .-sub_0800D844

@ ============================================================
@ sub_0800D888   no stan match   ours 0x0800D888 (rom 0x00D888)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D888
	.type sub_0800D888, %function
sub_0800D888:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	mov	sl, r0
	adds	r4, r1, #0
	bl	sub_0800D138
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800D8A4
	b	.L0800D9C6
.L0800D8A4:
	mov	r0, sl
	adds	r0, #7
	adds	r0, r0, r4
	movs	r1, #0
	ldrsb	r1, [r0, r1]
	mov	sb, r1
	movs	r1, #0xff
	strb	r1, [r0]
	add	r0, sp, #0x48
	mov	r1, sl
	adds	r2, r4, #0
	bl	sub_0800D1B8
	ldr	r0, [sp, #0x48]
	str	r0, [sp, #0x4c]
	add	r0, sp, #0x4c
	movs	r1, #0
	ldrsh	r5, [r0, r1]
	movs	r1, #2
	ldrsh	r6, [r0, r1]
	add	r7, sp, #8
	movs	r2, #0x25
	ldrh	r1, [r7]
	ldr	r3, [pc, #0xac]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r7]
	lsls	r5, r5, #0x10
	lsrs	r1, r5, #0x10
	movs	r0, #0x3f
	mov	r8, r0
	ands	r1, r0
	lsls	r1, r1, #2
	ldrb	r4, [r7, #1]
	movs	r2, #3
	adds	r0, r2, #0
	ands	r0, r4
	orrs	r0, r1
	strb	r0, [r7, #1]
	lsrs	r5, r5, #0x16
	ldrh	r1, [r7, #2]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r5
	strh	r0, [r7, #2]
	lsls	r6, r6, #0x10
	lsrs	r0, r6, #0x10
	mov	r1, r8
	ands	r0, r1
	lsls	r0, r0, #2
	ldrb	r1, [r7, #3]
	ands	r2, r1
	orrs	r2, r0
	strb	r2, [r7, #3]
	lsrs	r6, r6, #0x16
	ldrh	r0, [r7, #4]
	ands	r3, r0
	orrs	r3, r6
	strh	r3, [r7, #4]
	mov	r5, sp
	movs	r4, #2
	mov	r0, sp
	adds	r1, r7, #0
	movs	r2, #6
	bl	memcpy
	strb	r4, [r5, #6]
	mov	r1, sb
	lsls	r0, r1, #4
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #0x2c
	mov	r1, sl
	adds	r4, r1, r0
	adds	r0, r4, #0
	bl	sub_0800DA5C
	adds	r6, r0, #0
	cmp	r6, #0
	beq	.L0800D984
	bl	sub_0809B354
	add	r4, sp, #0x10
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #0
	movs	r3, #0
	bl	sub_0809B7A8
	bl	sub_080D099C
	adds	r5, r0, #0
	adds	r0, r6, #0
	bl	sub_0809AC60
	adds	r1, r0, #0
	lsrs	r1, r1, #1
	adds	r0, r5, #0
	bl	__umodsi3
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0809ACE0
	mov	r0, sl
	adds	r1, r4, #0
	bl	sub_0800D428
	b	.L0800D9CA
	.word	0xFFFFFC00
.L0800D984:
	adds	r0, r4, #0
	bl	sub_0800DA78
	cmp	r0, #0
	beq	.L0800D9C6
	bl	sub_0809B354
	adds	r0, r7, #0
	mov	r1, sp
	movs	r2, #0
	movs	r3, #0
	bl	sub_0809B8F4
	bl	sub_080D099C
	adds	r4, r0, #0
	movs	r0, #0
	bl	sub_0809AC60
	adds	r1, r0, #0
	lsrs	r1, r1, #1
	adds	r0, r4, #0
	bl	__umodsi3
	adds	r1, r0, #0
	adds	r0, r7, #0
	bl	sub_0809ACE0
	mov	r0, sl
	adds	r1, r7, #0
	bl	sub_0800D464
	b	.L0800D9CA
.L0800D9C6:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800D9CA:
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x21027802
	.word	0x40114249
	.word	0x47707001
	.word	0x07C07800
	.word	0x21010FC0
	.word	0x47704048
	.size sub_0800D888, .-sub_0800D888

@ ============================================================
@ sub_0800D9F4   no stan match   ours 0x0800D9F4 (rom 0x00D9F4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800D9F4
	.type sub_0800D9F4, %function
sub_0800D9F4:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1f
	movs	r2, #0
	cmp	r0, #0
	beq	.L0800DA04
	adds	r2, r1, #4
.L0800DA04:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size sub_0800D9F4, .-sub_0800D9F4

@ ============================================================
@ sub_0800DA0C   no stan match   ours 0x0800DA0C (rom 0x00DA0C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DA0C
	.type sub_0800DA0C, %function
sub_0800DA0C:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2]
	lsls	r0, r1, #0x1f
	movs	r3, #0
	cmp	r0, #0
	beq	.L0800DA22
	lsls	r0, r1, #0x1e
	cmp	r0, #0
	bge	.L0800DA22
	adds	r3, r2, #4
.L0800DA22:
	adds	r0, r3, #0
	pop	{r1}
	bx	r1
	.word	0x1C02B500
	.word	0x07C87811
	.word	0x28002300
	.word	0x0788D003
	.word	0xDB002800
	.word	0x1C181D13
	.word	0x4708BC02
	.word	0x1C01B500
	.word	0x07C07808
	.word	0x28002200
	.word	0x1D0AD000
	.word	0xBC021C10
	.word	0x00004708
	.size sub_0800DA0C, .-sub_0800DA0C

@ ============================================================
@ sub_0800DA5C   no stan match   ours 0x0800DA5C (rom 0x00DA5C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DA5C
	.type sub_0800DA5C, %function
sub_0800DA5C:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2]
	lsls	r0, r1, #0x1f
	movs	r3, #0
	cmp	r0, #0
	beq	.L0800DA72
	lsls	r0, r1, #0x1e
	cmp	r0, #0
	bge	.L0800DA72
	adds	r3, r2, #4
.L0800DA72:
	adds	r0, r3, #0
	pop	{r1}
	bx	r1
	.word	0x1C02B500
	.word	0x07C87811
	.word	0x28002300
	.word	0x0788D003
	.word	0xDB002800
	.word	0x1C181D13
	.word	0x4708BC02
	.word	0x1C04B510
	.word	0x07C07820
	.word	0xD10C2800
	.word	0x28001D20
	.word	0xF0C9D001
	.word	0x7820FC69
	.word	0x43082102
	.word	0x43082101
	.word	0x20017020
	.word	0x2000E000
	.word	0xBC02BC10
	.word	0x00004708
	.size sub_0800DA5C, .-sub_0800DA5C

@ ============================================================
@ sub_0800DAC4   no stan match   ours 0x0800DAC4 (rom 0x00DAC4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DAC4
	.type sub_0800DAC4, %function
sub_0800DAC4:
	push	{r4, lr}
	adds	r4, r0, #0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L0800DAEA
	adds	r0, r4, #4
	cmp	r0, #0
	beq	.L0800DADA
	bl	sub_080D7308
.L0800DADA:
	ldrb	r0, [r4]
	movs	r1, #3
	rsbs	r1, r1, #0
	ands	r1, r0
	movs	r0, #1
	orrs	r1, r0
	strb	r1, [r4]
	b	.L0800DAEC
.L0800DAEA:
	movs	r0, #0
.L0800DAEC:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size sub_0800DAC4, .-sub_0800DAC4

@ ============================================================
@ sub_0800DAF4   no stan match   ours 0x0800DAF4 (rom 0x00DAF4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DAF4
	.type sub_0800DAF4, %function
sub_0800DAF4:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2]
	lsls	r0, r1, #0x1f
	cmp	r0, #0
	beq	.L0800DB08
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r2]
.L0800DB08:
	pop	{r0}
	bx	r0
	.word	0x47707001
	.word	0x47707800
	.size sub_0800DAF4, .-sub_0800DAF4

@ ============================================================
@ sub_0800DB14   no stan match   ours 0x0800DB14 (rom 0x00DB14)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DB14
	.type sub_0800DB14, %function
sub_0800DB14:
	push	{lr}
	ldrb	r2, [r0]
	movs	r0, #0
	cmp	r2, #0x50
	bhi	.L0800DB20
	movs	r0, #1
.L0800DB20:
	cmp	r0, #0
	bne	.L0800DB2C
	ldr	r0, [pc, #0]
	b	.L0800DB38
	.word	0x080E8AC0
.L0800DB2C:
	ldr	r0, [pc, #0xc]
	lsls	r1, r2, #1
	adds	r1, r1, r2
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r0, [r1]
.L0800DB38:
	pop	{r1}
	bx	r1
	.word	0x080E9EEC
	.word	0x7802B500
	.word	0x2A502000
	.word	0x2001D800
	.word	0xD1032800
	.word	0xE0074800
	.word	0x000001C9
	.word	0x00514803
	.word	0x00891889
	.word	0x88881809
	.word	0x4708BC02
	.word	0x080E9EEC
	.word	0x7802B500
	.word	0x2A502000
	.word	0x2001D800
	.word	0xD00F2800
	.word	0x00504905
	.word	0x00801880
	.word	0x18403108
	.word	0x28006800
	.word	0x4802D107
	.word	0x0000E005
	.word	0x080E9EEC
	.word	0x080E8ACC
	.word	0xBC024801
	.word	0x00004708
	.word	0x080E8ACC
	.word	0x1C04B510
	.word	0xF7FF2151
	.word	0x2000FFAD
	.word	0x1C207060
	.word	0xBC02BC10
	.word	0x00004708
	.size sub_0800DB14, .-sub_0800DB14

@ ============================================================
@ sub_0800DBC0   no stan match   ours 0x0800DBC0 (rom 0x00DBC0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DBC0
	.type sub_0800DBC0, %function
sub_0800DBC0:
	push	{r4, lr}
	sub	sp, #8
	adds	r3, r0, #0
	str	r2, [sp, #4]
	strb	r1, [r3]
	ldr	r2, [sp, #4]
	cmp	r2, #0
	beq	.L0800DBE2
	movs	r0, #0x63
	str	r0, [sp]
	add	r1, sp, #4
	mov	r4, sp
	cmp	r0, r2
	bls	.L0800DBDE
	adds	r4, r1, #0
.L0800DBDE:
	ldrb	r0, [r4]
	b	.L0800DBE4
.L0800DBE2:
	movs	r0, #1
.L0800DBE4:
	strb	r0, [r3, #1]
	adds	r0, r3, #0
	add	sp, #8
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xB081B500
	.word	0x78481C01
	.word	0xD1062800
	.word	0x21514668
	.word	0xFF84F7FF
	.word	0x78004668
	.word	0x7808E000
	.word	0xBC02B001
	.word	0x00004708
	.size sub_0800DBC0, .-sub_0800DBC0

@ ============================================================
@ sub_0800DC14   no stan match   ours 0x0800DC14 (rom 0x00DC14)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DC14
	.type sub_0800DC14, %function
sub_0800DC14:
	push	{lr}
	movs	r1, #0
	ldrb	r0, [r0, #1]
	cmp	r0, #0
	bne	.L0800DC20
	movs	r1, #1
.L0800DC20:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size sub_0800DC14, .-sub_0800DC14

@ ============================================================
@ sub_0800DC28   no stan match   ours 0x0800DC28 (rom 0x00DC28)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DC28
	.type sub_0800DC28, %function
sub_0800DC28:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #1]
	cmp	r0, #0
	bne	.L0800DC36
	movs	r0, #0
	b	.L0800DC38
.L0800DC36:
	ldrb	r0, [r1, #1]
.L0800DC38:
	pop	{r1}
	bx	r1
	.word	0xB082B510
	.word	0x1C0B1C02
	.word	0x28007850
	.word	0x2163D00B
	.word	0x78509100
	.word	0x900118C0
	.word	0x466CAB01
	.word	0xD9004281
	.word	0x68201C1C
	.word	0xB0027050
	.word	0xBC01BC10
	.word	0x00004700
	.size sub_0800DC28, .-sub_0800DC28

@ ============================================================
@ sub_0800DC6C   no stan match   ours 0x0800DC6C (rom 0x00DC6C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DC6C
	.type sub_0800DC6C, %function
sub_0800DC6C:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r0, [r2, #1]
	cmp	r0, #0
	beq	.L0800DC82
	cmp	r0, r1
	bhi	.L0800DC7E
	movs	r0, #0
	b	.L0800DC80
.L0800DC7E:
	subs	r0, r0, r1
.L0800DC80:
	strb	r0, [r2, #1]
.L0800DC82:
	pop	{r0}
	bx	r0
	.word	0x70012200
	.word	0x70827042
	.word	0x00004770
	.word	0x47707800
	.size sub_0800DC6C, .-sub_0800DC6C

@ ============================================================
@ sub_0800DC98   no stan match   ours 0x0800DC98 (rom 0x00DC98)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DC98
	.type sub_0800DC98, %function
sub_0800DC98:
	push	{lr}
	ldrb	r1, [r0]
	movs	r0, #0
	cmp	r1, #0xaa
	bhi	.L0800DCA4
	movs	r0, #1
.L0800DCA4:
	cmp	r0, #0
	bne	.L0800DCB0
	ldr	r0, [pc, #0]
	b	.L0800DCB8
	.word	0x080E8ADC
.L0800DCB0:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #4
	adds	r1, r1, r0
	ldr	r0, [r1]
.L0800DCB8:
	pop	{r1}
	bx	r1
	.word	0x080ED3D8
	.word	0x7801B500
	.word	0x29AA2000
	.word	0x2001D800
	.word	0xD1022800
	.word	0x004020D6
	.word	0x4803E003
	.word	0x18090109
	.word	0xBC028908
	.word	0x00004708
	.word	0x080ED3D8
	.word	0x1C02B500
	.word	0x21007810
	.word	0xD80028AA
	.word	0x29002101
	.word	0x2064D102
	.word	0xE0084240
	.word	0x01004905
	.word	0x79401840
	.word	0x16000600
	.word	0x56512101
	.word	0xBC021840
	.word	0x00004708
	.word	0x080ED3D8
	.word	0x1C02B500
	.word	0x21007810
	.word	0xD80028AA
	.word	0x29002101
	.word	0x2064D101
	.word	0x4905E008
	.word	0x18400100
	.word	0x06007980
	.word	0x21021600
	.word	0x18405651
	.word	0x4708BC02
	.word	0x080ED3D8
	.word	0x1C02B500
	.word	0x21007810
	.word	0xD80028AA
	.word	0x29002101
	.word	0x2064D102
	.word	0xE0014240
	.word	0x56102001
	.word	0x4708BC02
	.word	0x1C02B500
	.word	0x21007810
	.word	0xD80028AA
	.word	0x29002101
	.word	0x2064D101
	.word	0x2002E001
	.word	0xBC025610
	.word	0x00004708
	.size sub_0800DC98, .-sub_0800DC98

@ ============================================================
@ sub_0800DD8C   no stan match   ours 0x0800DD8C (rom 0x00DD8C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DD8C
	.type sub_0800DD8C, %function
sub_0800DD8C:
	push	{lr}
	ldrb	r1, [r0]
	movs	r0, #0
	cmp	r1, #0xaa
	bhi	.L0800DD98
	movs	r0, #1
.L0800DD98:
	cmp	r0, #0
	bne	.L0800DDA0
	movs	r0, #0
	b	.L0800DDAC
.L0800DDA0:
	ldr	r0, [pc, #0xc]
	lsls	r1, r1, #4
	adds	r1, r1, r0
	ldrb	r0, [r1, #4]
	lsls	r0, r0, #0x1f
	lsrs	r0, r0, #0x1f
.L0800DDAC:
	pop	{r1}
	bx	r1
	.word	0x080ED3D8
	.word	0x7801B500
	.word	0x29AA2000
	.word	0x2001D800
	.word	0xD00D2800
	.word	0x01094804
	.word	0x1809300C
	.word	0x28006808
	.word	0x4802D107
	.word	0x0000E005
	.word	0x080ED3D8
	.word	0x080E8ACC
	.word	0xBC024801
	.word	0x00004708
	.word	0x080E8ACC
	.word	0x1C03B510
	.word	0x0E0C0609
	.word	0x0E120612
	.word	0x21007818
	.word	0xD80028AA
	.word	0x29002101
	.word	0x2101D01D
	.word	0x06205659
	.word	0x18081600
	.word	0x42492180
	.word	0xDA014288
	.word	0xE0021C08
	.word	0xDD00287F
	.word	0x7058207F
	.word	0x56592102
	.word	0x16000610
	.word	0x21801808
	.word	0x42884249
	.word	0x1C08DA01
	.word	0x287FE002
	.word	0x207FDD00
	.word	0xBC107098
	.word	0x4700BC01
	.word	0x1C04B510
	.word	0xF7FF21AB
	.word	0x2000FF1B
	.word	0x1C2070E0
	.word	0xBC02BC10
	.word	0x00004708
	.size sub_0800DD8C, .-sub_0800DD8C

@ ============================================================
@ sub_0800DE60   no stan match   ours 0x0800DE60 (rom 0x00DE60)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DE60
	.type sub_0800DE60, %function
sub_0800DE60:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	str	r1, [sp]
	str	r2, [sp, #8]
	mov	r1, sp
	movs	r2, #3
	bl	memcpy
	ldr	r3, [sp, #8]
	cmp	r3, #0
	beq	.L0800DE8A
	movs	r0, #0x63
	str	r0, [sp, #4]
	add	r2, sp, #8
	add	r1, sp, #4
	cmp	r0, r3
	bls	.L0800DE86
	adds	r1, r2, #0
.L0800DE86:
	ldrb	r0, [r1]
	b	.L0800DE8C
.L0800DE8A:
	movs	r0, #1
.L0800DE8C:
	strb	r0, [r4, #3]
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x1C04B510
	.word	0x280078C8
	.word	0x1C20D004
	.word	0xF0C52203
	.word	0xE003F951
	.word	0x21AB1C20
	.word	0xFEEAF7FF
	.word	0xBC101C20
	.word	0x4708BC02
	.word	0x2100B500
	.word	0x280078C0
	.word	0x2101D100
	.word	0xBC021C08
	.word	0x00004708
	.size sub_0800DE60, .-sub_0800DE60

@ ============================================================
@ sub_0800DED0   no stan match   ours 0x0800DED0 (rom 0x00DED0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DED0
	.type sub_0800DED0, %function
sub_0800DED0:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #3]
	cmp	r0, #0
	bne	.L0800DEDE
	movs	r0, #0
	b	.L0800DEE0
.L0800DEDE:
	ldrb	r0, [r1, #3]
.L0800DEE0:
	pop	{r1}
	bx	r1
	.word	0xB082B510
	.word	0x1C0B1C02
	.word	0x280078D0
	.word	0x2163D00B
	.word	0x78D09100
	.word	0x900118C0
	.word	0x466CAB01
	.word	0xD9004281
	.word	0x68201C1C
	.word	0xB00270D0
	.word	0xBC01BC10
	.word	0x00004700
	.size sub_0800DED0, .-sub_0800DED0

@ ============================================================
@ sub_0800DF14   no stan match   ours 0x0800DF14 (rom 0x00DF14)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DF14
	.type sub_0800DF14, %function
sub_0800DF14:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r0, [r2, #3]
	cmp	r0, #0
	beq	.L0800DF2A
	cmp	r0, r1
	bhi	.L0800DF26
	movs	r0, #0
	b	.L0800DF28
.L0800DF26:
	subs	r0, r0, r1
.L0800DF28:
	strb	r0, [r2, #3]
.L0800DF2A:
	pop	{r0}
	bx	r0
	.word	0x47707001
	.word	0x47707800
	.size sub_0800DF14, .-sub_0800DF14

@ ============================================================
@ sub_0800DF38   no stan match   ours 0x0800DF38 (rom 0x00DF38)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800DF38
	.type sub_0800DF38, %function
sub_0800DF38:
	push	{lr}
	ldrb	r2, [r0]
	movs	r0, #0
	cmp	r2, #0x5e
	bhi	.L0800DF44
	movs	r0, #1
.L0800DF44:
	cmp	r0, #0
	bne	.L0800DF50
	ldr	r0, [pc, #0]
	b	.L0800DF5C
	.word	0x080E8AE8
.L0800DF50:
	ldr	r0, [pc, #0xc]
	lsls	r1, r2, #1
	adds	r1, r1, r2
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r0, [r1]
.L0800DF5C:
	pop	{r1}
	bx	r1
	.word	0x080EF738
	.word	0x7802B500
	.word	0x2A5E2000
	.word	0x2001D800
	.word	0xD1032800
	.word	0xE0074800
	.word	0x000001C9
	.word	0x00514803
	.word	0x00891889
	.word	0x88881809
	.word	0x4708BC02
	.word	0x080EF738
	.word	0x7800B500
	.word	0xDC06283F
	.word	0xDA08283B
	.word	0xDC042827
	.word	0xDB022825
	.word	0x285EE003
	.word	0x2001D001
	.word	0x2000E000
	.word	0x4708BC02
	.word	0x7802B500
	.word	0x2A5E2000
	.word	0x2001D800
	.word	0xD00F2800
	.word	0x00504905
	.word	0x00801880
	.word	0x18403108
	.word	0x28006800
	.word	0x4802D107
	.word	0x0000E005
	.word	0x080EF738
	.word	0x080E8ACC
	.word	0xBC024801
	.word	0x00004708
	.word	0x080E8ACC
	.word	0x1C04B510
	.word	0xF7FF215F
	.word	0x2000FF9B
	.word	0x1C207060
	.word	0xBC02BC10
	.word	0x00004708
	.size sub_0800DF38, .-sub_0800DF38

@ ============================================================
@ sub_0800E008   no stan match   ours 0x0800E008 (rom 0x00E008)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E008
	.type sub_0800E008, %function
sub_0800E008:
	push	{r4, lr}
	sub	sp, #8
	adds	r3, r0, #0
	str	r2, [sp, #4]
	strb	r1, [r3]
	ldr	r2, [sp, #4]
	cmp	r2, #0
	beq	.L0800E02A
	movs	r0, #0x63
	str	r0, [sp]
	add	r1, sp, #4
	mov	r4, sp
	cmp	r0, r2
	bls	.L0800E026
	adds	r4, r1, #0
.L0800E026:
	ldrb	r0, [r4]
	b	.L0800E02C
.L0800E02A:
	movs	r0, #1
.L0800E02C:
	strb	r0, [r3, #1]
	adds	r0, r3, #0
	add	sp, #8
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xB081B500
	.word	0x78481C01
	.word	0xD1062800
	.word	0x215F4668
	.word	0xFF72F7FF
	.word	0x78004668
	.word	0x7808E000
	.word	0xBC02B001
	.word	0x00004708
	.size sub_0800E008, .-sub_0800E008

@ ============================================================
@ sub_0800E05C   no stan match   ours 0x0800E05C (rom 0x00E05C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E05C
	.type sub_0800E05C, %function
sub_0800E05C:
	push	{lr}
	movs	r1, #0
	ldrb	r0, [r0, #1]
	cmp	r0, #0
	bne	.L0800E068
	movs	r1, #1
.L0800E068:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size sub_0800E05C, .-sub_0800E05C

@ ============================================================
@ sub_0800E070   no stan match   ours 0x0800E070 (rom 0x00E070)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E070
	.type sub_0800E070, %function
sub_0800E070:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #1]
	cmp	r0, #0
	bne	.L0800E07E
	movs	r0, #0
	b	.L0800E080
.L0800E07E:
	ldrb	r0, [r1, #1]
.L0800E080:
	pop	{r1}
	bx	r1
	.word	0xB082B510
	.word	0x1C0B1C02
	.word	0x28007850
	.word	0x2163D00B
	.word	0x78509100
	.word	0x900118C0
	.word	0x466CAB01
	.word	0xD9004281
	.word	0x68201C1C
	.word	0xB0027050
	.word	0xBC01BC10
	.word	0x00004700
	.size sub_0800E070, .-sub_0800E070

@ ============================================================
@ sub_0800E0B4   no stan match   ours 0x0800E0B4 (rom 0x00E0B4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E0B4
	.type sub_0800E0B4, %function
sub_0800E0B4:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r0, [r2, #1]
	cmp	r0, #0
	beq	.L0800E0CA
	cmp	r0, r1
	bhi	.L0800E0C6
	movs	r0, #0
	b	.L0800E0C8
.L0800E0C6:
	subs	r0, r0, r1
.L0800E0C8:
	strb	r0, [r2, #1]
.L0800E0CA:
	pop	{r0}
	bx	r0
	.word	0x70012167
	.word	0x00004770
	.word	0x47707001
	.size sub_0800E0B4, .-sub_0800E0B4

@ ============================================================
@ sub_0800E0DC   no stan match   ours 0x0800E0DC (rom 0x00E0DC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E0DC
	.type sub_0800E0DC, %function
sub_0800E0DC:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	str	r1, [sp]
	movs	r0, #0x67
	strb	r0, [r4]
	mov	r0, sp
	bl	sub_0800DC94
	adds	r3, r0, #0
	movs	r2, #0
	ldr	r1, [pc, #4]
	b	.L0800E108
	.word	0xFBAC0000
	.byte	0x0E
	.byte	0x08
.L0800E0FC:
	adds	r2, #1
	cmp	r2, #0x66
	bgt	.L0800E118
	lsls	r1, r2, #2
	ldr	r0, [pc, #0x1c]
	adds	r1, r1, r0
.L0800E108:
	ldr	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	blt	.L0800E0FC
	ldrb	r0, [r1, #2]
	cmp	r0, r3
	bne	.L0800E0FC
	strb	r2, [r4]
.L0800E118:
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080EFBAC
	.word	0xB081B510
	.word	0x46681C04
	.word	0x20677001
	.word	0x46687020
	.word	0xFEFCF7FF
	.word	0x22001C03
	.word	0xE0074900
	.word	0x080EFBAC
	.word	0x2A663201
	.word	0x0091DC0A
	.word	0x18094807
	.word	0x04006808
	.word	0xDAF52800
	.word	0x42987888
	.word	0x7022D1F2
	.word	0xB0011C20
	.word	0xBC02BC10
	.word	0x00004708
	.word	0x080EFBAC
	.word	0x47707800
	.size sub_0800E0DC, .-sub_0800E0DC

@ ============================================================
@ sub_0800E178   no stan match   ours 0x0800E178 (rom 0x00E178)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E178
	.type sub_0800E178, %function
sub_0800E178:
	push	{lr}
	ldrb	r1, [r0]
	movs	r0, #0
	cmp	r1, #0x66
	bhi	.L0800E184
	movs	r0, #1
.L0800E184:
	cmp	r0, #0
	bne	.L0800E18C
	movs	r0, #0
	b	.L0800E198
.L0800E18C:
	ldr	r0, [pc, #0xc]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldrh	r0, [r1]
	lsls	r0, r0, #0x11
	lsrs	r0, r0, #0x11
.L0800E198:
	pop	{r1}
	bx	r1
	.word	0x080EFBAC
	.word	0xB082B510
	.word	0x20007801
	.word	0xD8002966
	.word	0x28002001
	.word	0x0089D019
	.word	0x18094806
	.word	0x04006808
	.word	0xDB092800
	.word	0x46687889
	.word	0xFD60F7FF
	.word	0xF7FF4668
	.word	0xE00BFD65
	.word	0x080EFBAC
	.word	0x7889AC01
	.word	0xF7FF1C20
	.word	0x1C20FEA9
	.word	0xFEAAF7FF
	.word	0x4802E000
	.word	0xBC10B002
	.word	0x4708BC02
	.word	0x080E8AF8
	.word	0xB082B510
	.word	0x20007801
	.word	0xD8002966
	.word	0x28002001
	.word	0x0089D01B
	.word	0x18094806
	.word	0x04006808
	.word	0xDB092800
	.word	0x46687889
	.word	0xFD36F7FF
	.word	0xF7FF4668
	.word	0xE009FD4F
	.word	0x080EFBAC
	.word	0x7889AC01
	.word	0xF7FF1C20
	.word	0x1C20FE7F
	.word	0xFE96F7FF
	.word	0x0C000400
	.word	0x2000E000
	.word	0xBC10B002
	.word	0x4708BC02
	.word	0xB081B500
	.word	0x07888801
	.word	0xD1042800
	.word	0x46680889
	.word	0xFC58F7FF
	.word	0x4668E003
	.word	0xF7FF2151
	.word	0x4668FC53
	.word	0xB0017800
	.word	0x4708BC02
	.word	0x1C04B510
	.word	0x07888809
	.word	0x28010F80
	.word	0x0889D104
	.word	0xF7FF1C20
	.word	0xE003FD01
	.word	0x21AB1C20
	.word	0xFCFCF7FF
	.word	0xBC101C20
	.word	0x4708BC02
	.word	0xB081B500
	.word	0x07888801
	.word	0x28020F80
	.word	0x0889D104
	.word	0xF7FF4668
	.word	0xE003FE41
	.word	0x215F4668
	.word	0xFE3CF7FF
	.word	0x78004668
	.word	0xBC02B001
	.word	0x00004708
	.size sub_0800E178, .-sub_0800E178

@ ============================================================
@ sub_0800E2C4   no stan match   ours 0x0800E2C4 (rom 0x00E2C4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E2C4
	.type sub_0800E2C4, %function
sub_0800E2C4:
	push	{lr}
	adds	r1, r0, #0
	cmp	r1, #3
	bls	.L0800E2D4
	ldr	r0, [pc, #0]
	b	.L0800E2DC
	.word	0x080EFD60
.L0800E2D4:
	lsls	r0, r1, #1
	adds	r0, r0, r1
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
.L0800E2DC:
	pop	{r1}
	bx	r1
	.word	0x080EFD52
	.word	0x1C01B500
	.word	0xD9032906
	.word	0xE0054800
	.word	0x080EFD60
	.word	0x18400048
	.word	0x18404901
	.word	0x4708BC02
	.word	0x080EFD63
	.word	0x1C01B500
	.word	0x784A1C4B
	.word	0x0EC00650
	.word	0xD10A2800
	.word	0x06C08848
	.word	0x28050EC0
	.word	0x0790D805
	.word	0x0F802103
	.word	0x40083801
	.word	0x7818E002
	.word	0x0F800780
	.word	0x4708BC02
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB089B4E0
	.word	0x1C0D1C06
	.word	0x1C281C17
	.word	0xFFF2F0C4
	.word	0x2C0C1C04
	.word	0x240CD900
	.word	0x1C291C30
	.word	0xF0C41C22
	.word	0x1931FEF7
	.word	0x70082000
	.word	0x74302000
	.word	0x31201C31
	.word	0x70087838
	.word	0x24024669
	.word	0x4B4D880A
	.word	0x40101C18
	.word	0x80084320
	.word	0x784C2500
	.word	0x1C102203
	.word	0x70484020
	.word	0x1C18884C
	.word	0x80484020
	.word	0x400278C8
	.word	0x888870CA
	.word	0x808B4003
	.word	0x34241C34
	.word	0x22061C20
	.word	0xFED0F0C4
	.word	0x340871A5
	.word	0x1C372505
	.word	0x20463744
	.word	0x46821980
	.word	0x31471C31
	.word	0x1C339102
	.word	0x9303334B
	.word	0x1980204C
	.word	0x31094681
	.word	0x33069104
	.word	0x1C309305
	.word	0x90063054
	.word	0x9107310C
	.word	0x9308330F
	.word	0x42402001
	.word	0x1C204680
	.word	0xFD9AF000
	.word	0x3D013404
	.word	0xD1F84545
	.word	0x20107839
	.word	0x40084240
	.word	0x42492111
	.word	0x39104008
	.word	0x39204008
	.word	0x70384008
	.word	0x4A278839
	.word	0x40081C10
	.word	0x01DB2396
	.word	0x43081C19
	.word	0x6C708038
	.word	0x40084923
	.word	0x46506470
	.word	0x1C108801
	.word	0x46514008
	.word	0x9B028008
	.word	0x207F7819
	.word	0x70184008
	.word	0x21E06CB0
	.word	0x40080609
	.word	0x980364B0
	.word	0x231F7801
	.word	0x40081C18
	.word	0x70089903
	.word	0x78014648
	.word	0x42402080
	.word	0x46494008
	.word	0x88087008
	.word	0x800A4002
	.word	0x49126CF0
	.word	0x64F04008
	.word	0x88019804
	.word	0x40084810
	.word	0x80089904
	.word	0x78089905
	.word	0x700B4003
	.word	0xF0009806
	.word	0x9807FE61
	.word	0xFB8AF7FF
	.word	0xF0019808
	.word	0x1C30F85D
	.word	0xBC38B009
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4708BC02
	.word	0xFFFFFC00
	.word	0xFFFF807F
	.word	0xFF807FFF
	.word	0x00007FFF
	.word	0xFFFFE000
	.word	0x00004770
	.word	0x47703010
	.word	0x78003020
	.word	0x00004770
	.word	0x88003044
	.word	0x0E000440
	.word	0x00004770
	.word	0x02406C40
	.word	0x47700E40
	.size sub_0800E2C4, .-sub_0800E2C4

@ ============================================================
@ sub_0800E4E4   no stan match   ours 0x0800E4E4 (rom 0x00E4E4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E4E4
	.type sub_0800E4E4, %function
sub_0800E4E4:
	push	{lr}
	movs	r1, #0
	ldr	r0, [r0, #0x44]
	lsls	r0, r0, #9
	lsrs	r0, r0, #0x18
	cmp	r0, #0xc7
	bls	.L0800E4F4
	movs	r1, #1
.L0800E4F4:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.word	0x78013044
	.word	0x0F090709
	.word	0x18400088
	.word	0x30960040
	.word	0x00004770
	.word	0x78003044
	.word	0x0F000700
	.word	0x00004770
	.word	0x78003044
	.word	0x0FC006C0
	.word	0x00004770
	.word	0x312C0089
	.word	0x47701840
	.size sub_0800E4E4, .-sub_0800E4E4

@ ============================================================
@ sub_0800E530   no stan match   ours 0x0800E530 (rom 0x00E530)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E530
	.type sub_0800E530, %function
sub_0800E530:
	push	{r4, lr}
	sub	sp, #0x20
	adds	r4, r0, #0
	mov	r0, sp
	strb	r1, [r0]
	bl	sub_0800DB10
	cmp	r0, #0x28
	bls	.L0800E544
	b	.L0800E8F6
.L0800E544:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0800E554
	.word	0x0800E5F8
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E67A
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E6FA
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E77A
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E7F8
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E8F6
	.word	0x0800E876
	.word	0x30301C20
	.word	0xFCA6F000
	.word	0x28043801
	.word	0xE176D900
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x0800E618
	.word	0x0800E62C
	.word	0x0800E63C
	.word	0x0800E64C
	.word	0x0800E65C
	.word	0x0800E66A
	.word	0x3401466C
	.word	0x21011C20
	.word	0xFA6AF7FF
	.word	0xE15E7820
	.word	0x3402466C
	.word	0x21021C20
	.word	0xFA62F7FF
	.word	0xE1567820
	.word	0x3403466C
	.word	0x21031C20
	.word	0xFA5AF7FF
	.word	0xE14E7820
	.word	0x1C20AC01
	.word	0xF7FF2104
	.word	0x7820FA53
	.word	0x466CE147
	.word	0x1C203405
	.word	0xF7FF2107
	.word	0x7820FA4B
	.word	0x1C20E13F
	.word	0xF000302C
	.word	0x3801FC65
	.word	0xD9002804
	.word	0x0080E135
	.word	0x18404901
	.word	0x46876800
	.word	0x0800E698
	.word	0x0800E6AC
	.word	0x0800E6BC
	.word	0x0800E6CC
	.word	0x0800E6DA
	.word	0x0800E6EA
	.word	0x3406466C
	.word	0x21091C20
	.word	0xFA2AF7FF
	.word	0xE11E7820
	.word	0x3407466C
	.word	0x210A1C20
	.word	0xFA22F7FF
	.word	0xE1167820
	.word	0x1C20AC02
	.word	0xF7FF210B
	.word	0x7820FA1B
	.word	0x466CE10F
	.word	0x1C203409
	.word	0xF7FF210C
	.word	0x7820FA13
	.word	0x466CE107
	.word	0x1C20340A
	.word	0xF7FF210F
	.word	0x7820FA0B
	.word	0x1C20E0FF
	.word	0xF0003034
	.word	0x3801FC25
	.word	0xD9002804
	.word	0x0080E0F5
	.word	0x18404901
	.word	0x46876800
	.word	0x0800E718
	.word	0x0800E72C
	.word	0x0800E73C
	.word	0x0800E74A
	.word	0x0800E75A
	.word	0x0800E76A
	.word	0x340B466C
	.word	0x21111C20
	.word	0xF9EAF7FF
	.word	0xE0DE7820
	.word	0x1C20AC03
	.word	0xF7FF2112
	.word	0x7820F9E3
	.word	0x466CE0D7
	.word	0x1C20340D
	.word	0xF7FF2113
	.word	0x7820F9DB
	.word	0x466CE0CF
	.word	0x1C20340E
	.word	0xF7FF2114
	.word	0x7820F9D3
	.word	0x466CE0C7
	.word	0x1C20340F
	.word	0xF7FF2117
	.word	0x7820F9CB
	.word	0x1C20E0BF
	.word	0xF0003038
	.word	0x3801FBE5
	.word	0xD9002804
	.word	0x0080E0B5
	.word	0x18404901
	.word	0x46876800
	.word	0x0800E798
	.word	0x0800E7AC
	.word	0x0800E7BA
	.word	0x0800E7CA
	.word	0x0800E7DA
	.word	0x0800E7EA
	.word	0x1C20AC04
	.word	0xF7FF2119
	.word	0x7820F9AB
	.word	0x466CE09F
	.word	0x1C203411
	.word	0xF7FF211A
	.word	0x7820F9A3
	.word	0x466CE097
	.word	0x1C203412
	.word	0xF7FF211B
	.word	0x7820F99B
	.word	0x466CE08F
	.word	0x1C203413
	.word	0xF7FF211C
	.word	0x7820F993
	.word	0xAC05E087
	.word	0x211F1C20
	.word	0xF98CF7FF
	.word	0xE0807820
	.word	0x303C1C20
	.word	0xFBA6F000
	.word	0x28043801
	.word	0x0080D877
	.word	0x18404901
	.word	0x46876800
	.word	0x0800E814
	.word	0x0800E828
	.word	0x0800E838
	.word	0x0800E848
	.word	0x0800E858
	.word	0x0800E866
	.word	0x3415466C
	.word	0x21211C20
	.word	0xF96CF7FF
	.word	0xE0607820
	.word	0x3416466C
	.word	0x21221C20
	.word	0xF964F7FF
	.word	0xE0587820
	.word	0x3417466C
	.word	0x21231C20
	.word	0xF95CF7FF
	.word	0xE0507820
	.word	0x1C20AC06
	.word	0xF7FF2124
	.word	0x7820F955
	.word	0x466CE049
	.word	0x1C203419
	.word	0xF7FF2127
	.word	0x7820F94D
	.word	0x1C20E041
	.word	0xF0003040
	.word	0x3801FB67
	.word	0xD8382804
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x0800E894
	.word	0x0800E8A8
	.word	0x0800E8B8
	.word	0x0800E8C8
	.word	0x0800E8D6
	.word	0x0800E8E6
	.word	0x341A466C
	.word	0x21291C20
	.word	0xF92CF7FF
	.word	0xE0207820
	.word	0x341B466C
	.word	0x212A1C20
	.word	0xF924F7FF
	.word	0xE0187820
	.word	0x1C20AC07
	.word	0xF7FF212B
	.word	0x7820F91D
	.word	0x466CE011
	.word	0x1C20341D
	.word	0xF7FF212C
	.word	0x7820F915
	.word	0x466CE009
	.word	0x1C20341E
	.word	0xF7FF212F
	.word	0x7820F90D
	.byte	0x01
	.byte	0xE0
.L0800E8F6:
	mov	r0, sp
	ldrb	r0, [r0]
	add	sp, #0x20
	pop	{r4}
	pop	{r1}
	bx	r1
	.size sub_0800E530, .-sub_0800E530

@ ============================================================
@ sub_0800E904   no stan match   ours 0x0800E904 (rom 0x00E904)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E904
	.type sub_0800E904, %function
sub_0800E904:
	push	{r4, lr}
	adds	r2, r0, #0
	adds	r1, #0x24
	ldm	r1!, {r3, r4}
	stm	r2!, {r3, r4}
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x78003044
	.word	0x0FC00680
	.word	0x00004770
	.word	0x78003044
	.word	0x0FC00640
	.word	0x00004770
	.word	0x88003046
	.word	0x0E000440
	.word	0x00004770
	.word	0x31471C01
	.word	0x09D2780A
	.word	0x49026C80
	.word	0x00404008
	.word	0x47704310
	.word	0x1FFFFFFF
	.word	0x7800304C
	.word	0x0E400640
	.word	0x00004770
	.word	0x8800304C
	.word	0x0E000440
	.word	0x00004770
	.word	0x0BD26CC2
	.word	0x88003050
	.word	0x40084902
	.word	0x43100440
	.word	0x00004770
	.word	0x00001FFF
	.word	0x78003051
	.word	0x47700940
	.size sub_0800E904, .-sub_0800E904

@ ============================================================
@ sub_0800E988   no stan match   ours 0x0800E988 (rom 0x00E988)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E988
	.type sub_0800E988, %function
sub_0800E988:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r5, r1, #0
	adds	r0, r5, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L0800E99E
	movs	r4, #0xc
.L0800E99E:
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r1, sp
	adds	r0, r1, r4
	movs	r1, #0
	strb	r1, [r0]
	adds	r0, r6, #0
	adds	r0, #0x10
	mov	r1, sp
	bl	strcpy
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size sub_0800E988, .-sub_0800E988

@ ============================================================
@ sub_0800E9C4   no stan match   ours 0x0800E9C4 (rom 0x00E9C4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800E9C4
	.type sub_0800E9C4, %function
sub_0800E9C4:
	push	{r4, lr}
	sub	sp, #8
	adds	r3, r0, #0
	adds	r4, r3, #0
	adds	r4, #0x44
	ldrh	r2, [r4]
	lsls	r0, r2, #0x11
	lsrs	r0, r0, #0x18
	adds	r0, r0, r1
	cmp	r0, #0
	ble	.L0800EA04
	str	r0, [sp]
	adds	r0, r3, #0
	bl	sub_0800E4FC
	str	r0, [sp, #4]
	add	r2, sp, #4
	ldr	r1, [sp]
	mov	r3, sp
	cmp	r1, r0
	bls	.L0800E9F0
	adds	r3, r2, #0
.L0800E9F0:
	ldrb	r0, [r3]
	lsls	r0, r0, #7
	ldrh	r2, [r4]
	ldr	r1, [pc, #8]
	ands	r1, r2
	orrs	r1, r0
	strh	r1, [r4]
	b	.L0800EA0A
	.word	0xFFFF807F
.L0800EA04:
	ldr	r0, [pc, #0xc]
	ands	r0, r2
	strh	r0, [r4]
.L0800EA0A:
	add	sp, #8
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF807F
	.word	0x4249B500
	.word	0xFFD2F7FF
	.word	0x4700BC01
	.word	0x1C04B510
	.word	0xFD68F7FF
	.word	0x21FF3444
	.word	0x01C04008
	.word	0x49038822
	.word	0x43014011
	.word	0xBC108021
	.word	0x4700BC01
	.word	0xFFFF807F
	.word	0xB082B530
	.word	0x1C0B1C05
	.word	0xDD152B00
	.word	0x78003044
	.word	0x280006C0
	.word	0x005BDB00
	.word	0x02516C6A
	.word	0x18C90E09
	.word	0x20C89100
	.word	0xA8019001
	.word	0x1C14466B
	.word	0xD90029C8
	.word	0x78191C03
	.word	0xE00E03C9
	.word	0xDA102B00
	.word	0x6C69005B
	.word	0x0E020248
	.word	0x23004258
	.word	0x42821C0C
	.word	0x1A13D900
	.word	0x400320FF
	.word	0x480403D9
	.word	0x43084020
	.word	0xB0026468
	.word	0xBC01BC30
	.word	0x00004700
	.word	0xFF807FFF
	.word	0x4249B500
	.word	0xFFC6F7FF
	.word	0x4700BC01
	.word	0x4A026C41
	.word	0x64414011
	.word	0x00004770
	.word	0xFF807FFF
	.word	0x78013044
	.word	0x43112210
	.word	0x47707001
	.size sub_0800E9C4, .-sub_0800E9C4

@ ============================================================
@ sub_0800EADC   no stan match   ours 0x0800EADC (rom 0x00EADC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800EADC
	.type sub_0800EADC, %function
sub_0800EADC:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r3, r4, #0
	adds	r3, #0x44
	ldrb	r2, [r3]
	lsls	r0, r2, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #9
	bhi	.L0800EB06
	adds	r1, r0, #1
	movs	r0, #0xf
	ands	r1, r0
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	sub_0800E9C4
.L0800EB06:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x312C0089
	.word	0x47701840
	.word	0xC90C3024
	.word	0x4770C00C
	.size sub_0800EADC, .-sub_0800EADC

@ ============================================================
@ sub_0800EB1C   no stan match   ours 0x0800EB1C (rom 0x00EB1C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800EB1C
	.type sub_0800EB1C, %function
sub_0800EB1C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r0, #0x60
	bl	sub_0800F5E4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800EB52
	mov	r0, sp
	bl	sub_0800EFCC
	adds	r4, r6, #0
	adds	r4, #0x54
	adds	r0, r4, #0
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800EB68
	adds	r0, r4, #0
	bl	sub_0800F1E4
	cmp	r0, #1
	bgt	.L0800EB52
	cmp	r0, #0
	bge	.L0800EB56
.L0800EB52:
	movs	r0, #0
	b	.L0800EB9A
.L0800EB56:
	add	r0, sp, #4
	adds	r1, r4, #0
	bl	sub_0800F274
	ldr	r0, [sp, #4]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	sub_0800F370
.L0800EB68:
	movs	r5, #0
	adds	r7, r6, #0
	adds	r7, #0x60
	add	r6, sp, #4
.L0800EB70:
	ldr	r2, [sp]
	str	r2, [sp, #8]
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	sub_0800FD00
	ldr	r0, [sp, #4]
	str	r0, [sp]
	adds	r5, #1
	mov	r0, sp
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800EB70
	ldr	r1, [sp]
	str	r1, [sp, #4]
	adds	r0, r4, #0
	bl	sub_0800F3F8
	adds	r0, r5, #0
.L0800EB9A:
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800EB1C, .-sub_0800EB1C

@ ============================================================
@ sub_0800EBA4   no stan match   ours 0x0800EBA4 (rom 0x00EBA4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800EBA4
	.type sub_0800EBA4, %function
sub_0800EBA4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r0, #0x60
	bl	sub_0800F5E4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800EBDA
	mov	r0, sp
	bl	sub_0800EFCC
	adds	r4, r6, #0
	adds	r4, #0x54
	adds	r0, r4, #0
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800EBF0
	adds	r0, r4, #0
	bl	sub_0800F1E4
	cmp	r0, #1
	bgt	.L0800EBDA
	cmp	r0, #0
	bge	.L0800EBDE
.L0800EBDA:
	movs	r0, #0
	b	.L0800EC22
.L0800EBDE:
	add	r0, sp, #4
	adds	r1, r4, #0
	bl	sub_0800F274
	ldr	r0, [sp, #4]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	sub_0800F370
.L0800EBF0:
	movs	r5, #0
	adds	r7, r6, #0
	adds	r7, #0x60
	add	r6, sp, #4
.L0800EBF8:
	ldr	r2, [sp]
	str	r2, [sp, #8]
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	sub_0800FD18
	ldr	r0, [sp, #4]
	str	r0, [sp]
	adds	r5, #1
	mov	r0, sp
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800EBF8
	ldr	r1, [sp]
	str	r1, [sp, #4]
	adds	r0, r4, #0
	bl	sub_0800F3F8
	adds	r0, r5, #0
.L0800EC22:
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800EBA4, .-sub_0800EBA4

@ ============================================================
@ sub_0800EC2C   no stan match   ours 0x0800EC2C (rom 0x00EC2C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800EC2C
	.type sub_0800EC2C, %function
sub_0800EC2C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r4, r6, #0
	adds	r4, #0x60
	adds	r0, r4, #0
	bl	sub_0800F854
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800EC4A
	movs	r0, #0
	b	.L0800EC82
.L0800EC4A:
	movs	r7, #0
	mov	r8, r4
	add	r5, sp, #4
	adds	r4, r6, #0
	adds	r4, #0x5c
.L0800EC54:
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	memcpy
	mov	r0, sp
	mov	r1, r8
	adds	r2, r5, #0
	bl	sub_0800FE58
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	adds	r7, #1
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800EC54
	adds	r0, r7, #0
.L0800EC82:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800EC2C, .-sub_0800EC2C

@ ============================================================
@ sub_0800EC90   no stan match   ours 0x0800EC90 (rom 0x00EC90)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800EC90
	.type sub_0800EC90, %function
sub_0800EC90:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r4, r6, #0
	adds	r4, #0x60
	adds	r0, r4, #0
	bl	sub_0800F854
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800ECAE
	movs	r0, #0
	b	.L0800ECE6
.L0800ECAE:
	movs	r7, #0
	mov	r8, r4
	add	r5, sp, #4
	adds	r4, r6, #0
	adds	r4, #0x5c
.L0800ECB8:
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	memcpy
	mov	r0, sp
	mov	r1, r8
	adds	r2, r5, #0
	bl	sub_0800FE80
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	adds	r7, #1
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800ECB8
	adds	r0, r7, #0
.L0800ECE6:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x78013044
	.word	0x43112220
	.word	0x47707001
	.word	0x78013044
	.word	0x43112240
	.word	0x47707001
	.word	0x78023044
	.word	0x42492141
	.word	0x70014011
	.word	0x00004770
	.word	0x22FF3046
	.word	0x01C94011
	.word	0x4A028803
	.word	0x430A401A
	.word	0x47708002
	.word	0xFFFF807F
	.word	0x1C03B500
	.word	0x88003046
	.word	0x0E000440
	.word	0x2A001A42
	.word	0x2200DA01
	.word	0x2AFEE002
	.word	0x22FFDD00
	.word	0x20FF3346
	.word	0x01D24002
	.word	0x48038819
	.word	0x43104008
	.word	0xBC018018
	.word	0x00004700
	.word	0xFFFF807F
	.word	0xB081B570
	.word	0x30471C05
	.word	0x09D27802
	.word	0x49226CA8
	.word	0x00404008
	.word	0x49214310
	.word	0xD8394288
	.word	0x1C2C2600
	.word	0x1C20345C
	.word	0xFF40F7FE
	.word	0x28000600
	.word	0x1C20D109
	.word	0xFF28F7FE
	.word	0x70084669
	.word	0xF7FE4668
	.word	0x284CFEB3
	.word	0x1C28D008
	.word	0x214C3060
	.word	0xFDAAF000
	.word	0x42492101
	.word	0xD0004288
	.word	0x2E002601
	.word	0x2047D01A
	.word	0x46841940
	.word	0x09D87803
	.word	0x4C0C6CA9
	.word	0x00494021
	.word	0x31014301
	.word	0x400A2201
	.word	0x207F01D2
	.word	0x43104018
	.word	0x70104662
	.word	0x40210849
	.word	0x22E06CA8
	.word	0x40100612
	.word	0x64A84308
	.word	0xBC70B001
	.word	0x4700BC01
	.word	0x1FFFFFFF
	.word	0x3B9AC9FF
	.word	0x2500B570
	.word	0x344B1C04
	.word	0x09417820
	.word	0x014A3101
	.word	0x1C33261F
	.word	0x43134003
	.word	0x20077023
	.word	0x29044001
	.word	0x2501D900
	.word	0xD0012D00
	.word	0x70234033
	.word	0xBC701C28
	.word	0x4708BC02
	.word	0x1C03B510
	.word	0x21FF6C58
	.word	0x400803C9
	.word	0xD10F2800
	.word	0x344C1C1C
	.word	0x06507822
	.word	0x287E0E40
	.word	0x1C41D80F
	.word	0x4001207F
	.word	0x42402080
	.word	0x43084010
	.word	0xE0067020
	.word	0x324C1C1A
	.word	0x20807811
	.word	0x40084240
	.word	0x1C1C7010
	.word	0x78203451
	.word	0x28060940
	.word	0x1C18D80D
	.word	0xF0003060
	.word	0x2800FB93
	.word	0x7822D007
	.word	0x31010951
	.word	0x201F0149
	.word	0x43084010
	.word	0xBC107020
	.word	0x4700BC01
	.word	0x1C03B500
	.word	0x881A334C
	.word	0x0E000450
	.word	0xD3014288
	.word	0xE0072000
	.word	0x400120FF
	.word	0x480301C9
	.word	0x43084010
	.word	0x20018018
	.word	0x4708BC02
	.word	0xFFFF807F
	.word	0x1C03B570
	.word	0x0BE86CDD
	.word	0x34501C1C
	.word	0x4E0B8821
	.word	0x04494031
	.word	0x480A4301
	.word	0xD80C4281
	.word	0x03CA3101
	.word	0x40284808
	.word	0x64D84310
	.word	0x40310C49
	.word	0x48068822
	.word	0x43084010
	.word	0xBC708020
	.word	0x4700BC01
	.word	0x00001FFF
	.word	0x3B9AC9FF
	.word	0x00007FFF
	.word	0xFFFFE000
	.word	0x80012100
	.word	0x23087881
	.word	0x400B425B
	.word	0x68017083
	.word	0x0F490349
	.word	0x223900C9
	.word	0x401A4252
	.word	0x7082430A
	.word	0x00004770
	.word	0x47708800
	.word	0x03406800
	.word	0x47700F40
	.word	0x02886801
	.word	0x40410349
	.word	0x42480F49
	.word	0x0FC04308
	.word	0x00004770
	.size sub_0800EC90, .-sub_0800EC90

@ ============================================================
@ sub_0800EF68   no stan match   ours 0x0800EF68 (rom 0x00EF68)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800EF68
	.type sub_0800EF68, %function
sub_0800EF68:
	push	{r4, lr}
	sub	sp, #8
	adds	r4, r0, #0
	ldrh	r0, [r4]
	adds	r0, r0, r1
	str	r0, [sp]
	ldr	r1, [pc, #0x18]
	str	r1, [sp, #4]
	add	r2, sp, #4
	mov	r3, sp
	cmp	r0, r1
	bls	.L0800EF82
	adds	r3, r2, #0
.L0800EF82:
	ldr	r0, [r3]
	strh	r0, [r4]
	add	sp, #8
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.size sub_0800EF68, .-sub_0800EF68

@ ============================================================
@ sub_0800EF94   no stan match   ours 0x0800EF94 (rom 0x00EF94)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800EF94
	.type sub_0800EF94, %function
sub_0800EF94:
	push	{lr}
	adds	r3, r0, #0
	ldr	r0, [r3]
	lsls	r0, r0, #0xd
	lsrs	r0, r0, #0x1d
	cmp	r0, r1
	beq	.L0800EFB4
	movs	r0, #7
	ands	r1, r0
	lsls	r2, r1, #3
	ldrb	r1, [r3, #2]
	movs	r0, #0x39
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3, #2]
.L0800EFB4:
	pop	{r0}
	bx	r0
	.word	0x02926802
	.word	0x78830F52
	.word	0x42492108
	.word	0x43114019
	.word	0x47707081
	.word	0x21027802
	.word	0x40114249
	.word	0x42522203
	.word	0x70014011
	.word	0x704121AB
	.word	0x00004770
	.size sub_0800EF94, .-sub_0800EF94

@ ============================================================
@ sub_0800EFE4   no stan match   ours 0x0800EFE4 (rom 0x00EFE4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800EFE4
	.type sub_0800EFE4, %function
sub_0800EFE4:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	str	r1, [sp]
	ldrb	r1, [r4]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #3
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r4]
	mov	r0, sp
	bl	sub_0800DC94
	strb	r0, [r4, #1]
	mov	r0, sp
	bl	sub_0800DD4C
	strb	r0, [r4, #2]
	mov	r0, sp
	bl	sub_0800DD6C
	strb	r0, [r4, #3]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size sub_0800EFE4, .-sub_0800EFE4

@ ============================================================
@ sub_0800F020   no stan match   ours 0x0800F020 (rom 0x00F020)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F020
	.type sub_0800F020, %function
sub_0800F020:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	mov	r0, sp
	strb	r1, [r0]
	ldrb	r0, [r4]
	movs	r1, #1
	orrs	r0, r1
	movs	r1, #3
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r4]
	mov	r0, sp
	bl	sub_0800DF34
	strb	r0, [r4, #1]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size sub_0800F020, .-sub_0800F020

@ ============================================================
@ sub_0800F04C   no stan match   ours 0x0800F04C (rom 0x00F04C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F04C
	.type sub_0800F04C, %function
sub_0800F04C:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1f
	lsrs	r0, r0, #0x1f
	cmp	r0, #0
	beq	.L0800F062
	cmp	r0, #1
	beq	.L0800F06C
	movs	r0, #1
	b	.L0800F078
.L0800F062:
	movs	r2, #0
	ldrb	r0, [r1, #1]
	cmp	r0, #0xaa
	bls	.L0800F076
	b	.L0800F074
.L0800F06C:
	movs	r2, #0
	ldrb	r0, [r1, #1]
	cmp	r0, #0x5e
	bls	.L0800F076
.L0800F074:
	movs	r2, #1
.L0800F076:
	adds	r0, r2, #0
.L0800F078:
	pop	{r1}
	bx	r1
	.word	0x07C07800
	.word	0x47700FC0
	.size sub_0800F04C, .-sub_0800F04C

@ ============================================================
@ sub_0800F084   no stan match   ours 0x0800F084 (rom 0x00F084)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F084
	.type sub_0800F084, %function
sub_0800F084:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L0800F0B6
	ldrb	r1, [r4, #1]
	mov	r0, sp
	bl	sub_0800DC88
	movs	r1, #2
	ldrsb	r1, [r4, r1]
	movs	r2, #3
	ldrsb	r2, [r4, r2]
	mov	r0, sp
	bl	sub_0800DDEC
	adds	r0, r5, #0
	mov	r1, sp
	movs	r2, #3
	bl	memcpy
	b	.L0800F0BE
.L0800F0B6:
	adds	r0, r5, #0
	movs	r1, #0xab
	bl	sub_0800DC88
.L0800F0BE:
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xB081B510
	.word	0x78081C01
	.word	0x280007C0
	.word	0x4668D106
	.word	0xF7FE215F
	.word	0x4668FF29
	.word	0xE0067800
	.word	0x3401466C
	.word	0x1C207849
	.word	0xFF20F7FE
	.word	0xB0017820
	.word	0xBC02BC10
	.word	0x00004708
	.word	0x07807800
	.word	0x47700FC0
	.size sub_0800F084, .-sub_0800F084

@ ============================================================
@ sub_0800F104   no stan match   ours 0x0800F104 (rom 0x00F104)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F104
	.type sub_0800F104, %function
sub_0800F104:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	movs	r3, #0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1f
	lsrs	r0, r0, #0x1f
	cmp	r0, #0
	beq	.L0800F11C
	cmp	r0, #1
	beq	.L0800F120
	b	.L0800F132
.L0800F11C:
	movs	r3, #1
	b	.L0800F132
.L0800F120:
	ldrb	r1, [r4, #1]
	mov	r0, sp
	bl	sub_0800DF30
	mov	r0, sp
	bl	sub_0800DF90
	lsls	r0, r0, #0x18
	lsrs	r3, r0, #0x18
.L0800F132:
	movs	r0, #1
	ands	r0, r3
	lsls	r0, r0, #1
	ldrb	r2, [r4]
	movs	r1, #3
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r4]
	adds	r0, r3, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x21087802
	.word	0x40114249
	.word	0x43112205
	.word	0x42522209
	.word	0x70014011
	.word	0x80414901
	.word	0x00004770
	.word	0x0000FFFF
	.size sub_0800F104, .-sub_0800F104

@ ============================================================
@ sub_0800F170   no stan match   ours 0x0800F170 (rom 0x00F170)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F170
	.type sub_0800F170, %function
sub_0800F170:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r0, [r2]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	cmp	r0, #5
	bhi	.L0800F1A4
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0800F18C
	.word	0x0800F1A8
	.word	0x0800F1B2
	.word	0x0800F1CA
	.word	0x0800F1BC
	.word	0x0800F1CA
	.word	0x0800F1CE
.L0800F1A4:
	movs	r0, #1
	b	.L0800F1DC
	.word	0x78902100
	.word	0xD90A28AA
	.word	0x2100E008
	.word	0x285E7890
	.word	0xE003D905
	.word	0x78902100
	.word	0xD9002807
	.word	0x1C082101
	.word	0x2000E008
	.word	0x2300E006
	.word	0x48038851
	.word	0xD1004281
	.word	0x1C182301
.L0800F1DC:
	pop	{r1}
	bx	r1
	.word	0x0000FFFF
	.word	0x07407800
	.word	0x47700F40
	.size sub_0800F170, .-sub_0800F170

@ ============================================================
@ sub_0800F1EC   no stan match   ours 0x0800F1EC (rom 0x00F1EC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F1EC
	.type sub_0800F1EC, %function
sub_0800F1EC:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bne	.L0800F224
	ldrb	r0, [r4, #2]
	cmp	r0, #0xaa
	bhi	.L0800F224
	adds	r1, r0, #0
	mov	r0, sp
	bl	sub_0800DC88
	movs	r1, #3
	ldrsb	r1, [r4, r1]
	movs	r2, #4
	ldrsb	r2, [r4, r2]
	mov	r0, sp
	bl	sub_0800DDEC
	adds	r0, r5, #0
	mov	r1, sp
	movs	r2, #3
	bl	memcpy
	b	.L0800F22C
.L0800F224:
	adds	r0, r5, #0
	movs	r1, #0xab
	bl	sub_0800DC88
.L0800F22C:
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800F1EC, .-sub_0800F1EC

@ ============================================================
@ sub_0800F238   no stan match   ours 0x0800F238 (rom 0x00F238)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F238
	.type sub_0800F238, %function
sub_0800F238:
	push	{r4, lr}
	sub	sp, #4
	adds	r1, r0, #0
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	cmp	r0, #1
	bne	.L0800F25C
	ldrb	r0, [r1, #2]
	cmp	r0, #0x5e
	bhi	.L0800F25C
	adds	r1, r0, #0
	mov	r0, sp
	bl	sub_0800DF30
	mov	r0, sp
	ldrb	r0, [r0]
	b	.L0800F26A
.L0800F25C:
	mov	r4, sp
	adds	r4, #1
	adds	r0, r4, #0
	movs	r1, #0x5f
	bl	sub_0800DF30
	ldrb	r0, [r4]
.L0800F26A:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size sub_0800F238, .-sub_0800F238

@ ============================================================
@ sub_0800F274   no stan match   ours 0x0800F274 (rom 0x00F274)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F274
	.type sub_0800F274, %function
sub_0800F274:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r5, r1, #0
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bne	.L0800F2DE
	ldrb	r0, [r5, #2]
	cmp	r0, #0xaa
	bhi	.L0800F2DE
	adds	r1, r0, #0
	mov	r0, sp
	bl	sub_0800DC88
	movs	r1, #3
	ldrsb	r1, [r5, r1]
	movs	r2, #4
	ldrsb	r2, [r5, r2]
	mov	r0, sp
	bl	sub_0800DDEC
	add	r7, sp, #4
	add	r4, sp, #8
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #3
	bl	memcpy
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #9
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0xa
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r7, #0
	bl	sub_0800EFE4
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0800F2D8
	adds	r0, r7, #0
	bl	sub_0800F104
.L0800F2D8:
	ldr	r0, [sp, #4]
	str	r0, [r6]
	b	.L0800F31A
.L0800F2DE:
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	cmp	r0, #1
	bne	.L0800F314
	ldrb	r0, [r5, #2]
	cmp	r0, #0x5e
	bhi	.L0800F314
	add	r4, sp, #0xc
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800DF30
	ldrb	r1, [r4]
	mov	r0, sp
	bl	sub_0800F020
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0800F30E
	mov	r0, sp
	bl	sub_0800F104
.L0800F30E:
	ldr	r0, [sp]
	str	r0, [r6]
	b	.L0800F31A
.L0800F314:
	adds	r0, r6, #0
	bl	sub_0800EFCC
.L0800F31A:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x1C01B500
	.word	0x07407808
	.word	0x28030F40
	.word	0x7888D102
	.word	0xD9012807
	.word	0x42402001
	.word	0x4708BC02
	.word	0x1C02B500
	.word	0x07407810
	.word	0x28050F40
	.word	0x8851D108
	.word	0x42814802
	.word	0x1C08D804
	.word	0x0000E004
	.word	0x0000FFFE
	.word	0x42402001
	.word	0x4708BC02
	.word	0x07007800
	.word	0x47700FC0
	.word	0x21087802
	.word	0x40114249
	.word	0x43112205
	.word	0x42522209
	.word	0x70014011
	.word	0x80414901
	.word	0x00004770
	.word	0x0000FFFF
	.size sub_0800F274, .-sub_0800F274

@ ============================================================
@ sub_0800F390   no stan match   ours 0x0800F390 (rom 0x00F390)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F390
	.type sub_0800F390, %function
sub_0800F390:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	str	r1, [sp]
	ldrb	r1, [r4]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #9
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r4]
	mov	r0, sp
	bl	sub_0800DC94
	strb	r0, [r4, #2]
	mov	r0, sp
	bl	sub_0800DD4C
	strb	r0, [r4, #3]
	mov	r0, sp
	bl	sub_0800DD6C
	strb	r0, [r4, #4]
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xB081B510
	.word	0x46681C04
	.word	0x78217001
	.word	0x42402008
	.word	0x21014008
	.word	0x21094308
	.word	0x40084249
	.word	0x46687020
	.word	0xFDA4F7FE
	.word	0xB00170A0
	.word	0xBC01BC10
	.word	0x00004700
	.size sub_0800F390, .-sub_0800F390

@ ============================================================
@ sub_0800F3F8   no stan match   ours 0x0800F3F8 (rom 0x00F3F8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F3F8
	.type sub_0800F3F8, %function
sub_0800F3F8:
	push	{r4, r5, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	str	r1, [sp]
	mov	r0, sp
	bl	sub_0800F07C
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L0800F41C
	cmp	r4, #1
	beq	.L0800F462
	ldrb	r1, [r5]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r5]
	b	.L0800F498
.L0800F41C:
	ldrb	r1, [r5]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r5]
	mov	r0, sp
	bl	sub_0800F0FC
	movs	r1, #1
	ands	r1, r0
	lsls	r1, r1, #3
	ldrb	r2, [r5]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r5]
	add	r4, sp, #4
	adds	r0, r4, #0
	mov	r1, sp
	bl	sub_0800F084
	adds	r0, r4, #0
	bl	sub_0800DC94
	strb	r0, [r5, #2]
	adds	r0, r4, #0
	bl	sub_0800DD4C
	strb	r0, [r5, #3]
	adds	r0, r4, #0
	bl	sub_0800DD6C
	strb	r0, [r5, #4]
	b	.L0800F498
.L0800F462:
	ldrb	r1, [r5]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r5]
	mov	r0, sp
	bl	sub_0800F0FC
	ands	r4, r0
	lsls	r2, r4, #3
	ldrb	r1, [r5]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sp
	bl	sub_0800F0C8
	adds	r1, r0, #0
	add	r0, sp, #8
	strb	r1, [r0]
	bl	sub_0800DF34
	strb	r0, [r5, #2]
.L0800F498:
	add	sp, #0xc
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x21087802
	.word	0x40114249
	.word	0x43112202
	.word	0x42522209
	.word	0x70014011
	.word	0x00004770
	.word	0x21087802
	.word	0x40114249
	.word	0x43112204
	.word	0x42522209
	.word	0x70014011
	.word	0x00004770
	.word	0x0E090609
	.word	0x22087803
	.word	0x401A4252
	.word	0x431A2303
	.word	0x425B2309
	.word	0x7002401A
	.word	0x40112207
	.word	0x47707081
	.word	0x22087803
	.word	0x401A4252
	.word	0x431A2305
	.word	0x425B2309
	.word	0x7002401A
	.word	0x47708041
	.size sub_0800F3F8, .-sub_0800F3F8

@ ============================================================
@ sub_0800F508   no stan match   ours 0x0800F508 (rom 0x00F508)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F508
	.type sub_0800F508, %function
sub_0800F508:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	movs	r3, #0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	cmp	r0, #0
	beq	.L0800F520
	cmp	r0, #1
	beq	.L0800F524
	b	.L0800F536
.L0800F520:
	movs	r3, #1
	b	.L0800F536
.L0800F524:
	ldrb	r1, [r4, #2]
	mov	r0, sp
	bl	sub_0800DF30
	mov	r0, sp
	bl	sub_0800DF90
	lsls	r0, r0, #0x18
	lsrs	r3, r0, #0x18
.L0800F536:
	movs	r0, #1
	ands	r0, r3
	lsls	r0, r0, #3
	ldrb	r2, [r4]
	movs	r1, #9
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r4]
	adds	r0, r3, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size sub_0800F508, .-sub_0800F508

@ ============================================================
@ sub_0800F554   no stan match   ours 0x0800F554 (rom 0x00F554)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F554
	.type sub_0800F554, %function
sub_0800F554:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r0, sp
	bl	sub_0800EFCC
	mov	r2, sp
	movs	r0, #0
	adds	r1, r6, #0
	stm	r1!, {r0}
	movs	r4, #2
	add	r3, sp, #4
.L0800F56C:
	cmp	r1, #0
	beq	.L0800F574
	ldr	r0, [r2]
	str	r0, [r1]
.L0800F574:
	subs	r4, #1
	adds	r1, #4
	cmp	r4, #0
	bne	.L0800F56C
	movs	r0, #2
	str	r0, [r6]
	adds	r0, r3, #0
	bl	sub_0800DBA8
	adds	r7, r6, #0
	adds	r7, #0x24
	str	r4, [r6, #0x24]
	movs	r5, #2
	adds	r4, r6, #0
	adds	r4, #0x28
.L0800F592:
	cmp	r4, #0
	beq	.L0800F5A0
	adds	r0, r4, #0
	add	r1, sp, #4
	movs	r2, #2
	bl	memcpy
.L0800F5A0:
	subs	r5, #1
	adds	r4, #2
	cmp	r5, #0
	bne	.L0800F592
	movs	r0, #2
	str	r0, [r7]
	adds	r0, r6, #0
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800F554, .-sub_0800F554

@ ============================================================
@ sub_0800F5B8   no stan match   ours 0x0800F5B8 (rom 0x00F5B8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F5B8
	.type sub_0800F5B8, %function
sub_0800F5B8:
	push	{lr}
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, #1
	bls	.L0800F5C6
	cmp	r0, #3
	bhi	.L0800F5CA
.L0800F5C6:
	movs	r0, #0
	b	.L0800F5D4
.L0800F5CA:
	cmp	r1, #7
	bls	.L0800F5D2
	movs	r0, #2
	b	.L0800F5D4
.L0800F5D2:
	movs	r0, #1
.L0800F5D4:
	pop	{r1}
	bx	r1
	.word	0x47706800
	.word	0x31040089
	.word	0x47701840
	.size sub_0800F5B8, .-sub_0800F5B8

@ ============================================================
@ sub_0800F5E4   no stan match   ours 0x0800F5E4 (rom 0x00F5E4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F5E4
	.type sub_0800F5E4, %function
sub_0800F5E4:
	push	{r4, r5, lr}
	ldr	r1, [r0]
	lsls	r1, r1, #2
	adds	r1, #4
	adds	r5, r0, r1
	adds	r4, r0, #4
	cmp	r4, r5
	beq	.L0800F60A
.L0800F5F4:
	adds	r0, r4, #0
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800F604
	movs	r0, #0
	b	.L0800F60C
.L0800F604:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0800F5F4
.L0800F60A:
	movs	r0, #1
.L0800F60C:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800F5E4, .-sub_0800F5E4

@ ============================================================
@ sub_0800F614   no stan match   ours 0x0800F614 (rom 0x00F614)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F614
	.type sub_0800F614, %function
sub_0800F614:
	push	{r4, r5, r6, lr}
	movs	r6, #0
	ldr	r1, [r0]
	lsls	r1, r1, #2
	adds	r1, #4
	adds	r5, r0, r1
	adds	r4, r0, #4
	cmp	r4, r5
	beq	.L0800F63E
.L0800F626:
	adds	r0, r4, #0
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800F636
	adds	r0, r6, #0
	b	.L0800F642
.L0800F636:
	adds	r4, #4
	adds	r6, #1
	cmp	r4, r5
	bne	.L0800F626
.L0800F63E:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800F642:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xB084B510
	.word	0xCA021C02
	.word	0x92011E4C
	.word	0x31040089
	.word	0x90031840
	.word	0x1F10E00B
	.word	0xFCF4F7FF
	.word	0x28000600
	.word	0x1C20D001
	.word	0x9803E00D
	.word	0x90033804
	.word	0x9A033C01
	.word	0x21009801
	.word	0xD1004282
	.word	0x29002101
	.word	0x2001D0EB
	.word	0xB0044240
	.word	0xBC02BC10
	.word	0x00004708
	.size sub_0800F614, .-sub_0800F614

@ ============================================================
@ sub_0800F694   no stan match   ours 0x0800F694 (rom 0x00F694)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F694
	.type sub_0800F694, %function
sub_0800F694:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r7, r1, #0
	movs	r6, #0
	ldr	r1, [r0]
	lsls	r1, r1, #2
	adds	r1, #4
	adds	r5, r0, r1
	adds	r4, r0, #4
	cmp	r4, r5
	beq	.L0800F6E6
.L0800F6AA:
	adds	r0, r4, #0
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800F6DE
	adds	r0, r4, #0
	bl	sub_0800F07C
	cmp	r0, #0
	bne	.L0800F6DE
	mov	r0, sp
	adds	r1, r4, #0
	bl	sub_0800F084
	mov	r0, sp
	bl	sub_0800DC94
	movs	r1, #0
	cmp	r0, r7
	bne	.L0800F6D6
	movs	r1, #1
.L0800F6D6:
	cmp	r1, #0
	beq	.L0800F6DE
	adds	r0, r6, #0
	b	.L0800F6EA
.L0800F6DE:
	adds	r4, #4
	adds	r6, #1
	cmp	r4, r5
	bne	.L0800F6AA
.L0800F6E6:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800F6EA:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800F694, .-sub_0800F694

@ ============================================================
@ sub_0800F6F4   no stan match   ours 0x0800F6F4 (rom 0x00F6F4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F6F4
	.type sub_0800F6F4, %function
sub_0800F6F4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	mov	r8, r1
	movs	r6, #0
	ldr	r1, [r0]
	lsls	r1, r1, #2
	adds	r1, #4
	adds	r5, r0, r1
	adds	r4, r0, #4
	cmp	r4, r5
	beq	.L0800F74C
	mov	r7, sp
.L0800F710:
	adds	r0, r4, #0
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800F744
	adds	r0, r4, #0
	bl	sub_0800F07C
	cmp	r0, #1
	bne	.L0800F744
	adds	r0, r4, #0
	bl	sub_0800F0C8
	strb	r0, [r7]
	mov	r0, sp
	bl	sub_0800DF34
	movs	r1, #0
	cmp	r0, r8
	bne	.L0800F73C
	movs	r1, #1
.L0800F73C:
	cmp	r1, #0
	beq	.L0800F744
	adds	r0, r6, #0
	b	.L0800F750
.L0800F744:
	adds	r4, #4
	adds	r6, #1
	cmp	r4, r5
	bne	.L0800F710
.L0800F74C:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800F750:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x2600B570
	.word	0x00896801
	.word	0x18453104
	.word	0x42AC1D04
	.word	0x1C20D009
	.word	0xFC6CF7FF
	.word	0x28000600
	.word	0x3601D000
	.word	0x42AC3404
	.word	0x1C30D1F5
	.word	0xBC02BC70
	.word	0x00004708
	.size sub_0800F6F4, .-sub_0800F6F4

@ ============================================================
@ sub_0800F78C   no stan match   ours 0x0800F78C (rom 0x00F78C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F78C
	.type sub_0800F78C, %function
sub_0800F78C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r7, r1, #0
	movs	r6, #0
	ldr	r1, [r0]
	lsls	r1, r1, #2
	adds	r1, #4
	adds	r5, r0, r1
	adds	r4, r0, #4
	cmp	r4, r5
	beq	.L0800F7DA
.L0800F7A2:
	adds	r0, r4, #0
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800F7D4
	adds	r0, r4, #0
	bl	sub_0800F07C
	cmp	r0, #0
	bne	.L0800F7D4
	mov	r0, sp
	adds	r1, r4, #0
	bl	sub_0800F084
	mov	r0, sp
	bl	sub_0800DC94
	movs	r1, #0
	cmp	r0, r7
	bne	.L0800F7CE
	movs	r1, #1
.L0800F7CE:
	cmp	r1, #0
	beq	.L0800F7D4
	adds	r6, #1
.L0800F7D4:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0800F7A2
.L0800F7DA:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x4647B5F0
	.word	0xB081B480
	.word	0x26004688
	.word	0x00896801
	.word	0x18453104
	.word	0x42AC1D04
	.word	0x466FD01C
	.word	0xF7FF1C20
	.word	0x0600FC23
	.word	0xD1122800
	.word	0xF7FF1C20
	.word	0x2801FC35
	.word	0x1C20D10D
	.word	0xFC56F7FF
	.word	0x46687038
	.word	0xFB88F7FE
	.word	0x45402100
	.word	0x2101D100
	.word	0xD0002900
	.word	0x34043601
	.word	0xD1E342AC
	.word	0xB0011C30
	.word	0x4698BC08
	.word	0xBC02BCF0
	.word	0x00004708
	.word	0x00481C02
	.word	0x30281880
	.word	0x00004770
	.size sub_0800F78C, .-sub_0800F78C

@ ============================================================
@ sub_0800F854   no stan match   ours 0x0800F854 (rom 0x00F854)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F854
	.type sub_0800F854, %function
sub_0800F854:
	push	{r4, r5, lr}
	ldr	r1, [r0, #0x24]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	adds	r5, r1, #0
	adds	r5, #0x28
	adds	r4, r0, #0
	adds	r4, #0x28
	cmp	r4, r5
	beq	.L0800F87E
.L0800F868:
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800F878
	movs	r0, #0
	b	.L0800F880
.L0800F878:
	adds	r4, #2
	cmp	r4, r5
	bne	.L0800F868
.L0800F87E:
	movs	r0, #1
.L0800F880:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0800F854, .-sub_0800F854

@ ============================================================
@ sub_0800F888   no stan match   ours 0x0800F888 (rom 0x00F888)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F888
	.type sub_0800F888, %function
sub_0800F888:
	push	{r4, r5, r6, lr}
	movs	r6, #0
	ldr	r1, [r0, #0x24]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	adds	r5, r1, #0
	adds	r5, #0x28
	adds	r4, r0, #0
	adds	r4, #0x28
	cmp	r4, r5
	beq	.L0800F8B6
.L0800F89E:
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800F8AE
	adds	r0, r6, #0
	b	.L0800F8BA
.L0800F8AE:
	adds	r4, #2
	adds	r6, #1
	cmp	r4, r5
	bne	.L0800F89E
.L0800F8B6:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0800F8BA:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xB084B510
	.word	0x1E4C6A41
	.word	0x32281C02
	.word	0x00499201
	.word	0x31281809
	.word	0xE00B9103
	.word	0xF7FE1E90
	.word	0x0600F99B
	.word	0xD0012800
	.word	0xE00D1C20
	.word	0x38029803
	.word	0x3C019003
	.word	0x98019A03
	.word	0x42822100
	.word	0x2101D100
	.word	0xD0EB2900
	.word	0x42402001
	.word	0xBC10B004
	.word	0x4708BC02
	.word	0x4647B5F0
	.word	0xB081B480
	.word	0x26004688
	.word	0x00496A41
	.word	0x1C0D1809
	.word	0x1C043528
	.word	0x42AC3428
	.word	0x466FD019
	.word	0xF7FE1C20
	.word	0x0600F971
	.word	0xD10E2800
	.word	0xF7FE1C20
	.word	0x7038F959
	.word	0xF7FE4668
	.word	0x2100F8E5
	.word	0xD1004540
	.word	0x29002101
	.word	0x1C30D001
	.word	0x3402E005
	.word	0x42AC3601
	.word	0x2001D1E6
	.word	0xB0014240
	.word	0x4698BC08
	.word	0xBC02BCF0
	.word	0x00004708
	.size sub_0800F888, .-sub_0800F888

@ ============================================================
@ sub_0800F970   no stan match   ours 0x0800F970 (rom 0x00F970)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F970
	.type sub_0800F970, %function
sub_0800F970:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	mov	r8, r1
	movs	r5, #0
	ldr	r1, [r0, #0x24]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	adds	r6, r1, #0
	adds	r6, #0x28
	adds	r4, r0, #0
	adds	r4, #0x28
	cmp	r4, r6
	beq	.L0800F9CC
	mov	r7, sp
.L0800F990:
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800F9A0
	adds	r5, #0x63
	b	.L0800F9C6
.L0800F9A0:
	adds	r0, r4, #0
	bl	sub_0800DBF0
	strb	r0, [r7]
	mov	r0, sp
	bl	sub_0800DB10
	movs	r1, #0
	cmp	r0, r8
	bne	.L0800F9B6
	movs	r1, #1
.L0800F9B6:
	cmp	r1, #0
	beq	.L0800F9C6
	adds	r0, r4, #0
	bl	sub_0800DC28
	adds	r1, r5, #0
	adds	r1, #0x63
	subs	r5, r1, r0
.L0800F9C6:
	adds	r4, #2
	cmp	r4, r6
	bne	.L0800F990
.L0800F9CC:
	adds	r0, r5, #0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800F970, .-sub_0800F970

@ ============================================================
@ sub_0800F9DC   no stan match   ours 0x0800F9DC (rom 0x00F9DC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800F9DC
	.type sub_0800F9DC, %function
sub_0800F9DC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	mov	r8, r1
	movs	r6, #0
	ldr	r1, [r0, #0x24]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	adds	r5, r1, #0
	adds	r5, #0x28
	adds	r4, r0, #0
	adds	r4, #0x28
	cmp	r4, r5
	beq	.L0800FA30
	mov	r7, sp
.L0800F9FC:
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800FA2A
	adds	r0, r4, #0
	bl	sub_0800DBF0
	strb	r0, [r7]
	mov	r0, sp
	bl	sub_0800DB10
	movs	r1, #0
	cmp	r0, r8
	bne	.L0800FA1E
	movs	r1, #1
.L0800FA1E:
	cmp	r1, #0
	beq	.L0800FA2A
	adds	r0, r4, #0
	bl	sub_0800DC28
	adds	r6, r6, r0
.L0800FA2A:
	adds	r4, #2
	cmp	r4, r5
	bne	.L0800F9FC
.L0800FA30:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_0800F9DC, .-sub_0800F9DC

@ ============================================================
@ sub_0800FA40   no stan match   ours 0x0800FA40 (rom 0x00FA40)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800FA40
	.type sub_0800FA40, %function
sub_0800FA40:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r5, r0, #0
	bl	sub_0800F5B8
	cmp	r0, #1
	bls	.L0800FA58
	b	.L0800FCAA
.L0800FA58:
	adds	r0, #1
	movs	r1, #2
	mov	sl, r1
	mov	r2, sl
	lsls	r2, r0
	mov	sl, r2
	mov	r0, sp
	bl	sub_0800EFCC
	mov	r8, sp
	ldr	r2, [r5]
	cmp	sl, r2
	bhs	.L0800FAA0
	adds	r1, r5, #4
	mov	r3, sl
	lsls	r0, r3, #2
	adds	r1, r1, r0
	lsls	r0, r2, #2
	adds	r0, #4
	adds	r0, r5, r0
	adds	r3, r0, #0
	adds	r2, r1, #0
	movs	r4, #0x24
	adds	r4, r4, r5
	mov	sb, r4
	ldr	r4, [r5]
	cmp	r2, r3
	beq	.L0800FA96
.L0800FA90:
	adds	r2, #4
	cmp	r2, r3
	bne	.L0800FA90
.L0800FA96:
	subs	r0, r0, r1
	asrs	r0, r0, #2
	subs	r0, r4, r0
	str	r0, [r5]
	b	.L0800FB70
.L0800FAA0:
	mov	r6, sl
	subs	r4, r6, r2
	lsls	r0, r2, #2
	adds	r0, #4
	adds	r7, r5, r0
	movs	r0, #0x24
	adds	r0, r0, r5
	mov	sb, r0
	cmp	r4, #0
	beq	.L0800FB70
	movs	r0, #8
	subs	r0, r0, r2
	cmp	r0, r4
	blo	.L0800FB70
	adds	r0, r5, #4
	subs	r0, r7, r0
	asrs	r0, r0, #2
	subs	r2, r2, r0
	mov	ip, r2
	adds	r3, r7, #0
	cmp	ip, r4
	bls	.L0800FB1C
	lsls	r0, r4, #2
	subs	r6, r3, r0
	adds	r2, r6, #0
	adds	r1, r3, #0
	cmp	r6, r3
	beq	.L0800FAE8
.L0800FAD8:
	cmp	r1, #0
	beq	.L0800FAE0
	ldr	r0, [r2]
	str	r0, [r1]
.L0800FAE0:
	adds	r2, #4
	adds	r1, #4
	cmp	r2, r3
	bne	.L0800FAD8
.L0800FAE8:
	ldr	r0, [r5]
	adds	r0, r0, r4
	str	r0, [r5]
	adds	r2, r6, #0
	subs	r0, r2, r7
	asrs	r1, r0, #2
	cmp	r1, #0
	ble	.L0800FB06
.L0800FAF8:
	subs	r3, #4
	subs	r2, #4
	ldr	r0, [r2]
	str	r0, [r3]
	subs	r1, #1
	cmp	r1, #0
	bgt	.L0800FAF8
.L0800FB06:
	adds	r2, r7, #0
	adds	r0, r4, #0
	cmp	r0, #0
	beq	.L0800FB70
	mov	r3, r8
	ldr	r1, [r3]
.L0800FB12:
	stm	r2!, {r1}
	subs	r0, #1
	cmp	r0, #0
	bne	.L0800FB12
	b	.L0800FB70
.L0800FB1C:
	mov	r6, ip
	subs	r4, r4, r6
	adds	r2, r4, #0
	adds	r1, r3, #0
	cmp	r4, #0
	beq	.L0800FB3A
.L0800FB28:
	cmp	r1, #0
	beq	.L0800FB32
	mov	r6, r8
	ldr	r0, [r6]
	str	r0, [r1]
.L0800FB32:
	subs	r2, #1
	adds	r1, #4
	cmp	r2, #0
	bne	.L0800FB28
.L0800FB3A:
	ldr	r0, [r5]
	adds	r0, r0, r4
	str	r0, [r5]
	lsls	r0, r4, #2
	adds	r2, r7, #0
	adds	r1, r0, r3
	cmp	r7, r3
	beq	.L0800FB5A
.L0800FB4A:
	cmp	r1, #0
	beq	.L0800FB52
	ldr	r0, [r2]
	str	r0, [r1]
.L0800FB52:
	adds	r2, #4
	adds	r1, #4
	cmp	r2, r3
	bne	.L0800FB4A
.L0800FB5A:
	ldr	r0, [r5]
	add	r0, ip
	str	r0, [r5]
	adds	r0, r7, #0
	cmp	r0, r3
	beq	.L0800FB70
	mov	r2, r8
	ldr	r1, [r2]
.L0800FB6A:
	stm	r0!, {r1}
	cmp	r0, r3
	bne	.L0800FB6A
.L0800FB70:
	mov	r0, sp
	bl	sub_0800DBA8
	mov	r3, sp
	str	r3, [sp, #4]
	ldr	r2, [r5, #0x24]
	cmp	sl, r2
	bhs	.L0800FBAE
	adds	r1, r5, #0
	adds	r1, #0x28
	mov	r4, sl
	lsls	r0, r4, #1
	adds	r1, r1, r0
	lsls	r0, r2, #1
	adds	r0, #4
	add	r0, sb
	adds	r3, r0, #0
	adds	r2, r1, #0
	mov	r5, sb
	ldr	r4, [r5]
	cmp	r2, r3
	beq	.L0800FBA2
.L0800FB9C:
	adds	r2, #2
	cmp	r2, r3
	bne	.L0800FB9C
.L0800FBA2:
	subs	r0, r0, r1
	asrs	r0, r0, #1
	subs	r0, r4, r0
	mov	r6, sb
	str	r0, [r6]
	b	.L0800FCAA
.L0800FBAE:
	mov	r0, sl
	subs	r7, r0, r2
	lsls	r0, r2, #1
	adds	r0, #4
	add	r0, sb
	mov	sl, r0
	cmp	r7, #0
	beq	.L0800FCAA
	movs	r0, #8
	subs	r0, r0, r2
	cmp	r0, r7
	blo	.L0800FCAA
	adds	r0, r5, #0
	adds	r0, #0x28
	mov	r1, sl
	subs	r0, r1, r0
	asrs	r0, r0, #1
	subs	r2, r2, r0
	mov	r8, r2
	mov	r6, sl
	cmp	r8, r7
	bls	.L0800FC42
	lsls	r0, r7, #1
	subs	r0, r6, r0
	mov	r8, r0
	mov	r5, r8
	adds	r4, r6, #0
	cmp	r8, r6
	beq	.L0800FBFE
.L0800FBE8:
	cmp	r4, #0
	beq	.L0800FBF6
	adds	r0, r4, #0
	adds	r1, r5, #0
	movs	r2, #2
	bl	memcpy
.L0800FBF6:
	adds	r5, #2
	adds	r4, #2
	cmp	r5, r6
	bne	.L0800FBE8
.L0800FBFE:
	mov	r2, sb
	ldr	r0, [r2]
	adds	r0, r0, r7
	str	r0, [r2]
	mov	r5, r8
	mov	r3, sl
	subs	r0, r5, r3
	asrs	r4, r0, #1
	cmp	r4, #0
	ble	.L0800FC26
.L0800FC12:
	subs	r6, #2
	subs	r5, #2
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r2, #2
	bl	memcpy
	subs	r4, #1
	cmp	r4, #0
	bgt	.L0800FC12
.L0800FC26:
	mov	r5, sl
	adds	r4, r7, #0
	cmp	r4, #0
	beq	.L0800FCAA
.L0800FC2E:
	adds	r0, r5, #0
	ldr	r1, [sp, #4]
	movs	r2, #2
	bl	memcpy
	subs	r4, #1
	adds	r5, #2
	cmp	r4, #0
	bne	.L0800FC2E
	b	.L0800FCAA
.L0800FC42:
	mov	r4, r8
	subs	r7, r7, r4
	adds	r5, r7, #0
	adds	r4, r6, #0
	cmp	r7, #0
	beq	.L0800FC64
.L0800FC4E:
	cmp	r4, #0
	beq	.L0800FC5C
	adds	r0, r4, #0
	ldr	r1, [sp, #4]
	movs	r2, #2
	bl	memcpy
.L0800FC5C:
	subs	r5, #1
	adds	r4, #2
	cmp	r5, #0
	bne	.L0800FC4E
.L0800FC64:
	mov	r5, sb
	ldr	r0, [r5]
	adds	r0, r0, r7
	str	r0, [r5]
	lsls	r0, r7, #1
	mov	r5, sl
	adds	r4, r0, r6
	cmp	sl, r6
	beq	.L0800FC8C
.L0800FC76:
	cmp	r4, #0
	beq	.L0800FC84
	adds	r0, r4, #0
	adds	r1, r5, #0
	movs	r2, #2
	bl	memcpy
.L0800FC84:
	adds	r5, #2
	adds	r4, #2
	cmp	r5, r6
	bne	.L0800FC76
.L0800FC8C:
	mov	r1, sb
	ldr	r0, [r1]
	add	r0, r8
	str	r0, [r1]
	mov	r4, sl
	cmp	r4, r6
	beq	.L0800FCAA
.L0800FC9A:
	adds	r0, r4, #0
	ldr	r1, [sp, #4]
	movs	r2, #2
	bl	memcpy
	adds	r4, #2
	cmp	r4, r6
	bne	.L0800FC9A
.L0800FCAA:
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x31040089
	.word	0x47701840
	.size sub_0800FA40, .-sub_0800FA40

@ ============================================================
@ sub_0800FCC4   no stan match   ours 0x0800FCC4 (rom 0x00FCC4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800FCC4
	.type sub_0800FCC4, %function
sub_0800FCC4:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	lsls	r2, r2, #2
	adds	r2, #4
	adds	r4, r1, r2
	adds	r0, r4, #0
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800FCF0
	ldr	r0, [r4]
	str	r0, [sp]
	add	r0, sp, #4
	bl	sub_0800EFCC
	ldr	r0, [sp, #4]
	str	r0, [r4]
	ldr	r0, [sp]
	str	r0, [r5]
	b	.L0800FCF6
.L0800FCF0:
	adds	r0, r5, #0
	bl	sub_0800EFCC
.L0800FCF6:
	adds	r0, r5, #0
	add	sp, #8
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xB082B510
	.word	0x92001C04
	.word	0xF0C79201
	.word	0x1C20FBD3
	.word	0xBC10B002
	.word	0x4708BC02
	.word	0xB082B510
	.word	0x92001C04
	.word	0xF0C79201
	.word	0x1C20FBE9
	.word	0xBC10B002
	.word	0x4708BC02
	.word	0x4647B5F0
	.word	0xB082B480
	.word	0x46881C03
	.word	0x29AA1C15
	.word	0x6818DC28
	.word	0x30040080
	.word	0x1D1C181F
	.word	0xD0212D00
	.word	0xD01F42BC
	.word	0x1C20AE01
	.word	0xF978F7FF
	.word	0x28000600
	.word	0x1C30D013
	.word	0xF7FD4641
	.word	0x7831FF8F
	.word	0x30054668
	.word	0x02127802
	.word	0x3001430A
	.word	0x04097801
	.word	0x46684311
	.word	0xF930F7FF
	.word	0x60209800
	.word	0x34043D01
	.word	0xD0012D00
	.word	0xD1E042BC
	.word	0xB0021C28
	.word	0x4698BC08
	.word	0xBC02BCF0
	.word	0x00004708
	.size sub_0800FCC4, .-sub_0800FCC4

@ ============================================================
@ sub_0800FDA4   no stan match   ours 0x0800FDA4 (rom 0x00FDA4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800FDA4
	.type sub_0800FDA4, %function
sub_0800FDA4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r3, r0, #0
	adds	r7, r1, #0
	adds	r5, r2, #0
	cmp	r7, #0x5e
	bgt	.L0800FDEC
	ldr	r0, [r3]
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r6, r3, r0
	adds	r4, r3, #4
	b	.L0800FDE4
.L0800FDBE:
	adds	r0, r4, #0
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0800FDE2
	add	r0, sp, #4
	adds	r1, r7, #0
	bl	sub_0800DF30
	add	r0, sp, #4
	ldrb	r1, [r0]
	mov	r0, sp
	bl	sub_0800F020
	ldr	r0, [sp]
	str	r0, [r4]
	subs	r5, #1
.L0800FDE2:
	adds	r4, #4
.L0800FDE4:
	cmp	r5, #0
	beq	.L0800FDEC
	cmp	r4, r6
	bne	.L0800FDBE
.L0800FDEC:
	adds	r0, r5, #0
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00481C02
	.word	0x30281880
	.word	0x00004770
	.size sub_0800FDA4, .-sub_0800FDA4

@ ============================================================
@ sub_0800FE04   no stan match   ours 0x0800FE04 (rom 0x00FE04)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800FE04
	.type sub_0800FE04, %function
sub_0800FE04:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r0, #0
	lsls	r2, r2, #1
	adds	r2, r2, r1
	adds	r5, r2, #0
	adds	r5, #0x28
	adds	r0, r5, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0800FE46
	mov	r0, sp
	adds	r1, r5, #0
	movs	r2, #2
	bl	memcpy
	add	r4, sp, #4
	adds	r0, r4, #0
	bl	sub_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	memcpy
	adds	r0, r6, #0
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	b	.L0800FE4C
.L0800FE46:
	adds	r0, r6, #0
	bl	sub_0800DBA8
.L0800FE4C:
	adds	r0, r6, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size sub_0800FE04, .-sub_0800FE04

@ ============================================================
@ sub_0800FE58   no stan match   ours 0x0800FE58 (rom 0x00FE58)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800FE58
	.type sub_0800FE58, %function
sub_0800FE58:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r1, r2, #0
	mov	r0, sp
	movs	r2, #2
	bl	memcpy
	adds	r5, #0x24
	adds	r0, r4, #0
	adds	r1, r5, #0
	mov	r2, sp
	bl	sub_080D7540
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xB081B530
	.word	0x1C0D1C04
	.word	0x46681C11
	.word	0xF0C32202
	.word	0x3524F95D
	.word	0x1C291C20
	.word	0xF0C7466A
	.word	0x1C20FB87
	.word	0xBC30B001
	.word	0x4708BC02
	.word	0xB085B5F0
	.word	0x1C0E1C03
	.word	0x2E509201
	.word	0x1C10DD01
	.word	0x6A58E053
	.word	0x18C00040
	.word	0x37281C07
	.word	0x35281C1D
	.word	0x28009801
	.word	0x42BDD049
	.word	0x1C28D047
	.word	0xFE9EF7FD
	.word	0x28000600
	.word	0x2063D018
	.word	0xA9029002
	.word	0xAC019801
	.word	0xD9002863
	.word	0x68241C0C
	.word	0x1C31A803
	.word	0xFE0AF7FD
	.word	0x7801A803
	.word	0x1C224668
	.word	0xFE5EF7FD
	.word	0x46691C28
	.word	0xF0C32202
	.word	0xE01FF91F
	.word	0xF7FD1C28
	.word	0x4669FE6D
	.word	0x7008310D
	.word	0xF7FD1C08
	.word	0x2100FDF7
	.word	0xD10042B0
	.word	0x29002101
	.word	0x1C28D013
	.word	0xFE7AF7FD
	.word	0x1A092163
	.word	0xAA049104
	.word	0xAC019801
	.word	0xD9004288
	.word	0x68241C14
	.word	0x1C211C28
	.word	0xFE76F7FD
	.word	0x1B009801
	.word	0x35029001
	.word	0x28009801
	.word	0x42BDD001
	.word	0xB005D1B7
	.word	0xBC02BCF0
	.word	0x00004708
	.size sub_0800FE58, .-sub_0800FE58
