@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x08040000 - 0x08050000
@  file offset: 0x040000 - 0x050000
@  functions : 44
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_080451F8  @ ROM 0x0451F8  (82 bytes, 33 ins)  [Stan: func_08045584 @ 08045584]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080451F8
	.type func_080451F8, %function
func_080451F8:
	push	{r4, r5, lr}
	lsls	r2, r2, #0x18
	lsrs	r5, r2, #0x18
	movs	r2, #0xd4
	lsls	r2, r2, #2
	adds	r0, r0, r2
	ldr	r0, [r0]
	ldr	r2, [pc, #0x24]
	adds	r0, r0, r2
	bl	func_080A02B0
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08045242
	cmp	r5, #0
	bne	.L08045230
	adds	r0, r4, #0
	bl	func_0809DED4
	cmp	r0, #5
	bne	.L08045242
	adds	r0, r4, #0
	bl	func_0809DEDC
	b	.L08045244
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L08045230:
	adds	r0, r4, #0
	bl	func_0809DEE4
	cmp	r0, #4
	bne	.L08045242
	adds	r0, r4, #0
	bl	func_0809DEEC
	b	.L08045244
.L08045242:
	movs	r0, #0
.L08045244:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080451F8, .-func_080451F8

@ ------------------------------------------------------------
@ func_0804524C  @ ROM 0x04524C  (96 bytes, 39 ins)  [Stan: func_080455D8 @ 080455D8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804524C
	.type func_0804524C, %function
func_0804524C:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r2, #0
	adds	r7, r3, #0
	add	r2, sp, #0x14
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldrb	r5, [r2]
	movs	r2, #0xd4
	lsls	r2, r2, #2
	adds	r4, r0, r2
	ldr	r0, [r4]
	ldr	r2, [pc, #0x10]
	adds	r0, r0, r2
	bl	func_0809C0CC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08045278
	movs	r0, #1
	b	.L080452A6
	.word	0x0000214C
.L08045278:
	ldr	r0, [r4]
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	adds	r1, r6, #0
	bl	func_080A02B0
	cmp	r0, #0
	beq	.L080452A0
	cmp	r5, #0
	bne	.L08045298
	bl	func_0809DED4
	b	.L0804529C
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L08045298:
	bl	func_0809DEE4
.L0804529C:
	cmp	r0, r7
	bhs	.L080452A4
.L080452A0:
	movs	r0, #0
	b	.L080452A6
.L080452A4:
	movs	r0, #2
.L080452A6:
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0804524C, .-func_0804524C

@ ------------------------------------------------------------
@ func_080452AC  @ ROM 0x0452AC  (1152 bytes, 551 ins)  [Stan: func_08045638 @ 08045638]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080452AC
	.type func_080452AC, %function
func_080452AC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	mov	sl, r0
	adds	r5, r3, #0
	ldr	r0, [sp, #0x3c]
	mov	sb, r0
	add	r0, sp, #0x40
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	mov	r8, r1
	ldrb	r6, [r0]
	movs	r0, #0xd4
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r0, [r0]
	ldr	r1, [pc, #0x24]
	adds	r7, r0, r1
	ldr	r1, [pc, #0x24]
	adds	r0, r0, r1
	adds	r1, r2, #0
	bl	func_080A02B0
	adds	r4, r0, #0
	cmp	r4, #0
	bne	.L080452E8
	b	.L0804571C
.L080452E8:
	cmp	r5, #1
	beq	.L08045320
	cmp	r5, #1
	bgt	.L08045300
	cmp	r5, #0
	beq	.L08045306
	b	.L0804571C
	.word	0x214C0000
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L08045300:
	cmp	r5, #2
	beq	.L08045354
	b	.L0804571C
.L08045306:
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0809C0CC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08045316
	b	.L0804571C
.L08045316:
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0809C0E8
	b	.L0804571C
.L08045320:
	cmp	r6, #0
	bne	.L0804532C
	adds	r0, r4, #0
	bl	func_0809DED4
	b	.L08045332
.L0804532C:
	adds	r0, r4, #0
	bl	func_0809DEE4
.L08045332:
	cmp	r0, sb
	blo	.L08045338
	b	.L0804571C
.L08045338:
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0809C0E4
	b	.L0804571C
.L08045342:
	cmp	r6, #0
	bne	.L0804534E
	adds	r0, r4, #0
	bl	func_0809DF30
	b	.L08045354
.L0804534E:
	adds	r0, r4, #0
	bl	func_0809DF58
.L08045354:
	cmp	r6, #0
	bne	.L08045360
	adds	r0, r4, #0
	bl	func_0809DED4
	b	.L08045366
.L08045360:
	adds	r0, r4, #0
	bl	func_0809DEE4
.L08045366:
	cmp	r0, sb
	blo	.L08045342
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0809C0CC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08045380
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0809C0E8
.L08045380:
	cmp	r6, #0
	beq	.L08045386
	b	.L0804571C
.L08045386:
	adds	r0, r4, #0
	bl	func_0809DED4
	cmp	r0, #5
	beq	.L08045392
	b	.L0804571C
.L08045392:
	movs	r0, #0xd4
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r5, [r0]
	ldrb	r4, [r5, #0x11]
	movs	r2, #0
	lsls	r0, r4, #0x19
	lsrs	r0, r0, #0x1b
	adds	r3, r0, #7
	cmp	r3, #0x1d
	bls	.L080453AC
	movs	r2, #1
	subs	r3, #0x1e
.L080453AC:
	lsls	r0, r4, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r1, #4
	rsbs	r1, r1, #0
	adds	r0, r0, r2
	movs	r2, #3
	ands	r0, r2
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #0x1f
	ands	r3, r0
	lsls	r2, r3, #2
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r1, r0
	orrs	r1, r2
	mov	r2, sp
	adds	r2, #2
	strb	r1, [r2]
	ldrb	r3, [r5, #0x10]
	mov	r0, sp
	strb	r3, [r0]
	ldrb	r0, [r5, #0x11]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	adds	r7, r2, #0
	cmp	r0, #3
	bne	.L08045420
	ldrb	r0, [r7]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bne	.L08045420
	mov	r4, sp
	lsls	r0, r3, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r2, r0, #1
	cmp	r2, #6
	bls	.L08045410
	movs	r2, #0
	lsls	r0, r3, #0x18
	lsrs	r0, r0, #0x1b
	cmp	r0, #0x1c
	bhi	.L08045410
	adds	r0, #1
	lsls	r0, r0, #3
	movs	r1, #7
	ands	r1, r3
	orrs	r1, r0
	mov	r0, sp
	strb	r1, [r0]
.L08045410:
	movs	r0, #7
	ands	r2, r0
	ldrb	r1, [r4]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
.L08045420:
	movs	r4, #0xd4
	lsls	r4, r4, #2
	add	r4, sl
	ldr	r0, [r4]
	ldr	r5, [pc, #0x300]
	adds	r6, r0, r5
	adds	r0, r6, #0
	bl	func_0809FEC8
	adds	r5, r0, #0
	cmp	r5, #0
	beq	.L080454FA
	ldr	r0, [r4]
	ldr	r1, [pc, #0x2f4]
	adds	r0, r0, r1
	bl	func_0800E4C8
	mov	r2, sp
	adds	r2, #1
	strb	r0, [r2]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_0809F8AC
	movs	r3, #0
	ldrb	r4, [r7]
	movs	r1, #0x7f
	adds	r2, r1, #0
	ands	r2, r4
	ands	r1, r0
	cmp	r2, r1
	bne	.L08045462
	movs	r3, #1
.L08045462:
	cmp	r3, #0
	beq	.L080454FA
	lsls	r0, r4, #0x1e
	lsrs	r5, r0, #0x1e
	lsls	r0, r4, #0x19
	lsrs	r2, r0, #0x1b
	adds	r2, #1
	cmp	r2, #0x1e
	bne	.L080454A2
	movs	r3, #3
	movs	r2, #4
	rsbs	r2, r2, #0
	adds	r0, r2, #0
	mov	r6, sp
	ldrb	r6, [r6, #0xc]
	ands	r0, r6
	orrs	r0, r5
	lsls	r1, r0, #0x1e
	lsrs	r1, r1, #0x1e
	adds	r1, #1
	ands	r1, r3
	ands	r0, r2
	orrs	r0, r1
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	ands	r0, r3
	ands	r2, r4
	orrs	r2, r0
	mov	r0, sp
	adds	r0, #2
	strb	r2, [r0]
	movs	r2, #0
.L080454A2:
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r1, [r7]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	mov	r1, sp
	adds	r1, #2
	strb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r5, #3
	bne	.L080454FA
	cmp	r0, #0
	bne	.L080454FA
	mov	r4, sp
	mov	r0, sp
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r2, r0, #1
	cmp	r2, #6
	bls	.L080454EA
	movs	r2, #0
	lsrs	r0, r3, #3
	cmp	r0, #0x1c
	bhi	.L080454EA
	adds	r0, #1
	lsls	r0, r0, #3
	movs	r1, #7
	ands	r1, r3
	orrs	r1, r0
	mov	r0, sp
	strb	r1, [r0]
.L080454EA:
	movs	r0, #7
	ands	r2, r0
	ldrb	r1, [r4]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
.L080454FA:
	movs	r0, #0xd4
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r0, [r0]
	ldr	r1, [pc, #0x22c]
	adds	r0, r0, r1
	bl	func_0800E4C8
	movs	r3, #0
	ldrb	r4, [r7]
	movs	r1, #0x7f
	adds	r2, r1, #0
	ands	r2, r4
	ands	r1, r0
	cmp	r2, r1
	bne	.L0804551C
	movs	r3, #1
.L0804551C:
	cmp	r3, #0
	beq	.L080455B4
	lsls	r0, r4, #0x1e
	lsrs	r5, r0, #0x1e
	lsls	r0, r4, #0x19
	lsrs	r2, r0, #0x1b
	adds	r2, #1
	cmp	r2, #0x1e
	bne	.L0804555C
	movs	r3, #3
	movs	r2, #4
	rsbs	r2, r2, #0
	adds	r0, r2, #0
	mov	r6, sp
	ldrb	r6, [r6, #0x10]
	ands	r0, r6
	orrs	r0, r5
	lsls	r1, r0, #0x1e
	lsrs	r1, r1, #0x1e
	adds	r1, #1
	ands	r1, r3
	ands	r0, r2
	orrs	r0, r1
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	ands	r0, r3
	ands	r2, r4
	orrs	r2, r0
	mov	r0, sp
	adds	r0, #2
	strb	r2, [r0]
	movs	r2, #0
.L0804555C:
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r1, [r7]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	mov	r1, sp
	adds	r1, #2
	strb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r5, #3
	bne	.L080455B4
	cmp	r0, #0
	bne	.L080455B4
	mov	r4, sp
	mov	r0, sp
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r2, r0, #1
	cmp	r2, #6
	bls	.L080455A4
	movs	r2, #0
	lsrs	r0, r3, #3
	cmp	r0, #0x1c
	bhi	.L080455A4
	adds	r0, #1
	lsls	r0, r0, #3
	movs	r1, #7
	ands	r1, r3
	orrs	r1, r0
	mov	r0, sp
	strb	r1, [r0]
.L080455A4:
	movs	r0, #7
	ands	r2, r0
	ldrb	r1, [r4]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
.L080455B4:
	adds	r0, r7, #0
	bl	func_080AD5EC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0804565A
	ldrb	r4, [r7]
	lsls	r0, r4, #0x1e
	lsrs	r1, r0, #0x1e
	mov	r8, r1
	lsls	r0, r4, #0x19
	lsrs	r2, r0, #0x1b
	adds	r2, #1
	cmp	r2, #0x1e
	bne	.L08045600
	movs	r3, #3
	movs	r2, #4
	rsbs	r2, r2, #0
	adds	r0, r2, #0
	mov	r5, sp
	ldrb	r5, [r5, #0x14]
	ands	r0, r5
	orrs	r0, r1
	lsls	r1, r0, #0x1e
	lsrs	r1, r1, #0x1e
	adds	r1, #1
	ands	r1, r3
	ands	r0, r2
	orrs	r0, r1
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	ands	r0, r3
	ands	r2, r4
	orrs	r2, r0
	mov	r0, sp
	adds	r0, #2
	strb	r2, [r0]
	movs	r2, #0
.L08045600:
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r1, [r7]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	mov	r1, sp
	adds	r1, #2
	strb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	mov	r6, r8
	cmp	r6, #3
	bne	.L0804565A
	cmp	r0, #0
	bne	.L0804565A
	mov	r4, sp
	mov	r0, sp
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r2, r0, #1
	cmp	r2, #6
	bls	.L0804564A
	movs	r2, #0
	lsrs	r0, r3, #3
	cmp	r0, #0x1c
	bhi	.L0804564A
	adds	r0, #1
	lsls	r0, r0, #3
	movs	r1, #7
	ands	r1, r3
	orrs	r1, r0
	mov	r0, sp
	strb	r1, [r0]
.L0804564A:
	movs	r0, #7
	ands	r2, r0
	ldrb	r1, [r4]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
.L0804565A:
	adds	r0, r7, #0
	bl	func_080AD5EC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08045700
	ldrb	r4, [r7]
	lsls	r0, r4, #0x1e
	lsrs	r1, r0, #0x1e
	mov	r8, r1
	lsls	r0, r4, #0x19
	lsrs	r2, r0, #0x1b
	adds	r2, #1
	cmp	r2, #0x1e
	bne	.L080456A6
	movs	r3, #3
	movs	r2, #4
	rsbs	r2, r2, #0
	adds	r0, r2, #0
	mov	r5, sp
	ldrb	r5, [r5, #0x18]
	ands	r0, r5
	orrs	r0, r1
	lsls	r1, r0, #0x1e
	lsrs	r1, r1, #0x1e
	adds	r1, #1
	ands	r1, r3
	ands	r0, r2
	orrs	r0, r1
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	ands	r0, r3
	ands	r2, r4
	orrs	r2, r0
	mov	r0, sp
	adds	r0, #2
	strb	r2, [r0]
	movs	r2, #0
.L080456A6:
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r1, [r7]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	mov	r1, sp
	adds	r1, #2
	strb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	mov	r6, r8
	cmp	r6, #3
	bne	.L08045700
	cmp	r0, #0
	bne	.L08045700
	mov	r4, sp
	mov	r0, sp
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r2, r0, #1
	cmp	r2, #6
	bls	.L080456F0
	movs	r2, #0
	lsrs	r0, r3, #3
	cmp	r0, #0x1c
	bhi	.L080456F0
	adds	r0, #1
	lsls	r0, r0, #3
	movs	r1, #7
	ands	r1, r3
	orrs	r1, r0
	mov	r0, sp
	strb	r1, [r0]
.L080456F0:
	movs	r0, #7
	ands	r2, r0
	ldrb	r1, [r4]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
.L08045700:
	movs	r0, #0xd4
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r0, [r0]
	ldr	r1, [pc, #0x20]
	adds	r0, r0, r1
	add	r1, sp, #4
	mov	r2, sp
	ldrb	r2, [r2]
	strb	r2, [r1]
	ldrb	r2, [r7]
	strb	r2, [r1, #1]
	bl	func_080A0EB0
.L0804571C:
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001CD4
	.word	0x00001BD8
	.size func_080452AC, .-func_080452AC

@ ------------------------------------------------------------
@ func_08045734  @ ROM 0x045734  (32 bytes, 15 ins)  [Stan: func_0804590C @ 0804590C]
@   refs: 0x0804575C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08045734
	.type func_08045734, %function
func_08045734:
	push	{r4, r5, lr}
	mov	r5, r8
	push	{r5}
	sub	sp, #0xc
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	cmp	r1, r0
	bls	.L08045748
	bl	func_08048E14
.L08045748:
	lsls	r0, r1, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000024D
	.word	0x0804575C
	.word	0x08046094
	.word	0x080460BE
	.word	0x080460CC
	.word	0x080460D8
	.word	0x080460E6
	.word	0x080460F8
	.word	0x0804613A
	.word	0x08046148
	.word	0x08046156
	.word	0x08046170
	.word	0x08046188
	.word	0x080461A0
	.word	0x080461B8
	.word	0x080461D0
	.word	0x08046236
	.word	0x0804624C
	.word	0x08046262
	.word	0x08046278
	.word	0x08046286
	.word	0x08046294
	.word	0x080462A2
	.word	0x080462B6
	.word	0x080462D6
	.word	0x08046362
	.word	0x080462EA
	.word	0x080462FE
	.word	0x08046312
	.word	0x08046326
	.word	0x0804633A
	.word	0x0804634E
	.word	0x08046416
	.word	0x0804648C
	.word	0x08046376
	.word	0x0804638A
	.word	0x0804639E
	.word	0x080463B2
	.word	0x080463C6
	.word	0x080463DA
	.word	0x080463EE
	.word	0x08046402
	.word	0x080461E8
	.word	0x080461FA
	.word	0x08046210
	.word	0x08046226
	.word	0x0804642A
	.word	0x08046474
	.word	0x080464BC
	.word	0x080464E0
	.word	0x08046508
	.word	0x0804652C
	.word	0x080465A2
	.word	0x0804660C
	.word	0x08046628
	.word	0x08046648
	.word	0x08046550
	.word	0x08046556
	.word	0x0804655C
	.word	0x08046562
	.word	0x08046568
	.word	0x0804656E
	.word	0x0804657C
	.word	0x08046582
	.word	0x08046588
	.word	0x0804658E
	.word	0x08046594
	.word	0x08046444
	.word	0x0804645C
	.word	0x08046660
	.word	0x08046670
	.word	0x0804668E
	.word	0x080466C0
	.word	0x080466CE
	.word	0x08046AC0
	.word	0x080466DC
	.word	0x080466EA
	.word	0x080466F8
	.word	0x08046706
	.word	0x08046A5C
	.word	0x08046714
	.word	0x08046722
	.word	0x08046730
	.word	0x08046AD4
	.word	0x0804673E
	.word	0x08046AE8
	.word	0x0804674C
	.word	0x0804675A
	.word	0x08046A70
	.word	0x08046768
	.word	0x08046776
	.word	0x08046AFC
	.word	0x08046784
	.word	0x08046B10
	.word	0x08046792
	.word	0x08046B24
	.word	0x080467A0
	.word	0x080467AE
	.word	0x08046A84
	.word	0x080467BC
	.word	0x080467CA
	.word	0x08046B38
	.word	0x080467D8
	.word	0x080467E6
	.word	0x080467F4
	.word	0x08046802
	.word	0x08046A98
	.word	0x08046810
	.word	0x0804681C
	.word	0x08046828
	.word	0x08046B4C
	.word	0x08046834
	.word	0x08046840
	.word	0x0804684C
	.word	0x08046AAC
	.word	0x08046884
	.word	0x08046892
	.word	0x080468A0
	.word	0x080468AE
	.word	0x080468BC
	.word	0x080468CA
	.word	0x080468D8
	.word	0x08046B60
	.word	0x08046BC4
	.word	0x080468E6
	.word	0x080468F4
	.word	0x08046902
	.word	0x08046910
	.word	0x0804691E
	.word	0x0804692C
	.word	0x08046B74
	.word	0x08046BD8
	.word	0x0804693A
	.word	0x08046948
	.word	0x08046956
	.word	0x08046964
	.word	0x08046972
	.word	0x08046980
	.word	0x08046B88
	.word	0x08046BEC
	.word	0x0804698E
	.word	0x0804699C
	.word	0x080469AA
	.word	0x080469B8
	.word	0x080469C6
	.word	0x080469D4
	.word	0x08046B9C
	.word	0x08046C00
	.word	0x080469E2
	.word	0x080469F8
	.word	0x08046A0E
	.word	0x08046A24
	.word	0x08046A3A
	.word	0x08046A46
	.word	0x08046BB0
	.word	0x08046C14
	.word	0x08046C28
	.word	0x08046C3C
	.word	0x08046C50
	.word	0x08046C64
	.word	0x08046C78
	.word	0x08046C8C
	.word	0x08046CA0
	.word	0x08046CB4
	.word	0x08046CC8
	.word	0x08046CDC
	.word	0x08046D00
	.word	0x08046D14
	.word	0x08046D28
	.word	0x08046D3C
	.word	0x08046D50
	.word	0x08046D64
	.word	0x08046D78
	.word	0x08046D8C
	.word	0x08046DA0
	.word	0x08046DB4
	.word	0x08046DC8
	.word	0x08046DDC
	.word	0x08046DF0
	.word	0x08046E04
	.word	0x08046E18
	.word	0x08046E2C
	.word	0x08046E50
	.word	0x08046E64
	.word	0x08046E78
	.word	0x08046E8C
	.word	0x08046EA0
	.word	0x08046EB4
	.word	0x08046EC8
	.word	0x08046EDC
	.word	0x08046EF0
	.word	0x08046F04
	.word	0x08046F18
	.word	0x08046F2C
	.word	0x08046F40
	.word	0x08046F54
	.word	0x08046F68
	.word	0x08046F7C
	.word	0x08046FA0
	.word	0x08046FB4
	.word	0x08046FC8
	.word	0x08046FDC
	.word	0x08046FF0
	.word	0x08047004
	.word	0x08047018
	.word	0x0804702C
	.word	0x08047040
	.word	0x08047054
	.word	0x08047068
	.word	0x0804707C
	.word	0x08047090
	.word	0x080470A4
	.word	0x080470B8
	.word	0x080470CC
	.word	0x080470F0
	.word	0x08047104
	.word	0x08047118
	.word	0x0804712C
	.word	0x08047140
	.word	0x08047154
	.word	0x08047168
	.word	0x0804717C
	.word	0x08047190
	.word	0x080471A4
	.word	0x080471B8
	.word	0x080471E4
	.word	0x080471F8
	.word	0x0804720C
	.word	0x08047220
	.word	0x08047234
	.word	0x08047248
	.word	0x0804725C
	.word	0x08047270
	.word	0x08047284
	.word	0x08047298
	.word	0x080472AC
	.word	0x080472C0
	.word	0x080472D4
	.word	0x080472E8
	.word	0x080472FC
	.word	0x08047310
	.word	0x08047324
	.word	0x08047338
	.word	0x0804734C
	.word	0x08047360
	.word	0x08047374
	.word	0x08047388
	.word	0x0804739C
	.word	0x080473B0
	.word	0x080473C4
	.word	0x080473D8
	.word	0x080473EC
	.word	0x08047400
	.word	0x08047414
	.word	0x08047428
	.word	0x0804743C
	.word	0x08047450
	.word	0x08047464
	.word	0x08047478
	.word	0x0804748C
	.word	0x080474A0
	.word	0x080474B4
	.word	0x080474D0
	.word	0x080474E4
	.word	0x080474F8
	.word	0x0804750C
	.word	0x08047520
	.word	0x08047530
	.word	0x08047544
	.word	0x08047558
	.word	0x0804756C
	.word	0x08047580
	.word	0x0804759C
	.word	0x080475B0
	.word	0x080475D4
	.word	0x080475E8
	.word	0x080475FC
	.word	0x08047610
	.word	0x08047624
	.word	0x08047638
	.word	0x0804764C
	.word	0x08047660
	.word	0x08047674
	.word	0x08047688
	.word	0x0804769C
	.word	0x080476B0
	.word	0x080476C4
	.word	0x080476D8
	.word	0x080476EC
	.word	0x08047700
	.word	0x08047714
	.word	0x08047724
	.word	0x08047734
	.word	0x08047744
	.word	0x08047754
	.word	0x08047768
	.word	0x0804777C
	.word	0x08047790
	.word	0x080477A4
	.word	0x080477B8
	.word	0x080477CC
	.word	0x080477E0
	.word	0x080477F4
	.word	0x08047808
	.word	0x0804781C
	.word	0x08047830
	.word	0x08047844
	.word	0x08047868
	.word	0x0804787C
	.word	0x08047890
	.word	0x080478A4
	.word	0x080478B8
	.word	0x080478CC
	.word	0x080478E0
	.word	0x080478F4
	.word	0x08047908
	.word	0x0804791C
	.word	0x08047938
	.word	0x0804794C
	.word	0x08047960
	.word	0x08047974
	.word	0x08047988
	.word	0x0804799C
	.word	0x080479C0
	.word	0x080479D4
	.word	0x080479E8
	.word	0x080479FC
	.word	0x08047A10
	.word	0x08047A24
	.word	0x08047A38
	.word	0x08047A54
	.word	0x08047A68
	.word	0x08047A7C
	.word	0x08047A90
	.word	0x08047AA4
	.word	0x08047AB8
	.word	0x08047AE4
	.word	0x08047AF8
	.word	0x08047B0C
	.word	0x08047B20
	.word	0x08047B34
	.word	0x08047B48
	.word	0x08047B5C
	.word	0x08047B78
	.word	0x08047B8C
	.word	0x08047BA0
	.word	0x08047BB4
	.word	0x08047BC8
	.word	0x08047BDC
	.word	0x08047BF0
	.word	0x08047C04
	.word	0x08047C18
	.word	0x08047C2C
	.word	0x08047C40
	.word	0x08047C54
	.word	0x08047C68
	.word	0x08047C7C
	.word	0x08047C90
	.word	0x08047CA4
	.word	0x08047CB8
	.word	0x08047CCC
	.word	0x08047CE0
	.word	0x08047CF4
	.word	0x08047D08
	.word	0x08047D1C
	.word	0x08047D30
	.word	0x08047D44
	.word	0x08047D58
	.word	0x08047D6C
	.word	0x08047D80
	.word	0x08047D94
	.word	0x08047DA8
	.word	0x0804685A
	.word	0x0804686A
	.word	0x08047DBC
	.word	0x08047DD0
	.word	0x08047DE4
	.word	0x08047DF8
	.word	0x08047E0C
	.word	0x08047E20
	.word	0x08047E34
	.word	0x08047E48
	.word	0x08047E5C
	.word	0x08047E70
	.word	0x08047E84
	.word	0x08047E98
	.word	0x08047EAC
	.word	0x08047EC0
	.word	0x08047ED4
	.word	0x08047EE8
	.word	0x08047EFC
	.word	0x08047F10
	.word	0x08047F24
	.word	0x08047F38
	.word	0x08047F54
	.word	0x08047F68
	.word	0x08047F7C
	.word	0x08047F90
	.word	0x08047FA0
	.word	0x08047FB0
	.word	0x08047FCC
	.word	0x08047FE0
	.word	0x08047FF4
	.word	0x080466AC
	.word	0x08048018
	.word	0x0804802C
	.word	0x08048040
	.word	0x08048050
	.word	0x08048064
	.word	0x08048078
	.word	0x0804808C
	.word	0x0804809C
	.word	0x080480B0
	.word	0x080480C4
	.word	0x080480D8
	.word	0x080480E8
	.word	0x080480FC
	.word	0x08048110
	.word	0x08048120
	.word	0x08048130
	.word	0x08048144
	.word	0x08048158
	.word	0x0804816C
	.word	0x08048180
	.word	0x08048194
	.word	0x080481A8
	.word	0x080481BC
	.word	0x080481CC
	.word	0x080481E8
	.word	0x080481FC
	.word	0x08048210
	.word	0x08048220
	.word	0x08048234
	.word	0x08048248
	.word	0x0804825C
	.word	0x0804826C
	.word	0x08048280
	.word	0x08048294
	.word	0x080482A8
	.word	0x080482BC
	.word	0x080482D0
	.word	0x080482E4
	.word	0x080482F8
	.word	0x0804831C
	.word	0x08048330
	.word	0x08048344
	.word	0x08048358
	.word	0x08048368
	.word	0x0804837C
	.word	0x08048390
	.word	0x080483A4
	.word	0x080483B4
	.word	0x080483C4
	.word	0x080483E0
	.word	0x080483F4
	.word	0x08048408
	.word	0x0804841C
	.word	0x08048430
	.word	0x08048444
	.word	0x08048460
	.word	0x08048470
	.word	0x08048480
	.word	0x0804849C
	.word	0x080484C0
	.word	0x080484D0
	.word	0x080484EC
	.word	0x08048504
	.word	0x08048518
	.word	0x0804852C
	.word	0x08048540
	.word	0x08048554
	.word	0x08048568
	.word	0x0804857C
	.word	0x08048590
	.word	0x080485A0
	.word	0x080485B4
	.word	0x080485C8
	.word	0x080485DC
	.word	0x080485F0
	.word	0x08048604
	.word	0x08048618
	.word	0x0804862C
	.word	0x0804863C
	.word	0x08048650
	.word	0x08048664
	.word	0x08048674
	.word	0x08048684
	.word	0x08048694
	.word	0x080486B0
	.word	0x080486C0
	.word	0x080486D0
	.word	0x080486E0
	.word	0x080486FC
	.word	0x0804870C
	.word	0x08048728
	.word	0x08048744
	.word	0x0804876C
	.word	0x08048784
	.word	0x0804879C
	.word	0x080487AC
	.word	0x080487BC
	.word	0x080487CC
	.word	0x080487DC
	.word	0x080487EC
	.word	0x080487FC
	.word	0x0804880C
	.word	0x0804881C
	.word	0x0804882C
	.word	0x0804883C
	.word	0x0804884C
	.word	0x0804885C
	.word	0x08048874
	.word	0x0804888C
	.word	0x080488B4
	.word	0x080488C4
	.word	0x080488D4
	.word	0x080488E4
	.word	0x080488F4
	.word	0x08048904
	.word	0x08048914
	.word	0x08048924
	.word	0x08048934
	.word	0x08048944
	.word	0x08048954
	.word	0x08048964
	.word	0x08048974
	.word	0x08048984
	.word	0x08048994
	.word	0x080489AC
	.word	0x080489BC
	.word	0x080489CC
	.word	0x080489DC
	.word	0x080489EC
	.word	0x080489FC
	.word	0x08048A0C
	.word	0x08048A1C
	.word	0x08048A2C
	.word	0x08048A44
	.word	0x08048A54
	.word	0x08048A64
	.word	0x08048A74
	.word	0x08048A84
	.word	0x08048A94
	.word	0x08048AA4
	.word	0x08048AB4
	.word	0x08048AC4
	.word	0x08048AD4
	.word	0x08048AE4
	.word	0x08048AF4
	.word	0x08048B04
	.word	0x08048B14
	.word	0x08048B24
	.word	0x08048B34
	.word	0x08048B44
	.word	0x08048B54
	.word	0x08048B64
	.word	0x08048B74
	.word	0x08048B84
	.word	0x08048B94
	.word	0x08048BA4
	.word	0x08048BB4
	.word	0x08048BC4
	.word	0x08048BD4
	.word	0x08048BE4
	.word	0x08048BF4
	.word	0x08048C04
	.word	0x08048C14
	.word	0x08048C24
	.word	0x08048C34
	.word	0x08048C44
	.word	0x08048C54
	.word	0x08048C6C
	.word	0x08048C7C
	.word	0x08048C94
	.word	0x08048CAC
	.word	0x08048CBC
	.word	0x08048CCC
	.word	0x08048CE4
	.word	0x08048CFC
	.word	0x08048D14
	.word	0x08048D24
	.word	0x08048D34
	.word	0x08048D4C
	.word	0x08048D64
	.word	0x08048D7C
	.word	0x08048D94
	.word	0x08048DAC
	.word	0x08048DBC
	.word	0x08048DCC
	.word	0x08048DE4
	.word	0x08048DFC
	.word	0x080464A2
	.word	0x008921D4
	.word	0x68001850
	.word	0x930123C8
	.word	0x08C27C00
	.word	0x1A8900D1
	.word	0x0F400740
	.word	0x91021809
	.word	0xA801AA02
	.word	0xD800428B
	.word	0x1C10E2FD
	.word	0x21D4E2FB
	.word	0x18500089
	.word	0x7C406800
	.word	0xFE47F002
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2B07C40
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0017C80
	.word	0x21D4FA54
	.word	0x18500089
	.word	0x8A406800
	.word	0x0E800540
	.word	0xFE8FF002
	.word	0x008921D4
	.word	0x68001850
	.word	0x07527C02
	.word	0x7C430F52
	.word	0x0F800798
	.word	0x0EDB065B
	.word	0x01013206
	.word	0x00491A09
	.word	0x1A800110
	.word	0x180900C0
	.word	0x2B06185B
	.word	0x1C18D904
	.word	0xF08A2107
	.word	0x1C03FAEC
	.word	0x40032007
	.word	0xF0021C18
	.word	0x21D4FE6E
	.word	0x18500089
	.word	0x68806800
	.word	0xFE67F002
	.word	0x008921D4
	.word	0x68001850
	.word	0xF00268C0
	.word	0x21D4FE60
	.word	0x18500089
	.word	0x4A036800
	.word	0xF7C81880
	.word	0xF002F9B1
	.word	0x0000FDF8
	.word	0x00001BD8
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0xF9A4F7C8
	.word	0x0000E25B
	.word	0x00001BD8
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0xF99CF7C8
	.word	0xFE3DF002
	.word	0x00001BD8
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0xF9A6F7C8
	.word	0xFE31F002
	.word	0x00001BD8
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0xF98AF7C8
	.word	0xFE25F002
	.word	0x00001BD8
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0xF99EF7C8
	.word	0x0000E18C
	.word	0x00001BD8
	.word	0x008921D4
	.word	0x68001850
	.word	0xF7C33014
	.word	0xF002FC85
	.word	0x21D4FE0E
	.word	0x18500089
	.word	0x22BE6800
	.word	0x188000D2
	.word	0xFE20F7C6
	.word	0xFE03F002
	.word	0x008921D4
	.word	0x68001850
	.word	0x00D22282
	.word	0xF7C61880
	.word	0xF002F993
	.word	0x21D4FDF8
	.word	0x18500089
	.word	0x30146800
	.word	0xFC76F7C3
	.word	0x21D4E162
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE56F7C5
	.word	0xFDE5F002
	.word	0x008921D4
	.word	0x68001850
	.word	0x00D22282
	.word	0xF7C61880
	.word	0xF002F971
	.word	0x21D4FDDA
	.word	0x18500089
	.word	0x22BE6800
	.word	0x188000D2
	.word	0xFDE8F7C6
	.word	0xFDCFF002
	.word	0x008921D4
	.word	0x68001850
	.word	0xFDD2F7CA
	.word	0x21D4E13A
	.word	0x18500089
	.word	0xF7CA6800
	.word	0xE133FDCF
	.word	0x008921D4
	.word	0x68001850
	.word	0xFDCCF7CA
	.word	0x21D4E12C
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE58F7C5
	.word	0x21D4E122
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFEB0F7C5
	.word	0xD1012800
	.word	0xFDA3F002
	.word	0xF0022001
	.word	0x21D4FDA0
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFEACF7C5
	.word	0x21D4E7EE
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE3CF7C5
	.word	0x21D4E0FE
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE2EF7C5
	.word	0x21D4E0F4
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE34F7C5
	.word	0x21D4E0EA
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE2EF7C5
	.word	0x21D4E0E0
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE18F7C5
	.word	0x21D4E0D6
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE7EF7C5
	.word	0x21D4E7B2
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE1CF7C5
	.word	0x21D4E0C2
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE16F7C5
	.word	0x21D4E0B8
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE10F7C5
	.word	0x21D4E0AE
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE0AF7C5
	.word	0x21D4E0A4
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE04F7C5
	.word	0x21D4E09A
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFDFEF7C5
	.word	0x21D4E090
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFDF8F7C5
	.word	0x21D4E086
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFDF2F7C5
	.word	0x21D4E07C
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFDECF7C5
	.word	0x21D4E072
	.word	0x18500089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFDBAF7C5
	.word	0x21D4E068
	.word	0x18500089
	.word	0x4A036800
	.word	0xF7C91880
	.word	0xF002F8BF
	.word	0x0000FCEC
	.word	0x00001C38
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0xF88CF055
	.word	0xFCDFF002
	.word	0x00001C70
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0xFBFAF054
	.word	0xFCD3F002
	.word	0x00001C70
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0xFA5AF7C8
	.word	0xFCC7F002
	.word	0x00001BD8
	.word	0x008921D4
	.word	0x68001850
	.word	0x005222FA
	.word	0xF7C51880
	.word	0xF002FDAB
	.word	0x21D4FCBA
	.word	0x18500089
	.word	0x4A036800
	.word	0xF0591880
	.word	0xF002FC91
	.word	0x0000FCB0
	.word	0x00001CD4
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A05
	.word	0xFFB8F059
	.word	0xD1012800
	.word	0xFCA0F002
	.word	0xF81CF058
	.word	0xFC9DF002
	.word	0x00001CD4
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A06
	.word	0xFFA6F059
	.word	0xD1012800
	.word	0xFC8EF002
	.word	0xF80EF058
	.word	0x0E000600
	.word	0xFC89F002
	.word	0x00001CD4
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A05
	.word	0xFF92F059
	.word	0xD1012800
	.word	0xFC7AF002
	.word	0xFFF2F057
	.word	0xFC19F002
	.word	0x00001CD4
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A05
	.word	0xFF80F059
	.word	0xD1012800
	.word	0xFC68F002
	.word	0xFFE0F057
	.word	0x0000E077
	.word	0x00001CD4
	.word	0x21131C10
	.word	0x1C10E00D
	.word	0xE00A2103
	.word	0x210C1C10
	.word	0x1C10E007
	.word	0xE0042115
	.word	0x21191C10
	.word	0x1C10E001
	.word	0x2200211F
	.word	0xFE40F7FE
	.word	0xFC4DF002
	.word	0x21131C10
	.word	0x1C10E00A
	.word	0xE0072103
	.word	0x210C1C10
	.word	0x1C10E004
	.word	0xE0012115
	.word	0x21191C10
	.word	0xF7FE2201
	.word	0xF002FE2D
	.word	0x21D4FC3A
	.word	0x18500089
	.word	0x48156805
	.word	0x7EE1182C
	.word	0x7F2309C9
	.word	0x40182001
	.word	0x43080040
	.word	0xD0192802
	.word	0x0F800758
	.word	0xD0152802
	.word	0x0F8006D8
	.word	0xD0112802
	.word	0x0F800658
	.word	0xD00D2802
	.word	0x05C08BA0
	.word	0x28020F80
	.word	0x4908D008
	.word	0x78001868
	.word	0x0F800780
	.word	0xD0012802
	.word	0xFC10F002
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0594A02
	.word	0x0000214C
	.word	0x00002197
	.word	0x00002144
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0xFC4EF05A
	.word	0xF0027840
	.word	0x0000FB9C
	.word	0x00001CD4
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A04
	.word	0xFC40F05A
	.word	0x06407840
	.word	0x30010EC0
	.word	0xFBE9F002
	.word	0x00001CD4
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0xF0027800
	.word	0x0000FBDE
	.word	0x00002148
	.word	0x008921D4
	.word	0x68001850
	.word	0xF7C33014
	.word	0xE62BFAEB
	.word	0x008921D4
	.word	0x68001850
	.word	0xF7C33014
	.word	0x2800FAE3
	.word	0xF002D101
	.word	0xF054FBC7
	.word	0xF002FFDF
	.word	0x21D4FBC4
	.word	0x18500089
	.word	0x30146800
	.word	0xFAD4F7C3
	.word	0xD1012800
	.word	0xFBB8F002
	.word	0xFADCF054
	.word	0xFBB5F002
	.word	0x68004803
	.word	0x009222DA
	.word	0x68001880
	.word	0xFBADF002
	.word	0x0300040C
	.word	0x20004669
	.word	0x1C107008
	.word	0x22132146
	.word	0x4669E18F
	.word	0x70082000
	.word	0x21471C10
	.word	0xE1932213
	.word	0x20004669
	.word	0x1C107008
	.word	0x22132149
	.word	0x4669E197
	.word	0x70082000
	.word	0x214A1C10
	.word	0xE19B2213
	.word	0x20004669
	.word	0x1C107008
	.word	0x2213214B
	.word	0x4669E1A5
	.word	0x70082000
	.word	0x214C1C10
	.word	0xE0B02213
	.word	0x20004669
	.word	0x1C107008
	.word	0x2203214E
	.word	0x4669E165
	.word	0x70082000
	.word	0x214F1C10
	.word	0xE1692203
	.word	0x20004669
	.word	0x1C107008
	.word	0x22032150
	.word	0x4669E16D
	.word	0x70082000
	.word	0x21521C10
	.word	0xE1712203
	.word	0x20004669
	.word	0x1C107008
	.word	0x22032154
	.word	0x4669E17B
	.word	0x70082000
	.word	0x21551C10
	.word	0xE0862203
	.word	0x20004669
	.word	0x1C107008
	.word	0x22192157
	.word	0x4669E13B
	.word	0x70082000
	.word	0x21581C10
	.word	0xE13F2219
	.word	0x20004669
	.word	0x1C107008
	.word	0x2219215A
	.word	0x4669E143
	.word	0x70082000
	.word	0x215C1C10
	.word	0xE1472219
	.word	0x20004669
	.word	0x1C107008
	.word	0x2219215E
	.word	0x4669E151
	.word	0x70082000
	.word	0x215F1C10
	.word	0xE05C2219
	.word	0x20004669
	.word	0x1C107008
	.word	0x220C2161
	.word	0x4669E111
	.word	0x70082000
	.word	0x21621C10
	.word	0xE115220C
	.word	0x20004669
	.word	0x1C107008
	.word	0x220C2164
	.word	0x4669E119
	.word	0x70082000
	.word	0x21651C10
	.word	0xE11D220C
	.word	0x20004669
	.word	0x1C107008
	.word	0x220C2166
	.word	0x4669E127
	.word	0x70082000
	.word	0x21671C10
	.word	0xE032220C
	.word	0x20004669
	.word	0x1C107008
	.word	0xE0E72169
	.word	0x20004669
	.word	0x1C107008
	.word	0xE0EC216A
	.word	0x20004669
	.word	0x1C107008
	.word	0xE0F1216B
	.word	0x20004669
	.word	0x1C107008
	.word	0xE0F6216D
	.word	0x20004669
	.word	0x1C107008
	.word	0xE101216E
	.word	0x20004669
	.word	0x1C107008
	.word	0x2215216F
	.word	0x21B9E00D
	.word	0x466B0049
	.word	0x70182000
	.word	0x221F1C10
	.word	0x4905E0F3
	.word	0x2000466B
	.word	0x1C107018
	.word	0x2306221F
	.word	0xFCE8F7FE
	.word	0xFACBF002
	.word	0x00000173
	.word	0x20014669
	.word	0x1C107008
	.word	0x22132171
	.word	0x4669E0AD
	.word	0x70082001
	.word	0x21721C10
	.word	0xE0B12213
	.word	0x20014669
	.word	0x1C107008
	.word	0x22132173
	.word	0x4669E0B5
	.word	0x70082001
	.word	0x21741C10
	.word	0xE0B92213
	.word	0x20014669
	.word	0x1C107008
	.word	0x22132175
	.word	0x4669E0C3
	.word	0x70082001
	.word	0x21761C10
	.word	0xE0BC2213
	.word	0x20014669
	.word	0x1C107008
	.word	0x22132177
	.word	0x4669E0B5
	.word	0x70082001
	.word	0x217A1C10
	.word	0xE07C2203
	.word	0x20014669
	.word	0x1C107008
	.word	0x2203217B
	.word	0x4669E080
	.word	0x70082001
	.word	0x217C1C10
	.word	0xE0842203
	.word	0x20014669
	.word	0x1C107008
	.word	0x2203217D
	.word	0x4669E088
	.word	0x70082001
	.word	0x217E1C10
	.word	0xE0922203
	.word	0x20014669
	.word	0x1C107008
	.word	0x2203217F
	.word	0x4669E08B
	.word	0x70082001
	.word	0x21821C10
	.word	0xE0522219
	.word	0x20014669
	.word	0x1C107008
	.word	0x22192183
	.word	0x4669E056
	.word	0x70082001
	.word	0x21841C10
	.word	0xE05A2219
	.word	0x20014669
	.word	0x1C107008
	.word	0x22192185
	.word	0x4669E05E
	.word	0x70082001
	.word	0x21861C10
	.word	0xE0682219
	.word	0x20014669
	.word	0x1C107008
	.word	0x22192187
	.word	0x4669E061
	.word	0x70082001
	.word	0x218A1C10
	.word	0xE028220C
	.word	0x20014669
	.word	0x1C107008
	.word	0x220C218B
	.word	0x4669E02C
	.word	0x70082001
	.word	0x218C1C10
	.word	0xE030220C
	.word	0x20014669
	.word	0x1C107008
	.word	0x220C218D
	.word	0x4669E034
	.word	0x70082001
	.word	0x218E1C10
	.word	0xE03E220C
	.word	0x20014669
	.word	0x1C107008
	.word	0x220C218F
	.word	0x4669E037
	.word	0x70082001
	.word	0x21921C10
	.word	0x23012215
	.word	0xFC2CF7FE
	.word	0xFA0FF002
	.word	0x20014669
	.word	0x1C107008
	.word	0x22152193
	.word	0xF7FE2302
	.word	0xF002FC21
	.word	0x4669FA04
	.word	0x70082001
	.word	0x21941C10
	.word	0x23032215
	.word	0xFC16F7FE
	.word	0xF9F9F002
	.word	0x20014669
	.word	0x1C107008
	.word	0x22152195
	.word	0xF7FE2304
	.word	0xF002FC0B
	.word	0x4669F9EE
	.word	0x70082001
	.word	0x21961C10
	.word	0x4669E004
	.word	0x70082001
	.word	0x21971C10
	.word	0x23052215
	.word	0xFBFAF7FE
	.word	0xF9DDF002
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FE92
	.word	0x0000215A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F8F0
	.word	0x0000215A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD24
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F8DC
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FE6A
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F910
	.word	0x0000215A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F952
	.word	0x0000215A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F8D4
	.word	0x0000215A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F8F2
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FF8C
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F91E
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F954
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F8CA
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F90C
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F936
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F8D4
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FF46
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F8E4
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F8E6
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F910
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F87A
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F8B0
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0024A01
	.word	0x0000F8BE
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC2A
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F97C
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD98
	.word	0x0000215E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC34
	.word	0x0000215E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC02
	.word	0x0000215E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBDA
	.word	0x0000215E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD70
	.word	0x0000215F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC0C
	.word	0x0000215F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBDA
	.word	0x0000215F
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A04
	.word	0x09D2780A
	.word	0x18404903
	.word	0x21017800
	.word	0xFDD6F001
	.word	0x0000215F
	.word	0x00002160
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD40
	.word	0x00002160
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBDC
	.word	0x00002160
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBAA
	.word	0x00002160
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB82
	.word	0x00002160
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD18
	.word	0x00002161
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBB4
	.word	0x00002161
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB82
	.word	0x00002161
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F8D4
	.word	0x00002160
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCF0
	.word	0x00002162
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB8C
	.word	0x00002162
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB5A
	.word	0x00002162
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB32
	.word	0x00002162
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCC8
	.word	0x00002163
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB64
	.word	0x00002163
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB32
	.word	0x00002163
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A04
	.word	0x09D2780A
	.word	0x18404903
	.word	0x21017800
	.word	0xFD2EF001
	.word	0x00002163
	.word	0x00002164
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC98
	.word	0x00002164
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB34
	.word	0x00002164
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB02
	.word	0x00002164
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FADA
	.word	0x00002164
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC70
	.word	0x00002165
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB0C
	.word	0x00002165
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FADA
	.word	0x00002165
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F82C
	.word	0x00002164
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC48
	.word	0x00002166
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAE4
	.word	0x00002166
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAB2
	.word	0x00002166
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA8A
	.word	0x00002166
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC20
	.word	0x00002167
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FABC
	.word	0x00002167
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA8A
	.word	0x00002167
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A04
	.word	0x09D2780A
	.word	0x18404903
	.word	0x21017800
	.word	0xFC86F001
	.word	0x00002167
	.word	0x00002168
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBF0
	.word	0x00002168
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA8C
	.word	0x00002168
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA5A
	.word	0x00002168
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA32
	.word	0x00002168
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBC8
	.word	0x00002169
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA64
	.word	0x00002169
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA32
	.word	0x00002169
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF84
	.word	0x00002168
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBA0
	.word	0x0000216A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA3C
	.word	0x0000216A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA0A
	.word	0x0000216A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9E2
	.word	0x0000216A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB78
	.word	0x0000216B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA14
	.word	0x0000216B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9E2
	.word	0x0000216B
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A04
	.word	0x09D2780A
	.word	0x18404903
	.word	0x21017800
	.word	0xFBDEF001
	.word	0x0000216B
	.word	0x0000216C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB48
	.word	0x0000216C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9E4
	.word	0x0000216C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9B2
	.word	0x0000216C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F98A
	.word	0x0000216C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB20
	.word	0x0000216D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9BC
	.word	0x0000216D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F98A
	.word	0x0000216D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FEDC
	.word	0x0000216C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAF8
	.word	0x0000216E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F994
	.word	0x0000216E
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A06
	.word	0x0912780A
	.word	0x18404905
	.word	0x21077800
	.word	0x01004008
	.word	0xF0014310
	.word	0x0000FE1E
	.word	0x0000216F
	.word	0x00002170
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F974
	.word	0x00002170
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F942
	.word	0x00002170
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F91A
	.word	0x00002170
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAB0
	.word	0x00002171
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F94C
	.word	0x00002171
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F91A
	.word	0x00002171
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD6A
	.word	0x00002171
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD6C
	.word	0x00002172
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCFA
	.word	0x00002172
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCFC
	.word	0x00002172
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCD2
	.word	0x00002172
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD44
	.word	0x00002173
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCD2
	.word	0x00002173
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCD4
	.word	0x00002173
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCAA
	.word	0x00002173
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD1C
	.word	0x00002174
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCAA
	.word	0x00002174
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCAC
	.word	0x00002174
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC82
	.word	0x00002174
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCF4
	.word	0x00002175
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC82
	.word	0x00002175
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD04
	.word	0x00002175
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD22
	.word	0x00002175
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FD24
	.word	0x00002175
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FCB6
	.word	0x00002175
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC84
	.word	0x00002176
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9CA
	.word	0x00002176
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F866
	.word	0x00002176
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F834
	.word	0x00002176
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F80C
	.word	0x00002176
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9A2
	.word	0x00002177
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC94
	.word	0x00002177
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC16
	.word	0x00002177
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBEC
	.word	0x00002177
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC2A
	.word	0x00002178
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F970
	.word	0x00002178
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x06807800
	.word	0xF0010F40
	.word	0x0000FCA6
	.word	0x00002178
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBC0
	.word	0x00002178
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC32
	.word	0x00002179
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBC0
	.word	0x00002179
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBC2
	.word	0x00002179
	.word	0x008921D4
	.word	0x68001850
	.word	0xE28A4A00
	.word	0x00002178
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FC18
	.word	0x0000217A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFC4
	.word	0x0000217A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF92
	.word	0x0000217A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FBE2
	.word	0x0000217A
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x06C07800
	.word	0xF0010EC0
	.word	0x0000FC40
	.word	0x0000217B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF70
	.word	0x0000217B
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A04
	.word	0x09D2780A
	.word	0x18404903
	.word	0x21017800
	.word	0xF96CF001
	.word	0x0000217B
	.word	0x0000217C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F8D6
	.word	0x0000217C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF72
	.word	0x0000217C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF40
	.word	0x0000217C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB90
	.word	0x0000217C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB92
	.word	0x0000217D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB20
	.word	0x0000217D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB22
	.word	0x0000217D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAF8
	.word	0x0000217D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB6A
	.word	0x0000217E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAF8
	.word	0x0000217E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAFA
	.word	0x0000217E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAD0
	.word	0x0000217E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FB42
	.word	0x0000217F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAD0
	.word	0x0000217F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAD2
	.word	0x0000217F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAA8
	.word	0x0000217F
	.word	0x008921D4
	.word	0x68001850
	.word	0x01922286
	.word	0xFB19F001
	.word	0x008921D4
	.word	0x68001850
	.word	0x01922286
	.word	0xFAA9F001
	.word	0x008921D4
	.word	0x68001850
	.word	0x01922286
	.word	0xFAADF001
	.word	0x008921D4
	.word	0x68001850
	.word	0x01922286
	.word	0xFA85F001
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAFA
	.word	0x00002181
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA88
	.word	0x00002181
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA8A
	.word	0x00002181
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA60
	.word	0x00002181
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAD2
	.word	0x00002182
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FAD4
	.word	0x00002182
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE80
	.word	0x00002182
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE4E
	.word	0x00002182
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE26
	.word	0x00002182
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFBC
	.word	0x00002183
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE58
	.word	0x00002183
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE26
	.word	0x00002183
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A04
	.word	0x09D2780A
	.word	0x18404903
	.word	0x21017800
	.word	0xF822F001
	.word	0x00002183
	.word	0x00002184
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F8E0
	.word	0x00002184
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9FE
	.word	0x00002184
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA00
	.word	0x00002184
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9D6
	.word	0x00002184
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA48
	.word	0x00002185
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9D6
	.word	0x00002185
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9D8
	.word	0x00002185
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F9AE
	.word	0x00002185
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000FA20
	.word	0x00002186
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x06C07800
	.word	0xF0010F40
	.word	0x0000FA72
	.word	0x00002186
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDA2
	.word	0x00002186
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD7A
	.word	0x00002186
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF10
	.word	0x00002187
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDAC
	.word	0x00002187
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD7A
	.word	0x00002187
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A04
	.word	0x09D2780A
	.word	0x18404903
	.word	0x21017800
	.word	0xFF76F000
	.word	0x00002187
	.word	0x00002188
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FEE0
	.word	0x00002188
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD7C
	.word	0x00002188
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD4A
	.word	0x00002188
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FBE6
	.word	0x00002188
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F934
	.word	0x00002189
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F936
	.word	0x00002189
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x03806800
	.word	0xF0010F00
	.word	0x0000F9E4
	.word	0x00002188
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F912
	.word	0x0000218A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F914
	.word	0x0000218A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F8EA
	.word	0x0000218A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F95C
	.word	0x0000218B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD14
	.word	0x0000218B
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A06
	.word	0x0952780A
	.word	0x18404905
	.word	0x21017800
	.word	0x00C04008
	.word	0xF0014310
	.word	0x0000F99E
	.word	0x0000218B
	.word	0x0000218C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE4E
	.word	0x0000218C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCEA
	.word	0x0000218C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCB8
	.word	0x0000218C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FC90
	.word	0x0000218C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE26
	.word	0x0000218D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCC2
	.word	0x0000218D
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x03C06800
	.word	0xF0010F00
	.word	0x0000F952
	.word	0x0000218C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE04
	.word	0x0000218E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCA0
	.word	0x0000218E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F920
	.word	0x0000218E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F84E
	.word	0x0000218E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F8C0
	.word	0x0000218F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F84E
	.word	0x0000218F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F850
	.word	0x0000218F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F826
	.word	0x0000218F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F898
	.word	0x00002190
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F826
	.word	0x00002190
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F828
	.word	0x00002190
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFFE
	.word	0x00002190
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F870
	.word	0x00002191
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFFE
	.word	0x00002191
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F800
	.word	0x00002191
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFD6
	.word	0x00002191
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F848
	.word	0x00002192
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFD6
	.word	0x00002192
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFD8
	.word	0x00002192
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFAE
	.word	0x00002192
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0014A01
	.word	0x0000F820
	.word	0x00002193
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFAE
	.word	0x00002193
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFB0
	.word	0x00002193
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF86
	.word	0x00002193
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFF8
	.word	0x00002194
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF86
	.word	0x00002194
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF88
	.word	0x00002194
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF5E
	.word	0x00002194
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFD0
	.word	0x00002195
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF4A
	.word	0x00002195
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FFBC
	.word	0x00002196
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF4A
	.word	0x00002196
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF4C
	.word	0x00002196
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF22
	.word	0x00002196
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF94
	.word	0x00002197
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF22
	.word	0x00002197
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF24
	.word	0x00002197
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FEFA
	.word	0x00002197
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF6C
	.word	0x00002198
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FEFA
	.word	0x00002198
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FEFC
	.word	0x00002198
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FED2
	.word	0x00002198
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF44
	.word	0x00002199
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF46
	.word	0x00002199
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF48
	.word	0x00002199
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF4A
	.word	0x00002199
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF68
	.word	0x00002199
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF6A
	.word	0x00002199
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x03C06800
	.word	0xF0000F80
	.word	0x0000FF64
	.word	0x00002198
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD6A
	.word	0x0000219A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE88
	.word	0x0000219A
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF0A
	.word	0x0000219A
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2764A00
	.word	0x0000219A
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2504A00
	.word	0x0000219A
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x07007800
	.word	0xF0000F40
	.word	0x0000FF28
	.word	0x0000219B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE62
	.word	0x0000219B
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FF0C
	.word	0x0000219B
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A04
	.word	0x09D2780A
	.word	0x18404903
	.word	0x21037800
	.word	0xFC4AF000
	.word	0x0000219B
	.word	0x0000219C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE30
	.word	0x0000219C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FEB2
	.word	0x0000219C
	.word	0x008921D4
	.word	0x68001850
	.word	0xE21E4A00
	.word	0x0000219C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE70
	.word	0x0000219C
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE72
	.word	0x0000219D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE74
	.word	0x0000219D
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2204A00
	.word	0x0000219D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FEA2
	.word	0x0000219D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDD0
	.word	0x0000219D
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE0E
	.word	0x0000219E
	.word	0x008921D4
	.word	0x68001850
	.word	0xE3544A00
	.word	0x0000219E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE48
	.word	0x0000219E
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDCA
	.word	0x0000219E
	.word	0x008921D4
	.word	0x68001850
	.word	0xE32D4A00
	.word	0x0000219E
	.word	0x008921D4
	.word	0x68001850
	.word	0xE3304A00
	.word	0x0000219F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FE24
	.word	0x0000219F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDA6
	.word	0x0000219F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD7C
	.word	0x0000219F
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDEE
	.word	0x000021A0
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDF0
	.word	0x000021A0
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDF2
	.word	0x000021A0
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDF4
	.word	0x000021A0
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1604A00
	.word	0x000021A0
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x05808800
	.word	0xF0000F40
	.word	0x0000FE1A
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDB0
	.word	0x000021A1
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDB2
	.word	0x000021A1
	.word	0x008921D4
	.word	0x68001850
	.word	0xE15E4A00
	.word	0x000021A1
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FDE0
	.word	0x000021A1
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD0E
	.word	0x000021A1
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD4C
	.word	0x000021A2
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2924A00
	.word	0x000021A2
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD86
	.word	0x000021A2
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD08
	.word	0x000021A2
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCDE
	.word	0x000021A2
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD50
	.word	0x000021A3
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCDE
	.word	0x000021A3
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCE0
	.word	0x000021A3
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD8A
	.word	0x000021A3
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A04
	.word	0x09D2780A
	.word	0x18404903
	.word	0x21017800
	.word	0x0000E2C8
	.word	0x000021A3
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FB86
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCA4
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FD26
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0924A00
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCE4
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCE6
	.word	0x000021A5
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCE8
	.word	0x000021A5
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0944A00
	.word	0x000021A5
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0644A00
	.word	0x000021A5
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x03806800
	.word	0xF0000F40
	.word	0x0000FD1E
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCC0
	.word	0x000021A6
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCC2
	.word	0x000021A6
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCC4
	.word	0x000021A6
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCE2
	.word	0x000021A6
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FCE4
	.word	0x000021A6
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x05C08800
	.word	0xF0000F80
	.word	0x0000FCDE
	.word	0x000021A6
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1904A00
	.word	0x000021A7
	.word	0x008921D4
	.word	0x68001850
	.word	0xE02E4A00
	.word	0x000021A7
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x06407800
	.word	0xF0000F80
	.word	0x0000FCC0
	.word	0x000021A7
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A04
	.word	0x09D2780A
	.word	0x18404903
	.word	0x21017800
	.word	0x0000E1F6
	.word	0x000021A7
	.word	0x000021A8
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1604A00
	.word	0x000021A8
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x06C07800
	.word	0xF0000F80
	.word	0x0000FC98
	.word	0x000021A8
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x09407800
	.word	0xFC8BF000
	.word	0x000021A8
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FC22
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FBB0
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FC32
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FC50
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FC52
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FBE4
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FBB2
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68001850
	.word	0xE24C4A00
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FBE0
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FBE2
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FBE4
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FC02
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FC04
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FB96
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FB64
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1FE4A00
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FB92
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68001850
	.word	0xF0004A01
	.word	0x0000FB94
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0604A00
	.word	0x000021B4
	.word	0x008921D4
	.word	0x68001850
	.word	0xE04A4A00
	.word	0x000021B4
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0504A00
	.word	0x000021B6
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A02
	.word	0x0992780A
	.word	0xE0574901
	.word	0x000021B7
	.word	0x000021B8
	.word	0x008921D4
	.word	0x68001850
	.word	0xE03A4A00
	.word	0x000021B8
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0244A00
	.word	0x000021B8
	.word	0x008921D4
	.word	0x68001850
	.word	0xE02A4A00
	.word	0x000021BA
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A02
	.word	0x0992780A
	.word	0xE0314901
	.word	0x000021BB
	.word	0x000021BC
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0144A00
	.word	0x000021BC
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x02806800
	.word	0xF0000E00
	.word	0x0000FB7A
	.word	0x000021BC
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A03
	.word	0x04808800
	.word	0xF0000E00
	.word	0x0000FB6C
	.word	0x000021BE
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A06
	.word	0x0992780A
	.word	0x01892187
	.word	0x78001840
	.word	0x4008213F
	.word	0x43100080
	.word	0xFB57F000
	.word	0x000021BF
	.word	0x008921D4
	.word	0x68001850
	.word	0x01922287
	.word	0x88001880
	.word	0x0F4005C0
	.word	0xFB49F000
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x07407800
	.word	0xE33E0F80
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2EE4A00
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2F24A00
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68001850
	.word	0xE3124A00
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68001850
	.word	0xE3164A00
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2AA4A00
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68001850
	.word	0xE27A4A00
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1164A00
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2AA4A00
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2AE4A00
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2B24A00
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2D24A00
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2D64A00
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x05408800
	.word	0xE2D20F00
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x06407800
	.word	0xE2C60F00
	.word	0x000021C3
	.word	0x008921D4
	.word	0x68001850
	.word	0x18814A05
	.word	0x09D2780A
	.word	0x18404904
	.word	0x21077800
	.word	0x00404008
	.word	0xE2B44310
	.word	0x000021C3
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2624A00
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2664A00
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2864A00
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68001850
	.word	0xE28A4A00
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68001850
	.word	0xE21E4A00
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1EE4A00
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68001850
	.word	0xE08A4A00
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68001850
	.word	0xE21E4A00
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2224A00
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2264A00
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68001850
	.word	0xE2464A00
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68001850
	.word	0xE24A4A00
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1DE4A00
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1AE4A00
	.word	0x000021C6
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x05C08800
	.word	0xE2360E00
	.word	0x000021C6
	.word	0x008921D4
	.word	0x68001850
	.word	0xE03E4A00
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1D24A00
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1D64A00
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1DA4A00
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1FA4A00
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1FE4A00
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1924A00
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1624A00
	.word	0x000021C8
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x07807800
	.word	0xE1EA0FC0
	.word	0x000021C8
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1264A00
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0FE4A00
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1724A00
	.word	0x000021AC
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1024A00
	.word	0x000021AC
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1064A00
	.word	0x000021AC
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0DE4A00
	.word	0x000021AC
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1524A00
	.word	0x000021AD
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0E24A00
	.word	0x000021AD
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0E64A00
	.word	0x000021AD
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0BE4A00
	.word	0x000021AD
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1324A00
	.word	0x000021AE
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0C24A00
	.word	0x000021AE
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0C64A00
	.word	0x000021AE
	.word	0x008921D4
	.word	0x68001850
	.word	0xE09E4A00
	.word	0x000021AE
	.word	0x008921D4
	.word	0x68001850
	.word	0xE1124A00
	.word	0x000021AF
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0A24A00
	.word	0x000021AF
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0A64A00
	.word	0x000021AF
	.word	0x008921D4
	.word	0x68001850
	.word	0xE07E4A00
	.word	0x000021AF
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0F24A00
	.word	0x000021B0
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0824A00
	.word	0x000021B0
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0864A00
	.word	0x000021B0
	.word	0x008921D4
	.word	0x68001850
	.word	0xE05E4A00
	.word	0x000021B0
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0D24A00
	.word	0x000021B1
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0624A00
	.word	0x000021B1
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0664A00
	.word	0x000021B1
	.word	0x008921D4
	.word	0x68001850
	.word	0xE03E4A00
	.word	0x000021B1
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0B24A00
	.word	0x000021B2
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0424A00
	.word	0x000021B2
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0464A00
	.word	0x000021B2
	.word	0x008921D4
	.word	0x68001850
	.word	0xE01E4A00
	.word	0x000021B2
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0924A00
	.word	0x000021B3
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0224A00
	.word	0x000021B3
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0264A00
	.word	0x000021B3
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x09807800
	.word	0x0000E0D7
	.word	0x000021B3
	.word	0x008921D4
	.word	0x68001850
	.word	0xE06E4A00
	.word	0x000021B4
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x07007800
	.word	0xE0C20F80
	.word	0x000021B4
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x06807800
	.word	0xE0B60F80
	.word	0x000021B4
	.word	0x008921D4
	.word	0x68001850
	.word	0xE05A4A00
	.word	0x000021C8
	.word	0x008921D4
	.word	0x68001850
	.word	0xE05E4A00
	.word	0x000021C8
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x09007800
	.word	0x0000E09B
	.word	0x000021C8
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x07C07800
	.word	0xE08E0FC0
	.word	0x000021C9
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x06C07800
	.word	0xE0820F00
	.word	0x000021C9
	.word	0x008921D4
	.word	0x68001850
	.word	0xE0664A00
	.word	0x000021C9
	.word	0x008921D4
	.word	0x68001850
	.word	0xE06A4A00
	.word	0x000021C9
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x09C07800
	.word	0x0000E067
	.word	0x000021C9
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x07807800
	.word	0xE05A0F80
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x07407800
	.word	0xE04E0FC0
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x07007800
	.word	0xE0420FC0
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x06C07800
	.word	0xE0360FC0
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68001850
	.word	0xE01A4A00
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68001850
	.word	0xE01E4A00
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x08807800
	.word	0x0000E01B
	.word	0x000021CB
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x06807800
	.word	0xE00E0FC0
	.word	0x0000216E
	.word	0x008921D4
	.word	0x68001850
	.word	0x18804A02
	.word	0x06407800
	.word	0xE0020FC0
	.word	0x0000216E
	.size func_08045734, .-func_08045734

@ ------------------------------------------------------------
@ func_08048E14  @ ROM 0x048E14  (14 bytes, 7 ins)  [Stan: sub_08048FEC @ 08048FEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08048E14
	.type func_08048E14, %function
func_08048E14:
	movs	r0, #0
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08048E14, .-func_08048E14

@ ------------------------------------------------------------
@ func_08048E24  @ ROM 0x048E24  (48 bytes, 22 ins)  [Stan: func_08048FFC @ 08048FFC]
@   refs: 0x08048E5C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08048E24
	.type func_08048E24, %function
func_08048E24:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #8
	adds	r7, r0, #0
	mov	r8, r1
	adds	r6, r2, #0
	bl	func_08045734
	mov	sb, r0
	mov	r1, r8
	subs	r1, #0x1c
	ldr	r0, [pc, #0x14]
	cmp	r1, r0
	bls	.L08048E48
	bl	func_0804D856
.L08048E48:
	lsls	r0, r1, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00000231
	.word	0x08048E5C
	.word	0x0804984C
	.word	0x0804D856
	.word	0x0804995A
	.word	0x08049974
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x08049750
	.word	0x0804977E
	.word	0x080497B8
	.word	0x08049724
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804980C
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x080497F2
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x0804D856
	.word	0x08049B8C
	.word	0x08049B9E
	.word	0x0804A084
	.word	0x08049BB0
	.word	0x08049BC2
	.word	0x08049BD4
	.word	0x08049BE6
	.word	0x08049FEA
	.word	0x08049BF8
	.word	0x08049C0A
	.word	0x08049C1C
	.word	0x0804A0A8
	.word	0x08049C2E
	.word	0x0804A0C8
	.word	0x08049C40
	.word	0x08049C52
	.word	0x0804A00C
	.word	0x08049C64
	.word	0x08049C76
	.word	0x0804A0E8
	.word	0x08049C88
	.word	0x0804A10C
	.word	0x08049C9A
	.word	0x0804A12C
	.word	0x08049CAC
	.word	0x08049CBE
	.word	0x0804A028
	.word	0x08049CD0
	.word	0x08049CE2
	.word	0x0804A14C
	.word	0x08049CF4
	.word	0x08049D06
	.word	0x08049D18
	.word	0x08049D2A
	.word	0x0804A048
	.word	0x08049D3C
	.word	0x08049D4C
	.word	0x08049D5C
	.word	0x0804A16C
	.word	0x08049D6C
	.word	0x08049D7C
	.word	0x08049D8C
	.word	0x0804A064
	.word	0x08049DC8
	.word	0x08049DD8
	.word	0x08049DEA
	.word	0x08049DFC
	.word	0x08049E0E
	.word	0x08049E20
	.word	0x08049E32
	.word	0x0804A190
	.word	0x0804A22C
	.word	0x08049E44
	.word	0x08049E54
	.word	0x08049E66
	.word	0x08049E78
	.word	0x08049E8A
	.word	0x08049E9C
	.word	0x0804A1B0
	.word	0x0804A24C
	.word	0x08049EAE
	.word	0x08049EBE
	.word	0x08049ED0
	.word	0x08049EE2
	.word	0x08049EF4
	.word	0x08049F06
	.word	0x0804A1D0
	.word	0x0804A260
	.word	0x08049F18
	.word	0x08049F28
	.word	0x08049F3A
	.word	0x08049F4C
	.word	0x08049F5E
	.word	0x08049F70
	.word	0x0804A1EC
	.word	0x0804A284
	.word	0x08049F82
	.word	0x08049F90
	.word	0x08049FA0
	.word	0x08049FB0
	.word	0x08049FC0
	.word	0x08049FD0
	.word	0x0804A20C
	.word	0x0804A2A4
	.word	0x0804A2C4
	.word	0x0804A2E4
	.word	0x0804A308
	.word	0x0804A328
	.word	0x0804A348
	.word	0x0804A368
	.word	0x0804A38C
	.word	0x0804A3AC
	.word	0x0804A3CC
	.word	0x0804A3EC
	.word	0x0804A424
	.word	0x0804A444
	.word	0x0804A464
	.word	0x0804A484
	.word	0x0804A4A8
	.word	0x0804A4C8
	.word	0x0804A4E8
	.word	0x0804A508
	.word	0x0804A52C
	.word	0x0804A54C
	.word	0x0804A56C
	.word	0x0804A58C
	.word	0x0804A5B0
	.word	0x0804A5D0
	.word	0x0804A5F0
	.word	0x0804A610
	.word	0x0804A648
	.word	0x0804A668
	.word	0x0804A688
	.word	0x0804A6A8
	.word	0x0804A6CC
	.word	0x0804A6EC
	.word	0x0804A70C
	.word	0x0804A72C
	.word	0x0804A750
	.word	0x0804A770
	.word	0x0804A790
	.word	0x0804A7B0
	.word	0x0804A7D4
	.word	0x0804A7F4
	.word	0x0804A814
	.word	0x0804A834
	.word	0x0804A86C
	.word	0x0804A88C
	.word	0x0804A8AC
	.word	0x0804A8CC
	.word	0x0804A914
	.word	0x0804A934
	.word	0x0804A954
	.word	0x0804A974
	.word	0x0804A998
	.word	0x0804A9B8
	.word	0x0804A9D8
	.word	0x0804A9F8
	.word	0x0804AA1C
	.word	0x0804AA3C
	.word	0x0804AA5C
	.word	0x0804AA7C
	.word	0x0804AAB4
	.word	0x0804AAD4
	.word	0x0804AAF4
	.word	0x0804AB14
	.word	0x0804AB38
	.word	0x0804AB58
	.word	0x0804AB78
	.word	0x0804AB98
	.word	0x0804ABBC
	.word	0x0804ABDC
	.word	0x0804ABFC
	.word	0x0804AC2C
	.word	0x0804AC4C
	.word	0x0804AC6C
	.word	0x0804AC90
	.word	0x0804ACB0
	.word	0x0804ACD0
	.word	0x0804ACF0
	.word	0x0804AD0C
	.word	0x0804AD30
	.word	0x0804AD50
	.word	0x0804AD70
	.word	0x0804AD8C
	.word	0x0804ADB0
	.word	0x0804ADD0
	.word	0x0804ADF0
	.word	0x0804AE0C
	.word	0x0804AE30
	.word	0x0804AE50
	.word	0x0804AE70
	.word	0x0804AE8C
	.word	0x0804AEB0
	.word	0x0804AED0
	.word	0x0804AEF0
	.word	0x0804AF10
	.word	0x0804AF24
	.word	0x0804AF40
	.word	0x0804AF64
	.word	0x0804AF84
	.word	0x0804AFA4
	.word	0x0804AFC4
	.word	0x0804AFE8
	.word	0x0804B008
	.word	0x0804B028
	.word	0x0804B048
	.word	0x0804B064
	.word	0x0804B088
	.word	0x0804B0A8
	.word	0x0804B0C8
	.word	0x0804B0E4
	.word	0x0804B108
	.word	0x0804B128
	.word	0x0804B148
	.word	0x0804B16C
	.word	0x0804B18C
	.word	0x0804B1AC
	.word	0x0804B1CC
	.word	0x0804B1E8
	.word	0x0804B20C
	.word	0x0804B22C
	.word	0x0804B264
	.word	0x0804B284
	.word	0x0804B2A4
	.word	0x0804B2C4
	.word	0x0804B2E0
	.word	0x0804B304
	.word	0x0804B324
	.word	0x0804B344
	.word	0x0804B360
	.word	0x0804B384
	.word	0x0804B3A4
	.word	0x0804B3C4
	.word	0x0804B3E0
	.word	0x0804B404
	.word	0x0804B424
	.word	0x0804B444
	.word	0x0804B460
	.word	0x0804B480
	.word	0x0804B49E
	.word	0x0804B4BC
	.word	0x0804B4D4
	.word	0x0804B4F8
	.word	0x0804B518
	.word	0x0804B538
	.word	0x0804B554
	.word	0x0804B578
	.word	0x0804B598
	.word	0x0804B5B8
	.word	0x0804B5D8
	.word	0x0804B5FC
	.word	0x0804B61C
	.word	0x0804B63C
	.word	0x0804B65C
	.word	0x0804B694
	.word	0x0804B6B4
	.word	0x0804B6D4
	.word	0x0804B6F4
	.word	0x0804B710
	.word	0x0804B734
	.word	0x0804B754
	.word	0x0804B774
	.word	0x0804B790
	.word	0x0804B7B4
	.word	0x0804B7D4
	.word	0x0804B7F4
	.word	0x0804B818
	.word	0x0804B838
	.word	0x0804B858
	.word	0x0804B878
	.word	0x0804B8B0
	.word	0x0804B8D0
	.word	0x0804B8F0
	.word	0x0804B910
	.word	0x0804B934
	.word	0x0804B954
	.word	0x0804B974
	.word	0x0804B998
	.word	0x0804B9B8
	.word	0x0804B9D8
	.word	0x0804B9F4
	.word	0x0804BA18
	.word	0x0804BA38
	.word	0x0804BA70
	.word	0x0804BA90
	.word	0x0804BAB0
	.word	0x0804BAD0
	.word	0x0804BAF4
	.word	0x0804BB14
	.word	0x0804BB34
	.word	0x0804BB58
	.word	0x0804BB78
	.word	0x0804BB98
	.word	0x0804BBB8
	.word	0x0804BBD4
	.word	0x0804BBF8
	.word	0x0804BC18
	.word	0x0804BC38
	.word	0x0804BC54
	.word	0x0804BC78
	.word	0x0804BC98
	.word	0x0804BCB8
	.word	0x0804BCD4
	.word	0x0804BCF8
	.word	0x0804BD18
	.word	0x0804BD38
	.word	0x0804BD54
	.word	0x0804BD78
	.word	0x0804BD98
	.word	0x0804BDB8
	.word	0x0804BDD4
	.word	0x0804BDF8
	.word	0x0804BE18
	.word	0x0804BE38
	.word	0x0804BE54
	.word	0x0804BE78
	.word	0x0804BE98
	.word	0x0804BEB8
	.word	0x0804BED4
	.word	0x08049D9C
	.word	0x08049DB0
	.word	0x0804BEF8
	.word	0x0804BF14
	.word	0x0804BF38
	.word	0x0804BF58
	.word	0x0804BF78
	.word	0x0804A8F0
	.word	0x0804BF94
	.word	0x0804BFB4
	.word	0x0804BFD4
	.word	0x0804BFF0
	.word	0x0804C014
	.word	0x0804C034
	.word	0x0804C054
	.word	0x0804C070
	.word	0x0804C094
	.word	0x0804C0B4
	.word	0x0804C0D4
	.word	0x0804C0F4
	.word	0x0804C114
	.word	0x0804C128
	.word	0x080498D2
	.word	0x0804C14C
	.word	0x080499BC
	.word	0x0804C16C
	.word	0x0804C18C
	.word	0x0804C1B0
	.word	0x0804C1D0
	.word	0x0804C1F0
	.word	0x0804C204
	.word	0x0804D856
	.word	0x0804C23C
	.word	0x0804987C
	.word	0x0804C25C
	.word	0x08049A08
	.word	0x0804C27C
	.word	0x0804C2A0
	.word	0x0804C2C0
	.word	0x08049A4C
	.word	0x0804C2E0
	.word	0x0804C2FC
	.word	0x0804C320
	.word	0x08049A98
	.word	0x0804C340
	.word	0x0804C360
	.word	0x0804C384
	.word	0x0804C3A4
	.word	0x0804C3C4
	.word	0x0804C3E4
	.word	0x0804C400
	.word	0x0804C424
	.word	0x0804C444
	.word	0x0804C464
	.word	0x0804C484
	.word	0x0804C4A4
	.word	0x0804C4C8
	.word	0x080498FC
	.word	0x0804C4EC
	.word	0x08049AE4
	.word	0x0804C50C
	.word	0x0804C528
	.word	0x0804C54C
	.word	0x08049B30
	.word	0x0804C56C
	.word	0x0804C58C
	.word	0x0804C5A8
	.word	0x0804C5CC
	.word	0x0804C5EC
	.word	0x0804C60C
	.word	0x0804C620
	.word	0x0804C658
	.word	0x0804C678
	.word	0x0804C698
	.word	0x0804C6B8
	.word	0x0804C6D8
	.word	0x0804C6F4
	.word	0x0804C718
	.word	0x0804C738
	.word	0x0804C758
	.word	0x0804C778
	.word	0x0804C798
	.word	0x0804C7B8
	.word	0x0804C7D8
	.word	0x0804C7F8
	.word	0x0804C818
	.word	0x0804C82C
	.word	0x0804C850
	.word	0x0804C870
	.word	0x0804C890
	.word	0x0804C8B0
	.word	0x0804C8E8
	.word	0x0804C908
	.word	0x0804C928
	.word	0x0804C944
	.word	0x0804C968
	.word	0x0804C988
	.word	0x0804C9A8
	.word	0x0804C9C8
	.word	0x0804C9DC
	.word	0x0804C9F8
	.word	0x0804CA1C
	.word	0x0804CA3C
	.word	0x0804CA5C
	.word	0x0804CA7C
	.word	0x0804CA9C
	.word	0x0804CABC
	.word	0x0804CAD0
	.word	0x0804CAEC
	.word	0x0804CB10
	.word	0x0804CB30
	.word	0x0804CB50
	.word	0x0804CB70
	.word	0x0804CB90
	.word	0x0804CBA0
	.word	0x0804CBC0
	.word	0x0804CBF8
	.word	0x0804CC18
	.word	0x0804CC28
	.word	0x0804CC48
	.word	0x0804CC80
	.word	0x0804CCA0
	.word	0x0804CCC8
	.word	0x0804CCE8
	.word	0x0804CD1C
	.word	0x0804CD3C
	.word	0x0804CD5C
	.word	0x0804CD7C
	.word	0x0804CD9C
	.word	0x0804CDBC
	.word	0x0804CDD0
	.word	0x0804CDEC
	.word	0x0804CE10
	.word	0x0804CE30
	.word	0x0804CE50
	.word	0x0804CE70
	.word	0x0804CE90
	.word	0x0804CEB0
	.word	0x0804CEC4
	.word	0x0804CEE4
	.word	0x0804CF04
	.word	0x0804CF40
	.word	0x0804CF60
	.word	0x0804CF80
	.word	0x0804CFA0
	.word	0x0804CFB4
	.word	0x0804CFD0
	.word	0x0804CFF4
	.word	0x0804D014
	.word	0x0804D034
	.word	0x0804D054
	.word	0x0804D074
	.word	0x0804D094
	.word	0x0804D0A8
	.word	0x0804D0C4
	.word	0x0804D0E8
	.word	0x0804D110
	.word	0x0804D130
	.word	0x0804D150
	.word	0x0804D170
	.word	0x0804D190
	.word	0x0804D1B0
	.word	0x0804D1C0
	.word	0x0804D1D8
	.word	0x0804D1F8
	.word	0x0804D218
	.word	0x0804D238
	.word	0x0804D250
	.word	0x0804D270
	.word	0x0804D290
	.word	0x0804D2B0
	.word	0x0804D2C8
	.word	0x0804D2E8
	.word	0x0804D308
	.word	0x0804D328
	.word	0x0804D340
	.word	0x0804D360
	.word	0x0804D380
	.word	0x0804D3A0
	.word	0x0804D3B8
	.word	0x0804D3D8
	.word	0x0804D3F8
	.word	0x0804D418
	.word	0x0804D430
	.word	0x0804D450
	.word	0x0804D470
	.word	0x0804D490
	.word	0x0804D4A8
	.word	0x0804D4C8
	.word	0x0804D4E8
	.word	0x0804D508
	.word	0x0804D520
	.word	0x0804D540
	.word	0x0804D560
	.word	0x0804D580
	.word	0x0804D598
	.word	0x0804D5B8
	.word	0x0804D5D8
	.word	0x0804D5F8
	.word	0x0804D610
	.word	0x0804D630
	.word	0x0804D650
	.word	0x0804D670
	.word	0x0804D690
	.word	0x0804D6B0
	.word	0x0804D6C8
	.word	0x0804D6E8
	.word	0x0804D708
	.word	0x0804D728
	.word	0x0804D738
	.word	0x0804D750
	.word	0x0804D770
	.word	0x0804D790
	.word	0x0804D7B0
	.word	0x0804D7D0
	.word	0x0804D7F0
	.word	0x0804D800
	.word	0x0804D818
	.word	0x0804D838
	.word	0x080499A0
	.word	0xD0012E00
	.word	0xF895F004
	.word	0x008020D4
	.word	0x6820183C
	.word	0xF7C03014
	.word	0x0600F9F3
	.word	0xD1012800
	.word	0xF889F004
	.word	0x30146820
	.word	0xFA8EF7C0
	.word	0xF883F004
	.word	0x008921D4
	.word	0x6820187C
	.word	0xF7C03014
	.word	0x1A31F9D1
	.word	0xDB052900
	.word	0x30146820
	.word	0xFA02F7C0
	.word	0xF873F004
	.word	0x30146820
	.word	0xF7C04249
	.word	0xF004FA1D
	.word	0x22D4F86C
	.word	0x18BC0092
	.word	0x21BE6820
	.word	0x184000C9
	.word	0xFB5EF7C3
	.word	0x29001A31
	.word	0x6820DB07
	.word	0x00D222BE
	.word	0xF7C31880
	.word	0xF004FD3D
	.word	0x6820F858
	.word	0x00D222BE
	.word	0x42491880
	.word	0xFD56F7C3
	.word	0xF84FF004
	.word	0x008020D4
	.word	0x6820183C
	.word	0x00C92182
	.word	0xF7C21840
	.word	0x1A31FEBF
	.word	0xDB072900
	.word	0x22826820
	.word	0x188000D2
	.word	0xFFCCF7C2
	.word	0xF83BF004
	.word	0x22826820
	.word	0x188000D2
	.word	0xF7C24249
	.word	0xF004FFE5
	.word	0x21D4F832
	.word	0x18780089
	.word	0x42706801
	.word	0x0FC04330
	.word	0x18894A01
	.word	0xF826F004
	.word	0x00002148
	.word	0x008921D4
	.word	0x68001878
	.word	0x18804A0C
	.word	0xFE10F056
	.word	0x2C001C04
	.word	0xF004D101
	.word	0x2E00F818
	.word	0xF004D101
	.word	0xF054F814
	.word	0x0600FE73
	.word	0xD0012800
	.word	0xF80DF004
	.word	0xF0541C20
	.word	0xF004FE71
	.word	0x0000F808
	.word	0x00001CD4
	.word	0x008020D4
	.word	0x6820183C
	.word	0x006D25FA
	.word	0xF7C21940
	.word	0x0600FB8F
	.word	0xD0012800
	.word	0xFFF7F003
	.word	0xD1012E00
	.word	0xFFF3F003
	.word	0x19406820
	.word	0xFC7EF7C2
	.word	0xFFEDF003
	.word	0x008921D4
	.word	0x68021878
	.word	0x1812480B
	.word	0x1C312001
	.word	0x01094001
	.word	0x20117813
	.word	0x40184240
	.word	0x70104308
	.word	0xD00B2E00
	.word	0x008921D5
	.word	0x68001878
	.word	0xD1012800
	.word	0xFFD3F003
	.word	0xE03E2104
	.word	0x0000219C
	.word	0x009222D5
	.word	0x680018B8
	.word	0xD1012800
	.word	0xFFC7F003
	.word	0xF7CC2104
	.word	0xF003FECD
	.word	0x21D4FFC2
	.word	0x18780089
	.word	0x48076802
	.word	0x20011812
	.word	0x40011C31
	.word	0x78130049
	.word	0x42402003
	.word	0x43084018
	.word	0x2E007010
	.word	0xE023D114
	.word	0x0000219A
	.word	0x008921D4
	.word	0x68021878
	.word	0x1812480D
	.word	0x1C312001
	.word	0x00894001
	.word	0x20057813
	.word	0x40184240
	.word	0x70104308
	.word	0xD00F2E00
	.word	0x008921D5
	.word	0x68001878
	.word	0xD1012800
	.word	0xFF93F003
	.word	0x22002100
	.word	0xFE48F7CC
	.word	0xFF8DF003
	.word	0x000021A1
	.word	0x009222D5
	.word	0x680018B8
	.word	0xD1012800
	.word	0xFF83F003
	.word	0xF7CC2100
	.word	0xF003FE89
	.word	0x21D4FF7E
	.word	0x18780089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFC5CF7C2
	.word	0x008921D5
	.word	0xE00C1878
	.word	0x009222D4
	.word	0x680018B8
	.word	0x004921FA
	.word	0x1C311840
	.word	0xFCDEF7C2
	.word	0x009222D5
	.word	0x680018B8
	.word	0xD1012800
	.word	0xFF5FF003
	.word	0xF804F7CD
	.word	0xFF5BF003
	.word	0x008921D4
	.word	0x68001878
	.word	0x18804A03
	.word	0xF0561C31
	.word	0xF003FA15
	.word	0x0000FF50
	.word	0x00001CD4
	.word	0x008921D4
	.word	0x68021878
	.word	0x1812480F
	.word	0x1C312001
	.word	0x01094001
	.word	0x20117813
	.word	0x40184240
	.word	0x70104308
	.word	0xD1012E00
	.word	0xFF39F003
	.word	0x008921D5
	.word	0x68001878
	.word	0xD1012800
	.word	0xFF31F003
	.word	0xF7CC2100
	.word	0x1C02FF4B
	.word	0x21001C38
	.word	0x0000E0B8
	.word	0x0000219A
	.word	0x009222D4
	.word	0x680118B8
	.word	0x1809480D
	.word	0x780A01F3
	.word	0x4010207F
	.word	0x70084318
	.word	0xD1012E00
	.word	0xFF17F003
	.word	0x008921D5
	.word	0x68001878
	.word	0xD1012800
	.word	0xFF0FF003
	.word	0xF7CC2104
	.word	0x1C02FF29
	.word	0x21041C38
	.word	0x0000E096
	.word	0x0000219C
	.word	0x009222D4
	.word	0x680218B8
	.word	0x1812480F
	.word	0x1C312001
	.word	0x01494001
	.word	0x20217813
	.word	0x40184240
	.word	0x70104308
	.word	0xD1012E00
	.word	0xFEF1F003
	.word	0x008921D5
	.word	0x68001878
	.word	0xD1012800
	.word	0xFEE9F003
	.word	0xF7CC2103
	.word	0x1C02FF03
	.word	0x21031C38
	.word	0x0000E070
	.word	0x0000219D
	.word	0x009222D4
	.word	0x680218B8
	.word	0x1812480F
	.word	0x1C312001
	.word	0x00C94001
	.word	0x20097813
	.word	0x40184240
	.word	0x70104308
	.word	0xD1012E00
	.word	0xFECBF003
	.word	0x008921D5
	.word	0x68001878
	.word	0xD1012800
	.word	0xFEC3F003
	.word	0xF7CC2101
	.word	0x1C02FEDD
	.word	0x21011C38
	.word	0x0000E04A
	.word	0x0000219E
	.word	0x009222D4
	.word	0x680218B8
	.word	0x1812480F
	.word	0x1C312001
	.word	0x01494001
	.word	0x20217813
	.word	0x40184240
	.word	0x70104308
	.word	0xD1012E00
	.word	0xFEA5F003
	.word	0x008921D5
	.word	0x68001878
	.word	0xD1012800
	.word	0xFE9DF003
	.word	0xF7CC2100
	.word	0x1C02FEB7
	.word	0x21001C38
	.word	0x0000E024
	.word	0x000021A1
	.word	0x009222D4
	.word	0x680218B8
	.word	0x18124813
	.word	0x1C312001
	.word	0x00C94001
	.word	0x20097813
	.word	0x40184240
	.word	0x70104308
	.word	0xD1012E00
	.word	0xFE7FF003
	.word	0x008921D5
	.word	0x68001878
	.word	0xD1012800
	.word	0xFE77F003
	.word	0xF7CC2102
	.word	0x1C02FE91
	.word	0x21021C38
	.word	0xFB44F004
	.word	0xD1012800
	.word	0xFE6BF003
	.word	0xF890F051
	.word	0xFE67F003
	.word	0x000021A2
	.word	0x90002001
	.word	0x2000A901
	.word	0x1C387008
	.word	0x22132146
	.word	0x2002E220
	.word	0xA9019000
	.word	0x70082000
	.word	0x21471C38
	.word	0xE2172213
	.word	0x90002003
	.word	0x2000A901
	.word	0x1C387008
	.word	0x22132149
	.word	0x2004E20E
	.word	0xA9019000
	.word	0x70082000
	.word	0x214A1C38
	.word	0xE2052213
	.word	0x90002005
	.word	0x2000A901
	.word	0x1C387008
	.word	0x2213214B
	.word	0x2006E1FC
	.word	0xA9019000
	.word	0x70082000
	.word	0x214C1C38
	.word	0xE1F32213
	.word	0x90002001
	.word	0x2000A901
	.word	0x1C387008
	.word	0x2203214E
	.word	0x2002E1EA
	.word	0xA9019000
	.word	0x70082000
	.word	0x214F1C38
	.word	0xE1E12203
	.word	0x90002003
	.word	0x2000A901
	.word	0x1C387008
	.word	0x22032150
	.word	0x2004E1D8
	.word	0xA9019000
	.word	0x70082000
	.word	0x21521C38
	.word	0xE1CF2203
	.word	0x90002005
	.word	0x2000A901
	.word	0x1C387008
	.word	0x22032154
	.word	0x2006E1C6
	.word	0xA9019000
	.word	0x70082000
	.word	0x21551C38
	.word	0xE1BD2203
	.word	0x90002001
	.word	0x2000A901
	.word	0x1C387008
	.word	0x22192157
	.word	0x2002E1B4
	.word	0xA9019000
	.word	0x70082000
	.word	0x21581C38
	.word	0xE1AB2219
	.word	0x90002003
	.word	0x2000A901
	.word	0x1C387008
	.word	0x2219215A
	.word	0x2004E1A2
	.word	0xA9019000
	.word	0x70082000
	.word	0x215C1C38
	.word	0xE1992219
	.word	0x90002005
	.word	0x2000A901
	.word	0x1C387008
	.word	0x2219215E
	.word	0x2006E190
	.word	0xA9019000
	.word	0x70082000
	.word	0x215F1C38
	.word	0xE1872219
	.word	0x90002001
	.word	0x2000A901
	.word	0x1C387008
	.word	0x220C2161
	.word	0x2002E17E
	.word	0xA9019000
	.word	0x70082000
	.word	0x21621C38
	.word	0xE175220C
	.word	0x90002003
	.word	0x2000A901
	.word	0x1C387008
	.word	0x220C2164
	.word	0x2004E16C
	.word	0xA9019000
	.word	0x70082000
	.word	0x21651C38
	.word	0xE163220C
	.word	0x90002005
	.word	0x2000A901
	.word	0x1C387008
	.word	0x220C2166
	.word	0x2006E15A
	.word	0xA9019000
	.word	0x70082000
	.word	0x21671C38
	.word	0xE151220C
	.word	0x90002001
	.word	0x2000A901
	.word	0x1C387008
	.word	0xE1482169
	.word	0x90002002
	.word	0x2000A901
	.word	0x1C387008
	.word	0xE140216A
	.word	0x90002003
	.word	0x2000A901
	.word	0x1C387008
	.word	0xE138216B
	.word	0x90002004
	.word	0x2000A901
	.word	0x1C387008
	.word	0xE130216D
	.word	0x90002005
	.word	0x2000A901
	.word	0x1C387008
	.word	0xE128216E
	.word	0x90002006
	.word	0x2000A901
	.word	0x1C387008
	.word	0xE120216F
	.word	0x004921B9
	.word	0x90002005
	.word	0x2000AA01
	.word	0x1C387010
	.word	0xE117221F
	.word	0x20064904
	.word	0xAA019000
	.word	0x70102000
	.word	0x221F1C38
	.word	0x0000E10E
	.word	0x00000173
	.word	0x91002101
	.word	0x7001A801
	.word	0x21711C38
	.word	0xE1032213
	.word	0x90002002
	.word	0x2001A901
	.word	0x1C387008
	.word	0x22132172
	.word	0x2003E0FA
	.word	0xA9019000
	.word	0x70082001
	.word	0x21731C38
	.word	0xE0F12213
	.word	0x90002004
	.word	0x2001A901
	.word	0x1C387008
	.word	0x22132174
	.word	0x2005E0E8
	.word	0xA9019000
	.word	0x70082001
	.word	0x21751C38
	.word	0xE0DF2213
	.word	0x90002005
	.word	0x2001A901
	.word	0x1C387008
	.word	0x22132176
	.word	0x2005E0D6
	.word	0xA9019000
	.word	0x70082001
	.word	0x21771C38
	.word	0xE0CD2213
	.word	0x91002101
	.word	0x7001A801
	.word	0x217A1C38
	.word	0xE0C52203
	.word	0x90002002
	.word	0x2001A901
	.word	0x1C387008
	.word	0x2203217B
	.word	0x2003E0BC
	.word	0xA9019000
	.word	0x70082001
	.word	0x217C1C38
	.word	0xE0B32203
	.word	0x90002004
	.word	0x2001A901
	.word	0x1C387008
	.word	0x2203217D
	.word	0x2005E0AA
	.word	0xA9019000
	.word	0x70082001
	.word	0x217E1C38
	.word	0xE0A12203
	.word	0x90002005
	.word	0x2001A901
	.word	0x1C387008
	.word	0x2203217F
	.word	0x2101E098
	.word	0xA8019100
	.word	0x1C387001
	.word	0x22192182
	.word	0x2002E090
	.word	0xA9019000
	.word	0x70082001
	.word	0x21831C38
	.word	0xE0872219
	.word	0x90002003
	.word	0x2001A901
	.word	0x1C387008
	.word	0x22192184
	.word	0x2004E07E
	.word	0xA9019000
	.word	0x70082001
	.word	0x21851C38
	.word	0xE0752219
	.word	0x90002005
	.word	0x2001A901
	.word	0x1C387008
	.word	0x22192186
	.word	0x2005E06C
	.word	0xA9019000
	.word	0x70082001
	.word	0x21871C38
	.word	0xE0632219
	.word	0x91002101
	.word	0x7001A801
	.word	0x218A1C38
	.word	0xE05B220C
	.word	0x90002002
	.word	0x2001A901
	.word	0x1C387008
	.word	0x220C218B
	.word	0x2003E052
	.word	0xA9019000
	.word	0x70082001
	.word	0x218C1C38
	.word	0xE049220C
	.word	0x90002004
	.word	0x2001A901
	.word	0x1C387008
	.word	0x220C218D
	.word	0x2005E040
	.word	0xA9019000
	.word	0x70082001
	.word	0x218E1C38
	.word	0xE037220C
	.word	0x90002005
	.word	0x2001A901
	.word	0x1C387008
	.word	0x220C218F
	.word	0x2101E02E
	.word	0xA8019100
	.word	0x1C387001
	.word	0xE0262192
	.word	0x90002002
	.word	0x2001A901
	.word	0x1C387008
	.word	0xE01E2193
	.word	0x90002003
	.word	0x2001A901
	.word	0x1C387008
	.word	0xE0162194
	.word	0x90002004
	.word	0x2001A901
	.word	0x1C387008
	.word	0xE00E2195
	.word	0x90002005
	.word	0x2001A901
	.word	0x1C387008
	.word	0xE0062196
	.word	0x90002005
	.word	0x2001A901
	.word	0x1C387008
	.word	0x22152197
	.word	0xF7FB1C33
	.word	0xF003F963
	.word	0x22D4FC36
	.word	0x18B80092
	.word	0x48056801
	.word	0x20031809
	.word	0x00734006
	.word	0x2007780A
	.word	0xF0034240
	.word	0x0000FC25
	.word	0x0000215A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF003203F
	.word	0x0000FC17
	.word	0x0000215A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFC06F003
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF003203F
	.word	0x0000FBF9
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFBE8F003
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0034330
	.word	0x0000FBD9
	.word	0x0000215A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFBC6F003
	.word	0x0000215A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFBB6F003
	.word	0x0000215A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0034330
	.word	0x0000FBA7
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0073
	.word	0x42402003
	.word	0xFB94F003
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xFB84F003
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xFB74F003
	.word	0x0000215B
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0034330
	.word	0x0000FB65
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFB52F003
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xFB42F003
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01F3
	.word	0xF003207F
	.word	0x0000FB35
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0073
	.word	0x42402003
	.word	0xFB24F003
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFB14F003
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xFB04F003
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0034A01
	.word	0x0000FAF4
	.word	0x0000215C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0034330
	.word	0x0000FAEB
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xFAD8F003
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xFAC8F003
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFAB8F003
	.word	0x0000215D
	.word	0x008921D4
	.word	0x68031878
	.word	0x189B4A04
	.word	0x40312103
	.word	0x681803C9
	.word	0xF0024A02
	.word	0x0000FCDC
	.word	0x0000215C
	.word	0xFFFE7FFF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFA96F003
	.word	0x0000215E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFA86F003
	.word	0x0000215E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFA76F003
	.word	0x0000215E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0024802
	.word	0x0000FEBE
	.word	0x0000215E
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFA54F003
	.word	0x0000215F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFA44F003
	.word	0x0000215F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFA34F003
	.word	0x0000215F
	.word	0x008921D4
	.word	0x68031878
	.word	0x1C312501
	.word	0x4A084029
	.word	0x01C9189C
	.word	0x207F7822
	.word	0x43084010
	.word	0x08717020
	.word	0x181B4804
	.word	0x781A4029
	.word	0x42402002
	.word	0xFD89F002
	.word	0x0000215F
	.word	0x00002160
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFA08F003
	.word	0x00002160
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF9F8F003
	.word	0x00002160
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF9E8F003
	.word	0x00002160
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0024802
	.word	0x0000FE30
	.word	0x00002160
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xF9C6F003
	.word	0x00002161
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF9B6F003
	.word	0x00002161
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF9A6F003
	.word	0x00002161
	.word	0x008921D4
	.word	0x68031878
	.word	0x189B4A04
	.word	0x40312103
	.word	0x681803C9
	.word	0xF0024A02
	.word	0x0000FBCA
	.word	0x00002160
	.word	0xFFFE7FFF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xF984F003
	.word	0x00002162
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF974F003
	.word	0x00002162
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF964F003
	.word	0x00002162
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0024802
	.word	0x0000FDAC
	.word	0x00002162
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xF942F003
	.word	0x00002163
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF932F003
	.word	0x00002163
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF922F003
	.word	0x00002163
	.word	0x008921D4
	.word	0x68031878
	.word	0x1C312501
	.word	0x4A084029
	.word	0x01C9189C
	.word	0x207F7822
	.word	0x43084010
	.word	0x08717020
	.word	0x181B4804
	.word	0x781A4029
	.word	0x42402002
	.word	0xFC77F002
	.word	0x00002163
	.word	0x00002164
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xF8F6F003
	.word	0x00002164
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF8E6F003
	.word	0x00002164
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF8D6F003
	.word	0x00002164
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0024802
	.word	0x0000FD1E
	.word	0x00002164
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xF8B4F003
	.word	0x00002165
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF8A4F003
	.word	0x00002165
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF894F003
	.word	0x00002165
	.word	0x008921D4
	.word	0x68031878
	.word	0x189B4A04
	.word	0x40312103
	.word	0x681803C9
	.word	0xF0024A02
	.word	0x0000FAB8
	.word	0x00002164
	.word	0xFFFE7FFF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xF872F003
	.word	0x00002166
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF862F003
	.word	0x00002166
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF852F003
	.word	0x00002166
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0024802
	.word	0x0000FC9A
	.word	0x00002166
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xF830F003
	.word	0x00002167
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF820F003
	.word	0x00002167
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF810F003
	.word	0x00002167
	.word	0x008921D4
	.word	0x68031878
	.word	0x1C312501
	.word	0x4A084029
	.word	0x01C9189C
	.word	0x207F7822
	.word	0x43084010
	.word	0x08717020
	.word	0x181B4804
	.word	0x781A4029
	.word	0x42402002
	.word	0xFB65F002
	.word	0x00002167
	.word	0x00002168
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFFE4F002
	.word	0x00002168
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFFD4F002
	.word	0x00002168
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFFC4F002
	.word	0x00002168
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0024802
	.word	0x0000FC0C
	.word	0x00002168
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FFA3
	.word	0x00002197
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFF90F002
	.word	0x00002169
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFF80F002
	.word	0x00002169
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFF70F002
	.word	0x00002169
	.word	0x008921D4
	.word	0x68031878
	.word	0x189B4A04
	.word	0x40312103
	.word	0x681803C9
	.word	0xF0024A02
	.word	0x0000F994
	.word	0x00002168
	.word	0xFFFE7FFF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFF4EF002
	.word	0x0000216A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFF3EF002
	.word	0x0000216A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFF2EF002
	.word	0x0000216A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0024802
	.word	0x0000FB76
	.word	0x0000216A
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFF0CF002
	.word	0x0000216B
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFEFCF002
	.word	0x0000216B
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFEECF002
	.word	0x0000216B
	.word	0x008921D4
	.word	0x68031878
	.word	0x1C312501
	.word	0x4A084029
	.word	0x01C9189C
	.word	0x207F7822
	.word	0x43084010
	.word	0x08717020
	.word	0x181B4804
	.word	0x781A4029
	.word	0x42402002
	.word	0xFA41F002
	.word	0x0000216B
	.word	0x0000216C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFEC0F002
	.word	0x0000216C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFEB0F002
	.word	0x0000216C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFEA0F002
	.word	0x0000216C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0024802
	.word	0x0000FAE8
	.word	0x0000216C
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFE7EF002
	.word	0x0000216D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFE6EF002
	.word	0x0000216D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFE5EF002
	.word	0x0000216D
	.word	0x008921D4
	.word	0x68031878
	.word	0x189B4A04
	.word	0x40312103
	.word	0x681803C9
	.word	0xF0024A02
	.word	0x0000F882
	.word	0x0000216C
	.word	0xFFFE7FFF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFE3CF002
	.word	0x0000216E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFE2CF002
	.word	0x0000216E
	.word	0x008921D4
	.word	0x68031878
	.word	0x1C31200F
	.word	0x4A064001
	.word	0x0109189C
	.word	0x40107822
	.word	0x70204308
	.word	0x20070931
	.word	0xF0024A02
	.word	0x0000F982
	.word	0x0000216F
	.word	0x00002170
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFE04F002
	.word	0x00002170
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFDF4F002
	.word	0x00002170
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0024802
	.word	0x0000FA3C
	.word	0x00002170
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFDD2F002
	.word	0x00002171
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFDC2F002
	.word	0x00002171
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFDB2F002
	.word	0x00002171
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01F3
	.word	0xF002207F
	.word	0x0000FDA5
	.word	0x00002171
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FD95
	.word	0x00002172
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFD82F002
	.word	0x00002172
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFD72F002
	.word	0x00002172
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF002203F
	.word	0x0000FD65
	.word	0x00002172
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FD55
	.word	0x00002173
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFD42F002
	.word	0x00002173
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFD32F002
	.word	0x00002173
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF002203F
	.word	0x0000FD25
	.word	0x00002173
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FD15
	.word	0x00002174
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFD02F002
	.word	0x00002174
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFCF2F002
	.word	0x00002174
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF002203F
	.word	0x0000FCE5
	.word	0x00002174
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FCD5
	.word	0x00002175
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFCC2F002
	.word	0x00002175
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xFCB2F002
	.word	0x00002175
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xFCA2F002
	.word	0x00002175
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0024A01
	.word	0x0000FC92
	.word	0x00002175
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01F3
	.word	0xF002207F
	.word	0x0000FC8B
	.word	0x00002175
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FC7B
	.word	0x00002176
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFC68F002
	.word	0x00002176
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFC58F002
	.word	0x00002176
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFC48F002
	.word	0x00002176
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0024802
	.word	0x0000F890
	.word	0x00002176
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFC26F002
	.word	0x00002177
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFC16F002
	.word	0x00002177
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFC06F002
	.word	0x00002177
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF002203F
	.word	0x0000FBF9
	.word	0x00002177
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FBE9
	.word	0x00002178
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFBD6F002
	.word	0x00002178
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062007
	.word	0x780A00F3
	.word	0x42402039
	.word	0xFBC6F002
	.word	0x00002178
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF002203F
	.word	0x0000FBB9
	.word	0x00002178
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FBA9
	.word	0x00002179
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFB96F002
	.word	0x00002179
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFB86F002
	.word	0x00002179
	.word	0x008921D4
	.word	0x68031878
	.word	0x189B4A04
	.word	0x4031210F
	.word	0x68180389
	.word	0xF0014A02
	.word	0x0000FDAA
	.word	0x00002178
	.word	0xFFFC3FFF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xFB64F002
	.word	0x0000217A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFB54F002
	.word	0x0000217A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFB44F002
	.word	0x0000217A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01F3
	.word	0xF002207F
	.word	0x0000FB37
	.word	0x0000217A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x4006201F
	.word	0x2020780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FB27
	.word	0x0000217B
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFB14F002
	.word	0x0000217B
	.word	0x008921D4
	.word	0x68031878
	.word	0x1C312501
	.word	0x4A084029
	.word	0x01C9189C
	.word	0x207F7822
	.word	0x43084010
	.word	0x08717020
	.word	0x181B4804
	.word	0x781A4029
	.word	0x42402002
	.word	0xFE69F001
	.word	0x0000217B
	.word	0x0000217C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFAE8F002
	.word	0x0000217C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFAD8F002
	.word	0x0000217C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFAC8F002
	.word	0x0000217C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01F3
	.word	0xF002207F
	.word	0x0000FABB
	.word	0x0000217C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FAAB
	.word	0x0000217D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFA98F002
	.word	0x0000217D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFA88F002
	.word	0x0000217D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF002203F
	.word	0x0000FA7B
	.word	0x0000217D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FA6B
	.word	0x0000217E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFA58F002
	.word	0x0000217E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFA48F002
	.word	0x0000217E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF002203F
	.word	0x0000FA3B
	.word	0x0000217E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000FA2B
	.word	0x0000217F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFA18F002
	.word	0x0000217F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFA08F002
	.word	0x0000217F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF002203F
	.word	0x0000F9FB
	.word	0x0000217F
	.word	0x008921D4
	.word	0x68011878
	.word	0x01922286
	.word	0x20031889
	.word	0x780A4006
	.word	0x42402004
	.word	0x43304010
	.word	0xF9EAF002
	.word	0x008921D4
	.word	0x68011878
	.word	0x01922286
	.word	0x20031889
	.word	0x00B34006
	.word	0x200D780A
	.word	0xF0024240
	.word	0x21D4F9D9
	.word	0x18780089
	.word	0x22866801
	.word	0x18890192
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xF9CAF002
	.word	0x008921D4
	.word	0x68011878
	.word	0x01922286
	.word	0x01B31889
	.word	0x203F780A
	.word	0xF9BEF002
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000F9B1
	.word	0x00002181
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xF99EF002
	.word	0x00002181
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xF98EF002
	.word	0x00002181
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF002203F
	.word	0x0000F981
	.word	0x00002181
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000F971
	.word	0x00002182
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xF95EF002
	.word	0x00002182
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF94EF002
	.word	0x00002182
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF93EF002
	.word	0x00002182
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0014802
	.word	0x0000FD86
	.word	0x00002182
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xF91CF002
	.word	0x00002183
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF90CF002
	.word	0x00002183
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF8FCF002
	.word	0x00002183
	.word	0x008921D4
	.word	0x68031878
	.word	0x1C312501
	.word	0x4A084029
	.word	0x01C9189C
	.word	0x207F7822
	.word	0x43084010
	.word	0x08717020
	.word	0x181B4804
	.word	0x781A4029
	.word	0x42402002
	.word	0xFC51F001
	.word	0x00002183
	.word	0x00002184
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0073
	.word	0x42402003
	.word	0xF8D0F002
	.word	0x00002184
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xF8C0F002
	.word	0x00002184
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xF8B0F002
	.word	0x00002184
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF002203F
	.word	0x0000F8A3
	.word	0x00002184
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000F893
	.word	0x00002185
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xF880F002
	.word	0x00002185
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xF870F002
	.word	0x00002185
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF002203F
	.word	0x0000F863
	.word	0x00002185
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0024330
	.word	0x0000F853
	.word	0x00002186
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062007
	.word	0x780A00B3
	.word	0x4240201D
	.word	0xF840F002
	.word	0x00002186
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF830F002
	.word	0x00002186
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0014802
	.word	0x0000FC78
	.word	0x00002186
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xF80EF002
	.word	0x00002187
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFFFEF001
	.word	0x00002187
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFFEEF001
	.word	0x00002187
	.word	0x008921D4
	.word	0x68031878
	.word	0x1C312501
	.word	0x4A084029
	.word	0x01C9189C
	.word	0x207F7822
	.word	0x43084010
	.word	0x08717020
	.word	0x181B4804
	.word	0x781A4029
	.word	0x42402002
	.word	0xFB43F001
	.word	0x00002187
	.word	0x00002188
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFFC2F001
	.word	0x00002188
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFFB2F001
	.word	0x00002188
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFFA2F001
	.word	0x00002188
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062007
	.word	0x880A01F3
	.word	0xF0014802
	.word	0x0000FBEA
	.word	0x00002188
	.word	0xFFFFFC7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFF80F001
	.word	0x00002189
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFF70F001
	.word	0x00002189
	.word	0x008921D4
	.word	0x68031878
	.word	0x189B4A04
	.word	0x4031210F
	.word	0x68180389
	.word	0xF0014A02
	.word	0x0000F994
	.word	0x00002188
	.word	0xFFFC3FFF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFF4EF001
	.word	0x0000218A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFF3EF001
	.word	0x0000218A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FF31
	.word	0x0000218A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FF21
	.word	0x0000218B
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFF0EF001
	.word	0x0000218B
	.word	0x008921D4
	.word	0x68031878
	.word	0x40312107
	.word	0x189C4A08
	.word	0x78220149
	.word	0x4010201F
	.word	0x70204308
	.word	0x200108F1
	.word	0x189B4A04
	.word	0x781A4001
	.word	0xF0013803
	.word	0x0000FA64
	.word	0x0000218B
	.word	0x0000218C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFEE2F001
	.word	0x0000218C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFED2F001
	.word	0x0000218C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFEC2F001
	.word	0x0000218C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0014802
	.word	0x0000FB0A
	.word	0x0000218C
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFEA0F001
	.word	0x0000218D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFE90F001
	.word	0x0000218D
	.word	0x008921D4
	.word	0x68031878
	.word	0x189B4A04
	.word	0x4031210F
	.word	0x68180349
	.word	0xF0014A02
	.word	0x0000F8B4
	.word	0x0000218C
	.word	0xFFFE1FFF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFE6EF001
	.word	0x0000218E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFE5EF001
	.word	0x0000218E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xFE4EF001
	.word	0x0000218E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FE41
	.word	0x0000218E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FE31
	.word	0x0000218F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFE1EF001
	.word	0x0000218F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFE0EF001
	.word	0x0000218F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FE01
	.word	0x0000218F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FDF1
	.word	0x00002190
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFDDEF001
	.word	0x00002190
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFDCEF001
	.word	0x00002190
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FDC1
	.word	0x00002190
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FDB1
	.word	0x00002191
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFD9EF001
	.word	0x00002191
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFD8EF001
	.word	0x00002191
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FD81
	.word	0x00002191
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FD71
	.word	0x00002192
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFD5EF001
	.word	0x00002192
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFD4EF001
	.word	0x00002192
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FD41
	.word	0x00002192
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FD31
	.word	0x00002193
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFD1EF001
	.word	0x00002193
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFD0EF001
	.word	0x00002193
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FD01
	.word	0x00002193
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FCF1
	.word	0x00002194
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFCDEF001
	.word	0x00002194
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFCCEF001
	.word	0x00002194
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FCC1
	.word	0x00002194
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FCB1
	.word	0x00002195
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FCA1
	.word	0x00002195
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FC91
	.word	0x00002196
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFC7EF001
	.word	0x00002196
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFC6EF001
	.word	0x00002196
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FC61
	.word	0x00002196
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFC50F001
	.word	0x00002197
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFC40F001
	.word	0x00002197
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FC33
	.word	0x00002197
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FC23
	.word	0x00002198
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFC10F001
	.word	0x00002198
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFC00F001
	.word	0x00002198
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FBF3
	.word	0x00002198
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FBE3
	.word	0x00002199
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xFBD0F001
	.word	0x00002199
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFBC0F001
	.word	0x00002199
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xFBB0F001
	.word	0x00002199
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xFBA0F001
	.word	0x00002199
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0014A01
	.word	0x0000FB90
	.word	0x00002199
	.word	0x008921D4
	.word	0x68031878
	.word	0x189B4A04
	.word	0x40312103
	.word	0x681803C9
	.word	0xF0004A02
	.word	0x0000FDBA
	.word	0x00002198
	.word	0xFFFE7FFF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFB74F001
	.word	0x0000219A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFB64F001
	.word	0x0000219A
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0004802
	.word	0x0000FFAC
	.word	0x0000219A
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062007
	.word	0x780A0073
	.word	0x4240200F
	.word	0xFB42F001
	.word	0x0000219B
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFB32F001
	.word	0x0000219B
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0014A01
	.word	0x0000FB22
	.word	0x0000219B
	.word	0x008921D4
	.word	0x68031878
	.word	0x40312101
	.word	0x189C4A08
	.word	0x782201C9
	.word	0x4010207F
	.word	0x70204308
	.word	0x20030871
	.word	0x189B4A04
	.word	0x781A4001
	.word	0xF0003807
	.word	0x0000FE7E
	.word	0x0000219B
	.word	0x0000219C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFAFCF001
	.word	0x0000219C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFAECF001
	.word	0x0000219C
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FADD
	.word	0x0000219D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xFACAF001
	.word	0x0000219D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFABAF001
	.word	0x0000219D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FAAD
	.word	0x0000219D
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FA9D
	.word	0x0000219E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFA8AF001
	.word	0x0000219E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFA7AF001
	.word	0x0000219E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062007
	.word	0x880A01B3
	.word	0xF0004802
	.word	0x0000FEC2
	.word	0x0000219E
	.word	0xFFFFFE3F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFA58F001
	.word	0x0000219F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFA48F001
	.word	0x0000219F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xFA38F001
	.word	0x0000219F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000FA2B
	.word	0x0000219F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000FA1B
	.word	0x000021A0
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xFA08F001
	.word	0x000021A0
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xF9F8F001
	.word	0x000021A0
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xF9E8F001
	.word	0x000021A0
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF9D8F001
	.word	0x000021A0
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062007
	.word	0x880A01F3
	.word	0xF0004802
	.word	0x0000FE20
	.word	0x000021CA
	.word	0xFFFFFC7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000F9B7
	.word	0x000021A1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF9A4F001
	.word	0x000021A1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000F997
	.word	0x000021A1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000F987
	.word	0x000021A2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xF974F001
	.word	0x000021A2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xF964F001
	.word	0x000021A2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01B3
	.word	0xF001203F
	.word	0x0000F957
	.word	0x000021A2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000F947
	.word	0x000021A3
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xF934F001
	.word	0x000021A3
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0xF924F001
	.word	0x000021A3
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0014A01
	.word	0x0000F914
	.word	0x000021A3
	.word	0x008921D4
	.word	0x68031878
	.word	0x1C312501
	.word	0x4A084029
	.word	0x01C9189C
	.word	0x207F7822
	.word	0x43084010
	.word	0x08717020
	.word	0x181B4804
	.word	0x781A4029
	.word	0x42402002
	.word	0xFC6FF000
	.word	0x000021A3
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0073
	.word	0x42402003
	.word	0xF8EEF001
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xF8DEF001
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xF8CEF001
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF8BEF001
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01F3
	.word	0xF001207F
	.word	0x0000F8B1
	.word	0x000021A4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0014330
	.word	0x0000F8A1
	.word	0x000021A5
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xF88EF001
	.word	0x000021A5
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xF87EF001
	.word	0x000021A5
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xF86EF001
	.word	0x000021A5
	.word	0x008921D4
	.word	0x68031878
	.word	0x189B4A03
	.word	0x40312107
	.word	0x681803C9
	.word	0xE2924A01
	.word	0x000021A4
	.word	0xFFFC7FFF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xF84EF001
	.word	0x000021A6
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xF83EF001
	.word	0x000021A6
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xF82EF001
	.word	0x000021A6
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xF81EF001
	.word	0x000021A6
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0014A01
	.word	0x0000F80E
	.word	0x000021A6
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x880A01F3
	.word	0xF0004802
	.word	0x0000FC5C
	.word	0x000021A6
	.word	0xFFFFFE7F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFFF2F000
	.word	0x000021A7
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFFE2F000
	.word	0x000021A7
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0173
	.word	0x42402061
	.word	0xFFD2F000
	.word	0x000021A7
	.word	0x008921D4
	.word	0x68031878
	.word	0x1C312501
	.word	0x4A084029
	.word	0x01C9189C
	.word	0x207F7822
	.word	0x43084010
	.word	0x08717020
	.word	0x181B4804
	.word	0x781A4029
	.word	0x42402002
	.word	0x0000E327
	.word	0x000021A7
	.word	0x000021A8
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFFA6F000
	.word	0x000021A8
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00F3
	.word	0x42402019
	.word	0xFF96F000
	.word	0x000021A8
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A0173
	.word	0xF000201F
	.word	0x0000FF89
	.word	0x000021A8
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xF0004330
	.word	0x0000FF79
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0xFF66F000
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xFF56F000
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xFF46F000
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0004A01
	.word	0x0000FF36
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01F3
	.word	0xF000207F
	.word	0x0000FF2F
	.word	0x000021A9
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0004330
	.word	0x0000FF1F
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0073
	.word	0x42402003
	.word	0xFF0CF000
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xFEFCF000
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFEECF000
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xFEDCF000
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xFECCF000
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0004A01
	.word	0x0000FEBC
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01F3
	.word	0xF000207F
	.word	0x0000FEB5
	.word	0x000021AA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0004330
	.word	0x0000FEA5
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0073
	.word	0x42402003
	.word	0xFE92F000
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xFE82F000
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFE72F000
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x400620FF
	.word	0x880A01B3
	.word	0xE2BA4801
	.word	0x000021B4
	.word	0xFFFFC03F
	.word	0x008921D4
	.word	0x68031878
	.word	0xE0864A00
	.word	0x000021B4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x400620FF
	.word	0x880A01B3
	.word	0xE2A24801
	.word	0x000021B6
	.word	0xFFFFC03F
	.word	0x008921D4
	.word	0x68031878
	.word	0x40312103
	.word	0x189C4A08
	.word	0x78220189
	.word	0x1C28253F
	.word	0x43084010
	.word	0x08B17020
	.word	0x181B4804
	.word	0x781A4029
	.word	0x42402040
	.word	0x0000E19F
	.word	0x000021B7
	.word	0x000021B8
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x400620FF
	.word	0x880A01B3
	.word	0xE2764801
	.word	0x000021B8
	.word	0xFFFFC03F
	.word	0x008921D4
	.word	0x68031878
	.word	0xE0424A00
	.word	0x000021B8
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x400620FF
	.word	0x880A01B3
	.word	0xE25E4801
	.word	0x000021BA
	.word	0xFFFFC03F
	.word	0x008921D4
	.word	0x68031878
	.word	0x40312103
	.word	0x189C4A08
	.word	0x78220189
	.word	0x1C28253F
	.word	0x43084010
	.word	0x08B17020
	.word	0x181B4804
	.word	0x781A4029
	.word	0x42402040
	.word	0x0000E15B
	.word	0x000021BB
	.word	0x000021BC
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x400620FF
	.word	0x880A01B3
	.word	0xE2324801
	.word	0x000021BC
	.word	0xFFFFC03F
	.word	0x008921D4
	.word	0x68031878
	.word	0x189B4A05
	.word	0x403121FF
	.word	0x68180389
	.word	0x40104A03
	.word	0x60184308
	.word	0xFDCBF000
	.word	0x000021BC
	.word	0xFFC03FFF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x400620FF
	.word	0x880A01B3
	.word	0xE20E4801
	.word	0x000021BE
	.word	0xFFFFC03F
	.word	0x008921D4
	.word	0x68031878
	.word	0x40312103
	.word	0x189C4A08
	.word	0x78220189
	.word	0x1C28253F
	.word	0x43084010
	.word	0x08B17020
	.word	0x01802087
	.word	0x4029181B
	.word	0x2040781A
	.word	0xE10A4240
	.word	0x000021BF
	.word	0x008921D4
	.word	0x68011878
	.word	0x01922287
	.word	0x20071889
	.word	0x01B34006
	.word	0x4801880A
	.word	0x0000E1E3
	.word	0xFFFFFE3F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0073
	.word	0x42402007
	.word	0xFD7CF000
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFD6CF000
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xFD5CF000
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xFD4CF000
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0004A01
	.word	0x0000FD3C
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01F3
	.word	0xF000207F
	.word	0x0000FD35
	.word	0x000021C1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0004330
	.word	0x0000FD25
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0073
	.word	0x42402003
	.word	0xFD12F000
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xFD02F000
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFCF2F000
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xFCE2F000
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xFCD2F000
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0004A01
	.word	0x0000FCC2
	.word	0x000021C2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x4006200F
	.word	0x880A01F3
	.word	0xE1104801
	.word	0x000021C2
	.word	0xFFFFF87F
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x4006200F
	.word	0x780A00F3
	.word	0x42402079
	.word	0xFCA8F000
	.word	0x000021C3
	.word	0x008921D4
	.word	0x68031878
	.word	0x40312101
	.word	0x189C4A09
	.word	0x782201C9
	.word	0x4010207F
	.word	0x70204308
	.word	0x20070871
	.word	0x189B4A05
	.word	0x781A4001
	.word	0x4010380F
	.word	0x70184308
	.word	0xFC8FF000
	.word	0x000021C3
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFC7AF000
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xFC6AF000
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xFC5AF000
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0004A01
	.word	0x0000FC4A
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01F3
	.word	0xF000207F
	.word	0x0000FC43
	.word	0x000021C4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0004330
	.word	0x0000FC33
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0073
	.word	0x42402003
	.word	0xFC20F000
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0xFC10F000
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0xFC00F000
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0xFBF0F000
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0xFBE0F000
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68011878
	.word	0xF0004A01
	.word	0x0000FBD0
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A03
	.word	0x780A01F3
	.word	0xF000207F
	.word	0x0000FBC9
	.word	0x000021C5
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xF0004330
	.word	0x0000FBB9
	.word	0x000021C6
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A05
	.word	0x400620FF
	.word	0x880A0073
	.word	0x40104803
	.word	0x80084318
	.word	0xFBA7F000
	.word	0x000021C6
	.word	0xFFFFFE01
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0073
	.word	0x42402003
	.word	0x0000E392
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0x0000E382
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0x0000E372
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0x0000E362
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0x0000E352
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68011878
	.word	0xE3424A00
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A01F3
	.word	0xE33D207F
	.word	0x000021C7
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xE32F4330
	.word	0x000021C8
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0073
	.word	0x42402003
	.word	0x0000E31E
	.word	0x000021C8
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0x0000E30E
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A01B3
	.word	0xE301203F
	.word	0x000021AB
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xE2F34330
	.word	0x000021AC
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0x0000E2E2
	.word	0x000021AC
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0x0000E2D2
	.word	0x000021AC
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A01B3
	.word	0xE2C5203F
	.word	0x000021AC
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xE2B74330
	.word	0x000021AD
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0x0000E2A6
	.word	0x000021AD
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0x0000E296
	.word	0x000021AD
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A01B3
	.word	0xE289203F
	.word	0x000021AD
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xE27B4330
	.word	0x000021AE
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0x0000E26A
	.word	0x000021AE
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0x0000E25A
	.word	0x000021AE
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A01B3
	.word	0xE24D203F
	.word	0x000021AE
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xE23F4330
	.word	0x000021AF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0x0000E22E
	.word	0x000021AF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0x0000E21E
	.word	0x000021AF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A01B3
	.word	0xE211203F
	.word	0x000021AF
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xE2034330
	.word	0x000021B0
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0x0000E1F2
	.word	0x000021B0
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0x0000E1E2
	.word	0x000021B0
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A01B3
	.word	0xE1D5203F
	.word	0x000021B0
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xE1C74330
	.word	0x000021B1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0x0000E1B6
	.word	0x000021B1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0x0000E1A6
	.word	0x000021B1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A01B3
	.word	0xE199203F
	.word	0x000021B1
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xE18B4330
	.word	0x000021B2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0x0000E17A
	.word	0x000021B2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0x0000E16A
	.word	0x000021B2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A01B3
	.word	0xE15D203F
	.word	0x000021B2
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xE14F4330
	.word	0x000021B3
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0x0000E13E
	.word	0x000021B3
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0x0000E12E
	.word	0x000021B3
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A01B3
	.word	0xE121203F
	.word	0x000021B3
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xE1134330
	.word	0x000021B4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A00B3
	.word	0x4240200D
	.word	0x0000E102
	.word	0x000021B4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x780A0133
	.word	0x42402031
	.word	0x0000E0F2
	.word	0x000021B4
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0x0000E0E2
	.word	0x000021C8
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0x0000E0D2
	.word	0x000021C8
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A0133
	.word	0xE0C5200F
	.word	0x000021C8
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x2002780A
	.word	0x40104240
	.word	0xE0B74330
	.word	0x000021C9
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x4006200F
	.word	0x780A0073
	.word	0x4240201F
	.word	0x0000E0A6
	.word	0x000021C9
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0x0000E096
	.word	0x000021C9
	.word	0x008921D4
	.word	0x68011878
	.word	0xE0864A00
	.word	0x000021C9
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A01F3
	.word	0xE081207F
	.word	0x000021C9
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062003
	.word	0x2004780A
	.word	0x40104240
	.word	0xE0734330
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00B3
	.word	0x42402005
	.word	0x0000E062
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A00F3
	.word	0x42402009
	.word	0x0000E052
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0133
	.word	0x42402011
	.word	0x0000E042
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0x0000E032
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68011878
	.word	0xE0224A00
	.word	0x000021CA
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A02
	.word	0x780A00B3
	.word	0xE01D2003
	.word	0x000021CB
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A04
	.word	0x40062001
	.word	0x780A0173
	.word	0x42402021
	.word	0x0000E00E
	.word	0x0000216E
	.word	0x008921D4
	.word	0x68011878
	.word	0x18894A0D
	.word	0x40062001
	.word	0x780A01B3
	.word	0x42402041
	.word	0x43184010
	.word	0x1C387008
	.word	0xF7F74641
	.word	0x1C02FF6B
	.word	0x39464641
	.word	0x42814805
	.word	0xE350D900
	.word	0x49040088
	.word	0x68001840
	.word	0x00004687
	.word	0x0000216E
	.word	0x0000018B
	.word	0x0804D884
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0x0804DF0E
	.word	0x0804DEB4
	.word	0x0804DEB4
	.word	0xD02A454A
	.word	0xD0072A01
	.word	0xDC022A01
	.word	0xD0192A00
	.word	0x2A02E023
	.word	0xE020D016
	.word	0x008921D5
	.word	0x68001878
	.word	0xD0012800
	.word	0xFAF0F7C4
	.word	0x009222D4
	.word	0x680018B8
	.word	0x18404903
	.word	0x04114642
	.word	0xF04E0C09
	.word	0xE00CF8A3
	.word	0x0000214C
	.word	0x008921D4
	.word	0x68001878
	.word	0x18804A06
	.word	0x04114642
	.word	0xF04E0C09
	.word	0xB002F8B7
	.word	0x4698BC18
	.word	0xBCF046A1
	.word	0x4700BC01
	.word	0x0000214C
	.size func_08048E24, .-func_08048E24

@ ------------------------------------------------------------
@ func_0804DF20  @ ROM 0x04DF20  (130 bytes, 54 ins)  [Stan: func_0804E0F8 @ 0804E0F8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804DF20
	.type func_0804DF20, %function
func_0804DF20:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r6, r1, #0
	movs	r1, #0xd4
	lsls	r1, r1, #2
	adds	r5, r0, r1
	ldr	r0, [r5]
	ldr	r1, [pc, #0x60]
	adds	r0, r0, r1
	adds	r4, r0, #0
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0804DF98
	movs	r7, #0
	adds	r0, r4, #0
	bl	func_0800DBF0
	mov	r1, sp
	strb	r0, [r1]
	mov	r0, sp
	bl	func_0800DB10
	cmp	r0, r6
	bne	.L0804DF64
	adds	r0, r4, #0
	bl	func_0800DC28
	movs	r1, #0x63
	eors	r0, r1
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r7, r1, #0x1f
.L0804DF64:
	cmp	r7, #0
	bne	.L0804DF98
	ldr	r0, [r5]
	ldr	r1, [pc, #0x28]
	adds	r0, r0, r1
	adds	r1, r6, #0
	bl	func_0800F970
	cmp	r0, #0
	bne	.L0804DF98
	ldr	r0, [r5]
	movs	r1, #0xe0
	lsls	r1, r1, #2
	adds	r0, r0, r1
	adds	r1, r6, #0
	bl	func_0800B3F0
	cmp	r0, #0
	bne	.L0804DF98
	movs	r0, #0
	b	.L0804DF9A
	.word	0x1C340000
	.word	0x1C380000
	.byte	0x00
	.byte	0x00
.L0804DF98:
	movs	r0, #1
.L0804DF9A:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0804DF20, .-func_0804DF20

@ ------------------------------------------------------------
@ func_0804DFA4  @ ROM 0x04DFA4  (88 bytes, 35 ins)  [Stan: func_0804E17C @ 0804E17C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804DFA4
	.type func_0804DFA4, %function
func_0804DFA4:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	movs	r1, #0xd4
	lsls	r1, r1, #2
	adds	r4, r0, r1
	ldr	r0, [r4]
	ldr	r1, [pc, #0x38]
	adds	r0, r0, r1
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0804DFE6
	ldr	r0, [r4]
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	bl	func_0800F75C
	cmp	r0, #0
	bne	.L0804DFE6
	ldr	r0, [r4]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800C028
	cmp	r0, #0
	beq	.L0804DFF4
	adds	r1, r5, #0
	bl	func_0800B66C
	cmp	r0, #0
	beq	.L0804DFF4
.L0804DFE6:
	movs	r0, #1
	b	.L0804DFF6
	.word	0x1C2C0000
	.word	0x1C380000
	.byte	0x00
	.byte	0x00
.L0804DFF4:
	movs	r0, #0
.L0804DFF6:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0804DFA4, .-func_0804DFA4

@ ------------------------------------------------------------
@ func_0804DFFC  @ ROM 0x04DFFC  (88 bytes, 35 ins)  [Stan: func_0804E1D4 @ 0804E1D4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804DFFC
	.type func_0804DFFC, %function
func_0804DFFC:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	movs	r1, #0xd4
	lsls	r1, r1, #2
	adds	r4, r0, r1
	ldr	r0, [r4]
	ldr	r1, [pc, #0x38]
	adds	r0, r0, r1
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0804E03E
	ldr	r0, [r4]
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	bl	func_0800F75C
	cmp	r0, #0
	bne	.L0804E03E
	ldr	r0, [r4]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800C040
	cmp	r0, #0
	beq	.L0804E04C
	adds	r1, r5, #0
	bl	func_0800B8F0
	cmp	r0, #0
	beq	.L0804E04C
.L0804E03E:
	movs	r0, #1
	b	.L0804E04E
	.word	0x1C2C0000
	.word	0x1C380000
	.byte	0x00
	.byte	0x00
.L0804E04C:
	movs	r0, #0
.L0804E04E:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0804DFFC, .-func_0804DFFC

@ ------------------------------------------------------------
@ func_0804E054  @ ROM 0x04E054  (146 bytes, 62 ins)  [Stan: func_0804E22C @ 0804E22C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E054
	.type func_0804E054, %function
func_0804E054:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r1, #0xd4
	lsls	r1, r1, #2
	adds	r0, r5, r1
	ldr	r0, [r0]
	ldr	r1, [pc, #0x6c]
	adds	r4, r0, r1
	adds	r0, r4, #0
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0804E09A
	adds	r0, r4, #0
	bl	func_0800F1E4
	cmp	r0, #1
	bne	.L0804E09A
	adds	r0, r4, #0
	bl	func_0800F238
	mov	r1, sp
	strb	r0, [r1]
	mov	r0, sp
	bl	func_0800DF34
	movs	r1, #0
	cmp	r0, r6
	bne	.L0804E096
	movs	r1, #1
.L0804E096:
	cmp	r1, #0
	bne	.L0804E0D0
.L0804E09A:
	movs	r0, #0xd4
	lsls	r0, r0, #2
	adds	r4, r5, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0x34]
	adds	r0, r0, r1
	adds	r1, r6, #0
	bl	func_0800F6F4
	adds	r5, r0, #0
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r5, r0
	bne	.L0804E0D0
	ldr	r0, [r4]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800C040
	cmp	r0, #0
	beq	.L0804E0DC
	adds	r1, r6, #0
	bl	func_0800BA24
	cmp	r0, r5
	beq	.L0804E0DC
.L0804E0D0:
	movs	r0, #1
	b	.L0804E0DE
	.word	0x00001C2C
	.word	0x00001C38
.L0804E0DC:
	movs	r0, #0
.L0804E0DE:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0804E054, .-func_0804E054

@ ------------------------------------------------------------
@ func_0804E0E8  @ ROM 0x04E0E8  (146 bytes, 61 ins)  [Stan: func_0804E2C0 @ 0804E2C0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E0E8
	.type func_0804E0E8, %function
func_0804E0E8:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r1, #0xd4
	lsls	r1, r1, #2
	adds	r0, r5, r1
	ldr	r0, [r0]
	ldr	r1, [pc, #0x6c]
	adds	r4, r0, r1
	adds	r0, r4, #0
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0804E12C
	adds	r0, r4, #0
	bl	func_0800F1E4
	cmp	r0, #0
	bne	.L0804E12C
	mov	r0, sp
	adds	r1, r4, #0
	bl	func_0800F1EC
	mov	r0, sp
	bl	func_0800DC94
	movs	r1, #0
	cmp	r0, r6
	bne	.L0804E128
	movs	r1, #1
.L0804E128:
	cmp	r1, #0
	bne	.L0804E162
.L0804E12C:
	movs	r0, #0xd4
	lsls	r0, r0, #2
	adds	r4, r5, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0x34]
	adds	r0, r0, r1
	adds	r1, r6, #0
	bl	func_0800F694
	adds	r5, r0, #0
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r5, r0
	bne	.L0804E162
	ldr	r0, [r4]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800C028
	cmp	r0, #0
	beq	.L0804E170
	adds	r1, r6, #0
	bl	func_0800B798
	cmp	r0, r5
	beq	.L0804E170
.L0804E162:
	movs	r0, #1
	b	.L0804E172
	.word	0x1C2C0000
	.word	0x1C380000
	.byte	0x00
	.byte	0x00
.L0804E170:
	movs	r0, #0
.L0804E172:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0804E0E8, .-func_0804E0E8

@ ------------------------------------------------------------
@ func_0804E17C  @ ROM 0x04E17C  (130 bytes, 55 ins)  [Stan: func_0804E354 @ 0804E354]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E17C
	.type func_0804E17C, %function
func_0804E17C:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r1, #0xd4
	lsls	r1, r1, #2
	adds	r0, r5, r1
	ldr	r0, [r0]
	ldr	r1, [pc, #0x5c]
	adds	r4, r0, r1
	adds	r0, r4, #0
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0804E1B8
	adds	r0, r4, #0
	bl	func_0800DBF0
	mov	r1, sp
	strb	r0, [r1]
	mov	r0, sp
	bl	func_0800DB10
	movs	r1, #0
	cmp	r0, r6
	bne	.L0804E1B4
	movs	r1, #1
.L0804E1B4:
	cmp	r1, #0
	bne	.L0804E1F4
.L0804E1B8:
	movs	r0, #0xd4
	lsls	r0, r0, #2
	adds	r4, r5, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	adds	r1, r6, #0
	bl	func_0800F90C
	adds	r5, r0, #0
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r5, r0
	bne	.L0804E1F4
	ldr	r0, [r4]
	movs	r1, #0xe0
	lsls	r1, r1, #2
	adds	r0, r0, r1
	adds	r1, r6, #0
	bl	func_0800B524
	cmp	r0, r5
	bne	.L0804E1F4
	movs	r0, #0
	b	.L0804E1F6
	.word	0x1C340000
	.word	0x1C380000
	.byte	0x00
	.byte	0x00
.L0804E1F4:
	movs	r0, #1
.L0804E1F6:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0804E17C, .-func_0804E17C

@ ------------------------------------------------------------
@ func_0804E200  @ ROM 0x04E200  (206 bytes, 16 ins)  [Stan: func_0804E3D8 @ 0804E3D8]
@   refs: 0x0804E21C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E200
	.type func_0804E200, %function
func_0804E200:
	push	{r4, r5, r6, lr}
	adds	r3, r0, #0
	adds	r5, r2, #0
	movs	r6, #0
	cmp	r1, #4
	bhi	.L0804E2C6
	lsls	r0, r1, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0804E21C
	.word	0x0804E230
	.word	0x0804E242
	.word	0x0804E26A
	.word	0x0804E292
	.word	0x0804E2BA
	.word	0x008921D4
	.word	0x68001858
	.word	0xF7BB3014
	.word	0x1C06FD03
	.word	0x20D4E041
	.word	0x181C0080
	.word	0x21BE6820
	.word	0x184000C9
	.word	0xFE00F7BE
	.word	0xDA364285
	.word	0x21BE6820
	.word	0x184000C9
	.word	0xF7BF1C29
	.word	0x1C06F8A5
	.word	0x20D4E02D
	.word	0x181C0080
	.word	0x21BE6820
	.word	0x184000C9
	.word	0xFDECF7BE
	.word	0xDA224285
	.word	0x21BE6820
	.word	0x184000C9
	.word	0xF7BF1C29
	.word	0x1C06F8A5
	.word	0x20D4E019
	.word	0x181C0080
	.word	0x21826820
	.word	0x184000C9
	.word	0xF956F7BE
	.word	0xDA0E4285
	.word	0x21826820
	.word	0x184000C9
	.word	0xF7BE1C29
	.word	0x1C06FADF
	.word	0x21D4E005
	.word	0x18580089
	.word	0x49036800
	.byte	0x46
	.byte	0x18
.L0804E2C6:
	adds	r0, r6, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x00001C70
	.size func_0804E200, .-func_0804E200

@ ------------------------------------------------------------
@ func_0804E2D4  @ ROM 0x04E2D4  (254 bytes, 121 ins)  [Stan: func_0804E4AC @ 0804E4AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E2D4
	.type func_0804E2D4, %function
func_0804E2D4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x8c
	adds	r5, r0, #0
	mov	sb, r1
	adds	r6, r2, #0
	adds	r7, r3, #0
	ldr	r1, [sp, #0xac]
	add	r0, sp, #4
	bl	func_080D05AC
	mov	sl, r0
	subs	r0, #1
	cmp	r0, #1
	bhi	.L0804E3C0
	lsrs	r4, r6, #3
	str	r4, [sp, #0x84]
	lsrs	r2, r7, #3
	lsls	r0, r5, #0x10
	lsrs	r0, r0, #0x10
	mov	r8, r0
	lsrs	r0, r5, #0x10
	mov	ip, r0
	cmp	r4, r8
	bhs	.L0804E3BC
	cmp	r2, r0
	bhs	.L0804E3BC
	movs	r1, #0
	movs	r3, #7
	adds	r0, r6, #0
	ands	r0, r3
	cmp	r0, #0
	bne	.L0804E31E
	movs	r1, #1
.L0804E31E:
	cmp	r1, #0
	beq	.L0804E3AC
	movs	r1, #0
	adds	r0, r7, #0
	ands	r0, r3
	cmp	r0, #0
	bne	.L0804E32E
	movs	r1, #1
.L0804E32E:
	cmp	r1, #0
	beq	.L0804E3AC
	movs	r0, #0
	str	r0, [sp, #0x88]
	adds	r0, r4, #1
	cmp	r0, r8
	bhs	.L0804E340
	movs	r1, #1
	str	r1, [sp, #0x88]
.L0804E340:
	movs	r7, #0
	adds	r5, r2, #1
	cmp	r5, ip
	bhs	.L0804E34A
	movs	r7, #1
.L0804E34A:
	mov	r0, r8
	muls	r0, r2, r0
	adds	r0, r0, r4
	lsls	r0, r0, #5
	mov	r2, sb
	adds	r6, r0, r2
	add	r0, sp, #4
	adds	r1, r6, #0
	movs	r2, #8
	bl	func_080D2F04
	cmp	r7, #0
	beq	.L0804E376
	mov	r1, r8
	muls	r1, r5, r1
	adds	r1, r1, r4
	lsls	r1, r1, #5
	add	r1, sb
	add	r0, sp, #0x44
	movs	r2, #8
	bl	func_080D2F04
.L0804E376:
	ldr	r0, [sp, #0x88]
	cmp	r0, #0
	beq	.L0804E3BC
	mov	r1, sl
	cmp	r1, #1
	bls	.L0804E3BC
	adds	r1, r6, #0
	adds	r1, #0x20
	add	r0, sp, #0x24
	movs	r2, #8
	bl	func_080D2F04
	cmp	r7, #0
	beq	.L0804E3BC
	mov	r0, r8
	muls	r0, r5, r0
	ldr	r2, [sp, #0x84]
	adds	r1, r2, r0
	lsls	r0, r1, #5
	mov	r2, sb
	adds	r1, r0, r2
	adds	r1, #0x20
	add	r0, sp, #0x64
	movs	r2, #8
	bl	func_080D2F04
	b	.L0804E3BC
.L0804E3AC:
	add	r0, sp, #4
	str	r0, [sp]
	adds	r0, r5, #0
	mov	r1, sb
	adds	r2, r6, #0
	adds	r3, r7, #0
	bl	func_0804E7F0
.L0804E3BC:
	mov	r0, sl
	b	.L0804E3C2
.L0804E3C0:
	movs	r0, #0
.L0804E3C2:
	add	sp, #0x8c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0804E2D4, .-func_0804E2D4

@ ------------------------------------------------------------
@ func_0804E3D4  @ ROM 0x04E3D4  (498 bytes, 244 ins)  [Stan: func_0804E5AC @ 0804E5AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E3D4
	.type func_0804E3D4, %function
func_0804E3D4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xa0
	adds	r4, r0, #0
	mov	sl, r1
	adds	r5, r2, #0
	adds	r6, r3, #0
	ldr	r1, [sp, #0xc0]
	add	r0, sp, #0xc
	bl	func_080D05AC
	str	r0, [sp, #0x8c]
	subs	r0, #1
	cmp	r0, #1
	bls	.L0804E3FA
	b	.L0804E5B4
.L0804E3FA:
	lsrs	r0, r5, #3
	mov	ip, r0
	lsrs	r3, r6, #3
	lsls	r0, r4, #0x10
	lsrs	r0, r0, #0x10
	mov	r8, r0
	lsrs	r0, r4, #0x10
	adds	r7, r0, #0
	cmp	ip, r8
	blo	.L0804E410
	b	.L0804E5B0
.L0804E410:
	cmp	r3, r0
	blo	.L0804E416
	b	.L0804E5B0
.L0804E416:
	movs	r1, #0
	movs	r2, #7
	adds	r0, r5, #0
	ands	r0, r2
	cmp	r0, #0
	bne	.L0804E424
	movs	r1, #1
.L0804E424:
	cmp	r1, #0
	bne	.L0804E42A
	b	.L0804E598
.L0804E42A:
	movs	r1, #0
	adds	r0, r6, #0
	ands	r0, r2
	cmp	r0, #0
	bne	.L0804E436
	movs	r1, #1
.L0804E436:
	cmp	r1, #0
	bne	.L0804E43C
	b	.L0804E598
.L0804E43C:
	movs	r1, #0
	mov	r0, ip
	adds	r0, #1
	cmp	r0, r8
	bhs	.L0804E448
	movs	r1, #1
.L0804E448:
	str	r1, [sp, #0x90]
	movs	r0, #0
	adds	r1, r3, #1
	str	r1, [sp, #0x98]
	cmp	r1, r7
	bhs	.L0804E456
	movs	r0, #1
.L0804E456:
	str	r0, [sp, #0x94]
	mov	r0, r8
	muls	r0, r3, r0
	adds	r3, r0, #0
	mov	r1, ip
	adds	r2, r3, r1
	lsls	r2, r2, #5
	ldr	r0, [sp, #0xc8]
	ldr	r1, [sp, #0xc4]
	subs	r6, r0, r1
	movs	r0, #0xf
	ands	r0, r1
	lsls	r1, r0, #4
	orrs	r0, r1
	lsls	r1, r0, #8
	orrs	r0, r1
	lsls	r5, r0, #0x10
	orrs	r5, r0
	mov	r0, sl
	adds	r7, r2, r0
	add	r4, sp, #0xc
	add	r2, sp, #0x2c
	str	r3, [sp, #0x9c]
	mov	sb, r6
	cmp	r4, r2
	beq	.L0804E4A4
	ldr	r3, [pc, #0x108]
.L0804E48C:
	ldm	r4!, {r0}
	adds	r1, r0, #0
	ands	r1, r3
	lsrs	r0, r0, #1
	ands	r0, r3
	orrs	r1, r0
	muls	r1, r6, r1
	adds	r1, r5, r1
	adds	r1, r1, r0
	stm	r7!, {r1}
	cmp	r4, r2
	bne	.L0804E48C
.L0804E4A4:
	ldr	r1, [sp, #0x94]
	cmp	r1, #0
	beq	.L0804E4EE
	ldr	r0, [sp, #0x98]
	mov	r2, r8
	muls	r2, r0, r2
	add	r2, ip
	lsls	r2, r2, #5
	mov	r7, sb
	movs	r0, #0xf
	ldr	r1, [sp, #0xc4]
	ands	r0, r1
	lsls	r1, r0, #4
	orrs	r0, r1
	lsls	r1, r0, #8
	orrs	r0, r1
	lsls	r3, r0, #0x10
	orrs	r3, r0
	mov	r0, sl
	adds	r6, r2, r0
	add	r2, sp, #0x4c
	add	r4, sp, #0x6c
	cmp	r2, r4
	beq	.L0804E4EE
	ldr	r5, [pc, #0xbc]
.L0804E4D6:
	ldm	r2!, {r0}
	adds	r1, r0, #0
	ands	r1, r5
	lsrs	r0, r0, #1
	ands	r0, r5
	orrs	r1, r0
	muls	r1, r7, r1
	adds	r1, r3, r1
	adds	r1, r1, r0
	stm	r6!, {r1}
	cmp	r2, r4
	bne	.L0804E4D6
.L0804E4EE:
	ldr	r1, [sp, #0x90]
	cmp	r1, #0
	beq	.L0804E5B0
	ldr	r0, [sp, #0x8c]
	cmp	r0, #1
	bls	.L0804E5B0
	ldr	r3, [sp, #0x9c]
	add	r3, ip
	lsls	r0, r3, #5
	mov	r1, sl
	adds	r3, r0, r1
	mov	r7, sb
	movs	r0, #0xf
	ldr	r1, [sp, #0xc4]
	ands	r0, r1
	lsls	r1, r0, #4
	orrs	r0, r1
	lsls	r1, r0, #8
	orrs	r0, r1
	lsls	r2, r0, #0x10
	orrs	r2, r0
	adds	r6, r3, #0
	adds	r6, #0x20
	add	r5, sp, #0x2c
	adds	r4, r5, #0
	adds	r4, #0x20
	cmp	r5, r4
	beq	.L0804E540
	ldr	r3, [pc, #0x6c]
.L0804E528:
	ldm	r5!, {r0}
	adds	r1, r0, #0
	ands	r1, r3
	lsrs	r0, r0, #1
	ands	r0, r3
	orrs	r1, r0
	muls	r1, r7, r1
	adds	r1, r2, r1
	adds	r1, r1, r0
	stm	r6!, {r1}
	cmp	r5, r4
	bne	.L0804E528
.L0804E540:
	ldr	r0, [sp, #0x94]
	cmp	r0, #0
	beq	.L0804E5B0
	ldr	r1, [sp, #0x98]
	mov	r0, r8
	muls	r0, r1, r0
	mov	r1, ip
	adds	r2, r1, r0
	lsls	r0, r2, #5
	mov	r1, sl
	adds	r2, r0, r1
	mov	r7, sb
	movs	r0, #0xf
	ldr	r1, [sp, #0xc4]
	ands	r0, r1
	lsls	r1, r0, #4
	orrs	r0, r1
	lsls	r1, r0, #8
	orrs	r0, r1
	lsls	r4, r0, #0x10
	orrs	r4, r0
	adds	r6, r2, #0
	adds	r6, #0x20
	add	r3, sp, #0x6c
	add	r2, sp, #0x8c
	cmp	r3, r2
	beq	.L0804E5B0
	ldr	r5, [pc, #0x1c]
.L0804E578:
	ldm	r3!, {r0}
	adds	r1, r0, #0
	ands	r1, r5
	lsrs	r0, r0, #1
	ands	r0, r5
	orrs	r1, r0
	muls	r1, r7, r1
	adds	r1, r4, r1
	adds	r1, r1, r0
	stm	r6!, {r1}
	cmp	r3, r2
	bne	.L0804E578
	b	.L0804E5B0
	.word	0x11110000
	.byte	0x11
	.byte	0x11
.L0804E598:
	add	r0, sp, #0xc
	str	r0, [sp]
	ldr	r1, [sp, #0xc4]
	str	r1, [sp, #4]
	ldr	r0, [sp, #0xc8]
	str	r0, [sp, #8]
	adds	r0, r4, #0
	mov	r1, sl
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_0804E7F4
.L0804E5B0:
	ldr	r0, [sp, #0x8c]
	b	.L0804E5B6
.L0804E5B4:
	movs	r0, #0
.L0804E5B6:
	add	sp, #0xa0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0804E3D4, .-func_0804E3D4

@ ------------------------------------------------------------
@ func_0804E5C8  @ ROM 0x04E5C8  (56 bytes, 27 ins)  [Stan: func_0804E7A0 @ 0804E7A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E5C8
	.type func_0804E5C8, %function
func_0804E5C8:
	push	{lr}
	sub	sp, #4
	movs	r3, #0xf
	ands	r3, r2
	lsls	r2, r3, #4
	orrs	r3, r2
	lsls	r2, r3, #8
	orrs	r3, r2
	lsls	r2, r3, #0x10
	orrs	r3, r2
	lsls	r2, r0, #0x10
	lsrs	r2, r2, #0x10
	lsrs	r0, r0, #0x10
	lsls	r0, r0, #5
	muls	r2, r0, r2
	str	r3, [sp]
	lsrs	r2, r2, #2
	ldr	r0, [pc, #0x14]
	ands	r2, r0
	movs	r0, #0x80
	lsls	r0, r0, #0x11
	orrs	r2, r0
	mov	r0, sp
	bl	func_080D2F04
	add	sp, #4
	pop	{r0}
	bx	r0
	.word	0x001FFFFF
	.size func_0804E5C8, .-func_0804E5C8

@ ------------------------------------------------------------
@ func_0804E604  @ ROM 0x04E604  (266 bytes, 129 ins)  [Stan: func_0804E7DC @ 0804E7DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E604
	.type func_0804E604, %function
func_0804E604:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	mov	r8, r1
	adds	r5, r2, #0
	ldr	r1, [sp, #0x20]
	mov	ip, r1
	ldr	r6, [sp, #0x24]
	ldr	r1, [sp, #0x28]
	movs	r2, #0xf
	ands	r1, r2
	lsls	r2, r1, #4
	orrs	r1, r2
	lsls	r2, r1, #8
	orrs	r1, r2
	lsls	r2, r1, #0x10
	orrs	r2, r1
	mov	sb, r2
	lsls	r1, r0, #0x10
	lsrs	r2, r1, #0x10
	lsrs	r0, r0, #0x10
	lsls	r1, r2, #3
	lsls	r4, r0, #3
	cmp	r5, #0
	bne	.L0804E668
	cmp	r3, #0
	bne	.L0804E668
	cmp	ip, r1
	blo	.L0804E668
	cmp	r6, r4
	blo	.L0804E668
	lsls	r0, r0, #5
	muls	r2, r0, r2
	mov	r7, sb
	str	r7, [sp]
	lsrs	r2, r2, #2
	ldr	r0, [pc, #0x10]
	ands	r2, r0
	movs	r0, #0x80
	lsls	r0, r0, #0x11
	orrs	r2, r0
	mov	r0, sp
	mov	r1, r8
	bl	func_080D2F04
	b	.L0804E700
	.word	0x001FFFFF
.L0804E668:
	cmp	r5, r2
	bhs	.L0804E700
	cmp	r3, r0
	bhs	.L0804E700
	mov	r7, ip
	adds	r0, r5, r7
	cmp	r0, r1
	blo	.L0804E67C
	subs	r1, r1, r5
	mov	ip, r1
.L0804E67C:
	adds	r0, r3, r6
	cmp	r0, r4
	blo	.L0804E684
	subs	r6, r4, r3
.L0804E684:
	movs	r1, #0
	movs	r4, #7
	adds	r0, r5, #0
	ands	r0, r4
	cmp	r0, #0
	bne	.L0804E692
	movs	r1, #1
.L0804E692:
	cmp	r1, #0
	beq	.L0804E700
	movs	r1, #0
	adds	r0, r3, #0
	ands	r0, r4
	cmp	r0, #0
	bne	.L0804E6A2
	movs	r1, #1
.L0804E6A2:
	cmp	r1, #0
	beq	.L0804E700
	movs	r1, #0
	mov	r0, ip
	ands	r0, r4
	cmp	r0, #0
	bne	.L0804E6B2
	movs	r1, #1
.L0804E6B2:
	cmp	r1, #0
	beq	.L0804E700
	movs	r1, #0
	adds	r0, r6, #0
	ands	r0, r4
	cmp	r0, #0
	bne	.L0804E6C2
	movs	r1, #1
.L0804E6C2:
	cmp	r1, #0
	beq	.L0804E700
	lsrs	r6, r6, #3
	lsrs	r0, r3, #3
	muls	r0, r2, r0
	lsrs	r1, r5, #3
	adds	r0, r0, r1
	lsls	r0, r0, #5
	mov	r1, r8
	adds	r5, r1, r0
	lsls	r7, r2, #5
	ldr	r4, [pc, #0x34]
	mov	r2, ip
	ands	r4, r2
	ldr	r0, [pc, #0x34]
	ands	r4, r0
	movs	r0, #0x80
	lsls	r0, r0, #0x11
	mov	r8, r0
.L0804E6E8:
	mov	r1, sb
	str	r1, [sp]
	mov	r0, sp
	adds	r1, r5, #0
	mov	r2, r8
	orrs	r2, r4
	bl	func_080D2F04
	adds	r5, r5, r7
	subs	r6, #1
	cmp	r6, #0
	bne	.L0804E6E8
.L0804E700:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x3FFFFFF8
	.word	0x001FFFFF
	.size func_0804E604, .-func_0804E604

@ ------------------------------------------------------------
@ func_0804E718  @ ROM 0x04E718  (102 bytes, 50 ins)  [Stan: func_0804E8F0 @ 0804E8F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E718
	.type func_0804E718, %function
func_0804E718:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	mov	r8, r0
	mov	sl, r1
	adds	r4, r2, #0
	mov	sb, r3
	ldr	r6, [sp, #0x24]
	lsls	r0, r0, #0x10
	lsrs	r7, r0, #0xd
	movs	r5, #0
	ldrb	r0, [r6]
	b	.L0804E766
.L0804E738:
	orrs	r5, r0
	str	r5, [sp]
	mov	r0, r8
	mov	r1, sl
	adds	r2, r4, #0
	mov	r3, sb
	bl	func_0804E2D4
	cmp	r0, #1
	beq	.L0804E756
	cmp	r0, #1
	blo	.L0804E760
	cmp	r0, #2
	beq	.L0804E75C
	b	.L0804E76E
.L0804E756:
	movs	r5, #0
	adds	r4, #8
	b	.L0804E760
.L0804E75C:
	movs	r5, #0
	adds	r4, #0x10
.L0804E760:
	adds	r6, #1
	ldrb	r0, [r6]
	lsls	r5, r5, #8
.L0804E766:
	cmp	r0, #0
	beq	.L0804E76E
	cmp	r4, r7
	blo	.L0804E738
.L0804E76E:
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0804E718, .-func_0804E718

@ ------------------------------------------------------------
@ func_0804E780  @ ROM 0x04E780  (110 bytes, 54 ins)  [Stan: func_0804E958 @ 0804E958]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E780
	.type func_0804E780, %function
func_0804E780:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	mov	r8, r0
	mov	sl, r1
	adds	r4, r2, #0
	mov	sb, r3
	ldr	r6, [sp, #0x2c]
	lsls	r0, r0, #0x10
	lsrs	r7, r0, #0xd
	movs	r5, #0
	ldrb	r0, [r6]
	b	.L0804E7D6
.L0804E7A0:
	orrs	r5, r0
	str	r5, [sp]
	ldr	r0, [sp, #0x30]
	str	r0, [sp, #4]
	ldr	r1, [sp, #0x34]
	str	r1, [sp, #8]
	mov	r0, r8
	mov	r1, sl
	adds	r2, r4, #0
	mov	r3, sb
	bl	func_0804E3D4
	cmp	r0, #1
	beq	.L0804E7C6
	cmp	r0, #1
	blo	.L0804E7D0
	cmp	r0, #2
	beq	.L0804E7CC
	b	.L0804E7DE
.L0804E7C6:
	movs	r5, #0
	adds	r4, #8
	b	.L0804E7D0
.L0804E7CC:
	movs	r5, #0
	adds	r4, #0x10
.L0804E7D0:
	adds	r6, #1
	ldrb	r0, [r6]
	lsls	r5, r5, #8
.L0804E7D6:
	cmp	r0, #0
	beq	.L0804E7DE
	cmp	r4, r7
	blo	.L0804E7A0
.L0804E7DE:
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x47702000
	.word	0x47702000
	.size func_0804E780, .-func_0804E780

@ ------------------------------------------------------------
@ func_0804E7F8  @ ROM 0x04E7F8  (30 bytes, 14 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E7F8
	.type func_0804E7F8, %function
func_0804E7F8:
	push	{lr}
	adds	r3, r2, #0
	lsls	r2, r0, #0x10
	lsrs	r2, r2, #0x10
	lsrs	r0, r0, #0x10
	muls	r2, r0, r2
	lsls	r2, r2, #5
	lsrs	r2, r2, #2
	ldr	r0, [pc, #0xc]
	ands	r2, r0
	adds	r0, r3, #0
	bl	func_080D2F04
	pop	{r0}
	bx	r0
	.word	0x001FFFFF
	.size func_0804E7F8, .-func_0804E7F8

@ ------------------------------------------------------------
@ func_0804E81C  @ ROM 0x04E81C  (98 bytes, 49 ins)  [Stan: func_0804E9F4 @ 0804E9F4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E81C
	.type func_0804E81C, %function
func_0804E81C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r4, r0, #0
	mov	ip, r2
	mov	r8, r3
	ldr	r0, [sp, #0x20]
	lsls	r1, r1, #0x10
	lsrs	r5, r1, #0x10
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	mov	sl, r0
	adds	r6, r4, #0
	movs	r1, #0
	cmp	r1, r8
	bhs	.L0804E870
	ldr	r0, [sp, #0x24]
	lsls	r0, r0, #1
	mov	sb, r0
.L0804E846:
	movs	r2, #0
	adds	r7, r1, #1
	cmp	r2, ip
	bhs	.L0804E866
	mov	r0, sl
	lsls	r3, r0, #0xc
.L0804E852:
	adds	r1, r5, #0
	adds	r0, r1, #1
	lsls	r0, r0, #0x10
	lsrs	r5, r0, #0x10
	orrs	r1, r3
	strh	r1, [r4]
	adds	r4, #2
	adds	r2, #1
	cmp	r2, ip
	blo	.L0804E852
.L0804E866:
	add	r6, sb
	adds	r4, r6, #0
	adds	r1, r7, #0
	cmp	r1, r8
	blo	.L0804E846
.L0804E870:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0804E81C, .-func_0804E81C

@ ------------------------------------------------------------
@ func_0804E880  @ ROM 0x04E880  (36 bytes, 18 ins)  [Stan: func_0804EA58 @ 0804EA58]
@   refs: 0x080E6C98
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E880
	.type func_0804E880, %function
func_0804E880:
	push	{r4, r5, r6, r7, lr}
	ldr	r5, [sp, #0x14]
	ldr	r6, [sp, #0x18]
	ldr	r7, [sp, #0x1c]
	movs	r4, #0
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r4, [pc, #0x14]
	str	r4, [r0, #8]
	str	r1, [r0, #0xc]
	strh	r2, [r0, #0x12]
	str	r3, [r0, #0x14]
	str	r5, [r0, #0x18]
	strh	r6, [r0, #0x10]
	str	r7, [r0, #0x1c]
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6C98
	.size func_0804E880, .-func_0804E880

@ ------------------------------------------------------------
@ func_0804E8A8  @ ROM 0x04E8A8  (14 bytes, 6 ins)  [Stan: func_0804EA80 @ 0804EA80]
@   refs: 0x080E6C98
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E8A8
	.type func_0804E8A8, %function
func_0804E8A8:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #8]
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.word	0x080E6C98
	.size func_0804E8A8, .-func_0804E8A8

@ ------------------------------------------------------------
@ func_0804E8BC  @ ROM 0x04E8BC  (174 bytes, 87 ins)  [Stan: func_0804EA94 @ 0804EA94]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804E8BC
	.type func_0804E8BC, %function
func_0804E8BC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	ldr	r7, [sp, #0x1c]
	movs	r4, #0
	movs	r5, #0
	str	r4, [sp]
	str	r5, [sp, #4]
	movs	r4, #0x80
	lsls	r4, r4, #5
	ldr	r6, [sp]
	orrs	r6, r4
	str	r6, [sp]
	mov	r4, sp
	ldrb	r4, [r4]
	adds	r4, r4, r2
	lsls	r4, r4, #0x18
	lsrs	r4, r4, #0x18
	ldr	r5, [pc, #0x8c]
	ands	r5, r6
	orrs	r5, r4
	lsls	r2, r5, #7
	lsrs	r2, r2, #0x17
	adds	r2, r2, r1
	ldr	r1, [pc, #0x84]
	ands	r2, r1
	lsls	r2, r2, #0x10
	ldr	r6, [pc, #0x80]
	ands	r6, r5
	orrs	r6, r2
	ldr	r2, [sp, #4]
	lsls	r1, r2, #0x16
	lsrs	r1, r1, #0x16
	adds	r1, r1, r3
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldr	r3, [pc, #0x74]
	ands	r3, r2
	orrs	r3, r1
	lsls	r1, r3, #0x10
	lsrs	r1, r1, #0x1c
	adds	r1, r1, r7
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r2, #0xf
	ands	r1, r2
	lsls	r1, r1, #0xc
	ldr	r4, [pc, #0x60]
	ands	r4, r3
	orrs	r4, r1
	lsls	r1, r4, #0x14
	lsrs	r1, r1, #0x1e
	ldr	r2, [sp, #0x20]
	adds	r1, r1, r2
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r3, #3
	ands	r1, r3
	lsls	r1, r1, #0xa
	ldr	r2, [pc, #0x4c]
	ands	r2, r4
	orrs	r2, r1
	str	r2, [sp, #4]
	lsls	r1, r6, #0x10
	lsrs	r1, r1, #0x1e
	ldr	r4, [sp, #0x28]
	adds	r1, r1, r4
	ands	r1, r3
	lsls	r1, r1, #0xe
	ldr	r3, [pc, #0x3c]
	ands	r3, r6
	orrs	r3, r1
	lsrs	r2, r3, #0x1e
	ldr	r1, [sp, #0x24]
	adds	r2, r2, r1
	lsls	r2, r2, #0x1e
	ldr	r1, [pc, #0x34]
	ands	r1, r3
	orrs	r1, r2
	str	r1, [sp]
	ldr	r1, [sp]
	ldr	r2, [sp, #4]
	str	r1, [r0]
	str	r2, [r0, #4]
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r2}
	bx	r2
	.word	0xFFFFFF00
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFC00
	.word	0xFFFF0FFF
	.word	0xFFFFF3FF
	.word	0xFFFF3FFF
	.word	0x3FFFFFFF
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB087B4E0
	.word	0x46891C06
	.word	0x2F001C17
	.word	0x2000D044
	.word	0x2E004682
	.word	0x4276DA02
	.word	0x468A2101
	.word	0x46682500
	.word	0x900619C0
	.word	0xD21E42BD
	.word	0x4688A903
	.word	0x19444640
	.word	0x210A1C30
	.word	0xFE5EF081
	.word	0x70203030
	.word	0x210A1C30
	.word	0xFE54F081
	.word	0x2E001C06
	.word	0x3501D10A
	.word	0xD20A42BD
	.word	0x21204644
	.word	0x70011960
	.word	0x42BD3501
	.word	0xE002D3FA
	.word	0x42BD3501
	.word	0x4651D3E2
	.word	0xD0032900
	.word	0x1940A803
	.word	0x7001212D
	.word	0x42BA2200
	.word	0xAB03D20A
	.word	0x38014668
	.word	0x18981839
	.word	0x70087800
	.word	0x32013901
	.word	0xD3F842BA
	.word	0x9E062000
	.word	0xE00C7030
	.word	0x46691C32
	.word	0xDA032A00
	.word	0x7008202D
	.word	0x42523101
	.word	0xF0911C10
	.word	0x4668FE2D
	.word	0x466A7287
	.word	0x4C024D01
	.word	0xE00D4B02
	.word	0x080F96D4
	.word	0x080F9784
	.word	0x080F9788
	.word	0x464E7808
	.word	0x78487030
	.word	0x20027070
	.word	0x32014481
	.word	0x29007811
	.word	0x1C08D011
	.word	0x06003830
	.word	0x28090E00
	.word	0x0048D803
	.word	0x19411840
	.word	0x2920E7EA
	.word	0x1C21D101
	.word	0x292DE7E6
	.word	0x1C19D101
	.word	0x2000E7E2
	.word	0x70084649
	.word	0xBC38B007
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.size func_0804E8BC, .-func_0804E8BC

@ ------------------------------------------------------------
@ func_0804EAAC  @ ROM 0x04EAAC  (162 bytes, 79 ins)  [Stan: func_0804EC84 @ 0804EC84]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EAAC
	.type func_0804EAAC, %function
func_0804EAAC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r7, r1, #0
	mov	r8, r2
	lsrs	r1, r0, #0x1f
	mov	sb, r1
	movs	r4, #0
	adds	r5, r0, #0
	cmp	r5, #0
	bge	.L0804EAC8
	rsbs	r5, r5, #0
.L0804EAC8:
	movs	r6, #1
.L0804EACA:
	add	r4, sp, r4
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	func_080D0688
	adds	r0, #0x30
	strb	r0, [r4]
	adds	r4, r6, #0
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	func_080D0680
	adds	r5, r0, #0
	cmp	r5, #0
	ble	.L0804EAF0
	adds	r0, r4, #1
	adds	r6, r0, #0
	cmp	r6, #0xa
	bls	.L0804EACA
.L0804EAF0:
	mov	r2, r8
	cmp	r2, #0
	beq	.L0804EB10
	cmp	r8, r4
	bhs	.L0804EAFE
	mov	r4, r8
	b	.L0804EB10
.L0804EAFE:
	cmp	r8, r4
	bls	.L0804EB10
	movs	r1, #0x20
.L0804EB04:
	mov	r2, sp
	adds	r0, r2, r4
	strb	r1, [r0]
	adds	r4, #1
	cmp	r8, r4
	bhi	.L0804EB04
.L0804EB10:
	mov	r0, sb
	cmp	r0, #0
	beq	.L0804EB20
	mov	r2, sp
	adds	r1, r2, r4
	movs	r0, #0x2d
	strb	r0, [r1]
	adds	r4, #1
.L0804EB20:
	subs	r4, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r4, r0
	beq	.L0804EB3C
	adds	r1, r0, #0
.L0804EB2C:
	mov	r2, sp
	adds	r0, r2, r4
	ldrb	r0, [r0]
	strb	r0, [r7]
	adds	r7, #1
	subs	r4, #1
	cmp	r4, r1
	bne	.L0804EB2C
.L0804EB3C:
	movs	r0, #0
	strb	r0, [r7]
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0804EAAC, .-func_0804EAAC

@ ------------------------------------------------------------
@ func_0804EB50  @ ROM 0x04EB50  (82 bytes, 40 ins)  [Stan: func_0804ED28 @ 0804ED28]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EB50
	.type func_0804EB50, %function
func_0804EB50:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r7, r2, #0x10
	lsls	r3, r3, #0x10
	adds	r5, r1, #0
	lsrs	r6, r3, #4
.L0804EB5E:
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_080D0692
	lsls	r2, r0, #2
	adds	r2, r2, r0
	lsls	r2, r2, #1
	subs	r2, r4, r2
	lsls	r2, r2, #2
	adds	r2, r7, r2
	adds	r1, r2, #1
	orrs	r1, r6
	strh	r1, [r5]
	subs	r3, r5, #2
	adds	r1, r6, #0
	orrs	r1, r2
	strh	r1, [r3]
	ldr	r1, [sp, #0x14]
	lsls	r3, r1, #1
	adds	r3, r3, r5
	adds	r1, r2, #3
	orrs	r1, r6
	strh	r1, [r3]
	subs	r3, #2
	adds	r2, #2
	orrs	r2, r6
	strh	r2, [r3]
	adds	r4, r0, #0
	subs	r5, #4
	cmp	r4, #0
	bne	.L0804EB5E
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0804EB50, .-func_0804EB50

@ ------------------------------------------------------------
@ func_0804EBA4  @ ROM 0x04EBA4  (32 bytes, 16 ins)
@   refs: 0x080E6C88
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EBA4
	.type func_0804EBA4, %function
func_0804EBA4:
	push	{r4, r5, r6, lr}
	ldr	r5, [sp, #0x10]
	ldr	r6, [sp, #0x14]
	movs	r4, #0
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r4, [pc, #0x10]
	str	r4, [r0, #8]
	str	r1, [r0, #0xc]
	str	r2, [r0, #0x10]
	strh	r3, [r0, #0x14]
	strh	r5, [r0, #0x16]
	str	r6, [r0, #0x18]
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6C88
	.size func_0804EBA4, .-func_0804EBA4

@ ------------------------------------------------------------
@ func_0804EBC8  @ ROM 0x04EBC8  (14 bytes, 6 ins)  [Stan: func_0804EE1C @ 0804EE1C]
@   refs: 0x080E6C88
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EBC8
	.type func_0804EBC8, %function
func_0804EBC8:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #8]
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.word	0x080E6C88
	.size func_0804EBC8, .-func_0804EBC8

@ ------------------------------------------------------------
@ func_0804EBDC  @ ROM 0x04EBDC  (50 bytes, 24 ins)  [Stan: func_0804EE30 @ 0804EE30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EBDC
	.type func_0804EBDC, %function
func_0804EBDC:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r7, r2, #0x10
	lsls	r3, r3, #0x10
	adds	r5, r1, #0
	lsrs	r6, r3, #4
.L0804EBEA:
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_080D0692
	lsls	r1, r0, #2
	adds	r1, r1, r0
	lsls	r1, r1, #1
	subs	r1, r4, r1
	adds	r1, r7, r1
	orrs	r1, r6
	strh	r1, [r5]
	adds	r4, r0, #0
	subs	r5, #2
	cmp	r4, #0
	bne	.L0804EBEA
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0804EBDC, .-func_0804EBDC

@ ------------------------------------------------------------
@ func_0804EC10  @ ROM 0x04EC10  (32 bytes, 16 ins)  [Stan: func_0804EE64 @ 0804EE64]
@   refs: 0x080E6C78
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EC10
	.type func_0804EC10, %function
func_0804EC10:
	push	{r4, r5, r6, lr}
	ldr	r5, [sp, #0x10]
	ldr	r6, [sp, #0x14]
	movs	r4, #0
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r4, [pc, #0x10]
	str	r4, [r0, #8]
	str	r1, [r0, #0xc]
	str	r2, [r0, #0x10]
	strh	r3, [r0, #0x14]
	strh	r5, [r0, #0x16]
	str	r6, [r0, #0x18]
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6C78
	.size func_0804EC10, .-func_0804EC10

@ ------------------------------------------------------------
@ func_0804EC34  @ ROM 0x04EC34  (14 bytes, 6 ins)  [Stan: func_0804EE88 @ 0804EE88]
@   refs: 0x080E6C78
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EC34
	.type func_0804EC34, %function
func_0804EC34:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #8]
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.word	0x080E6C78
	.size func_0804EC34, .-func_0804EC34

@ ------------------------------------------------------------
@ func_0804EC48  @ ROM 0x04EC48  (32 bytes, 15 ins)  [Stan: func_0804EEDC @ 0804EEDC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EC48
	.type func_0804EC48, %function
func_0804EC48:
	push	{r4, lr}
	sub	sp, #4
	ldr	r4, [r0, #0xc]
	ldr	r1, [r0, #0x10]
	ldrh	r2, [r0, #0x14]
	ldrh	r3, [r0, #0x16]
	ldr	r0, [r0, #0x18]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_0804EBDC
	movs	r0, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0804EC48, .-func_0804EC48

@ ------------------------------------------------------------
@ func_0804EC68  @ ROM 0x04EC68  (32 bytes, 15 ins)  [Stan: func_0804EEBC @ 0804EEBC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EC68
	.type func_0804EC68, %function
func_0804EC68:
	push	{r4, lr}
	sub	sp, #4
	ldr	r4, [r0, #0xc]
	ldr	r1, [r0, #0x10]
	ldrh	r2, [r0, #0x14]
	ldrh	r3, [r0, #0x16]
	ldr	r0, [r0, #0x18]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_0804EB50
	movs	r0, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0804EC68, .-func_0804EC68

@ ------------------------------------------------------------
@ func_0804EC88  @ ROM 0x04EC88  (36 bytes, 17 ins)  [Stan: func_0804EEFC @ 0804EEFC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EC88
	.type func_0804EC88, %function
func_0804EC88:
	push	{r4, r5, lr}
	sub	sp, #8
	ldr	r5, [r0, #0xc]
	ldrh	r1, [r0, #0x12]
	ldr	r2, [r0, #0x14]
	ldr	r3, [r0, #0x18]
	ldrh	r4, [r0, #0x10]
	str	r4, [sp]
	ldr	r0, [r0, #0x1c]
	str	r0, [sp, #4]
	adds	r0, r5, #0
	bl	func_0804E81C
	movs	r0, #0
	add	sp, #8
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0804EC88, .-func_0804EC88

@ ------------------------------------------------------------
@ func_0804ECAC  @ ROM 0x04ECAC  (138 bytes, 65 ins)  [Stan: func_0804EF20 @ 0804EF20]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804ECAC
	.type func_0804ECAC, %function
func_0804ECAC:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	ldr	r4, [r5, #0xc]
	ldr	r3, [r5, #0x10]
	ldrb	r6, [r5, #0x15]
	movs	r0, #0x80
	ands	r0, r6
	cmp	r0, #0
	beq	.L0804ED20
	ldrh	r0, [r5, #0x14]
	lsls	r0, r0, #0x12
	lsrs	r0, r0, #0xd
	adds	r7, r3, r0
	lsls	r0, r6, #0x19
	lsrs	r0, r0, #0x1f
	movs	r1, #1
	eors	r1, r0
	lsls	r2, r1, #6
	movs	r0, #0x41
	rsbs	r0, r0, #0
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r5, #0x15]
	lsls	r1, r1, #2
	ldr	r2, [pc, #0x3c]
	lsls	r2, r1
	mvns	r1, r2
.L0804ECE2:
	ldm	r4!, {r0}
	ands	r0, r2
	stm	r3!, {r0}
	ldm	r4!, {r0}
	ands	r0, r1
	stm	r3!, {r0}
	ldm	r4!, {r0}
	ands	r0, r2
	stm	r3!, {r0}
	ldm	r4!, {r0}
	ands	r0, r1
	stm	r3!, {r0}
	ldm	r4!, {r0}
	ands	r0, r2
	stm	r3!, {r0}
	ldm	r4!, {r0}
	ands	r0, r1
	stm	r3!, {r0}
	ldm	r4!, {r0}
	ands	r0, r2
	stm	r3!, {r0}
	ldm	r4!, {r0}
	ands	r0, r1
	stm	r3!, {r0}
	cmp	r3, r7
	bne	.L0804ECE2
	movs	r0, #1
	b	.L0804ED30
	.word	0x0F0F0000
	.byte	0x0F
	.byte	0x0F
.L0804ED20:
	ldrh	r2, [r5, #0x14]
	lsls	r2, r2, #0x12
	lsrs	r2, r2, #0xf
	adds	r0, r4, #0
	adds	r1, r3, #0
	bl	func_080D2F04
	movs	r0, #0
.L0804ED30:
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0804ECAC, .-func_0804ECAC

@ ------------------------------------------------------------
@ func_0804ED38  @ ROM 0x04ED38  (168 bytes, 82 ins)  [Stan: func_0804EFAC @ 0804EFAC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804ED38
	.type func_0804ED38, %function
func_0804ED38:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #8
	adds	r6, r0, #0
	mov	sb, r1
	ldrh	r0, [r6, #0x14]
	mov	r8, r0
	ldrh	r1, [r6, #0x16]
	ldrb	r0, [r6, #0x18]
	adds	r0, r1, r0
	cmp	r0, #2
	ble	.L0804ED56
	subs	r0, #3
.L0804ED56:
	lsls	r0, r0, #2
	adds	r0, r0, r6
	ldr	r1, [r0, #8]
	mov	r2, r8
	lsrs	r0, r2, #2
	lsls	r0, r0, #4
	adds	r7, r1, r0
	movs	r0, #3
	ands	r2, r0
	cmp	r2, #3
	bhi	.L0804EDA2
	ldr	r1, [r7]
	ands	r2, r0
	lsls	r2, r2, #3
	add	r5, sp, #4
	movs	r3, #4
	movs	r4, #2
	adds	r0, r5, #0
	strh	r3, [r0]
	strh	r4, [r5, #2]
	ldr	r0, [sp, #4]
	adds	r1, #4
	mov	r3, sb
	str	r3, [sp]
	movs	r3, #0
	bl	func_0804E2D4
	adds	r2, r0, #0
	subs	r0, r2, #1
	cmp	r0, #1
	bhi	.L0804ED9E
	ldr	r1, [r7, #8]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	strb	r0, [r7, #0xc]
.L0804ED9E:
	adds	r0, r2, #0
	b	.L0804EDA4
.L0804EDA2:
	movs	r0, #0
.L0804EDA4:
	cmp	r0, #0
	beq	.L0804EDAC
	cmp	r0, #2
	bls	.L0804EDB0
.L0804EDAC:
	movs	r0, #0
	b	.L0804EDD2
.L0804EDB0:
	add	r0, r8
	cmp	r0, #0x1b
	bls	.L0804EDBC
	movs	r1, #0x1c
	bl	func_080D0706
.L0804EDBC:
	strh	r0, [r6, #0x14]
	mov	r0, sb
	cmp	r0, #0x20
	beq	.L0804EDCE
	ldr	r0, [pc, #0x18]
	cmp	sb, r0
	beq	.L0804EDCE
	movs	r0, #1
	strb	r0, [r6, #0x1b]
.L0804EDCE:
	movs	r0, #1
	strb	r0, [r6, #0x1a]
.L0804EDD2:
	add	sp, #8
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00008140
	.word	0x82812100
	.word	0x00004770
	.size func_0804ED38, .-func_0804ED38

@ ------------------------------------------------------------
@ func_0804EDEC  @ ROM 0x04EDEC  (128 bytes, 63 ins)  [Stan: func_0804F060 @ 0804F060]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EDEC
	.type func_0804EDEC, %function
func_0804EDEC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldrh	r0, [r5, #0x16]
	cmp	r0, #1
	bhi	.L0804EE04
	adds	r0, #1
	strh	r0, [r5, #0x16]
	b	.L0804EE5E
.L0804EE04:
	ldrb	r0, [r5, #0x18]
	adds	r0, #1
	strb	r0, [r5, #0x18]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bls	.L0804EE16
	movs	r0, #0
	strb	r0, [r5, #0x18]
.L0804EE16:
	ldrb	r1, [r5, #0x18]
	adds	r0, r1, #2
	cmp	r0, #2
	ble	.L0804EE20
	subs	r0, r1, #1
.L0804EE20:
	lsls	r0, r0, #2
	adds	r0, r0, r5
	mov	r6, sp
	movs	r1, #4
	mov	sb, r1
	movs	r1, #2
	mov	r8, r1
	ldr	r4, [r0, #8]
	movs	r7, #6
.L0804EE32:
	ldr	r1, [r4]
	mov	r0, sb
	strh	r0, [r6]
	mov	r0, r8
	strh	r0, [r6, #2]
	ldr	r0, [sp]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r1, [r4, #8]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	strb	r0, [r4, #0xc]
	adds	r4, #0x10
	subs	r7, #1
	cmp	r7, #0
	bge	.L0804EE32
	movs	r0, #1
	strb	r0, [r5, #0x19]
	strb	r0, [r5, #0x1a]
.L0804EE5E:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0804EDEC, .-func_0804EDEC

@ ------------------------------------------------------------
@ func_0804EE6C  @ ROM 0x04EE6C  (122 bytes, 60 ins)  [Stan: func_0804F0E0 @ 0804F0E0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EE6C
	.type func_0804EE6C, %function
func_0804EE6C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r3, r0, #0
	movs	r1, #0
	mov	r8, sp
	movs	r0, #2
	mov	sl, r0
.L0804EE82:
	movs	r7, #0
	lsls	r0, r1, #2
	adds	r1, #1
	mov	sb, r1
	adds	r6, r0, r3
	adds	r6, #8
.L0804EE8E:
	ldr	r5, [r6]
	lsls	r0, r7, #4
	adds	r5, r5, r0
	adds	r4, r5, #0
	ldm	r4!, {r1}
	movs	r0, #4
	mov	r2, r8
	strh	r0, [r2]
	mov	r0, sl
	strh	r0, [r2, #2]
	ldr	r0, [sp]
	adds	r1, #4
	movs	r2, #0
	str	r3, [sp, #4]
	bl	func_0804E5C8
	ldr	r1, [r4, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	strb	r0, [r5, #0xc]
	adds	r7, #1
	ldr	r3, [sp, #4]
	cmp	r7, #6
	ble	.L0804EE8E
	mov	r1, sb
	cmp	r1, #2
	ble	.L0804EE82
	movs	r0, #0
	movs	r1, #0
	strh	r1, [r3, #0x16]
	strh	r1, [r3, #0x14]
	movs	r1, #1
	strb	r1, [r3, #0x19]
	strb	r1, [r3, #0x1a]
	strb	r0, [r3, #0x1b]
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x47707E40
	.size func_0804EE6C, .-func_0804EE6C

@ ------------------------------------------------------------
@ func_0804EEEC  @ ROM 0x04EEEC  (18 bytes, 9 ins)  [Stan: func_0804F160 @ 0804F160]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EEEC
	.type func_0804EEEC, %function
func_0804EEEC:
	push	{lr}
	ldrb	r0, [r0, #4]
	adds	r1, r0, #0
	cmp	r0, #0
	beq	.L0804EEF8
	movs	r1, #1
.L0804EEF8:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.word	0x47702001
	.size func_0804EEEC, .-func_0804EEEC

@ ------------------------------------------------------------
@ func_0804EF04  @ ROM 0x04EF04  (34 bytes, 17 ins)  [Stan: func_0804F178 @ 0804F178]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EF04
	.type func_0804EF04, %function
func_0804EF04:
	push	{lr}
	adds	r1, r0, #0
	movs	r2, #0
	ldrb	r0, [r1, #8]
	cmp	r0, #0
	beq	.L0804EF20
	ldrb	r0, [r1, #4]
	adds	r1, r0, #0
	cmp	r0, #0
	beq	.L0804EF1A
	movs	r1, #1
.L0804EF1A:
	cmp	r1, #0
	beq	.L0804EF20
	movs	r2, #1
.L0804EF20:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_0804EF04, .-func_0804EF04

@ ------------------------------------------------------------
@ func_0804EF28  @ ROM 0x04EF28  (210 bytes, 98 ins)  [Stan: func_0804F19C @ 0804F19C]
@   refs: 0x080E4E68, 0x080F97D4, 0x084AE370
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804EF28
	.type func_0804EF28, %function
func_0804EF28:
	push	{r4, r5, lr}
	sub	sp, #0x60
	adds	r5, r0, #0
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #0x11
	lsrs	r2, r2, #0x16
	adds	r2, #3
	ldr	r1, [pc, #0xc4]
	adds	r0, r1, #0
	ands	r2, r0
	ldr	r0, [r5, #0xc]
	lsls	r0, r0, #0xd
	lsrs	r0, r0, #0x1c
	lsls	r0, r0, #0xc
	orrs	r2, r0
	lsls	r0, r2, #0x10
	orrs	r2, r0
	ldrb	r1, [r5, #0xc]
	lsls	r1, r1, #0x1b
	lsrs	r1, r1, #0x10
	movs	r4, #0xc0
	lsls	r4, r4, #0x13
	adds	r1, r1, r4
	str	r2, [sp, #0xc]
	add	r0, sp, #0xc
	ldr	r2, [pc, #0xa4]
	bl	func_080D2F04
	ldrb	r0, [r5, #0xc]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x10
	adds	r0, r0, r4
	movs	r1, #3
	str	r1, [sp]
	ldrh	r1, [r5, #0xc]
	lsls	r1, r1, #0x11
	lsrs	r1, r1, #0x16
	str	r1, [sp, #4]
	ldr	r1, [r5, #0xc]
	lsls	r1, r1, #0xd
	lsrs	r1, r1, #0x1c
	str	r1, [sp, #8]
	movs	r1, #0x10
	movs	r2, #0
	movs	r3, #0xe
	bl	func_080510AC
	ldrb	r0, [r5, #0xc]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x10
	adds	r0, r0, r4
	movs	r1, #7
	str	r1, [sp]
	ldrh	r1, [r5, #0xc]
	lsls	r1, r1, #0x11
	lsrs	r1, r1, #0x16
	str	r1, [sp, #4]
	ldr	r1, [r5, #0xc]
	lsls	r1, r1, #0xd
	lsrs	r1, r1, #0x1c
	str	r1, [sp, #8]
	movs	r1, #0
	movs	r2, #3
	movs	r3, #0x1e
	bl	func_080510AC
	ldr	r1, [r5, #0xc]
	lsls	r1, r1, #0xd
	lsrs	r1, r1, #0x1c
	ldr	r0, [pc, #0x50]
	ldr	r0, [r0]
	lsls	r1, r1, #5
	movs	r2, #0xa0
	lsls	r2, r2, #0x13
	adds	r1, r1, r2
	movs	r2, #8
	bl	func_080D2F04
	add	r4, sp, #0x30
	ldr	r1, [pc, #0x40]
	adds	r0, r4, #0
	bl	func_0805E410
	add	r0, sp, #0x10
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0805E4D4
	ldr	r0, [sp, #0x20]
	ldrb	r1, [r5, #0xe]
	lsls	r1, r1, #0x19
	lsrs	r1, r1, #0x1c
	lsls	r1, r1, #5
	ldr	r2, [pc, #0x28]
	adds	r1, r1, r2
	movs	r2, #8
	bl	func_080D2F04
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0x30]
	movs	r0, #0
	add	sp, #0x60
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x000003FF
	.word	0x010000A0
	.word	0x080F97D4
	.word	0x084AE370
	.word	0x05000200
	.word	0x080E4E68
	.size func_0804EF28, .-func_0804EF28

@ ------------------------------------------------------------
@ func_0804F014  @ ROM 0x04F014  (962 bytes, 455 ins)  [Stan: func_0804F288 @ 0804F288]
@   refs: 0x080E4FF4, 0x080E5018, 0x080E6CA8, 0x080E6CB8, 0x080E6CC8, 0x080E6CF0, 0x080E6D10, 0x080F97CC ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804F014
	.type func_0804F014, %function
func_0804F014:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
	mov	r8, r0
	movs	r0, #3
	ands	r1, r0
	mov	r0, r8
	ldrb	r4, [r0]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r4
	orrs	r0, r1
	movs	r4, #0x1f
	adds	r1, r2, #0
	ands	r1, r4
	lsls	r1, r1, #2
	movs	r4, #0x7d
	rsbs	r4, r4, #0
	ands	r0, r4
	orrs	r0, r1
	mov	r1, r8
	strb	r0, [r1]
	lsrs	r1, r2, #3
	movs	r0, #3
	ands	r1, r0
	lsls	r1, r1, #7
	mov	r0, r8
	ldrh	r4, [r0]
	ldr	r0, [pc, #0x384]
	ands	r0, r4
	orrs	r0, r1
	mov	r1, r8
	strh	r0, [r1]
	movs	r0, #7
	ands	r0, r2
	lsls	r0, r0, #6
	adds	r0, #0x14
	lsls	r0, r0, #9
	ldr	r1, [r1]
	ldr	r2, [pc, #0x370]
	ands	r1, r2
	orrs	r1, r0
	mov	r2, r8
	str	r1, [r2]
	movs	r0, #0xf
	ands	r3, r0
	lsls	r3, r3, #3
	ldrb	r1, [r2, #2]
	movs	r0, #0x79
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r2, #2]
	ldr	r0, [sp, #0x40]
	str	r0, [r2, #4]
	movs	r4, #0
	str	r4, [r2, #8]
	strb	r4, [r2, #0xc]
	movs	r0, #1
	strb	r0, [r2, #0xd]
	mov	r5, r8
	adds	r5, #0x10
	adds	r0, r5, #0
	ldr	r1, [sp, #0x48]
	bl	func_08007778
	mov	r0, r8
	adds	r0, #0x18
	ldr	r1, [sp, #0x44]
	movs	r2, #2
	bl	func_080083D8
	mov	r2, r8
	adds	r2, #0x20
	mov	r1, r8
	str	r4, [r1, #0x20]
	str	r4, [r2, #4]
	ldr	r0, [pc, #0x328]
	str	r0, [r2, #8]
	adds	r1, #0x30
	str	r1, [r2, #0xc]
	mov	r0, r8
	str	r4, [r0, #0x30]
	str	r4, [r1, #4]
	ldr	r0, [pc, #0x320]
	str	r0, [r1, #8]
	mov	r0, r8
	adds	r0, #0x2c
	str	r0, [r2, #0x10]
	str	r1, [r2, #0x14]
	adds	r2, #0x1c
	mov	r1, r8
	str	r4, [r1, #0x3c]
	adds	r0, #0x94
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r1, [pc, #0x30c]
	str	r1, [r0, #8]
	str	r2, [r0, #0xc]
	movs	r2, #0xd0
	add	r2, r8
	mov	sl, r2
	ldr	r0, [pc, #0x304]
	str	r0, [r2]
	str	r5, [r2, #4]
	mov	r1, r8
	adds	r1, #0xd8
	movs	r0, #2
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L0804F0F8:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L0804F0F8
	movs	r1, #0
	movs	r0, #0
	mov	r2, sl
	strh	r0, [r2, #0x14]
	strh	r0, [r2, #0x16]
	strb	r1, [r2, #0x18]
	strb	r1, [r2, #0x19]
	strb	r1, [r2, #0x1a]
	strb	r1, [r2, #0x1b]
	movs	r4, #0
	mov	r0, r8
	adds	r0, #0x10
	str	r0, [sp, #0x18]
	mov	r1, r8
	adds	r1, #0xd0
	str	r1, [sp, #0x10]
	mov	r2, r8
	adds	r2, #0xec
	str	r2, [sp, #0x14]
.L0804F126:
	movs	r0, #0x70
	bl	func_080005D4
	mov	sb, r0
	mov	r5, sb
	movs	r6, #6
	lsls	r0, r4, #2
	str	r0, [sp, #0xc]
	adds	r4, #1
	str	r4, [sp, #0x1c]
.L0804F13A:
	movs	r0, #0x82
	lsls	r0, r0, #1
	bl	func_080005D4
	adds	r4, r5, #0
	stm	r4!, {r0}
	adds	r0, r4, #0
	bl	func_0800787C
	movs	r1, #0
	str	r1, [r4, #4]
	strb	r1, [r5, #0xc]
	adds	r5, #0x10
	subs	r6, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r6, r0
	bne	.L0804F13A
	ldr	r7, [sp, #0xc]
	add	r7, sl
	adds	r7, #8
	ldr	r6, [r7]
	cmp	sb, r6
	beq	.L0804F19A
	cmp	r6, #0
	beq	.L0804F19A
	adds	r5, r6, #0
	adds	r5, #0x70
	cmp	r6, r5
	beq	.L0804F194
.L0804F176:
	subs	r5, #0x10
	adds	r4, r5, #4
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [r5]
	bl	func_08000608
	cmp	r6, r5
	bne	.L0804F176
.L0804F194:
	adds	r0, r6, #0
	bl	func_08000608
.L0804F19A:
	mov	r2, sb
	str	r2, [r7]
	movs	r0, #0
	mov	sb, r0
	ldr	r6, [sp, #0xc]
	add	r6, sl
	adds	r6, #8
	add	r7, sp, #8
.L0804F1AA:
	ldr	r1, [r6]
	mov	r2, sb
	lsls	r0, r2, #4
	adds	r5, r1, r0
	mov	r0, sp
	ldr	r1, [sp, #0x44]
	movs	r2, #3
	bl	func_080083D8
	adds	r4, r5, #4
	cmp	sp, r4
	beq	.L0804F1D4
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	ldr	r1, [sp, #4]
	adds	r0, r4, #0
	bl	func_08007CE0
	str	r0, [r4, #4]
.L0804F1D4:
	ldr	r1, [sp, #4]
	mov	r0, sp
	bl	func_08007C30
	mov	r0, sp
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [r4, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	cmp	r0, #0
	beq	.L0804F206
	ldr	r1, [r5]
	movs	r0, #4
	movs	r2, #2
	strh	r0, [r7]
	strh	r2, [r7, #2]
	ldr	r0, [sp, #8]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	movs	r0, #1
.L0804F206:
	strb	r0, [r5, #0xc]
	movs	r0, #1
	add	sb, r0
	mov	r1, sb
	cmp	r1, #6
	ble	.L0804F1AA
	ldr	r4, [sp, #0x1c]
	cmp	r4, #2
	ble	.L0804F126
	movs	r7, #0
	mov	r2, sl
	strb	r0, [r2, #0x1a]
	ldr	r0, [sp, #0x14]
	bl	func_080AD77C
	movs	r0, #0x90
	lsls	r0, r0, #1
	add	r0, r8
	str	r7, [r0]
	str	r7, [r0, #4]
	ldr	r1, [pc, #0x1c0]
	str	r1, [r0, #8]
	ldr	r1, [sp, #0x10]
	str	r1, [r0, #0xc]
	mov	r2, r8
	ldrh	r0, [r2]
	lsls	r0, r0, #0x17
	lsrs	r1, r0, #0x1e
	ldr	r0, [r2]
	lsls	r0, r0, #0xd
	lsrs	r5, r0, #0x16
	ldr	r0, [pc, #0x1ac]
	ldr	r0, [r0]
	lsrs	r6, r0, #5
	movs	r4, #0
	ldr	r0, [sp, #0x40]
	cmp	r0, #1
	bne	.L0804F254
	movs	r4, #1
.L0804F254:
	movs	r2, #0x98
	lsls	r2, r2, #1
	add	r2, r8
	ldr	r0, [pc, #0x19c]
	ldr	r3, [r0]
	lsls	r1, r1, #0xe
	lsls	r0, r5, #5
	adds	r1, r1, r0
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r1, r1, r0
	str	r7, [r2]
	str	r7, [r2, #4]
	ldr	r0, [pc, #0x18c]
	str	r0, [r2, #8]
	str	r3, [r2, #0xc]
	str	r1, [r2, #0x10]
	ldr	r1, [pc, #0x188]
	adds	r0, r1, #0
	adds	r1, r6, #0
	ands	r1, r0
	ldrh	r3, [r2, #0x14]
	ldr	r0, [pc, #0x180]
	ands	r0, r3
	orrs	r0, r1
	strh	r0, [r2, #0x14]
	ldrb	r1, [r2, #0x15]
	movs	r0, #0x41
	rsbs	r0, r0, #0
	ands	r0, r1
	lsls	r3, r4, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r2, #0x15]
	mov	r2, r8
	ldrb	r6, [r2]
	lsls	r6, r6, #0x19
	lsrs	r6, r6, #0x1b
	ldr	r4, [r2]
	lsls	r4, r4, #0xd
	lsrs	r4, r4, #0x16
	ldrb	r5, [r2, #2]
	lsls	r5, r5, #0x19
	lsrs	r5, r5, #0x1c
	ldr	r0, [sp, #0x18]
	ldr	r1, [r0, #4]
	bl	func_080074C8
	movs	r3, #0xa4
	lsls	r3, r3, #1
	add	r3, r8
	str	r7, [r3]
	str	r7, [r3, #4]
	ldr	r1, [pc, #0x144]
	str	r1, [r3, #8]
	ldrb	r2, [r3, #0xc]
	movs	r1, #0x20
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r6
	strb	r1, [r3, #0xc]
	lsls	r4, r4, #5
	ldrh	r2, [r3, #0xc]
	ldr	r1, [pc, #0x134]
	ands	r1, r2
	orrs	r1, r4
	strh	r1, [r3, #0xc]
	lsls	r5, r5, #0xf
	ldr	r1, [r3, #0xc]
	ldr	r2, [pc, #0x12c]
	ands	r1, r2
	orrs	r1, r5
	str	r1, [r3, #0xc]
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #3
	ldrb	r2, [r3, #0xe]
	movs	r1, #0x79
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r3, #0xe]
	movs	r0, #0xac
	lsls	r0, r0, #1
	add	r0, r8
	str	r7, [r0]
	movs	r0, #0xb0
	lsls	r0, r0, #1
	add	r0, r8
	ldr	r1, [pc, #0x108]
	bl	func_0805E410
	movs	r4, #0xc8
	lsls	r4, r4, #1
	add	r4, r8
	ldr	r1, [pc, #0x100]
	adds	r0, r4, #0
	bl	func_0805E410
	movs	r0, #0xe0
	lsls	r0, r0, #1
	add	r0, r8
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0805E568
	movs	r0, #0xea
	lsls	r0, r0, #1
	add	r0, r8
	ldr	r1, [sp, #0x44]
	movs	r2, #7
	bl	func_080083D8
	movs	r2, #0xee
	lsls	r2, r2, #1
	add	r2, r8
	ldrb	r1, [r2]
	movs	r4, #2
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	ands	r0, r1
	movs	r5, #3
	rsbs	r5, r5, #0
	ands	r0, r5
	strb	r0, [r2]
	movs	r0, #0xf2
	lsls	r0, r0, #1
	add	r0, r8
	bl	func_080AD638
	movs	r0, #0xf4
	lsls	r0, r0, #1
	add	r0, r8
	ldr	r1, [sp, #0x48]
	bl	func_08007778
	movs	r1, #0xf8
	lsls	r1, r1, #1
	add	r1, r8
	ldrb	r0, [r1]
	ands	r4, r0
	ands	r4, r5
	strb	r4, [r1]
	movs	r0, #2
	movs	r1, #1
	rsbs	r1, r1, #0
.L0804F37E:
	subs	r0, #1
	cmp	r0, r1
	bne	.L0804F37E
	movs	r1, #0xa0
	lsls	r1, r1, #3
	add	r1, r8
	movs	r0, #0
	strb	r0, [r1]
	ldr	r4, [pc, #0x8c]
	add	r4, r8
	ldr	r1, [pc, #0x8c]
	adds	r0, r4, #0
	bl	func_0805E410
	ldr	r0, [pc, #0x88]
	add	r0, r8
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0805E568
	movs	r0, #0xa9
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [sp, #0x48]
	bl	func_08007778
	movs	r2, #0xaa
	lsls	r2, r2, #3
	add	r2, r8
	ldrb	r0, [r2]
	movs	r1, #0x3f
	orrs	r0, r1
	strb	r0, [r2]
	mov	r0, r8
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFE7F
	.word	0xFFF801FF
	.word	0x080E4FF4
	.word	0x080E5018
	.word	0x080E6CC8
	.word	0x080E6CF0
	.word	0x080E6CB8
	.word	0x080F97D0
	.word	0x080F97CC
	.word	0x080E6D10
	.word	0x00003FFF
	.word	0xFFFFC000
	.word	0x080E6CA8
	.word	0xFFFF801F
	.word	0xFFF87FFF
	.word	0x084AE370
	.word	0x084AF4E4
	.word	0x00000504
	.word	0x084AE488
	.word	0x00000534
	.size func_0804F014, .-func_0804F014

@ ------------------------------------------------------------
@ func_0804F428  @ ROM 0x04F428  (254 bytes, 109 ins)  [Stan: func_0804F69C @ 0804F69C]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804F428
	.type func_0804F428, %function
func_0804F428:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r7, r1, #0
	movs	r0, #0xa9
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	ldr	r1, [pc, #0xe0]
	adds	r0, r6, r1
	ldr	r5, [pc, #0xe0]
	str	r5, [r0]
	movs	r0, #0xf4
	lsls	r0, r0, #1
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r0, r6, r1
	movs	r1, #2
	bl	func_080AD6BC
	movs	r0, #0xea
	lsls	r0, r0, #1
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xc8
	lsls	r1, r1, #1
	adds	r0, r6, r1
	str	r5, [r0]
	subs	r1, #0x30
	adds	r0, r6, r1
	str	r5, [r0]
	subs	r1, #0x18
	adds	r0, r6, r1
	movs	r1, #2
	bl	func_080098B4
	movs	r1, #0x98
	lsls	r1, r1, #1
	adds	r0, r6, r1
	movs	r1, #2
	bl	func_080098B4
	movs	r1, #0x90
	lsls	r1, r1, #1
	adds	r0, r6, r1
	movs	r1, #2
	bl	func_080098B4
	adds	r0, r6, #0
	adds	r0, #0xd0
	movs	r1, #2
	bl	func_080E07FC
	adds	r0, r6, #0
	adds	r0, #0xc0
	movs	r1, #2
	bl	func_080098B4
	adds	r1, r6, #0
	adds	r1, #0x3c
	ldr	r0, [r6, #0x3c]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r1, r1, r0
	adds	r0, r6, #0
	adds	r0, #0x40
	cmp	r0, r1
	beq	.L0804F4E2
.L0804F4DC:
	adds	r0, #0x10
	cmp	r0, r1
	bne	.L0804F4DC
.L0804F4E2:
	adds	r0, r6, #0
	adds	r0, #0x20
	movs	r1, #2
	bl	func_080098E4
	adds	r4, r6, #0
	adds	r4, #0x18
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	movs	r0, #1
	ands	r0, r7
	cmp	r0, #0
	beq	.L0804F520
	adds	r0, r6, #0
	bl	func_08000608
.L0804F520:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000504
	.word	0x080E4E68
	.size func_0804F428, .-func_0804F428

@ ------------------------------------------------------------
@ func_0804F530  @ ROM 0x04F530  (2974 bytes, 1146 ins)  [Stan: func_0804F7A4 @ 0804F7A4]
@   refs: 0x0804F570, 0x08083F40, 0x080E6CD8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0804F530
	.type func_0804F530, %function
func_0804F530:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xb8
	adds	r7, r0, #0
	str	r2, [sp, #0x78]
	str	r3, [sp, #0x7c]
	ldr	r0, [sp, #0xe0]
	mov	sl, r0
	ldrh	r3, [r1, #4]
	ldrh	r6, [r1, #8]
	ldrb	r2, [r7, #0xd]
	mov	r1, sp
	ldr	r0, [pc, #0x18]
	str	r0, [sp]
	str	r3, [sp, #4]
	strb	r2, [r1, #8]
	ldr	r0, [r7, #8]
	cmp	r0, #6
	bls	.L0804F55E
	b	.L0804F728
.L0804F55E:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080E6CD8
	.word	0x0804F570
	.word	0x0804F728
	.word	0x0804F58C
	.word	0x0804F60C
	.word	0x0804F728
	.word	0x0804F61E
	.word	0x0804F61E
	.word	0x0804F696
	.word	0x28087B38
	.word	0x1C38D916
	.word	0x680030EC
	.word	0x28011C01
	.word	0x2801D00A
	.word	0x2800DC02
	.word	0xE0BFD003
	.word	0xD0062902
	.word	0x2003E0BC
	.word	0xE0B960B8
	.word	0x60B82004
	.word	0x2005E0B6
	.word	0xE0B360B8
	.word	0x73383001
	.word	0x004921A4
	.word	0x68011878
	.word	0x43084248
	.word	0xDB002800
	.word	0x22AAE0A8
	.word	0x18B800D2
	.word	0x06807800
	.word	0x21010E80
	.word	0x28004008
	.word	0xE09DD100
	.word	0x2B004653
	.word	0xE099D100
	.word	0xF7B94650
	.word	0x0600FB6F
	.word	0xD0002800
	.word	0x4650E092
	.word	0xF7B921C8
	.word	0xE08DFAB5
	.word	0x1C017B38
	.word	0xD1012900
	.word	0xE08760B9
	.word	0x73383801
	.word	0x1C38E084
	.word	0x1C3930EC
	.word	0x466A31D0
	.word	0xF8C2F05E
	.word	0xD0092801
	.word	0xDC022801
	.word	0xD0032800
	.word	0x2802E014
	.word	0xE011D004
	.word	0xE00E2003
	.word	0xE00C2004
	.word	0x280568B8
	.word	0x24E0D00A
	.word	0x19380064
	.word	0x006D25C8
	.word	0x22001979
	.word	0xFF9AF00E
	.word	0x60B82005
	.word	0x30EB1C38
	.word	0x1C047801
	.word	0xD05B2900
	.word	0x00F626AA
	.word	0x780019B8
	.word	0x0E800680
	.word	0x40082104
	.word	0xD0052800
	.word	0x28004650
	.word	0x21C9D002
	.word	0xFA80F7B9
	.word	0x70202000
	.word	0x1C38E048
	.word	0x7E8030D0
	.word	0xD1432800
	.word	0x40032001
	.word	0xD0132B00
	.word	0x60B82003
	.word	0x00C921AA
	.word	0x78001878
	.word	0x0E800680
	.word	0x40082120
	.word	0xD0332800
	.word	0x2A004652
	.word	0x4650D030
	.word	0xF7B921C5
	.word	0xE02BFA53
	.word	0x0FDB0633
	.word	0x0FD20672
	.word	0x0FC906B1
	.word	0x0FC006F0
	.word	0x40414053
	.word	0xD01F428B
	.word	0x005B23AC
	.word	0x682518FC
	.word	0x004921AE
	.word	0x68001878
	.word	0x1C321C29
	.word	0xFF7AF000
	.word	0x42A86020
	.word	0x22AAD010
	.word	0x18B800D2
	.word	0x06807800
	.word	0x21100E80
	.word	0x28004008
	.word	0x4653D006
	.word	0xD0032B00
	.word	0x21CB4650
	.word	0xFA26F7B9
.L0804F728:
	adds	r3, r7, #0
	adds	r3, #0x20
	movs	r2, #0
	adds	r1, r7, #0
	adds	r1, #0x30
	ldr	r0, [r3, #0xc]
	cmp	r0, r1
	bne	.L0804F73A
	movs	r2, #1
.L0804F73A:
	cmp	r2, #0
	bne	.L0804F74C
	ldr	r4, [sp, #0xd8]
	ldr	r0, [r4, #8]
	ldr	r2, [r0, #0x1c]
	adds	r0, r4, #0
	adds	r1, r3, #0
	bl	func_080D30CC
.L0804F74C:
	ldr	r0, [r7, #8]
	cmp	r0, #0
	bne	.L0804F756
	bl	func_080500CE
.L0804F756:
	cmp	r0, #6
	beq	.L0804F76E
	mov	r5, sp
	adds	r5, #0xc
	str	r5, [sp, #0x90]
	cmp	r0, #5
	beq	.L0804F766
	b	.L0804F916
.L0804F766:
	ldrb	r0, [r7, #0xd]
	cmp	r0, #0
	bne	.L0804F76E
	b	.L0804F916
.L0804F76E:
	movs	r6, #0xe0
	lsls	r6, r6, #1
	adds	r4, r7, r6
	adds	r0, r4, #0
	bl	func_0805E634
	mov	r8, r0
	add	r5, sp, #0xc
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	movs	r4, #0xe2
	lsls	r4, r4, #1
	adds	r0, r7, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r5, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r6, r8
	lsls	r0, r6, #0x1e
	str	r5, [sp, #0x90]
	movs	r1, #0x18
	adds	r1, r1, r7
	mov	sb, r1
	cmp	r0, #0
	bge	.L0804F7F6
	ldr	r5, [sp, #0x14]
	ldr	r1, [r1, #4]
	mov	r0, sb
	bl	func_08007D54
	adds	r2, r0, #0
	add	r1, sp, #0x14
	ldr	r0, [sp, #0x14]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0804F7C2
	ldrh	r3, [r1, #4]
.L0804F7C2:
	adds	r4, r7, #0
	adds	r4, #0x3c
	lsls	r2, r2, #5
	ldr	r6, [pc, #0x88]
	adds	r2, r2, r6
	add	r0, sp, #0x2c
	adds	r1, r5, #0
	bl	func_08008F14
	ldr	r0, [r7, #0x3c]
	add	r6, sp, #0x2c
	cmp	r0, #7
	bhi	.L0804F7F6
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0804F7F0
	adds	r1, r6, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0804F7F0:
	ldr	r0, [r7, #0x3c]
	adds	r0, #1
	str	r0, [r7, #0x3c]
.L0804F7F6:
	ldr	r0, [sp, #0xc]
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [sp, #0x58]
	str	r1, [sp, #0x5c]
	ldr	r0, [r7, #8]
	cmp	r0, #6
	bne	.L0804F864
	movs	r5, #0xae
	lsls	r5, r5, #1
	adds	r0, r7, r5
	ldr	r0, [r0]
	movs	r6, #0xac
	lsls	r6, r6, #1
	adds	r1, r7, r6
	ldr	r1, [r1]
	bl	func_0805055C
	add	r4, sp, #0x58
	ldrb	r3, [r4]
	adds	r3, #0x73
	lsls	r2, r0, #0x1e
	lsrs	r2, r2, #0x1e
	lsls	r1, r2, #4
	adds	r1, r1, r2
	adds	r3, r3, r1
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	ldr	r1, [pc, #0x28]
	ldr	r2, [sp, #0x58]
	ands	r2, r1
	orrs	r2, r3
	lsls	r1, r2, #7
	lsrs	r1, r1, #0x17
	adds	r1, #8
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	lsls	r0, r0, #3
	adds	r1, r1, r0
	ldr	r0, [pc, #0x14]
	ands	r1, r0
	lsls	r1, r1, #0x10
	ldr	r0, [pc, #0x14]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x58]
	b	.L0804F8BE
	.word	0x06010000
	.word	0xFFFFFF00
	.word	0x000001FF
	.word	0xFE00FFFF
.L0804F864:
	ldr	r3, [sp, #0x58]
	lsls	r0, r3, #7
	lsrs	r0, r0, #0x17
	adds	r0, #0xec
	ldr	r1, [pc, #0x1e0]
	ands	r0, r1
	lsls	r0, r0, #0x10
	ldr	r2, [pc, #0x1e0]
	ands	r2, r3
	orrs	r2, r0
	str	r2, [sp, #0x58]
	add	r3, sp, #0x58
	ldrb	r0, [r3]
	adds	r0, #0xa0
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r1, [pc, #0x1d0]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0x58]
	mov	r1, r8
	lsls	r0, r1, #0x1f
	adds	r4, r3, #0
	cmp	r0, #0
	bne	.L0804F8BE
	lsls	r0, r1, #0x1e
	cmp	r0, #0
	bge	.L0804F8BE
	movs	r2, #0xaa
	lsls	r2, r2, #3
	adds	r0, r7, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1a
	movs	r1, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L0804F8BE
	mov	r3, sl
	cmp	r3, #0
	beq	.L0804F8BE
	mov	r0, sl
	movs	r1, #0xca
	bl	func_08008B74
.L0804F8BE:
	adds	r0, r7, #0
	adds	r0, #0x10
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x188]
	ldr	r1, [r4, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r4, #4]
	mov	r5, sb
	ldr	r1, [r5, #4]
	mov	r0, sb
	bl	func_08007D54
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x174]
	ldr	r1, [r4, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r4, #4]
	movs	r0, #0x80
	lsls	r0, r0, #5
	ldr	r1, [sp, #0x58]
	orrs	r1, r0
	str	r1, [sp, #0x58]
	ldr	r6, [sp, #0x78]
	ldrb	r2, [r6]
	cmp	r2, #0x7f
	bhi	.L0804F916
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r6, r0
	str	r1, [r0]
	ldrh	r1, [r4, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r6]
.L0804F916:
	movs	r6, #0
	ldrb	r2, [r7]
	lsls	r5, r2, #0x1e
	lsrs	r5, r5, #0x1e
	movs	r0, #0x80
	lsls	r0, r0, #1
	lsls	r0, r5
	movs	r3, #0xc0
	lsls	r3, r3, #7
	adds	r1, r3, #0
	orrs	r0, r1
	ldr	r4, [sp, #0x7c]
	ldrh	r1, [r4]
	orrs	r0, r1
	strh	r0, [r4]
	lsls	r3, r5, #1
	lsls	r4, r5, #2
	adds	r3, #8
	ldr	r0, [sp, #0x7c]
	adds	r3, r0, r3
	ldrh	r1, [r3]
	movs	r0, #0x73
	ands	r1, r0
	lsls	r2, r2, #0x19
	lsrs	r2, r2, #0x1b
	lsls	r2, r2, #8
	ldrh	r0, [r7]
	lsls	r0, r0, #0x17
	lsrs	r0, r0, #0x1e
	lsls	r0, r0, #2
	orrs	r2, r0
	orrs	r1, r2
	ldr	r2, [sp, #0x90]
	strh	r1, [r2]
	strh	r1, [r3]
	strh	r6, [r2]
	adds	r0, r4, #0
	adds	r0, #0x10
	ldr	r3, [sp, #0x7c]
	adds	r0, r3, r0
	strh	r6, [r0]
	ldr	r6, [pc, #0xf8]
	adds	r0, r6, #0
	strh	r0, [r2]
	adds	r4, #0x12
	adds	r4, r3, r4
	strh	r0, [r4]
	movs	r1, #0x3f
	strh	r1, [r2]
	adds	r2, r3, #0
	adds	r2, #0x48
	strh	r1, [r2]
	movs	r0, #1
	lsls	r0, r5
	bics	r1, r0
	ldr	r0, [sp, #0x90]
	strh	r1, [r0]
	adds	r0, r3, #0
	adds	r0, #0x4a
	strh	r1, [r0]
	ldrb	r6, [r7, #0xc]
	str	r2, [sp, #0xa4]
	str	r0, [sp, #0xa8]
	cmp	r6, #8
	bhi	.L0804F99A
	b	.L0804FFFC
.L0804F99A:
	adds	r1, r7, #0
	adds	r1, #0xd0
	str	r1, [sp, #0x80]
	ldr	r0, [r1, #4]
	ldr	r1, [r0, #4]
	bl	func_080074C8
	ldr	r2, [sp, #0x7c]
	adds	r2, #0x40
	str	r2, [sp, #0x94]
	ldr	r3, [sp, #0x7c]
	adds	r3, #0x44
	str	r3, [sp, #0x9c]
	ldr	r4, [sp, #0x7c]
	adds	r4, #0x42
	str	r4, [sp, #0x98]
	ldr	r5, [sp, #0x7c]
	adds	r5, #0x46
	str	r5, [sp, #0xa0]
	adds	r6, r7, #0
	adds	r6, #0xc0
	str	r6, [sp, #0xb0]
	cmp	r0, #0
	bge	.L0804F9CC
	b	.L0804FAF2
.L0804F9CC:
	movs	r1, #0
	movs	r2, #0x6b
	mov	sl, r2
	mov	r3, sp
	adds	r3, #0x68
	str	r3, [sp, #0xac]
	lsls	r0, r0, #4
	str	r0, [sp, #0x88]
.L0804F9DC:
	ldr	r4, [sp, #0x80]
	ldrb	r0, [r4, #0x18]
	adds	r0, r1, r0
	cmp	r0, #2
	ble	.L0804F9E8
	subs	r0, #3
.L0804F9E8:
	lsls	r0, r0, #2
	ldr	r5, [sp, #0x80]
	adds	r0, r0, r5
	ldr	r0, [r0, #8]
	movs	r6, #8
	mov	sb, r6
	adds	r1, #1
	str	r1, [sp, #0x84]
	mov	r1, sl
	adds	r1, #0x11
	str	r1, [sp, #0x8c]
	ldr	r4, [sp, #0xac]
	adds	r6, r0, #4
	adds	r5, r0, #0
	movs	r2, #6
	mov	r8, r2
.L0804FA08:
	movs	r0, #0
	movs	r1, #0
	str	r0, [sp, #0x60]
	str	r1, [sp, #0x64]
	movs	r0, #0x80
	lsls	r0, r0, #5
	ldr	r2, [sp, #0x60]
	orrs	r2, r0
	ldr	r0, [pc, #0x4c]
	ands	r2, r0
	movs	r0, #0x80
	lsls	r0, r0, #7
	orrs	r2, r0
	ldr	r0, [pc, #0x48]
	ands	r2, r0
	movs	r0, #0x80
	lsls	r0, r0, #0x18
	orrs	r2, r0
	str	r2, [sp, #0x60]
	ldr	r1, [r5, #8]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0804FA70
	adds	r0, r6, #0
	bl	func_08007D54
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r3, [pc, #0x1c]
	add	r2, sp, #0x60
	ldr	r1, [r2, #4]
	ands	r1, r3
	orrs	r1, r0
	str	r1, [r2, #4]
	b	.L0804FA7C
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFF00
	.word	0xFFFF0FFF
	.word	0xFFFFFC00
	.word	0x0000FFB0
	.word	0xFFFF3FFF
	.word	0x3FFFFFFF
.L0804FA70:
	ldr	r0, [pc, #0x378]
	ands	r0, r2
	movs	r1, #0x80
	lsls	r1, r1, #2
	orrs	r0, r1
	str	r0, [sp, #0x60]
.L0804FA7C:
	ldr	r0, [sp, #0x60]
	ldr	r1, [sp, #0x64]
	str	r0, [sp, #0x68]
	str	r1, [sp, #0x6c]
	mov	r3, sl
	lsls	r1, r3, #0x18
	lsrs	r1, r1, #0x18
	ldr	r2, [pc, #0x364]
	ldr	r0, [sp, #0x68]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x68]
	ldr	r1, [pc, #0x35c]
	adds	r0, r1, #0
	mov	r2, sb
	ands	r2, r0
	ldrh	r0, [r4, #2]
	ldr	r3, [pc, #0x358]
	adds	r1, r3, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r4, #2]
	ldrb	r1, [r4, #5]
	movs	r0, #0xf
	ands	r0, r1
	ldr	r1, [sp, #0x88]
	orrs	r0, r1
	strb	r0, [r4, #5]
	ldr	r3, [sp, #0x78]
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L0804FAD2
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r1, [sp, #0x68]
	str	r1, [r0]
	ldr	r3, [sp, #0xac]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	ldr	r1, [sp, #0x78]
	strb	r0, [r1]
.L0804FAD2:
	adds	r6, #0x10
	adds	r5, #0x10
	movs	r2, #1
	rsbs	r2, r2, #0
	add	r8, r2
	movs	r3, #0x20
	add	sb, r3
	mov	r0, r8
	cmp	r0, #0
	bge	.L0804FA08
	ldr	r1, [sp, #0x84]
	ldr	r2, [sp, #0x8c]
	mov	sl, r2
	cmp	r1, #2
	bgt	.L0804FAF2
	b	.L0804F9DC
.L0804FAF2:
	ldr	r3, [sp, #0xd8]
	ldr	r0, [r3, #8]
	movs	r4, #0x90
	lsls	r4, r4, #1
	adds	r1, r7, r4
	ldr	r2, [r0, #0x10]
	adds	r0, r3, #0
	bl	func_080D30CC
	movs	r0, #0xf0
	ldr	r5, [sp, #0x90]
	strh	r0, [r5]
	ldr	r6, [sp, #0x94]
	strh	r0, [r6]
	ldr	r1, [pc, #0x2ec]
	adds	r0, r1, #0
	strh	r0, [r5]
	ldr	r2, [sp, #0x9c]
	strh	r0, [r2]
	movs	r3, #0xee
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L0804FB28
	b	.L0804FDCC
.L0804FB28:
	adds	r4, #0xb4
	adds	r4, r4, r7
	mov	sb, r4
	ldr	r1, [r4, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0804FB3A
	b	.L0804FDCC
.L0804FB3A:
	movs	r5, #0xf4
	lsls	r5, r5, #1
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0804FB4C
	b	.L0804FDCC
.L0804FB4C:
	movs	r6, #0xa0
	lsls	r6, r6, #3
	adds	r0, r7, r6
	ldrb	r0, [r0]
	add	r6, sp, #0x2c
	cmp	r0, #0
	bne	.L0804FB5C
	b	.L0804FC9E
.L0804FB5C:
	movs	r1, #0xa9
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0804FB6E
	b	.L0804FC9E
.L0804FB6E:
	ldr	r2, [pc, #0x290]
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_0805E634
	adds	r5, r0, #0
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	movs	r4, #0xa7
	lsls	r4, r4, #3
	adds	r0, r7, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r0, [sp, #0x90]
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	lsls	r5, r5, #0x1e
	cmp	r5, #0
	bge	.L0804FC48
	add	r0, sp, #0x14
	ldr	r5, [sp, #0x14]
	mov	r8, r5
	movs	r3, #0
	cmp	r5, #0
	beq	.L0804FBAA
	ldrh	r3, [r0, #4]
.L0804FBAA:
	adds	r5, r3, #0
	movs	r0, #0x80
	lsls	r0, r0, #1
	cmp	r5, r0
	bls	.L0804FBB6
	adds	r5, r0, #0
.L0804FBB6:
	mov	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	adds	r4, r7, #0
	adds	r4, #0x3c
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x23c]
	adds	r2, r2, r1
	adds	r0, r6, #0
	mov	r1, r8
	adds	r3, r5, #0
	bl	func_08008F14
	ldr	r0, [r7, #0x3c]
	cmp	r0, #7
	bhi	.L0804FBF4
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0804FBEE
	adds	r1, r6, #0
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0804FBEE:
	ldr	r0, [r7, #0x3c]
	adds	r0, #1
	str	r0, [r7, #0x3c]
.L0804FBF4:
	add	r0, sp, #0x1c
	ldr	r1, [sp, #0x1c]
	mov	r8, r1
	movs	r3, #0
	cmp	r1, #0
	beq	.L0804FC02
	ldrh	r3, [r0, #4]
.L0804FC02:
	adds	r5, r3, #0
	cmp	r5, #0x20
	bls	.L0804FC0A
	movs	r5, #0x20
.L0804FC0A:
	movs	r2, #0xa9
	lsls	r2, r2, #3
	adds	r0, r7, r2
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	lsls	r2, r2, #5
	ldr	r3, [pc, #0x1ec]
	adds	r2, r2, r3
	add	r0, sp, #0x2c
	mov	r1, r8
	adds	r3, r5, #0
	bl	func_08008F14
	ldr	r0, [r7, #0x3c]
	cmp	r0, #7
	bhi	.L0804FC48
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0804FC42
	adds	r1, r6, #0
	ldm	r1!, {r2, r4, r5}
	stm	r0!, {r2, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0804FC42:
	ldr	r0, [r7, #0x3c]
	adds	r0, #1
	str	r0, [r7, #0x3c]
.L0804FC48:
	add	r4, sp, #0x3c
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	movs	r0, #0x34
	strh	r0, [r4]
	movs	r0, #0x5c
	strh	r0, [r4, #2]
	movs	r3, #0xea
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, #0x78
	strh	r0, [r4, #6]
	movs	r5, #0xa9
	lsls	r5, r5, #3
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	movs	r0, #1
	strb	r0, [r4, #0x18]
	ldr	r0, [sp, #0xc]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0804FC96
	ldr	r0, [sp, #0x90]
	ldrh	r2, [r0, #4]
.L0804FC96:
	ldr	r0, [sp, #0x78]
	adds	r3, r4, #0
	bl	func_0805E6E0
.L0804FC9E:
	movs	r2, #0xf2
	lsls	r2, r2, #1
	adds	r1, r7, r2
	ldr	r0, [sp, #0x90]
	bl	func_080AD740
	movs	r3, #0xee
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L0804FD78
	add	r0, sp, #0x14
	ldr	r4, [sp, #0x14]
	mov	r8, r4
	movs	r3, #0
	cmp	r4, #0
	beq	.L0804FCC6
	ldrh	r3, [r0, #4]
.L0804FCC6:
	adds	r5, r3, #0
	movs	r0, #0xc0
	lsls	r0, r0, #4
	cmp	r5, r0
	bls	.L0804FCD2
	adds	r5, r0, #0
.L0804FCD2:
	movs	r1, #0xea
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	adds	r4, r7, #0
	adds	r4, #0x3c
	lsls	r2, r2, #5
	ldr	r3, [pc, #0x124]
	adds	r2, r2, r3
	add	r0, sp, #0x2c
	mov	r1, r8
	adds	r3, r5, #0
	bl	func_08008F14
	ldr	r0, [r7, #0x3c]
	cmp	r0, #7
	bhi	.L0804FD14
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0804FD0E
	adds	r1, r6, #0
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0804FD0E:
	ldr	r0, [r7, #0x3c]
	adds	r0, #1
	str	r0, [r7, #0x3c]
.L0804FD14:
	add	r0, sp, #0x1c
	ldr	r5, [sp, #0x1c]
	mov	r8, r5
	movs	r3, #0
	cmp	r5, #0
	beq	.L0804FD22
	ldrh	r3, [r0, #4]
.L0804FD22:
	adds	r5, r3, #0
	cmp	r5, #0x20
	bls	.L0804FD2A
	movs	r5, #0x20
.L0804FD2A:
	movs	r1, #0xf4
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	lsls	r2, r2, #5
	ldr	r3, [pc, #0xcc]
	adds	r2, r2, r3
	add	r0, sp, #0x2c
	mov	r1, r8
	adds	r3, r5, #0
	bl	func_08008F14
	ldr	r0, [r7, #0x3c]
	cmp	r0, #7
	bhi	.L0804FD68
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0804FD62
	adds	r1, r6, #0
	ldm	r1!, {r2, r4, r5}
	stm	r0!, {r2, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0804FD62:
	ldr	r0, [r7, #0x3c]
	adds	r0, #1
	str	r0, [r7, #0x3c]
.L0804FD68:
	movs	r3, #0xee
	lsls	r3, r3, #1
	adds	r2, r7, r3
	ldrb	r1, [r2]
	movs	r0, #3
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r2]
.L0804FD78:
	adds	r4, r6, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	movs	r0, #0x28
	strh	r0, [r4]
	movs	r0, #0x68
	strh	r0, [r4, #2]
	movs	r5, #0xea
	lsls	r5, r5, #1
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_08007D54
	strh	r0, [r4, #6]
	movs	r1, #0xf4
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	movs	r0, #1
	strb	r0, [r4, #0x18]
	ldr	r0, [sp, #0xc]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0804FDC4
	ldr	r3, [sp, #0x90]
	ldrh	r2, [r3, #4]
.L0804FDC4:
	ldr	r0, [sp, #0x78]
	adds	r3, r6, #0
	bl	func_0805E6E0
.L0804FDCC:
	movs	r4, #0xf8
	lsls	r4, r4, #1
	adds	r0, r7, r4
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1f
	cmp	r0, #0
	bne	.L0804FDDC
	b	.L0804FFDC
.L0804FDDC:
	movs	r5, #0xea
	lsls	r5, r5, #1
	adds	r4, r7, r5
	ldr	r2, [r4, #4]
	rsbs	r0, r2, #0
	orrs	r0, r2
	cmp	r0, #0
	b	.L0804FE10
	.word	0xFFFFFCFF
	.word	0xFFFFFF00
	.word	0x000001FF
	.word	0xFFFFFE00
	.word	0x000068A0
	.word	0x00000534
	.word	0x06010F00
	.word	0x05000200
	.word	0x06010000
.L0804FE10:
	blt	.L0804FE14
	b	.L0804FFDC
.L0804FE14:
	ldr	r6, [sp, #0xa4]
	ldrh	r0, [r6]
	movs	r5, #0xfc
	lsls	r5, r5, #6
	adds	r1, r5, #0
	orrs	r0, r1
	strh	r0, [r6]
	ldrb	r0, [r7]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r1, #1
	lsls	r1, r0
	movs	r0, #0x3f
	bics	r0, r1
	lsls	r0, r0, #8
	ldr	r6, [sp, #0xa8]
	ldrh	r1, [r6]
	orrs	r0, r1
	strh	r0, [r6]
	ldr	r1, [pc, #0x170]
	adds	r0, r1, #0
	ldr	r5, [sp, #0x90]
	strh	r0, [r5]
	ldr	r6, [sp, #0x98]
	strh	r0, [r6]
	ldr	r1, [pc, #0x168]
	adds	r0, r1, #0
	strh	r0, [r5]
	ldr	r5, [sp, #0xa0]
	strh	r0, [r5]
	lsls	r0, r3, #0x1e
	movs	r6, #0x10
	adds	r6, r6, r7
	mov	sl, r6
	add	r1, sp, #0x70
	mov	r8, r1
	cmp	r0, #0
	bge	.L0804FED6
	adds	r0, r4, #0
	adds	r1, r2, #0
	bl	func_08007D54
	movs	r2, #0
	mov	sb, r2
	adds	r4, r7, #0
	adds	r4, #0x3c
	lsls	r0, r0, #5
	ldr	r3, [pc, #0x140]
	adds	r3, r0, r3
	str	r3, [sp, #0xb4]
	movs	r6, #0xfc
	lsls	r6, r6, #1
	adds	r5, r7, r6
.L0804FE7E:
	add	r0, sp, #0xc
	adds	r1, r5, #0
	ldr	r2, [sp, #0xb4]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_08008F14
	ldr	r0, [r7, #0x3c]
	cmp	r0, #7
	bhi	.L0804FEAC
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0804FEA6
	ldr	r1, [sp, #0x90]
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0804FEA6:
	ldr	r0, [r7, #0x3c]
	adds	r0, #1
	str	r0, [r7, #0x3c]
.L0804FEAC:
	ldr	r0, [sp, #0xb4]
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r0, r1
	str	r0, [sp, #0xb4]
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r5, r5, r2
	movs	r3, #1
	add	sb, r3
	mov	r6, sb
	cmp	r6, #2
	bls	.L0804FE7E
	movs	r0, #0xf8
	lsls	r0, r0, #1
	adds	r2, r7, r0
	ldrb	r1, [r2]
	movs	r0, #3
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r2]
.L0804FED6:
	movs	r0, #0
	movs	r1, #0
	str	r0, [sp, #0x70]
	str	r1, [sp, #0x74]
	ldr	r1, [pc, #0xd8]
	ldr	r0, [sp, #0x70]
	ands	r0, r1
	movs	r1, #0x54
	orrs	r0, r1
	ldr	r1, [pc, #0xd0]
	ands	r0, r1
	movs	r1, #0x88
	lsls	r1, r1, #0x10
	orrs	r0, r1
	ldr	r1, [pc, #0xcc]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #7
	orrs	r0, r1
	ldr	r1, [pc, #0xc4]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #0x18
	orrs	r0, r1
	str	r0, [sp, #0x70]
	movs	r1, #0xea
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, #0x60
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r4, [pc, #0xac]
	mov	r2, r8
	ldr	r1, [r2, #4]
	ands	r1, r4
	orrs	r1, r0
	str	r1, [r2, #4]
	mov	r3, sl
	ldr	r1, [r3, #4]
	mov	r0, sl
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x90]
	mov	r5, r8
	ldr	r1, [r5, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r5, #4]
	movs	r1, #0x80
	lsls	r1, r1, #5
	ldr	r0, [sp, #0x70]
	orrs	r0, r1
	str	r0, [sp, #0x70]
	movs	r5, #0
	mov	r3, r8
	ldr	r6, [pc, #0x78]
	mov	sb, r6
.L0804FF58:
	ldr	r0, [sp, #0x78]
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0804FF76
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r0, r1
	ldr	r0, [sp, #0x70]
	str	r0, [r1]
	mov	r6, r8
	ldrh	r0, [r6, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	ldr	r1, [sp, #0x78]
	strb	r0, [r1]
.L0804FF76:
	ldrh	r2, [r3, #2]
	lsls	r1, r2, #0x17
	lsrs	r1, r1, #0x17
	adds	r1, #0x20
	ldr	r6, [pc, #0x54]
	adds	r0, r6, #0
	ands	r1, r0
	mov	r0, sb
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3, #2]
	ldrh	r2, [r3, #4]
	lsls	r1, r2, #0x16
	lsrs	r1, r1, #0x16
	adds	r1, #8
	ldr	r6, [pc, #0x40]
	adds	r0, r6, #0
	ands	r1, r0
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3, #4]
	adds	r5, #1
	cmp	r5, #2
	bls	.L0804FF58
	b	.L08050066
	.word	0x80F00000
	.word	0x50680000
	.word	0x0C000000
	.word	0xFF000601
	.word	0xFFFFFFFF
	.word	0x3FFFFE00
	.word	0xFFFFFFFF
	.word	0xFC003FFF
	.word	0x0FFFFFFF
	.word	0xFE00FFFF
	.word	0x01FFFFFF
	.word	0x03FF0000
	.byte	0x00
	.byte	0x00
.L0804FFDC:
	ldr	r1, [pc, #0x14]
	adds	r0, r1, #0
	ldr	r2, [sp, #0x90]
	strh	r0, [r2]
	ldr	r3, [sp, #0x98]
	strh	r0, [r3]
	ldr	r4, [pc, #0xc]
	adds	r0, r4, #0
	strh	r0, [r2]
	ldr	r5, [sp, #0xa0]
	strh	r0, [r5]
	b	.L08050066
	.word	0x0000F0F0
	.word	0x0000A0A0
.L0804FFFC:
	lsls	r0, r6, #3
	subs	r0, r0, r6
	lsls	r0, r0, #3
	movs	r1, #9
	bl	func_080D0692
	adds	r5, r0, #0
	lsrs	r0, r5, #0x1f
	adds	r0, r5, r0
	asrs	r0, r0, #1
	movs	r4, #0x84
	subs	r4, r4, r0
	lsls	r0, r6, #4
	subs	r0, r0, r6
	lsls	r0, r0, #4
	movs	r1, #9
	bl	func_080D0692
	lsrs	r2, r0, #0x1f
	adds	r2, r0, r2
	asrs	r2, r2, #1
	movs	r1, #0x78
	subs	r1, r1, r2
	lsls	r2, r1, #8
	adds	r1, r1, r0
	orrs	r2, r1
	ldr	r6, [sp, #0x90]
	strh	r2, [r6]
	ldr	r0, [sp, #0x7c]
	adds	r0, #0x40
	strh	r2, [r0]
	lsls	r0, r4, #8
	adds	r4, r4, r5
	orrs	r0, r4
	strh	r0, [r6]
	ldr	r1, [sp, #0x7c]
	adds	r1, #0x44
	strh	r0, [r1]
	ldr	r1, [pc, #0x40]
	adds	r0, r1, #0
	strh	r0, [r6]
	ldr	r1, [sp, #0x7c]
	adds	r1, #0x42
	strh	r0, [r1]
	ldr	r2, [pc, #0x38]
	adds	r0, r2, #0
	strh	r0, [r6]
	ldr	r1, [sp, #0x7c]
	adds	r1, #0x46
	strh	r0, [r1]
	adds	r3, r7, #0
	adds	r3, #0xc0
	str	r3, [sp, #0xb0]
.L08050066:
	ldr	r0, [r7, #4]
	cmp	r0, #2
	bne	.L0805009C
	ldr	r4, [sp, #0xa4]
	ldrh	r0, [r4]
	ldr	r5, [pc, #0x20]
	adds	r1, r5, #0
	orrs	r0, r1
	strh	r0, [r4]
	ldrb	r0, [r7]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r1, #1
	lsls	r1, r0
	ldr	r0, [pc, #0x14]
	orrs	r1, r0
	ldr	r6, [sp, #0x7c]
	str	r1, [r6, #0x50]
	b	.L080500BE
	.word	0x0000F0F0
	.word	0x0000A0A0
	.word	0x00002020
	.word	0x08083F40
.L0805009C:
	cmp	r0, #1
	bne	.L080500BE
	movs	r0, #0x98
	lsls	r0, r0, #1
	adds	r3, r7, r0
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080500BE
	ldr	r1, [sp, #0xdc]
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0x10]
	adds	r0, r1, #0
	adds	r1, r3, #0
	bl	func_080D30CC
.L080500BE:
	ldr	r2, [sp, #0xd8]
	ldr	r0, [r2, #8]
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0xd8]
	ldr	r1, [sp, #0xb0]
	bl	func_080D30CC
	b	func_0805010E
	.size func_0804F530, .-func_0804F530
