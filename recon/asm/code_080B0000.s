@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x080B0000 - 0x080C0000
@  file offset: 0x0B0000 - 0x0C0000
@  functions : 97
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_080B0140  @ ROM 0x0B0140  (550 bytes, 249 ins)  [Stan: func_080B0708 @ 080B0708]
@   refs: 0x081070AC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B0140
	.type func_080B0140, %function
func_080B0140:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x44
	mov	sb, r0
	cmp	r1, #0x3c
	beq	.L080B0154
	b	.L080B0356
.L080B0154:
	ldr	r5, [pc, #0x90]
	add	r5, sb
	ldrb	r0, [r5]
	subs	r0, #1
	movs	r1, #0
	mov	sl, r1
	strb	r0, [r5]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #9
	bne	.L080B0176
	ldr	r0, [pc, #0x80]
	add	r0, sb
	movs	r1, #0xc0
	lsls	r1, r1, #1
	bl	func_08008C30
.L080B0176:
	ldrb	r0, [r5]
	add	r1, sp, #0xc
	movs	r2, #0
	bl	func_0804E98C
	ldrb	r0, [r5]
	cmp	r0, #9
	bhi	.L080B01A6
	add	r0, sp, #0x14
	ldr	r1, [pc, #0x64]
	movs	r2, #3
	bl	func_080D314C
	add	r1, sp, #0xc
	adds	r0, r1, #0
	ldrb	r0, [r0]
	strb	r0, [r1, #2]
	adds	r0, r1, #0
	ldrb	r0, [r0, #1]
	strb	r0, [r1, #3]
	movs	r0, #0x82
	strb	r0, [r1]
	movs	r0, #0x4f
	strb	r0, [r1, #1]
.L080B01A6:
	add	r0, sp, #0x28
	movs	r6, #4
	movs	r7, #2
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x28]
	mov	r4, sb
	adds	r4, #0xc
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	ldrb	r0, [r5]
	mov	r8, r4
	cmp	r0, #9
	bls	.L080B01F4
	movs	r1, #1
	add	r0, sp, #0x2c
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x2c]
	add	r2, sp, #0xc
	str	r2, [sp]
	mov	r3, sl
	str	r3, [sp, #4]
	str	r1, [sp, #8]
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	b	.L080B0212
	.word	0x090B0000
	.word	0x080C0000
	.word	0x70AC0000
	.byte	0x10
	.byte	0x08
.L080B01F4:
	movs	r1, #3
	add	r0, sp, #0x30
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x30]
	add	r4, sp, #0xc
	str	r4, [sp]
	mov	r6, sl
	str	r6, [sp, #4]
	str	r1, [sp, #8]
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
.L080B0212:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r0, [pc, #0x44]
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r5, r4, #0
	lsls	r2, r2, #5
	ldr	r7, [pc, #0x34]
	adds	r2, r2, r7
	add	r0, sp, #0x18
	mov	r1, r8
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	r8, r0
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080B0268
	cmp	r1, #0
	beq	.L080B0256
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B0256:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080B032E
	.word	0x08880000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080B0268:
	str	r1, [sp, #0x3c]
	movs	r0, #1
	str	r0, [sp, #0x38]
	ldr	r0, [r5]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x34]
	add	r1, sp, #0x38
	add	r0, sp, #0x34
	cmp	r4, #1
	bhs	.L080B0282
	adds	r0, r1, #0
.L080B0282:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B02A0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080B02A4
	mov	r0, sl
	bl	func_080D3378
	b	.L080B02A4
.L080B02A0:
	movs	r0, #0
	mov	sl, r0
.L080B02A4:
	adds	r4, r0, #0
	str	r4, [sp, #0x40]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r7, [sp, #0x3c]
	cmp	r2, r7
	beq	.L080B02CC
.L080B02B2:
	cmp	r3, #0
	beq	.L080B02C2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B02C2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x3c]
	cmp	r2, r0
	bne	.L080B02B2
.L080B02CC:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x38]
	cmp	r0, #1
	bne	.L080B02E8
	cmp	r4, #0
	beq	.L080B02E4
	adds	r0, r4, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B02E4:
	adds	r4, #0x10
	b	.L080B030A
.L080B02E8:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080B0308
.L080B02F0:
	cmp	r2, #0
	beq	.L080B0300
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B0300:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B02F0
.L080B0308:
	adds	r4, r2, #0
.L080B030A:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B031A
.L080B0314:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B0314
.L080B031A:
	cmp	r0, #0
	beq	.L080B0322
	bl	func_080CFAE4
.L080B0322:
	ldr	r0, [sp, #0x40]
	add	r0, sl
	ldr	r7, [sp, #0x40]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080B032E:
	ldr	r0, [pc, #0x38]
	add	r0, sb
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080B0356
	ldr	r1, [pc, #0x30]
	add	r1, sb
	movs	r0, #4
	str	r0, [r1]
	ldr	r0, [pc, #0x2c]
	add	r0, sb
	movs	r1, #0x80
	lsls	r1, r1, #1
	bl	func_08008C30
	ldr	r0, [pc, #0x24]
	add	r0, sb
	movs	r1, #0xbb
	bl	func_08008B74
.L080B0356:
	add	sp, #0x44
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000090B
	.word	0x00000838
	.word	0x0000080C
	.word	0x00000814
	.size func_080B0140, .-func_080B0140

@ ------------------------------------------------------------
@ func_080B0378  @ ROM 0x0B0378  (56 bytes, 28 ins)  [Stan: func_080B0934 @ 080B0934]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B0378
	.type func_080B0378, %function
func_080B0378:
	push	{r4, r5, r6, lr}
	adds	r3, r0, #0
	movs	r1, #0xa0
	lsls	r1, r1, #3
	adds	r0, r3, r1
	ldr	r1, [r0]
	movs	r0, #0
	strh	r0, [r1, #0x10]
	movs	r2, #0
	movs	r6, #0xc3
	lsls	r6, r6, #3
	movs	r4, #0
	ldr	r5, [pc, #0x1c]
.L080B0392:
	lsls	r1, r2, #2
	adds	r0, r1, r3
	adds	r0, r0, r6
	ldr	r0, [r0]
	strh	r4, [r0, #0x10]
	adds	r1, r1, r3
	adds	r1, r1, r5
	ldr	r0, [r1]
	strh	r4, [r0, #0x10]
	adds	r2, #1
	cmp	r2, #4
	ble	.L080B0392
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000006F4
	.size func_080B0378, .-func_080B0378

@ ------------------------------------------------------------
@ func_080B03B4  @ ROM 0x0B03B4  (58 bytes, 29 ins)  [Stan: func_080B0970 @ 080B0970]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B03B4
	.type func_080B03B4, %function
func_080B03B4:
	push	{r4, r5, r6, lr}
	adds	r3, r0, #0
	movs	r1, #0xa0
	lsls	r1, r1, #3
	adds	r0, r3, r1
	ldr	r0, [r0]
	movs	r1, #0x80
	lsls	r1, r1, #1
	strh	r1, [r0, #0x10]
	movs	r2, #0
	movs	r6, #0xc3
	lsls	r6, r6, #3
	adds	r4, r1, #0
	ldr	r5, [pc, #0x20]
.L080B03D0:
	lsls	r1, r2, #2
	adds	r0, r1, r3
	adds	r0, r0, r6
	ldr	r0, [r0]
	strh	r4, [r0, #0x10]
	adds	r1, r1, r3
	adds	r1, r1, r5
	ldr	r0, [r1]
	strh	r4, [r0, #0x10]
	adds	r2, #1
	cmp	r2, #4
	ble	.L080B03D0
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000006F4
	.size func_080B03B4, .-func_080B03B4

@ ------------------------------------------------------------
@ func_080B03F4  @ ROM 0x0B03F4  (236 bytes, 96 ins)  [Stan: func_080B09B0 @ 080B09B0]
@   refs: 0x081070B0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B03F4
	.type func_080B03F4, %function
func_080B03F4:
	push	{r4, r5, lr}
	sub	sp, #0x1c
	adds	r2, r0, #0
	mov	r1, sp
	ldr	r0, [pc, #0x30]
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0x28]
	adds	r1, r2, r0
	movs	r3, #0x93
	lsls	r3, r3, #4
	adds	r0, r2, r3
	ldr	r0, [r0]
	lsls	r0, r0, #2
	add	r0, sp, r0
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r4, [pc, #0x18]
	adds	r0, r2, r4
	ldrb	r1, [r0]
	cmp	r1, #2
	bhi	.L080B0440
	ldr	r5, [pc, #0x10]
	adds	r1, r2, r5
	movs	r0, #0xa
	b	.L080B04D6
	.word	0x081070B0
	.word	0x00000934
	.word	0x00000938
	.word	0x0000090E
.L080B0440:
	subs	r0, r1, #3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080B0458
	ldr	r0, [pc, #8]
	adds	r1, r2, r0
	movs	r0, #0xf
	b	.L080B04D6
	.word	0x090E0000
	.byte	0x00
	.byte	0x00
.L080B0458:
	subs	r0, r1, #6
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080B0470
	ldr	r3, [pc, #8]
	adds	r1, r2, r3
	movs	r0, #0x14
	b	.L080B04D6
	.word	0x090E0000
	.byte	0x00
	.byte	0x00
.L080B0470:
	adds	r0, r1, #0
	subs	r0, #9
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #1
	bhi	.L080B0488
	ldr	r4, [pc, #4]
	adds	r1, r2, r4
	movs	r0, #0x1e
	b	.L080B04D6
	.word	0x0000090E
.L080B0488:
	adds	r0, r1, #0
	subs	r0, #0xb
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080B04A0
	ldr	r5, [pc, #4]
	adds	r1, r2, r5
	movs	r0, #0x23
	b	.L080B04D6
	.word	0x0000090E
.L080B04A0:
	adds	r0, r1, #0
	subs	r0, #0xe
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080B04B8
	ldr	r0, [pc, #4]
	adds	r1, r2, r0
	movs	r0, #0x2d
	b	.L080B04D6
	.word	0x0000090E
.L080B04B8:
	adds	r0, r1, #0
	subs	r0, #0x11
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080B04D0
	ldr	r3, [pc, #4]
	adds	r1, r2, r3
	movs	r0, #0x37
	b	.L080B04D6
	.word	0x0000090E
.L080B04D0:
	ldr	r4, [pc, #0xc]
	adds	r1, r2, r4
	movs	r0, #0x3c
.L080B04D6:
	strb	r0, [r1]
	add	sp, #0x1c
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000090E
	.size func_080B03F4, .-func_080B03F4

@ ------------------------------------------------------------
@ func_080B04E4  @ ROM 0x0B04E4  (244 bytes, 122 ins)  [Stan: func_080B0AA0 @ 080B0AA0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B04E4
	.type func_080B04E4, %function
func_080B04E4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r3, r0, #0
	ldr	r0, [pc, #0xe8]
	adds	r1, r3, r0
	movs	r0, #0
	str	r0, [r1]
	movs	r2, #0
	movs	r5, #0
	movs	r7, #1
	ldr	r1, [pc, #0xdc]
	adds	r4, r3, r1
	ldr	r6, [pc, #0xdc]
	adds	r6, r6, r3
	mov	r8, r6
	movs	r0, #0x8f
	lsls	r0, r0, #4
	adds	r0, r0, r3
	mov	sb, r0
	adds	r1, #0x14
	adds	r1, r1, r3
	mov	ip, r1
.L080B0514:
	str	r5, [r4]
	str	r5, [r4, #0x28]
	mov	r6, ip
	adds	r6, #4
	mov	ip, r6
	subs	r6, #4
	stm	r6!, {r5}
	mov	r0, r8
	adds	r1, r0, r2
	movs	r0, #0x70
	strb	r0, [r1]
	lsls	r1, r2, #1
	mov	r6, sb
	strh	r5, [r6]
	ldr	r6, [pc, #0xb0]
	adds	r0, r3, r6
	adds	r0, r0, r2
	strb	r7, [r0]
	subs	r6, #0x19
	adds	r0, r3, r6
	adds	r0, r0, r1
	strh	r5, [r0]
	ldr	r1, [pc, #0xa4]
	adds	r0, r3, r1
	adds	r0, r0, r2
	strb	r5, [r0]
	adds	r6, #0x1e
	adds	r0, r3, r6
	adds	r0, r0, r2
	strb	r7, [r0]
	adds	r1, #0x19
	adds	r0, r3, r1
	adds	r0, r0, r2
	strb	r7, [r0]
	adds	r6, #0xa
	adds	r0, r3, r6
	adds	r0, r0, r2
	strb	r7, [r0]
	adds	r4, #4
	movs	r0, #2
	add	sb, r0
	adds	r2, #1
	cmp	r2, #4
	ble	.L080B0514
	movs	r4, #0x8e
	lsls	r4, r4, #4
	adds	r1, r3, r4
	movs	r2, #0
	movs	r0, #0x78
	strb	r0, [r1]
	subs	r6, #0x19
	adds	r1, r3, r6
	movs	r0, #0x3c
	strb	r0, [r1]
	ldr	r1, [pc, #0x68]
	adds	r0, r3, r1
	strb	r2, [r0]
	adds	r4, #0x2c
	adds	r0, r3, r4
	strb	r2, [r0]
	adds	r6, #2
	adds	r0, r3, r6
	strb	r2, [r0]
	ldr	r0, [pc, #0x5c]
	adds	r1, r3, r0
	movs	r0, #2
	str	r0, [r1]
	ldr	r1, [pc, #0x58]
	adds	r0, r3, r1
	str	r2, [r0]
	subs	r4, #0xd0
	adds	r0, r3, r4
	str	r2, [r0]
	subs	r6, #0xcd
	adds	r0, r3, r6
	str	r2, [r0]
	adds	r1, #0xdc
	adds	r0, r3, r1
	movs	r1, #1
	strb	r1, [r0]
	adds	r4, #0xed
	adds	r0, r3, r4
	strb	r1, [r0]
	adds	r6, #0xea
	adds	r0, r3, r6
	strb	r2, [r0]
	ldr	r1, [pc, #0x34]
	adds	r0, r3, r1
	strb	r2, [r0]
	adds	r4, #3
	adds	r0, r3, r4
	strb	r2, [r0]
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000844
	.word	0x00000848
	.word	0x000008E1
	.word	0x00000915
	.word	0x00000906
	.word	0x000008FA
	.word	0x00000884
	.word	0x00000838
	.word	0x0000092B
	.size func_080B04E4, .-func_080B04E4

@ ------------------------------------------------------------
@ func_080B05FC  @ ROM 0x0B05FC  (252 bytes, 116 ins)  [Stan: func_080B0BB8 @ 080B0BB8]
@   refs: 0x081070CC, 0x081070E0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B05FC
	.type func_080B05FC, %function
func_080B05FC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xb8
	adds	r7, r0, #0
	movs	r0, #0
	str	r0, [sp, #0x68]
	movs	r1, #0
	str	r1, [sp, #0x6c]
	movs	r2, #0
	str	r2, [sp, #0x70]
	mov	sl, r2
	mov	r3, sp
	adds	r3, #0x20
	str	r3, [sp, #0xa8]
	mov	r4, sp
	adds	r4, #0x34
	str	r4, [sp, #0xac]
	mov	r5, sp
	adds	r5, #0x3c
	str	r5, [sp, #0xb0]
	ldr	r5, [pc, #0xcc]
	mov	r6, sp
	adds	r6, #0x50
	str	r6, [sp, #0xb4]
	ldr	r0, [pc, #0xc8]
	mov	r8, r0
	add	r4, sp, #0x64
	ldr	r2, [sp, #0xac]
.L080B063A:
	stm	r3!, {r1}
	mov	r6, sl
	adds	r0, r2, r6
	strb	r1, [r0]
	movs	r0, #1
	add	sl, r0
	mov	r6, sl
	cmp	r6, #4
	ble	.L080B063A
	movs	r0, #0
	str	r0, [sp, #0x74]
	movs	r1, #0
	str	r1, [sp, #0x78]
	ldr	r1, [sp, #0xb0]
	adds	r0, r5, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	ldr	r1, [sp, #0xb4]
	mov	r0, r8
	ldm	r0!, {r3, r5, r6}
	stm	r1!, {r3, r5, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r5, #0
	str	r5, [sp, #0x7c]
	movs	r6, #0
	str	r6, [sp, #0x80]
	movs	r0, #0
	str	r0, [sp, #0x84]
	movs	r1, #0
	str	r1, [sp, #0x88]
	movs	r2, #0
	str	r2, [sp, #0x8c]
	movs	r3, #0
	str	r3, [sp, #0x90]
	adds	r0, r7, #0
	bl	func_08008920
	movs	r5, #0xba
	lsls	r5, r5, #5
	adds	r1, r5, #0
	strh	r1, [r4]
	strh	r1, [r0]
	movs	r6, #0x83
	lsls	r6, r6, #3
	adds	r6, r7, r6
	ldr	r0, [r6]
	str	r0, [sp, #0x98]
	adds	r0, r7, #0
	bl	func_080088E4
	str	r0, [sp, #0x9c]
	adds	r0, r7, #0
	bl	func_08008928
	str	r0, [sp, #0xa0]
	adds	r0, r7, #0
	bl	func_08008920
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	movs	r2, #0x81
	lsls	r2, r2, #4
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	ldr	r0, [sp, #0x98]
	ldr	r1, [sp, #0x9c]
	ldr	r2, [sp, #0xa0]
	adds	r3, r5, #0
	bl	func_08050AC8
	ldr	r4, [r6]
	adds	r0, r7, #0
	bl	func_080B3444
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_08050BDC
	ldr	r3, [pc, #0xc]
	adds	r0, r7, r3
	bl	func_080B1560
	.word	0x081070CC
	.word	0x081070E0
	.word	0x00000838
	.size func_080B05FC, .-func_080B05FC

@ ------------------------------------------------------------
@ func_080B0704  @ ROM 0x0B0704  (3702 bytes, 750 ins)  [Stan: sub_080B0CC0 @ 080B0CC0]
@   refs: 0x080B0774, 0x080B0E40, 0x080B120C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B0704
	.type func_080B0704, %function
func_080B0704:
.L080B0704:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	movs	r5, #0x83
	lsls	r5, r5, #3
	adds	r4, r7, r5
	ldr	r0, [r4]
	bl	func_08050AC0
	adds	r6, r0, #0
	ldr	r4, [r4]
	mov	r8, r4
	adds	r0, r7, #0
	bl	func_080088E4
	str	r0, [sp, #0xa4]
	adds	r0, r7, #0
	bl	func_08008928
	mov	sb, r0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	movs	r2, #0x81
	lsls	r2, r2, #4
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, r8
	ldr	r1, [sp, #0xa4]
	mov	r2, sb
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bls	.L080B0766
	b	.L080B0B2C
.L080B0766:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080B0774
	.word	0x080B0790
	.word	0x080B0B2C
	.word	0x080B0B2C
	.word	0x080B0978
	.word	0x080B0B06
	.word	0x080B0B2C
	.word	0x080B0B2C
	.word	0x2B089B1A
	.word	0x4C02D106
	.word	0x20011939
	.word	0xE1C56008
	.word	0x00000838
	.word	0x2D049D1A
	.word	0x2601D124
	.word	0x98239621
	.word	0xD1002800
	.word	0x2183E1BA
	.word	0x187800C9
	.word	0xF7A06800
	.word	0x2205F993
	.word	0x2300921A
	.word	0x469A931C
	.word	0x4C072201
	.word	0x4D07193B
	.word	0xC1041979
	.word	0x19984656
	.word	0x20017002
	.word	0x46544482
	.word	0xDDF62C04
	.word	0x0000E1A0
	.word	0x0000091A
	.word	0x00000848
	.word	0x2D059D1A
	.word	0x2601D154
	.word	0x98249622
	.word	0xD1002800
	.word	0x1C38E192
	.word	0xFE6CF7FF
	.word	0x00C92183
	.word	0x68001878
	.word	0xF968F7A0
	.word	0x921A2206
	.word	0x931C2300
	.word	0x197C4D0C
	.word	0x68116822
	.word	0x43084248
	.word	0xDB0E2800
	.word	0x1C104909
	.word	0x2201300C
	.word	0xF7582301
	.word	0x1C38FDA1
	.word	0xF882F758
	.word	0x68216882
	.word	0xF0226912
	.word	0x6820FC3F
	.word	0x0000E00D
	.word	0x0000043C
	.word	0x00000889
	.word	0xF7571C38
	.word	0x1C38FFB7
	.word	0xFCF2F7FE
	.word	0x19B84E0C
	.word	0x68006800
	.word	0x43024242
	.word	0xDBF12A00
	.word	0x183C4808
	.word	0x49086820
	.word	0x2201300C
	.word	0xF7582301
	.word	0x1C38FD65
	.word	0xF85CF758
	.word	0x68216882
	.word	0xF0226912
	.word	0xE147FC19
	.word	0x0000043C
	.word	0x00000889
	.word	0x00C92183
	.word	0x68001878
	.word	0xF91CF7A0
	.word	0x2A009A1A
	.word	0x2A06D018
	.word	0x3201D016
	.word	0x2300921A
	.word	0x2A02931C
	.word	0x2A08D010
	.word	0x469AD00E
	.word	0x4C232201
	.word	0x4D23193B
	.word	0xC1041979
	.word	0x19984656
	.word	0x20017002
	.word	0x46544482
	.word	0xDDF62C04
	.word	0x2D049D1A
	.word	0xE11DD000
	.word	0xAC03253C
	.word	0x46B22604
	.word	0xF850F020
	.word	0x0C000400
	.word	0x0C004368
	.word	0xC4013078
	.word	0x42402001
	.word	0x46514482
	.word	0xDAF12900
	.word	0x22042100
	.word	0x23884692
	.word	0x18F8011B
	.word	0x38046001
	.word	0x42642401
	.word	0x465544A2
	.word	0xDAF72D00
	.word	0x46B22605
	.word	0x1878490B
	.word	0x60022200
	.word	0x18F94B0A
	.word	0x70082001
	.word	0x19394C09
	.word	0x70082070
	.word	0x19784D08
	.word	0x4E086002
	.word	0x600219B8
	.word	0x0000E0E8
	.word	0x0000091A
	.word	0x00000848
	.word	0x00000844
	.word	0x00000929
	.word	0x000008E3
	.word	0x00000864
	.word	0x00000878
	.word	0xDC052E05
	.word	0xDB002E04
	.word	0x2E01E0D4
	.word	0xE002D00A
	.word	0xD1002E06
	.word	0x2183E078
	.word	0x187800C9
	.word	0xF7A06800
	.word	0xE0C7F8B3
	.word	0x2A089A1A
	.word	0xE0C3D900
	.word	0x49020090
	.word	0x68001840
	.word	0x00004687
	.word	0x080B09B4
	.word	0x080B09D8
	.word	0x080B0B2C
	.word	0x080B09F4
	.word	0x080B0A08
	.word	0x080B0A1C
	.word	0x080B0A30
	.word	0x080B0A44
	.word	0x080B0B2C
	.word	0x080B0A6C
	.word	0x00DB2383
	.word	0x680018F8
	.word	0x4A024901
	.word	0xE0344B02
	.word	0x081070F4
	.word	0x08107108
	.word	0x08107110
	.word	0x00E42483
	.word	0x68001938
	.word	0xF7A04901
	.word	0xE093F88B
	.word	0x08107118
	.word	0x00ED2583
	.word	0x68001978
	.word	0xF7A04901
	.word	0xE089F881
	.word	0x08107148
	.word	0x00F62683
	.word	0x680019B8
	.word	0xF7A04901
	.word	0xE07FF877
	.word	0x08107200
	.word	0x00C92183
	.word	0x68001878
	.word	0xF7A04901
	.word	0xE075F86D
	.word	0x081072B4
	.word	0x00D22283
	.word	0x680018B8
	.word	0x4A054904
	.word	0x24004B05
	.word	0x94019400
	.word	0xF7A09402
	.word	0xE065F8AF
	.word	0x081072E8
	.word	0x081072F8
	.word	0x08107304
	.word	0x00DB2383
	.word	0x680018F8
	.word	0xF7A04901
	.word	0xE057F84F
	.word	0x08107310
	.word	0x00E42483
	.word	0x68001938
	.word	0xF878F7A0
	.word	0xD0022801
	.word	0xD00C2802
	.word	0x9D1AE04A
	.word	0xD1022D00
	.word	0x961A2601
	.word	0x981AE044
	.word	0xD1412806
	.word	0x911A2107
	.word	0x9A1AE03E
	.word	0xD1022A00
	.word	0x931A2307
	.word	0x9C1AE038
	.word	0xD1352C06
	.word	0x951A2501
	.word	0x961B2600
	.word	0x901C2000
	.word	0x21004682
	.word	0x9B2A9A2B
	.word	0x4654C302
	.word	0x70011910
	.word	0x44AA2501
	.word	0x2E044656
	.word	0x2000DDF6
	.word	0x2100901D
	.word	0x2200911E
	.word	0x2300921F
	.word	0x24009321
	.word	0x25009422
	.word	0x26009523
	.word	0x90209624
	.word	0x991AE012
	.word	0xD1122903
	.word	0xD10D2E05
	.word	0x32019A1B
	.word	0x9B20921B
	.word	0xD1072B00
	.word	0xD1052A02
	.word	0x00E42483
	.word	0x68001938
	.word	0xF81CF7A0
.L080B0B2C:
	ldr	r5, [sp, #0x68]
	cmp	r5, #3
	beq	.L080B0B4C
	ldr	r6, [sp, #0x68]
	cmp	r6, #3
	bgt	.L080B0B3C
	bl	.L080B1550
.L080B0B3C:
	cmp	r6, #4
	bne	.L080B0B42
	b	.L080B0E04
.L080B0B42:
	cmp	r6, #5
	bne	.L080B0B48
	b	.L080B1178
.L080B0B48:
	bl	.L080B1550
.L080B0B4C:
	ldr	r0, [sp, #0x70]
	cmp	r0, #0
	bne	.L080B0B80
	ldr	r1, [pc, #0x20]
	adds	r0, r7, r1
	ldr	r2, [sp, #0x68]
	str	r2, [r0]
	ldr	r3, [pc, #0x1c]
	adds	r0, r7, r3
	movs	r1, #1
	strb	r1, [r0]
	movs	r4, #0x85
	lsls	r4, r4, #4
	adds	r0, r7, r4
	str	r1, [r0]
	ldr	r5, [pc, #0x10]
	adds	r0, r7, r5
	strb	r1, [r0]
	b	.L080B0D28
	.word	0x08440000
	.word	0x09290000
	.word	0x091C0000
	.byte	0x00
	.byte	0x00
.L080B0B80:
	ldr	r0, [sp, #0x70]
	cmp	r0, #0x1e
	bne	.L080B0BAC
	ldr	r1, [pc, #0x18]
	adds	r0, r7, r1
	movs	r1, #1
	str	r1, [r0]
	ldr	r2, [pc, #0x14]
	adds	r0, r7, r2
	strb	r1, [r0]
	ldr	r3, [pc, #0x10]
	adds	r0, r7, r3
	movs	r1, #0xc7
	bl	func_08008B74
	b	.L080B0DC8
	.word	0x00000864
	.word	0x00000921
	.word	0x00000814
.L080B0BAC:
	ldr	r4, [sp, #0x70]
	cmp	r4, #0x3c
	bne	.L080B0BEC
	ldr	r5, [pc, #0x28]
	adds	r0, r7, r5
	movs	r1, #0
	str	r1, [r0]
	ldr	r6, [pc, #0x24]
	adds	r0, r7, r6
	str	r1, [r0]
	ldr	r1, [pc, #0x20]
	adds	r0, r7, r1
	movs	r1, #1
	strb	r1, [r0]
	movs	r2, #0x85
	lsls	r2, r2, #4
	adds	r0, r7, r2
	str	r1, [r0]
	ldr	r3, [pc, #0x14]
	adds	r0, r7, r3
	add	r0, sl
	strb	r1, [r0]
	b	.L080B0DC8
	.word	0x08640000
	.word	0x08440000
	.word	0x09290000
	.word	0x091A0000
	.byte	0x00
	.byte	0x00
.L080B0BEC:
	ldr	r4, [sp, #0x70]
	cmp	r4, #0x5a
	bne	.L080B0C2C
	ldr	r5, [pc, #0x2c]
	adds	r0, r7, r5
	movs	r2, #1
	str	r2, [r0]
	ldr	r6, [pc, #0x28]
	adds	r0, r7, r6
	ldr	r1, [sp, #0x68]
	str	r1, [r0]
	ldr	r3, [pc, #0x24]
	adds	r0, r7, r3
	strb	r2, [r0]
	movs	r4, #0x85
	lsls	r4, r4, #4
	adds	r1, r7, r4
	movs	r0, #2
	str	r0, [r1]
	adds	r5, #0xa2
	adds	r0, r7, r5
	add	r0, sl
	strb	r2, [r0]
	subs	r6, #0x30
	b	.L080B0D2A
	.word	0x08780000
	.word	0x08440000
	.word	0x09290000
	.byte	0x00
	.byte	0x00
.L080B0C2C:
	ldr	r0, [sp, #0x70]
	cmp	r0, #0x78
	bne	.L080B0C84
	ldr	r1, [pc, #0x38]
	adds	r0, r7, r1
	movs	r2, #0
	str	r2, [r0]
	ldr	r3, [pc, #0x34]
	adds	r1, r7, r3
	movs	r0, #2
	str	r0, [r1]
	ldr	r4, [pc, #0x30]
	adds	r0, r7, r4
	movs	r1, #1
	strb	r1, [r0]
	ldr	r5, [pc, #0x2c]
	adds	r0, r7, r5
	str	r2, [r0]
	ldr	r6, [pc, #0x28]
	adds	r0, r7, r6
	strb	r1, [r0]
	movs	r2, #0x85
	lsls	r2, r2, #4
	adds	r0, r7, r2
	str	r1, [r0]
	adds	r3, #0xb6
	adds	r0, r7, r3
	add	r0, sl
	strb	r1, [r0]
	ldr	r4, [pc, #0x18]
	adds	r0, r7, r4
	b	.L080B0D7E
	.word	0x00000878
	.word	0x00000864
	.word	0x00000921
	.word	0x00000844
	.word	0x00000929
	.word	0x0000081C
.L080B0C84:
	ldr	r5, [sp, #0x70]
	cmp	r5, #0x96
	bne	.L080B0C98
	ldr	r6, [pc, #8]
	adds	r1, r7, r6
	movs	r0, #0
	str	r0, [r1]
	b	.L080B0DC8
	.word	0x00000864
.L080B0C98:
	ldr	r0, [sp, #0x70]
	cmp	r0, #0xb4
	bne	.L080B0CC4
	movs	r2, #0x85
	lsls	r2, r2, #4
	adds	r1, r7, r2
	movs	r0, #2
	str	r0, [r1]
	ldr	r3, [pc, #0x10]
	adds	r0, r7, r3
	add	r0, sl
	movs	r1, #1
	strb	r1, [r0]
	ldr	r4, [pc, #0xc]
	adds	r0, r7, r4
	str	r1, [r0]
	b	.L080B0DC8
	.word	0x091A0000
	.word	0x08780000
	.byte	0x00
	.byte	0x00
.L080B0CC4:
	ldr	r5, [sp, #0x70]
	cmp	r5, #0xd2
	bne	.L080B0CFC
	ldr	r6, [pc, #0x24]
	adds	r1, r7, r6
	movs	r0, #2
	str	r0, [r1]
	movs	r0, #0x85
	lsls	r0, r0, #4
	adds	r1, r7, r0
	movs	r0, #4
	str	r0, [r1]
	ldr	r2, [pc, #0x14]
	adds	r1, r7, r2
	movs	r0, #1
	strb	r0, [r1]
	ldr	r3, [pc, #0x10]
	adds	r0, r7, r3
	movs	r1, #0xa6
	bl	func_08008B74
	b	.L080B0DC8
	.word	0x00000878
	.word	0x0000091C
	.word	0x00000814
.L080B0CFC:
	ldr	r4, [sp, #0x70]
	cmp	r4, #0xf0
	bne	.L080B0D44
	ldr	r5, [pc, #0x30]
	adds	r0, r7, r5
	ldr	r6, [sp, #0x68]
	str	r6, [r0]
	ldr	r1, [pc, #0x2c]
	adds	r0, r7, r1
	movs	r1, #0
	movs	r2, #1
	strb	r2, [r0]
	ldr	r3, [pc, #0x24]
	adds	r0, r7, r3
	str	r1, [r0]
	movs	r4, #0x85
	lsls	r4, r4, #4
	adds	r0, r7, r4
	str	r6, [r0]
	adds	r5, #0xd8
	adds	r0, r7, r5
	strb	r2, [r0]
.L080B0D28:
	ldr	r6, [pc, #0x14]
.L080B0D2A:
	adds	r0, r7, r6
	movs	r1, #0x6c
	bl	func_08008B74
	b	.L080B0DC8
	.word	0x00000844
	.word	0x00000929
	.word	0x00000878
	.word	0x00000814
.L080B0D44:
	movs	r0, #0x87
	lsls	r0, r0, #1
	ldr	r1, [sp, #0x70]
	cmp	r1, r0
	bne	.L080B0DA0
	ldr	r2, [pc, #0x38]
	adds	r1, r7, r2
	movs	r0, #0
	str	r0, [r1]
	ldr	r3, [pc, #0x34]
	adds	r0, r7, r3
	movs	r2, #1
	strb	r2, [r0]
	movs	r4, #0x85
	lsls	r4, r4, #4
	adds	r0, r7, r4
	str	r2, [r0]
	ldr	r5, [pc, #0x28]
	adds	r0, r7, r5
	strb	r2, [r0]
	ldr	r6, [pc, #0x24]
	adds	r1, r7, r6
	movs	r0, #2
	str	r0, [r1]
	ldr	r1, [pc, #0x20]
	adds	r0, r7, r1
	strb	r2, [r0]
	ldr	r2, [pc, #0x20]
	adds	r0, r7, r2
.L080B0D7E:
	movs	r1, #0xbc
	bl	func_08008B74
	b	.L080B0DC8
	.word	0x08440000
	.word	0x09290000
	.word	0x091C0000
	.word	0x08640000
	.word	0x09210000
	.word	0x081C0000
	.byte	0x00
	.byte	0x00
.L080B0DA0:
	movs	r0, #0x96
	lsls	r0, r0, #1
	ldr	r3, [sp, #0x70]
	cmp	r3, r0
	bne	.L080B0DC8
	ldr	r4, [pc, #0x34]
	adds	r1, r7, r4
	movs	r0, #0
	str	r0, [r1]
	movs	r5, #0x83
	lsls	r5, r5, #3
	adds	r0, r7, r5
	ldr	r0, [r0]
	bl	func_08050B70
	movs	r6, #1
	rsbs	r6, r6, #0
	str	r6, [sp, #0x70]
	movs	r0, #1
	str	r0, [sp, #0x80]
.L080B0DC8:
	movs	r1, #0x85
	lsls	r1, r1, #4
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #4
	bne	.L080B0DE8
	ldr	r2, [pc, #0xc]
	adds	r1, r7, r2
	ldrb	r0, [r1]
	adds	r0, #1
	b	.L080B0DF4
	.word	0x08640000
	.word	0x08E30000
	.byte	0x00
	.byte	0x00
.L080B0DE8:
	cmp	r0, #3
	bne	.L080B0DF6
	ldr	r3, [pc, #0x10]
	adds	r1, r7, r3
	ldrb	r0, [r1]
	subs	r0, #1
.L080B0DF4:
	strb	r0, [r1]
.L080B0DF6:
	ldr	r4, [sp, #0x70]
	adds	r4, #1
	str	r4, [sp, #0x70]
	b	.L080B1550
	.word	0x08E30000
	.byte	0x00
	.byte	0x00
.L080B0E04:
	ldr	r5, [sp, #0x84]
	cmp	r5, #0
	bne	.L080B0E0C
	b	.L080B1550
.L080B0E0C:
	movs	r6, #0
	mov	sl, r6
	ldr	r0, [pc, #0x24]
	adds	r0, r0, r7
	mov	r8, r0
.L080B0E16:
	mov	r1, sl
	lsls	r0, r1, #2
	ldr	r2, [pc, #0x1c]
	adds	r1, r7, r2
	adds	r1, r1, r0
	ldr	r1, [r1]
	subs	r1, #1
	adds	r4, r0, #0
	cmp	r1, #4
	bls	.L080B0E2C
	b	.L080B0FD2
.L080B0E2C:
	lsls	r0, r1, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00000848
	.word	0x080B0E40
	.word	0x080B0E54
	.word	0x080B0E9C
	.word	0x080B0F30
	.word	0x080B0F90
	.word	0x080B0EF4
	.word	0x192B9D2A
	.word	0x31016819
	.word	0x46686019
	.word	0x300C1900
	.word	0x10406800
	.word	0xD0004281
	.word	0x4E09E0B1
	.word	0x190019B8
	.word	0x60012102
	.word	0x18784907
	.word	0x22004450
	.word	0x70012101
	.word	0x2287601A
	.word	0x18B80112
	.word	0x60011900
	.word	0x0000E09F
	.word	0x00000848
	.word	0x0000091A
	.word	0x192B9D2A
	.word	0x31016819
	.word	0x46686019
	.word	0x300C1900
	.word	0x10406800
	.word	0xD0004281
	.word	0x4E0CE08D
	.word	0x190019B8
	.word	0x60012104
	.word	0x1839480A
	.word	0x22004451
	.word	0x70082001
	.word	0x2187601A
	.word	0x18780109
	.word	0x21021900
	.word	0x4A056001
	.word	0x21A618B8
	.word	0xFE48F757
	.word	0x0000E075
	.word	0x00000848
	.word	0x0000091A
	.word	0x00000814
	.word	0x4450982B
	.word	0x28007800
	.word	0x9B2AD069
	.word	0x68081919
	.word	0x60083001
	.word	0xD1622878
	.word	0x60082000
	.word	0x19784D05
	.word	0x21031900
	.word	0x4E046001
	.word	0x445019B8
	.word	0x70012101
	.word	0x0000E055
	.word	0x00000848
	.word	0x0000091A
	.word	0x18394811
	.word	0x78084451
	.word	0x22003801
	.word	0x06007008
	.word	0x28700E00
	.word	0x490DD145
	.word	0x19001878
	.word	0x4A0C6002
	.word	0x445018B8
	.word	0x70022201
	.word	0x18F84B0A
	.word	0x21021900
	.word	0x4C096001
	.word	0x44501938
	.word	0x4D087002
	.word	0x21BC1978
	.word	0xFE00F757
	.word	0x0000E02D
	.word	0x000008E1
	.word	0x00000848
	.word	0x0000091A
	.word	0x0000085C
	.word	0x0000091F
	.word	0x0000081C
	.word	0x19B94E23
	.word	0x78084451
	.word	0x70083001
	.word	0x0E000600
	.word	0xD11628A8
	.word	0x1878491F
	.word	0x21051900
	.word	0x4A1E6001
	.word	0x445018B8
	.word	0x70012101
	.word	0x18F84B1C
	.word	0x60011900
	.word	0x19384C1B
	.word	0x70014450
	.word	0x19784D1A
	.word	0xF75721C7
	.byte	0xD1
	.byte	0xFD
.L080B0FD2:
	movs	r6, #1
	add	sl, r6
	mov	r0, sl
	cmp	r0, #4
	bgt	.L080B0FDE
	b	.L080B0E16
.L080B0FDE:
	ldr	r1, [sp, #0x74]
	cmp	r1, #0
	bne	.L080B1040
	movs	r2, #0
	mov	sl, r2
	mov	r3, r8
	ldr	r0, [r3]
	cmp	r0, #5
	bne	.L080B1006
	ldr	r4, [pc, #0x30]
	adds	r1, r7, r4
.L080B0FF4:
	adds	r1, #4
	movs	r5, #1
	add	sl, r5
	mov	r6, sl
	cmp	r6, #4
	bgt	.L080B1006
	ldr	r0, [r1]
	cmp	r0, #5
	beq	.L080B0FF4
.L080B1006:
	mov	r0, sl
	cmp	r0, #5
	beq	.L080B100E
	b	.L080B1138
.L080B100E:
	movs	r1, #1
	str	r1, [sp, #0x74]
	ldr	r2, [pc, #0x24]
	adds	r0, r7, r2
	str	r1, [r0]
	ldr	r3, [pc, #0x20]
	adds	r0, r7, r3
	strb	r1, [r0]
	b	.L080B1138
	.word	0x000008E1
	.word	0x00000848
	.word	0x0000091A
	.word	0x0000085C
	.word	0x0000091F
	.word	0x00000814
	.word	0x00000844
	.word	0x00000929
.L080B1040:
	ldr	r6, [pc, #0x14]
	adds	r5, r7, r6
	ldr	r4, [r5]
	cmp	r4, #1
	beq	.L080B105C
	cmp	r4, #1
	ble	.L080B1138
	cmp	r4, #2
	beq	.L080B10B0
	cmp	r4, #3
	beq	.L080B110C
	b	.L080B1138
	.word	0x00000844
.L080B105C:
	movs	r1, #0x8e
	lsls	r1, r1, #4
	adds	r0, r7, r1
	ldrb	r1, [r0]
	subs	r1, #2
	movs	r6, #0
	strb	r1, [r0]
	adds	r0, r7, #0
	bl	func_080B2F10
	ldr	r2, [pc, #0x20]
	adds	r0, r7, r2
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080B109C
	movs	r0, #3
	str	r0, [r5]
	ldr	r3, [pc, #0x18]
	adds	r0, r7, r3
	strb	r4, [r0]
	movs	r5, #0x87
	lsls	r5, r5, #4
	adds	r0, r7, r5
	str	r6, [r0]
	ldr	r6, [sp, #0xac]
	strb	r4, [r6]
	b	.L080B10F2
	.word	0x08840000
	.word	0x09290000
	.byte	0x00
	.byte	0x00
.L080B109C:
	cmp	r0, #2
	bne	.L080B1138
	str	r6, [r5]
	ldr	r2, [pc, #8]
	adds	r0, r7, r2
	strb	r4, [r0]
	b	.L080B1138
	.word	0x09290000
	.byte	0x00
	.byte	0x00
.L080B10B0:
	movs	r3, #0x8e
	lsls	r3, r3, #4
	adds	r1, r7, r3
	ldrb	r0, [r1]
	adds	r0, #2
	movs	r4, #0
	strb	r0, [r1]
	adds	r0, r7, #0
	bl	func_080B2F10
	ldr	r6, [pc, #0x38]
	adds	r1, r7, r6
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L080B1138
	cmp	r0, #5
	beq	.L080B1138
	movs	r0, #3
	str	r0, [r5]
	ldr	r2, [pc, #0x2c]
	adds	r0, r7, r2
	movs	r3, #1
	strb	r3, [r0]
	ldr	r1, [r1]
	lsls	r2, r1, #2
	movs	r5, #0x87
	lsls	r5, r5, #4
	adds	r0, r7, r5
	adds	r0, r0, r2
	str	r4, [r0]
	ldr	r6, [sp, #0xac]
	adds	r1, r6, r1
	strb	r3, [r1]
.L080B10F2:
	ldr	r1, [pc, #0x14]
	adds	r0, r7, r1
	movs	r1, #0x6c
	bl	func_08008B74
	b	.L080B1138
	.word	0x08840000
	.word	0x09290000
	.word	0x08140000
	.byte	0x00
	.byte	0x00
.L080B110C:
	ldr	r2, [sp, #0x78]
	adds	r2, #1
	str	r2, [sp, #0x78]
	cmp	r2, #0x1e
	ble	.L080B1138
	ldr	r3, [pc, #0xc]
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.L080B1128
	movs	r0, #2
	b	.L080B112A
	.word	0x00000884
.L080B1128:
	movs	r0, #1
.L080B112A:
	str	r0, [r5]
	ldr	r4, [pc, #0x20]
	adds	r1, r7, r4
	movs	r0, #1
	strb	r0, [r1]
	movs	r5, #0
	str	r5, [sp, #0x78]
.L080B1138:
	movs	r6, #1
	str	r6, [sp, #0x8c]
	movs	r0, #0
	mov	sl, r0
	mov	r1, r8
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L080B1154
	movs	r2, #0
	str	r2, [sp, #0x8c]
	b	.L080B1550
	.word	0x09290000
	.byte	0x00
	.byte	0x00
.L080B1154:
	movs	r3, #1
	add	sl, r3
	mov	r4, sl
	cmp	r4, #4
	ble	.L080B1160
	b	.L080B1550
.L080B1160:
	lsls	r0, r4, #2
	ldr	r5, [pc, #0x10]
	adds	r1, r7, r5
	adds	r1, r1, r0
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L080B1154
	movs	r6, #0
	str	r6, [sp, #0x8c]
	b	.L080B1550
	.word	0x00000848
.L080B1178:
	ldr	r0, [sp, #0x88]
	cmp	r0, #0
	bne	.L080B1180
	b	.L080B1550
.L080B1180:
	ldr	r1, [pc, #0x74]
	adds	r1, r1, r7
	mov	r8, r1
	ldr	r2, [sp, #0x70]
	cmp	r2, #0
	bne	.L080B11D4
	movs	r3, #1
	str	r3, [sp, #0x70]
	movs	r0, #0x78
	str	r0, [sp, #0xc]
	movs	r1, #0xd2
	str	r1, [sp, #0x10]
	movs	r0, #0xb4
	str	r0, [sp, #0x14]
	str	r1, [sp, #0x18]
	movs	r0, #0x3c
	str	r0, [sp, #0x1c]
	ldr	r4, [pc, #0x58]
	adds	r1, r7, r4
	movs	r0, #4
	str	r0, [r1]
	movs	r5, #0x8e
	lsls	r5, r5, #4
	adds	r1, r7, r5
	movs	r2, #0
	movs	r0, #0xa8
	strb	r0, [r1]
	ldr	r6, [pc, #0x48]
	adds	r0, r7, r6
	str	r2, [r0]
	ldr	r1, [pc, #0x44]
	adds	r0, r7, r1
	strb	r3, [r0]
	movs	r3, #0
	str	r3, [sp, #0x78]
	ldr	r1, [sp, #0xac]
	adds	r0, r1, #0
	adds	r0, #4
.L080B11CC:
	strb	r2, [r0]
	subs	r0, #1
	cmp	r0, r1
	bge	.L080B11CC
.L080B11D4:
	movs	r4, #0
	mov	sl, r4
.L080B11D8:
	mov	r5, sl
	lsls	r0, r5, #2
	ldr	r6, [pc, #0x18]
	adds	r1, r7, r6
	adds	r1, r1, r0
	ldr	r1, [r1]
	subs	r1, #1
	adds	r4, r0, #0
	cmp	r1, #4
	bls	.L080B11EE
	b	.L080B13E2
.L080B11EE:
	lsls	r0, r1, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x00000848
	.word	0x00000884
	.word	0x00000844
	.word	0x00000929
	.word	0x080B120C
	.word	0x080B1220
	.word	0x080B1264
	.word	0x080B1368
	.word	0x080B12F8
	.word	0x080B13C4
	.word	0x1902982A
	.word	0x30016810
	.word	0x46696010
	.word	0x310C1909
	.word	0x42886809
	.word	0xE0D4D000
	.word	0x60102000
	.word	0x18784907
	.word	0x21021900
	.word	0x4A066001
	.word	0x445018B8
	.word	0x70012101
	.word	0x011B2387
	.word	0x190018F8
	.word	0xE0C26001
	.word	0x00000848
	.word	0x0000091A
	.word	0x192A9D2A
	.word	0x30016810
	.word	0x9E2C6010
	.word	0x68091931
	.word	0xD1164288
	.word	0x60102000
	.word	0x18784918
	.word	0x21041900
	.word	0x4A176001
	.word	0x445018B8
	.word	0x70012101
	.word	0x011B2387
	.word	0x190018F8
	.word	0x60012102
	.word	0x19784D12
	.word	0xF75721A6
	.word	0x982BFC67
	.word	0x78004450
	.word	0xD1002800
	.word	0x4E0BE097
	.word	0x190019B8
	.word	0x60012100
	.word	0x18784909
	.word	0x22014450
	.word	0x4B097002
	.word	0x190018F8
	.word	0x60012102
	.word	0x19384C07
	.word	0x70024450
	.word	0x19784D06
	.word	0x0000E063
	.word	0x00000848
	.word	0x0000091A
	.word	0x00000814
	.word	0x0000085C
	.word	0x0000091F
	.word	0x0000081C
	.word	0x19B94E16
	.word	0x78084451
	.word	0x70083001
	.word	0x0E000600
	.word	0xD11628A8
	.word	0x18784912
	.word	0x21051900
	.word	0x4A116001
	.word	0x445018B8
	.word	0x70012101
	.word	0x18F84B0F
	.word	0x60011900
	.word	0x19784D0E
	.word	0x70014450
	.word	0x19B83ECD
	.word	0xF75721C7
	.word	0x982BFC1D
	.word	0x78004450
	.word	0xD04E2800
	.word	0x18784904
	.word	0x21031900
	.word	0x4A036001
	.word	0xE04318B8
	.word	0x000008E1
	.word	0x00000848
	.word	0x0000091A
	.word	0x0000085C
	.word	0x0000091F
	.word	0x18F94B11
	.word	0x78084451
	.word	0x22003801
	.word	0x06007008
	.word	0x28700E00
	.word	0x4D0DD131
	.word	0x19001978
	.word	0x4E0C6002
	.word	0x445019B8
	.word	0x70022201
	.word	0x1878490A
	.word	0x21021900
	.word	0x333E6001
	.word	0x445018F8
	.word	0x4C077002
	.word	0x21BC1938
	.word	0xFBE4F757
	.word	0x0000E019
	.word	0x000008E1
	.word	0x00000848
	.word	0x0000091A
	.word	0x0000085C
	.word	0x0000081C
	.word	0x4450982B
	.word	0x28007800
	.word	0x4D0DD009
	.word	0x19001978
	.word	0x60012103
	.word	0x19B84E0B
	.word	0x21014450
	.byte	0x01
	.byte	0x70
.L080B13E2:
	movs	r0, #1
	add	sl, r0
	mov	r1, sl
	cmp	r1, #4
	bgt	.L080B13EE
	b	.L080B11D8
.L080B13EE:
	ldr	r2, [pc, #0x1c]
	adds	r5, r7, r2
	ldr	r4, [r5]
	cmp	r4, #1
	beq	.L080B1468
	cmp	r4, #1
	bgt	.L080B1410
	cmp	r4, #0
	beq	.L080B141A
	b	.L080B1518
	.word	0x08480000
	.word	0x091A0000
	.word	0x08440000
	.byte	0x00
	.byte	0x00
.L080B1410:
	cmp	r4, #2
	beq	.L080B14A4
	cmp	r4, #3
	beq	.L080B14E0
	b	.L080B1518
.L080B141A:
	ldr	r3, [sp, #0x7c]
	lsls	r0, r3, #2
	ldr	r6, [sp, #0xb4]
	adds	r3, r6, r0
	ldr	r2, [r3]
	lsls	r1, r2, #2
	ldr	r6, [pc, #0x34]
	adds	r0, r7, r6
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #1
	ble	.L080B1518
	movs	r0, #3
	str	r0, [r5]
	ldr	r1, [pc, #0x28]
	adds	r0, r7, r1
	movs	r1, #1
	strb	r1, [r0]
	ldr	r5, [sp, #0xac]
	adds	r0, r5, r2
	strb	r1, [r0]
	ldr	r1, [r3]
	lsls	r1, r1, #2
	adds	r6, #0x28
	adds	r0, r7, r6
	adds	r0, r0, r1
	str	r4, [r0]
	ldr	r1, [pc, #0x10]
	adds	r0, r7, r1
	movs	r1, #0x6c
	bl	func_08008B74
	b	.L080B1518
	.word	0x00000848
	.word	0x00000929
	.word	0x00000814
.L080B1468:
	movs	r2, #0x8e
	lsls	r2, r2, #4
	adds	r1, r7, r2
	ldrb	r0, [r1]
	subs	r0, #2
	movs	r6, #0
	strb	r0, [r1]
	adds	r0, r7, #0
	bl	func_080B2F10
	ldr	r3, [pc, #0x1c]
	adds	r1, r7, r3
	ldr	r2, [sp, #0x7c]
	lsls	r0, r2, #2
	ldr	r3, [sp, #0xb4]
	adds	r0, r3, r0
	ldr	r1, [r1]
	ldr	r0, [r0]
	cmp	r1, r0
	bne	.L080B1518
	str	r6, [r5]
	ldr	r5, [pc, #0xc]
	adds	r0, r7, r5
	strb	r4, [r0]
	b	.L080B1518
	.word	0x08840000
	.word	0x09290000
	.byte	0x00
	.byte	0x00
.L080B14A4:
	movs	r6, #0x8e
	lsls	r6, r6, #4
	adds	r1, r7, r6
	ldrb	r0, [r1]
	adds	r0, #2
	movs	r4, #0
	strb	r0, [r1]
	adds	r0, r7, #0
	bl	func_080B2F10
	ldr	r0, [pc, #0x1c]
	adds	r1, r7, r0
	ldr	r2, [sp, #0x7c]
	lsls	r0, r2, #2
	ldr	r3, [sp, #0xb4]
	adds	r0, r3, r0
	ldr	r1, [r1]
	ldr	r0, [r0]
	cmp	r1, r0
	bne	.L080B1518
	str	r4, [r5]
	ldr	r4, [pc, #0xc]
	adds	r1, r7, r4
	movs	r0, #1
	strb	r0, [r1]
	b	.L080B1518
	.word	0x00000884
	.word	0x00000929
.L080B14E0:
	ldr	r6, [sp, #0x78]
	adds	r6, #1
	str	r6, [sp, #0x78]
	cmp	r6, #0x1e
	bne	.L080B1518
	movs	r0, #0
	str	r0, [sp, #0x78]
	ldr	r1, [sp, #0x7c]
	cmp	r1, #0
	beq	.L080B14F8
	cmp	r1, #2
	bne	.L080B14FC
.L080B14F8:
	movs	r0, #1
	b	.L080B1508
.L080B14FC:
	ldr	r2, [sp, #0x7c]
	cmp	r2, #1
	beq	.L080B1506
	cmp	r2, #3
	bne	.L080B150A
.L080B1506:
	movs	r0, #2
.L080B1508:
	str	r0, [r5]
.L080B150A:
	ldr	r3, [pc, #0x24]
	adds	r1, r7, r3
	movs	r0, #1
	strb	r0, [r1]
	ldr	r4, [sp, #0x7c]
	adds	r4, #1
	str	r4, [sp, #0x7c]
.L080B1518:
	movs	r5, #1
	str	r5, [sp, #0x90]
	movs	r6, #0
	mov	sl, r6
	mov	r1, r8
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L080B1534
	movs	r2, #0
	str	r2, [sp, #0x90]
	b	.L080B1550
	.word	0x09290000
	.byte	0x00
	.byte	0x00
.L080B1534:
	movs	r3, #1
	add	sl, r3
	mov	r4, sl
	cmp	r4, #4
	bgt	.L080B1550
	lsls	r0, r4, #2
	ldr	r5, [pc, #0x38]
	adds	r1, r7, r5
	adds	r1, r1, r0
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L080B1534
	movs	r6, #0
	str	r6, [sp, #0x90]
.L080B1550:
	adds	r0, r7, #0
	bl	func_080B337C
	adds	r0, r7, #0
	bl	func_080AF24C
	ldr	r1, [pc, #0x20]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080B156A
	bl	.L080B0704
.L080B156A:
	add	sp, #0xb8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000848
	.word	0x00000838
	.size func_080B0704, .-func_080B0704

@ ------------------------------------------------------------
@ func_080B1584  @ ROM 0x0B1584  (478 bytes, 147 ins)  [Stan: func_080B1B40 @ 080B1B40]
@   refs: 0x080B16C8, 0x0810732C, 0x08107338
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B1584
	.type func_080B1584, %function
func_080B1584:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x64
	adds	r7, r0, #0
	ldr	r1, [pc, #0xb8]
	adds	r0, r7, r1
	ldrb	r0, [r0]
	add	r1, sp, #0xc
	movs	r2, #0
	bl	func_0804E98C
	add	r0, sp, #0x14
	ldr	r4, [pc, #0xac]
	adds	r1, r4, #0
	movs	r2, #0xa
	bl	func_080D314C
	add	r0, sp, #0x20
	ldr	r6, [pc, #0xa4]
	adds	r1, r6, #0
	movs	r2, #0x12
	bl	func_080D314C
	add	r5, sp, #0x34
	adds	r1, r5, #0
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldrh	r0, [r0]
	strh	r0, [r1]
	adds	r0, r5, #0
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	ldrh	r1, [r4]
	strh	r1, [r0]
	adds	r0, r5, #0
	add	r1, sp, #0xc
	bl	func_080D3294
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080D3294
	movs	r3, #1
	str	r3, [sp, #0x5c]
	movs	r0, #0
	str	r0, [sp, #0x60]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0x58
	movs	r3, #0xba
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	movs	r0, #0x83
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r0, [r4]
	bl	func_08050BE8
	ldr	r4, [r4]
	mov	sl, r4
	adds	r0, r7, #0
	bl	func_080088E4
	mov	sb, r0
	adds	r0, r7, #0
	bl	func_08008928
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r6, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	movs	r2, #0x81
	lsls	r2, r2, #4
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sl
	mov	r1, sb
	mov	r2, r8
	adds	r3, r6, #0
	bl	func_08050AC8
	b	.L080B1740
	.word	0x090E0000
	.word	0x732C0000
	.word	0x73380810
	.byte	0x10
	.byte	0x08
.L080B1658:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	movs	r0, #0x83
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r0, [r4]
	bl	func_08050AC0
	mov	sl, r0
	ldr	r4, [r4]
	mov	sb, r4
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
	movs	r2, #0x81
	lsls	r2, r2, #4
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bhi	.L080B1740
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080B16C8
	.word	0x080B16E4
	.word	0x080B1724
	.word	0x080B1724
	.word	0x080B1706
	.word	0x080B1724
	.word	0x080B1724
	.word	0x080B1724
	.word	0x2B009B17
	.word	0x4802D106
	.word	0x20021839
	.word	0xE0256008
	.word	0x00000838
	.word	0x00C92183
	.word	0x68001878
	.word	0xF9F2F79F
	.word	0x4652E01C
	.word	0xD10B2A01
	.word	0x00DB2383
	.word	0x682018FC
	.word	0xF79FA90D
	.word	0x6820F9FF
	.word	0xFA22F79F
	.word	0x90172000
	.word	0x31019918
	.word	0x29789118
	.word	0x2283DD08
	.word	0x18BC00D2
	.word	0xF79F6820
	.word	0x6820FA1B
	.word	0xF9E0F79F
.L080B1740:
	adds	r0, r7, #0
	bl	func_080AF24C
	ldr	r3, [pc, #0x1c]
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080B1752
	b	.L080B1658
.L080B1752:
	add	sp, #0x64
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000838
	.size func_080B1584, .-func_080B1584

@ ------------------------------------------------------------
@ func_080B1768  @ ROM 0x0B1768  (88 bytes, 39 ins)  [Stan: func_080B1D34 @ 080B1D34]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B1768
	.type func_080B1768, %function
func_080B1768:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r4, r0, #0
	movs	r6, #0
	bl	func_08008920
	mov	r2, sp
	movs	r3, #0xb2
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	adds	r0, r4, #0
	bl	func_080AF24C
	ldr	r1, [pc, #0x38]
	adds	r0, r4, r1
	movs	r1, #0xbb
	bl	func_08008B74
	ldr	r3, [pc, #0x30]
	adds	r0, r4, r3
	ldr	r0, [r0]
	cmp	r0, #2
	bne	.L080B17B8
	adds	r5, r4, r3
	movs	r7, #3
.L080B179E:
	adds	r0, r4, #0
	bl	func_080087D0
	adds	r0, r4, #0
	bl	func_080AF24C
	adds	r6, #1
	cmp	r6, #0x78
	ble	.L080B17B2
	str	r7, [r5]
.L080B17B2:
	ldr	r0, [r5]
	cmp	r0, #2
	beq	.L080B179E
.L080B17B8:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000814
	.word	0x00000838
	.size func_080B1768, .-func_080B1768

@ ------------------------------------------------------------
@ func_080B17C8  @ ROM 0x0B17C8  (890 bytes, 406 ins)  [Stan: func_080B1D94 @ 080B1D94]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B17C8
	.type func_080B17C8, %function
func_080B17C8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	adds	r6, r0, #0
	movs	r0, #0
	str	r0, [sp, #0x30]
	movs	r1, #0
	movs	r2, #1
	ldr	r3, [pc, #0xd8]
	adds	r4, r6, r3
	ldr	r5, [pc, #0xd8]
	adds	r3, r6, r5
.L080B17E6:
	stm	r3!, {r2}
	adds	r0, r4, r1
	strb	r2, [r0]
	adds	r1, #1
	cmp	r1, #4
	ble	.L080B17E6
	movs	r0, #0x14
	bl	func_080005D4
	movs	r7, #0x84
	lsls	r7, r7, #3
	adds	r1, r6, r7
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r0, #0x96
	lsls	r0, r0, #3
	adds	r5, r6, r0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080B181C
	bl	func_08000608
.L080B181C:
	str	r4, [r5]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_0805E5A4
	movs	r1, #0x97
	lsls	r1, r1, #3
	adds	r4, r6, r1
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sp
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sp
	ldm	r0!, {r2, r3, r5}
	stm	r4!, {r2, r3, r5}
	ldm	r0!, {r1, r2, r7}
	stm	r4!, {r1, r2, r7}
	ldm	r0!, {r3, r5}
	stm	r4!, {r3, r5}
	adds	r0, r6, #0
	bl	func_08008918
	adds	r5, r0, #0
	movs	r7, #0x98
	lsls	r7, r7, #3
	adds	r4, r6, r7
	ldr	r7, [r4]
	movs	r1, #0x89
	lsls	r1, r1, #4
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B1884
	ldrh	r3, [r4, #4]
.L080B1884:
	str	r5, [sp, #0x34]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	mov	r0, sp
	adds	r1, r7, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080B18C4
	cmp	r1, #0
	beq	.L080B18AE
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B18AE:
	ldr	r3, [sp, #0x34]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L080B1994
	.word	0x0000091A
	.word	0x00000848
	.word	0x06010000
.L080B18C4:
	str	r1, [sp, #0x38]
	movs	r0, #1
	str	r0, [sp, #0x24]
	ldr	r4, [sp, #0x34]
	ldr	r0, [r4]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x20]
	add	r1, sp, #0x24
	add	r0, sp, #0x20
	cmp	r4, #1
	bhs	.L080B18E0
	adds	r0, r1, #0
.L080B18E0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B18FE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B1902
	mov	r0, sb
	bl	func_080D3378
	b	.L080B1902
.L080B18FE:
	movs	r0, #0
	mov	sb, r0
.L080B1902:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r7, [sp, #0x34]
	ldr	r2, [r7]
	mov	r3, r8
	b	.L080B1922
.L080B190E:
	cmp	r3, #0
	beq	.L080B191E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B191E:
	adds	r2, #0x10
	adds	r3, #0x10
.L080B1922:
	ldr	r0, [sp, #0x38]
	cmp	r2, r0
	bne	.L080B190E
	adds	r4, r3, #0
	ldr	r0, [sp, #0x24]
	cmp	r0, #1
	bne	.L080B1944
	cmp	r4, #0
	beq	.L080B1940
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B1940:
	adds	r4, #0x10
	b	.L080B196C
.L080B1944:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080B196A
.L080B194C:
	cmp	r2, #0
	beq	.L080B195C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B195C:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	ip, r5
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L080B194C
.L080B196A:
	adds	r4, r2, #0
.L080B196C:
	ldr	r0, [sp, #0x34]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B197E
.L080B1978:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B1978
.L080B197E:
	cmp	r0, #0
	beq	.L080B1986
	bl	func_080CFAE4
.L080B1986:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x34]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080B1994:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r4, r0, #0
	movs	r3, #0x99
	lsls	r3, r3, #3
	adds	r2, r6, r3
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B19AE
	ldrh	r3, [r2, #4]
.L080B19AE:
	str	r4, [sp, #0x34]
	mov	r0, sp
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L080B19E0
	cmp	r1, #0
	beq	.L080B19D2
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B19D2:
	ldr	r1, [sp, #0x34]
	ldr	r0, [r1, #4]
	adds	r0, #0x10
	str	r0, [r1, #4]
	b	.L080B1AB4
	.word	0x05000260
.L080B19E0:
	str	r1, [sp, #0x38]
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r2, [sp, #0x34]
	ldr	r0, [r2]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r1, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L080B19FC
	adds	r0, r1, #0
.L080B19FC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B1A1A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B1A1E
	mov	r0, sb
	bl	func_080D3378
	b	.L080B1A1E
.L080B1A1A:
	movs	r0, #0
	mov	sb, r0
.L080B1A1E:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r4, [sp, #0x34]
	ldr	r2, [r4]
	mov	r3, r8
	ldr	r5, [sp, #0x38]
	cmp	r2, r5
	beq	.L080B1A48
.L080B1A2E:
	cmp	r3, #0
	beq	.L080B1A3E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B1A3E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x38]
	cmp	r2, r7
	bne	.L080B1A2E
.L080B1A48:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L080B1A64
	cmp	r4, #0
	beq	.L080B1A60
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B1A60:
	adds	r4, #0x10
	b	.L080B1A8C
.L080B1A64:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080B1A8A
.L080B1A6C:
	cmp	r2, #0
	beq	.L080B1A7C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B1A7C:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	ip, r5
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L080B1A6C
.L080B1A8A:
	adds	r4, r2, #0
.L080B1A8C:
	ldr	r0, [sp, #0x34]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B1A9E
.L080B1A98:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B1A98
.L080B1A9E:
	cmp	r0, #0
	beq	.L080B1AA6
	bl	func_080CFAE4
.L080B1AA6:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x34]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080B1AB4:
	adds	r0, r6, #0
	bl	func_080AF24C
	ldr	r3, [pc, #4]
	adds	r0, r6, r3
	b	.L080B1B2C
	.word	0x00000838
.L080B1AC4:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	ldr	r4, [pc, #0xc]
	adds	r0, r6, r4
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080B1AE4
	cmp	r0, #1
	beq	.L080B1B0E
	b	.L080B1B22
	.word	0x0000083C
.L080B1AE4:
	adds	r0, r6, #0
	bl	func_080B2F4C
	adds	r0, r6, #0
	bl	func_080B30E8
	adds	r0, r6, #0
	bl	func_080B337C
	ldr	r5, [sp, #0x30]
	adds	r5, #1
	str	r5, [sp, #0x30]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080B0140
	cmp	r5, #0x3c
	bne	.L080B1B22
	movs	r7, #0
	str	r7, [sp, #0x30]
	b	.L080B1B22
.L080B1B0E:
	adds	r0, r6, #0
	bl	func_080088D4
	movs	r1, #8
	ands	r1, r0
	cmp	r1, #0
	beq	.L080B1B22
	adds	r0, r6, #0
	bl	func_080B35DC
.L080B1B22:
	adds	r0, r6, #0
	bl	func_080AF24C
	ldr	r1, [pc, #0x18]
	adds	r0, r6, r1
.L080B1B2C:
	ldr	r0, [r0]
	cmp	r0, #3
	beq	.L080B1AC4
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000838
	.size func_080B17C8, .-func_080B17C8

@ ------------------------------------------------------------
@ func_080B1B48  @ ROM 0x0B1B48  (5058 bytes, 2270 ins)  [Stan: func_080B2114 @ 080B2114]
@   refs: 0x080B29BC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B1B48
	.type func_080B1B48, %function
func_080B1B48:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x13c
	mov	sl, r0
	movs	r0, #0
	mov	sb, r0
	ldr	r0, [pc, #0x210]
	add	r0, sl
	mov	r1, sb
	str	r1, [r0]
	ldr	r1, [pc, #0x20c]
	add	r1, sl
	movs	r0, #1
	strb	r0, [r1]
	add	r2, sp, #0x1c
	mov	r8, r2
	mov	r3, sp
	adds	r3, #0x28
	str	r3, [sp, #0x110]
	add	r6, sp, #0x2c
	mov	r4, sp
	adds	r4, #0x64
	str	r4, [sp, #0x128]
	mov	r5, sp
	adds	r5, #0x34
	str	r5, [sp, #0x11c]
	mov	r7, sp
	adds	r7, #0x44
	str	r7, [sp, #0x124]
	mov	r0, sp
	adds	r0, #0x30
	str	r0, [sp, #0x118]
	movs	r3, #0
	ldr	r5, [pc, #0x1e0]
	add	r5, sl
	movs	r2, #1
	ldr	r1, [pc, #0x1e0]
	add	r1, sl
	ldr	r4, [pc, #0x1e0]
	add	r4, sl
.L080B1B9E:
	ldr	r0, [r1]
	cmp	r0, #5
	beq	.L080B1BAC
	str	r3, [r1]
	mov	r7, sb
	adds	r0, r5, r7
	strb	r2, [r0]
.L080B1BAC:
	str	r3, [r1, #0x14]
	mov	r7, sb
	adds	r0, r4, r7
	strb	r2, [r0]
	adds	r1, #4
	movs	r0, #1
	add	sb, r0
	mov	r7, sb
	cmp	r7, #4
	ble	.L080B1B9E
	ldr	r2, [pc, #0x1bc]
	add	r2, sl
	ldrb	r0, [r2]
	subs	r0, #5
	strb	r0, [r2]
	movs	r3, #0x91
	lsls	r3, r3, #4
	add	r3, sl
	ldrb	r0, [r2]
	ldr	r4, [pc, #0x1b0]
	add	r4, sl
	ldrb	r1, [r4]
	subs	r0, r0, r1
	str	r0, [r3]
	cmp	r0, #0
	bge	.L080B1BE4
	movs	r0, #0
	str	r0, [r3]
.L080B1BE4:
	ldrb	r0, [r2]
	cmp	r0, #0x63
	bls	.L080B1BEE
	movs	r0, #0x63
	strb	r0, [r2]
.L080B1BEE:
	ldrb	r0, [r4]
	cmp	r0, #0x63
	bls	.L080B1BF8
	movs	r0, #0x63
	strb	r0, [r4]
.L080B1BF8:
	ldr	r0, [r3]
	cmp	r0, #0x63
	ble	.L080B1C02
	movs	r0, #0x63
	str	r0, [r3]
.L080B1C02:
	ldrb	r0, [r2]
	str	r0, [sp, #0x28]
	ldrb	r0, [r4]
	str	r0, [sp, #0x2c]
	ldr	r0, [r3]
	str	r0, [sp, #0x30]
	mov	r0, r8
	ldr	r1, [sp, #0x110]
	movs	r2, #0xc
	bl	func_080D314C
	add	r0, sp, #0x10
	mov	r1, r8
	movs	r2, #0xc
	bl	func_080D314C
	movs	r0, #0
	str	r0, [sp, #0xe0]
	mov	r0, sl
	bl	func_08008920
	movs	r2, #0xba
	lsls	r2, r2, #5
	adds	r1, r2, #0
	ldr	r3, [sp, #0x110]
	strh	r1, [r3]
	strh	r1, [r0]
	movs	r4, #0x83
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080B1C4E
	cmp	r0, #0
	beq	.L080B1C4E
	movs	r1, #3
	bl	func_08050A98
.L080B1C4E:
	movs	r0, #0
	str	r0, [r4]
	movs	r0, #4
	bl	func_080005D4
	adds	r4, r0, #0
	ldr	r0, [sp, #0x110]
	bl	func_08008364
	adds	r0, r6, #0
	bl	func_08007714
	movs	r0, #0
	str	r0, [sp]
	ldr	r5, [sp, #0x110]
	str	r5, [sp, #4]
	str	r6, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0x18
	movs	r3, #0
	bl	func_08050A4C
	movs	r5, #0x83
	lsls	r5, r5, #3
	add	r5, sl
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080B1C94
	cmp	r0, #0
	beq	.L080B1C94
	movs	r1, #3
	bl	func_08050A98
.L080B1C94:
	str	r4, [r5]
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_0800771C
	ldr	r0, [sp, #0x110]
	movs	r1, #2
	bl	func_0800836C
	movs	r0, #0x83
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r0, [r0]
	mov	sb, r0
	mov	r0, sl
	bl	func_080088E4
	mov	r8, r0
	mov	r0, sl
	bl	func_08008928
	adds	r6, r0, #0
	mov	r0, sl
	bl	func_08008920
	adds	r5, r0, #0
	mov	r0, sl
	bl	func_08008948
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_08008954
	movs	r1, #0x81
	lsls	r1, r1, #4
	add	r1, sl
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	movs	r0, #0
	ldr	r1, [sp, #0x110]
	movs	r2, #0
	bl	func_0804E98C
	movs	r6, #0
	mov	sb, r6
	ldr	r7, [sp, #0x110]
	str	r7, [sp, #0xe4]
	movs	r0, #0x8d
	lsls	r0, r0, #4
	add	r0, sl
	str	r0, [sp, #0xe8]
.L080B1D08:
	mov	r1, sb
	lsls	r4, r1, #6
	adds	r0, r4, r1
	lsls	r5, r0, #2
	mov	r2, sl
	adds	r1, r5, r2
	add	r0, sp, #0x64
	movs	r3, #4
	strh	r3, [r0]
	movs	r7, #2
	ldr	r6, [sp, #0x128]
	strh	r7, [r6, #2]
	ldr	r0, [sp, #0x64]
	movs	r2, #0x88
	lsls	r2, r2, #1
	adds	r1, r1, r2
	movs	r2, #0
	bl	func_0804E5C8
	mov	r3, sb
	cmp	r3, #1
	beq	.L080B1D88
	ldr	r0, [sp, #0xe4]
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	mov	r6, sl
	adds	r1, r5, r6
	movs	r3, #5
	add	r0, sp, #0x68
	movs	r7, #4
	strh	r7, [r0]
	movs	r5, #2
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x68]
	movs	r6, #0x88
	lsls	r6, r6, #1
	adds	r1, r1, r6
	ldr	r7, [sp, #0xe4]
	str	r7, [sp]
	movs	r5, #0
	str	r5, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	b	.L080B1DB8
	.word	0x08440000
	.word	0x09290000
	.word	0x091A0000
	.word	0x08480000
	.word	0x091F0000
	.word	0x090C0000
	.word	0x090D0000
	.byte	0x00
	.byte	0x00
.L080B1D88:
	ldr	r0, [sp, #0xe4]
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	movs	r1, #7
	add	r0, sp, #0x6c
	movs	r6, #4
	strh	r6, [r0]
	movs	r7, #2
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x6c]
	ldr	r3, [sp, #0xe4]
	str	r3, [sp]
	movs	r5, #0
	str	r5, [sp, #4]
	str	r1, [sp, #8]
	movs	r1, #0x85
	lsls	r1, r1, #2
	add	r1, sl
	movs	r3, #0
	bl	func_0804E780
.L080B1DB8:
	mov	r0, sl
	bl	func_08008918
	adds	r6, r0, #0
	add	r4, sb
	lsls	r4, r4, #2
	add	r4, sl
	movs	r7, #0x88
	lsls	r7, r7, #1
	adds	r4, r4, r7
	ldr	r0, [sp, #0xe8]
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	mov	r1, sb
	lsls	r5, r1, #3
	adds	r2, r5, r2
	lsls	r2, r2, #5
	ldr	r3, [pc, #0x3c]
	adds	r2, r2, r3
	add	r0, sp, #0x34
	adds	r1, r4, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_08008F14
	ldr	r4, [sp, #0x11c]
	str	r4, [sp, #0xec]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	str	r5, [sp, #0x114]
	cmp	r1, r0
	beq	.L080B1E20
	cmp	r1, #0
	beq	.L080B1E0C
	adds	r0, r1, #0
	adds	r1, r4, #0
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B1E0C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r3, sb
	adds	r3, #1
	str	r3, [sp, #0x10c]
	b	.L080B1EEC
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080B1E20:
	str	r1, [sp, #0x130]
	movs	r0, #1
	str	r0, [sp, #0x74]
	ldr	r0, [r6]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x70]
	add	r1, sp, #0x74
	add	r0, sp, #0x70
	cmp	r4, #1
	bhs	.L080B1E3A
	adds	r0, r1, #0
.L080B1E3A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B1E58
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B1E5C
	mov	r0, r8
	bl	func_080D3378
	b	.L080B1E5C
.L080B1E58:
	movs	r0, #0
	mov	r8, r0
.L080B1E5C:
	adds	r4, r0, #0
	str	r4, [sp, #0x134]
	ldr	r2, [r6]
	adds	r3, r4, #0
	mov	r5, sb
	adds	r5, #1
	str	r5, [sp, #0x10c]
	ldr	r7, [sp, #0x130]
	cmp	r2, r7
	beq	.L080B1E8A
.L080B1E70:
	cmp	r3, #0
	beq	.L080B1E80
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B1E80:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x130]
	cmp	r2, r0
	bne	.L080B1E70
.L080B1E8A:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x74]
	cmp	r0, #1
	bne	.L080B1EA6
	cmp	r4, #0
	beq	.L080B1EA2
	adds	r0, r4, #0
	ldr	r1, [sp, #0xec]
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B1EA2:
	adds	r4, #0x10
	b	.L080B1EC8
.L080B1EA6:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080B1EC6
.L080B1EAE:
	cmp	r2, #0
	beq	.L080B1EBE
	adds	r0, r2, #0
	ldr	r1, [sp, #0xec]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B1EBE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B1EAE
.L080B1EC6:
	adds	r4, r2, #0
.L080B1EC8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B1ED8
.L080B1ED2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B1ED2
.L080B1ED8:
	cmp	r0, #0
	beq	.L080B1EE0
	bl	func_080CFAE4
.L080B1EE0:
	ldr	r0, [sp, #0x134]
	add	r0, r8
	ldr	r7, [sp, #0x134]
	str	r7, [r6]
	str	r4, [r6, #4]
	str	r0, [r6, #0xc]
.L080B1EEC:
	ldr	r0, [sp, #0x114]
	movs	r2, #0x89
	lsls	r2, r2, #3
	adds	r1, r0, r2
	add	r1, sl
	movs	r0, #0
	movs	r2, #8
	bl	func_08008EC0
	mov	r3, sb
	cmp	r3, #2
	beq	.L080B1F40
	ldr	r4, [sp, #0x114]
	add	r4, sl
	movs	r5, #0x89
	lsls	r5, r5, #3
	adds	r4, r4, r5
	ldr	r6, [sp, #0xe8]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	adds	r3, r0, #0
	ldr	r7, [sp, #0x114]
	adds	r3, r3, r7
	mov	r0, sb
	lsls	r2, r0, #4
	adds	r2, #0x6d
	movs	r1, #2
	str	r1, [sp]
	movs	r5, #0
	str	r5, [sp, #4]
	str	r1, [sp, #8]
	movs	r0, #1
	str	r0, [sp, #0xc]
	add	r0, sp, #0x78
	movs	r1, #0x78
	bl	func_0804E8BC
	ldr	r0, [sp, #0x78]
	ldr	r1, [sp, #0x7c]
	b	.L080B1F70
.L080B1F40:
	movs	r4, #0x8b
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r6, [sp, #0xe8]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	adds	r3, r0, #0
	adds	r3, #0x10
	mov	r7, sb
	str	r7, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	str	r7, [sp, #8]
	movs	r0, #1
	str	r0, [sp, #0xc]
	add	r0, sp, #0x80
	movs	r1, #0xb8
	movs	r2, #0x8d
	bl	func_0804E8BC
	ldr	r0, [sp, #0x80]
	ldr	r1, [sp, #0x84]
.L080B1F70:
	str	r0, [r4]
	str	r1, [r4, #4]
	ldr	r1, [sp, #0x10c]
	mov	sb, r1
	cmp	r1, #2
	bgt	.L080B1F7E
	b	.L080B1D08
.L080B1F7E:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x114]
	add	r1, sl
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0x8c
	lsls	r7, r7, #3
	add	r7, sl
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080B1FA6
	bl	func_08000608
.L080B1FA6:
	str	r4, [r7]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	ldr	r6, [pc, #0xd4]
	add	r6, sl
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080B1FD6
	bl	func_08000608
.L080B1FD6:
	str	r4, [r6]
	ldr	r0, [r7]
	movs	r1, #1
	bl	func_0805E5A4
	ldr	r1, [r6]
	movs	r0, #0x70
	strh	r0, [r1]
	ldr	r1, [r6]
	movs	r0, #0x75
	strh	r0, [r1, #2]
	ldr	r4, [r6]
	movs	r5, #0x8d
	lsls	r5, r5, #4
	add	r5, sl
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r0, #0x24
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #9
	strh	r0, [r1, #4]
	ldr	r0, [r6]
	movs	r2, #1
	mov	r8, r2
	mov	r3, r8
	strb	r3, [r0, #0x18]
	movs	r4, #0x8d
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x44
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x124]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x124]
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3, r6}
	stm	r4!, {r2, r3, r6}
	ldm	r0!, {r1, r7}
	stm	r4!, {r1, r7}
	mov	r0, sl
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0x8e
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r7, [r4]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B206A
	ldrh	r3, [r4, #4]
.L080B206A:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	add	r0, sp, #0x30
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r5, [sp, #0x118]
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B20A8
	cmp	r1, #0
	beq	.L080B2094
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2094:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B216E
	.word	0x0000042C
	.word	0x00000464
	.word	0x06010480
.L080B20A8:
	str	r1, [sp, #0x134]
	mov	r4, r8
	str	r4, [sp, #0x8c]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x88]
	add	r1, sp, #0x8c
	add	r0, sp, #0x88
	cmp	r4, #1
	bhs	.L080B20C2
	adds	r0, r1, #0
.L080B20C2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B20E0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B20E4
	mov	r0, r8
	bl	func_080D3378
	b	.L080B20E4
.L080B20E0:
	movs	r0, #0
	mov	r8, r0
.L080B20E4:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x134]
	cmp	r2, r7
	beq	.L080B210C
.L080B20F2:
	cmp	r3, #0
	beq	.L080B2102
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2102:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080B20F2
.L080B210C:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x8c]
	cmp	r0, #1
	bne	.L080B2128
	cmp	r5, #0
	beq	.L080B2124
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2124:
	adds	r5, #0x10
	b	.L080B214A
.L080B2128:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B2148
.L080B2130:
	cmp	r2, #0
	beq	.L080B2140
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2140:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B2130
.L080B2148:
	adds	r5, r2, #0
.L080B214A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B215A
.L080B2154:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B2154
.L080B215A:
	cmp	r0, #0
	beq	.L080B2162
	bl	func_080CFAE4
.L080B2162:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B216E:
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0x8f
	lsls	r2, r2, #3
	add	r2, sl
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B2188
	ldrh	r3, [r2, #4]
.L080B2188:
	adds	r6, r4, #0
	add	r0, sp, #0x30
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	ldr	r0, [sp, #0x118]
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B21BC
	cmp	r1, #0
	beq	.L080B21AE
	adds	r0, r1, #0
	ldr	r1, [sp, #0x118]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B21AE:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B2284
	.word	0x03200000
	.byte	0x00
	.byte	0x05
.L080B21BC:
	str	r1, [sp, #0x134]
	movs	r0, #1
	add	r1, sp, #0x94
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x134]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x90
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080B21D8
	adds	r0, r1, #0
.L080B21D8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B21F6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B21FA
	mov	r0, r8
	bl	func_080D3378
	b	.L080B21FA
.L080B21F6:
	movs	r0, #0
	mov	r8, r0
.L080B21FA:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x134]
	cmp	r2, r7
	beq	.L080B2222
.L080B2208:
	cmp	r3, #0
	beq	.L080B2218
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2218:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080B2208
.L080B2222:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x94]
	cmp	r1, #1
	bne	.L080B223E
	cmp	r5, #0
	beq	.L080B223A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B223A:
	adds	r5, #0x10
	b	.L080B2260
.L080B223E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B225E
.L080B2246:
	cmp	r2, #0
	beq	.L080B2256
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2256:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B2246
.L080B225E:
	adds	r5, r2, #0
.L080B2260:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B2270
.L080B226A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B226A
.L080B2270:
	cmp	r0, #0
	beq	.L080B2278
	bl	func_080CFAE4
.L080B2278:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B2284:
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0x86
	lsls	r1, r1, #3
	add	r1, sl
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0x91
	lsls	r7, r7, #3
	add	r7, sl
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080B22AE
	bl	func_08000608
.L080B22AE:
	str	r4, [r7]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	ldr	r6, [pc, #0xd0]
	add	r6, sl
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080B22DE
	bl	func_08000608
.L080B22DE:
	str	r4, [r6]
	ldr	r0, [r7]
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r1, [r6]
	movs	r0, #0x68
	strh	r0, [r1]
	ldr	r1, [r6]
	movs	r0, #0x7d
	strh	r0, [r1, #2]
	ldr	r4, [r6]
	movs	r5, #0x8d
	lsls	r5, r5, #4
	add	r5, sl
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r0, #0x28
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #0xb
	strh	r0, [r1, #4]
	ldr	r0, [r6]
	movs	r1, #1
	mov	r8, r1
	mov	r2, r8
	strb	r2, [r0, #0x18]
	movs	r4, #0x92
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x30
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x118]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x118]
	ldm	r0!, {r3, r6, r7}
	stm	r4!, {r3, r6, r7}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r6, r7}
	stm	r4!, {r6, r7}
	mov	r0, sl
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0x93
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r7, [r4]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B2372
	ldrh	r3, [r4, #4]
.L080B2372:
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x30]
	adds	r2, r2, r0
	ldr	r0, [sp, #0x118]
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r1, [sp, #0x118]
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B23AC
	cmp	r1, #0
	beq	.L080B239C
	adds	r0, r1, #0
	ldr	r1, [sp, #0x118]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B239C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B2470
	.word	0x0000048C
	.word	0x06010500
.L080B23AC:
	str	r1, [sp, #0x134]
	add	r1, sp, #0x9c
	mov	r5, r8
	str	r5, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x134]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x98
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080B23C8
	adds	r0, r1, #0
.L080B23C8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B23E6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B23EA
	mov	r0, r8
	bl	func_080D3378
	b	.L080B23EA
.L080B23E6:
	movs	r0, #0
	mov	r8, r0
.L080B23EA:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080B2408
.L080B23F4:
	cmp	r3, #0
	beq	.L080B2404
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2404:
	adds	r2, #0x10
	adds	r3, #0x10
.L080B2408:
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080B23F4
	adds	r5, r3, #0
	ldr	r1, [sp, #0x9c]
	cmp	r1, #1
	bne	.L080B242A
	cmp	r5, #0
	beq	.L080B2426
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2426:
	adds	r5, #0x10
	b	.L080B244C
.L080B242A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B244A
.L080B2432:
	cmp	r2, #0
	beq	.L080B2442
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2442:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B2432
.L080B244A:
	adds	r5, r2, #0
.L080B244C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B245C
.L080B2456:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B2456
.L080B245C:
	cmp	r0, #0
	beq	.L080B2464
	bl	func_080CFAE4
.L080B2464:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B2470:
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0x94
	lsls	r2, r2, #3
	add	r2, sl
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B248A
	ldrh	r3, [r2, #4]
.L080B248A:
	adds	r6, r4, #0
	add	r0, sp, #0x30
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	ldr	r0, [sp, #0x118]
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B24BC
	cmp	r1, #0
	beq	.L080B24B0
	adds	r0, r1, #0
	ldr	r1, [sp, #0x118]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B24B0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B2584
	.word	0x05000360
.L080B24BC:
	str	r1, [sp, #0x134]
	movs	r0, #1
	add	r1, sp, #0xa4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x134]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080B24D8
	adds	r0, r1, #0
.L080B24D8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B24F6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B24FA
	mov	r0, r8
	bl	func_080D3378
	b	.L080B24FA
.L080B24F6:
	movs	r0, #0
	mov	r8, r0
.L080B24FA:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x134]
	cmp	r2, r7
	beq	.L080B2522
.L080B2508:
	cmp	r3, #0
	beq	.L080B2518
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2518:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080B2508
.L080B2522:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xa4]
	cmp	r1, #1
	bne	.L080B253E
	cmp	r5, #0
	beq	.L080B253A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B253A:
	adds	r5, #0x10
	b	.L080B2560
.L080B253E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B255E
.L080B2546:
	cmp	r2, #0
	beq	.L080B2556
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2556:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B2546
.L080B255E:
	adds	r5, r2, #0
.L080B2560:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B2570
.L080B256A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B256A
.L080B2570:
	cmp	r0, #0
	beq	.L080B2578
	bl	func_080CFAE4
.L080B2578:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B2584:
	movs	r0, #0x91
	lsls	r0, r0, #4
	add	r0, sl
	ldr	r1, [pc, #0x38]
	add	r1, sl
	ldr	r0, [r0]
	ldrb	r1, [r1]
	cmp	r0, r1
	bge	.L080B25CC
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0x87
	lsls	r1, r1, #3
	add	r1, sl
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r5, r0, #0
	ldr	r4, [pc, #0x14]
	add	r4, sl
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080B25BE
	bl	func_08000608
.L080B25BE:
	str	r5, [r4]
	b	.L080B25FC
	.word	0x090E0000
	.word	0x07E40000
	.byte	0x00
	.byte	0x00
.L080B25CC:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x118]
	add	r1, sl
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r5, r0, #0
	ldr	r4, [pc, #0x108]
	add	r4, sl
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080B25F2
	bl	func_08000608
.L080B25F2:
	str	r5, [r4]
	ldr	r1, [pc, #0xfc]
	add	r1, sl
	movs	r0, #1
	strb	r0, [r1]
.L080B25FC:
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	movs	r7, #0xfd
	lsls	r7, r7, #3
	add	r7, sl
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080B262C
	bl	func_08000608
.L080B262C:
	str	r4, [r7]
	ldr	r6, [pc, #0xc0]
	add	r6, sl
	ldr	r0, [r6]
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r0, [r7]
	movs	r1, #0x40
	strh	r1, [r0]
	ldr	r0, [r7]
	strh	r1, [r0, #2]
	ldr	r4, [r7]
	ldr	r5, [pc, #0xb0]
	add	r5, sl
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r7]
	movs	r0, #0xc
	strh	r0, [r1, #4]
	ldr	r0, [r7]
	movs	r1, #1
	mov	r8, r1
	mov	r2, r8
	strb	r2, [r0, #0x18]
	ldr	r4, [pc, #0x94]
	add	r4, sl
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x30
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x118]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x118]
	ldm	r0!, {r3, r6, r7}
	stm	r4!, {r3, r6, r7}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r6, r7}
	stm	r4!, {r6, r7}
	mov	r0, sl
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r4, [pc, #0x5c]
	add	r4, sl
	ldr	r7, [r4]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B26BA
	ldrh	r3, [r4, #4]
.L080B26BA:
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x44]
	adds	r2, r2, r0
	ldr	r0, [sp, #0x118]
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r1, [sp, #0x118]
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B2708
	cmp	r1, #0
	beq	.L080B26E4
	adds	r0, r1, #0
	ldr	r1, [sp, #0x118]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B26E4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B27CC
	.word	0x00000434
	.word	0x000007E4
	.word	0x0000092C
	.word	0x000008D8
	.word	0x000007EC
	.word	0x000007F4
	.word	0x06010000
.L080B2708:
	str	r1, [sp, #0x134]
	add	r1, sp, #0xac
	mov	r5, r8
	str	r5, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x134]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080B2724
	adds	r0, r1, #0
.L080B2724:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B2742
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B2746
	mov	r0, r8
	bl	func_080D3378
	b	.L080B2746
.L080B2742:
	movs	r0, #0
	mov	r8, r0
.L080B2746:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080B2764
.L080B2750:
	cmp	r3, #0
	beq	.L080B2760
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2760:
	adds	r2, #0x10
	adds	r3, #0x10
.L080B2764:
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080B2750
	adds	r5, r3, #0
	ldr	r1, [sp, #0xac]
	cmp	r1, #1
	bne	.L080B2786
	cmp	r5, #0
	beq	.L080B2782
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2782:
	adds	r5, #0x10
	b	.L080B27A8
.L080B2786:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B27A6
.L080B278E:
	cmp	r2, #0
	beq	.L080B279E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B279E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B278E
.L080B27A6:
	adds	r5, r2, #0
.L080B27A8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B27B8
.L080B27B2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B27B2
.L080B27B8:
	cmp	r0, #0
	beq	.L080B27C0
	bl	func_080CFAE4
.L080B27C0:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B27CC:
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r2, [pc, #0x3c]
	add	r2, sl
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B27E4
	ldrh	r3, [r2, #4]
.L080B27E4:
	adds	r6, r4, #0
	add	r0, sp, #0x30
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	ldr	r0, [sp, #0x118]
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B281C
	cmp	r1, #0
	beq	.L080B280A
	adds	r0, r1, #0
	ldr	r1, [sp, #0x118]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B280A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B28E4
	.word	0x07FC0000
	.word	0x03800000
	.byte	0x00
	.byte	0x05
.L080B281C:
	str	r1, [sp, #0x134]
	movs	r0, #1
	add	r1, sp, #0xb4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x134]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080B2838
	adds	r0, r1, #0
.L080B2838:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B2856
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B285A
	mov	r0, r8
	bl	func_080D3378
	b	.L080B285A
.L080B2856:
	movs	r0, #0
	mov	r8, r0
.L080B285A:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x134]
	cmp	r2, r7
	beq	.L080B2882
.L080B2868:
	cmp	r3, #0
	beq	.L080B2878
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2878:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080B2868
.L080B2882:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xb4]
	cmp	r1, #1
	bne	.L080B289E
	cmp	r5, #0
	beq	.L080B289A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B289A:
	adds	r5, #0x10
	b	.L080B28C0
.L080B289E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B28BE
.L080B28A6:
	cmp	r2, #0
	beq	.L080B28B6
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B28B6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B28A6
.L080B28BE:
	adds	r5, r2, #0
.L080B28C0:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B28D0
.L080B28CA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B28CA
.L080B28D0:
	cmp	r0, #0
	beq	.L080B28D8
	bl	func_080CFAE4
.L080B28D8:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B28E4:
	mov	r0, sl
	bl	func_080B0378
	ldr	r0, [pc, #0x30]
	add	r0, sl
	ldr	r2, [pc, #0x30]
	movs	r1, #0xcd
	bl	func_08008C40
	mov	r0, sl
	bl	func_080AF24C
	movs	r0, #0
	str	r0, [sp, #0xf0]
	movs	r1, #0
	str	r1, [sp, #0xf4]
	ldr	r1, [sp, #0x118]
	movs	r2, #0
	adds	r0, r1, #0
	adds	r0, #8
.L080B290C:
	str	r2, [r0]
	subs	r0, #4
	cmp	r0, r1
	bge	.L080B290C
	movs	r2, #0
	str	r2, [sp, #0xf8]
	b	.L080B2EEE
	.word	0x080C0000
	.word	0xFFFF0000
	.byte	0x00
	.byte	0x00
.L080B2924:
	mov	r0, sl
	bl	func_080087D0
	mov	r0, sl
	bl	func_080088C0
	movs	r1, #0x84
	lsls	r1, r1, #4
	add	r1, sl
	ldr	r0, [r1]
	cmp	r0, #0
	bne	.L080B2950
	ldr	r3, [sp, #0xf0]
	adds	r3, #1
	str	r3, [sp, #0xf0]
	cmp	r3, #0x78
	beq	.L080B2948
	b	.L080B2EE8
.L080B2948:
	movs	r4, #0
	str	r4, [sp, #0xf0]
	movs	r0, #1
	b	.L080B2EE6
.L080B2950:
	mov	r0, sl
	bl	func_080088DC
	str	r0, [sp, #0xfc]
	movs	r4, #0x83
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r0, [r4]
	bl	func_08050AC0
	adds	r7, r0, #0
	ldr	r4, [r4]
	mov	sb, r4
	mov	r0, sl
	bl	func_080088E4
	mov	r8, r0
	mov	r0, sl
	bl	func_08008928
	adds	r6, r0, #0
	mov	r0, sl
	bl	func_08008920
	adds	r5, r0, #0
	mov	r0, sl
	bl	func_08008948
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_08008954
	movs	r1, #0x81
	lsls	r1, r1, #4
	add	r1, sl
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bhi	.L080B2A04
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080B29BC
	.word	0x080B29D8
	.word	0x080B2A04
	.word	0x080B2A04
	.word	0x080B29E6
	.word	0x080B2A04
	.word	0x080B2A04
	.word	0x080B2A04
	.word	0x00C02083
	.word	0x68004450
	.word	0xF882F79E
	.word	0x2F01E00E
	.word	0x2483D10C
	.word	0x445400E4
	.word	0x490A6820
	.word	0xF890F79E
	.word	0xF79E6820
	.word	0x4808F8B3
	.word	0x70074450
.L080B2A04:
	movs	r0, #0x84
	lsls	r0, r0, #4
	add	r0, sl
	ldr	r0, [r0]
	cmp	r0, #2
	bne	.L080B2A12
	b	.L080B2E70
.L080B2A12:
	cmp	r0, #2
	bgt	.L080B2A24
	cmp	r0, #1
	beq	.L080B2A2C
	b	.L080B2EE8
	.word	0x0810734C
	.word	0x0000092A
.L080B2A24:
	cmp	r0, #3
	bne	.L080B2A2A
	b	.L080B2EC8
.L080B2A2A:
	b	.L080B2EE8
.L080B2A2C:
	ldr	r0, [pc, #0x98]
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080B2A38
	b	.L080B2EE8
.L080B2A38:
	ldr	r5, [sp, #0xe0]
	adds	r5, #1
	str	r5, [sp, #0xe0]
	ldr	r6, [sp, #0xf8]
	lsls	r6, r6, #2
	str	r6, [sp, #0x108]
	cmp	r5, #0x14
	beq	.L080B2A4A
	b	.L080B2C28
.L080B2A4A:
	movs	r7, #0
	str	r7, [sp, #0xe0]
	ldr	r0, [sp, #0x118]
	adds	r4, r0, r6
	ldr	r0, [r4]
	adds	r0, #1
	str	r0, [r4]
	ldr	r0, [pc, #0x70]
	add	r0, sl
	movs	r1, #0xa6
	bl	func_08008B74
	ldr	r0, [r4]
	ldr	r1, [sp, #0x110]
	movs	r2, #0
	bl	func_0804E98C
	ldr	r1, [sp, #0xf8]
	lsls	r4, r1, #6
	adds	r0, r4, r1
	lsls	r5, r0, #2
	mov	r2, sl
	adds	r1, r5, r2
	add	r0, sp, #0xb8
	movs	r6, #4
	movs	r7, #2
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [r0]
	movs	r3, #0x88
	lsls	r3, r3, #1
	adds	r1, r1, r3
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [sp, #0xf8]
	cmp	r0, #1
	beq	.L080B2AD0
	ldr	r0, [sp, #0x110]
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	mov	r3, sl
	adds	r1, r5, r3
	movs	r3, #5
	add	r0, sp, #0xbc
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [r0]
	movs	r5, #0x88
	lsls	r5, r5, #1
	adds	r1, r1, r5
	ldr	r6, [sp, #0x110]
	str	r6, [sp]
	ldr	r7, [sp, #0xe0]
	str	r7, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	b	.L080B2AFC
	.word	0x0000092A
	.word	0x00000814
.L080B2AD0:
	ldr	r0, [sp, #0x110]
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	movs	r3, #7
	add	r0, sp, #0xc0
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [r0]
	movs	r1, #0x85
	lsls	r1, r1, #2
	add	r1, sl
	ldr	r5, [sp, #0x110]
	str	r5, [sp]
	ldr	r6, [sp, #0xe0]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
.L080B2AFC:
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0xf8]
	adds	r4, r4, r7
	lsls	r4, r4, #2
	add	r4, sl
	movs	r0, #0x88
	lsls	r0, r0, #1
	adds	r4, r4, r0
	movs	r0, #0x8d
	lsls	r0, r0, #4
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r2, r7, #3
	adds	r2, r2, r0
	movs	r3, #0x80
	lsls	r3, r3, #1
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x30]
	adds	r2, r2, r1
	add	r0, sp, #0x3c
	adds	r1, r4, #0
	bl	func_08008F14
	add	r2, sp, #0x3c
	mov	sb, r2
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	mov	r3, sb
	str	r3, [sp, #0x120]
	cmp	r1, r0
	beq	.L080B2B60
	cmp	r1, #0
	beq	.L080B2B54
	adds	r0, r1, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2B54:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080B2C28
	.word	0x06010000
.L080B2B60:
	str	r1, [sp, #0x134]
	movs	r0, #1
	add	r1, sp, #0xc8
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r2, [sp, #0x134]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080B2B7C
	adds	r0, r1, #0
.L080B2B7C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B2B9A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B2B9E
	mov	r0, r8
	bl	func_080D3378
	b	.L080B2B9E
.L080B2B9A:
	movs	r0, #0
	mov	r8, r0
.L080B2B9E:
	adds	r6, r0, #0
	str	r6, [sp, #0x138]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r4, [sp, #0x134]
	cmp	r2, r4
	beq	.L080B2BC6
.L080B2BAC:
	cmp	r3, #0
	beq	.L080B2BBC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2BBC:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x134]
	cmp	r2, r6
	bne	.L080B2BAC
.L080B2BC6:
	adds	r6, r3, #0
	ldr	r1, [sp, #0xc8]
	cmp	r1, #1
	bne	.L080B2BE2
	cmp	r6, #0
	beq	.L080B2BDE
	adds	r0, r6, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2BDE:
	adds	r6, #0x10
	b	.L080B2C04
.L080B2BE2:
	adds	r3, r1, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080B2C02
.L080B2BEA:
	cmp	r2, #0
	beq	.L080B2BFA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2BFA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B2BEA
.L080B2C02:
	adds	r6, r2, #0
.L080B2C04:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B2C14
.L080B2C0E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B2C0E
.L080B2C14:
	cmp	r0, #0
	beq	.L080B2C1C
	bl	func_080CFAE4
.L080B2C1C:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r1, [sp, #0x138]
	str	r1, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080B2C28:
	ldr	r2, [sp, #0x118]
	ldr	r3, [sp, #0x108]
	adds	r0, r2, r3
	adds	r1, r3, #0
	add	r1, sp, r1
	adds	r1, #0x10
	ldr	r2, [r0]
	ldr	r0, [r1]
	cmp	r2, r0
	bne	.L080B2C42
	ldr	r4, [sp, #0xf8]
	adds	r4, #1
	str	r4, [sp, #0xf8]
.L080B2C42:
	movs	r0, #9
	ldr	r5, [sp, #0xfc]
	ands	r0, r5
	cmp	r0, #0
	bne	.L080B2C4E
	b	.L080B2E4C
.L080B2C4E:
	movs	r6, #0
	mov	sb, r6
	mov	r7, sp
	adds	r7, #0x3c
	str	r7, [sp, #0x120]
	mov	r0, sp
	adds	r0, #0xcc
	str	r0, [sp, #0x12c]
	mov	r1, sp
	adds	r1, #0xd0
	str	r1, [sp, #0x100]
.L080B2C64:
	mov	r2, sb
	lsls	r0, r2, #2
	ldr	r3, [sp, #0x118]
	adds	r1, r3, r0
	add	r0, sp, r0
	adds	r0, #0x10
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r1, [sp, #0x110]
	movs	r2, #0
	bl	func_0804E98C
	mov	r5, sb
	lsls	r4, r5, #6
	adds	r0, r4, r5
	lsls	r5, r0, #2
	mov	r6, sl
	adds	r1, r5, r6
	add	r0, sp, #0xcc
	movs	r7, #4
	strh	r7, [r0]
	movs	r3, #2
	ldr	r2, [sp, #0x12c]
	strh	r3, [r2, #2]
	ldr	r0, [r0]
	movs	r6, #0x88
	lsls	r6, r6, #1
	adds	r1, r1, r6
	movs	r2, #0
	bl	func_0804E5C8
	mov	r7, sb
	cmp	r7, #1
	beq	.L080B2CDE
	ldr	r0, [sp, #0x110]
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	mov	r0, sl
	adds	r1, r5, r0
	movs	r3, #5
	movs	r6, #4
	ldr	r5, [sp, #0x100]
	strh	r6, [r5]
	movs	r7, #2
	strh	r7, [r5, #2]
	ldr	r0, [r5]
	movs	r5, #0x88
	lsls	r5, r5, #1
	adds	r1, r1, r5
	ldr	r6, [sp, #0x110]
	str	r6, [sp]
	movs	r7, #0
	str	r7, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	b	.L080B2D0E
.L080B2CDE:
	ldr	r0, [sp, #0x110]
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	movs	r1, #7
	add	r0, sp, #0xd4
	movs	r3, #4
	strh	r3, [r0]
	movs	r5, #2
	strh	r5, [r0, #2]
	ldr	r0, [r0]
	ldr	r6, [sp, #0x110]
	str	r6, [sp]
	movs	r7, #0
	str	r7, [sp, #4]
	str	r1, [sp, #8]
	movs	r1, #0x85
	lsls	r1, r1, #2
	add	r1, sl
	movs	r3, #0
	bl	func_0804E780
.L080B2D0E:
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	add	r4, sb
	lsls	r4, r4, #2
	add	r4, sl
	movs	r0, #0x88
	lsls	r0, r0, #1
	adds	r4, r4, r0
	movs	r0, #0x8d
	lsls	r0, r0, #4
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r1, sb
	lsls	r2, r1, #3
	adds	r2, r2, r0
	lsls	r2, r2, #5
	ldr	r3, [pc, #0x38]
	adds	r2, r2, r3
	add	r0, sp, #0x3c
	adds	r1, r4, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_08008F14
	ldr	r4, [sp, #0x120]
	str	r4, [sp, #0x104]
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080B2D74
	cmp	r1, #0
	beq	.L080B2D62
	adds	r0, r1, #0
	adds	r1, r4, #0
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2D62:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	mov	r3, sb
	adds	r3, #1
	str	r3, [sp, #0x10c]
	b	.L080B2E42
	.word	0x06010000
.L080B2D74:
	str	r1, [sp, #0x134]
	movs	r0, #1
	add	r1, sp, #0xdc
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r4, [sp, #0x134]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xd8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080B2D90
	adds	r0, r1, #0
.L080B2D90:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B2DAE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B2DB2
	mov	r0, r8
	bl	func_080D3378
	b	.L080B2DB2
.L080B2DAE:
	movs	r0, #0
	mov	r8, r0
.L080B2DB2:
	adds	r6, r0, #0
	str	r6, [sp, #0x138]
	ldr	r2, [r5]
	adds	r3, r6, #0
	mov	r6, sb
	adds	r6, #1
	str	r6, [sp, #0x10c]
	ldr	r7, [sp, #0x134]
	cmp	r2, r7
	beq	.L080B2DE0
.L080B2DC6:
	cmp	r3, #0
	beq	.L080B2DD6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2DD6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080B2DC6
.L080B2DE0:
	adds	r6, r3, #0
	ldr	r1, [sp, #0xdc]
	cmp	r1, #1
	bne	.L080B2DFC
	cmp	r6, #0
	beq	.L080B2DF8
	adds	r0, r6, #0
	ldr	r1, [sp, #0x104]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2DF8:
	adds	r6, #0x10
	b	.L080B2E1E
.L080B2DFC:
	adds	r3, r1, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080B2E1C
.L080B2E04:
	cmp	r2, #0
	beq	.L080B2E14
	adds	r0, r2, #0
	ldr	r1, [sp, #0x104]
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B2E14:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B2E04
.L080B2E1C:
	adds	r6, r2, #0
.L080B2E1E:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B2E2E
.L080B2E28:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B2E28
.L080B2E2E:
	cmp	r0, #0
	beq	.L080B2E36
	bl	func_080CFAE4
.L080B2E36:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080B2E42:
	ldr	r0, [sp, #0x10c]
	mov	sb, r0
	cmp	r0, #2
	bgt	.L080B2E4C
	b	.L080B2C64
.L080B2E4C:
	ldr	r1, [sp, #0x30]
	ldr	r0, [sp, #0x10]
	cmp	r1, r0
	bne	.L080B2EE8
	ldr	r2, [sp, #0x118]
	ldr	r1, [r2, #4]
	ldr	r0, [sp, #0x14]
	cmp	r1, r0
	bne	.L080B2EE8
	ldr	r1, [r2, #8]
	ldr	r0, [sp, #0x18]
	cmp	r1, r0
	bne	.L080B2EE8
	movs	r1, #0x84
	lsls	r1, r1, #4
	add	r1, sl
	movs	r0, #2
	b	.L080B2EE6
.L080B2E70:
	ldr	r3, [sp, #0xf4]
	adds	r3, #1
	str	r3, [sp, #0xf4]
	cmp	r3, #0x3c
	bne	.L080B2EAE
	ldr	r1, [pc, #0x1c]
	add	r1, sl
	movs	r0, #1
	strb	r0, [r1]
	ldr	r0, [pc, #0x18]
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080B2EA4
	ldr	r0, [pc, #0x10]
	add	r0, sl
	movs	r1, #0xb7
	bl	func_08008B74
	b	.L080B2EAE
	.word	0x0000092B
	.word	0x0000092C
	.word	0x00000814
.L080B2EA4:
	ldr	r0, [pc, #0x1c]
	add	r0, sl
	movs	r1, #0xb6
	bl	func_08008B74
.L080B2EAE:
	ldr	r4, [sp, #0xf4]
	cmp	r4, #0xf0
	bne	.L080B2EE8
	movs	r5, #0
	str	r5, [sp, #0xf4]
	movs	r1, #0x84
	lsls	r1, r1, #4
	add	r1, sl
	movs	r0, #3
	b	.L080B2EE6
	.word	0x08140000
	.byte	0x00
	.byte	0x00
.L080B2EC8:
	ldr	r6, [sp, #0xf4]
	adds	r6, #1
	str	r6, [sp, #0xf4]
	movs	r0, #9
	ldr	r7, [sp, #0xfc]
	ands	r0, r7
	cmp	r0, #0
	bne	.L080B2EE0
	movs	r0, #0x96
	lsls	r0, r0, #2
	cmp	r6, r0
	bne	.L080B2EE8
.L080B2EE0:
	ldr	r1, [pc, #0x28]
	add	r1, sl
	movs	r0, #5
.L080B2EE6:
	str	r0, [r1]
.L080B2EE8:
	mov	r0, sl
	bl	func_080AF24C
.L080B2EEE:
	ldr	r0, [pc, #0x1c]
	add	r0, sl
	ldr	r0, [r0]
	cmp	r0, #4
	bne	.L080B2EFA
	b	.L080B2924
.L080B2EFA:
	add	sp, #0x13c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000838
	.size func_080B1B48, .-func_080B1B48

@ ------------------------------------------------------------
@ func_080B2F10  @ ROM 0x0B2F10  (56 bytes, 26 ins)  [Stan: func_080B34DC @ 080B34DC]
@   refs: 0x0810737B
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B2F10
	.type func_080B2F10, %function
func_080B2F10:
	push	{r4, r5, r6, lr}
	adds	r3, r0, #0
	movs	r2, #0
	movs	r0, #0x8e
	lsls	r0, r0, #4
	adds	r5, r3, r0
	ldr	r6, [pc, #0x10]
	subs	r0, #0x5c
	adds	r4, r3, r0
.L080B2F22:
	adds	r1, r2, r6
	ldrb	r0, [r5]
	ldrb	r1, [r1]
	cmp	r0, r1
	bne	.L080B2F34
	str	r2, [r4]
	b	.L080B2F42
	.word	0x0810737B
.L080B2F34:
	adds	r2, #1
	cmp	r2, #4
	ble	.L080B2F22
	ldr	r0, [pc, #0xc]
	adds	r1, r3, r0
	movs	r0, #5
	str	r0, [r1]
.L080B2F42:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00000884
	.size func_080B2F10, .-func_080B2F10

@ ------------------------------------------------------------
@ func_080B2F4C  @ ROM 0x0B2F4C  (408 bytes, 170 ins)  [Stan: func_080B3518 @ 080B3518]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B2F4C
	.type func_080B2F4C, %function
func_080B2F4C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	bl	func_080088DC
	adds	r0, r4, #0
	bl	func_080088CC
	adds	r7, r0, #0
	adds	r0, r4, #0
	bl	func_080088D4
	mov	r8, r0
	ldr	r0, [pc, #0x10]
	adds	r6, r4, r0
	ldr	r1, [r6]
	cmp	r1, #2
	bgt	.L080B2F80
	cmp	r1, #1
	bge	.L080B2F86
	cmp	r1, #0
	beq	.L080B2FE8
	b	.L080B3076
	.word	0x00000844
.L080B2F80:
	cmp	r1, #3
	beq	.L080B3048
	b	.L080B3076
.L080B2F86:
	movs	r5, #0x30
	ands	r5, r7
	cmp	r5, #0
	bne	.L080B2FB0
	adds	r0, r4, #0
	bl	func_080B2F10
	ldr	r1, [pc, #0x10]
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #5
	beq	.L080B3076
	str	r5, [r6]
	ldr	r2, [pc, #8]
	adds	r1, r4, r2
	b	.L080B303C
	.word	0x08840000
	.word	0x09290000
	.byte	0x00
	.byte	0x00
.L080B2FB0:
	movs	r0, #0x20
	ands	r0, r7
	cmp	r0, #0
	beq	.L080B2FC2
	cmp	r1, #1
	beq	.L080B2FC2
	movs	r1, #1
	str	r1, [r6]
	b	.L080B3016
.L080B2FC2:
	movs	r0, #0x10
	ands	r0, r7
	cmp	r0, #0
	beq	.L080B3076
	ldr	r0, [pc, #0x14]
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #2
	beq	.L080B3076
	movs	r0, #2
	str	r0, [r1]
	ldr	r2, [pc, #8]
	adds	r1, r4, r2
	b	.L080B303C
	.word	0x08440000
	.word	0x09290000
	.byte	0x00
	.byte	0x00
.L080B2FE8:
	movs	r0, #1
	ands	r0, r7
	cmp	r0, #0
	beq	.L080B3000
	ldr	r1, [pc, #0x2c]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080B3000
	adds	r0, r4, #0
	bl	func_080B345C
.L080B3000:
	ldr	r0, [pc, #0x20]
	adds	r2, r4, r0
	ldr	r0, [r2]
	cmp	r0, #0
	bne	.L080B3076
	movs	r0, #0x20
	ands	r0, r7
	cmp	r0, #0
	beq	.L080B302C
	movs	r1, #1
	str	r1, [r2]
.L080B3016:
	ldr	r2, [pc, #0x10]
	adds	r0, r4, r2
	strb	r1, [r0]
	b	.L080B3076
	.word	0x09140000
	.word	0x08440000
	.word	0x09290000
	.byte	0x00
	.byte	0x00
.L080B302C:
	movs	r0, #0x10
	ands	r0, r7
	cmp	r0, #0
	beq	.L080B3076
	movs	r0, #2
	str	r0, [r2]
	ldr	r0, [pc, #8]
	adds	r1, r4, r0
.L080B303C:
	movs	r0, #1
	strb	r0, [r1]
	b	.L080B3076
	.word	0x09290000
	.byte	0x00
	.byte	0x00
.L080B3048:
	ldr	r1, [pc, #0x58]
	adds	r2, r4, r1
	ldrb	r0, [r2]
	adds	r0, #1
	movs	r3, #0
	strb	r0, [r2]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0x1e
	bls	.L080B3076
	str	r3, [r6]
	adds	r1, #0x2f
	adds	r0, r4, r1
	movs	r1, #1
	strb	r1, [r0]
	strb	r3, [r2]
	adds	r0, r7, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L080B3076
	ldr	r2, [pc, #0x34]
	adds	r0, r4, r2
	strb	r3, [r0]
.L080B3076:
	ldr	r0, [pc, #0x30]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080B308A
	movs	r0, #1
	ands	r7, r0
	cmp	r7, #0
	bne	.L080B308A
	strb	r0, [r1]
.L080B308A:
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080B30B0
	movs	r2, #0x8e
	lsls	r2, r2, #4
	adds	r1, r4, r2
	ldrb	r0, [r1]
	cmp	r0, #0x49
	bls	.L080B30B0
	subs	r0, #2
	b	.L080B30C8
	.word	0x000008FA
	.word	0x00000914
	.word	0x00000844
.L080B30B0:
	ldr	r1, [pc, #0x30]
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #2
	bne	.L080B30CA
	movs	r2, #0x8e
	lsls	r2, r2, #4
	adds	r1, r4, r2
	ldrb	r0, [r1]
	cmp	r0, #0xa6
	bhi	.L080B30CA
	adds	r0, #2
.L080B30C8:
	strb	r0, [r1]
.L080B30CA:
	movs	r0, #8
	mov	r1, r8
	ands	r0, r1
	cmp	r0, #0
	beq	.L080B30DA
	adds	r0, r4, #0
	bl	func_080B35DC
.L080B30DA:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000844
	.size func_080B2F4C, .-func_080B2F4C

@ ------------------------------------------------------------
@ func_080B30E8  @ ROM 0x0B30E8  (642 bytes, 50 ins)  [Stan: func_080B36B4 @ 080B36B4]
@   refs: 0x080B314C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B30E8
	.type func_080B30E8, %function
func_080B30E8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r0, #0
	movs	r7, #0
.L080B30F2:
	ldr	r1, [pc, #0x48]
	adds	r0, r5, r1
	adds	r6, r0, r7
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.L080B311E
	movs	r4, #0xb4
	bl	func_080D099C
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	adds	r1, r0, #0
	muls	r1, r4, r1
	asrs	r1, r1, #0x10
	lsls	r2, r7, #1
	ldr	r3, [pc, #0x2c]
	adds	r0, r5, r3
	adds	r0, r0, r2
	movs	r2, #0
	adds	r1, #0xb4
	strh	r1, [r0]
	strb	r2, [r6]
.L080B311E:
	lsls	r0, r7, #2
	ldr	r4, [pc, #0x20]
	adds	r1, r5, r4
	adds	r1, r1, r0
	ldr	r1, [r1]
	subs	r1, #1
	adds	r4, r0, #0
	cmp	r1, #5
	bls	.L080B3132
	b	.L080B3358
.L080B3132:
	lsls	r0, r1, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x00000915
	.word	0x000008E6
	.word	0x00000848
	.word	0x080B314C
	.word	0x080B3274
	.word	0x080B3304
	.word	0x080B3164
	.word	0x080B31D0
	.word	0x080B3358
	.word	0x080B3234
	.word	0x19A84E14
	.word	0x780819C1
	.word	0xD9012870
	.word	0x70083801
	.word	0x28707808
	.word	0xE0EDD000
	.word	0x1868490F
	.word	0x23011900
	.word	0x4A0E6003
	.word	0x190018A8
	.word	0x60012102
	.word	0x19284C0C
	.word	0x220019C0
	.word	0x00797003
	.word	0x0136268F
	.word	0x184019A8
	.word	0x49088002
	.word	0x19C01868
	.word	0x4A077003
	.word	0x19C018A8
	.word	0xE0CF7003
	.word	0x000008E1
	.word	0x00000848
	.word	0x0000085C
	.word	0x00000915
	.word	0x0000091A
	.word	0x0000091F
	.word	0x18E94B13
	.word	0x780819C9
	.word	0x70083001
	.word	0x0E000600
	.word	0xD00028A8
	.word	0x4E0FE0B8
	.word	0x190019A8
	.word	0x60012105
	.word	0x1868490D
	.word	0x22011900
	.word	0x332C6002
	.word	0x780818E9
	.word	0x70083001
	.word	0x19284C09
	.word	0x700219C0
	.word	0x19A836D7
	.word	0x700219C0
	.word	0x18684906
	.word	0xF75521C7
	.word	0xE09BFCAB
	.word	0x000008E1
	.word	0x00000848
	.word	0x0000085C
	.word	0x0000091A
	.word	0x00000814
	.word	0x4A0C0079
	.word	0x184218A8
	.word	0x31018811
	.word	0x80112300
	.word	0x20960409
	.word	0x42810440
	.word	0xE083D000
	.word	0x4B068013
	.word	0x190018E8
	.word	0x60012103
	.word	0x19284C04
	.word	0x210119C0
	.word	0xE0777001
	.word	0x000008FC
	.word	0x00000848
	.word	0x0000091A
	.word	0x268F007A
	.word	0x19A80136
	.word	0x88191883
	.word	0x20003101
	.word	0x26004684
	.word	0x801946B0
	.word	0x19A84E17
	.word	0x88001880
	.word	0x0C090409
	.word	0x42810840
	.word	0x4640D110
	.word	0x49138018
	.word	0x19001868
	.word	0x60012102
	.word	0x01122287
	.word	0x190018A8
	.word	0x60012101
	.word	0x18E84B0E
	.word	0x700119C0
	.word	0x19284C0D
	.word	0x781019C2
	.word	0xD0452800
	.word	0x19A84E0B
	.word	0x31017801
	.word	0x46617001
	.word	0x78007011
	.word	0xD93B2805
	.word	0x18A84A07
	.word	0xF75521BC
	.word	0xE035FC45
	.word	0x000008E6
	.word	0x00000848
	.word	0x0000091A
	.word	0x00000924
	.word	0x0000090C
	.word	0x0000081C
	.word	0x238F007A
	.word	0x18E8011B
	.word	0x88191883
	.word	0x26003101
	.word	0x801946B0
	.word	0x19A84E14
	.word	0x88001880
	.word	0x0C090409
	.word	0x42810840
	.word	0x4640D116
	.word	0x49108018
	.word	0x19001868
	.word	0x60012104
	.word	0x01122287
	.word	0x190018A8
	.word	0x60012102
	.word	0x18E84B0B
	.word	0x210119C0
	.word	0x4C0A7001
	.word	0x21A61928
	.word	0xFC0EF755
.L080B3358:
	adds	r7, #1
	cmp	r7, #4
	bgt	.L080B3360
	b	.L080B30F2
.L080B3360:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000008E6
	.word	0x00000848
	.word	0x0000091A
	.word	0x00000814
	.size func_080B30E8, .-func_080B30E8

@ ------------------------------------------------------------
@ func_080B337C  @ ROM 0x0B337C  (62 bytes, 31 ins)  [Stan: func_080B3948 @ 080B3948]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B337C
	.type func_080B337C, %function
func_080B337C:
	push	{r4, r5, lr}
	ldr	r1, [pc, #0x3c]
	adds	r2, r0, r1
	ldr	r3, [pc, #0x3c]
	adds	r1, r0, r3
	movs	r5, #1
	movs	r4, #4
.L080B338A:
	ldr	r0, [r2]
	cmp	r0, #2
	bgt	.L080B33AA
	cmp	r0, #1
	blt	.L080B33AA
	ldrb	r0, [r1]
	adds	r0, #1
	movs	r3, #0
	strb	r0, [r1]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0x3c
	bne	.L080B33AA
	strb	r3, [r1]
	str	r3, [r2]
	strb	r5, [r1, #0x19]
.L080B33AA:
	adds	r2, #4
	adds	r1, #1
	subs	r4, #1
	cmp	r4, #0
	bge	.L080B338A
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000085C
	.word	0x00000906
	.size func_080B337C, .-func_080B337C

@ ------------------------------------------------------------
@ func_080B33C4  @ ROM 0x0B33C4  (36 bytes, 18 ins)  [Stan: func_080B3990 @ 080B3990]
@   refs: 0x08107380
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B33C4
	.type func_080B33C4, %function
func_080B33C4:
	ldr	r2, [pc, #0x20]
	ldr	r3, [pc, #0x24]
	adds	r1, r0, r3
	ldr	r1, [r1]
	lsls	r1, r1, #1
	adds	r1, r1, r2
	movs	r2, #0x93
	lsls	r2, r2, #4
	adds	r0, r0, r2
	ldr	r2, [r0]
	movs	r0, #0x54
	muls	r0, r2, r0
	ldrh	r1, [r1]
	adds	r0, r0, r1
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	bx	lr
	movs	r0, r0
	.word	0x08107380
	.word	0x00000844
	.size func_080B33C4, .-func_080B33C4

@ ------------------------------------------------------------
@ func_080B33F0  @ ROM 0x0B33F0  (24 bytes, 12 ins)  [Stan: func_080B39BC @ 080B39BC]
@   refs: 0x08107388
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B33F0
	.type func_080B33F0, %function
func_080B33F0:
	ldr	r2, [pc, #0x14]
	lsls	r1, r1, #2
	movs	r3, #0x87
	lsls	r3, r3, #4
	adds	r0, r0, r3
	adds	r0, r0, r1
	ldr	r0, [r0]
	lsls	r0, r0, #1
	adds	r0, r0, r2
	ldrh	r0, [r0]
	bx	lr
	movs	r0, r0
	.word	0x08107388
	.size func_080B33F0, .-func_080B33F0

@ ------------------------------------------------------------
@ func_080B340C  @ ROM 0x0B340C  (20 bytes, 10 ins)  [Stan: func_080B39D8 @ 080B39D8]
@   refs: 0x0810738E
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B340C
	.type func_080B340C, %function
func_080B340C:
	ldr	r2, [pc, #0x10]
	lsls	r1, r1, #2
	ldr	r3, [pc, #0x10]
	adds	r0, r0, r3
	adds	r0, r0, r1
	ldr	r0, [r0]
	lsls	r0, r0, #1
	adds	r0, r0, r2
	ldrh	r0, [r0]
	bx	lr
	.word	0x0810738E
	.word	0x00000848
	.size func_080B340C, .-func_080B340C

@ ------------------------------------------------------------
@ func_080B3428  @ ROM 0x0B3428  (20 bytes, 10 ins)  [Stan: func_080B39F4 @ 080B39F4]
@   refs: 0x08107398
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B3428
	.type func_080B3428, %function
func_080B3428:
	ldr	r2, [pc, #0x10]
	lsls	r1, r1, #2
	ldr	r3, [pc, #0x10]
	adds	r0, r0, r3
	adds	r0, r0, r1
	ldr	r0, [r0]
	lsls	r0, r0, #1
	adds	r0, r0, r2
	ldrh	r0, [r0]
	bx	lr
	.word	0x08107398
	.word	0x0000085C
	.size func_080B3428, .-func_080B3428

@ ------------------------------------------------------------
@ func_080B3444  @ ROM 0x0B3444  (16 bytes, 8 ins)  [Stan: func_080B3A10 @ 080B3A10]
@   refs: 0x0810739E
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B3444
	.type func_080B3444, %function
func_080B3444:
	ldr	r1, [pc, #0xc]
	ldr	r2, [pc, #0x10]
	adds	r0, r0, r2
	ldr	r0, [r0]
	lsls	r0, r0, #1
	adds	r0, r0, r1
	ldrh	r0, [r0]
	bx	lr
	.word	0x0810739E
	.word	0x00000934
	.size func_080B3444, .-func_080B3444

@ ------------------------------------------------------------
@ func_080B345C  @ ROM 0x0B345C  (380 bytes, 154 ins)  [Stan: func_080B3A28 @ 080B3A28]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B345C
	.type func_080B345C, %function
func_080B345C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r4, r0, #0
	bl	func_080B2F10
	ldr	r1, [pc, #0x80]
	adds	r0, r4, r1
	movs	r2, #3
	mov	sb, r2
	str	r2, [r0]
	ldr	r3, [pc, #0x78]
	adds	r0, r4, r3
	movs	r1, #0
	mov	r8, r1
	movs	r7, #1
	strb	r7, [r0]
	ldr	r2, [pc, #0x70]
	adds	r5, r4, r2
	ldr	r1, [r5]
	lsls	r3, r1, #2
	movs	r0, #0x87
	lsls	r0, r0, #4
	adds	r6, r4, r0
	adds	r2, r6, r3
	ldr	r0, [r2]
	cmp	r0, #0
	bne	.L080B3508
	ldr	r2, [pc, #0x60]
	adds	r0, r4, r2
	adds	r0, r0, r3
	ldr	r0, [r0]
	cmp	r0, #1
	beq	.L080B34A4
	b	.L080B35CC
.L080B34A4:
	lsls	r1, r1, #1
	movs	r3, #0x8f
	lsls	r3, r3, #4
	adds	r0, r4, r3
	adds	r0, r0, r1
	movs	r2, #0
	mov	r1, r8
	strh	r1, [r0]
	ldr	r1, [r5]
	lsls	r1, r1, #2
	subs	r3, #0x94
	adds	r0, r4, r3
	adds	r0, r0, r1
	str	r7, [r0]
	ldr	r0, [pc, #0x38]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	ldr	r1, [pc, #0x34]
	adds	r0, r4, r1
	ldr	r1, [r5]
	adds	r0, r0, r1
	strb	r7, [r0]
	adds	r3, #0xaa
	adds	r0, r4, r3
	ldr	r1, [r5]
	adds	r0, r0, r1
	strb	r2, [r0]
	ldr	r1, [pc, #0x24]
	adds	r0, r4, r1
	movs	r1, #0xc7
	bl	func_08008B74
	b	.L080B35CC
	.word	0x08440000
	.word	0x09290000
	.word	0x08840000
	.word	0x08480000
	.word	0x090D0000
	.word	0x091F0000
	.word	0x08140000
	.byte	0x00
	.byte	0x00
.L080B3508:
	cmp	r0, #1
	bne	.L080B3574
	mov	r3, r8
	str	r3, [r2]
	lsls	r1, r1, #1
	movs	r2, #0x8f
	lsls	r2, r2, #4
	adds	r0, r4, r2
	adds	r0, r0, r1
	strh	r3, [r0]
	ldr	r3, [pc, #0x44]
	adds	r0, r4, r3
	ldr	r1, [r5]
	adds	r0, r0, r1
	strb	r7, [r0]
	ldr	r2, [r5]
	lsls	r1, r2, #2
	subs	r3, #0xcd
	adds	r0, r4, r3
	adds	r0, r0, r1
	str	r7, [r0]
	adds	r3, #0x14
	adds	r0, r4, r3
	adds	r0, r0, r1
	movs	r1, #2
	str	r1, [r0]
	ldr	r1, [pc, #0x28]
	adds	r0, r4, r1
	adds	r0, r0, r2
	strb	r7, [r0]
	ldr	r2, [pc, #0x24]
	adds	r0, r4, r2
	ldr	r1, [r5]
	adds	r0, r0, r1
	strb	r7, [r0]
	adds	r3, #0xc3
	adds	r0, r4, r3
	ldr	r1, [r5]
	adds	r0, r0, r1
	strb	r7, [r0]
	ldr	r1, [pc, #0x14]
	adds	r0, r4, r1
	movs	r1, #0x6c
	bl	func_08008B74
	b	.L080B35CC
	.word	0x00000915
	.word	0x0000091A
	.word	0x00000924
	.word	0x00000814
.L080B3574:
	ldr	r2, [pc, #0x34]
	adds	r0, r4, r2
	movs	r1, #0x6c
	bl	func_08008B74
	ldr	r1, [r5]
	lsls	r0, r1, #2
	adds	r0, r6, r0
	mov	r3, r8
	str	r3, [r0]
	ldr	r2, [pc, #0x24]
	adds	r0, r4, r2
	adds	r0, r0, r1
	strb	r7, [r0]
	ldr	r2, [r5]
	lsls	r1, r2, #2
	ldr	r3, [pc, #0x1c]
	adds	r0, r4, r3
	adds	r1, r0, r1
	ldr	r0, [r1]
	cmp	r0, #4
	bne	.L080B35BC
	mov	r0, sb
	str	r0, [r1]
	ldr	r1, [pc, #0x10]
	adds	r0, r4, r1
	b	.L080B35C8
	.word	0x08140000
	.word	0x09240000
	.word	0x08480000
	.word	0x091A0000
	.byte	0x00
	.byte	0x00
.L080B35BC:
	cmp	r0, #5
	bne	.L080B35CC
	movs	r0, #6
	str	r0, [r1]
	ldr	r3, [pc, #0x10]
	adds	r0, r4, r3
.L080B35C8:
	adds	r0, r0, r2
	strb	r7, [r0]
.L080B35CC:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000091A
	.size func_080B345C, .-func_080B345C

@ ------------------------------------------------------------
@ func_080B35DC  @ ROM 0x0B35DC  (60 bytes, 23 ins)  [Stan: func_080B3BA8 @ 080B3BA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B35DC
	.type func_080B35DC, %function
func_080B35DC:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	movs	r1, #0xb8
	bl	func_08008B74
	ldr	r0, [pc, #0x18]
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #0
	bne	.L080B3608
	movs	r0, #1
	str	r0, [r1]
	adds	r0, r4, #0
	bl	func_080B0378
	b	.L080B3612
	.word	0x00000818
	.word	0x0000083C
.L080B3608:
	movs	r0, #0
	str	r0, [r1]
	adds	r0, r4, #0
	bl	func_080B03B4
.L080B3612:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080B35DC, .-func_080B35DC

@ ------------------------------------------------------------
@ func_080B3618  @ ROM 0x0B3618  (32 bytes, 14 ins)  [Stan: func_080B3BE4 @ 080B3BE4]
@   refs: 0x080E793C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B3618
	.type func_080B3618, %function
func_080B3618:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x18]
	str	r0, [r4]
	ldr	r0, [pc, #0x18]
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_080AD9A4
	str	r0, [r4, #4]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E793C
	.word	0x0000093C
	.size func_080B3618, .-func_080B3618

@ ------------------------------------------------------------
@ func_080B3640  @ ROM 0x0B3640  (42 bytes, 19 ins)  [Stan: func_080B3C0C @ 080B3C0C]
@   refs: 0x080E793C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B3640
	.type func_080B3640, %function
func_080B3640:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080B365C
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080B365C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E793C
	.size func_080B3640, .-func_080B3640

@ ------------------------------------------------------------
@ func_080B3670  @ ROM 0x0B3670  (58 bytes, 27 ins)  [Stan: func_080B3C3C @ 080B3C3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B3670
	.type func_080B3670, %function
func_080B3670:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_080ADF1C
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
	beq	.L080B36A0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080B36A0:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080B3670, .-func_080B3670

@ ------------------------------------------------------------
@ func_080B36AC  @ ROM 0x0B36AC  (12 bytes, 5 ins)  [Stan: func_080B3C78 @ 080B3C78]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B36AC
	.type func_080B36AC, %function
func_080B36AC:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080ADF10
	pop	{r1}
	bx	r1
	.size func_080B36AC, .-func_080B36AC

@ ------------------------------------------------------------
@ func_080B36B8  @ ROM 0x0B36B8  (12 bytes, 6 ins)  [Stan: func_080B3C84 @ 080B3C84]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B36B8
	.type func_080B36B8, %function
func_080B36B8:
	ldr	r0, [r0, #4]
	movs	r1, #0x91
	lsls	r1, r1, #4
	adds	r0, r0, r1
	ldr	r0, [r0]
	bx	lr
	.size func_080B36B8, .-func_080B36B8

@ ------------------------------------------------------------
@ func_080B36C4  @ ROM 0x0B36C4  (50 bytes, 23 ins)  [Stan: func_080B3C90 @ 080B3C90]
@   refs: 0x081073B8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B36C4
	.type func_080B36C4, %function
func_080B36C4:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	ldr	r6, [pc, #0x2c]
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L080B36D8
	movs	r4, #0xc
.L080B36D8:
	adds	r0, r5, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r5, r4
	movs	r1, #0
	strb	r1, [r0]
	movs	r0, #0
	strb	r0, [r5, #0x10]
	strb	r0, [r5, #0x11]
	adds	r0, r5, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x081073B8
	.size func_080B36C4, .-func_080B36C4

@ ------------------------------------------------------------
@ func_080B36FC  @ ROM 0x0B36FC  (1960 bytes, 814 ins)  [Stan: func_080B3CC8 @ 080B3CC8]
@   refs: 0x080E4FC0, 0x080E794C, 0x08311B84, 0x084A3678, 0x084AF5C8, 0x084B7CA8, 0x084BE2AC, 0x084C1130 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B36FC
	.type func_080B36FC, %function
func_080B36FC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x70
	adds	r6, r0, #0
	mov	sb, r1
	bl	func_0800844C
	ldr	r0, [pc, #0x3b0]
	str	r0, [r6, #4]
	movs	r0, #0
	strb	r0, [r6, #8]
	movs	r0, #5
	add	r7, sp, #0x10
	movs	r1, #1
	rsbs	r1, r1, #0
.L080B3720:
	subs	r0, #1
	cmp	r0, r1
	bne	.L080B3720
	ldr	r1, [pc, #0x3a0]
	adds	r0, r6, r1
	movs	r1, #0
	bl	func_08008B5C
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r0, r6, r2
	movs	r1, #1
	bl	func_08008B5C
	ldr	r3, [pc, #0x38c]
	adds	r0, r6, r3
	movs	r1, #2
	bl	func_08008B5C
	movs	r4, #0xe2
	lsls	r4, r4, #3
	adds	r0, r6, r4
	movs	r1, #3
	bl	func_08008B5C
	ldr	r1, [pc, #0x37c]
	adds	r0, r6, r1
	movs	r1, #4
	bl	func_08008B5C
	movs	r0, #4
	bl	func_080005D4
	adds	r4, r0, #0
	add	r0, sp, #0xc
	bl	func_08008364
	adds	r0, r7, #0
	bl	func_08007714
	movs	r5, #0
	str	r5, [sp]
	add	r2, sp, #0xc
	str	r2, [sp, #4]
	str	r7, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0xf
	movs	r3, #0
	bl	func_08050A4C
	movs	r3, #0xe3
	lsls	r3, r3, #3
	adds	r1, r6, r3
	str	r0, [r1]
	adds	r0, r7, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	ldr	r0, [pc, #0x334]
	adds	r4, r6, r0
	adds	r0, r4, #0
	bl	func_08007130
	str	r5, [r4, #4]
	ldr	r1, [pc, #0x32c]
	adds	r4, r6, r1
	adds	r0, r4, #0
	bl	func_08007130
	str	r5, [r4, #4]
	ldr	r2, [pc, #0x324]
	adds	r4, r6, r2
	movs	r5, #1
	ldr	r3, [pc, #0x320]
	adds	r3, r3, r6
	mov	sl, r3
	ldr	r0, [pc, #0x320]
	adds	r0, r6, r0
	str	r0, [sp, #0x14]
	ldr	r1, [pc, #0x31c]
	adds	r1, r6, r1
	str	r1, [sp, #0x18]
	ldr	r2, [pc, #0x31c]
	adds	r2, r6, r2
	str	r2, [sp, #0x1c]
	ldr	r3, [pc, #0x318]
	adds	r3, r6, r3
	str	r3, [sp, #0x24]
	ldr	r0, [pc, #0x318]
	adds	r0, r6, r0
	str	r0, [sp, #0x2c]
	ldr	r1, [pc, #0x314]
	adds	r1, r6, r1
	str	r1, [sp, #0x4c]
	ldr	r2, [pc, #0x314]
	adds	r2, r6, r2
	str	r2, [sp, #0x50]
	ldr	r3, [pc, #0x310]
	adds	r3, r6, r3
	str	r3, [sp, #0x54]
	ldr	r0, [pc, #0x310]
	adds	r0, r6, r0
	str	r0, [sp, #0x58]
	ldr	r1, [pc, #0x30c]
	adds	r1, r6, r1
	str	r1, [sp, #0x5c]
	ldr	r2, [pc, #0x30c]
	adds	r2, r6, r2
	str	r2, [sp, #0x60]
	ldr	r3, [pc, #0x308]
	adds	r3, r6, r3
	str	r3, [sp, #0x64]
	ldr	r0, [pc, #0x308]
	adds	r0, r6, r0
	str	r0, [sp, #0x68]
	ldr	r1, [pc, #0x304]
	adds	r1, r6, r1
	str	r1, [sp, #0x6c]
	ldr	r2, [pc, #0x304]
	adds	r2, r6, r2
	str	r2, [sp, #0x20]
	ldr	r3, [pc, #0x300]
	adds	r3, r6, r3
	str	r3, [sp, #0x28]
	ldr	r0, [pc, #0x300]
	adds	r0, r6, r0
	str	r0, [sp, #0x30]
	movs	r1, #0xab
	lsls	r1, r1, #4
	adds	r1, r6, r1
	str	r1, [sp, #0x34]
	ldr	r2, [pc, #0x2f4]
	adds	r2, r6, r2
	str	r2, [sp, #0x38]
	movs	r3, #0xac
	lsls	r3, r3, #4
	adds	r3, r6, r3
	str	r3, [sp, #0x3c]
	ldr	r0, [pc, #0x2ec]
	adds	r0, r6, r0
	str	r0, [sp, #0x40]
	ldr	r1, [pc, #0x2e8]
	adds	r1, r6, r1
	str	r1, [sp, #0x44]
	ldr	r2, [pc, #0x2e8]
	adds	r2, r6, r2
	str	r2, [sp, #0x48]
	movs	r3, #0
	mov	r8, r3
	movs	r7, #1
	rsbs	r7, r7, #0
.L080B3858:
	adds	r0, r4, #0
	bl	func_08007130
	mov	r0, r8
	str	r0, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	cmp	r5, r7
	bne	.L080B3858
	ldr	r1, [pc, #0x2cc]
	adds	r4, r6, r1
	movs	r5, #7
	movs	r2, #0
	mov	r8, r2
	movs	r7, #1
	rsbs	r7, r7, #0
.L080B3878:
	adds	r0, r4, #0
	bl	func_08007130
	mov	r3, r8
	str	r3, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	cmp	r5, r7
	bne	.L080B3878
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x2a8]
	bl	func_0805E410
	ldr	r4, [pc, #0x2a8]
	adds	r1, r6, r4
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x2a0]
	bl	func_0805E410
	movs	r2, #0xf0
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x290]
	bl	func_0805E410
	ldr	r3, [pc, #0x28c]
	adds	r1, r6, r3
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x284]
	bl	func_0805E410
	adds	r4, #0xc
	adds	r1, r6, r4
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x278]
	bl	func_0805E410
	ldr	r2, [pc, #0x274]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x26c]
	bl	func_0805E410
	movs	r3, #0xf2
	lsls	r3, r3, #3
	adds	r1, r6, r3
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x25c]
	bl	func_0805E410
	adds	r4, #0xc
	adds	r1, r6, r4
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x250]
	bl	func_0805E410
	movs	r2, #0xf3
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x240]
	bl	func_0805E410
	ldr	r3, [pc, #0x23c]
	adds	r1, r6, r3
	str	r0, [r1]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x224]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xc
	bl	func_08009308
	movs	r1, #0xf4
	lsls	r1, r1, #3
	adds	r0, r6, r1
	str	r4, [r0]
	ldr	r2, [pc, #0x214]
	adds	r1, r6, r2
	movs	r0, #1
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080B3968:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080B3968
	ldr	r3, [pc, #0x204]
	adds	r1, r6, r3
	movs	r0, #1
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080B397C:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080B397C
	ldr	r4, [pc, #0x1f4]
	adds	r1, r6, r4
	movs	r0, #4
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080B3990:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080B3990
	movs	r0, #0xf9
	lsls	r0, r0, #3
	adds	r1, r6, r0
	movs	r0, #4
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080B39A6:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080B39A6
	movs	r2, #4
	movs	r1, #0
	movs	r3, #1
	rsbs	r3, r3, #0
	ldr	r4, [pc, #0x1c8]
	adds	r0, r6, r4
.L080B39BA:
	str	r1, [r0]
	strh	r1, [r0, #4]
	str	r1, [r0, #8]
	strh	r1, [r0, #0xc]
	str	r1, [r0, #0x10]
	strh	r1, [r0, #0x14]
	str	r1, [r0, #0x18]
	strh	r1, [r0, #0x1c]
	adds	r0, #0x20
	subs	r2, #1
	cmp	r2, r3
	bne	.L080B39BA
	ldr	r0, [pc, #0x1b0]
	adds	r1, r6, r0
	movs	r0, #1
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080B39DE:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080B39DE
	ldr	r2, [pc, #0x1a0]
	adds	r1, r6, r2
	movs	r0, #1
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080B39F2:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080B39F2
	movs	r2, #1
	movs	r1, #0
	movs	r3, #1
	rsbs	r3, r3, #0
	ldr	r4, [pc, #0x188]
	adds	r0, r6, r4
.L080B3A06:
	str	r1, [r0]
	strh	r1, [r0, #4]
	str	r1, [r0, #8]
	strh	r1, [r0, #0xc]
	str	r1, [r0, #0x10]
	strh	r1, [r0, #0x14]
	str	r1, [r0, #0x18]
	strh	r1, [r0, #0x1c]
	adds	r0, #0x20
	subs	r2, #1
	cmp	r2, r3
	bne	.L080B3A06
	ldr	r0, [pc, #0x170]
	adds	r1, r6, r0
	movs	r0, #0
	str	r0, [r1]
	movs	r2, #0x8d
	lsls	r2, r2, #4
	adds	r1, r6, r2
	str	r0, [r1]
	ldr	r3, [pc, #0x164]
	adds	r1, r6, r3
	str	r0, [r1]
	strh	r0, [r1, #4]
	mov	r4, sl
	str	r0, [r4]
	strh	r0, [r4, #4]
	ldr	r1, [sp, #0x14]
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r2, [sp, #0x18]
	str	r0, [r2]
	strh	r0, [r2, #4]
	adds	r3, #0x20
	adds	r1, r6, r3
	str	r0, [r1]
	ldr	r4, [pc, #0x148]
	adds	r1, r6, r4
	str	r0, [r1]
	ldr	r2, [pc, #0x144]
	adds	r1, r6, r2
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r3, [sp, #0x1c]
	str	r0, [r3]
	strh	r0, [r3, #4]
	ldr	r4, [sp, #0x24]
	str	r0, [r4]
	strh	r0, [r4, #4]
	ldr	r1, [sp, #0x2c]
	str	r0, [r1]
	strh	r0, [r1, #4]
	adds	r2, #0x20
	adds	r1, r6, r2
	movs	r0, #1
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080B3A7A:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080B3A7A
	ldr	r3, [pc, #0x11c]
	adds	r1, r6, r3
	movs	r0, #1
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080B3A8E:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080B3A8E
	movs	r2, #1
	movs	r1, #0
	movs	r3, #1
	rsbs	r3, r3, #0
	ldr	r4, [pc, #0x104]
	adds	r0, r6, r4
.L080B3AA2:
	str	r1, [r0]
	strh	r1, [r0, #4]
	str	r1, [r0, #8]
	strh	r1, [r0, #0xc]
	str	r1, [r0, #0x10]
	strh	r1, [r0, #0x14]
	str	r1, [r0, #0x18]
	strh	r1, [r0, #0x1c]
	adds	r0, #0x20
	subs	r2, #1
	cmp	r2, r3
	bne	.L080B3AA2
	ldr	r0, [pc, #0xec]
	adds	r1, r6, r0
	movs	r0, #0
	b	.L080B3BAC
	.word	0x794C0000
	.word	0x0704080E
	.word	0x070C0000
	.word	0x07140000
	.word	0x071C0000
	.word	0x07240000
	.word	0x072C0000
	.word	0x08DC0000
	.word	0x08E40000
	.word	0x08EC0000
	.word	0x09040000
	.word	0x090C0000
	.word	0x09140000
	.word	0x097C0000
	.word	0x09840000
	.word	0x098C0000
	.word	0x09A40000
	.word	0x09AC0000
	.word	0x09B40000
	.word	0x09CC0000
	.word	0x09D40000
	.word	0x09DC0000
	.word	0x0A8C0000
	.word	0x0A940000
	.word	0x0A9C0000
	.word	0x0AB80000
	.word	0x0AD40000
	.word	0x0ADC0000
	.word	0x0AE40000
	.word	0x073C0000
	.word	0x1B840000
	.word	0x077C0831
	.word	0x3FAC0000
	.word	0x3678084C
	.word	0x0784084A
	.word	0xE2AC0000
	.word	0x1130084B
	.word	0x078C084C
	.word	0x7CA80000
	.word	0x3014084B
	.word	0xF5C8084C
	.word	0x6B4C084A
	.word	0x079C084C
	.word	0x4FC00000
	.word	0x07A4080E
	.word	0x07AC0000
	.word	0x07B40000
	.word	0x07DC0000
	.word	0x087C0000
	.word	0x08840000
	.word	0x088C0000
	.word	0x08CC0000
	.word	0x08D40000
	.word	0x08F80000
	.word	0x08FC0000
	.word	0x09240000
	.word	0x092C0000
	.word	0x096C0000
	.byte	0x00
	.byte	0x00
.L080B3BAC:
	str	r0, [r1]
	movs	r2, #0x97
	lsls	r2, r2, #4
	adds	r1, r6, r2
	str	r0, [r1]
	ldr	r3, [pc, #0x2ec]
	adds	r1, r6, r3
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r4, [sp, #0x4c]
	str	r0, [r4]
	strh	r0, [r4, #4]
	ldr	r1, [sp, #0x50]
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r2, [sp, #0x54]
	str	r0, [r2]
	strh	r0, [r2, #4]
	adds	r3, #0x20
	adds	r1, r6, r3
	str	r0, [r1]
	ldr	r4, [pc, #0x2d0]
	adds	r1, r6, r4
	str	r0, [r1]
	ldr	r2, [pc, #0x2cc]
	adds	r1, r6, r2
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r3, [sp, #0x58]
	str	r0, [r3]
	strh	r0, [r3, #4]
	ldr	r4, [sp, #0x5c]
	str	r0, [r4]
	strh	r0, [r4, #4]
	ldr	r1, [sp, #0x60]
	str	r0, [r1]
	strh	r0, [r1, #4]
	adds	r2, #0x20
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r3, #0x9c
	lsls	r3, r3, #4
	adds	r1, r6, r3
	str	r0, [r1]
	ldr	r4, [pc, #0x2a8]
	adds	r1, r6, r4
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r1, [sp, #0x64]
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r2, [sp, #0x68]
	str	r0, [r2]
	strh	r0, [r2, #4]
	ldr	r3, [sp, #0x6c]
	str	r0, [r3]
	strh	r0, [r3, #4]
	adds	r4, #0x20
	adds	r1, r6, r4
	str	r0, [r1]
	ldr	r0, [pc, #0x28c]
	adds	r1, r6, r0
	movs	r0, #1
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080B3C30:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080B3C30
	movs	r2, #1
	movs	r1, #0
	movs	r3, #1
	rsbs	r3, r3, #0
	movs	r4, #0x9f
	lsls	r4, r4, #4
	adds	r0, r6, r4
.L080B3C46:
	str	r1, [r0]
	strh	r1, [r0, #4]
	str	r1, [r0, #8]
	strh	r1, [r0, #0xc]
	str	r1, [r0, #0x10]
	strh	r1, [r0, #0x14]
	str	r1, [r0, #0x18]
	strh	r1, [r0, #0x1c]
	adds	r0, #0x20
	subs	r2, #1
	cmp	r2, r3
	bne	.L080B3C46
	movs	r0, #0xa3
	lsls	r0, r0, #4
	adds	r1, r6, r0
	movs	r0, #0
	str	r0, [r1]
	ldr	r2, [pc, #0x24c]
	adds	r1, r6, r2
	movs	r0, #1
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080B3C74:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080B3C74
	movs	r2, #1
	movs	r1, #0
	movs	r3, #1
	rsbs	r3, r3, #0
	ldr	r4, [pc, #0x234]
	adds	r0, r6, r4
.L080B3C88:
	str	r1, [r0]
	strh	r1, [r0, #4]
	str	r1, [r0, #8]
	strh	r1, [r0, #0xc]
	str	r1, [r0, #0x10]
	strh	r1, [r0, #0x14]
	str	r1, [r0, #0x18]
	strh	r1, [r0, #0x1c]
	adds	r0, #0x20
	subs	r2, #1
	cmp	r2, r3
	bne	.L080B3C88
	ldr	r0, [pc, #0x21c]
	adds	r1, r6, r0
	movs	r0, #0
	str	r0, [r1]
	movs	r2, #0xa8
	lsls	r2, r2, #4
	adds	r1, r6, r2
	str	r0, [r1]
	ldr	r3, [pc, #0x210]
	adds	r1, r6, r3
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r4, [sp, #0x20]
	str	r0, [r4]
	strh	r0, [r4, #4]
	ldr	r1, [sp, #0x28]
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r2, [sp, #0x30]
	str	r0, [r2]
	strh	r0, [r2, #4]
	adds	r3, #0x20
	adds	r1, r6, r3
	str	r0, [r1]
	ldr	r4, [pc, #0x1f4]
	adds	r1, r6, r4
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r1, [sp, #0x34]
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r2, [sp, #0x38]
	str	r0, [r2]
	strh	r0, [r2, #4]
	ldr	r3, [sp, #0x3c]
	str	r0, [r3]
	strh	r0, [r3, #4]
	adds	r4, #0x20
	adds	r1, r6, r4
	str	r0, [r1]
	ldr	r2, [pc, #0x1d8]
	adds	r1, r6, r2
	str	r0, [r1]
	strh	r0, [r1, #4]
	ldr	r3, [sp, #0x40]
	str	r0, [r3]
	strh	r0, [r3, #4]
	ldr	r4, [sp, #0x44]
	str	r0, [r4]
	strh	r0, [r4, #4]
	ldr	r1, [sp, #0x48]
	str	r0, [r1]
	strh	r0, [r1, #4]
	adds	r2, #0x20
	adds	r1, r6, r2
	movs	r0, #9
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080B3D16:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080B3D16
	ldr	r3, [pc, #0x1b0]
	adds	r5, r6, r3
	adds	r0, r5, #0
	bl	func_080B36C4
	movs	r4, #0xb3
	lsls	r4, r4, #4
	adds	r0, r6, r4
	movs	r1, #0
	strb	r1, [r0]
	ldr	r2, [pc, #0x1a0]
	adds	r0, r6, r2
	strb	r1, [r0]
	ldr	r3, [pc, #0x19c]
	adds	r1, r6, r3
	movs	r0, #0x5a
	strb	r0, [r1]
	adds	r4, #0x2a
	adds	r0, r6, r4
	movs	r2, #0x19
	strb	r2, [r0]
	ldr	r1, [pc, #0x190]
	adds	r0, r6, r1
	strb	r2, [r0]
	adds	r3, #3
	adds	r1, r6, r3
	movs	r0, #2
	strb	r0, [r1]
	adds	r4, #3
	adds	r1, r6, r4
	movs	r0, #0x10
	strb	r0, [r1]
	ldr	r1, [pc, #0x180]
	adds	r0, r6, r1
	strb	r2, [r0]
	adds	r3, #4
	adds	r0, r6, r3
	strh	r2, [r0]
	adds	r4, #5
	adds	r0, r6, r4
	strh	r2, [r0]
	ldr	r0, [pc, #0x170]
	adds	r1, r6, r0
	movs	r0, #0x22
	strh	r0, [r1]
	ldr	r1, [pc, #0x16c]
	adds	r0, r6, r1
	strh	r2, [r0]
	ldr	r2, [pc, #0x16c]
	adds	r1, r6, r2
	movs	r0, #0x24
	strh	r0, [r1]
	adds	r3, #0xa
	adds	r1, r6, r3
	movs	r0, #0x46
	strb	r0, [r1]
	adds	r4, #9
	adds	r1, r6, r4
	movs	r0, #0x14
	strb	r0, [r1]
	ldr	r1, [pc, #0x158]
	adds	r0, r6, r1
	movs	r2, #0x3c
	strb	r2, [r0]
	adds	r3, #3
	adds	r0, r6, r3
	movs	r1, #0x73
	strb	r1, [r0]
	adds	r4, #3
	adds	r0, r6, r4
	strb	r2, [r0]
	adds	r3, #2
	adds	r0, r6, r3
	strb	r1, [r0]
	adds	r4, #2
	adds	r0, r6, r4
	strb	r2, [r0]
	ldr	r2, [pc, #0x138]
	adds	r0, r6, r2
	strb	r1, [r0]
	adds	r3, #3
	adds	r4, r6, r3
	movs	r0, #0x2d
	strh	r0, [r4]
	ldr	r1, [pc, #0x130]
	adds	r0, r6, r1
	movs	r1, #0xb4
	strb	r1, [r0]
	adds	r3, #3
	adds	r2, r6, r3
	movs	r0, #0x78
	strb	r0, [r2]
	ldr	r2, [pc, #0x124]
	adds	r0, r6, r2
	strb	r1, [r0]
	adds	r3, #2
	adds	r0, r6, r3
	strb	r1, [r0]
	adds	r0, r5, #0
	mov	r1, sb
	bl	func_080D32E0
	mov	r0, sb
	ldrb	r1, [r0, #0x10]
	ldr	r2, [pc, #0x110]
	adds	r0, r6, r2
	strb	r1, [r0]
	mov	r3, sb
	ldrb	r1, [r3, #0x11]
	adds	r2, #1
	adds	r0, r6, r2
	strb	r1, [r0]
	ldrh	r0, [r4]
	lsls	r0, r0, #0x10
	movs	r1, #0xb4
	lsls	r1, r1, #1
	bl	func_080D0680
	strh	r0, [r4]
	ldr	r3, [pc, #0xf4]
	adds	r4, r6, r3
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xe4]
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r7, #0
	movs	r1, #0xe6
	lsls	r1, r1, #3
	adds	r5, r6, r1
.L080B3E3C:
	lsls	r4, r7, #3
	adds	r4, r4, r6
	ldr	r2, [pc, #0xc8]
	adds	r4, r4, r2
	ldr	r1, [r5]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r5]
	adds	r5, #8
	adds	r7, #1
	cmp	r7, #1
	ble	.L080B3E3C
	movs	r7, #0
	movs	r3, #0xe8
	lsls	r3, r3, #3
	adds	r5, r6, r3
.L080B3E64:
	lsls	r4, r7, #3
	adds	r4, r4, r6
	ldr	r0, [pc, #0xa4]
	adds	r4, r4, r0
	ldr	r1, [r5]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r5]
	adds	r5, #8
	adds	r7, #1
	cmp	r7, #7
	ble	.L080B3E64
	movs	r1, #0xe3
	lsls	r1, r1, #3
	adds	r0, r6, r1
	ldr	r0, [r0]
	movs	r1, #0
	bl	func_08050BDC
	adds	r0, r6, #0
	add	sp, #0x70
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000974
	.word	0x00000998
	.word	0x0000099C
	.word	0x000009C4
	.word	0x000009E8
	.word	0x00000A34
	.word	0x00000A3C
	.word	0x00000A7C
	.word	0x00000A84
	.word	0x00000AA8
	.word	0x00000ACC
	.word	0x00000B1C
	.word	0x00000B58
	.word	0x00000B59
	.word	0x00000B5B
	.word	0x00000B5E
	.word	0x00000B64
	.word	0x00000B66
	.word	0x00000B68
	.word	0x00000B6C
	.word	0x00000B71
	.word	0x00000B74
	.word	0x00000B76
	.word	0x00000B2C
	.word	0x0000071C
	.word	0x00000724
	.word	0x0000072C
	.word	0x0000073C
	.size func_080B36FC, .-func_080B36FC

@ ------------------------------------------------------------
@ func_080B3F14  @ ROM 0x0B3F14  (12 bytes, 6 ins)  [Stan: func_080B44E0 @ 080B44E0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B3F14
	.type func_080B3F14, %function
func_080B3F14:
	movs	r1, #0xb3
	lsls	r1, r1, #4
	adds	r0, r0, r1
	ldrb	r0, [r0]
	bx	lr
	movs	r0, r0
	.size func_080B3F14, .-func_080B3F14

@ ------------------------------------------------------------
@ func_080B3F20  @ ROM 0x0B3F20  (242 bytes, 103 ins)  [Stan: func_080B44EC @ 080B44EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B3F20
	.type func_080B3F20, %function
func_080B3F20:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	mov	r8, r0
	adds	r4, r1, #0
	adds	r0, r4, #0
	bl	func_080B4018
	adds	r0, r4, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	adds	r0, r4, #0
	bl	func_080B4024
	ldr	r1, [pc, #0x30]
	adds	r0, r4, r1
	movs	r1, #0x21
	bl	func_08008B74
	ldr	r1, [pc, #0x2c]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	add	r6, sp, #4
	add	r7, sp, #8
	cmp	r0, #0
	bne	.L080B3FBA
.L080B3F60:
	adds	r0, r4, #0
	bl	func_080087D0
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #1
	beq	.L080B3F92
	cmp	r0, #1
	bgt	.L080B3F88
	cmp	r0, #0
	beq	.L080B3FA2
	b	.L080B3FB0
	.word	0x07040000
	.word	0x0B320000
	.word	0x0B140000
	.byte	0x00
	.byte	0x00
.L080B3F88:
	cmp	r0, #2
	beq	.L080B3F9A
	cmp	r0, #3
	beq	.L080B3FAA
	b	.L080B3FB0
.L080B3F92:
	adds	r0, r4, #0
	bl	func_080B40D0
	b	.L080B3FB0
.L080B3F9A:
	adds	r0, r4, #0
	bl	func_080B707C
	b	.L080B3FB0
.L080B3FA2:
	adds	r0, r4, #0
	bl	func_080B5258
	b	.L080B3FB0
.L080B3FAA:
	adds	r0, r4, #0
	bl	func_080B82C0
.L080B3FB0:
	ldr	r1, [pc, #0x60]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080B3F60
.L080B3FBA:
	movs	r1, #0xf4
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	ldr	r0, [r0]
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	bge	.L080B3FE4
	movs	r0, #0xf4
	lsls	r0, r0, #3
	adds	r5, r4, r0
.L080B3FD2:
	adds	r0, r4, #0
	bl	func_080087D0
	ldr	r0, [r5]
	ldr	r0, [r0]
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	blt	.L080B3FD2
.L080B3FE4:
	movs	r0, #0
	str	r0, [sp, #4]
	str	r6, [sp, #8]
	str	r0, [r7, #4]
	str	r0, [r6]
	mov	r1, r8
	str	r0, [r1]
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080B4004
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080B4004:
	mov	r0, r8
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000B32
	.size func_080B3F20, .-func_080B3F20

@ ------------------------------------------------------------
@ func_080B4018  @ ROM 0x0B4018  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B4018
	.type func_080B4018, %function
func_080B4018:
	push	{lr}
	bl	func_0800872C
	pop	{r0}
	bx	r0
	.size func_080B4018, .-func_080B4018

@ ------------------------------------------------------------
@ func_080B4024  @ ROM 0x0B4024  (154 bytes, 71 ins)  [Stan: func_080B45F0 @ 080B45F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B4024
	.type func_080B4024, %function
func_080B4024:
	push	{r4, r5, r6, lr}
	mov	r6, sl
	mov	r5, sb
	mov	r4, r8
	push	{r4, r5, r6}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [pc, #0x8c]
	adds	r0, r4, r1
	movs	r1, #0
	strb	r1, [r0]
	ldr	r2, [pc, #0x88]
	adds	r0, r4, r2
	strb	r1, [r0]
	ldr	r3, [pc, #0x84]
	adds	r2, r4, r3
	adds	r3, #0x40
	adds	r0, r4, r3
	ldrb	r0, [r0]
	str	r0, [r2]
	ldr	r2, [pc, #0x7c]
	adds	r0, r4, r2
	str	r1, [r0]
	subs	r3, #0x1b
	adds	r0, r4, r3
	movs	r1, #0x16
	strb	r1, [r0]
	adds	r2, #0x2a
	adds	r0, r4, r2
	strb	r1, [r0]
	adds	r3, #2
	adds	r0, r4, r3
	strb	r1, [r0]
	movs	r1, #0xe3
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	mov	sl, r0
	adds	r0, r4, #0
	bl	func_080088E4
	mov	sb, r0
	adds	r0, r4, #0
	bl	func_08008928
	mov	r8, r0
	adds	r0, r4, #0
	bl	func_08008920
	adds	r6, r0, #0
	adds	r0, r4, #0
	bl	func_08008948
	adds	r5, r0, #0
	adds	r0, r4, #0
	bl	func_08008954
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r4, r4, r2
	str	r5, [sp]
	str	r0, [sp, #4]
	str	r4, [sp, #8]
	mov	r0, sl
	mov	r1, sb
	mov	r2, r8
	adds	r3, r6, #0
	bl	func_08050AC8
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00000B31
	.word	0x00000B32
	.word	0x00000B18
	.word	0x00000B14
	.size func_080B4024, .-func_080B4024

@ ------------------------------------------------------------
@ func_080B40D0  @ ROM 0x0B40D0  (3180 bytes, 1184 ins)  [Stan: func_080B469C @ 080B469C]
@   refs: 0x080B46B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B40D0
	.type func_080B40D0, %function
func_080B40D0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xb8
	adds	r7, r0, #0
	movs	r0, #0xe3
	lsls	r0, r0, #3
	adds	r4, r7, r0
	movs	r5, #0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080B40F6
	cmp	r0, #0
	beq	.L080B40F6
	movs	r1, #3
	bl	func_08050A98
.L080B40F6:
	str	r5, [r4]
	movs	r0, #4
	bl	func_080005D4
	adds	r5, r0, #0
	add	r0, sp, #0xc
	bl	func_08008364
	add	r4, sp, #0x10
	adds	r0, r4, #0
	bl	func_08007714
	movs	r0, #0
	str	r0, [sp]
	add	r1, sp, #0xc
	str	r1, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0
	movs	r2, #0xf
	movs	r3, #0
	bl	func_08050A4C
	movs	r2, #0xe3
	lsls	r2, r2, #3
	adds	r6, r7, r2
	adds	r5, r0, #0
	ldr	r0, [r6]
	cmp	r5, r0
	beq	.L080B413C
	cmp	r0, #0
	beq	.L080B413C
	movs	r1, #3
	bl	func_08050A98
.L080B413C:
	str	r5, [r6]
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	movs	r3, #0xe3
	lsls	r3, r3, #3
	adds	r0, r7, r3
	ldr	r0, [r0]
	movs	r1, #0
	bl	func_08050BDC
	add	r0, sp, #0xc
	bl	func_0800787C
	movs	r5, #0
	str	r5, [sp, #0x10]
	add	r6, sp, #0x14
	adds	r0, r6, #0
	bl	func_0800787C
	str	r5, [r6, #4]
	add	r4, sp, #0x1c
	mov	r8, r4
	mov	r0, r8
	bl	func_0800787C
	str	r5, [r4, #4]
	add	r4, sp, #0x24
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	add	r4, sp, #0x2c
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	ldr	r1, [sp, #0x10]
	add	r0, sp, #0xc
	bl	func_08007C30
	add	r0, sp, #0xc
	movs	r1, #3
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x10]
	add	r0, sp, #0xc
	bl	func_08007D54
	str	r0, [sp, #0x84]
	ldr	r1, [sp, #0x18]
	adds	r0, r6, #0
	bl	func_08007C30
	adds	r0, r6, #0
	movs	r1, #7
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x18]
	adds	r0, r6, #0
	bl	func_08007D54
	str	r0, [sp, #0x88]
	ldr	r1, [sp, #0x20]
	mov	r0, r8
	bl	func_08007C30
	mov	r0, r8
	movs	r1, #3
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x20]
	mov	r0, r8
	bl	func_08007D54
	str	r0, [sp, #0x8c]
	add	r0, sp, #0x34
	bl	func_08007130
	add	r0, sp, #0x34
	bl	func_08007374
	str	r0, [sp, #0x38]
	movs	r0, #0x79
	str	r0, [sp, #0x90]
	ldr	r1, [pc, #0x180]
	adds	r0, r7, r1
	strb	r5, [r0]
	ldr	r2, [pc, #0x17c]
	adds	r0, r7, r2
	strb	r5, [r0]
	ldr	r3, [pc, #0x17c]
	adds	r1, r7, r3
	movs	r0, #1
	strb	r0, [r1]
	ldr	r4, [pc, #0x178]
	adds	r0, r7, r4
	strb	r5, [r0]
	adds	r0, r7, #0
	bl	func_080B5004
	add	r0, sp, #0x3c
	bl	func_08007130
	ldr	r1, [sp, #0x38]
	add	r0, sp, #0x3c
	bl	func_08007464
	str	r0, [sp, #0x40]
	add	r4, sp, #0x3c
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_080BBCBC
	str	r5, [sp, #0x94]
	mov	r0, sp
	adds	r0, #0x44
	str	r0, [sp, #0x9c]
.L080B4238:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r2, [pc, #0x148]
	adds	r1, r7, r2
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r5, r0, #0
	ldr	r3, [sp, #0x94]
	lsls	r3, r3, #2
	mov	sb, r3
	adds	r4, r3, r7
	ldr	r0, [pc, #0x130]
	adds	r4, r4, r0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080B4266
	bl	func_08000608
.L080B4266:
	str	r5, [r4]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	mov	r1, sb
	adds	r5, r1, r7
	ldr	r2, [pc, #0x100]
	mov	sl, r2
	add	r5, sl
	ldr	r0, [r5]
	adds	r6, r1, r7
	cmp	r4, r0
	beq	.L080B429E
	bl	func_08000608
.L080B429E:
	str	r4, [r5]
	ldr	r3, [pc, #0xe8]
	adds	r3, r3, r6
	mov	r8, r3
	ldr	r0, [r3]
	movs	r1, #2
	bl	func_0805E5A4
	mov	r4, sl
	adds	r2, r6, r4
	ldr	r3, [r2]
	ldr	r5, [sp, #0x94]
	lsls	r1, r5, #6
	adds	r1, r7, r1
	adds	r0, r1, #0
	adds	r0, #0x8a
	ldrh	r0, [r0]
	lsrs	r0, r0, #8
	subs	r0, #9
	strh	r0, [r3]
	ldr	r3, [r2]
	adds	r1, #0x8c
	ldrh	r0, [r1]
	lsrs	r0, r0, #8
	subs	r0, #0x20
	strh	r0, [r3, #2]
	ldr	r0, [r2]
	ldr	r1, [sp, #0x8c]
	add	sb, r1
	mov	r3, sb
	strh	r3, [r0, #6]
	ldr	r4, [r2]
	ldr	r5, [pc, #0xb4]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	ldr	r0, [sp, #0x94]
	lsls	r6, r0, #5
	adds	r5, r6, r7
	ldr	r1, [pc, #0xa4]
	adds	r4, r5, r1
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x44
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x9c]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x9c]
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r3}
	stm	r4!, {r1, r3}
	adds	r0, r7, #0
	bl	func_08008918
	ldr	r2, [pc, #0x6c]
	adds	r5, r5, r2
	ldr	r1, [r5]
	movs	r3, #0
	str	r6, [sp, #0xa4]
	cmp	r1, #0
	beq	.L080B433C
	ldrh	r3, [r5, #4]
.L080B433C:
	adds	r6, r0, #0
	mov	r4, sb
	lsls	r2, r4, #5
	ldr	r5, [pc, #0x5c]
	adds	r2, r2, r5
	add	r0, sp, #0x3c
	bl	func_08008F14
	add	r0, sp, #0x3c
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B43A4
	cmp	r1, #0
	beq	.L080B4368
	adds	r0, r1, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4368:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r5, [sp, #0x94]
	adds	r5, #1
	str	r5, [sp, #0xa0]
	b	.L080B4474
	.word	0x0B330000
	.word	0x0B340000
	.word	0x0B3C0000
	.word	0x0B3B0000
	.word	0x07840000
	.word	0x091C0000
	.word	0x09240000
	.word	0x071C0000
	.word	0x092C0000
	.word	0x09340000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080B43A4:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x68]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x64]
	add	r1, sp, #0x68
	add	r0, sp, #0x64
	cmp	r4, #1
	bhs	.L080B43BC
	adds	r0, r1, #0
.L080B43BC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B43DA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B43DE
	mov	r0, sb
	bl	func_080D3378
	b	.L080B43DE
.L080B43DA:
	movs	r0, #0
	mov	sb, r0
.L080B43DE:
	adds	r5, r0, #0
	str	r5, [sp, #0xb4]
	ldr	r2, [r6]
	mov	ip, r5
	ldr	r0, [sp, #0x94]
	adds	r0, #1
	str	r0, [sp, #0xa0]
	cmp	r2, r8
	beq	.L080B440C
.L080B43F0:
	mov	r1, ip
	cmp	r1, #0
	beq	.L080B4402
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4402:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080B43F0
.L080B440C:
	mov	r5, ip
	ldr	r0, [sp, #0x68]
	cmp	r0, #1
	bne	.L080B4428
	cmp	r5, #0
	beq	.L080B4424
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4424:
	adds	r5, #0x10
	b	.L080B4450
.L080B4428:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080B444E
.L080B4430:
	cmp	r2, #0
	beq	.L080B4440
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4440:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080B4430
.L080B444E:
	adds	r5, r2, #0
.L080B4450:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B4460
.L080B445A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B445A
.L080B4460:
	cmp	r0, #0
	beq	.L080B4468
	bl	func_080CFAE4
.L080B4468:
	ldr	r0, [sp, #0xb4]
	add	r0, sb
	ldr	r1, [sp, #0xb4]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B4474:
	adds	r0, r7, #0
	bl	func_08008918
	mov	r8, r0
	ldr	r2, [sp, #0xa4]
	adds	r0, r2, r7
	ldr	r4, [pc, #0x54]
	adds	r0, r0, r4
	ldr	r5, [r0]
	ldr	r3, [pc, #0x54]
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0xa4]
	adds	r6, r0, r7
	adds	r6, r6, r4
	ldr	r0, [r6]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B44A2
	ldrh	r3, [r6, #4]
.L080B44A2:
	mov	r6, r8
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x38]
	adds	r2, r2, r1
	add	r0, sp, #0x3c
	adds	r1, r5, #0
	bl	func_08008F14
	add	r2, sp, #0x3c
	mov	sl, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B44E4
	cmp	r1, #0
	beq	.L080B44CE
	adds	r0, r1, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B44CE:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B45AC
	.word	0x093C0000
	.word	0x071C0000
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L080B44E4:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x70]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x6c]
	add	r1, sp, #0x70
	add	r0, sp, #0x6c
	cmp	r4, #1
	bhs	.L080B44FC
	adds	r0, r1, #0
.L080B44FC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B451A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B451E
	mov	r0, sb
	bl	func_080D3378
	b	.L080B451E
.L080B451A:
	movs	r0, #0
	mov	sb, r0
.L080B451E:
	adds	r5, r0, #0
	str	r5, [sp, #0xb4]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L080B4544
.L080B452A:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080B453A
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B453A:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080B452A
.L080B4544:
	mov	r5, ip
	ldr	r0, [sp, #0x70]
	cmp	r0, #1
	bne	.L080B4560
	cmp	r5, #0
	beq	.L080B455C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B455C:
	adds	r5, #0x10
	b	.L080B4588
.L080B4560:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080B4586
.L080B4568:
	cmp	r2, #0
	beq	.L080B4578
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4578:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080B4568
.L080B4586:
	adds	r5, r2, #0
.L080B4588:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B4598
.L080B4592:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B4592
.L080B4598:
	cmp	r0, #0
	beq	.L080B45A0
	bl	func_080CFAE4
.L080B45A0:
	ldr	r0, [sp, #0xb4]
	add	r0, sb
	ldr	r1, [sp, #0xb4]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B45AC:
	ldr	r2, [sp, #0xa0]
	str	r2, [sp, #0x94]
	cmp	r2, #1
	bhi	.L080B45B6
	b	.L080B4238
.L080B45B6:
	ldr	r3, [pc, #0x3c]
	adds	r4, r7, r3
	ldr	r5, [pc, #0x3c]
	adds	r3, r7, r5
	movs	r0, #0xb4
	lsls	r0, r0, #4
	adds	r2, r7, r0
	subs	r5, #8
	adds	r1, r7, r5
	movs	r0, #1
	str	r0, [r1]
	str	r0, [r2]
	str	r0, [r3]
	str	r0, [r4]
	ldr	r0, [pc, #0x28]
	adds	r2, r7, r0
	movs	r3, #0xb5
	lsls	r3, r3, #4
	adds	r1, r7, r3
	movs	r0, #0
	str	r0, [r1]
	str	r0, [r2]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x88]
	bl	func_080BA6D0
	movs	r4, #0
	str	r4, [sp, #0x98]
	subs	r5, #0x30
	b	.L080B4CC2
	.word	0x0B480000
	.word	0x0B4C0000
	.word	0x0B540000
	.byte	0x00
	.byte	0x00
.L080B4600:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	movs	r1, #0xf4
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r0, [r0]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080B4620
	b	.L080B4882
.L080B4620:
	ldr	r2, [pc, #0x1c]
	adds	r0, r7, r2
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080B4634
	ldr	r3, [pc, #0x18]
	adds	r0, r7, r3
	ldrb	r0, [r0]
	cmp	r0, #1
	bne	.L080B4648
.L080B4634:
	adds	r0, r7, #0
	ldr	r1, [sp, #0x90]
	bl	func_080B9CF8
	str	r0, [sp, #0x90]
	b	.L080B4882
	.word	0x00000B18
	.word	0x00000B33
.L080B4648:
	subs	r0, r1, #1
	cmp	r0, #1
	bls	.L080B4650
	b	.L080B4882
.L080B4650:
	movs	r5, #0xe3
	lsls	r5, r5, #3
	adds	r4, r7, r5
	ldr	r0, [r4]
	bl	func_08050AC0
	mov	sl, r0
	ldr	r4, [r4]
	mov	sb, r4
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
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bls	.L080B46A6
	b	.L080B4882
.L080B46A6:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080B46B4
	.word	0x080B46D0
	.word	0x080B4808
	.word	0x080B4808
	.word	0x080B46FA
	.word	0x080B4808
	.word	0x080B4808
	.word	0x080B4808
	.word	0x18F84B04
	.word	0x28007800
	.word	0x4C03D008
	.word	0x20021939
	.word	0xE0CE6008
	.word	0x00000B34
	.word	0x00000B14
	.word	0x00ED25E3
	.word	0x68001978
	.word	0xF9F8F79C
	.word	0x4650E0C3
	.word	0xDC042805
	.word	0xDA292804
	.word	0xD00A2801
	.word	0x4651E002
	.word	0xD03D2906
	.word	0x00D222E3
	.word	0x680018B8
	.word	0xF9F2F79C
	.word	0x4B06E074
	.word	0x680018F8
	.word	0xD10B2801
	.word	0x00E424E3
	.word	0x68001938
	.word	0xF79C4902
	.word	0xE067F9F1
	.word	0x00000B18
	.word	0x081074C0
	.word	0xD1612802
	.word	0x00ED25E3
	.word	0x68001978
	.word	0xF79C4901
	.word	0xE059F9E3
	.word	0x081074D8
	.word	0x18784908
	.word	0x2C007804
	.word	0x22E3D152
	.word	0x18B800D2
	.word	0x49056800
	.word	0x4B064A05
	.word	0x94019400
	.word	0xF79C9402
	.word	0xE045FA21
	.word	0x00000B34
	.word	0x0810752C
	.word	0x0810754C
	.word	0x0810755C
	.word	0x00DB23E3
	.word	0x682018FC
	.word	0xF9F2F79C
	.word	0xD0022801
	.word	0xD02F2802
	.word	0x4D05E032
	.word	0x68001978
	.word	0xD0112801
	.word	0xDC052801
	.word	0xD0062800
	.word	0x0000E018
	.word	0x00000B18
	.word	0xD00F2802
	.word	0x6820E012
	.word	0xF79C4901
	.word	0xE00DF9A7
	.word	0x0810756C
	.word	0x49026820
	.word	0xF9A0F79C
	.word	0x0000E006
	.word	0x08107588
	.word	0x49066820
	.word	0xF998F79C
	.word	0x00C921E3
	.word	0x68001878
	.word	0xF9B8F79C
	.word	0x92242200
	.word	0x0000E006
	.word	0x081075A4
	.word	0x18F94B61
	.word	0x70082001
	.word	0x2C779C24
	.word	0x3401DC01
	.word	0x9D249424
	.word	0xD1132D78
	.word	0x010020B5
	.word	0x20011839
	.word	0x217A6008
	.word	0x22E39124
	.word	0x18BC00D2
	.word	0xF79C6820
	.word	0x6820F99F
	.word	0xF79C4955
	.word	0x6820F96F
	.word	0xF992F79C
	.word	0x387A9824
	.word	0xD8022859
	.word	0x33019B24
	.word	0x9C249324
	.word	0xD1162CD4
	.word	0x012D25B5
	.word	0x25001978
	.word	0x20796005
	.word	0x21E39024
	.word	0x187C00C9
	.word	0xF79C6820
	.word	0x6820F981
	.word	0xF946F79C
	.word	0x18B84A44
	.word	0x4B457005
	.word	0x200118F9
	.byte	0x08
	.byte	0x70
.L080B4882:
	adds	r0, r7, #0
	ldr	r1, [sp, #0x88]
	bl	func_080BB320
	adds	r0, r7, #0
	bl	func_080B94F4
	movs	r4, #0
	mov	sl, r4
.L080B4894:
	mov	r5, sl
	lsls	r1, r5, #0x18
	lsrs	r1, r1, #0x18
	adds	r0, r7, #0
	ldr	r2, [sp, #0x84]
	bl	func_080B88F0
	lsls	r0, r5, #6
	adds	r3, r7, r0
	adds	r0, r3, #0
	adds	r0, #0xab
	ldrb	r0, [r0]
	adds	r5, #1
	str	r5, [sp, #0xa8]
	cmp	r0, #0
	bne	.L080B48B6
	b	.L080B4BDE
.L080B48B6:
	mov	r0, sl
	lsls	r4, r0, #2
	adds	r0, r4, r7
	ldr	r1, [pc, #0xd4]
	adds	r0, r0, r1
	ldr	r2, [r0]
	adds	r0, r3, #0
	adds	r0, #0x8a
	ldrh	r0, [r0]
	lsrs	r0, r0, #8
	subs	r0, #9
	strh	r0, [r2]
	adds	r0, r4, r7
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r3, #0
	adds	r0, #0x8c
	ldrh	r0, [r0]
	lsrs	r0, r0, #8
	subs	r0, #0x20
	strh	r0, [r1, #2]
	adds	r0, r4, r7
	ldr	r1, [pc, #0xb4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	str	r4, [sp, #0xac]
	mov	r2, sl
	lsls	r2, r2, #5
	str	r2, [sp, #0xb0]
	cmp	r0, #0
	blt	.L080B48FC
	b	.L080B4BAC
.L080B48FC:
	adds	r5, r2, r7
	ldr	r3, [pc, #0x9c]
	adds	r4, r5, r3
	ldr	r1, [sp, #0xac]
	adds	r0, r1, r7
	ldr	r2, [pc, #0x90]
	adds	r0, r0, r2
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x3c
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x3c
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r3}
	stm	r4!, {r1, r3}
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r2, [pc, #0x5c]
	adds	r5, r5, r2
	ldr	r0, [r5]
	adds	r1, r0, #0
	ldr	r3, [sp, #0xac]
	ldr	r0, [sp, #0x8c]
	adds	r2, r3, r0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B4958
	ldrh	r3, [r5, #4]
.L080B4958:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x44]
	adds	r2, r2, r4
	add	r0, sp, #0x3c
	bl	func_08008F14
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B49A8
	cmp	r1, #0
	beq	.L080B497E
	adds	r0, r1, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B497E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B4A78
	.word	0x0B330000
	.word	0x75BC0000
	.word	0x0B340810
	.word	0x09240000
	.word	0x091C0000
	.word	0x092C0000
	.word	0x09340000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080B49A8:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x78]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x74]
	add	r1, sp, #0x78
	add	r0, sp, #0x74
	cmp	r4, #1
	bhs	.L080B49C0
	adds	r0, r1, #0
.L080B49C0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B49DE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B49E2
	mov	r0, sb
	bl	func_080D3378
	b	.L080B49E2
.L080B49DE:
	movs	r0, #0
	mov	sb, r0
.L080B49E2:
	adds	r5, r0, #0
	str	r5, [sp, #0xb4]
	ldr	r2, [r6]
	mov	ip, r5
	mov	r4, sl
	adds	r4, #1
	str	r4, [sp, #0xa8]
	cmp	r2, r8
	beq	.L080B4A10
.L080B49F4:
	mov	r5, ip
	cmp	r5, #0
	beq	.L080B4A06
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4A06:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080B49F4
.L080B4A10:
	mov	r5, ip
	ldr	r0, [sp, #0x78]
	cmp	r0, #1
	bne	.L080B4A2C
	cmp	r5, #0
	beq	.L080B4A28
	adds	r0, r5, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4A28:
	adds	r5, #0x10
	b	.L080B4A54
.L080B4A2C:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080B4A52
.L080B4A34:
	cmp	r2, #0
	beq	.L080B4A44
	adds	r0, r2, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4A44:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080B4A34
.L080B4A52:
	adds	r5, r2, #0
.L080B4A54:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B4A64
.L080B4A5E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B4A5E
.L080B4A64:
	cmp	r0, #0
	beq	.L080B4A6C
	bl	func_080CFAE4
.L080B4A6C:
	ldr	r0, [sp, #0xb4]
	add	r0, sb
	ldr	r1, [sp, #0xb4]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B4A78:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r2, [sp, #0xb0]
	adds	r0, r2, r7
	ldr	r4, [pc, #0x50]
	adds	r0, r0, r4
	ldr	r5, [r0]
	ldr	r3, [pc, #0x50]
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0xb0]
	adds	r1, r0, r7
	adds	r1, r1, r4
	ldr	r0, [r1]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B4AA6
	ldrh	r3, [r1, #4]
.L080B4AA6:
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x34]
	adds	r2, r2, r1
	add	r0, sp, #0x3c
	adds	r1, r5, #0
	bl	func_08008F14
	add	r2, sp, #0x3c
	mov	sl, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B4AE4
	cmp	r1, #0
	beq	.L080B4AD0
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4AD0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B4BAC
	.word	0x0000093C
	.word	0x0000071C
	.word	0x05000200
.L080B4AE4:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x80]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x7c]
	add	r1, sp, #0x80
	add	r0, sp, #0x7c
	cmp	r4, #1
	bhs	.L080B4AFC
	adds	r0, r1, #0
.L080B4AFC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B4B1A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B4B1E
	mov	r0, sb
	bl	func_080D3378
	b	.L080B4B1E
.L080B4B1A:
	movs	r0, #0
	mov	sb, r0
.L080B4B1E:
	adds	r5, r0, #0
	str	r5, [sp, #0xb4]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L080B4B44
.L080B4B2A:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080B4B3A
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4B3A:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080B4B2A
.L080B4B44:
	mov	r5, ip
	ldr	r0, [sp, #0x80]
	cmp	r0, #1
	bne	.L080B4B60
	cmp	r5, #0
	beq	.L080B4B5C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4B5C:
	adds	r5, #0x10
	b	.L080B4B88
.L080B4B60:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080B4B86
.L080B4B68:
	cmp	r2, #0
	beq	.L080B4B78
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B4B78:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080B4B68
.L080B4B86:
	adds	r5, r2, #0
.L080B4B88:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B4B98
.L080B4B92:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B4B92
.L080B4B98:
	cmp	r0, #0
	beq	.L080B4BA0
	bl	func_080CFAE4
.L080B4BA0:
	ldr	r0, [sp, #0xb4]
	add	r0, sb
	ldr	r1, [sp, #0xb4]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B4BAC:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r6, r0, #0
	ldr	r2, [sp, #0xb0]
	adds	r0, r2, r7
	ldr	r1, [pc, #0x68]
	adds	r0, r0, r1
	ldr	r4, [r0]
	adds	r5, r2, r7
	adds	r5, r5, r1
	ldr	r0, [r5]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080B4BCC
	ldrh	r2, [r5, #4]
.L080B4BCC:
	ldr	r3, [sp, #0xac]
	adds	r0, r3, r7
	ldr	r5, [pc, #0x54]
	adds	r0, r0, r5
	ldr	r3, [r0]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_0805E6E0
.L080B4BDE:
	ldr	r0, [sp, #0xa8]
	mov	sl, r0
	cmp	r0, #1
	bgt	.L080B4BE8
	b	.L080B4894
.L080B4BE8:
	movs	r1, #0
	mov	sb, r1
	ldr	r2, [pc, #0x3c]
	adds	r5, r7, r2
	mov	r8, r1
.L080B4BF2:
	mov	r3, sb
	cmp	r3, #7
	bgt	.L080B4C38
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r0, [pc, #0x2c]
	adds	r3, r7, r0
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B4C10
	ldrh	r2, [r3, #4]
.L080B4C10:
	mov	r3, r8
	adds	r0, r3, r7
	ldr	r3, [pc, #0x1c]
	adds	r0, r0, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	b	.L080B4C82
	.word	0x092C0000
	.word	0x09240000
	.word	0xFE8A0000
	.word	0x0ACCFFFF
	.word	0x0AEC0000
	.byte	0x00
	.byte	0x00
.L080B4C38:
	mov	r4, r8
	adds	r0, r4, r7
	ldr	r6, [pc, #0xfc]
	adds	r0, r0, r6
	ldr	r1, [r0]
	ldrh	r0, [r5]
	lsrs	r0, r0, #8
	strh	r0, [r1]
	adds	r0, r4, r7
	adds	r0, r0, r6
	ldr	r1, [r0]
	ldrh	r0, [r5, #2]
	lsrs	r0, r0, #8
	strh	r0, [r1, #2]
	adds	r0, r4, r7
	adds	r0, r0, r6
	ldr	r1, [r0]
	ldrb	r0, [r5, #0xb]
	strh	r0, [r1, #8]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r1, [pc, #0xd8]
	adds	r0, r7, r1
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B4C74
	ldrh	r2, [r0, #4]
.L080B4C74:
	mov	r3, r8
	adds	r0, r3, r7
	adds	r0, r0, r6
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080B4C82:
	adds	r5, #0x40
	movs	r4, #4
	add	r8, r4
	movs	r0, #1
	add	sb, r0
	mov	r1, sb
	cmp	r1, #9
	ble	.L080B4BF2
	ldr	r2, [sp, #0x98]
	cmp	r2, #0
	bne	.L080B4CC0
	movs	r3, #0xf4
	lsls	r3, r3, #3
	adds	r4, r7, r3
	ldr	r0, [r4]
	ldr	r1, [pc, #0xa0]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [r4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r4, #1
	str	r4, [sp, #0x98]
.L080B4CC0:
	ldr	r5, [pc, #0x84]
.L080B4CC2:
	adds	r0, r7, r5
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080B4CCC
	b	.L080B4600
.L080B4CCC:
	ldr	r1, [sp, #0x38]
	add	r0, sp, #0x34
	bl	func_080073E8
	add	r0, sp, #0x34
	movs	r1, #2
	bl	func_0800718C
	ldr	r1, [sp, #0x30]
	add	r0, sp, #0x2c
	bl	func_08007C30
	add	r0, sp, #0x2c
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x28]
	add	r0, sp, #0x24
	bl	func_08007C30
	add	r0, sp, #0x24
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x20]
	add	r0, sp, #0x1c
	bl	func_08007C30
	add	r0, sp, #0x1c
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x18]
	add	r0, sp, #0x14
	bl	func_08007C30
	add	r0, sp, #0x14
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x10]
	add	r0, sp, #0xc
	bl	func_08007C30
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_080079F0
	add	sp, #0xb8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000AEC
	.word	0x00000AA8
	.word	0x00000889
	.word	0x00000B14
	.size func_080B40D0, .-func_080B40D0

@ ------------------------------------------------------------
@ func_080B4D4C  @ ROM 0x0B4D4C  (690 bytes, 26 ins)  [Stan: func_080B5318 @ 080B5318]
@   refs: 0x080B4D78
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B4D4C
	.type func_080B4D4C, %function
func_080B4D4C:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	ldr	r0, [pc, #0x1c]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	cmp	r0, #6
	bls	.L080B4D5C
	b	.L080B4FF8
.L080B4D5C:
	subs	r0, #1
	cmp	r0, #5
	bls	.L080B4D64
	b	.L080B4FEE
.L080B4D64:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00000B3C
	.word	0x080B4D78
	.word	0x080B4D90
	.word	0x080B4DA8
	.word	0x080B4DE0
	.word	0x080B4E74
	.word	0x080B4EDE
	.word	0x080B4F98
	.word	0x011222B4
	.word	0x200018A1
	.word	0x48026008
	.word	0x20011821
	.word	0x0000E124
	.word	0x00000B44
	.word	0x66E12100
	.word	0x67602002
	.word	0x18A04A09
	.word	0x1C207001
	.word	0x70013088
	.word	0x010921B4
	.word	0x21011860
	.word	0x32096001
	.word	0x600118A0
	.word	0x18604903
	.word	0xF75321CC
	.word	0xE10AFEDD
	.word	0x00000B3B
	.word	0x0000070C
	.word	0x18A54A12
	.word	0x2E01782E
	.word	0x4911D10E
	.word	0x21A61860
	.word	0xFEC0F753
	.word	0x01122292
	.word	0x680018A0
	.word	0xF7A92102
	.word	0x1C20FBD1
	.word	0x700630EB
	.word	0x283B7828
	.word	0x20B4D812
	.word	0x18210100
	.word	0x60082002
	.word	0x31881C21
	.word	0x30017808
	.word	0x20057008
	.word	0x312466E0
	.word	0xE0DF2003
	.word	0x00000B3B
	.word	0x0000070C
	.word	0xD81328B3
	.word	0x011222B4
	.word	0x200118A1
	.word	0x66E06008
	.word	0x31AC1C21
	.word	0x49046008
	.word	0x88001860
	.word	0x31CF1C21
	.word	0x391B7008
	.word	0xE0C72002
	.word	0x00000B64
	.word	0x31EB1C21
	.word	0x70082000
	.word	0x393F66E0
	.word	0x20B46008
	.word	0xE0BC7028
	.word	0x18A04A12
	.word	0xF75321CC
	.word	0x4911FE89
	.word	0x21001860
	.word	0x1C207001
	.word	0x70013088
	.word	0x31AC1C21
	.word	0x60082002
	.word	0x30B41C20
	.word	0x60052501
	.word	0x67602003
	.word	0x308A1C20
	.word	0x30028801
	.word	0x1C208802
	.word	0xFFF4F003
	.word	0x1C201C01
	.word	0x60013084
	.word	0xDD052900
	.word	0xE09666E5
	.word	0x0000070C
	.word	0x00000B3B
	.word	0xD0002900
	.word	0x66E1E08F
	.word	0x00D222E3
	.word	0x680018A0
	.word	0xFE4AF79B
	.word	0x1C20E087
	.word	0x270230AC
	.word	0x30086007
	.word	0x60062601
	.word	0x1825480C
	.word	0x28017828
	.word	0x490BD104
	.word	0x21A61860
	.word	0xFE3AF753
	.word	0x283B7828
	.word	0x22B4D810
	.word	0x18A00112
	.word	0x1C216007
	.word	0x78083188
	.word	0x70083001
	.word	0x66E02005
	.word	0x0000E00E
	.word	0x00000B3B
	.word	0x0000070C
	.word	0xD80528B3
	.word	0x21B466E6
	.word	0x18600109
	.word	0xE0016006
	.word	0x702820B4
	.word	0x36841C26
	.word	0x28006830
	.word	0x1C20DB53
	.word	0x8801308A
	.word	0x358C1C25
	.word	0x1C20882A
	.word	0xFFA0F003
	.word	0x28006030
	.word	0x22E3DA47
	.word	0x18A000D2
	.word	0xF79B6800
	.word	0x480AFE03
	.word	0x22001821
	.word	0x700820B4
	.word	0x882866E2
	.word	0x28090AC0
	.word	0x1C21D803
	.word	0x20023195
	.word	0x21C07008
	.word	0x1C080089
	.word	0x1880882A
	.word	0xE02C8028
	.word	0x00000B3B
	.word	0x30881C20
	.word	0x70012100
	.word	0x18A04A17
	.word	0x1C217001
	.word	0x20013195
	.word	0x23007008
	.word	0x190020B4
	.word	0x27024684
	.word	0x01F626F0
	.word	0x019222E8
	.word	0x308A1C20
	.word	0x25C03929
	.word	0x600F016D
	.word	0x80428006
	.word	0x30401952
	.word	0x33013140
	.word	0xD9F62B01
	.word	0x21022000
	.word	0x46616761
	.word	0x22B46008
	.word	0x18A10112
	.byte	0x08
	.byte	0x60
.L080B4FEE:
	ldr	r0, [pc, #0x10]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
.L080B4FF8:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000B3B
	.size func_080B4D4C, .-func_080B4D4C

@ ------------------------------------------------------------
@ func_080B5004  @ ROM 0x0B5004  (358 bytes, 154 ins)  [Stan: func_080B55D0 @ 080B55D0]
@   refs: 0x08481160, 0x084832F8, 0x0848339C, 0x084B2738, 0x084B28A4, 0x084B29B4, 0x084B3714
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B5004
	.type func_080B5004, %function
func_080B5004:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	ldr	r4, [pc, #0x15c]
	add	sp, r4
	adds	r7, r0, #0
	bl	func_0800872C
	ldr	r0, [pc, #0x158]
	add	r1, sp, #0xc
	bl	func_080D07E4
	ldr	r0, [pc, #0x154]
	add	r0, sp, r0
	mov	r8, r0
	ldr	r6, [pc, #0x150]
	ldr	r4, [pc, #0x154]
	add	r4, sp, r4
	movs	r5, #0x1f
.L080B502C:
	adds	r0, r4, #0
	adds	r1, r6, #0
	movs	r2, #0x40
	bl	func_08008E6C
	adds	r6, #0x40
	adds	r4, #0x78
	subs	r5, #1
	cmp	r5, #0
	bge	.L080B502C
	ldr	r0, [pc, #0x13c]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	ldr	r0, [pc, #0x138]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	ldr	r0, [pc, #0x130]
	ldr	r1, [pc, #0x134]
	bl	func_080D07E4
	ldr	r0, [pc, #0x130]
	ldr	r1, [pc, #0x134]
	bl	func_080D07E4
	ldr	r0, [pc, #0x130]
	ldr	r1, [pc, #0x134]
	bl	func_080D07E4
	ldr	r0, [pc, #0x130]
	ldr	r1, [pc, #0x134]
	movs	r2, #0x80
	lsls	r2, r2, #2
	bl	func_08008E6C
	adds	r0, r7, #0
	bl	func_08008920
	ldr	r4, [pc, #0xf4]
	add	r4, sp, r4
	movs	r2, #0xfa
	lsls	r2, r2, #5
	adds	r1, r2, #0
	strh	r1, [r4]
	mov	r2, r8
	ldrh	r1, [r2]
	strh	r1, [r0]
	adds	r0, r7, #0
	bl	func_08008920
	ldr	r2, [pc, #0x110]
	adds	r1, r2, #0
	strh	r1, [r4]
	mov	r2, r8
	ldrh	r1, [r2]
	strh	r1, [r0, #0xa]
	adds	r0, r7, #0
	bl	func_08008920
	ldr	r2, [pc, #0x100]
	adds	r1, r2, #0
	strh	r1, [r4]
	mov	r2, r8
	ldrh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r7, #0
	bl	func_08008920
	ldr	r2, [pc, #0xf4]
	adds	r1, r2, #0
	strh	r1, [r4]
	mov	r2, r8
	ldrh	r1, [r2]
	strh	r1, [r0, #0xe]
	ldr	r1, [pc, #0xec]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	adds	r0, r7, #0
	bl	func_08008920
	movs	r6, #0xb8
	strh	r6, [r4]
	mov	r2, r8
	ldrh	r1, [r2]
	strh	r1, [r0, #0x14]
	adds	r0, r7, #0
	bl	func_08008920
	movs	r5, #0xe0
	strh	r5, [r4]
	mov	r2, r8
	ldrh	r1, [r2]
	strh	r1, [r0, #0x16]
	adds	r0, r7, #0
	bl	func_08008920
	strh	r6, [r4]
	mov	r2, r8
	ldrh	r1, [r2]
	strh	r1, [r0, #0x1c]
	adds	r0, r7, #0
	bl	func_08008920
	strh	r5, [r4]
	mov	r2, r8
	ldrh	r1, [r2]
	strh	r1, [r0, #0x1e]
	adds	r0, r7, #0
	bl	func_080B51BC
	movs	r1, #0xe3
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r0, [r0]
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
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	ldr	r3, [pc, #0x5c]
	add	sp, r3
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFDFF0
	.word	0x0848339C
	.word	0x0000200C
	.word	0x0600F000
	.word	0x00000896
	.word	0x08481160
	.word	0x084832F8
	.word	0x084B2738
	.word	0x0600E800
	.word	0x084B28A4
	.word	0x0600F800
	.word	0x084B29B4
	.word	0x06004000
	.word	0x084B3714
	.word	0x050000E0
	.word	0x00001F45
	.word	0x00001E43
	.word	0x00001D46
	.word	0x0600BFE0
	.word	0x00002010
	.size func_080B5004, .-func_080B5004

@ ------------------------------------------------------------
@ func_080B51BC  @ ROM 0x0B51BC  (152 bytes, 74 ins)  [Stan: func_080B5788 @ 080B5788]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B51BC
	.type func_080B51BC, %function
func_080B51BC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r4, r0, #0
	movs	r5, #0
	movs	r0, #0
	mov	sl, r0
	ldr	r1, [pc, #0x84]
	adds	r1, r1, r4
	mov	r8, r1
	movs	r7, #1
	mov	ip, r7
	adds	r2, r4, #0
	adds	r2, #0x8c
	movs	r6, #0xe8
	lsls	r6, r6, #6
	adds	r3, r4, #0
	adds	r3, #0x8a
	movs	r0, #0xf0
	lsls	r0, r0, #7
	mov	sb, r0
.L080B51EA:
	lsls	r1, r5, #6
	mov	r7, sb
	strh	r7, [r3]
	strh	r6, [r2]
	mov	r7, r8
	ldrb	r0, [r7]
	strb	r0, [r2, #3]
	mov	r0, ip
	strb	r0, [r2, #0x11]
	strb	r0, [r2, #9]
	adds	r0, r4, #0
	adds	r0, #0x6c
	adds	r0, r0, r1
	movs	r7, #2
	str	r7, [r0]
	adds	r0, r4, #0
	adds	r0, #0x70
	adds	r0, r0, r1
	str	r7, [r0]
	mov	r0, sl
	strb	r0, [r2, #0x1f]
	adds	r2, #0x40
	movs	r1, #0xc0
	lsls	r1, r1, #5
	adds	r6, r6, r1
	adds	r3, #0x40
	adds	r5, #1
	cmp	r5, #1
	ble	.L080B51EA
	movs	r0, #3
	str	r0, [r4, #0x74]
	str	r0, [r4, #0x78]
	adds	r0, r4, #0
	adds	r0, #0xb4
	movs	r1, #1
	str	r1, [r0]
	adds	r0, #4
	str	r1, [r0]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_080B8828
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_080B8828
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000B5E
	.size func_080B51BC, .-func_080B51BC

@ ------------------------------------------------------------
@ func_080B5258  @ ROM 0x0B5258  (6454 bytes, 2916 ins)  [Stan: func_080B5824 @ 080B5824]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B5258
	.type func_080B5258, %function
func_080B5258:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1a4
	str	r0, [sp, #0x138]
	add	r5, sp, #0x30
	adds	r0, r5, #0
	bl	func_0800787C
	movs	r4, #0
	str	r4, [r5, #4]
	add	r6, sp, #0x38
	adds	r0, r6, #0
	bl	func_0800787C
	str	r4, [r6, #4]
	add	r0, sp, #0x40
	mov	r8, r0
	bl	func_0800787C
	mov	r1, r8
	str	r4, [r1, #4]
	add	r2, sp, #0x48
	mov	sb, r2
	mov	r0, sb
	bl	func_0800787C
	mov	r3, sb
	str	r4, [r3, #4]
	add	r7, sp, #0x50
	mov	sl, r7
	mov	r0, sl
	bl	func_0800787C
	str	r4, [r7, #4]
	add	r7, sp, #0x58
	adds	r0, r7, #0
	bl	func_0800787C
	str	r4, [r7, #4]
	ldr	r1, [sp, #0x34]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #6
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x34]
	adds	r0, r5, #0
	bl	func_08007D54
	str	r0, [sp, #0x13c]
	ldr	r1, [sp, #0x3c]
	adds	r0, r6, #0
	bl	func_08007C30
	adds	r0, r6, #0
	movs	r1, #5
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x3c]
	adds	r0, r6, #0
	bl	func_08007D54
	str	r0, [sp, #0x140]
	ldr	r1, [sp, #0x44]
	mov	r0, r8
	bl	func_08007C30
	mov	r0, r8
	movs	r1, #8
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x44]
	mov	r0, r8
	bl	func_08007D54
	str	r0, [sp, #0x144]
	ldr	r1, [sp, #0x4c]
	mov	r0, sb
	bl	func_08007C30
	mov	r0, sb
	movs	r1, #3
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x4c]
	mov	r0, sb
	bl	func_08007D54
	str	r0, [sp, #0x148]
	ldr	r1, [sp, #0x54]
	mov	r0, sl
	bl	func_08007C30
	mov	r0, sl
	movs	r1, #7
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x54]
	mov	r0, sl
	bl	func_08007D54
	str	r0, [sp, #0x14c]
	ldr	r1, [sp, #0x5c]
	adds	r0, r7, #0
	bl	func_08007C30
	adds	r0, r7, #0
	movs	r1, #6
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x5c]
	adds	r0, r7, #0
	bl	func_08007D54
	str	r0, [sp, #0x150]
	ldr	r0, [sp, #0x138]
	bl	func_080B6FB0
	ldr	r0, [sp, #0x138]
	ldr	r1, [sp, #0x13c]
	bl	func_080B6B98
	mov	r0, sp
	adds	r0, #0x60
	str	r0, [sp, #0x180]
	mov	r1, sp
	adds	r1, #0x80
	str	r1, [sp, #0x184]
	mov	r2, sp
	adds	r2, #0x88
	str	r2, [sp, #0x188]
	mov	r3, sp
	adds	r3, #0xa0
	str	r3, [sp, #0x164]
	mov	r4, sp
	adds	r4, #0xb0
	str	r4, [sp, #0x16c]
	mov	r4, sp
	movs	r5, #5
	mov	sb, r5
.L080B5386:
	movs	r0, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_08008EC0
	adds	r4, #8
	movs	r7, #1
	rsbs	r7, r7, #0
	add	sb, r7
	mov	r0, sb
	cmp	r0, #0
	bge	.L080B5386
	movs	r1, #0
	mov	sb, r1
	ldr	r2, [sp, #0x140]
	lsls	r2, r2, #5
	mov	sl, r2
	ldr	r3, [sp, #0x144]
	lsls	r3, r3, #5
	str	r3, [sp, #0x17c]
	ldr	r4, [sp, #0x144]
	adds	r4, #0x6e
	str	r4, [sp, #0x168]
	ldr	r5, [sp, #0x144]
	adds	r5, #0xdc
	str	r5, [sp, #0x170]
	movs	r7, #0x3f
	mov	r8, r7
	mov	r4, sp
	movs	r6, #0x58
	movs	r5, #0x38
.L080B53C4:
	mov	r0, sb
	lsls	r3, r0, #3
	ldrb	r1, [r4, #3]
	mov	r0, r8
	ands	r0, r1
	movs	r1, #0x80
	orrs	r0, r1
	strb	r0, [r4, #3]
	ldrb	r0, [r4, #1]
	mov	r2, r8
	ands	r2, r0
	movs	r0, #0x40
	orrs	r2, r0
	ldrb	r1, [r4, #5]
	movs	r0, #0xf
	ands	r0, r1
	strb	r0, [r4, #5]
	ldr	r1, [sp, #0x13c]
	adds	r3, r3, r1
	ldr	r7, [pc, #0x40]
	adds	r0, r7, #0
	ands	r3, r0
	ldrh	r0, [r4, #4]
	ldr	r7, [pc, #0x3c]
	adds	r1, r7, #0
	ands	r0, r1
	orrs	r0, r3
	strh	r0, [r4, #4]
	movs	r0, #0x10
	orrs	r2, r0
	strb	r2, [r4, #1]
	mov	r0, sb
	cmp	r0, #2
	bgt	.L080B543C
	ldr	r0, [sp, #0x138]
	adds	r0, #0x9e
	bl	func_080D3330
	lsrs	r0, r0, #1
	lsls	r0, r0, #3
	subs	r0, r5, r0
	ldr	r2, [pc, #0x1c]
	adds	r1, r2, #0
	ands	r0, r1
	ldrh	r1, [r4, #2]
	ldr	r3, [pc, #0x18]
	ands	r1, r3
	orrs	r1, r0
	strh	r1, [r4, #2]
	movs	r0, #0x30
	b	.L080B545C
	.word	0x03FF0000
	.word	0xFC000000
	.word	0x01FFFFFF
	.word	0xFE000000
	.byte	0xFF
	.byte	0xFF
.L080B543C:
	ldr	r0, [sp, #0x138]
	adds	r0, #0xde
	bl	func_080D3330
	lsrs	r0, r0, #1
	lsls	r0, r0, #3
	subs	r0, r6, r0
	ldr	r7, [pc, #0x134]
	adds	r1, r7, #0
	ands	r0, r1
	ldrh	r1, [r4, #2]
	ldr	r2, [pc, #0x130]
	ands	r1, r2
	orrs	r1, r0
	strh	r1, [r4, #2]
	movs	r0, #0x88
.L080B545C:
	strb	r0, [r4]
	adds	r4, #8
	adds	r6, #0x20
	adds	r5, #0x20
	movs	r3, #1
	add	sb, r3
	mov	r7, sb
	cmp	r7, #5
	ble	.L080B53C4
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r2, [sp, #0x138]
	movs	r3, #0xf1
	lsls	r3, r3, #3
	adds	r1, r2, r3
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	ldr	r5, [sp, #0x138]
	ldr	r7, [pc, #0xf8]
	adds	r6, r5, r7
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080B549A
	bl	func_08000608
.L080B549A:
	str	r4, [r6]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	ldr	r0, [sp, #0x138]
	movs	r1, #0x97
	lsls	r1, r1, #4
	adds	r5, r0, r1
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080B54CE
	bl	func_08000608
.L080B54CE:
	str	r4, [r5]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x138]
	ldr	r3, [pc, #0xb4]
	adds	r1, r2, r3
	ldr	r1, [r1]
	bl	func_0805E5A4
	ldr	r1, [r5]
	movs	r0, #0x60
	strh	r0, [r1]
	ldr	r1, [r5]
	movs	r0, #8
	strh	r0, [r1, #2]
	ldr	r0, [r5]
	add	r4, sp, #0x140
	ldrh	r4, [r4]
	strh	r4, [r0, #6]
	ldr	r0, [r5]
	movs	r1, #1
	movs	r7, #1
	mov	r8, r7
	mov	r2, r8
	strh	r2, [r0, #4]
	ldr	r0, [r5]
	strb	r1, [r0, #0x18]
	ldr	r3, [sp, #0x138]
	ldr	r5, [pc, #0x88]
	adds	r4, r3, r5
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x60
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x180]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x180]
	ldm	r0!, {r1, r2, r7}
	stm	r4!, {r1, r2, r7}
	ldm	r0!, {r3, r5, r7}
	stm	r4!, {r3, r5, r7}
	ldm	r0!, {r1, r2}
	stm	r4!, {r1, r2}
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	ldr	r3, [sp, #0x138]
	ldr	r4, [pc, #0x50]
	adds	r2, r3, r4
	ldr	r1, [r2]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B554E
	ldrh	r3, [r2, #4]
.L080B554E:
	adds	r6, r0, #0
	ldr	r2, [pc, #0x44]
	add	r2, sl
	ldr	r0, [sp, #0x180]
	bl	func_08008F14
	ldr	r5, [sp, #0x180]
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B559C
	cmp	r1, #0
	beq	.L080B5576
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5576:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B5668
	.word	0x01FF0000
	.word	0xFE000000
	.word	0x096CFFFF
	.word	0x0B180000
	.word	0x09740000
	.word	0x097C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080B559C:
	str	r1, [sp, #0x19c]
	add	r1, sp, #0xd4
	mov	r4, r8
	str	r4, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x19c]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xd0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080B55BA
	mov	r0, sl
.L080B55BA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B55D8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B55DC
	mov	r0, r8
	bl	func_080D3378
	b	.L080B55DC
.L080B55D8:
	movs	r0, #0
	mov	r8, r0
.L080B55DC:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x19c]
	cmp	r2, r7
	beq	.L080B5604
.L080B55EA:
	cmp	r3, #0
	beq	.L080B55FA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B55FA:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080B55EA
.L080B5604:
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080B5622
	cmp	r5, #0
	beq	.L080B561E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B561E:
	adds	r5, #0x10
	b	.L080B5644
.L080B5622:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B5642
.L080B562A:
	cmp	r2, #0
	beq	.L080B563A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B563A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B562A
.L080B5642:
	adds	r5, r2, #0
.L080B5644:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B5654
.L080B564E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B564E
.L080B5654:
	cmp	r0, #0
	beq	.L080B565C
	bl	func_080CFAE4
.L080B565C:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B5668:
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r3, [sp, #0x138]
	ldr	r5, [pc, #0x3c]
	adds	r2, r3, r5
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B5682
	ldrh	r3, [r2, #4]
.L080B5682:
	adds	r6, r4, #0
	add	r0, sp, #0x60
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	ldr	r7, [sp, #0x180]
	mov	sb, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B56B8
	cmp	r1, #0
	beq	.L080B56A8
	adds	r0, r1, #0
	adds	r1, r7, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B56A8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B5784
	.word	0x00000984
	.word	0x05000220
.L080B56B8:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0xdc
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x19c]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xd8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080B56D6
	mov	r0, sl
.L080B56D6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B56F4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B56F8
	mov	r0, r8
	bl	func_080D3378
	b	.L080B56F8
.L080B56F4:
	movs	r0, #0
	mov	r8, r0
.L080B56F8:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x19c]
	cmp	r2, r7
	beq	.L080B5720
.L080B5706:
	cmp	r3, #0
	beq	.L080B5716
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5716:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080B5706
.L080B5720:
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080B573E
	cmp	r5, #0
	beq	.L080B573A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B573A:
	adds	r5, #0x10
	b	.L080B5760
.L080B573E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B575E
.L080B5746:
	cmp	r2, #0
	beq	.L080B5756
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5756:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B5746
.L080B575E:
	adds	r5, r2, #0
.L080B5760:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B5770
.L080B576A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B576A
.L080B5770:
	cmp	r0, #0
	beq	.L080B5778
	bl	func_080CFAE4
.L080B5778:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B5784:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r2, [sp, #0x138]
	ldr	r3, [pc, #0xf8]
	adds	r1, r2, r3
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	ldr	r5, [sp, #0x138]
	ldr	r7, [pc, #0xe8]
	adds	r6, r5, r7
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080B57AE
	bl	func_08000608
.L080B57AE:
	str	r4, [r6]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	ldr	r0, [sp, #0x138]
	ldr	r1, [pc, #0xbc]
	adds	r5, r0, r1
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080B57E0
	bl	func_08000608
.L080B57E0:
	str	r4, [r5]
	ldr	r0, [r6]
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r1, [r5]
	movs	r0, #0x10
	strh	r0, [r1]
	ldr	r1, [r5]
	movs	r0, #0x4a
	strh	r0, [r1, #2]
	ldr	r0, [r5]
	add	r2, sp, #0x144
	ldrh	r2, [r2]
	strh	r2, [r0, #6]
	ldr	r1, [r5]
	movs	r0, #2
	strh	r0, [r1, #4]
	ldr	r0, [r5]
	movs	r5, #1
	strb	r5, [r0, #0x18]
	ldr	r3, [sp, #0x138]
	ldr	r7, [pc, #0x84]
	adds	r4, r3, r7
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x60
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x180]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x180]
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r2, r7}
	stm	r4!, {r1, r2, r7}
	ldm	r0!, {r3, r7}
	stm	r4!, {r3, r7}
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	ldr	r1, [sp, #0x138]
	ldr	r3, [pc, #0x4c]
	adds	r2, r1, r3
	ldr	r1, [r2]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B5856
	ldrh	r3, [r2, #4]
.L080B5856:
	adds	r6, r0, #0
	ldr	r4, [sp, #0x17c]
	ldr	r7, [pc, #0x40]
	adds	r2, r4, r7
	ldr	r0, [sp, #0x180]
	bl	func_08008F14
	ldr	r0, [sp, #0x180]
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B58A0
	cmp	r1, #0
	beq	.L080B5880
	adds	r0, r1, #0
	ldr	r1, [sp, #0x180]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5880:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B596A
	.word	0x0000078C
	.word	0x00000994
	.word	0x00000998
	.word	0x0000099C
	.word	0x000009A4
	.word	0x06010000
.L080B58A0:
	str	r1, [sp, #0x19c]
	add	r1, sp, #0xe4
	str	r5, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x19c]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xe0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080B58BC
	mov	r0, sl
.L080B58BC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B58DA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B58DE
	mov	r0, r8
	bl	func_080D3378
	b	.L080B58DE
.L080B58DA:
	movs	r0, #0
	mov	r8, r0
.L080B58DE:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x19c]
	cmp	r2, r7
	beq	.L080B5906
.L080B58EC:
	cmp	r3, #0
	beq	.L080B58FC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B58FC:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080B58EC
.L080B5906:
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080B5924
	cmp	r5, #0
	beq	.L080B5920
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5920:
	adds	r5, #0x10
	b	.L080B5946
.L080B5924:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B5944
.L080B592C:
	cmp	r2, #0
	beq	.L080B593C
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B593C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B592C
.L080B5944:
	adds	r5, r2, #0
.L080B5946:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B5956
.L080B5950:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B5950
.L080B5956:
	cmp	r0, #0
	beq	.L080B595E
	bl	func_080CFAE4
.L080B595E:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B596A:
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r3, [sp, #0x138]
	ldr	r5, [pc, #0x3c]
	adds	r2, r3, r5
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B5984
	ldrh	r3, [r2, #4]
.L080B5984:
	adds	r6, r4, #0
	add	r0, sp, #0x60
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	ldr	r7, [sp, #0x180]
	mov	sb, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B59BC
	cmp	r1, #0
	beq	.L080B59AA
	adds	r0, r1, #0
	adds	r1, r7, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B59AA:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B5A88
	.word	0x09AC0000
	.word	0x02400000
	.byte	0x00
	.byte	0x05
.L080B59BC:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r1, sp, #0xec
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x19c]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xe8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080B59DA
	mov	r0, sl
.L080B59DA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B59F8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B59FC
	mov	r0, r8
	bl	func_080D3378
	b	.L080B59FC
.L080B59F8:
	movs	r0, #0
	mov	r8, r0
.L080B59FC:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x19c]
	cmp	r2, r7
	beq	.L080B5A24
.L080B5A0A:
	cmp	r3, #0
	beq	.L080B5A1A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5A1A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080B5A0A
.L080B5A24:
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080B5A42
	cmp	r5, #0
	beq	.L080B5A3E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5A3E:
	adds	r5, #0x10
	b	.L080B5A64
.L080B5A42:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B5A62
.L080B5A4A:
	cmp	r2, #0
	beq	.L080B5A5A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5A5A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B5A4A
.L080B5A62:
	adds	r5, r2, #0
.L080B5A64:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B5A74
.L080B5A6E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B5A6E
.L080B5A74:
	cmp	r0, #0
	beq	.L080B5A7C
	bl	func_080CFAE4
.L080B5A7C:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B5A88:
	movs	r1, #0
	movs	r0, #0
	ldr	r2, [sp, #0x180]
	strh	r0, [r2, #8]
	str	r0, [r2, #0xc]
	strb	r1, [r2, #0x10]
	strb	r1, [r2, #0x11]
	str	r0, [r2, #0x14]
	movs	r0, #0x90
	strh	r0, [r2]
	movs	r0, #0x26
	strh	r0, [r2, #2]
	add	r3, sp, #0x168
	ldrh	r3, [r3]
	strh	r3, [r2, #6]
	movs	r0, #3
	strh	r0, [r2, #4]
	movs	r4, #1
	strb	r4, [r2, #0x18]
	ldr	r5, [sp, #0x138]
	movs	r7, #0xf2
	lsls	r7, r7, #3
	adds	r0, r5, r7
	ldr	r1, [r0]
	ldr	r2, [r1]
	ldr	r0, [sp, #0x184]
	ldr	r3, [r2, #0x10]
	movs	r2, #0
	bl	func_080D30D0
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	adds	r2, r0, #0
	ldr	r1, [sp, #0x188]
	ldr	r0, [r1]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B5ADC
	ldr	r5, [sp, #0x188]
	ldrh	r3, [r5, #4]
.L080B5ADC:
	adds	r6, r2, #0
	ldr	r7, [sp, #0x17c]
	ldr	r0, [pc, #0x2c]
	adds	r2, r7, r0
	add	r0, sp, #0xa0
	bl	func_08008F14
	ldr	r1, [sp, #0x164]
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B5B14
	cmp	r1, #0
	beq	.L080B5B06
	adds	r0, r1, #0
	ldr	r1, [sp, #0x164]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5B06:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B5BDE
	.word	0x0DC00000
	.byte	0x01
	.byte	0x06
.L080B5B14:
	str	r1, [sp, #0x19c]
	add	r1, sp, #0xf4
	str	r4, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x19c]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xf0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080B5B30
	mov	r0, sl
.L080B5B30:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B5B4E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B5B52
	mov	r0, r8
	bl	func_080D3378
	b	.L080B5B52
.L080B5B4E:
	movs	r0, #0
	mov	r8, r0
.L080B5B52:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x19c]
	cmp	r2, r7
	beq	.L080B5B7A
.L080B5B60:
	cmp	r3, #0
	beq	.L080B5B70
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5B70:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080B5B60
.L080B5B7A:
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080B5B98
	cmp	r5, #0
	beq	.L080B5B94
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5B94:
	adds	r5, #0x10
	b	.L080B5BBA
.L080B5B98:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B5BB8
.L080B5BA0:
	cmp	r2, #0
	beq	.L080B5BB0
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5BB0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B5BA0
.L080B5BB8:
	adds	r5, r2, #0
.L080B5BBA:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B5BCA
.L080B5BC4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B5BC4
.L080B5BCA:
	cmp	r0, #0
	beq	.L080B5BD2
	bl	func_080CFAE4
.L080B5BD2:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B5BDE:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r2, [sp, #0x138]
	movs	r3, #0xf2
	lsls	r3, r3, #3
	adds	r1, r2, r3
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	ldr	r5, [sp, #0x138]
	ldr	r7, [pc, #0xf4]
	adds	r6, r5, r7
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080B5C0A
	bl	func_08000608
.L080B5C0A:
	str	r4, [r6]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	ldr	r0, [sp, #0x138]
	movs	r1, #0x9c
	lsls	r1, r1, #4
	adds	r5, r0, r1
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080B5C3E
	bl	func_08000608
.L080B5C3E:
	str	r4, [r5]
	ldr	r0, [r6]
	ldr	r3, [sp, #0x138]
	ldr	r4, [pc, #0xb0]
	adds	r2, r3, r4
	ldr	r7, [pc, #0xb0]
	adds	r1, r3, r7
	ldr	r2, [r2]
	adds	r1, r1, r2
	ldrb	r1, [r1]
	bl	func_0805E5A4
	ldr	r1, [r5]
	movs	r0, #0x90
	strh	r0, [r1]
	ldr	r1, [r5]
	movs	r0, #0x26
	strh	r0, [r1, #2]
	ldr	r0, [r5]
	add	r1, sp, #0x170
	ldrh	r1, [r1]
	strh	r1, [r0, #6]
	ldr	r1, [r5]
	movs	r0, #3
	strh	r0, [r1, #4]
	ldr	r0, [r5]
	movs	r5, #1
	strb	r5, [r0, #0x18]
	ldr	r2, [sp, #0x138]
	ldr	r3, [pc, #0x84]
	adds	r4, r2, r3
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xb0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x16c]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x16c]
	ldm	r0!, {r1, r2, r7}
	stm	r4!, {r1, r2, r7}
	ldm	r0!, {r1, r3, r7}
	stm	r4!, {r1, r3, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	ldr	r4, [sp, #0x138]
	ldr	r7, [pc, #0x4c]
	adds	r2, r4, r7
	ldr	r1, [r2]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B5CC2
	ldrh	r3, [r2, #4]
.L080B5CC2:
	adds	r6, r0, #0
	ldr	r0, [sp, #0x17c]
	ldr	r4, [pc, #0x40]
	adds	r2, r0, r4
	add	r0, sp, #0xa0
	bl	func_08008F14
	ldr	r7, [sp, #0x164]
	mov	sb, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B5D0C
	cmp	r1, #0
	beq	.L080B5CEC
	adds	r0, r1, #0
	adds	r1, r7, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5CEC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B5DD6
	.word	0x000009BC
	.word	0x00000B18
	.word	0x00000B3D
	.word	0x000009C4
	.word	0x000009CC
	.word	0x06011B80
.L080B5D0C:
	str	r1, [sp, #0x19c]
	add	r1, sp, #0xfc
	str	r5, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x19c]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xf8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080B5D28
	mov	r0, sl
.L080B5D28:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B5D46
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B5D4A
	mov	r0, r8
	bl	func_080D3378
	b	.L080B5D4A
.L080B5D46:
	movs	r0, #0
	mov	r8, r0
.L080B5D4A:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x19c]
	cmp	r2, r7
	beq	.L080B5D72
.L080B5D58:
	cmp	r3, #0
	beq	.L080B5D68
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5D68:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080B5D58
.L080B5D72:
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080B5D90
	cmp	r5, #0
	beq	.L080B5D8C
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5D8C:
	adds	r5, #0x10
	b	.L080B5DB2
.L080B5D90:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B5DB0
.L080B5D98:
	cmp	r2, #0
	beq	.L080B5DA8
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5DA8:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B5D98
.L080B5DB0:
	adds	r5, r2, #0
.L080B5DB2:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B5DC2
.L080B5DBC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B5DBC
.L080B5DC2:
	cmp	r0, #0
	beq	.L080B5DCA
	bl	func_080CFAE4
.L080B5DCA:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B5DD6:
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r3, [sp, #0x138]
	ldr	r5, [pc, #0x3c]
	adds	r2, r3, r5
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B5DF0
	ldrh	r3, [r2, #4]
.L080B5DF0:
	adds	r6, r4, #0
	add	r0, sp, #0xa0
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	ldr	r7, [sp, #0x164]
	mov	sb, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B5E28
	cmp	r1, #0
	beq	.L080B5E16
	adds	r0, r1, #0
	adds	r1, r7, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5E16:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B5EF2
	.word	0x09D40000
	.word	0x02600000
	.byte	0x00
	.byte	0x05
.L080B5E28:
	mov	sl, r1
	movs	r0, #1
	add	r1, sp, #0x104
	str	r0, [r1]
	ldr	r0, [r6]
	mov	r5, sl
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x100
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x100
	cmp	r4, r0
	bhs	.L080B5E48
	adds	r1, r2, #0
.L080B5E48:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B5E66
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B5E6A
	mov	r0, r8
	bl	func_080D3378
	b	.L080B5E6A
.L080B5E66:
	movs	r0, #0
	mov	r8, r0
.L080B5E6A:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080B5E8E
.L080B5E76:
	cmp	r3, #0
	beq	.L080B5E86
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5E86:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080B5E76
.L080B5E8E:
	adds	r5, r3, #0
	add	r0, sp, #0x104
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080B5EAC
	cmp	r5, #0
	beq	.L080B5EA8
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5EA8:
	adds	r5, #0x10
	b	.L080B5ECE
.L080B5EAC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B5ECC
.L080B5EB4:
	cmp	r2, #0
	beq	.L080B5EC4
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B5EC4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B5EB4
.L080B5ECC:
	adds	r5, r2, #0
.L080B5ECE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B5EDE
.L080B5ED8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B5ED8
.L080B5EDE:
	cmp	r0, #0
	beq	.L080B5EE6
	bl	func_080CFAE4
.L080B5EE6:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B5EF2:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r2, [sp, #0x138]
	ldr	r3, [pc, #0x124]
	adds	r1, r2, r3
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	ldr	r7, [sp, #0x138]
	ldr	r0, [pc, #0x114]
	adds	r5, r7, r0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080B5F1C
	bl	func_08000608
.L080B5F1C:
	str	r4, [r5]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_0805E5A4
	movs	r1, #0
	mov	sb, r1
	movs	r3, #0x9f
	lsls	r3, r3, #4
	ldr	r2, [sp, #0x138]
	adds	r3, r2, r3
	str	r3, [sp, #0x18c]
	movs	r4, #0
	str	r4, [sp, #0x190]
	ldr	r5, [pc, #0xec]
	adds	r5, r2, r5
	str	r5, [sp, #0x194]
	ldr	r7, [sp, #0x148]
	str	r7, [sp, #0x198]
.L080B5F42:
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	movs	r1, #0
	str	r1, [r4, #0xc]
	strb	r0, [r4, #0x10]
	strb	r0, [r4, #0x11]
	str	r1, [r4, #0x14]
	strb	r0, [r4, #0x18]
	ldr	r2, [sp, #0x194]
	ldr	r0, [r2]
	cmp	r4, r0
	beq	.L080B5F6E
	bl	func_08000608
.L080B5F6E:
	ldr	r3, [sp, #0x194]
	str	r4, [r3]
	movs	r0, #0x9e
	mov	r5, sb
	muls	r5, r0, r5
	adds	r0, r5, #0
	adds	r0, #0x28
	strh	r0, [r4]
	movs	r0, #0xe
	strh	r0, [r4, #2]
	add	r7, sp, #0x198
	ldrh	r7, [r7]
	strh	r7, [r4, #6]
	movs	r0, #4
	strh	r0, [r4, #4]
	movs	r5, #1
	strb	r5, [r4, #0x18]
	mov	r0, sb
	cmp	r0, #0
	bne	.L080B5FA0
	ldr	r1, [sp, #0x138]
	ldr	r2, [pc, #0x8c]
	adds	r0, r1, r2
	ldr	r0, [r0]
	strb	r5, [r0, #0x10]
.L080B5FA0:
	ldr	r3, [sp, #0x138]
	ldr	r4, [pc, #0x80]
	adds	r0, r3, r4
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xa0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x164]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r1, [sp, #0x18c]
	ldr	r0, [sp, #0x164]
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r4, r7}
	stm	r1!, {r2, r4, r7}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	ldr	r7, [sp, #0x18c]
	ldr	r1, [r7, #8]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B5FEA
	ldrh	r3, [r7, #0xc]
.L080B5FEA:
	adds	r6, r0, #0
	ldr	r0, [sp, #0x198]
	lsls	r2, r0, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	ldr	r0, [sp, #0x164]
	bl	func_08008F14
	ldr	r7, [sp, #0x164]
	mov	sl, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B6030
	cmp	r1, #0
	beq	.L080B6016
	adds	r0, r1, #0
	adds	r1, r7, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6016:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B60F8
	.word	0x07940000
	.word	0x09E40000
	.word	0x09E80000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080B6030:
	str	r1, [sp, #0x19c]
	add	r2, sp, #0x10c
	str	r5, [r2]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x19c]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x108
	str	r4, [r0]
	ldr	r1, [r2]
	cmp	r4, r1
	bhs	.L080B604A
	adds	r0, r2, #0
.L080B604A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B6068
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B606C
	mov	r0, r8
	bl	func_080D3378
	b	.L080B606C
.L080B6068:
	movs	r0, #0
	mov	r8, r0
.L080B606C:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x19c]
	cmp	r2, r7
	beq	.L080B6094
.L080B607A:
	cmp	r3, #0
	beq	.L080B608A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B608A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080B607A
.L080B6094:
	adds	r5, r3, #0
	add	r0, sp, #0x10c
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080B60B2
	cmp	r5, #0
	beq	.L080B60AE
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B60AE:
	adds	r5, #0x10
	b	.L080B60D4
.L080B60B2:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B60D2
.L080B60BA:
	cmp	r2, #0
	beq	.L080B60CA
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B60CA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B60BA
.L080B60D2:
	adds	r5, r2, #0
.L080B60D4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B60E4
.L080B60DE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B60DE
.L080B60E4:
	cmp	r0, #0
	beq	.L080B60EC
	bl	func_080CFAE4
.L080B60EC:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B60F8:
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r1, [sp, #0x190]
	ldr	r2, [sp, #0x138]
	adds	r0, r1, r2
	movs	r1, #0xa0
	lsls	r1, r1, #4
	adds	r0, r0, r1
	ldr	r4, [r0]
	ldr	r3, [sp, #0x190]
	adds	r2, r3, r2
	adds	r2, r2, r1
	ldr	r0, [r2]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B611E
	ldrh	r3, [r2, #4]
.L080B611E:
	adds	r6, r5, #0
	add	r0, sp, #0xa0
	adds	r1, r4, #0
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	ldr	r4, [sp, #0x164]
	mov	sl, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B6154
	cmp	r1, #0
	beq	.L080B6146
	adds	r0, r1, #0
	adds	r1, r4, #0
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6146:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B621E
	.word	0x02800000
	.byte	0x00
	.byte	0x05
.L080B6154:
	str	r1, [sp, #0x19c]
	movs	r0, #1
	add	r2, sp, #0x114
	str	r0, [r2]
	ldr	r0, [r6]
	ldr	r3, [sp, #0x19c]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x110
	str	r4, [r0]
	ldr	r1, [r2]
	cmp	r4, r1
	bhs	.L080B6170
	adds	r0, r2, #0
.L080B6170:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B618E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B6192
	mov	r0, r8
	bl	func_080D3378
	b	.L080B6192
.L080B618E:
	movs	r0, #0
	mov	r8, r0
.L080B6192:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x19c]
	cmp	r2, r4
	beq	.L080B61BA
.L080B61A0:
	cmp	r3, #0
	beq	.L080B61B0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B61B0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x19c]
	cmp	r2, r5
	bne	.L080B61A0
.L080B61BA:
	adds	r5, r3, #0
	add	r0, sp, #0x114
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080B61D8
	cmp	r5, #0
	beq	.L080B61D4
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B61D4:
	adds	r5, #0x10
	b	.L080B61FA
.L080B61D8:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B61F8
.L080B61E0:
	cmp	r2, #0
	beq	.L080B61F0
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B61F0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B61E0
.L080B61F8:
	adds	r5, r2, #0
.L080B61FA:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B620A
.L080B6204:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B6204
.L080B620A:
	cmp	r0, #0
	beq	.L080B6212
	bl	func_080CFAE4
.L080B6212:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B621E:
	ldr	r2, [sp, #0x18c]
	adds	r2, #0x20
	str	r2, [sp, #0x18c]
	ldr	r3, [sp, #0x190]
	adds	r3, #0x20
	str	r3, [sp, #0x190]
	ldr	r4, [sp, #0x194]
	adds	r4, #4
	str	r4, [sp, #0x194]
	ldr	r5, [sp, #0x198]
	adds	r5, #4
	str	r5, [sp, #0x198]
	movs	r7, #1
	add	sb, r7
	mov	r0, sb
	cmp	r0, #1
	bgt	.L080B6242
	b	.L080B5F42
.L080B6242:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r2, [sp, #0x138]
	movs	r3, #0xf3
	lsls	r3, r3, #3
	adds	r1, r2, r3
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	ldr	r7, [sp, #0x138]
	movs	r0, #0xa3
	lsls	r0, r0, #4
	adds	r5, r7, r0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080B6270
	bl	func_08000608
.L080B6270:
	str	r4, [r5]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r1, [r5]
	movs	r0, #0x90
	strh	r0, [r1, #0x10]
	movs	r1, #0
	mov	sb, r1
	movs	r2, #0
	mov	r8, r2
	movs	r5, #0
	ldr	r3, [sp, #0x138]
	ldr	r4, [pc, #0x150]
	adds	r6, r3, r4
	movs	r7, #0
.L080B6292:
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	strh	r5, [r4]
	strh	r5, [r4, #2]
	strh	r5, [r4, #4]
	strh	r5, [r4, #6]
	strh	r5, [r4, #8]
	str	r5, [r4, #0xc]
	mov	r0, r8
	strb	r0, [r4, #0x10]
	strb	r0, [r4, #0x11]
	str	r5, [r4, #0x14]
	strb	r0, [r4, #0x18]
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080B62BA
	bl	func_08000608
.L080B62BA:
	stm	r6!, {r4}
	mov	r1, sb
	lsls	r0, r1, #7
	adds	r0, #0x10
	strh	r0, [r4]
	movs	r0, #0x4a
	subs	r0, r0, r7
	strh	r0, [r4, #2]
	add	r2, sp, #0x14c
	ldrh	r2, [r2]
	strh	r2, [r4, #6]
	movs	r0, #5
	strh	r0, [r4, #4]
	movs	r3, #1
	mov	sl, r3
	mov	r0, sl
	strb	r0, [r4, #0x18]
	adds	r7, #0x24
	add	sb, r3
	mov	r1, sb
	cmp	r1, #1
	ble	.L080B6292
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r2, [sp, #0x138]
	ldr	r3, [pc, #0xf4]
	adds	r1, r2, r3
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	ldr	r7, [sp, #0x138]
	ldr	r0, [pc, #0xe4]
	adds	r5, r7, r0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080B6310
	bl	func_08000608
.L080B6310:
	str	r4, [r5]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_0805E5A4
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	ldr	r1, [sp, #0x138]
	movs	r2, #0xa8
	lsls	r2, r2, #4
	adds	r5, r1, r2
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080B634C
	bl	func_08000608
.L080B634C:
	str	r4, [r5]
	movs	r0, #0x60
	strh	r0, [r4]
	movs	r0, #0x48
	strh	r0, [r4, #2]
	add	r3, sp, #0x150
	ldrh	r3, [r3]
	strh	r3, [r4, #6]
	movs	r0, #6
	strh	r0, [r4, #4]
	mov	r5, sl
	strb	r5, [r4, #0x18]
	movs	r7, #1
	str	r7, [sp, #0x154]
	movs	r0, #0
	str	r0, [sp, #0x158]
	ldr	r1, [sp, #0x138]
	ldr	r2, [pc, #0x7c]
	adds	r0, r1, r2
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080B637A
	b	.L080B6B1E
.L080B637A:
	movs	r3, #0xf4
	lsls	r3, r3, #3
	adds	r3, r1, r3
	str	r3, [sp, #0x15c]
.L080B6382:
	ldr	r0, [sp, #0x138]
	bl	func_080087D0
	ldr	r0, [sp, #0x138]
	bl	func_080088C0
	ldr	r0, [sp, #0x138]
	bl	func_080088DC
	adds	r4, r0, #0
	ldr	r5, [sp, #0x154]
	cmp	r5, #0
	beq	.L080B63C0
	ldr	r7, [sp, #0x15c]
	ldr	r0, [r7]
	adds	r0, #0xc
	ldr	r1, [pc, #0x4c]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	ldr	r0, [sp, #0x138]
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [r7]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r0, #0
	str	r0, [sp, #0x154]
.L080B63C0:
	ldr	r1, [sp, #0x158]
	cmp	r1, #0
	beq	.L080B63F4
	ldr	r2, [sp, #0x15c]
	ldr	r0, [r2]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080B6430
	ldr	r3, [sp, #0x138]
	ldr	r4, [pc, #0x14]
	adds	r0, r3, r4
	movs	r5, #1
	str	r5, [r0]
	b	.L080B6430
	.word	0x00000A34
	.word	0x0000079C
	.word	0x00000A7C
	.word	0x00000B14
	.word	0x00000889
.L080B63F4:
	movs	r7, #1
	ands	r4, r7
	cmp	r4, #0
	beq	.L080B6430
	ldr	r0, [sp, #0x138]
	movs	r1, #0xf4
	lsls	r1, r1, #3
	adds	r4, r0, r1
	ldr	r2, [r4]
	ldr	r1, [r2]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080B6430
	movs	r3, #1
	str	r3, [sp, #0x158]
	adds	r0, r2, #0
	adds	r0, #0xc
	ldr	r1, [pc, #0x1e4]
	movs	r2, #1
	bl	func_08009380
	ldr	r0, [sp, #0x138]
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [r4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
.L080B6430:
	mov	r4, sp
	movs	r5, #5
	mov	sb, r5
.L080B6436:
	ldr	r0, [sp, #0x138]
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L080B6456
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r1, [r4]
	str	r1, [r0]
	ldrh	r1, [r4, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L080B6456:
	adds	r4, #8
	movs	r7, #1
	rsbs	r7, r7, #0
	add	sb, r7
	mov	r0, sb
	cmp	r0, #0
	bge	.L080B6436
	ldr	r0, [sp, #0x138]
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r1, [sp, #0x138]
	ldr	r2, [pc, #0x194]
	adds	r0, r1, r2
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B647C
	ldrh	r2, [r0, #4]
.L080B647C:
	ldr	r3, [sp, #0x138]
	movs	r5, #0x97
	lsls	r5, r5, #4
	adds	r0, r3, r5
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	ldr	r0, [sp, #0x138]
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r7, [sp, #0x138]
	ldr	r1, [pc, #0x170]
	adds	r0, r7, r1
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B64A4
	ldrh	r2, [r0, #4]
.L080B64A4:
	ldr	r3, [sp, #0x138]
	ldr	r5, [pc, #0x164]
	adds	r0, r3, r5
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	ldr	r7, [sp, #0x138]
	ldr	r0, [pc, #0x158]
	adds	r1, r7, r0
	ldr	r2, [pc, #0x158]
	adds	r0, r7, r2
	ldr	r1, [r1]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080B64EC
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r3, [pc, #0x148]
	adds	r0, r7, r3
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B64DC
	ldrh	r2, [r0, #4]
.L080B64DC:
	ldr	r5, [sp, #0x138]
	movs	r7, #0x9c
	lsls	r7, r7, #4
	adds	r0, r5, r7
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080B64EC:
	ldr	r0, [sp, #0x138]
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r1, [sp, #0x184]
	ldr	r0, [r1]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B6504
	ldr	r4, [sp, #0x184]
	ldrh	r2, [r4, #4]
.L080B6504:
	adds	r0, r3, #0
	ldr	r3, [sp, #0x180]
	bl	func_0805E6E0
	movs	r5, #0
	mov	sb, r5
	ldr	r7, [sp, #0x138]
	movs	r0, #0x9f
	lsls	r0, r0, #4
	adds	r4, r7, r0
.L080B6518:
	ldr	r0, [sp, #0x138]
	bl	func_08008928
	adds	r5, r0, #0
	ldr	r0, [r4]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B652C
	ldrh	r2, [r4, #4]
.L080B652C:
	mov	r3, sb
	lsls	r0, r3, #2
	ldr	r7, [sp, #0x138]
	adds	r0, r0, r7
	ldr	r3, [pc, #0xe4]
	adds	r0, r0, r3
	ldr	r3, [r0]
	adds	r0, r5, #0
	bl	func_0805E6E0
	adds	r4, #0x20
	movs	r5, #1
	add	sb, r5
	mov	r7, sb
	cmp	r7, #1
	ble	.L080B6518
	movs	r0, #0
	mov	sb, r0
	movs	r2, #0xa3
	lsls	r2, r2, #4
	ldr	r1, [sp, #0x138]
	adds	r2, r1, r2
	str	r2, [sp, #0x160]
.L080B655A:
	ldr	r3, [sp, #0x160]
	ldr	r0, [r3]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	mov	r4, sb
	adds	r4, #1
	str	r4, [sp, #0x174]
	mov	r5, sb
	lsls	r5, r5, #5
	mov	sl, r5
	mov	r7, sb
	lsls	r7, r7, #2
	str	r7, [sp, #0x178]
	cmp	r0, #0
	blt	.L080B657C
	b	.L080B6822
.L080B657C:
	ldr	r5, [sp, #0x138]
	add	r5, sl
	ldr	r0, [pc, #0x9c]
	adds	r4, r5, r0
	ldr	r1, [sp, #0x160]
	ldr	r0, [r1]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xa0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x164]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x164]
	ldm	r0!, {r2, r3, r7}
	stm	r4!, {r2, r3, r7}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r7}
	stm	r4!, {r1, r7}
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	adds	r2, r0, #0
	ldr	r3, [pc, #0x64]
	adds	r5, r5, r3
	ldr	r0, [r5]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B65CE
	ldrh	r3, [r5, #4]
.L080B65CE:
	adds	r6, r2, #0
	ldr	r4, [sp, #0x14c]
	lsls	r2, r4, #5
	ldr	r0, [sp, #0x164]
	ldr	r5, [pc, #0x50]
	adds	r2, r2, r5
	bl	func_08008F14
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B662C
	cmp	r1, #0
	beq	.L080B65F6
	adds	r0, r1, #0
	ldr	r1, [sp, #0x164]
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B65F6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B6702
	.word	0x08890000
	.word	0x09740000
	.word	0x099C0000
	.word	0x09980000
	.word	0x0B180000
	.word	0x0B3D0000
	.word	0x09C40000
	.word	0x09E80000
	.word	0x0A3C0000
	.word	0x0A440000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080B662C:
	str	r1, [sp, #0x19c]
	add	r2, sp, #0x11c
	movs	r4, #1
	str	r4, [r2]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x19c]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x118
	str	r4, [r0]
	ldr	r1, [r2]
	cmp	r4, r1
	bhs	.L080B6648
	adds	r0, r2, #0
.L080B6648:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B6666
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B666A
	mov	r0, r8
	bl	func_080D3378
	b	.L080B666A
.L080B6666:
	movs	r0, #0
	mov	r8, r0
.L080B666A:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r7, sb
	adds	r7, #1
	str	r7, [sp, #0x174]
	mov	r0, sb
	lsls	r0, r0, #2
	str	r0, [sp, #0x178]
	ldr	r1, [sp, #0x19c]
	cmp	r2, r1
	beq	.L080B669E
.L080B6684:
	cmp	r3, #0
	beq	.L080B6694
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6694:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080B6684
.L080B669E:
	adds	r5, r3, #0
	add	r0, sp, #0x11c
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080B66BC
	cmp	r5, #0
	beq	.L080B66B8
	adds	r0, r5, #0
	add	r1, sp, #0xa0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B66B8:
	adds	r5, #0x10
	b	.L080B66DE
.L080B66BC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B66DC
.L080B66C4:
	cmp	r2, #0
	beq	.L080B66D4
	adds	r0, r2, #0
	add	r1, sp, #0xa0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B66D4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B66C4
.L080B66DC:
	adds	r5, r2, #0
.L080B66DE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B66EE
.L080B66E8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B66E8
.L080B66EE:
	cmp	r0, #0
	beq	.L080B66F6
	bl	func_080CFAE4
.L080B66F6:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B6702:
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r0, [sp, #0x138]
	add	r0, sl
	ldr	r1, [pc, #0x44]
	adds	r0, r0, r1
	ldr	r4, [r0]
	ldr	r2, [sp, #0x138]
	add	r2, sl
	adds	r2, r2, r1
	ldr	r0, [r2]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B6724
	ldrh	r3, [r2, #4]
.L080B6724:
	adds	r6, r5, #0
	add	r0, sp, #0xa0
	adds	r1, r4, #0
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	ldr	r0, [sp, #0x164]
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B675C
	cmp	r1, #0
	beq	.L080B674C
	adds	r0, r1, #0
	ldr	r1, [sp, #0x164]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B674C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B6822
	.word	0x00000A4C
	.word	0x050002A0
.L080B675C:
	str	r1, [sp, #0x19c]
	add	r2, sp, #0x124
	movs	r5, #1
	str	r5, [r2]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x19c]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x120
	str	r4, [r0]
	ldr	r1, [r2]
	cmp	r4, r1
	bhs	.L080B6778
	adds	r0, r2, #0
.L080B6778:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B6796
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B679A
	mov	r0, r8
	bl	func_080D3378
	b	.L080B679A
.L080B6796:
	movs	r0, #0
	mov	r8, r0
.L080B679A:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080B67B8
.L080B67A4:
	cmp	r3, #0
	beq	.L080B67B4
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B67B4:
	adds	r2, #0x10
	adds	r3, #0x10
.L080B67B8:
	ldr	r0, [sp, #0x19c]
	cmp	r2, r0
	bne	.L080B67A4
	adds	r5, r3, #0
	add	r0, sp, #0x124
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080B67DC
	cmp	r5, #0
	beq	.L080B67D8
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B67D8:
	adds	r5, #0x10
	b	.L080B67FE
.L080B67DC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B67FC
.L080B67E4:
	cmp	r2, #0
	beq	.L080B67F4
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B67F4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B67E4
.L080B67FC:
	adds	r5, r2, #0
.L080B67FE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B680E
.L080B6808:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B6808
.L080B680E:
	cmp	r0, #0
	beq	.L080B6816
	bl	func_080CFAE4
.L080B6816:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r7, [sp, #0x1a0]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B6822:
	ldr	r0, [sp, #0x138]
	bl	func_08008928
	adds	r6, r0, #0
	ldr	r0, [sp, #0x138]
	add	r0, sl
	ldr	r1, [pc, #0xc8]
	adds	r0, r0, r1
	ldr	r4, [r0]
	ldr	r5, [sp, #0x138]
	add	r5, sl
	adds	r5, r5, r1
	ldr	r0, [r5]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080B6844
	ldrh	r2, [r5, #4]
.L080B6844:
	ldr	r1, [sp, #0x178]
	ldr	r3, [sp, #0x138]
	adds	r0, r1, r3
	ldr	r5, [pc, #0xb0]
	adds	r0, r0, r5
	ldr	r3, [r0]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_0805E6E0
	ldr	r7, [sp, #0x174]
	mov	sb, r7
	mov	r0, sb
	cmp	r0, #1
	bgt	.L080B6864
	b	.L080B655A
.L080B6864:
	ldr	r1, [sp, #0x138]
	ldr	r2, [pc, #0x98]
	adds	r4, r1, r2
	ldr	r0, [r4]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080B6878
	b	.L080B6AE8
.L080B6878:
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xa0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x164]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r3, [sp, #0x138]
	ldr	r4, [pc, #0x64]
	adds	r1, r3, r4
	ldr	r0, [sp, #0x164]
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	ldr	r3, [sp, #0x138]
	ldr	r4, [pc, #0x50]
	adds	r2, r3, r4
	ldr	r1, [r2]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B68C4
	ldrh	r3, [r2, #4]
.L080B68C4:
	adds	r6, r0, #0
	ldr	r5, [sp, #0x150]
	lsls	r2, r5, #5
	ldr	r0, [sp, #0x164]
	ldr	r7, [pc, #0x3c]
	adds	r2, r2, r7
	bl	func_08008F14
	ldr	r0, [sp, #0x164]
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B6910
	cmp	r1, #0
	beq	.L080B68F0
	adds	r0, r1, #0
	ldr	r1, [sp, #0x164]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B68F0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B69D4
	.word	0x00000A3C
	.word	0x00000A34
	.word	0x00000A7C
	.word	0x00000A84
	.word	0x00000A8C
	.word	0x06010000
.L080B6910:
	mov	sl, r1
	add	r2, sp, #0x12c
	movs	r5, #1
	str	r5, [r2]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x128
	str	r4, [r0]
	ldr	r1, [r2]
	cmp	r4, r1
	bhs	.L080B692A
	adds	r0, r2, #0
.L080B692A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B6948
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B694C
	mov	r0, r8
	bl	func_080D3378
	b	.L080B694C
.L080B6948:
	movs	r0, #0
	mov	r8, r0
.L080B694C:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080B6970
.L080B6958:
	cmp	r3, #0
	beq	.L080B6968
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6968:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080B6958
.L080B6970:
	adds	r5, r3, #0
	add	r0, sp, #0x12c
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080B698E
	cmp	r5, #0
	beq	.L080B698A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B698A:
	adds	r5, #0x10
	b	.L080B69B0
.L080B698E:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B69AE
.L080B6996:
	cmp	r2, #0
	beq	.L080B69A6
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B69A6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B6996
.L080B69AE:
	adds	r5, r2, #0
.L080B69B0:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B69C0
.L080B69BA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B69BA
.L080B69C0:
	cmp	r0, #0
	beq	.L080B69C8
	bl	func_080CFAE4
.L080B69C8:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B69D4:
	ldr	r0, [sp, #0x138]
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r3, [sp, #0x138]
	ldr	r5, [pc, #0x3c]
	adds	r2, r3, r5
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B69EE
	ldrh	r3, [r2, #4]
.L080B69EE:
	adds	r6, r4, #0
	add	r0, sp, #0xa0
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	ldr	r7, [sp, #0x164]
	mov	sb, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B6A24
	cmp	r1, #0
	beq	.L080B6A14
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6A14:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B6AE8
	.word	0x00000A94
	.word	0x050002C0
.L080B6A24:
	mov	sl, r1
	add	r2, sp, #0x134
	movs	r5, #1
	str	r5, [r2]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x130
	str	r4, [r0]
	ldr	r1, [r2]
	cmp	r4, r1
	bhs	.L080B6A3E
	adds	r0, r2, #0
.L080B6A3E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B6A5C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B6A60
	mov	r0, r8
	bl	func_080D3378
	b	.L080B6A60
.L080B6A5C:
	movs	r0, #0
	mov	r8, r0
.L080B6A60:
	adds	r5, r0, #0
	str	r5, [sp, #0x1a0]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080B6A84
.L080B6A6C:
	cmp	r3, #0
	beq	.L080B6A7C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6A7C:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080B6A6C
.L080B6A84:
	adds	r5, r3, #0
	add	r0, sp, #0x134
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080B6AA2
	cmp	r5, #0
	beq	.L080B6A9E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6A9E:
	adds	r5, #0x10
	b	.L080B6AC4
.L080B6AA2:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B6AC2
.L080B6AAA:
	cmp	r2, #0
	beq	.L080B6ABA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6ABA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B6AAA
.L080B6AC2:
	adds	r5, r2, #0
.L080B6AC4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B6AD4
.L080B6ACE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B6ACE
.L080B6AD4:
	cmp	r0, #0
	beq	.L080B6ADC
	bl	func_080CFAE4
.L080B6ADC:
	ldr	r0, [sp, #0x1a0]
	add	r0, r8
	ldr	r1, [sp, #0x1a0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B6AE8:
	ldr	r0, [sp, #0x138]
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r2, [sp, #0x138]
	ldr	r5, [pc, #0x9c]
	adds	r3, r2, r5
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B6B02
	ldrh	r2, [r3, #4]
.L080B6B02:
	ldr	r7, [sp, #0x138]
	movs	r3, #0xa8
	lsls	r3, r3, #4
	adds	r0, r7, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	ldr	r4, [pc, #0x80]
	adds	r0, r7, r4
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080B6B1E
	b	.L080B6382
.L080B6B1E:
	ldr	r1, [sp, #0x5c]
	add	r0, sp, #0x58
	bl	func_08007C30
	add	r0, sp, #0x58
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x54]
	add	r0, sp, #0x50
	bl	func_08007C30
	add	r0, sp, #0x50
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x4c]
	add	r0, sp, #0x48
	bl	func_08007C30
	add	r0, sp, #0x48
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x44]
	add	r0, sp, #0x40
	bl	func_08007C30
	add	r0, sp, #0x40
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x3c]
	add	r0, sp, #0x38
	bl	func_08007C30
	add	r0, sp, #0x38
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x34]
	add	r0, sp, #0x30
	bl	func_08007C30
	add	r0, sp, #0x30
	movs	r1, #2
	bl	func_080079F0
	add	sp, #0x1a4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000A84
	.word	0x00000B14
	.size func_080B5258, .-func_080B5258

@ ------------------------------------------------------------
@ func_080B6B98  @ ROM 0x0B6B98  (1046 bytes, 467 ins)  [Stan: func_080B7164 @ 080B7164]
@   refs: 0x084B3734, 0x084B3798, 0x084B3840, 0x084B3F4C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B6B98
	.type func_080B6B98, %function
func_080B6B98:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x7c
	mov	sb, r0
	str	r1, [sp, #0x40]
	bl	func_0800872C
	ldr	r0, [pc, #0x16c]
	ldr	r1, [pc, #0x170]
	bl	func_080D07E4
	ldr	r0, [pc, #0x16c]
	ldr	r1, [pc, #0x170]
	bl	func_080D07E4
	ldr	r0, [pc, #0x16c]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	ldr	r1, [pc, #0x168]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	ldr	r0, [pc, #0x160]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x80
	lsls	r2, r2, #2
	bl	func_08008E6C
	mov	r0, sb
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r3, #0xb2
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r4, #0
	strh	r2, [r0]
	mov	r0, sb
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r5, [pc, #0x13c]
	adds	r1, r5, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	mov	r0, sb
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r6, [pc, #0x130]
	adds	r1, r6, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	mov	r0, sb
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x14]
	mov	r0, sb
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x16]
	ldr	r1, [pc, #0x114]
	movs	r7, #0xf8
	lsls	r7, r7, #2
	adds	r0, r7, #0
	strh	r0, [r1]
	adds	r1, #2
	ldr	r2, [pc, #0x10c]
	adds	r0, r2, #0
	strh	r0, [r1]
	adds	r1, #2
	ldr	r3, [pc, #0x108]
	adds	r0, r3, #0
	strh	r0, [r1]
	mov	sl, r4
	mov	r4, sp
	adds	r4, #0x20
	str	r4, [sp, #0x50]
	mov	r5, sp
	adds	r5, #0x24
	str	r5, [sp, #0x54]
	mov	r6, sp
	adds	r6, #0x30
	str	r6, [sp, #0x64]
	mov	r7, sp
	adds	r7, #0x34
	str	r7, [sp, #0x68]
	mov	r0, sp
	adds	r0, #0x10
	str	r0, [sp, #0x44]
.L080B6C64:
	mov	r1, sl
	lsls	r1, r1, #6
	mov	r8, r1
	mov	r4, r8
	add	r4, sl
	lsls	r4, r4, #2
	mov	r2, sb
	adds	r1, r4, r2
	add	r0, sp, #0x20
	movs	r3, #4
	strh	r3, [r0]
	movs	r6, #2
	ldr	r5, [sp, #0x50]
	strh	r6, [r5, #2]
	ldr	r0, [sp, #0x20]
	adds	r1, #0xf0
	movs	r2, #0
	bl	func_0804E5C8
	mov	r7, sl
	lsls	r6, r7, #1
	mov	r0, sb
	movs	r1, #2
	adds	r2, r6, #0
	mov	r3, sb
	adds	r3, #0x9e
	bl	func_080BBC88
	adds	r2, r0, #0
	mov	r0, sb
	adds	r1, r4, r0
	add	r0, sp, #0x24
	movs	r3, #4
	strh	r3, [r0]
	movs	r7, #2
	ldr	r5, [sp, #0x54]
	strh	r7, [r5, #2]
	ldr	r0, [sp, #0x24]
	adds	r1, #0xf0
	str	r2, [sp]
	movs	r2, #0
	str	r2, [sp, #4]
	movs	r3, #1
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	mov	r0, sb
	bl	func_08008918
	add	r4, sb
	adds	r4, #0xf0
	mov	r7, sl
	lsls	r5, r7, #3
	ldr	r1, [sp, #0x40]
	adds	r2, r5, r1
	adds	r7, r0, #0
	lsls	r2, r2, #5
	ldr	r3, [pc, #0x70]
	adds	r2, r2, r3
	add	r0, sp, #0x10
	adds	r1, r4, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_08008F14
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	mov	r4, r8
	str	r4, [sp, #0x60]
	str	r6, [sp, #0x58]
	str	r5, [sp, #0x5c]
	cmp	r1, r0
	beq	.L080B6D50
	cmp	r1, #0
	beq	.L080B6D08
	adds	r0, r1, #0
	ldr	r1, [sp, #0x44]
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6D08:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	mov	r3, sb
	adds	r3, #0xde
	str	r3, [sp, #0x48]
	mov	r4, sl
	adds	r4, #1
	str	r4, [sp, #0x4c]
	b	.L080B6E22
	.word	0x084B3734
	.word	0x0600F000
	.word	0x084B3798
	.word	0x0600F800
	.word	0x084B3840
	.word	0x0600BFE0
	.word	0x084B3F4C
	.word	0x00001F41
	.word	0x00001E42
	.word	0x05000200
	.word	0x0000FFFE
	.word	0x00007F34
	.word	0x06010000
.L080B6D50:
	str	r1, [sp, #0x6c]
	movs	r5, #1
	str	r5, [sp, #0x2c]
	ldr	r0, [r7]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r1, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L080B6D6A
	adds	r0, r1, #0
.L080B6D6A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B6D88
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B6D8C
	mov	r0, r8
	bl	func_080D3378
	b	.L080B6D8C
.L080B6D88:
	movs	r0, #0
	mov	r8, r0
.L080B6D8C:
	adds	r4, r0, #0
	str	r4, [sp, #0x70]
	ldr	r2, [r7]
	adds	r3, r4, #0
	mov	r0, sb
	adds	r0, #0xde
	str	r0, [sp, #0x48]
	mov	r1, sl
	adds	r1, #1
	str	r1, [sp, #0x4c]
	ldr	r4, [sp, #0x6c]
	cmp	r2, r4
	beq	.L080B6DC0
.L080B6DA6:
	cmp	r3, #0
	beq	.L080B6DB6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6DB6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x6c]
	cmp	r2, r5
	bne	.L080B6DA6
.L080B6DC0:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L080B6DDC
	cmp	r4, #0
	beq	.L080B6DD8
	adds	r0, r4, #0
	ldr	r1, [sp, #0x44]
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6DD8:
	adds	r4, #0x10
	b	.L080B6DFE
.L080B6DDC:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080B6DFC
.L080B6DE4:
	cmp	r2, #0
	beq	.L080B6DF4
	adds	r0, r2, #0
	ldr	r1, [sp, #0x44]
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6DF4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B6DE4
.L080B6DFC:
	adds	r4, r2, #0
.L080B6DFE:
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B6E0E
.L080B6E08:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B6E08
.L080B6E0E:
	cmp	r0, #0
	beq	.L080B6E16
	bl	func_080CFAE4
.L080B6E16:
	ldr	r0, [sp, #0x70]
	add	r0, r8
	ldr	r1, [sp, #0x70]
	str	r1, [r7]
	str	r4, [r7, #4]
	str	r0, [r7, #0xc]
.L080B6E22:
	ldr	r4, [sp, #0x60]
	add	r4, sl
	lsls	r4, r4, #2
	mov	r2, sb
	adds	r1, r4, r2
	movs	r3, #0xfe
	lsls	r3, r3, #2
	adds	r1, r1, r3
	add	r0, sp, #0x30
	movs	r5, #4
	strh	r5, [r0]
	movs	r7, #2
	ldr	r6, [sp, #0x64]
	strh	r7, [r6, #2]
	ldr	r0, [sp, #0x30]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	mov	r0, sb
	movs	r1, #2
	ldr	r2, [sp, #0x58]
	ldr	r3, [sp, #0x48]
	bl	func_080BBC88
	adds	r2, r0, #0
	mov	r0, sb
	adds	r1, r4, r0
	movs	r3, #0xfe
	lsls	r3, r3, #2
	adds	r1, r1, r3
	movs	r5, #1
	add	r0, sp, #0x34
	movs	r6, #4
	strh	r6, [r0]
	movs	r0, #2
	ldr	r7, [sp, #0x68]
	strh	r0, [r7, #2]
	ldr	r0, [sp, #0x34]
	adds	r1, #4
	str	r2, [sp]
	movs	r2, #0
	str	r2, [sp, #4]
	str	r5, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	mov	r0, sb
	bl	func_08008918
	add	r4, sb
	movs	r3, #0xfe
	lsls	r3, r3, #2
	adds	r4, r4, r3
	adds	r4, #4
	adds	r6, r0, #0
	ldr	r7, [sp, #0x5c]
	ldr	r0, [sp, #0x40]
	adds	r2, r7, r0
	lsls	r0, r2, #5
	ldr	r1, [pc, #0x34]
	adds	r2, r0, r1
	add	r0, sp, #0xc
	adds	r1, r4, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_08008F14
	add	r2, sp, #0xc
	mov	sl, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B6ED4
	cmp	r1, #0
	beq	.L080B6EC6
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6EC6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B6F94
	.word	0x03000000
	.byte	0x01
	.byte	0x06
.L080B6ED4:
	str	r1, [sp, #0x74]
	str	r5, [sp, #0x3c]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x38]
	add	r1, sp, #0x3c
	add	r0, sp, #0x38
	cmp	r4, #1
	bhs	.L080B6EEC
	adds	r0, r1, #0
.L080B6EEC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B6F0A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080B6F0E
	mov	r0, r8
	bl	func_080D3378
	b	.L080B6F0E
.L080B6F0A:
	movs	r0, #0
	mov	r8, r0
.L080B6F0E:
	adds	r5, r0, #0
	str	r5, [sp, #0x78]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080B6F2C
.L080B6F18:
	cmp	r3, #0
	beq	.L080B6F28
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6F28:
	adds	r2, #0x10
	adds	r3, #0x10
.L080B6F2C:
	ldr	r0, [sp, #0x74]
	cmp	r2, r0
	bne	.L080B6F18
	adds	r5, r3, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L080B6F4E
	cmp	r5, #0
	beq	.L080B6F4A
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6F4A:
	adds	r5, #0x10
	b	.L080B6F70
.L080B6F4E:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B6F6E
.L080B6F56:
	cmp	r2, #0
	beq	.L080B6F66
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B6F66:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B6F56
.L080B6F6E:
	adds	r5, r2, #0
.L080B6F70:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B6F80
.L080B6F7A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B6F7A
.L080B6F80:
	cmp	r0, #0
	beq	.L080B6F88
	bl	func_080CFAE4
.L080B6F88:
	ldr	r0, [sp, #0x78]
	add	r0, r8
	ldr	r7, [sp, #0x78]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B6F94:
	ldr	r0, [sp, #0x4c]
	mov	sl, r0
	cmp	r0, #2
	bgt	.L080B6F9E
	b	.L080B6C64
.L080B6F9E:
	add	sp, #0x7c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080B6B98, .-func_080B6B98

@ ------------------------------------------------------------
@ func_080B6FB0  @ ROM 0x0B6FB0  (190 bytes, 81 ins)  [Stan: func_080B757C @ 080B757C]
@   refs: 0x081073B9
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B6FB0
	.type func_080B6FB0, %function
func_080B6FB0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r6, r0, #0
	movs	r5, #0
	movs	r1, #0
	adds	r3, r6, #0
	adds	r3, #0x9e
	movs	r4, #0
	adds	r2, r6, #0
	adds	r2, #0xde
	adds	r7, r3, #0
	mov	r8, r2
.L080B6FCA:
	adds	r0, r3, r1
	strb	r4, [r0]
	adds	r0, r2, r1
	strb	r4, [r0]
	adds	r1, #1
	cmp	r1, #0xd
	ble	.L080B6FCA
	ldr	r0, [pc, #0x1c]
	adds	r1, r6, r0
	adds	r0, r7, #0
	bl	func_080D32E0
	ldr	r1, [pc, #0x18]
	adds	r0, r6, r1
	ldr	r0, [r0]
	cmp	r0, #1
	beq	.L080B701C
	cmp	r0, #1
	bgt	.L080B7000
	cmp	r0, #0
	beq	.L080B7006
	b	.L080B7046
	.word	0x0B1C0000
	.word	0x0B180000
	.byte	0x00
	.byte	0x00
.L080B7000:
	cmp	r0, #2
	beq	.L080B7034
	b	.L080B7046
.L080B7006:
	movs	r4, #6
	bl	func_080D099C
	ldr	r1, [pc, #8]
	ands	r1, r0
	adds	r0, r1, #0
	muls	r0, r4, r0
	lsrs	r5, r0, #0x10
	b	.L080B7046
	.word	0x0000FFFF
.L080B701C:
	movs	r4, #7
	bl	func_080D099C
	ldr	r1, [pc, #0xc]
	ands	r1, r0
	adds	r0, r1, #0
	muls	r0, r4, r0
	lsrs	r5, r0, #0x10
	adds	r5, #6
	b	.L080B7046
	.word	0x0000FFFF
.L080B7034:
	movs	r4, #7
	bl	func_080D099C
	ldr	r1, [pc, #0x34]
	ands	r1, r0
	adds	r0, r1, #0
	muls	r0, r4, r0
	lsrs	r5, r0, #0x10
	adds	r5, #0xd
.L080B7046:
	ldr	r2, [pc, #0x2c]
	adds	r1, r6, r2
	adds	r2, #0x25
	adds	r0, r6, r2
	ldr	r1, [r1]
	adds	r0, r0, r1
	strb	r5, [r0]
	movs	r0, #0xd
	adds	r1, r5, #0
	muls	r1, r0, r1
	ldr	r0, [pc, #0x1c]
	adds	r1, r1, r0
	mov	r0, r8
	bl	func_080D32E0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.word	0x00000B18
	.word	0x081073B9
	.size func_080B6FB0, .-func_080B6FB0

@ ------------------------------------------------------------
@ func_080B707C  @ ROM 0x0B707C  (3876 bytes, 1732 ins)  [Stan: func_080B7648 @ 080B7648]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B707C
	.type func_080B707C, %function
func_080B707C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc0
	adds	r7, r0, #0
	mov	r0, sp
	bl	func_0800787C
	movs	r0, #0
	mov	sl, r0
	str	r0, [sp, #4]
	add	r4, sp, #8
	adds	r0, r4, #0
	bl	func_0800787C
	mov	r1, sl
	str	r1, [r4, #4]
	add	r5, sp, #0x10
	adds	r0, r5, #0
	bl	func_0800787C
	mov	r2, sl
	str	r2, [r5, #4]
	add	r6, sp, #0x18
	adds	r0, r6, #0
	bl	func_0800787C
	mov	r3, sl
	str	r3, [r6, #4]
	add	r0, sp, #0x20
	mov	r8, r0
	bl	func_0800787C
	mov	r1, sl
	mov	r2, r8
	str	r1, [r2, #4]
	add	r3, sp, #0x28
	mov	sb, r3
	mov	r0, sb
	bl	func_0800787C
	mov	r0, sl
	mov	r1, sb
	str	r0, [r1, #4]
	ldr	r1, [sp, #4]
	mov	r0, sp
	bl	func_08007C30
	mov	r0, sp
	movs	r1, #6
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #4]
	mov	r0, sp
	bl	func_08007D54
	str	r0, [sp, #0x90]
	ldr	r1, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08007D54
	str	r0, [sp, #0x94]
	ldr	r1, [sp, #0x14]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #7
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x14]
	adds	r0, r5, #0
	bl	func_08007D54
	str	r0, [sp, #0x98]
	ldr	r1, [sp, #0x1c]
	adds	r0, r6, #0
	bl	func_08007C30
	adds	r0, r6, #0
	movs	r1, #3
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x1c]
	adds	r0, r6, #0
	bl	func_08007D54
	str	r0, [sp, #0x9c]
	ldr	r1, [sp, #0x24]
	mov	r0, r8
	bl	func_08007C30
	mov	r0, r8
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [sp, #0x24]
	ldr	r1, [sp, #0x2c]
	mov	r0, sb
	bl	func_08007C30
	mov	r0, sb
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [sp, #0x2c]
	add	r0, sp, #0x30
	bl	func_08007130
	add	r0, sp, #0x30
	bl	func_08007374
	str	r0, [sp, #0x34]
	movs	r0, #0x14
	bl	func_080005D4
	movs	r2, #0xf0
	lsls	r2, r2, #3
	adds	r1, r7, r2
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	ldr	r3, [pc, #0xe8]
	adds	r6, r7, r3
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080B71A2
	bl	func_08000608
.L080B71A2:
	str	r4, [r6]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r5, r0, #0
	movs	r0, #0
	mov	r4, sl
	strh	r4, [r5]
	strh	r4, [r5, #2]
	strh	r4, [r5, #4]
	strh	r4, [r5, #6]
	strh	r4, [r5, #8]
	mov	r1, sl
	str	r1, [r5, #0xc]
	strb	r0, [r5, #0x10]
	strb	r0, [r5, #0x11]
	str	r1, [r5, #0x14]
	strb	r0, [r5, #0x18]
	ldr	r2, [pc, #0xbc]
	adds	r4, r7, r2
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080B71D4
	bl	func_08000608
.L080B71D4:
	str	r5, [r4]
	ldr	r0, [r6]
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r0, [r4]
	movs	r1, #0x40
	strh	r1, [r0]
	ldr	r0, [r4]
	strh	r1, [r0, #2]
	ldr	r0, [r4]
	add	r3, sp, #0x90
	ldrh	r3, [r3]
	strh	r3, [r0, #6]
	ldr	r4, [r4]
	ldr	r5, [pc, #0x94]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	ldr	r0, [pc, #0x8c]
	adds	r4, r7, r0
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x38
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r5, sp, #0x38
	adds	r0, r5, #0
	adds	r1, r5, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r0, r5, #0
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r2, r6}
	stm	r4!, {r1, r2, r6}
	ldm	r0!, {r3, r6}
	stm	r4!, {r3, r6}
	adds	r0, r7, #0
	bl	func_08008918
	ldr	r1, [pc, #0x54]
	adds	r2, r7, r1
	ldr	r1, [r2]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B7248
	ldrh	r3, [r2, #4]
.L080B7248:
	str	r0, [sp, #0xb8]
	ldr	r4, [sp, #0x90]
	lsls	r2, r4, #5
	ldr	r5, [pc, #0x44]
	adds	r2, r2, r5
	add	r0, sp, #0x38
	bl	func_08008F14
	add	r6, sp, #0x38
	mov	sl, r6
	ldr	r0, [sp, #0xb8]
	ldr	r1, [r0, #4]
	ldr	r0, [r0, #0xc]
	cmp	r1, r0
	beq	.L080B7298
	cmp	r1, #0
	beq	.L080B7276
	adds	r0, r1, #0
	add	r1, sp, #0x38
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7276:
	ldr	r5, [sp, #0xb8]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080B7366
	.word	0x000008F4
	.word	0x000008F8
	.word	0x00000724
	.word	0x000008FC
	.word	0x00000904
	.word	0x06010000
.L080B7298:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x5c]
	ldr	r6, [sp, #0xb8]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x58]
	add	r1, sp, #0x5c
	add	r0, sp, #0x58
	cmp	r4, #1
	bhs	.L080B72B2
	adds	r0, r1, #0
.L080B72B2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B72D0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B72D4
	mov	r0, sb
	bl	func_080D3378
	b	.L080B72D4
.L080B72D0:
	movs	r0, #0
	mov	sb, r0
.L080B72D4:
	adds	r5, r0, #0
	str	r5, [sp, #0xbc]
	ldr	r0, [sp, #0xb8]
	ldr	r2, [r0]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L080B72FA
.L080B72E2:
	cmp	r3, #0
	beq	.L080B72F2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B72F2:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080B72E2
.L080B72FA:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x5c]
	cmp	r0, #1
	bne	.L080B7316
	cmp	r5, #0
	beq	.L080B7312
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7312:
	adds	r5, #0x10
	b	.L080B733E
.L080B7316:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080B733C
.L080B731E:
	cmp	r2, #0
	beq	.L080B732E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B732E:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L080B731E
.L080B733C:
	adds	r5, r2, #0
.L080B733E:
	ldr	r6, [sp, #0xb8]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B7350
.L080B734A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B734A
.L080B7350:
	cmp	r0, #0
	beq	.L080B7358
	bl	func_080CFAE4
.L080B7358:
	ldr	r0, [sp, #0xbc]
	add	r0, sb
	ldr	r1, [sp, #0xbc]
	ldr	r2, [sp, #0xb8]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080B7366:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r3, [pc, #0x54]
	adds	r4, r7, r3
	ldr	r6, [r4]
	mov	r8, r6
	ldr	r1, [pc, #0x50]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B738C
	ldrh	r3, [r4, #4]
.L080B738C:
	str	r5, [sp, #0xb8]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	add	r0, sp, #0x38
	mov	r1, r8
	bl	func_08008F14
	add	r5, sp, #0x38
	mov	sl, r5
	ldr	r6, [sp, #0xb8]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B73D0
	cmp	r1, #0
	beq	.L080B73BA
	adds	r0, r1, #0
	add	r1, sp, #0x38
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B73BA:
	ldr	r5, [sp, #0xb8]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080B749E
	.word	0x0000090C
	.word	0x00000724
	.word	0x05000200
.L080B73D0:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x64]
	ldr	r6, [sp, #0xb8]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x60]
	add	r1, sp, #0x64
	add	r0, sp, #0x60
	cmp	r4, #1
	bhs	.L080B73EA
	adds	r0, r1, #0
.L080B73EA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B7408
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B740C
	mov	r0, sb
	bl	func_080D3378
	b	.L080B740C
.L080B7408:
	movs	r0, #0
	mov	sb, r0
.L080B740C:
	adds	r5, r0, #0
	str	r5, [sp, #0xbc]
	ldr	r0, [sp, #0xb8]
	ldr	r2, [r0]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L080B7432
.L080B741A:
	cmp	r3, #0
	beq	.L080B742A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B742A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080B741A
.L080B7432:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x64]
	cmp	r0, #1
	bne	.L080B744E
	cmp	r5, #0
	beq	.L080B744A
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B744A:
	adds	r5, #0x10
	b	.L080B7476
.L080B744E:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080B7474
.L080B7456:
	cmp	r2, #0
	beq	.L080B7466
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7466:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L080B7456
.L080B7474:
	adds	r5, r2, #0
.L080B7476:
	ldr	r6, [sp, #0xb8]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B7488
.L080B7482:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B7482
.L080B7488:
	cmp	r0, #0
	beq	.L080B7490
	bl	func_080CFAE4
.L080B7490:
	ldr	r0, [sp, #0xbc]
	add	r0, sb
	ldr	r1, [sp, #0xbc]
	ldr	r2, [sp, #0xb8]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080B749E:
	adds	r0, r7, #0
	bl	func_080B7FAC
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	movs	r3, #0xab
	lsls	r3, r3, #4
	adds	r4, r7, r3
	ldr	r6, [r4]
	mov	r8, r6
	ldr	r1, [sp, #0x24]
	add	r0, sp, #0x20
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B74CA
	ldrh	r3, [r4, #4]
.L080B74CA:
	str	r5, [sp, #0xb8]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x30]
	adds	r2, r2, r0
	add	r0, sp, #0x38
	mov	r1, r8
	bl	func_08008F14
	add	r1, sp, #0x38
	mov	sl, r1
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080B7504
	cmp	r1, #0
	beq	.L080B74F6
	adds	r0, r1, #0
	add	r1, sp, #0x38
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B74F6:
	ldr	r5, [sp, #0xb8]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080B75D2
	.word	0x06010000
.L080B7504:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x6c]
	ldr	r6, [sp, #0xb8]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x68]
	add	r1, sp, #0x6c
	add	r0, sp, #0x68
	cmp	r4, #1
	bhs	.L080B751E
	adds	r0, r1, #0
.L080B751E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B753C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B7540
	mov	r0, sb
	bl	func_080D3378
	b	.L080B7540
.L080B753C:
	movs	r0, #0
	mov	sb, r0
.L080B7540:
	adds	r5, r0, #0
	str	r5, [sp, #0xbc]
	ldr	r0, [sp, #0xb8]
	ldr	r2, [r0]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L080B7566
.L080B754E:
	cmp	r3, #0
	beq	.L080B755E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B755E:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080B754E
.L080B7566:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x6c]
	cmp	r0, #1
	bne	.L080B7582
	cmp	r5, #0
	beq	.L080B757E
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B757E:
	adds	r5, #0x10
	b	.L080B75AA
.L080B7582:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080B75A8
.L080B758A:
	cmp	r2, #0
	beq	.L080B759A
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B759A:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L080B758A
.L080B75A8:
	adds	r5, r2, #0
.L080B75AA:
	ldr	r6, [sp, #0xb8]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B75BC
.L080B75B6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B75B6
.L080B75BC:
	cmp	r0, #0
	beq	.L080B75C4
	bl	func_080CFAE4
.L080B75C4:
	ldr	r0, [sp, #0xbc]
	add	r0, sb
	ldr	r1, [sp, #0xbc]
	ldr	r2, [sp, #0xb8]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080B75D2:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r3, [pc, #0x50]
	adds	r4, r7, r3
	ldr	r6, [r4]
	mov	r8, r6
	ldr	r1, [sp, #0x2c]
	add	r0, sp, #0x28
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B75F6
	ldrh	r3, [r4, #4]
.L080B75F6:
	str	r5, [sp, #0xb8]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x34]
	adds	r2, r2, r0
	add	r0, sp, #0x38
	mov	r1, r8
	bl	func_08008F14
	add	r1, sp, #0x38
	mov	sl, r1
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080B7634
	cmp	r1, #0
	beq	.L080B7622
	adds	r0, r1, #0
	add	r1, sp, #0x38
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7622:
	ldr	r5, [sp, #0xb8]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080B7702
	.word	0x00000AD4
	.word	0x06010000
.L080B7634:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x74]
	ldr	r6, [sp, #0xb8]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x70]
	add	r1, sp, #0x74
	add	r0, sp, #0x70
	cmp	r4, #1
	bhs	.L080B764E
	adds	r0, r1, #0
.L080B764E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B766C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B7670
	mov	r0, sb
	bl	func_080D3378
	b	.L080B7670
.L080B766C:
	movs	r0, #0
	mov	sb, r0
.L080B7670:
	adds	r5, r0, #0
	str	r5, [sp, #0xbc]
	ldr	r0, [sp, #0xb8]
	ldr	r2, [r0]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L080B7696
.L080B767E:
	cmp	r3, #0
	beq	.L080B768E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B768E:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080B767E
.L080B7696:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x74]
	cmp	r0, #1
	bne	.L080B76B2
	cmp	r5, #0
	beq	.L080B76AE
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B76AE:
	adds	r5, #0x10
	b	.L080B76DA
.L080B76B2:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080B76D8
.L080B76BA:
	cmp	r2, #0
	beq	.L080B76CA
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B76CA:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L080B76BA
.L080B76D8:
	adds	r5, r2, #0
.L080B76DA:
	ldr	r6, [sp, #0xb8]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B76EC
.L080B76E6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B76E6
.L080B76EC:
	cmp	r0, #0
	beq	.L080B76F4
	bl	func_080CFAE4
.L080B76F4:
	ldr	r0, [sp, #0xbc]
	add	r0, sb
	ldr	r1, [sp, #0xbc]
	ldr	r2, [sp, #0xb8]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080B7702:
	movs	r3, #0
	mov	sb, r3
	ldr	r4, [pc, #0x10]
	adds	r5, r7, r4
.L080B770A:
	mov	r6, sb
	cmp	r6, #7
	bgt	.L080B771C
	ldr	r4, [r5]
	ldr	r1, [sp, #0x2c]
	add	r0, sp, #0x28
	b	.L080B7722
	.word	0x00000AEC
.L080B771C:
	ldr	r4, [r5]
	ldr	r1, [sp, #0x24]
	add	r0, sp, #0x20
.L080B7722:
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldm	r5!, {r1}
	movs	r0, #1
	strb	r0, [r1, #0x18]
	add	sb, r0
	mov	r0, sb
	cmp	r0, #9
	ble	.L080B770A
	movs	r1, #0
	mov	sb, r1
	ldr	r2, [pc, #0x34]
	adds	r6, r7, r2
	mov	r8, r1
.L080B7740:
	mov	r3, sb
	cmp	r3, #7
	bgt	.L080B777C
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r5, [pc, #0x24]
	adds	r3, r7, r5
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B775E
	ldrh	r2, [r3, #4]
.L080B775E:
	mov	r3, r8
	adds	r0, r3, r7
	ldr	r5, [pc, #0x14]
	adds	r0, r0, r5
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	b	.L080B77C8
	.word	0xFFFFFE8A
	.word	0x00000ACC
	.word	0x00000AEC
.L080B777C:
	mov	r1, r8
	adds	r0, r1, r7
	ldr	r5, [pc, #0xc4]
	adds	r0, r0, r5
	ldr	r1, [r0]
	ldrh	r0, [r6]
	lsrs	r0, r0, #8
	strh	r0, [r1]
	mov	r2, r8
	adds	r0, r2, r7
	adds	r0, r0, r5
	ldr	r1, [r0]
	ldrh	r0, [r6, #2]
	lsrs	r0, r0, #8
	strh	r0, [r1, #2]
	adds	r0, r2, r7
	adds	r0, r0, r5
	ldr	r1, [r0]
	ldrb	r0, [r6, #0xb]
	strh	r0, [r1, #8]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r3, [pc, #0x9c]
	adds	r0, r7, r3
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B77BA
	ldrh	r2, [r0, #4]
.L080B77BA:
	mov	r3, r8
	adds	r0, r3, r7
	adds	r0, r0, r5
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080B77C8:
	adds	r6, #0x40
	movs	r4, #4
	add	r8, r4
	movs	r5, #1
	add	sb, r5
	mov	r0, sb
	cmp	r0, #9
	ble	.L080B7740
	movs	r1, #0
	mov	sb, r1
.L080B77DC:
	mov	r2, sb
	lsls	r1, r2, #2
	adds	r0, r1, r7
	ldr	r3, [pc, #0x6c]
	adds	r0, r0, r3
	ldr	r0, [r0]
	ldr	r4, [sp, #0x9c]
	adds	r5, r4, r1
	strh	r5, [r0, #6]
	adds	r0, r7, #0
	bl	func_08008918
	adds	r6, r0, #0
	mov	r0, sb
	lsls	r2, r0, #5
	adds	r0, r2, r7
	ldr	r1, [pc, #0x54]
	adds	r0, r0, r1
	ldr	r4, [r0]
	adds	r2, r2, r7
	adds	r2, r2, r1
	ldr	r0, [r2]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B7810
	ldrh	r3, [r2, #4]
.L080B7810:
	lsls	r2, r5, #5
	ldr	r1, [pc, #0x44]
	adds	r2, r2, r1
	add	r0, sp, #0x38
	adds	r1, r4, #0
	bl	func_08008F14
	mov	r2, sp
	adds	r2, #0x38
	str	r2, [sp, #0xa0]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B785C
	cmp	r1, #0
	beq	.L080B783C
	adds	r0, r1, #0
	add	r1, sp, #0x38
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B783C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r6, #1
	add	sb, r6
	b	.L080B792A
	.word	0x00000AEC
	.word	0x00000AA8
	.word	0x00000924
	.word	0x00000934
	.word	0x06010000
.L080B785C:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x7c]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x78]
	add	r1, sp, #0x7c
	add	r0, sp, #0x78
	cmp	r4, #1
	bhs	.L080B7874
	adds	r0, r1, #0
.L080B7874:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B7892
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080B7896
	mov	r0, sl
	bl	func_080D3378
	b	.L080B7896
.L080B7892:
	movs	r0, #0
	mov	sl, r0
.L080B7896:
	adds	r5, r0, #0
	str	r5, [sp, #0xbc]
	ldr	r2, [r6]
	mov	ip, r5
	movs	r0, #1
	add	sb, r0
	cmp	r2, r8
	beq	.L080B78C2
.L080B78A6:
	mov	r1, ip
	cmp	r1, #0
	beq	.L080B78B8
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B78B8:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080B78A6
.L080B78C2:
	mov	r5, ip
	ldr	r0, [sp, #0x7c]
	cmp	r0, #1
	bne	.L080B78DE
	cmp	r5, #0
	beq	.L080B78DA
	adds	r0, r5, #0
	ldr	r1, [sp, #0xa0]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B78DA:
	adds	r5, #0x10
	b	.L080B7906
.L080B78DE:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080B7904
.L080B78E6:
	cmp	r2, #0
	beq	.L080B78F6
	adds	r0, r2, #0
	ldr	r1, [sp, #0xa0]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B78F6:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080B78E6
.L080B7904:
	adds	r5, r2, #0
.L080B7906:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B7916
.L080B7910:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B7910
.L080B7916:
	cmp	r0, #0
	beq	.L080B791E
	bl	func_080CFAE4
.L080B791E:
	ldr	r0, [sp, #0xbc]
	add	r0, sl
	ldr	r1, [sp, #0xbc]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B792A:
	mov	r2, sb
	cmp	r2, #1
	bgt	.L080B7932
	b	.L080B77DC
.L080B7932:
	adds	r0, r7, #0
	ldr	r1, [sp, #0x98]
	bl	func_080BA218
	ldr	r3, [pc, #4]
	adds	r0, r7, r3
	b	.L080B7F18
	.word	0x00000B14
.L080B7944:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	adds	r0, r7, #0
	bl	func_080BA03C
	ldr	r4, [pc, #0x74]
	adds	r0, r7, r4
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080B7962
	b	.L080B7ABA
.L080B7962:
	adds	r0, r7, #0
	bl	func_080BA0EC
	adds	r0, r7, #0
	bl	func_080B9CB8
	movs	r5, #0
	mov	sb, r5
	adds	r6, r7, #0
	adds	r6, #0x84
	adds	r0, r7, #0
	adds	r0, #0x8c
	str	r0, [sp, #0xb0]
	adds	r1, r7, #0
	adds	r1, #0xcc
	str	r1, [sp, #0xb4]
.L080B7982:
	mov	r2, sb
	lsls	r4, r2, #6
	adds	r5, r7, r4
	adds	r0, r5, #0
	adds	r0, #0x8a
	ldrh	r1, [r0]
	adds	r0, #2
	ldrh	r2, [r0]
	adds	r0, r7, #0
	bl	func_080B8E98
	adds	r1, r6, r4
	str	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x9c
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080B79F8
	adds	r0, r5, #0
	adds	r0, #0x99
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080B79DA
	adds	r0, r5, #0
	adds	r0, #0x9a
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080B79DA
	mov	r3, sb
	cmp	r3, #0
	bne	.L080B79D0
	adds	r0, r7, #0
	movs	r1, #0
	movs	r2, #1
	bl	func_080B8EDC
	b	.L080B79DA
	.word	0x00000B31
.L080B79D0:
	adds	r0, r7, #0
	movs	r1, #1
	movs	r2, #0
	bl	func_080B8EDC
.L080B79DA:
	adds	r4, r7, r4
	adds	r0, r4, #0
	adds	r0, #0x9a
	ldrb	r0, [r0]
	cmp	r0, #1
	bne	.L080B79EE
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_080B9278
.L080B79EE:
	adds	r0, r4, #0
	adds	r0, #0x9c
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080B7A9C
.L080B79F8:
	mov	r4, sb
	lsls	r5, r4, #6
	adds	r0, r7, r5
	adds	r4, r0, #0
	adds	r4, #0x91
	ldr	r0, [pc, #0x30]
	adds	r1, r7, r0
	ldrb	r0, [r4]
	ldrb	r1, [r1]
	cmp	r0, r1
	bls	.L080B7A1C
	adds	r0, r5, #0
	adds	r0, #0x6c
	adds	r0, r7, r0
	bl	func_080B9AF8
	movs	r0, #0
	strb	r0, [r4]
.L080B7A1C:
	adds	r0, r7, #0
	adds	r0, #0x7c
	adds	r0, r0, r5
	ldr	r0, [r0]
	cmp	r0, #1
	beq	.L080B7A5C
	cmp	r0, #1
	bgt	.L080B7A38
	cmp	r0, #0
	beq	.L080B7A42
	b	.L080B7A8A
	.word	0x0B590000
	.byte	0x00
	.byte	0x00
.L080B7A38:
	cmp	r0, #2
	beq	.L080B7A6C
	cmp	r0, #3
	beq	.L080B7A7C
	b	.L080B7A8A
.L080B7A42:
	ldr	r1, [pc, #0x14]
	adds	r0, r7, r1
	movs	r1, #0xcc
	bl	func_08008B90
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_080B9584
	b	.L080B7A8A
	.word	0x070C0000
	.byte	0x00
	.byte	0x00
.L080B7A5C:
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L080B7A8A
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_080B9940
	b	.L080B7A8A
.L080B7A6C:
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L080B7A8A
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_080B996C
	b	.L080B7A8A
.L080B7A7C:
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L080B7A8A
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_080B9850
.L080B7A8A:
	adds	r1, r7, #0
	adds	r1, #0x91
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	adds	r1, #0x40
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
.L080B7A9C:
	mov	r0, sb
	adds	r0, #1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	mov	sb, r0
	cmp	r0, #1
	bhi	.L080B7AAC
	b	.L080B7982
.L080B7AAC:
	adds	r0, r7, #0
	bl	func_080BA168
	adds	r0, r7, #0
	bl	func_080B94F4
	b	.L080B7AE8
.L080B7ABA:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r2, [pc, #0x40]
	adds	r0, r7, r2
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B7AD0
	ldrh	r2, [r0, #4]
.L080B7AD0:
	ldr	r3, [pc, #0x34]
	adds	r0, r7, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	adds	r4, r7, #0
	adds	r4, #0x8c
	str	r4, [sp, #0xb0]
	adds	r5, r7, #0
	adds	r5, #0xcc
	str	r5, [sp, #0xb4]
.L080B7AE8:
	movs	r6, #0
	mov	sb, r6
.L080B7AEC:
	ldr	r1, [sp, #0xb0]
	ldrh	r0, [r1]
	ldr	r2, [sp, #0xb4]
	ldrh	r2, [r2]
	cmp	r0, r2
	bls	.L080B7B0C
	adds	r0, r7, #0
	mov	r1, sb
	ldr	r2, [sp, #0x94]
	bl	func_080B88F0
	b	.L080B7B1E
	.word	0x000008FC
	.word	0x000008F8
.L080B7B0C:
	movs	r1, #1
	mov	r3, sb
	subs	r1, r1, r3
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	adds	r0, r7, #0
	ldr	r2, [sp, #0x94]
	bl	func_080B88F0
.L080B7B1E:
	mov	r4, sb
	lsls	r0, r4, #6
	adds	r3, r7, r0
	adds	r0, r3, #0
	adds	r0, #0xab
	ldrb	r0, [r0]
	adds	r4, #1
	str	r4, [sp, #0xa4]
	cmp	r0, #0
	bne	.L080B7B34
	b	.L080B7E54
.L080B7B34:
	mov	r5, sb
	lsls	r4, r5, #2
	adds	r0, r4, r7
	ldr	r1, [pc, #0xc4]
	adds	r0, r0, r1
	ldr	r2, [r0]
	adds	r0, r3, #0
	adds	r0, #0x8a
	ldrh	r0, [r0]
	lsrs	r0, r0, #8
	subs	r0, #9
	strh	r0, [r2]
	adds	r0, r4, r7
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r3, #0
	adds	r0, #0x8c
	ldrh	r0, [r0]
	lsrs	r0, r0, #8
	subs	r0, #0x20
	strh	r0, [r1, #2]
	adds	r0, r4, r7
	ldr	r6, [pc, #0xa0]
	adds	r0, r0, r6
	ldr	r0, [r0]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	str	r4, [sp, #0xa8]
	lsls	r5, r5, #5
	str	r5, [sp, #0xac]
	cmp	r0, #0
	blt	.L080B7B78
	b	.L080B7E22
.L080B7B78:
	adds	r5, r5, r7
	ldr	r0, [pc, #0x8c]
	adds	r4, r5, r0
	ldr	r1, [sp, #0xa8]
	adds	r0, r1, r7
	adds	r0, r0, r6
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x38
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x38
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x38
	ldm	r0!, {r2, r3, r6}
	stm	r4!, {r2, r3, r6}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r6}
	stm	r4!, {r1, r6}
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r2, [pc, #0x4c]
	adds	r5, r5, r2
	ldr	r0, [r5]
	adds	r1, r0, #0
	ldr	r3, [sp, #0xa8]
	ldr	r6, [sp, #0x9c]
	adds	r2, r3, r6
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B7BD2
	ldrh	r3, [r5, #4]
.L080B7BD2:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x38]
	adds	r2, r2, r0
	add	r0, sp, #0x38
	bl	func_08008F14
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B7C14
	cmp	r1, #0
	beq	.L080B7BF8
	adds	r0, r1, #0
	add	r1, sp, #0x38
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7BF8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B7CE8
	.word	0x00000924
	.word	0x0000091C
	.word	0x0000092C
	.word	0x00000934
	.word	0x06010000
.L080B7C14:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x84
	str	r0, [r1]
	ldr	r0, [r6]
	mov	r5, r8
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x80
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080B7C30
	adds	r0, r1, #0
.L080B7C30:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B7C4E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080B7C52
	mov	r0, sl
	bl	func_080D3378
	b	.L080B7C52
.L080B7C4E:
	movs	r0, #0
	mov	sl, r0
.L080B7C52:
	adds	r5, r0, #0
	str	r5, [sp, #0xbc]
	ldr	r2, [r6]
	mov	ip, r5
	mov	r0, sb
	adds	r0, #1
	str	r0, [sp, #0xa4]
	cmp	r2, r8
	beq	.L080B7C80
.L080B7C64:
	mov	r1, ip
	cmp	r1, #0
	beq	.L080B7C76
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7C76:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080B7C64
.L080B7C80:
	mov	r5, ip
	ldr	r1, [sp, #0x84]
	cmp	r1, #1
	bne	.L080B7C9C
	cmp	r5, #0
	beq	.L080B7C98
	adds	r0, r5, #0
	add	r1, sp, #0x38
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7C98:
	adds	r5, #0x10
	b	.L080B7CC4
.L080B7C9C:
	mov	r8, r1
	adds	r2, r5, #0
	cmp	r1, #0
	beq	.L080B7CC2
.L080B7CA4:
	cmp	r2, #0
	beq	.L080B7CB4
	adds	r0, r2, #0
	add	r1, sp, #0x38
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7CB4:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080B7CA4
.L080B7CC2:
	adds	r5, r2, #0
.L080B7CC4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B7CD4
.L080B7CCE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B7CCE
.L080B7CD4:
	cmp	r0, #0
	beq	.L080B7CDC
	bl	func_080CFAE4
.L080B7CDC:
	ldr	r0, [sp, #0xbc]
	add	r0, sl
	ldr	r1, [sp, #0xbc]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B7CE8:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r2, [sp, #0xac]
	adds	r0, r2, r7
	ldr	r4, [pc, #0x50]
	adds	r0, r0, r4
	ldr	r5, [r0]
	ldr	r3, [pc, #0x50]
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0xac]
	adds	r1, r0, r7
	adds	r1, r1, r4
	ldr	r0, [r1]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B7D16
	ldrh	r3, [r1, #4]
.L080B7D16:
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x34]
	adds	r2, r2, r1
	add	r0, sp, #0x38
	adds	r1, r5, #0
	bl	func_08008F14
	add	r2, sp, #0x38
	mov	sl, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B7D54
	cmp	r1, #0
	beq	.L080B7D40
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7D40:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B7E22
	.word	0x0000093C
	.word	0x0000071C
	.word	0x05000200
.L080B7D54:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x8c
	str	r0, [r1]
	ldr	r0, [r6]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x88
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080B7D70
	adds	r0, r1, #0
.L080B7D70:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B7D8E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B7D92
	mov	r0, sb
	bl	func_080D3378
	b	.L080B7D92
.L080B7D8E:
	movs	r0, #0
	mov	sb, r0
.L080B7D92:
	adds	r5, r0, #0
	str	r5, [sp, #0xbc]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L080B7DBA
.L080B7D9E:
	mov	r3, ip
	cmp	r3, #0
	beq	.L080B7DB0
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7DB0:
	adds	r2, #0x10
	movs	r4, #0x10
	add	ip, r4
	cmp	r2, r8
	bne	.L080B7D9E
.L080B7DBA:
	mov	r5, ip
	ldr	r1, [sp, #0x8c]
	cmp	r1, #1
	bne	.L080B7DD6
	cmp	r5, #0
	beq	.L080B7DD2
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7DD2:
	adds	r5, #0x10
	b	.L080B7DFE
.L080B7DD6:
	mov	r8, r1
	adds	r2, r5, #0
	cmp	r1, #0
	beq	.L080B7DFC
.L080B7DDE:
	cmp	r2, #0
	beq	.L080B7DEE
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B7DEE:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080B7DDE
.L080B7DFC:
	adds	r5, r2, #0
.L080B7DFE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B7E0E
.L080B7E08:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B7E08
.L080B7E0E:
	cmp	r0, #0
	beq	.L080B7E16
	bl	func_080CFAE4
.L080B7E16:
	ldr	r0, [sp, #0xbc]
	add	r0, sb
	ldr	r1, [sp, #0xbc]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B7E22:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r6, r0, #0
	ldr	r2, [sp, #0xac]
	adds	r0, r2, r7
	ldr	r1, [pc, #0x74]
	adds	r0, r0, r1
	ldr	r4, [r0]
	adds	r5, r2, r7
	adds	r5, r5, r1
	ldr	r0, [r5]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080B7E42
	ldrh	r2, [r5, #4]
.L080B7E42:
	ldr	r3, [sp, #0xa8]
	adds	r0, r3, r7
	ldr	r5, [pc, #0x60]
	adds	r0, r0, r5
	ldr	r3, [r0]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_0805E6E0
.L080B7E54:
	ldr	r6, [sp, #0xa4]
	lsls	r0, r6, #0x18
	lsrs	r0, r0, #0x18
	mov	sb, r0
	cmp	r0, #1
	bhi	.L080B7E62
	b	.L080B7AEC
.L080B7E62:
	adds	r0, r7, #0
	ldr	r1, [sp, #0x98]
	bl	func_080BB320
	movs	r0, #0
	mov	sb, r0
	ldr	r1, [pc, #0x3c]
	adds	r5, r7, r1
	mov	r8, r0
.L080B7E74:
	mov	r2, sb
	cmp	r2, #7
	bgt	.L080B7EB8
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r6, [pc, #0x2c]
	adds	r3, r7, r6
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B7E92
	ldrh	r2, [r3, #4]
.L080B7E92:
	mov	r3, r8
	adds	r0, r3, r7
	ldr	r6, [pc, #0x1c]
	adds	r0, r0, r6
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	b	.L080B7F04
	.word	0x0000092C
	.word	0x00000924
	.word	0xFFFFFE8A
	.word	0x00000ACC
	.word	0x00000AEC
.L080B7EB8:
	mov	r1, r8
	adds	r0, r1, r7
	ldr	r6, [pc, #0xe0]
	adds	r0, r0, r6
	ldr	r1, [r0]
	ldrh	r0, [r5]
	lsrs	r0, r0, #8
	strh	r0, [r1]
	mov	r2, r8
	adds	r0, r2, r7
	adds	r0, r0, r6
	ldr	r1, [r0]
	ldrh	r0, [r5, #2]
	lsrs	r0, r0, #8
	strh	r0, [r1, #2]
	adds	r0, r2, r7
	adds	r0, r0, r6
	ldr	r1, [r0]
	ldrb	r0, [r5, #0xb]
	strh	r0, [r1, #8]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r3, [pc, #0xb8]
	adds	r0, r7, r3
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B7EF6
	ldrh	r2, [r0, #4]
.L080B7EF6:
	mov	r3, r8
	adds	r0, r3, r7
	adds	r0, r0, r6
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080B7F04:
	adds	r5, #0x40
	movs	r4, #4
	add	r8, r4
	movs	r6, #1
	add	sb, r6
	mov	r0, sb
	cmp	r0, #9
	ble	.L080B7E74
	ldr	r1, [pc, #0x90]
	adds	r0, r7, r1
.L080B7F18:
	ldr	r0, [r0]
	cmp	r0, #2
	bne	.L080B7F20
	b	.L080B7944
.L080B7F20:
	ldr	r1, [sp, #0x34]
	add	r0, sp, #0x30
	bl	func_080073E8
	add	r0, sp, #0x30
	movs	r1, #2
	bl	func_0800718C
	ldr	r1, [sp, #0x2c]
	add	r0, sp, #0x28
	bl	func_08007C30
	add	r0, sp, #0x28
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x24]
	add	r0, sp, #0x20
	bl	func_08007C30
	add	r0, sp, #0x20
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x1c]
	add	r0, sp, #0x18
	bl	func_08007C30
	add	r0, sp, #0x18
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x14]
	add	r0, sp, #0x10
	bl	func_08007C30
	add	r0, sp, #0x10
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0xc]
	add	r0, sp, #8
	bl	func_08007C30
	add	r0, sp, #8
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #4]
	mov	r0, sp
	bl	func_08007C30
	mov	r0, sp
	movs	r1, #2
	bl	func_080079F0
	add	sp, #0xc0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000AEC
	.word	0x00000AA8
	.word	0x00000B14
	.size func_080B707C, .-func_080B707C

@ ------------------------------------------------------------
@ func_080B7FAC  @ ROM 0x0B7FAC  (576 bytes, 248 ins)  [Stan: func_080B8578 @ 080B8578]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B7FAC
	.type func_080B7FAC, %function
func_080B7FAC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r6, r0, #0
	bl	func_08008920
	mov	r2, sp
	movs	r3, #0xf2
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x134]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x128]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x11c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	movs	r5, #0
	movs	r4, #0
	ldr	r0, [pc, #0x114]
	adds	r0, r0, r6
	mov	sl, r0
	movs	r1, #2
	mov	r8, r1
	movs	r2, #1
	mov	ip, r2
	ldr	r3, [pc, #0x108]
	adds	r3, r3, r6
	mov	sb, r3
.L080B8012:
	lsls	r2, r5, #6
	adds	r3, r6, r2
	adds	r0, r3, #0
	adds	r0, #0x98
	strb	r4, [r0]
	subs	r0, #0x10
	strb	r4, [r0]
	adds	r0, #1
	strb	r4, [r0]
	adds	r0, #0x10
	strb	r4, [r0]
	adds	r0, #1
	strb	r4, [r0]
	adds	r1, r3, #0
	adds	r1, #0x8a
	movs	r0, #0xf0
	lsls	r0, r0, #7
	strh	r0, [r1]
	lsls	r0, r5, #1
	adds	r0, r0, r5
	lsls	r0, r0, #0xb
	movs	r1, #0xe8
	lsls	r1, r1, #6
	adds	r0, r0, r1
	adds	r1, r3, #0
	adds	r1, #0x8c
	strh	r0, [r1]
	mov	r1, sl
	ldrb	r0, [r1]
	adds	r1, r3, #0
	adds	r1, #0x8f
	strb	r0, [r1]
	adds	r0, r3, #0
	adds	r0, #0x9b
	strb	r4, [r0]
	adds	r0, r6, #0
	adds	r0, #0x6c
	adds	r0, r0, r2
	mov	r1, r8
	str	r1, [r0]
	adds	r0, r6, #0
	adds	r0, #0x70
	adds	r0, r0, r2
	str	r1, [r0]
	adds	r0, r3, #0
	adds	r0, #0x9d
	mov	r1, ip
	strb	r1, [r0]
	adds	r0, r6, #0
	adds	r0, #0x7c
	adds	r0, r0, r2
	movs	r7, #3
	str	r7, [r0]
	adds	r0, r6, #0
	adds	r0, #0x80
	adds	r0, r0, r2
	str	r4, [r0]
	adds	r0, r3, #0
	adds	r0, #0x90
	strb	r4, [r0]
	adds	r0, #0xc
	strb	r1, [r0]
	subs	r0, #0xb
	strb	r4, [r0]
	adds	r0, #1
	strb	r4, [r0]
	mov	r2, sb
	ldrb	r0, [r2]
	adds	r1, r3, #0
	adds	r1, #0x93
	strb	r0, [r1]
	adds	r0, r3, #0
	adds	r0, #0x94
	mov	r1, r8
	strb	r1, [r0]
	adds	r0, #1
	mov	r2, ip
	strb	r2, [r0]
	adds	r0, #0x16
	strb	r4, [r0]
	adds	r0, r5, #1
	lsls	r0, r0, #0x18
	lsrs	r5, r0, #0x18
	cmp	r5, #1
	bls	.L080B8012
	movs	r0, #2
	str	r0, [r6, #0x74]
	str	r7, [r6, #0x78]
	adds	r0, r6, #0
	adds	r0, #0xb4
	movs	r5, #0
	str	r5, [r0]
	adds	r0, #4
	movs	r4, #1
	str	r4, [r0]
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_080B8828
	adds	r0, r6, #0
	movs	r1, #1
	bl	func_080B8828
	movs	r3, #0xb4
	lsls	r3, r3, #4
	adds	r1, r6, r3
	ldr	r2, [pc, #0x34]
	adds	r0, r6, r2
	str	r4, [r0]
	str	r4, [r1]
	adds	r3, #0x10
	adds	r0, r6, r3
	str	r5, [r0]
	ldr	r1, [pc, #0x28]
	adds	r0, r6, r1
	ldr	r0, [r0]
	cmp	r0, #1
	beq	.L080B8164
	cmp	r0, #1
	bgt	.L080B8124
	cmp	r0, #0
	beq	.L080B812A
	b	.L080B81C8
	.word	0x00001F45
	.word	0x00001E43
	.word	0x00001D46
	.word	0x00000B5E
	.word	0x00000B5B
	.word	0x00000B44
	.word	0x00000B18
.L080B8124:
	cmp	r0, #2
	beq	.L080B818C
	b	.L080B81C8
.L080B812A:
	ldr	r2, [pc, #0x20]
	adds	r0, r6, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080B8154
	movs	r4, #0x56
	bl	func_080D099C
	ldr	r1, [pc, #0x14]
	ands	r1, r0
	adds	r0, r1, #0
	muls	r0, r4, r0
	lsrs	r0, r0, #0x10
	adds	r1, r6, #0
	adds	r1, #0xce
	b	.L080B81C6
	.word	0x0B2C0000
	.word	0xFFFF0000
	.byte	0x00
	.byte	0x00
.L080B8154:
	bl	func_080D099C
	ldr	r1, [pc, #4]
	ands	r1, r0
	lsrs	r1, r1, #9
	b	.L080B81A0
	.word	0x0000FFFF
.L080B8164:
	ldr	r3, [pc, #0x1c]
	adds	r0, r6, r3
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080B8196
	movs	r4, #0xab
	bl	func_080D099C
	ldr	r1, [pc, #0x10]
	ands	r1, r0
	adds	r0, r1, #0
	muls	r0, r4, r0
	lsrs	r0, r0, #0x10
	adds	r1, r6, #0
	adds	r1, #0xce
	b	.L080B81C6
	.word	0x00000B2C
	.word	0x0000FFFF
.L080B818C:
	ldr	r1, [pc, #0x18]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080B81B0
.L080B8196:
	bl	func_080D099C
	ldr	r1, [pc, #0x10]
	ands	r1, r0
	lsrs	r1, r1, #8
.L080B81A0:
	adds	r0, r6, #0
	adds	r0, #0xce
	strb	r1, [r0]
	b	.L080B81C8
	.word	0x00000B2C
	.word	0x0000FFFF
.L080B81B0:
	movs	r4, #0x55
	bl	func_080D099C
	ldr	r1, [pc, #0x34]
	ands	r1, r0
	adds	r0, r1, #0
	muls	r0, r4, r0
	adds	r1, r6, #0
	adds	r1, #0xce
	lsrs	r0, r0, #0x10
	adds	r0, #0xab
.L080B81C6:
	strb	r0, [r1]
.L080B81C8:
	ldr	r2, [pc, #0x24]
	adds	r0, r6, r2
	ldrb	r0, [r0]
	adds	r2, r6, #0
	adds	r2, #0x8e
	movs	r1, #0
	strb	r0, [r2]
	ldr	r3, [pc, #0x1c]
	adds	r0, r6, r3
	strb	r1, [r0]
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.word	0x00000B2D
	.word	0x00000B3A
	.size func_080B7FAC, .-func_080B7FAC

@ ------------------------------------------------------------
@ func_080B81F8  @ ROM 0x0B81F8  (184 bytes, 81 ins)  [Stan: func_080B87C4 @ 080B87C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B81F8
	.type func_080B81F8, %function
func_080B81F8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r3, #0xfa
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r7, #0
	strh	r2, [r0]
	adds	r0, r4, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x8c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	adds	r0, r4, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x80]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r4, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x74]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	ldr	r1, [pc, #0x70]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r1, #0xe3
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	mov	sl, r0
	adds	r0, r4, #0
	bl	func_080088E4
	mov	sb, r0
	adds	r0, r4, #0
	bl	func_08008928
	mov	r8, r0
	adds	r0, r4, #0
	bl	func_08008920
	adds	r6, r0, #0
	adds	r0, r4, #0
	bl	func_08008948
	adds	r5, r0, #0
	adds	r0, r4, #0
	bl	func_08008954
	str	r5, [sp]
	str	r0, [sp, #4]
	str	r7, [sp, #8]
	mov	r0, sl
	mov	r1, sb
	mov	r2, r8
	adds	r3, r6, #0
	bl	func_08050AC8
	adds	r1, r4, #0
	adds	r1, #0xdd
	movs	r0, #1
	strb	r0, [r1]
	adds	r4, #0x9d
	strb	r0, [r4]
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001F45
	.word	0x00001E43
	.word	0x00001D46
	.word	0x0600BFE0
	.size func_080B81F8, .-func_080B81F8

@ ------------------------------------------------------------
@ func_080B82C0  @ ROM 0x0B82C0  (1300 bytes, 548 ins)  [Stan: func_080B888C @ 080B888C]
@   refs: 0x081075CC, 0x081075DC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B82C0
	.type func_080B82C0, %function
func_080B82C0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x68
	adds	r7, r0, #0
	movs	r0, #0xe3
	lsls	r0, r0, #3
	adds	r4, r7, r0
	movs	r5, #0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080B82E6
	cmp	r0, #0
	beq	.L080B82E6
	movs	r1, #3
	bl	func_08050A98
.L080B82E6:
	str	r5, [r4]
	movs	r0, #4
	bl	func_080005D4
	adds	r5, r0, #0
	add	r0, sp, #0xc
	bl	func_08008364
	add	r4, sp, #0x10
	adds	r0, r4, #0
	bl	func_08007714
	movs	r0, #0
	str	r0, [sp]
	add	r1, sp, #0xc
	str	r1, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0
	movs	r2, #0xf
	movs	r3, #0
	bl	func_08050A4C
	movs	r2, #0xe3
	lsls	r2, r2, #3
	adds	r6, r7, r2
	adds	r5, r0, #0
	ldr	r0, [r6]
	cmp	r5, r0
	beq	.L080B832C
	cmp	r0, #0
	beq	.L080B832C
	movs	r1, #3
	bl	func_08050A98
.L080B832C:
	str	r5, [r6]
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	movs	r3, #0xe3
	lsls	r3, r3, #3
	adds	r0, r7, r3
	ldr	r0, [r0]
	movs	r1, #0
	bl	func_08050BDC
	add	r0, sp, #0xc
	bl	func_0800787C
	movs	r0, #0
	mov	sb, r0
	str	r0, [sp, #0x10]
	add	r5, sp, #0x14
	adds	r0, r5, #0
	bl	func_0800787C
	mov	r1, sb
	str	r1, [r5, #4]
	add	r6, sp, #0x1c
	adds	r0, r6, #0
	bl	func_0800787C
	mov	r2, sb
	str	r2, [r6, #4]
	add	r4, sp, #0x24
	adds	r0, r4, #0
	bl	func_0800787C
	mov	r3, sb
	str	r3, [r4, #4]
	add	r4, sp, #0x2c
	adds	r0, r4, #0
	bl	func_0800787C
	mov	r0, sb
	str	r0, [r4, #4]
	ldr	r1, [sp, #0x10]
	add	r0, sp, #0xc
	bl	func_08007C30
	add	r0, sp, #0xc
	movs	r1, #3
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x10]
	add	r0, sp, #0xc
	bl	func_08007D54
	str	r0, [sp, #0x44]
	ldr	r1, [sp, #0x18]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #7
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [sp, #0x18]
	adds	r0, r5, #0
	bl	func_08007D54
	str	r0, [sp, #0x48]
	ldr	r1, [sp, #0x20]
	adds	r0, r6, #0
	bl	func_08007C30
	adds	r0, r6, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [sp, #0x20]
	add	r0, sp, #0x34
	bl	func_08007130
	add	r0, sp, #0x34
	bl	func_08007374
	str	r0, [sp, #0x38]
	mov	r1, sb
	strb	r1, [r7, #8]
	adds	r0, r7, #0
	adds	r0, #0xc4
	ldr	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #8
	str	r2, [sp, #0x64]
	str	r0, [sp, #0x60]
	cmp	r1, #0
	bge	.L080B8400
	movs	r3, #0x9e
	adds	r3, r3, r7
	mov	r8, r3
	adds	r0, r2, #0
	b	.L080B8408
.L080B8400:
	movs	r3, #0xde
	adds	r3, r3, r7
	mov	r8, r3
	ldr	r0, [sp, #0x64]
.L080B8408:
	bl	func_080D3330
	ldr	r1, [sp, #0x64]
	adds	r6, r1, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080B8436
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080B8426
	adds	r4, r5, #0
.L080B8426:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	mov	r2, sb
	strb	r2, [r0]
.L080B8436:
	movs	r3, #0xb5
	str	r3, [sp, #0x4c]
	movs	r0, #0
	str	r0, [sp, #0x50]
	adds	r0, r7, #0
	bl	func_080B81F8
	add	r0, sp, #0x3c
	bl	func_08007130
	ldr	r1, [sp, #0x38]
	add	r0, sp, #0x3c
	bl	func_08007464
	str	r0, [sp, #0x40]
	add	r1, sp, #0x3c
	adds	r0, r7, #0
	bl	func_080BBCBC
	adds	r0, r7, #0
	movs	r1, #0
	ldr	r2, [sp, #0x44]
	bl	func_080B88F0
	adds	r0, r7, #0
	movs	r1, #1
	ldr	r2, [sp, #0x44]
	bl	func_080B88F0
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	bl	func_080BA6D0
	movs	r1, #0xe2
	lsls	r1, r1, #3
	adds	r0, r7, r1
	movs	r1, #0xb4
	bl	func_08008BB8
	movs	r2, #0
	str	r2, [sp, #0x54]
	ldr	r3, [pc, #0x94]
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r0, #3
	beq	.L080B8494
	b	.L080B8764
.L080B8494:
	movs	r0, #0xe3
	lsls	r0, r0, #3
	adds	r0, r0, r7
	mov	sl, r0
	movs	r1, #0xf4
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x5c]
.L080B84A4:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	mov	r2, sl
	ldr	r0, [r2]
	bl	func_08050AC0
	str	r0, [sp, #0x58]
	mov	r3, sl
	ldr	r3, [r3]
	mov	sb, r3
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
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	ldr	r3, [sp, #0x54]
	cmp	r3, #0
	beq	.L080B8524
	ldr	r1, [sp, #0x5c]
	ldr	r0, [r1]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r1, r0, #0x1f
	cmp	r1, #0
	beq	.L080B8516
	b	.L080B865C
.L080B8516:
	ldr	r2, [pc, #8]
	adds	r0, r7, r2
	str	r1, [r0]
	b	.L080B865C
	.word	0x0B140000
	.byte	0x00
	.byte	0x00
.L080B8524:
	cmp	r0, #0
	beq	.L080B852E
	cmp	r0, #3
	beq	.L080B85B2
	b	.L080B865C
.L080B852E:
	ldr	r3, [sp, #0x50]
	cmp	r3, #1
	ble	.L080B85A8
	movs	r0, #1
	str	r0, [sp, #0x54]
	ldr	r1, [sp, #0x5c]
	ldr	r0, [r1]
	adds	r0, #0xc
	ldr	r1, [pc, #0x34]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r3, [sp, #0x5c]
	ldr	r1, [r3]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	ldr	r1, [sp, #0x60]
	ldr	r0, [r1]
	cmp	r0, #0
	bge	.L080B8598
	ldr	r2, [pc, #0x14]
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #1
	bgt	.L080B857C
	adds	r0, #1
	str	r0, [r1]
	b	.L080B865C
	.word	0x08890000
	.word	0x0B180000
	.byte	0x00
	.byte	0x00
.L080B857C:
	ldr	r3, [pc, #0x14]
	adds	r0, r7, r3
	add	r1, sp, #0x54
	ldrb	r1, [r1]
	strb	r1, [r0]
	movs	r2, #0xb3
	lsls	r2, r2, #4
	adds	r0, r7, r2
	add	r3, sp, #0x54
	ldrb	r3, [r3]
	strb	r3, [r0]
	b	.L080B865C
	.word	0x00000B32
.L080B8598:
	ldr	r1, [pc, #8]
	adds	r0, r7, r1
	add	r2, sp, #0x54
	ldrb	r2, [r2]
	strb	r2, [r0]
	b	.L080B865C
	.word	0x00000B32
.L080B85A8:
	mov	r3, sl
	ldr	r0, [r3]
	bl	func_08050AE8
	b	.L080B865C
.L080B85B2:
	ldr	r0, [sp, #0x58]
	cmp	r0, #1
	beq	.L080B85C2
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_08050B00
	b	.L080B865C
.L080B85C2:
	ldr	r2, [sp, #0x50]
	cmp	r2, #0
	beq	.L080B85CE
	cmp	r2, #1
	beq	.L080B85E4
	b	.L080B865C
.L080B85CE:
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [pc, #0xc]
	bl	func_08050B18
	movs	r0, #1
	str	r0, [sp, #0x50]
	b	.L080B865C
	.word	0x75CC0000
	.byte	0x10
	.byte	0x08
.L080B85E4:
	movs	r1, #0xe2
	lsls	r1, r1, #3
	adds	r0, r7, r1
	bl	func_08008BE8
	movs	r2, #0xb4
	lsls	r2, r2, #4
	adds	r0, r7, r2
	ldr	r3, [sp, #0x54]
	str	r3, [r0]
	ldr	r1, [pc, #0x98]
	adds	r0, r7, r1
	ldr	r2, [sp, #0x50]
	str	r2, [r0]
	movs	r3, #0xb5
	lsls	r3, r3, #4
	adds	r0, r7, r3
	ldr	r1, [sp, #0x54]
	str	r1, [r0]
	ldr	r2, [pc, #0x8c]
	mov	r8, r2
	ldr	r0, [sp, #0x64]
	bl	func_080D3330
	ldr	r3, [sp, #0x64]
	adds	r6, r3, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080B8640
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080B862E
	adds	r4, r5, #0
.L080B862E:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	add	r1, sp, #0x54
	ldrb	r1, [r1]
	strb	r1, [r0]
.L080B8640:
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r1, [sp, #0x64]
	bl	func_08050B18
	mov	r3, sl
	ldr	r0, [r3]
	bl	func_08050B64
	movs	r0, #0
	str	r0, [sp, #0x4c]
	ldr	r1, [sp, #0x50]
	adds	r1, #1
	str	r1, [sp, #0x50]
.L080B865C:
	ldr	r2, [sp, #0x4c]
	cmp	r2, #0xb3
	bgt	.L080B8666
	adds	r2, #1
	str	r2, [sp, #0x4c]
.L080B8666:
	ldr	r3, [sp, #0x4c]
	cmp	r3, #0xb4
	bne	.L080B8674
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_08050B70
.L080B8674:
	movs	r4, #0
	adds	r5, r7, #0
	adds	r5, #0x84
.L080B867A:
	ldr	r0, [r5]
	cmp	r0, #0
	bge	.L080B869C
	movs	r1, #1
	subs	r1, r1, r4
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	adds	r0, r7, #0
	ldr	r2, [sp, #0x44]
	bl	func_080B88F0
	b	.L080B86A8
	.word	0x0B440000
	.word	0x75DC0000
	.byte	0x10
	.byte	0x08
.L080B869C:
	lsls	r1, r4, #0x18
	lsrs	r1, r1, #0x18
	adds	r0, r7, #0
	ldr	r2, [sp, #0x44]
	bl	func_080B88F0
.L080B86A8:
	adds	r4, #1
	cmp	r4, #1
	ble	.L080B867A
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	bl	func_080BB320
	movs	r2, #0
	mov	sb, r2
	ldr	r3, [pc, #0x34]
	adds	r5, r7, r3
	mov	r8, r2
.L080B86C0:
	mov	r0, sb
	cmp	r0, #7
	bgt	.L080B86FC
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r1, [pc, #0x24]
	adds	r3, r7, r1
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B86DE
	ldrh	r2, [r3, #4]
.L080B86DE:
	mov	r3, r8
	adds	r0, r3, r7
	ldr	r3, [pc, #0x14]
	adds	r0, r0, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	b	.L080B8748
	.word	0xFFFFFE8A
	.word	0x00000ACC
	.word	0x00000AEC
.L080B86FC:
	mov	r1, r8
	adds	r0, r1, r7
	ldr	r6, [pc, #0xd0]
	adds	r0, r0, r6
	ldr	r1, [r0]
	ldrh	r0, [r5]
	lsrs	r0, r0, #8
	strh	r0, [r1]
	mov	r2, r8
	adds	r0, r2, r7
	adds	r0, r0, r6
	ldr	r1, [r0]
	ldrh	r0, [r5, #2]
	lsrs	r0, r0, #8
	strh	r0, [r1, #2]
	adds	r0, r2, r7
	adds	r0, r0, r6
	ldr	r1, [r0]
	ldrb	r0, [r5, #0xb]
	strh	r0, [r1, #8]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r3, [pc, #0xa8]
	adds	r0, r7, r3
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B873A
	ldrh	r2, [r0, #4]
.L080B873A:
	mov	r3, r8
	adds	r0, r3, r7
	adds	r0, r0, r6
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080B8748:
	adds	r5, #0x40
	movs	r0, #4
	add	r8, r0
	movs	r1, #1
	add	sb, r1
	mov	r2, sb
	cmp	r2, #9
	ble	.L080B86C0
	ldr	r3, [pc, #0x80]
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L080B8764
	b	.L080B84A4
.L080B8764:
	ldr	r1, [sp, #0x38]
	add	r0, sp, #0x34
	bl	func_080073E8
	add	r0, sp, #0x34
	movs	r1, #2
	bl	func_0800718C
	ldr	r1, [sp, #0x30]
	add	r0, sp, #0x2c
	bl	func_08007C30
	add	r0, sp, #0x2c
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x28]
	add	r0, sp, #0x24
	bl	func_08007C30
	add	r0, sp, #0x24
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x20]
	add	r0, sp, #0x1c
	bl	func_08007C30
	add	r0, sp, #0x1c
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x18]
	add	r0, sp, #0x14
	bl	func_08007C30
	add	r0, sp, #0x14
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #0x10]
	add	r0, sp, #0xc
	bl	func_08007C30
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_080079F0
	add	sp, #0x68
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000AEC
	.word	0x00000AA8
	.word	0x00000B14
	.size func_080B82C0, .-func_080B82C0

@ ------------------------------------------------------------
@ func_080B87E0  @ ROM 0x0B87E0  (58 bytes, 29 ins)  [Stan: func_080B8DAC @ 080B8DAC]
@   refs: 0x081075EA, 0x0810761A
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B87E0
	.type func_080B87E0, %function
func_080B87E0:
	push	{r4, lr}
	adds	r4, r2, #0
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	cmp	r3, #1
	bne	.L080B87F8
	ldr	r2, [pc, #0x2c]
	adds	r0, r0, r2
	ldr	r0, [r0]
	adds	r0, #1
	lsls	r0, r0, #0x18
	lsrs	r3, r0, #0x18
.L080B87F8:
	ldr	r2, [pc, #0x24]
	lsls	r1, r1, #1
	lsls	r0, r3, #1
	adds	r0, r0, r3
	lsls	r0, r0, #2
	adds	r1, r1, r0
	adds	r1, r1, r2
	ldr	r0, [pc, #0x1c]
	adds	r0, r4, r0
	ldrb	r2, [r0]
	ldrh	r0, [r1]
	adds	r0, r0, r2
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x00000B18
	.word	0x081075EA
	.word	0x0810761A
	.size func_080B87E0, .-func_080B87E0

@ ------------------------------------------------------------
@ func_080B8828  @ ROM 0x0B8828  (188 bytes, 87 ins)  [Stan: func_080B8DF4 @ 080B8DF4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B8828
	.type func_080B8828, %function
func_080B8828:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r6, r0, #0
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	mov	r8, r1
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r2, [pc, #0xa0]
	adds	r1, r6, r2
	ldr	r1, [r1]
	movs	r2, #0x80
	lsls	r2, r2, #1
	mov	sl, r2
	movs	r2, #0
	mov	r3, sl
	bl	func_0805E568
	adds	r4, r0, #0
	mov	r0, r8
	lsls	r7, r0, #2
	adds	r5, r7, r6
	ldr	r1, [pc, #0x88]
	mov	sb, r1
	add	r5, sb
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080B886C
	bl	func_08000608
.L080B886C:
	str	r4, [r5]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r5, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r5]
	strh	r0, [r5, #2]
	strh	r0, [r5, #4]
	strh	r0, [r5, #6]
	strh	r0, [r5, #8]
	str	r0, [r5, #0xc]
	strb	r1, [r5, #0x10]
	strb	r1, [r5, #0x11]
	str	r0, [r5, #0x14]
	strb	r1, [r5, #0x18]
	adds	r4, r7, r6
	ldr	r2, [pc, #0x58]
	adds	r4, r4, r2
	ldr	r0, [r4]
	adds	r7, r7, r6
	cmp	r5, r0
	beq	.L080B88A0
	bl	func_08000608
.L080B88A0:
	str	r5, [r4]
	mov	r0, sb
	adds	r4, r7, r0
	ldr	r5, [r4]
	mov	r1, r8
	lsls	r2, r1, #6
	adds	r0, r6, #0
	adds	r0, #0x6c
	adds	r0, r0, r2
	ldr	r1, [r0]
	adds	r0, r6, #0
	adds	r0, #0x74
	adds	r0, r0, r2
	ldr	r2, [r0]
	adds	r0, r6, #0
	mov	r3, r8
	bl	func_080B87E0
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r5, #0
	bl	func_0805E5A4
	ldr	r0, [r4]
	mov	r2, sl
	strh	r2, [r0, #0x10]
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000077C
	.word	0x000007A4
	.word	0x000007AC
	.size func_080B8828, .-func_080B8828

@ ------------------------------------------------------------
@ func_080B88F0  @ ROM 0x0B88F0  (1016 bytes, 476 ins)  [Stan: func_080B8EBC @ 080B8EBC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B88F0
	.type func_080B88F0, %function
func_080B88F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x84
	mov	sb, r0
	str	r2, [sp, #0x60]
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	str	r1, [sp, #0x5c]
	lsls	r4, r1, #6
	adds	r0, #0x78
	adds	r6, r0, r4
	subs	r0, #4
	adds	r7, r0, r4
	ldr	r0, [r6]
	ldr	r5, [r7]
	cmp	r0, r5
	bne	.L080B8934
	mov	r0, sb
	adds	r0, #0x70
	adds	r0, r0, r4
	mov	r2, sb
	adds	r2, #0x6c
	adds	r1, r2, r4
	ldr	r3, [r0]
	ldr	r0, [r1]
	str	r2, [sp, #0x68]
	ldr	r1, [sp, #0x5c]
	lsls	r1, r1, #2
	mov	sl, r1
	cmp	r3, r0
	beq	.L080B896E
.L080B8934:
	str	r5, [r6]
	mov	r1, sb
	adds	r1, #0x70
	adds	r1, r1, r4
	mov	r6, sb
	adds	r6, #0x6c
	adds	r2, r6, r4
	ldr	r0, [r2]
	str	r0, [r1]
	ldr	r3, [sp, #0x5c]
	lsls	r5, r3, #2
	mov	r4, sb
	adds	r0, r5, r4
	ldr	r1, [pc, #0xc4]
	adds	r0, r0, r1
	ldr	r4, [r0]
	ldr	r1, [r2]
	ldr	r2, [r7]
	mov	r0, sb
	bl	func_080B87E0
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	str	r6, [sp, #0x68]
	mov	sl, r5
.L080B896E:
	ldr	r2, [sp, #0x5c]
	lsls	r2, r2, #6
	str	r2, [sp, #0x64]
	adds	r7, r2, #0
	add	r7, sb
	movs	r3, #0x9d
	adds	r3, r3, r7
	mov	r8, r3
	ldrb	r0, [r3]
	rsbs	r4, r0, #0
	orrs	r4, r0
	lsrs	r4, r4, #0x1f
	mov	r0, sl
	add	r0, sb
	ldr	r6, [pc, #0x88]
	adds	r0, r0, r6
	ldr	r0, [r0]
	bl	func_0805E634
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x19
	movs	r1, #1
	ands	r0, r1
	orrs	r4, r0
	movs	r5, #0
	mov	r0, r8
	strb	r4, [r0]
	mov	r0, sl
	add	r0, sb
	adds	r0, r0, r6
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r2, sp, #0x20
	movs	r0, #0
	strh	r5, [r2]
	strh	r5, [r2, #2]
	strh	r5, [r2, #4]
	strh	r5, [r2, #6]
	strh	r5, [r2, #8]
	str	r5, [r2, #0xc]
	strb	r0, [r2, #0x10]
	strb	r0, [r2, #0x11]
	str	r5, [r2, #0x14]
	strb	r0, [r2, #0x18]
	mov	r0, sl
	add	r0, sb
	ldr	r1, [pc, #0x38]
	adds	r0, r0, r1
	adds	r1, r2, #0
	ldr	r0, [r0]
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r3, r4, r6}
	stm	r1!, {r3, r4, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0x8a
	ldrh	r0, [r0]
	lsrs	r0, r0, #8
	strh	r0, [r2]
	ldr	r5, [sp, #0x68]
	ldr	r6, [sp, #0x64]
	adds	r0, r5, r6
	ldr	r0, [r0]
	str	r6, [sp, #0x74]
	adds	r6, r2, #0
	cmp	r0, #5
	beq	.L080B8A1C
	adds	r0, r7, #0
	adds	r0, #0x8c
	b	.L080B8A20
	.word	0x07A40000
	.word	0x07AC0000
	.byte	0x00
	.byte	0x00
.L080B8A1C:
	adds	r0, r7, #0
	adds	r0, #0x96
.L080B8A20:
	ldrh	r0, [r0]
	lsrs	r0, r0, #8
	strh	r0, [r6, #2]
	adds	r4, r6, #0
	ldr	r7, [sp, #0x60]
	add	r7, sl
	mov	r8, r7
	strh	r7, [r4, #6]
	ldr	r0, [sp, #0x5c]
	lsls	r5, r0, #3
	mov	r1, sb
	adds	r0, r5, r1
	ldr	r2, [pc, #0x94]
	adds	r0, r0, r2
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	movs	r3, #1
	mov	sl, r3
	mov	r7, sl
	strb	r7, [r4, #0x18]
	ldr	r7, [sp, #0x74]
	add	r7, sb
	adds	r0, r7, #0
	adds	r0, #0x95
	ldrb	r0, [r0]
	strh	r0, [r4, #8]
	mov	r0, sb
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp]
	adds	r1, r0, #0
	mov	r0, sp
	movs	r2, #0
	str	r5, [sp, #0x70]
	cmp	r1, #0
	beq	.L080B8A70
	ldrh	r2, [r0, #4]
.L080B8A70:
	adds	r0, r3, #0
	adds	r3, r6, #0
	bl	func_0805E6E0
	adds	r0, r7, #0
	adds	r0, #0x9d
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080B8A84
	b	.L080B8CD8
.L080B8A84:
	mov	r0, sb
	bl	func_08008918
	add	r2, sp, #8
	ldr	r1, [sp, #8]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080B8A96
	ldrh	r3, [r2, #4]
.L080B8A96:
	adds	r5, r0, #0
	mov	r0, r8
	lsls	r2, r0, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	add	r0, sp, #0x3c
	bl	func_08008F14
	add	r6, sp, #0x3c
	mov	r8, r6
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080B8AD8
	cmp	r1, #0
	beq	.L080B8AC2
	adds	r0, r1, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B8AC2:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	mov	r4, sp
	adds	r4, #0x10
	str	r4, [sp, #0x6c]
	b	.L080B8BA4
	.word	0x0000072C
	.word	0x06010000
.L080B8AD8:
	str	r1, [sp, #0x78]
	mov	r6, sl
	str	r6, [sp, #0x50]
	ldr	r0, [r5]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x4c]
	add	r1, sp, #0x50
	add	r0, sp, #0x4c
	cmp	r4, #1
	bhs	.L080B8AF2
	adds	r0, r1, #0
.L080B8AF2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B8B10
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080B8B14
	mov	r0, sl
	bl	func_080D3378
	b	.L080B8B14
.L080B8B10:
	movs	r0, #0
	mov	sl, r0
.L080B8B14:
	adds	r4, r0, #0
	str	r4, [sp, #0x7c]
	ldr	r2, [r5]
	adds	r3, r4, #0
	mov	r0, sp
	adds	r0, #0x10
	str	r0, [sp, #0x6c]
	ldr	r1, [sp, #0x78]
	cmp	r2, r1
	beq	.L080B8B42
.L080B8B28:
	cmp	r3, #0
	beq	.L080B8B38
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B8B38:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x78]
	cmp	r2, r0
	bne	.L080B8B28
.L080B8B42:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x50]
	cmp	r0, #1
	bne	.L080B8B5E
	cmp	r4, #0
	beq	.L080B8B5A
	adds	r0, r4, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B8B5A:
	adds	r4, #0x10
	b	.L080B8B80
.L080B8B5E:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080B8B7E
.L080B8B66:
	cmp	r2, #0
	beq	.L080B8B76
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B8B76:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B8B66
.L080B8B7E:
	adds	r4, r2, #0
.L080B8B80:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B8B90
.L080B8B8A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B8B8A
.L080B8B90:
	cmp	r0, #0
	beq	.L080B8B98
	bl	func_080CFAE4
.L080B8B98:
	ldr	r0, [sp, #0x7c]
	add	r0, sl
	ldr	r7, [sp, #0x7c]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080B8BA4:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x10]
	ldr	r0, [sp, #0x70]
	add	r0, sb
	ldr	r1, [pc, #0x4c]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0x10]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080B8BCA
	ldr	r6, [sp, #0x6c]
	ldrh	r3, [r6, #4]
.L080B8BCA:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r7, [pc, #0x34]
	adds	r2, r2, r7
	add	r0, sp, #0x3c
	adds	r1, r5, #0
	bl	func_08008F14
	add	r0, sp, #0x3c
	mov	r8, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080B8C08
	cmp	r1, #0
	beq	.L080B8BF6
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B8BF6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B8CCE
	.word	0x072C0000
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L080B8C08:
	str	r1, [sp, #0x7c]
	movs	r0, #1
	str	r0, [sp, #0x58]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x54]
	add	r1, sp, #0x58
	add	r0, sp, #0x54
	cmp	r4, #1
	bhs	.L080B8C22
	adds	r0, r1, #0
.L080B8C22:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B8C40
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080B8C44
	mov	r0, sl
	bl	func_080D3378
	b	.L080B8C44
.L080B8C40:
	movs	r0, #0
	mov	sl, r0
.L080B8C44:
	adds	r5, r0, #0
	str	r5, [sp, #0x80]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x7c]
	cmp	r2, r7
	beq	.L080B8C6C
.L080B8C52:
	cmp	r3, #0
	beq	.L080B8C62
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B8C62:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x7c]
	cmp	r2, r0
	bne	.L080B8C52
.L080B8C6C:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x58]
	cmp	r0, #1
	bne	.L080B8C88
	cmp	r5, #0
	beq	.L080B8C84
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B8C84:
	adds	r5, #0x10
	b	.L080B8CAA
.L080B8C88:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080B8CA8
.L080B8C90:
	cmp	r2, #0
	beq	.L080B8CA0
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B8CA0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080B8C90
.L080B8CA8:
	adds	r5, r2, #0
.L080B8CAA:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B8CBA
.L080B8CB4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B8CB4
.L080B8CBA:
	cmp	r0, #0
	beq	.L080B8CC2
	bl	func_080CFAE4
.L080B8CC2:
	ldr	r0, [sp, #0x80]
	add	r0, sl
	ldr	r7, [sp, #0x80]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B8CCE:
	ldr	r0, [sp, #0x74]
	add	r0, sb
	adds	r0, #0x9d
	movs	r1, #0
	strb	r1, [r0]
.L080B8CD8:
	add	sp, #0x84
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080B88F0, .-func_080B88F0

@ ------------------------------------------------------------
@ func_080B8CE8  @ ROM 0x0B8CE8  (362 bytes, 139 ins)  [Stan: func_080B92B4 @ 080B92B4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B8CE8
	.type func_080B8CE8, %function
func_080B8CE8:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #1
	bls	.L080B8CF8
	b	.L080B8E04
.L080B8CF8:
	adds	r0, r4, #0
	adds	r0, #0xca
	ldrh	r1, [r0]
	adds	r0, #2
	ldrh	r2, [r0]
	subs	r0, #0x18
	ldr	r3, [r0]
	subs	r0, #0x2a
	ldrh	r0, [r0]
	str	r0, [sp]
	adds	r0, r4, #0
	adds	r0, #0x8c
	ldrh	r0, [r0]
	str	r0, [sp, #4]
	ldr	r5, [pc, #0x30]
	adds	r0, r4, r5
	ldrb	r0, [r0]
	str	r0, [sp, #8]
	adds	r5, #0x15
	adds	r0, r4, r5
	ldrh	r0, [r0]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_080B90E0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080B8D74
	adds	r0, r4, #0
	adds	r0, #0xce
	ldrb	r0, [r0]
	cmp	r0, #0x50
	bls	.L080B8D54
	bl	func_080D099C
	ldr	r1, [pc, #0xc]
	ands	r1, r0
	lsrs	r1, r1, #9
	ldr	r2, [pc, #8]
	b	.L080B8E1C
	.word	0x00000B5D
	.word	0x0000FFFF
	.word	0x00000B6A
.L080B8D54:
	bl	func_080D099C
	ldr	r1, [pc, #0x10]
	ands	r1, r0
	lsrs	r1, r1, #9
	ldr	r5, [pc, #0x10]
	adds	r0, r4, r5
	ldrb	r0, [r0]
	cmp	r1, r0
	bls	.L080B8E4A
	b	.L080B8E24
	.word	0xFFFF0000
	.word	0x0B6B0000
	.byte	0x00
	.byte	0x00
.L080B8D74:
	adds	r0, r4, #0
	movs	r1, #1
	movs	r2, #0
	bl	func_080B9998
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080B8DC4
	adds	r0, r4, #0
	adds	r0, #0xce
	ldrb	r0, [r0]
	cmp	r0, #0x50
	bls	.L080B8DA4
	bl	func_080D099C
	ldr	r1, [pc, #8]
	ands	r1, r0
	lsrs	r1, r1, #9
	ldr	r2, [pc, #4]
	b	.L080B8E1C
	.word	0x0000FFFF
	.word	0x00000B6C
.L080B8DA4:
	bl	func_080D099C
	ldr	r1, [pc, #0x10]
	ands	r1, r0
	lsrs	r1, r1, #9
	ldr	r5, [pc, #0x10]
	adds	r0, r4, r5
	ldrb	r0, [r0]
	cmp	r1, r0
	bls	.L080B8E4A
	b	.L080B8E24
	.word	0xFFFF0000
	.word	0x0B6D0000
	.byte	0x00
	.byte	0x00
.L080B8DC4:
	adds	r0, r4, #0
	adds	r0, #0xce
	ldrb	r0, [r0]
	cmp	r0, #0x50
	bls	.L080B8DEC
	bl	func_080D099C
	ldr	r1, [pc, #0x10]
	ands	r1, r0
	lsrs	r1, r1, #9
	ldr	r2, [pc, #0xc]
	adds	r0, r4, r2
	ldrb	r0, [r0]
	cmp	r1, r0
	bls	.L080B8E4A
	b	.L080B8E24
	.word	0x0000FFFF
	.word	0x00000B6E
.L080B8DEC:
	bl	func_080D099C
	ldr	r1, [pc, #8]
	ands	r1, r0
	lsrs	r1, r1, #9
	ldr	r5, [pc, #8]
	adds	r0, r4, r5
	b	.L080B8E1E
	.word	0x0000FFFF
	.word	0x00000B6F
.L080B8E04:
	adds	r0, r4, #0
	adds	r0, #0xce
	ldrb	r0, [r0]
	cmp	r0, #0x50
	bls	.L080B8E30
	bl	func_080D099C
	ldr	r1, [pc, #0x18]
	ands	r1, r0
	lsrs	r1, r1, #9
	movs	r2, #0xb7
	lsls	r2, r2, #4
.L080B8E1C:
	adds	r0, r4, r2
.L080B8E1E:
	ldrb	r0, [r0]
	cmp	r1, r0
	bhs	.L080B8E4A
.L080B8E24:
	adds	r0, r4, #0
	bl	func_080B8E5C
	b	.L080B8E4A
	.word	0x0000FFFF
.L080B8E30:
	bl	func_080D099C
	ldr	r1, [pc, #0x1c]
	ands	r1, r0
	lsrs	r1, r1, #9
	ldr	r5, [pc, #0x1c]
	adds	r0, r4, r5
	ldrb	r0, [r0]
	cmp	r1, r0
	bls	.L080B8E4A
	adds	r0, r4, #0
	bl	func_080B8E5C
.L080B8E4A:
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.word	0x00000B71
	.size func_080B8CE8, .-func_080B8CE8

@ ------------------------------------------------------------
@ func_080B8E5C  @ ROM 0x0B8E5C  (56 bytes, 27 ins)  [Stan: func_080B9428 @ 080B9428]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B8E5C
	.type func_080B8E5C, %function
func_080B8E5C:
	push	{r4, lr}
	adds	r1, r0, #0
	adds	r0, #0xd8
	movs	r3, #0
	movs	r4, #1
	strb	r4, [r0]
	adds	r2, r1, #0
	adds	r2, #0xac
	ldr	r0, [r2]
	cmp	r0, #1
	bhi	.L080B8E8E
	adds	r0, r1, #0
	adds	r0, #0xdc
	strb	r3, [r0]
	subs	r0, #0x14
	strb	r3, [r0]
	adds	r0, #0x11
	strb	r4, [r0]
	movs	r0, #5
	str	r0, [r2]
	ldr	r2, [pc, #0xc]
	adds	r0, r1, r2
	movs	r1, #0xcc
	bl	func_08008B74
.L080B8E8E:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0000070C
	.size func_080B8E5C, .-func_080B8E5C

@ ------------------------------------------------------------
@ func_080B8E98  @ ROM 0x0B8E98  (64 bytes, 32 ins)  [Stan: func_080B9464 @ 080B9464]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B8E98
	.type func_080B8E98, %function
func_080B8E98:
	push	{lr}
	lsls	r1, r1, #0x10
	lsls	r2, r2, #0x10
	lsrs	r1, r1, #0x18
	subs	r1, #0x78
	lsrs	r2, r2, #0x18
	subs	r2, #0x4c
	adds	r0, r1, #0
	muls	r0, r1, r0
	lsls	r1, r0, #1
	adds	r1, r1, r0
	lsls	r1, r1, #3
	adds	r1, r1, r0
	lsls	r1, r1, #6
	adds	r0, r2, #0
	muls	r0, r2, r0
	adds	r2, r0, #0
	lsls	r0, r2, #3
	adds	r0, r0, r2
	lsls	r0, r0, #8
	adds	r1, r1, r0
	movs	r0, #0xe1
	lsls	r0, r0, #0xe
	subs	r2, r0, r1
	subs	r1, r2, #1
	ldr	r0, [pc, #0xc]
	cmp	r1, r0
	bhi	.L080B8ED2
	movs	r2, #0
.L080B8ED2:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.word	0x0002C6FE
	.size func_080B8E98, .-func_080B8E98

@ ------------------------------------------------------------
@ func_080B8EDC  @ ROM 0x0B8EDC  (516 bytes, 238 ins)  [Stan: func_080B94A8 @ 080B94A8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B8EDC
	.type func_080B8EDC, %function
func_080B8EDC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	adds	r5, r0, #0
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	str	r1, [sp, #0x10]
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	mov	r8, r2
	lsls	r1, r1, #6
	mov	sl, r1
	adds	r6, r5, r1
	adds	r1, r6, #0
	adds	r1, #0x88
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	adds	r1, #1
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	ldr	r3, [pc, #0xd8]
	adds	r1, r5, r3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldrb	r1, [r1]
	cmp	r0, r1
	bhs	.L080B8FF4
	lsls	r3, r2, #6
	adds	r0, r5, #0
	adds	r0, #0x6c
	adds	r0, r0, r3
	ldr	r0, [r0]
	cmp	r0, #5
	beq	.L080B8F2C
	b	.L080B9088
.L080B8F2C:
	adds	r4, r5, r3
	adds	r7, r4, #0
	adds	r7, #0x8a
	str	r7, [sp, #0x14]
	ldrh	r1, [r7]
	adds	r0, r4, #0
	adds	r0, #0x8c
	str	r0, [sp, #0x18]
	ldrh	r2, [r0]
	adds	r7, r5, #0
	adds	r7, #0x74
	str	r7, [sp, #0x1c]
	adds	r0, r7, r3
	ldr	r3, [r0]
	movs	r0, #0x8a
	adds	r0, r0, r6
	mov	sb, r0
	ldrh	r0, [r0]
	str	r0, [sp]
	adds	r7, r6, #0
	adds	r7, #0x8c
	str	r7, [sp, #0x24]
	ldrh	r0, [r7]
	str	r0, [sp, #4]
	ldr	r0, [pc, #0x8c]
	adds	r0, r5, r0
	str	r0, [sp, #0x20]
	ldrb	r0, [r0]
	str	r0, [sp, #8]
	ldr	r7, [pc, #0x88]
	adds	r7, r7, r5
	mov	r8, r7
	ldrh	r0, [r7]
	str	r0, [sp, #0xc]
	adds	r0, r5, #0
	bl	func_080B90E0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080B8F7E
	b	.L080B9088
.L080B8F7E:
	mov	r0, sb
	ldrh	r1, [r0]
	ldr	r3, [sp, #0x24]
	ldrh	r2, [r3]
	ldr	r0, [sp, #0x1c]
	add	r0, sl
	ldr	r3, [r0]
	ldr	r7, [sp, #0x14]
	ldrh	r0, [r7]
	str	r0, [sp]
	ldr	r7, [sp, #0x18]
	ldrh	r0, [r7]
	str	r0, [sp, #4]
	ldr	r7, [sp, #0x20]
	ldrb	r0, [r7]
	str	r0, [sp, #8]
	mov	r7, r8
	ldrh	r0, [r7]
	str	r0, [sp, #0xc]
	adds	r0, r5, #0
	bl	func_080B90E0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080B9088
	adds	r0, r6, #0
	adds	r0, #0x99
	movs	r1, #0
	strb	r1, [r0]
	adds	r1, r6, #0
	adds	r1, #0x9a
	movs	r0, #1
	strb	r0, [r1]
	adds	r1, r4, #0
	adds	r1, #0x99
	movs	r2, #0
	strb	r2, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0x9c
	strb	r2, [r0]
	adds	r0, r6, #0
	adds	r0, #0x90
	strb	r2, [r0]
	adds	r0, r4, #0
	adds	r0, #0x90
	strb	r2, [r0]
	adds	r0, r5, #0
	bl	func_080B9168
	b	.L080B90D0
	.word	0x0B5C0000
	.word	0x0B5D0000
	.word	0x0B720000
	.byte	0x00
	.byte	0x00
.L080B8FF4:
	adds	r0, r6, #0
	adds	r0, #0x8a
	ldrh	r1, [r0]
	adds	r0, #2
	ldrh	r2, [r0]
	adds	r0, r5, #0
	adds	r0, #0x74
	add	r0, sl
	ldr	r3, [r0]
	mov	r4, r8
	lsls	r0, r4, #6
	adds	r4, r5, r0
	adds	r0, r4, #0
	adds	r0, #0x8a
	ldrh	r0, [r0]
	str	r0, [sp]
	adds	r0, r4, #0
	adds	r0, #0x8c
	ldrh	r0, [r0]
	str	r0, [sp, #4]
	ldr	r7, [pc, #0x60]
	adds	r0, r5, r7
	ldrb	r0, [r0]
	str	r0, [sp, #8]
	adds	r7, #0x15
	adds	r0, r5, r7
	ldrh	r0, [r0]
	str	r0, [sp, #0xc]
	adds	r0, r5, #0
	bl	func_080B90E0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080B9088
	adds	r0, r5, #0
	ldr	r1, [sp, #0x10]
	bl	func_080B9230
	mov	r1, r8
	lsls	r0, r1, #2
	adds	r0, r0, r5
	ldr	r2, [pc, #0x3c]
	adds	r0, r0, r2
	ldr	r0, [r0]
	movs	r1, #2
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0xab
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, r6, #0
	adds	r0, #0x9b
	strb	r1, [r0]
	subs	r0, #2
	movs	r3, #0
	strb	r3, [r0]
	adds	r0, #1
	strb	r1, [r0]
	adds	r0, r4, #0
	adds	r0, #0x99
	strb	r3, [r0]
	adds	r0, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r3, [r0]
	subs	r0, #0xc
	strb	r3, [r0]
	b	.L080B90D0
	.word	0x0B5D0000
	.word	0x091C0000
	.byte	0x00
	.byte	0x00
.L080B9088:
	ldr	r4, [sp, #0x10]
	lsls	r0, r4, #6
	adds	r6, r5, r0
	adds	r1, r6, #0
	adds	r1, #0x89
	ldrb	r0, [r1]
	cmp	r0, #1
	bls	.L080B909C
	movs	r0, #0
	strb	r0, [r1]
.L080B909C:
	adds	r1, r6, #0
	adds	r1, #0x88
	ldrb	r0, [r1]
	cmp	r0, #0x3b
	bls	.L080B90D0
	movs	r4, #0
	strb	r4, [r1]
	adds	r0, r5, #0
	ldr	r1, [sp, #0x10]
	bl	func_080B925C
	adds	r0, r6, #0
	adds	r0, #0x9b
	strb	r4, [r0]
	subs	r0, #2
	strb	r4, [r0]
	adds	r1, r6, #0
	adds	r1, #0x9a
	movs	r0, #1
	strb	r0, [r1]
	movs	r7, #0xe2
	lsls	r7, r7, #3
	adds	r0, r5, r7
	movs	r1, #0xb5
	bl	func_08008B74
.L080B90D0:
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080B8EDC, .-func_080B8EDC

@ ------------------------------------------------------------
@ func_080B90E0  @ ROM 0x0B90E0  (134 bytes, 66 ins)  [Stan: func_080B96AC @ 080B96AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B90E0
	.type func_080B90E0, %function
func_080B90E0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	mov	r8, r3
	ldr	r3, [sp, #0x18]
	ldr	r4, [sp, #0x1c]
	ldr	r5, [sp, #0x20]
	ldr	r0, [sp, #0x24]
	lsls	r1, r1, #0x10
	lsls	r2, r2, #0x10
	lsls	r3, r3, #0x10
	lsls	r4, r4, #0x10
	lsls	r5, r5, #0x18
	lsrs	r5, r5, #0x18
	lsls	r0, r0, #0x10
	lsrs	r6, r0, #0x10
	adds	r7, r6, #0
	lsrs	r3, r3, #0x18
	lsrs	r1, r1, #0x18
	subs	r3, r3, r1
	lsrs	r2, r2, #0x18
	lsrs	r4, r4, #0x18
	subs	r2, r2, r4
	adds	r0, r3, #0
	muls	r0, r3, r0
	adds	r1, r2, #0
	muls	r1, r2, r1
	adds	r0, r0, r1
	adds	r1, r5, #0
	muls	r1, r5, r1
	cmp	r0, r1
	bgt	.L080B915A
	adds	r0, r3, #0
	adds	r1, r2, #0
	bl	func_080D2F00
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	mov	r0, r8
	cmp	r0, #1
	bne	.L080B913E
	cmp	r1, r6
	blo	.L080B9156
	movs	r0, #0x80
	lsls	r0, r0, #9
	subs	r0, r0, r6
	b	.L080B9152
.L080B913E:
	mov	r3, r8
	cmp	r3, #3
	bne	.L080B9146
	movs	r3, #1
.L080B9146:
	adds	r3, #1
	lsls	r3, r3, #0xe
	adds	r0, r7, r3
	cmp	r1, r0
	bge	.L080B915A
	subs	r0, r3, r7
.L080B9152:
	cmp	r1, r0
	ble	.L080B915A
.L080B9156:
	movs	r0, #1
	b	.L080B915C
.L080B915A:
	movs	r0, #0
.L080B915C:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080B90E0, .-func_080B90E0

@ ------------------------------------------------------------
@ func_080B9168  @ ROM 0x0B9168  (198 bytes, 90 ins)  [Stan: func_080B9734 @ 080B9734]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9168
	.type func_080B9168, %function
func_080B9168:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	movs	r4, #0x64
	bl	func_080D099C
	ldr	r1, [pc, #0x40]
	ands	r1, r0
	adds	r0, r1, #0
	muls	r0, r4, r0
	lsrs	r2, r0, #0x10
	adds	r0, r5, #0
	adds	r0, #0x8e
	adds	r1, r5, #0
	adds	r1, #0xce
	ldrb	r0, [r0]
	ldrb	r1, [r1]
	cmp	r0, r1
	bls	.L080B91B8
	cmp	r2, #0x59
	bhi	.L080B91E0
	adds	r4, r5, #0
	adds	r4, #0x80
	movs	r0, #3
	str	r0, [r4]
	movs	r1, #0x92
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #2
	bl	func_0805E5A4
	adds	r1, r5, #0
	adds	r1, #0xeb
	movs	r0, #1
	strb	r0, [r1]
	subs	r1, #0x2b
	movs	r0, #5
	b	.L080B9200
	.word	0x0000FFFF
.L080B91B8:
	cmp	r2, #0x59
	bls	.L080B91E0
	adds	r4, r5, #0
	adds	r4, #0x80
	movs	r0, #3
	str	r0, [r4]
	movs	r1, #0x92
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #2
	bl	func_0805E5A4
	adds	r1, r5, #0
	adds	r1, #0xeb
	movs	r0, #1
	strb	r0, [r1]
	subs	r1, #0x2b
	movs	r0, #5
	b	.L080B9200
.L080B91E0:
	adds	r4, r5, #0
	adds	r4, #0x80
	movs	r0, #5
	str	r0, [r4]
	ldr	r1, [pc, #0x2c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #2
	bl	func_0805E5A4
	adds	r1, r5, #0
	adds	r1, #0xab
	movs	r0, #1
	strb	r0, [r1]
	adds	r1, #0x15
	movs	r0, #3
.L080B9200:
	str	r0, [r1]
	movs	r6, #0
	movs	r3, #1
	adds	r1, r5, #0
	adds	r1, #0x9b
	movs	r2, #1
.L080B920C:
	ldr	r0, [r4]
	cmp	r0, #5
	bne	.L080B921C
	strb	r6, [r1]
	b	.L080B921E
	.word	0x091C0000
	.byte	0x00
	.byte	0x00
.L080B921C:
	strb	r3, [r1]
.L080B921E:
	adds	r1, #0x40
	adds	r4, #0x40
	subs	r2, #1
	cmp	r2, #0
	bge	.L080B920C
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080B9168, .-func_080B9168

@ ------------------------------------------------------------
@ func_080B9230  @ ROM 0x0B9230  (42 bytes, 21 ins)  [Stan: func_080B97FC @ 080B97FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9230
	.type func_080B9230, %function
func_080B9230:
	push	{lr}
	adds	r2, r0, #0
	lsls	r1, r1, #0x18
	cmp	r1, #0
	beq	.L080B9248
	adds	r1, r2, #0
	adds	r1, #0x80
	movs	r0, #4
	str	r0, [r1]
	adds	r1, #0x40
	movs	r0, #2
	b	.L080B9254
.L080B9248:
	adds	r1, r2, #0
	adds	r1, #0x80
	movs	r0, #2
	str	r0, [r1]
	adds	r1, #0x40
	movs	r0, #4
.L080B9254:
	str	r0, [r1]
	pop	{r0}
	bx	r0
	.size func_080B9230, .-func_080B9230

@ ------------------------------------------------------------
@ func_080B925C  @ ROM 0x0B925C  (26 bytes, 13 ins)  [Stan: func_080B9828 @ 080B9828]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B925C
	.type func_080B925C, %function
func_080B925C:
	push	{lr}
	lsls	r1, r1, #0x18
	cmp	r1, #0
	beq	.L080B926A
	adds	r1, r0, #0
	adds	r1, #0xc0
	b	.L080B926E
.L080B926A:
	adds	r1, r0, #0
	adds	r1, #0x80
.L080B926E:
	movs	r0, #1
	str	r0, [r1]
	pop	{r0}
	bx	r0
	.size func_080B925C, .-func_080B925C

@ ------------------------------------------------------------
@ func_080B9278  @ ROM 0x0B9278  (628 bytes, 69 ins)  [Stan: func_080B9844 @ 080B9844]
@   refs: 0x080B92F4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9278
	.type func_080B9278, %function
func_080B9278:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	lsls	r1, r1, #0x18
	lsrs	r0, r1, #0x18
	movs	r2, #0x80
	lsls	r2, r2, #0x11
	adds	r1, r1, r2
	lsrs	r6, r1, #0x18
	cmp	r6, #1
	bls	.L080B9292
	movs	r6, #0
.L080B9292:
	lsls	r1, r0, #6
	adds	r0, r4, r1
	adds	r2, r0, #0
	adds	r2, #0x88
	ldrb	r3, [r2]
	subs	r0, r3, #1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	adds	r5, r1, #0
	cmp	r0, #0x3a
	bhi	.L080B92D4
	adds	r0, r4, #0
	adds	r0, #0x6c
	adds	r0, r0, r5
	ldr	r0, [r0]
	cmp	r0, #5
	bne	.L080B92D4
	adds	r0, r3, #1
	strb	r0, [r2]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0x3b
	bhi	.L080B92C2
	b	.L080B94E2
.L080B92C2:
	movs	r0, #0
	strb	r0, [r2]
	movs	r6, #0xe2
	lsls	r6, r6, #3
	adds	r0, r4, r6
	movs	r1, #0xb5
	bl	func_08008B74
	b	.L080B94E2
.L080B92D4:
	adds	r1, r4, #0
	adds	r1, #0x80
	adds	r0, r1, r5
	ldr	r0, [r0]
	adds	r7, r1, #0
	cmp	r0, #5
	bls	.L080B92E4
	b	.L080B94D8
.L080B92E4:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080B92F4
	.word	0x080B930C
	.word	0x080B931E
	.word	0x080B9340
	.word	0x080B9364
	.word	0x080B93A4
	.word	0x080B944C
	.word	0x1C0A1961
	.word	0x2300329C
	.word	0x70102001
	.word	0x700B319A
	.word	0x1963E0DC
	.word	0x32901C1A
	.word	0x18214804
	.word	0x78097810
	.word	0xD2054288
	.word	0x010921B6
	.word	0x0000E0A7
	.word	0x00000B75
	.word	0xE0B52100
	.word	0x1C1A1963
	.word	0x78113290
	.word	0x19A04E03
	.word	0x383C7800
	.word	0xDA054281
	.word	0xE0964901
	.word	0x00000B74
	.word	0x00000B62
	.word	0xE0A32100
	.word	0x1C1A1963
	.word	0x78113290
	.word	0xD80B293B
	.word	0x306C1C20
	.word	0x21051940
	.word	0x1C196001
	.word	0x20013188
	.word	0x203C7008
	.word	0xE0A77010
	.word	0x19A04E03
	.word	0x42817800
	.word	0x4902D206
	.word	0x0000E077
	.word	0x00000B76
	.word	0x00000B64
	.word	0xE0832100
	.word	0x20901963
	.word	0x468018C0
	.word	0x293B7801
	.word	0x1C26D820
	.word	0x2900366C
	.word	0x1972D114
	.word	0x28016810
	.word	0x490AD805
	.word	0x88001860
	.word	0x318F1C19
	.word	0x68107008
	.word	0xD0012802
	.word	0xD1052804
	.word	0x18A04A05
	.word	0x1C188801
	.word	0x7001308F
	.word	0x20031971
	.word	0xE0756008
	.word	0x00000B66
	.word	0x00000B64
	.word	0x5D024806
	.word	0xD20B4291
	.word	0xD147293C
	.word	0x30741C20
	.word	0x01B11942
	.word	0x68001840
	.word	0xE03F6010
	.word	0x00000B74
	.word	0x30AB1C18
	.word	0x70012100
	.word	0x70314646
	.word	0x60011978
	.word	0x329C1C1A
	.word	0x70102001
	.word	0x309A1C18
	.word	0x49047001
	.word	0x78001860
	.word	0x318F1C19
	.word	0x4A027008
	.word	0xE04518A0
	.word	0x00000B5E
	.word	0x00000B59
	.word	0x1C1A1963
	.word	0x78103290
	.word	0xD805281D
	.word	0x306C1C20
	.word	0x21031940
	.word	0xE0396001
	.word	0x480D7811
	.word	0x46805D00
	.word	0x4281383C
	.word	0x291EDA18
	.word	0x1C20D106
	.word	0x19423074
	.word	0x184001B1
	.word	0x60106800
	.word	0x18604906
	.word	0x1C188801
	.word	0x7001308F
	.word	0x306C1C20
	.word	0x21011940
	.word	0xE01D6001
	.word	0x00000B77
	.word	0x00000B68
	.word	0x30AB1C18
	.word	0x70012100
	.word	0x19787011
	.word	0x1C1A6001
	.word	0x2001329C
	.word	0x1C187010
	.word	0x7001309A
	.word	0x18A04A0A
	.word	0x1C197800
	.word	0x7008318F
	.word	0x19A04E08
	.word	0x30017800
	.word	0x70083102
.L080B94D8:
	adds	r1, r4, r5
	adds	r1, #0x90
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
.L080B94E2:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000B5E
	.word	0x00000B59
	.size func_080B9278, .-func_080B9278

@ ------------------------------------------------------------
@ func_080B94F4  @ ROM 0x0B94F4  (142 bytes, 22 ins)  [Stan: func_080B9AC0 @ 080B9AC0]
@   refs: 0x080B9518
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B94F4
	.type func_080B94F4, %function
func_080B94F4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	movs	r5, #0
.L080B94FA:
	lsls	r1, r5, #6
	adds	r0, r4, #0
	adds	r0, #0x6c
	adds	r0, r0, r1
	ldr	r0, [r0]
	adds	r2, r1, #0
	cmp	r0, #5
	bhi	.L080B9576
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080B9518
	.word	0x080B9554
	.word	0x080B9530
	.word	0x080B953C
	.word	0x080B9560
	.word	0x080B9548
	.word	0x080B956C
	.word	0x306C1C10
	.word	0xF0001820
	.word	0xE01CFB4F
	.word	0x306C1C10
	.word	0xF0001820
	.word	0xE016FB71
	.word	0x306C1C10
	.word	0xF0001820
	.word	0xE010FB6D
	.word	0x306C1C10
	.word	0xF0001820
	.word	0xE00AFB69
	.word	0x306C1C10
	.word	0xF0001820
	.word	0xE004FB65
	.word	0x306C1C10
	.word	0xF0001820
	.byte	0x61
	.byte	0xFB
.L080B9576:
	adds	r5, #1
	cmp	r5, #1
	bls	.L080B94FA
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080B94F4, .-func_080B94F4

@ ------------------------------------------------------------
@ func_080B9584  @ ROM 0x0B9584  (716 bytes, 336 ins)  [Stan: func_080B9B50 @ 080B9B50]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9584
	.type func_080B9584, %function
func_080B9584:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	mov	r8, r0
	lsls	r1, r1, #0x18
	lsrs	r0, r1, #0x18
	str	r0, [sp, #0x10]
	movs	r2, #0x80
	lsls	r2, r2, #0x11
	adds	r1, r1, r2
	lsrs	r1, r1, #0x18
	str	r1, [sp, #0x14]
	cmp	r1, #1
	bls	.L080B95B0
	adds	r0, r1, #0
	subs	r0, #2
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	str	r0, [sp, #0x14]
.L080B95B0:
	ldr	r3, [sp, #0x10]
	lsls	r4, r3, #6
	mov	r5, r8
	adds	r5, #0x74
	adds	r6, r5, r4
	ldr	r7, [r6]
	bl	func_080D099C
	ldr	r1, [pc, #0x58]
	mov	sb, r1
	ands	r0, r1
	lsrs	r0, r0, #8
	mov	ip, r0
	mov	r2, r8
	adds	r3, r2, r4
	adds	r2, r3, #0
	adds	r2, #0x93
	ldrb	r1, [r2]
	ldr	r0, [pc, #0x48]
	add	r0, r8
	ldrb	r0, [r0]
	subs	r0, #1
	mov	sl, r4
	cmp	r1, r0
	bgt	.L080B95E4
	b	.L080B970E
.L080B95E4:
	movs	r0, #0
	strb	r0, [r2]
	adds	r0, r3, #0
	adds	r0, #0x8e
	ldrb	r0, [r0]
	cmp	ip, r0
	bgt	.L080B9666
	movs	r4, #0x64
	bl	func_080D099C
	mov	r3, sb
	ands	r0, r3
	muls	r0, r4, r0
	lsrs	r4, r0, #0x10
	mov	r0, r8
	ldr	r1, [sp, #0x10]
	ldr	r2, [sp, #0x14]
	bl	func_080B9998
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #1
	beq	.L080B9638
	cmp	r0, #1
	bgt	.L080B9624
	cmp	r0, #0
	beq	.L080B962E
	b	.L080B970E
	.word	0x0000FFFF
	.word	0x00000B5B
.L080B9624:
	cmp	r0, #2
	beq	.L080B9646
	cmp	r0, #3
	beq	.L080B9658
	b	.L080B970E
.L080B962E:
	adds	r0, r4, #0
	subs	r0, #0x5a
	cmp	r0, #4
	bls	.L080B96FC
	b	.L080B9702
.L080B9638:
	adds	r0, r4, #0
	subs	r0, #0x5f
	cmp	r0, #4
	bls	.L080B96EE
	cmp	r4, #0x59
	bgt	.L080B970E
	b	.L080B970A
.L080B9646:
	adds	r0, r4, #0
	subs	r0, #0x5a
	cmp	r0, #4
	bls	.L080B96FC
	adds	r0, r4, #0
	subs	r0, #0x5f
	cmp	r0, #4
	bls	.L080B970A
	b	.L080B96EE
.L080B9658:
	adds	r0, r4, #0
	subs	r0, #0x5f
	cmp	r0, #4
	bls	.L080B96EE
	cmp	r4, #0x59
	bgt	.L080B970E
	b	.L080B96FC
.L080B9666:
	movs	r4, #0x64
	bl	func_080D099C
	mov	r1, sb
	ands	r0, r1
	muls	r0, r4, r0
	lsrs	r4, r0, #0x10
	mov	r0, r8
	ldr	r1, [sp, #0x10]
	ldr	r2, [sp, #0x14]
	bl	func_080B9998
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #1
	beq	.L080B96B4
	cmp	r0, #1
	bgt	.L080B9690
	cmp	r0, #0
	beq	.L080B969A
	b	.L080B970E
.L080B9690:
	cmp	r0, #2
	beq	.L080B96CE
	cmp	r0, #3
	beq	.L080B96E6
	b	.L080B970E
.L080B969A:
	adds	r0, r4, #0
	subs	r0, #0x4b
	cmp	r0, #4
	bls	.L080B96EE
	adds	r0, r4, #0
	subs	r0, #0x50
	cmp	r0, #9
	bls	.L080B96FC
	adds	r0, r4, #0
	subs	r0, #0x5a
	cmp	r0, #9
	bhi	.L080B970E
	b	.L080B970A
.L080B96B4:
	adds	r0, r4, #0
	subs	r0, #0xa
	cmp	r0, #9
	bls	.L080B96EE
	adds	r0, r4, #0
	subs	r0, #0x14
	cmp	r0, #4
	bls	.L080B96FC
	adds	r0, r4, #0
	subs	r0, #0x19
	cmp	r0, #0x4a
	bhi	.L080B970E
	b	.L080B970A
.L080B96CE:
	subs	r0, r4, #5
	cmp	r0, #0x4a
	bls	.L080B96EE
	adds	r0, r4, #0
	subs	r0, #0x50
	cmp	r0, #9
	bls	.L080B96FC
	adds	r0, r4, #0
	subs	r0, #0x5a
	cmp	r0, #9
	bhi	.L080B970E
	b	.L080B970A
.L080B96E6:
	adds	r0, r4, #0
	subs	r0, #0xa
	cmp	r0, #9
	bhi	.L080B96F4
.L080B96EE:
	ldr	r0, [r6]
	adds	r7, r0, #2
	b	.L080B970E
.L080B96F4:
	adds	r0, r4, #0
	subs	r0, #0x14
	cmp	r0, #0x4a
	bhi	.L080B9702
.L080B96FC:
	ldr	r0, [r6]
	adds	r7, r0, #3
	b	.L080B970E
.L080B9702:
	adds	r0, r4, #0
	subs	r0, #0x5f
	cmp	r0, #4
	bhi	.L080B970E
.L080B970A:
	ldr	r0, [r6]
	adds	r7, r0, #1
.L080B970E:
	cmp	r7, #3
	ble	.L080B9714
	subs	r7, #4
.L080B9714:
	mov	r2, sl
	adds	r3, r5, r2
	str	r7, [r3]
	mov	r6, r8
	add	r6, sl
	adds	r1, r6, #0
	adds	r1, #0x94
	ldrb	r0, [r1]
	cmp	r0, #1
	bhi	.L080B972A
	b	.L080B982A
.L080B972A:
	movs	r7, #0
	strb	r7, [r1]
	adds	r0, r6, #0
	adds	r0, #0x8a
	ldrh	r1, [r0]
	adds	r0, #2
	ldrh	r2, [r0]
	ldr	r3, [r3]
	ldr	r4, [sp, #0x14]
	lsls	r0, r4, #6
	add	r0, r8
	adds	r4, r0, #0
	adds	r4, #0x8a
	ldrh	r4, [r4]
	str	r4, [sp]
	adds	r0, #0x8c
	ldrh	r0, [r0]
	str	r0, [sp, #4]
	movs	r0, #0x10
	str	r0, [sp, #8]
	movs	r0, #0x80
	lsls	r0, r0, #6
	str	r0, [sp, #0xc]
	mov	r0, r8
	bl	func_080B90E0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080B97E6
	adds	r0, r6, #0
	adds	r0, #0x8e
	ldrb	r0, [r0]
	cmp	r0, #0xef
	bls	.L080B97DC
	bl	func_080D099C
	ldr	r1, [pc, #0x30]
	ands	r1, r0
	lsrs	r1, r1, #9
	cmp	r1, #0x78
	bls	.L080B97DC
	ldr	r0, [sp, #0x10]
	cmp	r0, #0
	bne	.L080B97A8
	mov	r1, r8
	ldr	r0, [r1, #0x6c]
	cmp	r0, #1
	bhi	.L080B982A
	mov	r0, r8
	adds	r0, #0x9c
	strb	r7, [r0]
	subs	r0, #0x14
	strb	r7, [r0]
	adds	r1, #0x99
	movs	r0, #1
	strb	r0, [r1]
	movs	r0, #5
	mov	r2, r8
	str	r0, [r2, #0x6c]
	b	.L080B97CA
	.word	0xFFFF0000
	.byte	0x00
	.byte	0x00
.L080B97A8:
	ldr	r3, [sp, #0x10]
	cmp	r3, #1
	bne	.L080B982A
	mov	r1, r8
	adds	r1, #0xac
	ldr	r0, [r1]
	cmp	r0, #1
	bhi	.L080B982A
	mov	r0, r8
	adds	r0, #0xdc
	strb	r7, [r0]
	subs	r0, #0x14
	strb	r7, [r0]
	adds	r0, #0x11
	strb	r3, [r0]
	movs	r0, #5
	str	r0, [r1]
.L080B97CA:
	ldr	r0, [pc, #0xc]
	add	r0, r8
	movs	r1, #0xcc
	bl	func_08008B74
	b	.L080B982A
	.word	0x070C0000
	.byte	0x00
	.byte	0x00
.L080B97DC:
	mov	r0, r8
	adds	r0, #0x6c
	add	r0, sl
	str	r7, [r0]
	b	.L080B982A
.L080B97E6:
	mov	r0, r8
	adds	r0, #0x84
	add	r0, sl
	ldr	r4, [r0]
	cmp	r4, #0
	bne	.L080B9820
	bl	func_080D099C
	ldr	r5, [pc, #0x24]
	ands	r0, r5
	lsrs	r0, r0, #9
	adds	r1, r6, #0
	adds	r1, #0x8e
	ldrb	r1, [r1]
	cmp	r0, r1
	blo	.L080B9812
	bl	func_080D099C
	ands	r0, r5
	lsrs	r0, r0, #9
	cmp	r0, #0x6e
	bhi	.L080B9820
.L080B9812:
	mov	r0, r8
	adds	r0, #0x6c
	add	r0, sl
	str	r4, [r0]
	b	.L080B982A
	.word	0x0000FFFF
.L080B9820:
	mov	r0, r8
	adds	r0, #0x6c
	add	r0, sl
	movs	r1, #1
	str	r1, [r0]
.L080B982A:
	mov	r1, r8
	add	r1, sl
	adds	r2, r1, #0
	adds	r2, #0x94
	ldrb	r0, [r2]
	adds	r0, #1
	strb	r0, [r2]
	adds	r1, #0x93
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080B9584, .-func_080B9584

@ ------------------------------------------------------------
@ func_080B9850  @ ROM 0x0B9850  (238 bytes, 73 ins)  [Stan: func_080B9E1C @ 080B9E1C]
@   refs: 0x080B98CC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9850
	.type func_080B9850, %function
func_080B9850:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	mov	sb, r0
	lsls	r1, r1, #0x18
	lsrs	r0, r1, #0x18
	str	r0, [sp]
	movs	r2, #0x80
	lsls	r2, r2, #0x11
	adds	r1, r1, r2
	lsrs	r1, r1, #0x18
	mov	r8, r1
	cmp	r1, #1
	bls	.L080B9876
	movs	r0, #0
	mov	r8, r0
.L080B9876:
	ldr	r1, [sp]
	lsls	r4, r1, #6
	mov	r5, sb
	adds	r5, #0x74
	adds	r0, r5, r4
	ldr	r6, [r0]
	bl	func_080D099C
	ldr	r2, [pc, #0x3c]
	mov	sl, r2
	ands	r0, r2
	lsrs	r0, r0, #8
	mov	r2, sb
	adds	r1, r2, r4
	adds	r1, #0x8e
	adds	r7, r4, #0
	ldrb	r1, [r1]
	cmp	r0, r1
	bhs	.L080B991A
	bl	func_080D099C
	mov	r1, sl
	ands	r0, r1
	lsrs	r4, r0, #0xf
	mov	r0, sb
	ldr	r1, [sp]
	mov	r2, r8
	bl	func_080B9998
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #7
	bhi	.L080B991A
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000FFFF
	.word	0x080B98CC
	.word	0x080B98EC
	.word	0x080B98FC
	.word	0x080B9908
	.word	0x080B9914
	.word	0x080B98F2
	.word	0x080B98F8
	.word	0x080B9904
	.word	0x080B9910
	.word	0x680619E8
	.word	0x2C00E013
	.word	0xE001DD11
	.word	0xDD052C00
	.word	0x680019E8
	.word	0xE00A1C46
	.word	0xDC052C00
	.word	0x680019E8
	.word	0xE0041C86
	.word	0xDD022C00
	.word	0x680019E8
	.byte	0xC6
	.byte	0x1C
.L080B991A:
	cmp	r6, #3
	ble	.L080B9920
	subs	r6, #4
.L080B9920:
	adds	r0, r5, r7
	str	r6, [r0]
	mov	r0, sb
	adds	r0, #0x6c
	adds	r0, r0, r7
	movs	r1, #0
	str	r1, [r0]
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080B9850, .-func_080B9850

@ ------------------------------------------------------------
@ func_080B9940  @ ROM 0x0B9940  (38 bytes, 18 ins)  [Stan: func_080B9F0C @ 080B9F0C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9940
	.type func_080B9940, %function
func_080B9940:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	lsls	r5, r1, #0x18
	lsrs	r5, r5, #0x12
	adds	r0, #0x6c
	adds	r0, r0, r5
	movs	r1, #2
	str	r1, [r0]
	bl	func_080D099C
	ldr	r1, [pc, #0x10]
	ands	r1, r0
	lsrs	r1, r1, #0xe
	adds	r4, #0x74
	adds	r4, r4, r5
	str	r1, [r4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.size func_080B9940, .-func_080B9940

@ ------------------------------------------------------------
@ func_080B996C  @ ROM 0x0B996C  (38 bytes, 18 ins)  [Stan: func_080B9F38 @ 080B9F38]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B996C
	.type func_080B996C, %function
func_080B996C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	lsls	r5, r1, #0x18
	lsrs	r5, r5, #0x12
	adds	r0, #0x6c
	adds	r0, r0, r5
	movs	r1, #4
	str	r1, [r0]
	bl	func_080D099C
	ldr	r1, [pc, #0x10]
	ands	r1, r0
	lsrs	r1, r1, #0xe
	adds	r4, #0x74
	adds	r4, r4, r5
	str	r1, [r4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.size func_080B996C, .-func_080B996C

@ ------------------------------------------------------------
@ func_080B9998  @ ROM 0x0B9998  (350 bytes, 175 ins)  [Stan: func_080B9F64 @ 080B9F64]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9998
	.type func_080B9998, %function
func_080B9998:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	lsls	r1, r1, #0x18
	lsrs	r4, r1, #0x18
	lsls	r2, r2, #0x18
	movs	r6, #0
	lsrs	r2, r2, #0x12
	adds	r2, r5, r2
	adds	r0, r2, #0
	adds	r0, #0x8a
	ldrh	r3, [r0]
	lsls	r0, r4, #6
	adds	r0, r5, r0
	adds	r1, r0, #0
	adds	r1, #0x8a
	ldrh	r1, [r1]
	subs	r3, r3, r1
	adds	r0, #0x8c
	ldrh	r1, [r0]
	adds	r2, #0x8c
	ldrh	r0, [r2]
	subs	r1, r1, r0
	cmp	r3, #0
	ble	.L080B99D0
	cmp	r1, #0
	ble	.L080B99D0
	cmp	r1, r3
	bgt	.L080B99E4
.L080B99D0:
	cmp	r3, #0
	bge	.L080B99DC
	cmp	r1, #0
	ble	.L080B99F2
	cmn	r1, r3
	bgt	.L080B99E4
.L080B99DC:
	cmp	r1, #0
	ble	.L080B99F2
	cmp	r3, #0
	bne	.L080B99F2
.L080B99E4:
	lsls	r1, r4, #6
	adds	r0, r5, #0
	adds	r0, #0x74
	adds	r0, r0, r1
	ldr	r1, [r0]
	movs	r0, #4
	b	.L080B9ACE
.L080B99F2:
	cmp	r3, #0
	ble	.L080B9A20
	cmp	r1, #0
	ble	.L080B99FE
	cmp	r3, r1
	bgt	.L080B9A0A
.L080B99FE:
	cmp	r1, #0
	bge	.L080B9A06
	cmn	r3, r1
	bgt	.L080B9A0A
.L080B9A06:
	cmp	r1, #0
	bne	.L080B9A18
.L080B9A0A:
	lsls	r1, r4, #6
	adds	r0, r5, #0
	adds	r0, #0x74
	adds	r0, r0, r1
	ldr	r1, [r0]
	movs	r0, #5
	b	.L080B9ACE
.L080B9A18:
	cmp	r1, #0
	bge	.L080B9A20
	cmn	r3, r1
	blt	.L080B9A34
.L080B9A20:
	cmp	r3, #0
	bge	.L080B9A2C
	cmp	r1, #0
	bge	.L080B9A42
	cmp	r3, r1
	bgt	.L080B9A34
.L080B9A2C:
	cmp	r1, #0
	bge	.L080B9A42
	cmp	r3, #0
	bne	.L080B9A42
.L080B9A34:
	lsls	r1, r4, #6
	adds	r0, r5, #0
	adds	r0, #0x74
	adds	r0, r0, r1
	ldr	r1, [r0]
	movs	r0, #6
	b	.L080B9ACE
.L080B9A42:
	cmp	r3, #0
	bge	.L080B9A68
	cmp	r1, #0
	bge	.L080B9A4E
	cmp	r3, r1
	blt	.L080B9A5A
.L080B9A4E:
	cmp	r1, #0
	ble	.L080B9A56
	cmn	r3, r1
	blt	.L080B9A5A
.L080B9A56:
	cmp	r1, #0
	bne	.L080B9A68
.L080B9A5A:
	lsls	r1, r4, #6
	adds	r0, r5, #0
	adds	r0, #0x74
	adds	r0, r0, r1
	ldr	r1, [r0]
	movs	r0, #7
	b	.L080B9ACE
.L080B9A68:
	cmp	r3, #0
	ble	.L080B9A9C
	cmp	r1, #0
	ble	.L080B9A82
	cmp	r3, r1
	bne	.L080B9A82
	lsls	r1, r4, #6
	adds	r0, r5, #0
	adds	r0, #0x74
	adds	r0, r0, r1
	ldr	r1, [r0]
	movs	r0, #0xc
	b	.L080B9ACE
.L080B9A82:
	cmp	r3, #0
	ble	.L080B9A9C
	cmp	r1, #0
	bge	.L080B9A9C
	cmn	r3, r1
	bne	.L080B9A9C
	lsls	r1, r4, #6
	adds	r0, r5, #0
	adds	r0, #0x74
	adds	r0, r0, r1
	ldr	r1, [r0]
	movs	r0, #0xd
	b	.L080B9ACE
.L080B9A9C:
	cmp	r3, #0
	bge	.L080B9AD4
	cmp	r1, #0
	bge	.L080B9AB6
	cmp	r3, r1
	bne	.L080B9AB6
	lsls	r1, r4, #6
	adds	r0, r5, #0
	adds	r0, #0x74
	adds	r0, r0, r1
	ldr	r1, [r0]
	movs	r0, #0xe
	b	.L080B9ACE
.L080B9AB6:
	cmp	r3, #0
	bge	.L080B9AD4
	cmp	r1, #0
	ble	.L080B9AD4
	cmn	r3, r1
	bne	.L080B9AD4
	lsls	r1, r4, #6
	adds	r0, r5, #0
	adds	r0, #0x74
	adds	r0, r0, r1
	ldr	r1, [r0]
	movs	r0, #0xf
.L080B9ACE:
	subs	r0, r0, r1
	lsls	r0, r0, #0x18
	lsrs	r6, r0, #0x18
.L080B9AD4:
	subs	r0, r6, #4
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #7
	bhi	.L080B9AE2
	adds	r6, r0, #0
	b	.L080B9AEE
.L080B9AE2:
	cmp	r6, #0xb
	bls	.L080B9AEE
	adds	r0, r6, #0
	subs	r0, #8
	lsls	r0, r0, #0x18
	lsrs	r6, r0, #0x18
.L080B9AEE:
	adds	r0, r6, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080B9998, .-func_080B9998

@ ------------------------------------------------------------
@ func_080B9AF8  @ ROM 0x0B9AF8  (224 bytes, 108 ins)  [Stan: func_080BA0C4 @ 080BA0C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9AF8
	.type func_080B9AF8, %function
func_080B9AF8:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	movs	r4, #0x64
	bl	func_080D099C
	ldr	r1, [pc, #0x28]
	ands	r1, r0
	adds	r0, r1, #0
	muls	r0, r4, r0
	lsrs	r1, r0, #0x10
	adds	r0, r5, #0
	adds	r0, #0x22
	ldrb	r0, [r0]
	adds	r2, r0, #0
	cmp	r2, #0x50
	bhi	.L080B9B54
	adds	r0, r5, #0
	adds	r0, #0x2f
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080B9B40
	cmp	r1, #0x1d
	bhi	.L080B9B30
	movs	r0, #0
	b	.L080B9BD0
	.word	0xFFFF0000
	.byte	0x00
	.byte	0x00
.L080B9B30:
	cmp	r1, #0x2c
	bhi	.L080B9B38
	movs	r0, #1
	b	.L080B9BD0
.L080B9B38:
	cmp	r1, #0x3b
	bhi	.L080B9BCE
	movs	r0, #2
	b	.L080B9BD0
.L080B9B40:
	cmp	r1, #0x22
	bls	.L080B9BD0
	cmp	r1, #0x36
	bhi	.L080B9B4C
	movs	r0, #1
	b	.L080B9BD0
.L080B9B4C:
	cmp	r1, #0x4a
	bhi	.L080B9BCE
	movs	r0, #2
	b	.L080B9BD0
.L080B9B54:
	subs	r0, #0x51
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0x9f
	bhi	.L080B9B94
	adds	r0, r5, #0
	adds	r0, #0x2f
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080B9B80
	cmp	r1, #0x22
	bhi	.L080B9B70
	movs	r0, #0
	b	.L080B9BD0
.L080B9B70:
	cmp	r1, #0x2c
	bhi	.L080B9B78
	movs	r0, #1
	b	.L080B9BD0
.L080B9B78:
	cmp	r1, #0x36
	bhi	.L080B9BCE
	movs	r0, #2
	b	.L080B9BD0
.L080B9B80:
	cmp	r1, #0x27
	bls	.L080B9BD0
	cmp	r1, #0x36
	bhi	.L080B9B8C
	movs	r0, #1
	b	.L080B9BD0
.L080B9B8C:
	cmp	r1, #0x45
	bhi	.L080B9BCE
	movs	r0, #2
	b	.L080B9BD0
.L080B9B94:
	cmp	r2, #0xf0
	bls	.L080B9BD2
	adds	r0, r5, #0
	adds	r0, #0x2f
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080B9BBA
	cmp	r1, #0x27
	bhi	.L080B9BAA
	movs	r0, #0
	b	.L080B9BD0
.L080B9BAA:
	cmp	r1, #0x2c
	bhi	.L080B9BB2
	movs	r0, #1
	b	.L080B9BD0
.L080B9BB2:
	cmp	r1, #0x31
	bhi	.L080B9BCE
	movs	r0, #2
	b	.L080B9BD0
.L080B9BBA:
	cmp	r1, #0x2c
	bls	.L080B9BD0
	cmp	r1, #0x36
	bhi	.L080B9BC6
	movs	r0, #1
	b	.L080B9BD0
.L080B9BC6:
	cmp	r1, #0x40
	bhi	.L080B9BCE
	movs	r0, #2
	b	.L080B9BD0
.L080B9BCE:
	movs	r0, #3
.L080B9BD0:
	str	r0, [r5, #0x10]
.L080B9BD2:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080B9AF8, .-func_080B9AF8

@ ------------------------------------------------------------
@ func_080B9BD8  @ ROM 0x0B9BD8  (78 bytes, 39 ins)  [Stan: func_080BA1A4 @ 080BA1A4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9BD8
	.type func_080B9BD8, %function
func_080B9BD8:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [r2, #8]
	cmp	r0, #0
	bne	.L080B9BF0
	adds	r0, r2, #0
	adds	r0, #0x23
	ldrb	r1, [r0]
	ldrh	r0, [r2, #0x20]
	subs	r0, r0, r1
	strh	r0, [r2, #0x20]
	b	.L080B9C22
.L080B9BF0:
	cmp	r0, #1
	bne	.L080B9C00
	adds	r1, r2, #0
	adds	r1, #0x23
	ldrh	r0, [r2, #0x1e]
	ldrb	r1, [r1]
	adds	r0, r0, r1
	b	.L080B9C20
.L080B9C00:
	cmp	r0, #2
	bne	.L080B9C12
	adds	r1, r2, #0
	adds	r1, #0x23
	ldrh	r0, [r2, #0x20]
	ldrb	r1, [r1]
	adds	r0, r0, r1
	strh	r0, [r2, #0x20]
	b	.L080B9C22
.L080B9C12:
	cmp	r0, #3
	bne	.L080B9C22
	adds	r0, r2, #0
	adds	r0, #0x23
	ldrb	r1, [r0]
	ldrh	r0, [r2, #0x1e]
	subs	r0, r0, r1
.L080B9C20:
	strh	r0, [r2, #0x1e]
.L080B9C22:
	pop	{r0}
	bx	r0
	.word	0x00004770
	.word	0x00004770
	.word	0x00004770
	.word	0x00004770
	.size func_080B9BD8, .-func_080B9BD8

@ ------------------------------------------------------------
@ func_080B9C38  @ ROM 0x0B9C38  (128 bytes, 50 ins)  [Stan: func_080BA204 @ 080BA204]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9C38
	.type func_080B9C38, %function
func_080B9C38:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #0x1c]
	cmp	r0, #1
	bls	.L080B9CB0
	cmp	r0, #2
	beq	.L080B9CB0
	cmp	r0, #9
	bne	.L080B9C58
	ldr	r2, [pc, #8]
	adds	r0, r2, #0
	ldrh	r2, [r1, #0x20]
	adds	r0, r0, r2
	b	.L080B9CB2
	.word	0xFFFFFCB0
.L080B9C58:
	cmp	r0, #0x13
	bne	.L080B9C6C
	ldr	r2, [pc, #8]
	adds	r0, r2, #0
	ldrh	r2, [r1, #0x20]
	adds	r0, r0, r2
	b	.L080B9CB2
	.word	0xFA000000
	.byte	0xFF
	.byte	0xFF
.L080B9C6C:
	cmp	r0, #0x1d
	bne	.L080B9C80
	ldr	r2, [pc, #8]
	adds	r0, r2, #0
	ldrh	r2, [r1, #0x20]
	adds	r0, r0, r2
	b	.L080B9CB2
	.word	0xF8000000
	.byte	0xFF
	.byte	0xFF
.L080B9C80:
	cmp	r0, #0x27
	bne	.L080B9C94
	ldr	r2, [pc, #8]
	adds	r0, r2, #0
	ldrh	r2, [r1, #0x20]
	adds	r0, r0, r2
	b	.L080B9CB2
	.word	0xFA000000
	.byte	0xFF
	.byte	0xFF
.L080B9C94:
	cmp	r0, #0x31
	bne	.L080B9CA8
	ldr	r2, [pc, #8]
	adds	r0, r2, #0
	ldrh	r2, [r1, #0x20]
	adds	r0, r0, r2
	b	.L080B9CB2
	.word	0xFCB00000
	.byte	0xFF
	.byte	0xFF
.L080B9CA8:
	cmp	r0, #0x39
	beq	.L080B9CB0
	cmp	r0, #0x39
	bls	.L080B9CB4
.L080B9CB0:
	ldrh	r0, [r1, #0x20]
.L080B9CB2:
	strh	r0, [r1, #0x2a]
.L080B9CB4:
	pop	{r0}
	bx	r0
	.size func_080B9C38, .-func_080B9C38

@ ------------------------------------------------------------
@ func_080B9CB8  @ ROM 0x0B9CB8  (64 bytes, 32 ins)  [Stan: func_080BA284 @ 080BA284]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9CB8
	.type func_080B9CB8, %function
func_080B9CB8:
	push	{r4, lr}
	adds	r1, r0, #0
	adds	r1, #0x92
	movs	r3, #0xb4
	lsls	r3, r3, #4
	adds	r2, r0, r3
	movs	r4, #1
.L080B9CC6:
	ldrb	r0, [r1, #6]
	cmp	r0, #0
	beq	.L080B9CE8
	movs	r0, #2
	str	r0, [r2]
	ldrb	r0, [r1]
	adds	r0, #1
	movs	r3, #0
	strb	r0, [r1]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0x3c
	bls	.L080B9CE8
	movs	r0, #1
	str	r0, [r2]
	strb	r3, [r1, #6]
	strb	r3, [r1]
.L080B9CE8:
	adds	r1, #0x40
	adds	r2, #4
	subs	r4, #1
	cmp	r4, #0
	bge	.L080B9CC6
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080B9CB8, .-func_080B9CB8

@ ------------------------------------------------------------
@ func_080B9CF8  @ ROM 0x0B9CF8  (670 bytes, 60 ins)  [Stan: func_080BA2C4 @ 080BA2C4]
@   refs: 0x080B9D6C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9CF8
	.type func_080B9CF8, %function
func_080B9CF8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	adds	r7, r0, #0
	mov	sl, r1
	movs	r0, #0xe3
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r0, [r4]
	bl	func_08050AC0
	adds	r6, r0, #0
	ldr	r4, [r4]
	str	r4, [sp, #0xc]
	adds	r0, r7, #0
	bl	func_080088E4
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_08008928
	mov	sb, r0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	ldr	r0, [sp, #0xc]
	mov	r1, r8
	mov	r2, sb
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bls	.L080B9D5E
	b	.L080B9F7E
.L080B9D5E:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080B9D6C
	.word	0x080B9D88
	.word	0x080B9F06
	.word	0x080B9F06
	.word	0x080B9DD0
	.word	0x080B9F06
	.word	0x080B9F06
	.word	0x080B9F06
	.word	0x18784904
	.word	0x28007800
	.word	0x4A03D008
	.word	0x200218B9
	.word	0xE0F06008
	.word	0x00000B34
	.word	0x00000B14
	.word	0x18784908
	.word	0x28037800
	.word	0x4A07D105
	.word	0x780018B8
	.word	0xD80028B3
	.word	0x21E3E0E1
	.word	0x187800C9
	.word	0xF7966800
	.word	0xE0DAFE91
	.word	0x00000B3C
	.word	0x00000B3B
	.word	0xDC042E05
	.word	0xDA352E04
	.word	0xD0092E01
	.word	0x2E06E001
	.word	0x22E3D050
	.word	0x18B800D2
	.word	0xF7966800
	.word	0xE08AFE89
	.word	0x18784913
	.word	0x28047800
	.word	0x1C38D10A
	.word	0x68003084
	.word	0xDD052800
	.word	0x00D222E3
	.word	0x680018B8
	.word	0xFEAAF796
	.word	0x1878490B
	.word	0x28057800
	.word	0x1C38D10A
	.word	0x68003084
	.word	0xD1052800
	.word	0x00D222E3
	.word	0x680018B8
	.word	0xFE9AF796
	.word	0x18784903
	.word	0x1C387801
	.word	0xF8B6F000
	.word	0x0000E063
	.word	0x00000B3C
	.word	0x18B94A0B
	.word	0x30017808
	.word	0x70082400
	.word	0x0E000600
	.word	0xD1562806
	.word	0x00C921E3
	.word	0x68001878
	.word	0x4A064905
	.word	0x94004B06
	.word	0x94029401
	.word	0xFEA6F796
	.word	0x0000E049
	.word	0x00000B3C
	.word	0x08107620
	.word	0x08107630
	.word	0x0810755C
	.word	0x00D222E3
	.word	0x682018BC
	.word	0xFE76F796
	.word	0xD0022801
	.word	0xD02F2802
	.word	0x4905E035
	.word	0x68001878
	.word	0xD0112801
	.word	0xDC052801
	.word	0xD0062800
	.word	0x0000E018
	.word	0x00000B18
	.word	0xD00F2802
	.word	0x6820E012
	.word	0xF7964901
	.word	0xE00DFE2B
	.word	0x0810756C
	.word	0x49026820
	.word	0xFE24F796
	.word	0x0000E006
	.word	0x08107588
	.word	0x49066820
	.word	0xFE1CF796
	.word	0x00D222E3
	.word	0x680018B8
	.word	0xFE3CF796
	.word	0x46822000
	.word	0x0000E009
	.word	0x081075A4
	.word	0x18784927
	.word	0x70012101
	.word	0x18B84A26
	.word	0x46507001
	.word	0xDC012877
	.word	0x448A2101
	.word	0x2A784652
	.word	0x20B5D113
	.word	0x18390100
	.word	0x60082001
	.word	0x468A217A
	.word	0x00D222E3
	.word	0x682018BC
	.word	0xFE20F796
	.word	0x491B6820
	.word	0xFDF0F796
	.word	0xF7966820
	.word	0x4650FE13
	.word	0x2859387A
	.word	0x2001D801
	.word	0x46514482
	.word	0xD11629D4
	.word	0x011222B5
	.word	0x250018B8
	.word	0x20796005
	.word	0x21E34682
	.word	0x187C00C9
	.word	0xF7966820
	.word	0x6820FE03
	.word	0xFDC8F796
	.word	0x18B84A0A
	.word	0x480B7005
	.word	0x20011839
	.byte	0x08
	.byte	0x70
.L080B9F7E:
	adds	r0, r7, #0
	bl	func_080B4D4C
	mov	r0, sl
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000B3C
	.word	0x00000B33
	.word	0x081075BC
	.word	0x00000B34
	.size func_080B9CF8, .-func_080B9CF8

@ ------------------------------------------------------------
@ func_080B9FA8  @ ROM 0x0B9FA8  (142 bytes, 12 ins)  [Stan: func_080BA574 @ 080BA574]
@   refs: 0x080B9FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080B9FA8
	.type func_080B9FA8, %function
func_080B9FA8:
	push	{lr}
	adds	r2, r0, #0
	subs	r0, r1, #1
	cmp	r0, #4
	bhi	.L080BA032
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080B9FC0
	.word	0x080B9FD4
	.word	0x080B9FE8
	.word	0x080B9FFC
	.word	0x080BA010
	.word	0x080BA024
	.word	0x00C921E3
	.word	0x68001850
	.word	0xF7964901
	.word	0xE026FD9B
	.word	0x0810763C
	.word	0x00C921E3
	.word	0x68001850
	.word	0xF7964901
	.word	0xE01CFD91
	.word	0x0810766C
	.word	0x00C921E3
	.word	0x68001850
	.word	0xF7964901
	.word	0xE012FD87
	.word	0x0810771C
	.word	0x00C921E3
	.word	0x68001850
	.word	0xF7964901
	.word	0xE008FD7D
	.word	0x08107788
	.word	0x00C921E3
	.word	0x68001850
	.word	0xF7964902
	.byte	0x73
	.byte	0xFD
.L080BA032:
	pop	{r0}
	bx	r0
	.word	0x081077D0
	.size func_080B9FA8, .-func_080B9FA8

@ ------------------------------------------------------------
@ func_080BA03C  @ ROM 0x0BA03C  (170 bytes, 75 ins)  [Stan: func_080BA608 @ 080BA608]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BA03C
	.type func_080BA03C, %function
func_080BA03C:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080088D4
	movs	r1, #8
	ands	r1, r0
	cmp	r1, #0
	beq	.L080BA0E0
	ldr	r1, [pc, #0x4c]
	adds	r0, r4, r1
	movs	r1, #0xb8
	bl	func_08008B74
	ldr	r3, [pc, #0x48]
	adds	r2, r4, r3
	ldrb	r1, [r2]
	cmp	r1, #0
	beq	.L080BA0AC
	movs	r0, #0
	strb	r0, [r2]
	ldr	r1, [pc, #0x3c]
	adds	r0, r4, r1
	ldr	r0, [r0]
	movs	r1, #0x80
	lsls	r1, r1, #1
	strh	r1, [r0, #0x10]
	movs	r2, #0xf5
	lsls	r2, r2, #3
	adds	r0, r4, r2
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	ldr	r3, [pc, #0x2c]
	adds	r0, r4, r3
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	adds	r2, #0xd8
	adds	r0, r4, r2
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	adds	r3, #0xa0
	adds	r0, r4, r3
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	adds	r2, #0xa0
	adds	r0, r4, r2
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	b	.L080BA0E0
	.word	0x00000714
	.word	0x00000B31
	.word	0x000007A4
	.word	0x0000087C
.L080BA0AC:
	ldr	r3, [pc, #0x38]
	adds	r0, r4, r3
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	adds	r3, #4
	adds	r0, r4, r3
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	adds	r3, #0xd4
	adds	r0, r4, r3
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	adds	r3, #4
	adds	r0, r4, r3
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	adds	r3, #0x9c
	adds	r0, r4, r3
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	adds	r3, #4
	adds	r0, r4, r3
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	movs	r0, #1
	strb	r0, [r2]
.L080BA0E0:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x000007A4
	.size func_080BA03C, .-func_080BA03C

@ ------------------------------------------------------------
@ func_080BA0EC  @ ROM 0x0BA0EC  (114 bytes, 54 ins)  [Stan: func_080BA6B8 @ 080BA6B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BA0EC
	.type func_080BA0EC, %function
func_080BA0EC:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080088DC
	adds	r3, r4, #0
	adds	r3, #0x9c
	ldrb	r1, [r3]
	cmp	r1, #1
	bne	.L080BA12C
	ands	r0, r1
	cmp	r0, #0
	beq	.L080BA12C
	adds	r0, r4, #0
	adds	r0, #0x98
	movs	r2, #0
	strb	r1, [r0]
	ldr	r0, [r4, #0x6c]
	cmp	r0, #1
	bhi	.L080BA12C
	strb	r2, [r3]
	adds	r0, r4, #0
	adds	r0, #0x88
	strb	r2, [r0]
	adds	r0, #0x11
	strb	r1, [r0]
	movs	r0, #5
	str	r0, [r4, #0x6c]
	ldr	r1, [pc, #0x3c]
	adds	r0, r4, r1
	movs	r1, #0xcc
	bl	func_08008B74
.L080BA12C:
	adds	r0, r4, #0
	adds	r0, #0xdc
	ldrb	r0, [r0]
	cmp	r0, #1
	bne	.L080BA158
	ldr	r3, [pc, #0x2c]
	adds	r2, r4, r3
	ldrb	r0, [r2]
	adds	r0, #1
	strb	r0, [r2]
	ldrb	r1, [r2]
	adds	r3, #0x20
	adds	r0, r4, r3
	ldrb	r0, [r0]
	subs	r0, #1
	cmp	r1, r0
	ble	.L080BA158
	movs	r0, #0
	strb	r0, [r2]
	adds	r0, r4, #0
	bl	func_080B8CE8
.L080BA158:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0000070C
	.word	0x00000B3A
	.size func_080BA0EC, .-func_080BA0EC

@ ------------------------------------------------------------
@ func_080BA168  @ ROM 0x0BA168  (166 bytes, 79 ins)  [Stan: func_080BA734 @ 080BA734]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BA168
	.type func_080BA168, %function
func_080BA168:
	push	{r4, lr}
	adds	r3, r0, #0
	adds	r0, #0x84
	ldr	r0, [r0]
	cmp	r0, #0
	bge	.L080BA1BC
	adds	r4, r3, #0
	adds	r4, #0x8c
	ldrh	r0, [r4]
	lsrs	r0, r0, #8
	cmp	r0, #0x47
	bhi	.L080BA188
	adds	r1, r3, #0
	adds	r1, #0x95
	movs	r0, #2
	strb	r0, [r1]
.L080BA188:
	movs	r1, #0xc0
	lsls	r1, r1, #2
	adds	r0, r1, #0
	ldrh	r2, [r4]
	adds	r0, r0, r2
	movs	r2, #0
	strh	r0, [r4]
	ldr	r4, [pc, #0x1c]
	adds	r0, r3, r4
	movs	r1, #3
	str	r1, [r0]
	adds	r4, #0x2c
	adds	r0, r3, r4
	str	r2, [r0]
	ldr	r2, [pc, #0x10]
	adds	r0, r3, r2
	str	r1, [r0]
	adds	r4, #0x10
	adds	r1, r3, r4
	movs	r0, #1
	str	r0, [r1]
	b	.L080BA208
	.word	0x00000B14
	.word	0x00000B44
.L080BA1BC:
	adds	r0, r3, #0
	adds	r0, #0xc4
	ldr	r0, [r0]
	cmp	r0, #0
	bge	.L080BA208
	adds	r0, r3, #0
	adds	r0, #0x8c
	ldrh	r0, [r0]
	lsrs	r0, r0, #8
	cmp	r0, #0x47
	bhi	.L080BA1DA
	adds	r1, r3, #0
	adds	r1, #0xd5
	movs	r0, #2
	strb	r0, [r1]
.L080BA1DA:
	adds	r1, r3, #0
	adds	r1, #0xcc
	movs	r2, #0xc0
	lsls	r2, r2, #2
	adds	r0, r2, #0
	ldrh	r4, [r1]
	adds	r0, r0, r4
	strh	r0, [r1]
	ldr	r1, [pc, #0x24]
	adds	r0, r3, r1
	movs	r2, #3
	str	r2, [r0]
	ldr	r4, [pc, #0x20]
	adds	r0, r3, r4
	movs	r1, #1
	str	r1, [r0]
	subs	r4, #4
	adds	r0, r3, r4
	str	r2, [r0]
	movs	r2, #0xb5
	lsls	r2, r2, #4
	adds	r0, r3, r2
	str	r1, [r0]
.L080BA208:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x00000B14
	.word	0x00000B44
	.size func_080BA168, .-func_080BA168

@ ------------------------------------------------------------
@ func_080BA218  @ ROM 0x0BA218  (1204 bytes, 560 ins)  [Stan: func_080BA7E4 @ 080BA7E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BA218
	.type func_080BA218, %function
func_080BA218:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	mov	sb, r0
	str	r1, [sp, #0x28]
	movs	r2, #0
	movs	r3, #0xf9
	lsls	r3, r3, #3
.L080BA22E:
	lsls	r0, r2, #2
	add	r0, sb
	adds	r0, r0, r3
	ldr	r0, [r0]
	strh	r1, [r0, #6]
	adds	r1, #0xf
	adds	r2, #1
	cmp	r2, #4
	bls	.L080BA22E
	movs	r2, #0
	ldr	r4, [sp, #0x28]
	adds	r4, #0x69
	ldr	r0, [sp, #0x28]
	lsls	r0, r0, #5
	str	r0, [sp, #0x44]
	ldr	r3, [pc, #0x94]
	ldr	r1, [sp, #0x28]
	adds	r1, #0x4b
.L080BA252:
	lsls	r0, r2, #2
	add	r0, sb
	adds	r0, r0, r3
	ldr	r0, [r0]
	strh	r1, [r0, #6]
	adds	r1, #0xf
	adds	r2, #1
	cmp	r2, #1
	bls	.L080BA252
	movs	r0, #0x8d
	lsls	r0, r0, #4
	add	r0, sb
	ldr	r0, [r0]
	strh	r4, [r0, #6]
	movs	r1, #0
	mov	r8, r1
.L080BA272:
	mov	r0, sb
	bl	func_08008918
	adds	r5, r0, #0
	mov	r2, r8
	lsls	r1, r2, #5
	mov	r3, sb
	adds	r0, r1, r3
	ldr	r2, [pc, #0x64]
	adds	r0, r0, r2
	ldr	r7, [r0]
	mov	r4, r8
	lsls	r0, r4, #4
	subs	r0, r0, r4
	ldr	r6, [sp, #0x28]
	adds	r3, r0, r6
	mov	r0, sb
	adds	r4, r1, r0
	adds	r4, r4, r2
	ldr	r0, [r4]
	movs	r6, #0
	str	r1, [sp, #0x38]
	cmp	r0, #0
	beq	.L080BA2A4
	ldrh	r6, [r4, #4]
.L080BA2A4:
	lsls	r2, r3, #5
	ldr	r1, [pc, #0x44]
	adds	r2, r2, r1
	mov	r0, sp
	adds	r1, r7, #0
	adds	r3, r6, #0
	bl	func_08008F14
	mov	r2, sp
	str	r2, [sp, #0x2c]
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080BA2F0
	cmp	r1, #0
	beq	.L080BA2D0
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA2D0:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	mov	r7, r8
	lsls	r7, r7, #2
	str	r7, [sp, #0x34]
	movs	r0, #1
	add	r8, r0
	b	.L080BA3BE
	.word	0x08840000
	.word	0x07E40000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080BA2F0:
	str	r1, [sp, #0x48]
	movs	r0, #1
	str	r0, [sp, #0x14]
	ldr	r0, [r5]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x10]
	add	r1, sp, #0x14
	add	r0, sp, #0x10
	cmp	r4, #1
	bhs	.L080BA308
	adds	r0, r1, #0
.L080BA308:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BA326
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080BA32A
	mov	r0, sl
	bl	func_080D3378
	b	.L080BA32A
.L080BA326:
	movs	r0, #0
	mov	sl, r0
.L080BA32A:
	adds	r4, r0, #0
	str	r4, [sp, #0x4c]
	ldr	r2, [r5]
	adds	r3, r4, #0
	mov	r4, r8
	lsls	r4, r4, #2
	str	r4, [sp, #0x34]
	movs	r6, #1
	add	r8, r6
	ldr	r7, [sp, #0x48]
	cmp	r2, r7
	beq	.L080BA35C
.L080BA342:
	cmp	r3, #0
	beq	.L080BA352
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA352:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x48]
	cmp	r2, r0
	bne	.L080BA342
.L080BA35C:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L080BA378
	cmp	r4, #0
	beq	.L080BA374
	adds	r0, r4, #0
	ldr	r1, [sp, #0x2c]
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA374:
	adds	r4, #0x10
	b	.L080BA39A
.L080BA378:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080BA398
.L080BA380:
	cmp	r2, #0
	beq	.L080BA390
	adds	r0, r2, #0
	ldr	r1, [sp, #0x2c]
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA390:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BA380
.L080BA398:
	adds	r4, r2, #0
.L080BA39A:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BA3AA
.L080BA3A4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BA3A4
.L080BA3AA:
	cmp	r0, #0
	beq	.L080BA3B2
	bl	func_080CFAE4
.L080BA3B2:
	ldr	r0, [sp, #0x4c]
	add	r0, sl
	ldr	r7, [sp, #0x4c]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080BA3BE:
	mov	r0, sb
	bl	func_08008928
	adds	r5, r0, #0
	ldr	r0, [sp, #0x38]
	add	r0, sb
	ldr	r1, [pc, #0x98]
	adds	r0, r0, r1
	ldr	r4, [r0]
	ldr	r3, [sp, #0x38]
	add	r3, sb
	adds	r3, r3, r1
	ldr	r0, [r3]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080BA3E0
	ldrh	r2, [r3, #4]
.L080BA3E0:
	ldr	r0, [sp, #0x34]
	add	r0, sb
	movs	r1, #0xf9
	lsls	r1, r1, #3
	adds	r0, r0, r1
	ldr	r3, [r0]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0805E6E0
	mov	r2, r8
	cmp	r2, #4
	bhi	.L080BA3FC
	b	.L080BA272
.L080BA3FC:
	movs	r7, #0
.L080BA3FE:
	mov	r0, sb
	bl	func_08008918
	adds	r5, r0, #0
	lsls	r2, r7, #5
	mov	r3, sb
	adds	r0, r2, r3
	ldr	r1, [pc, #0x58]
	adds	r0, r0, r1
	ldr	r6, [r0]
	adds	r4, r2, r3
	adds	r4, r4, r1
	ldr	r0, [r4]
	movs	r3, #0
	str	r2, [sp, #0x40]
	cmp	r0, #0
	beq	.L080BA422
	ldrh	r3, [r4, #4]
.L080BA422:
	lsls	r0, r7, #4
	subs	r0, r0, r7
	ldr	r4, [sp, #0x28]
	adds	r2, r0, r4
	lsls	r0, r2, #5
	ldr	r1, [pc, #0x3c]
	adds	r2, r0, r1
	mov	r0, sp
	adds	r1, r6, #0
	bl	func_08008F14
	mov	r2, sp
	str	r2, [sp, #0x30]
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080BA470
	cmp	r1, #0
	beq	.L080BA454
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA454:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	lsls	r0, r7, #2
	str	r0, [sp, #0x3c]
	adds	r1, r7, #1
	str	r1, [sp, #0x4c]
	b	.L080BA53E
	.word	0x000007DC
	.word	0x00000894
	.word	0x06010960
.L080BA470:
	str	r1, [sp, #0x48]
	movs	r0, #1
	str	r0, [sp, #0x1c]
	ldr	r0, [r5]
	adds	r2, r1, #0
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x18]
	add	r1, sp, #0x1c
	add	r0, sp, #0x18
	cmp	r4, #1
	bhs	.L080BA48A
	adds	r0, r1, #0
.L080BA48A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BA4A8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080BA4AC
	mov	r0, sl
	bl	func_080D3378
	b	.L080BA4AC
.L080BA4A8:
	movs	r0, #0
	mov	sl, r0
.L080BA4AC:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r2, [r5]
	mov	r3, r8
	lsls	r4, r7, #2
	str	r4, [sp, #0x3c]
	adds	r6, r7, #1
	str	r6, [sp, #0x4c]
	ldr	r7, [sp, #0x48]
	cmp	r2, r7
	beq	.L080BA4DC
.L080BA4C2:
	cmp	r3, #0
	beq	.L080BA4D2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA4D2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x48]
	cmp	r2, r0
	bne	.L080BA4C2
.L080BA4DC:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x1c]
	cmp	r0, #1
	bne	.L080BA4F8
	cmp	r4, #0
	beq	.L080BA4F4
	adds	r0, r4, #0
	ldr	r1, [sp, #0x30]
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA4F4:
	adds	r4, #0x10
	b	.L080BA51A
.L080BA4F8:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080BA518
.L080BA500:
	cmp	r2, #0
	beq	.L080BA510
	adds	r0, r2, #0
	ldr	r1, [sp, #0x30]
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA510:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BA500
.L080BA518:
	adds	r4, r2, #0
.L080BA51A:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BA52A
.L080BA524:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BA524
.L080BA52A:
	cmp	r0, #0
	beq	.L080BA532
	bl	func_080CFAE4
.L080BA532:
	mov	r0, sl
	add	r0, r8
	mov	r7, r8
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080BA53E:
	mov	r0, sb
	bl	func_08008928
	adds	r6, r0, #0
	ldr	r0, [sp, #0x40]
	add	r0, sb
	ldr	r1, [pc, #0x74]
	adds	r0, r0, r1
	ldr	r4, [r0]
	ldr	r2, [sp, #0x40]
	add	r2, sb
	adds	r2, r2, r1
	ldr	r0, [r2]
	movs	r5, #0
	cmp	r0, #0
	beq	.L080BA560
	ldrh	r5, [r2, #4]
.L080BA560:
	ldr	r0, [sp, #0x3c]
	add	r0, sb
	ldr	r1, [pc, #0x5c]
	adds	r0, r0, r1
	ldr	r3, [r0]
	adds	r0, r6, #0
	adds	r1, r4, #0
	adds	r2, r5, #0
	bl	func_0805E6E0
	ldr	r7, [sp, #0x4c]
	cmp	r7, #1
	bhi	.L080BA57C
	b	.L080BA3FE
.L080BA57C:
	mov	r0, sb
	bl	func_08008918
	ldr	r2, [pc, #0x44]
	add	r2, sb
	ldr	r1, [r2]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BA590
	ldrh	r3, [r2, #4]
.L080BA590:
	adds	r5, r0, #0
	ldr	r4, [sp, #0x44]
	ldr	r6, [pc, #0x34]
	adds	r2, r4, r6
	mov	r0, sp
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080BA5D0
	cmp	r1, #0
	beq	.L080BA5B8
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA5B8:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080BA696
	.word	0x0000088C
	.word	0x00000884
	.word	0x000008DC
	.word	0x06010D20
.L080BA5D0:
	str	r1, [sp, #0x48]
	movs	r0, #1
	str	r0, [sp, #0x24]
	ldr	r0, [r5]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x20]
	add	r1, sp, #0x24
	add	r0, sp, #0x20
	cmp	r4, #1
	bhs	.L080BA5EA
	adds	r0, r1, #0
.L080BA5EA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BA608
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BA60C
	mov	r0, r8
	bl	func_080D3378
	b	.L080BA60C
.L080BA608:
	movs	r0, #0
	mov	r8, r0
.L080BA60C:
	adds	r4, r0, #0
	str	r4, [sp, #0x4c]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r6, [sp, #0x48]
	cmp	r2, r6
	beq	.L080BA634
.L080BA61A:
	cmp	r3, #0
	beq	.L080BA62A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA62A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x48]
	cmp	r2, r7
	bne	.L080BA61A
.L080BA634:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x24]
	cmp	r0, #1
	bne	.L080BA650
	cmp	r4, #0
	beq	.L080BA64C
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA64C:
	adds	r4, #0x10
	b	.L080BA672
.L080BA650:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080BA670
.L080BA658:
	cmp	r2, #0
	beq	.L080BA668
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BA668:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BA658
.L080BA670:
	adds	r4, r2, #0
.L080BA672:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BA682
.L080BA67C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BA67C
.L080BA682:
	cmp	r0, #0
	beq	.L080BA68A
	bl	func_080CFAE4
.L080BA68A:
	ldr	r0, [sp, #0x4c]
	add	r0, r8
	ldr	r7, [sp, #0x4c]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080BA696:
	mov	r0, sb
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r3, [pc, #0x2c]
	add	r3, sb
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080BA6AE
	ldrh	r2, [r3, #4]
.L080BA6AE:
	movs	r0, #0x8d
	lsls	r0, r0, #4
	add	r0, sb
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000008D4
	.size func_080BA218, .-func_080BA218

@ ------------------------------------------------------------
@ func_080BA6D0  @ ROM 0x0BA6D0  (3054 bytes, 1394 ins)  [Stan: func_080BAC9C @ 080BAC9C]
@   refs: 0x08107804
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BA6D0
	.type func_080BA6D0, %function
func_080BA6D0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xf0
	mov	sb, r0
	str	r1, [sp, #0x90]
	ldr	r1, [pc, #0x38c]
	mov	r0, sp
	movs	r2, #0x40
	bl	func_080D314C
	movs	r0, #0
	str	r0, [sp, #0x94]
	mov	r1, sp
	adds	r1, #4
	str	r1, [sp, #0xa0]
	mov	r2, sp
	adds	r2, #0x40
	str	r2, [sp, #0xb8]
	ldr	r3, [sp, #0x90]
	str	r3, [sp, #0xe4]
	mov	sl, sb
	ldr	r4, [pc, #0x370]
	add	r4, sb
	mov	r8, r4
.L080BA706:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x368]
	add	r1, sb
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r4, r0, #0
	ldr	r5, [sp, #0x94]
	lsls	r6, r5, #2
	mov	r7, r8
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080BA72E
	bl	func_08000608
.L080BA72E:
	mov	r0, r8
	str	r4, [r0]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	movs	r1, #0
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	mov	r2, sb
	adds	r5, r6, r2
	movs	r7, #0xf9
	lsls	r7, r7, #3
	adds	r5, r5, r7
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080BA766
	bl	func_08000608
.L080BA766:
	str	r4, [r5]
	ldr	r0, [pc, #0x308]
	add	r0, sl
	ldr	r4, [r0]
	mov	r0, sb
	movs	r1, #0
	ldr	r2, [sp, #0x94]
	movs	r3, #0
	bl	func_080BB2C4
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	mov	r3, sb
	adds	r0, r6, r3
	adds	r0, r0, r7
	ldr	r0, [r0]
	add	r4, sp, #0xe4
	ldrh	r4, [r4]
	strh	r4, [r0, #6]
	adds	r0, r6, r3
	adds	r0, r0, r7
	ldr	r5, [r0]
	ldr	r0, [sp, #0x94]
	lsls	r4, r0, #3
	adds	r0, r4, r3
	ldr	r1, [pc, #0x2d8]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r5, #4]
	mov	r2, sb
	adds	r0, r6, r2
	adds	r0, r0, r7
	ldr	r1, [r0]
	movs	r0, #1
	strh	r0, [r1, #8]
	adds	r0, r6, r2
	adds	r0, r0, r7
	ldr	r0, [r0]
	movs	r3, #1
	strb	r3, [r0, #0x18]
	adds	r0, r6, r2
	adds	r0, r0, r7
	ldr	r1, [r0]
	mov	r5, sp
	adds	r0, r5, r4
	ldr	r0, [r0]
	strh	r0, [r1]
	adds	r0, r6, r2
	adds	r0, r0, r7
	ldr	r1, [r0]
	ldr	r7, [sp, #0xa0]
	adds	r4, r7, r4
	ldr	r0, [r4]
	strh	r0, [r1, #2]
	ldr	r0, [sp, #0xe4]
	adds	r0, #0xf
	str	r0, [sp, #0xe4]
	movs	r1, #4
	add	sl, r1
	add	r8, r1
	ldr	r2, [sp, #0x94]
	adds	r2, #1
	str	r2, [sp, #0x94]
	cmp	r2, #4
	ble	.L080BA706
	movs	r3, #0
	str	r3, [sp, #0x94]
	ldr	r4, [sp, #0x90]
	adds	r4, #0x69
	str	r4, [sp, #0xbc]
	ldr	r5, [sp, #0x90]
	lsls	r5, r5, #5
	str	r5, [sp, #0xb0]
	adds	r7, #0x28
	str	r7, [sp, #0xd4]
	mov	r0, sp
	adds	r0, #0x28
	str	r0, [sp, #0xd8]
	ldr	r1, [sp, #0x90]
	adds	r1, #0x4b
	str	r1, [sp, #0xdc]
	mov	r2, sb
	str	r2, [sp, #0xe0]
	ldr	r3, [pc, #0x264]
	add	r3, sb
	mov	sl, r3
.L080BA81E:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x250]
	add	r1, sb
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r4, r0, #0
	ldr	r5, [sp, #0x94]
	lsls	r6, r5, #2
	mov	r7, sl
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080BA846
	bl	func_08000608
.L080BA846:
	mov	r0, sl
	str	r4, [r0]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	mov	r8, r1
	mov	r2, r8
	strh	r2, [r4]
	strh	r2, [r4, #2]
	strh	r2, [r4, #4]
	strh	r2, [r4, #6]
	strh	r2, [r4, #8]
	mov	r3, r8
	str	r3, [r4, #0xc]
	movs	r5, #0
	strb	r5, [r4, #0x10]
	strb	r5, [r4, #0x11]
	str	r3, [r4, #0x14]
	strb	r5, [r4, #0x18]
	mov	r7, sb
	adds	r5, r6, r7
	ldr	r7, [pc, #0x20c]
	adds	r5, r5, r7
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080BA882
	bl	func_08000608
.L080BA882:
	str	r4, [r5]
	ldr	r1, [sp, #0xe0]
	ldr	r2, [pc, #0x1f8]
	adds	r0, r1, r2
	ldr	r4, [r0]
	movs	r0, #0xb4
	lsls	r0, r0, #4
	add	r0, sb
	adds	r0, r0, r6
	ldr	r3, [r0]
	mov	r0, sb
	movs	r1, #1
	ldr	r2, [sp, #0x94]
	bl	func_080BB2C4
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	mov	r3, sb
	adds	r0, r6, r3
	adds	r0, r0, r7
	ldr	r0, [r0]
	add	r4, sp, #0xdc
	ldrh	r4, [r4]
	strh	r4, [r0, #6]
	adds	r0, r6, r3
	adds	r0, r0, r7
	ldr	r4, [r0]
	ldr	r5, [sp, #0x94]
	lsls	r0, r5, #3
	add	r0, sb
	ldr	r1, [pc, #0x1c0]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	mov	r2, sb
	adds	r0, r6, r2
	adds	r0, r0, r7
	ldr	r0, [r0]
	movs	r3, #1
	strh	r3, [r0, #8]
	adds	r0, r6, r2
	adds	r0, r0, r7
	ldr	r0, [r0]
	movs	r4, #1
	strb	r4, [r0, #0x18]
	adds	r0, r6, r2
	adds	r0, r0, r7
	ldr	r1, [r0]
	ldr	r5, [sp, #0xd8]
	ldr	r0, [r5]
	strh	r0, [r1]
	adds	r0, r6, r2
	adds	r0, r0, r7
	ldr	r1, [r0]
	ldr	r7, [sp, #0xd4]
	ldr	r0, [r7]
	strh	r0, [r1, #2]
	adds	r0, r7, #0
	adds	r0, #8
	str	r0, [sp, #0xd4]
	adds	r5, #8
	str	r5, [sp, #0xd8]
	ldr	r1, [sp, #0xdc]
	adds	r1, #0xf
	str	r1, [sp, #0xdc]
	ldr	r2, [sp, #0xe0]
	adds	r2, #4
	str	r2, [sp, #0xe0]
	movs	r3, #4
	add	sl, r3
	ldr	r4, [sp, #0x94]
	adds	r4, #1
	str	r4, [sp, #0x94]
	cmp	r4, #1
	bgt	.L080BA926
	b	.L080BA81E
.L080BA926:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x148]
	add	r1, sb
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r5, r0, #0
	ldr	r4, [pc, #0x14c]
	add	r4, sb
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080BA94C
	bl	func_08000608
.L080BA94C:
	str	r5, [r4]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r5, r0, #0
	movs	r0, #0
	mov	r7, r8
	strh	r7, [r5]
	mov	r1, r8
	strh	r1, [r5, #2]
	strh	r1, [r5, #4]
	strh	r1, [r5, #6]
	strh	r1, [r5, #8]
	mov	r2, r8
	str	r2, [r5, #0xc]
	strb	r0, [r5, #0x10]
	strb	r0, [r5, #0x11]
	str	r2, [r5, #0x14]
	strb	r0, [r5, #0x18]
	movs	r6, #0x8d
	lsls	r6, r6, #4
	add	r6, sb
	ldr	r0, [r6]
	cmp	r5, r0
	beq	.L080BA982
	bl	func_08000608
.L080BA982:
	str	r5, [r6]
	ldr	r4, [r4]
	movs	r0, #0xb5
	lsls	r0, r0, #4
	add	r0, sb
	ldr	r3, [r0]
	mov	r0, sb
	movs	r1, #2
	movs	r2, #0
	bl	func_080BB2C4
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r0, [r6]
	add	r3, sp, #0xbc
	ldrh	r3, [r3]
	strh	r3, [r0, #6]
	ldr	r4, [r6]
	ldr	r0, [pc, #0xe0]
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	ldr	r0, [r6]
	movs	r1, #1
	strh	r1, [r0, #8]
	ldr	r0, [r6]
	strb	r1, [r0, #0x18]
	ldr	r1, [r6]
	ldr	r0, [sp, #0x38]
	strh	r0, [r1]
	ldr	r1, [r6]
	ldr	r0, [sp, #0x3c]
	strh	r0, [r1, #2]
	movs	r4, #0
	str	r4, [sp, #0x94]
	ldr	r5, [sp, #0xb8]
	str	r5, [sp, #0x98]
	movs	r7, #0
	str	r7, [sp, #0xc0]
	ldr	r0, [pc, #0x9c]
	add	r0, sb
	str	r0, [sp, #0xc4]
	ldr	r1, [sp, #0x90]
	lsls	r0, r1, #5
	ldr	r2, [pc, #0xac]
	adds	r2, r0, r2
	str	r2, [sp, #0xc8]
	ldr	r3, [pc, #0x84]
	add	r3, sb
	str	r3, [sp, #0xcc]
	ldr	r4, [pc, #0xa4]
	add	r4, sb
	str	r4, [sp, #0xd0]
.L080BA9F8:
	ldr	r5, [sp, #0xcc]
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x98]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r1, [sp, #0xd0]
	ldr	r0, [sp, #0x98]
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r4, r5, r7}
	stm	r1!, {r4, r5, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r0, sb
	bl	func_08008918
	adds	r2, r0, #0
	ldr	r4, [sp, #0xd0]
	ldr	r0, [r4, #8]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BAA42
	ldrh	r3, [r4, #0xc]
.L080BAA42:
	adds	r6, r2, #0
	ldr	r0, [sp, #0x98]
	ldr	r2, [sp, #0xc8]
	bl	func_08008F14
	ldr	r5, [sp, #0x98]
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BAA9C
	cmp	r1, #0
	beq	.L080BAA68
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAA68:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BAB62
	.word	0x08107804
	.word	0x000007B4
	.word	0x0000077C
	.word	0x0000073C
	.word	0x0000087C
	.word	0x00000884
	.word	0x00000764
	.word	0x000008CC
	.word	0x00000774
	.word	0x06010000
	.word	0x000007DC
.L080BAA9C:
	str	r1, [sp, #0xe8]
	movs	r0, #1
	str	r0, [sp, #0x64]
	ldr	r0, [r6]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x60]
	add	r1, sp, #0x64
	add	r0, sp, #0x60
	cmp	r4, #1
	bhs	.L080BAAB6
	adds	r0, r1, #0
.L080BAAB6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BAAD4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BAAD8
	mov	r0, r8
	bl	func_080D3378
	b	.L080BAAD8
.L080BAAD4:
	movs	r0, #0
	mov	r8, r0
.L080BAAD8:
	adds	r5, r0, #0
	str	r5, [sp, #0xec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0xe8]
	cmp	r2, r5
	beq	.L080BAB00
.L080BAAE6:
	cmp	r3, #0
	beq	.L080BAAF6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAAF6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0xe8]
	cmp	r2, r7
	bne	.L080BAAE6
.L080BAB00:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x64]
	cmp	r0, #1
	bne	.L080BAB1C
	cmp	r5, #0
	beq	.L080BAB18
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAB18:
	adds	r5, #0x10
	b	.L080BAB3E
.L080BAB1C:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BAB3C
.L080BAB24:
	cmp	r2, #0
	beq	.L080BAB34
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAB34:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BAB24
.L080BAB3C:
	adds	r5, r2, #0
.L080BAB3E:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BAB4E
.L080BAB48:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BAB48
.L080BAB4E:
	cmp	r0, #0
	beq	.L080BAB56
	bl	func_080CFAE4
.L080BAB56:
	ldr	r0, [sp, #0xec]
	add	r0, r8
	ldr	r7, [sp, #0xec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BAB62:
	mov	r0, sb
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r0, [sp, #0xc0]
	add	r0, sb
	ldr	r4, [pc, #0x50]
	adds	r0, r0, r4
	ldr	r5, [r0]
	ldr	r0, [sp, #0xc4]
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r1, [sp, #0xc0]
	add	r1, sb
	adds	r1, r1, r4
	ldr	r0, [r1]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BAB8E
	ldrh	r3, [r1, #4]
.L080BAB8E:
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x30]
	adds	r2, r2, r1
	add	r0, sp, #0x40
	adds	r1, r5, #0
	bl	func_08008F14
	ldr	r2, [sp, #0xb8]
	mov	sl, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BABC8
	cmp	r1, #0
	beq	.L080BABB8
	adds	r0, r1, #0
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BABB8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BAC8A
	.word	0x000007EC
	.word	0x05000200
.L080BABC8:
	str	r1, [sp, #0xe8]
	movs	r0, #1
	str	r0, [sp, #0x6c]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x68]
	add	r1, sp, #0x6c
	add	r0, sp, #0x68
	cmp	r4, #1
	bhs	.L080BABE2
	adds	r0, r1, #0
.L080BABE2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BAC00
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BAC04
	mov	r0, r8
	bl	func_080D3378
	b	.L080BAC04
.L080BAC00:
	movs	r0, #0
	mov	r8, r0
.L080BAC04:
	adds	r5, r0, #0
	str	r5, [sp, #0xec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080BAC22
.L080BAC0E:
	cmp	r3, #0
	beq	.L080BAC1E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAC1E:
	adds	r2, #0x10
	adds	r3, #0x10
.L080BAC22:
	ldr	r0, [sp, #0xe8]
	cmp	r2, r0
	bne	.L080BAC0E
	adds	r5, r3, #0
	ldr	r0, [sp, #0x6c]
	cmp	r0, #1
	bne	.L080BAC44
	cmp	r5, #0
	beq	.L080BAC40
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAC40:
	adds	r5, #0x10
	b	.L080BAC66
.L080BAC44:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BAC64
.L080BAC4C:
	cmp	r2, #0
	beq	.L080BAC5C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAC5C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BAC4C
.L080BAC64:
	adds	r5, r2, #0
.L080BAC66:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BAC76
.L080BAC70:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BAC70
.L080BAC76:
	cmp	r0, #0
	beq	.L080BAC7E
	bl	func_080CFAE4
.L080BAC7E:
	ldr	r0, [sp, #0xec]
	add	r0, r8
	ldr	r7, [sp, #0xec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BAC8A:
	mov	r0, sb
	bl	func_08008928
	adds	r5, r0, #0
	ldr	r0, [sp, #0xc0]
	add	r0, sb
	ldr	r1, [pc, #0x108]
	adds	r0, r0, r1
	ldr	r4, [r0]
	ldr	r3, [sp, #0xc0]
	add	r3, sb
	adds	r3, r3, r1
	ldr	r0, [r3]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080BACAC
	ldrh	r2, [r3, #4]
.L080BACAC:
	ldr	r0, [sp, #0xcc]
	ldr	r3, [r0, #0x14]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0805E6E0
	ldr	r1, [sp, #0xc0]
	adds	r1, #0x20
	str	r1, [sp, #0xc0]
	ldr	r2, [sp, #0xc4]
	adds	r2, #8
	str	r2, [sp, #0xc4]
	ldr	r3, [sp, #0xc8]
	movs	r4, #0xf0
	lsls	r4, r4, #1
	adds	r3, r3, r4
	str	r3, [sp, #0xc8]
	ldr	r5, [sp, #0xcc]
	adds	r5, #4
	str	r5, [sp, #0xcc]
	ldr	r7, [sp, #0xd0]
	adds	r7, #0x20
	str	r7, [sp, #0xd0]
	ldr	r0, [sp, #0x94]
	adds	r0, #1
	str	r0, [sp, #0x94]
	cmp	r0, #4
	bgt	.L080BACE6
	b	.L080BA9F8
.L080BACE6:
	movs	r1, #0
	str	r1, [sp, #0x94]
	ldr	r2, [sp, #0xb8]
	str	r2, [sp, #0x9c]
.L080BACEE:
	ldr	r3, [sp, #0x94]
	lsls	r3, r3, #5
	mov	r8, r3
	mov	r5, r8
	add	r5, sb
	ldr	r7, [pc, #0xa8]
	adds	r4, r5, r7
	ldr	r0, [sp, #0x94]
	lsls	r6, r0, #2
	mov	r1, sb
	adds	r0, r6, r1
	ldr	r2, [pc, #0xa0]
	adds	r0, r0, r2
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x9c]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x9c]
	ldm	r0!, {r1, r3, r7}
	stm	r4!, {r1, r3, r7}
	ldm	r0!, {r2, r3, r7}
	stm	r4!, {r2, r3, r7}
	ldm	r0!, {r1, r2}
	stm	r4!, {r1, r2}
	mov	r0, sb
	bl	func_08008918
	adds	r2, r0, #0
	ldr	r3, [pc, #0x68]
	adds	r5, r5, r3
	ldr	r0, [r5]
	adds	r1, r0, #0
	movs	r3, #0
	str	r6, [sp, #0xa8]
	mov	r4, r8
	str	r4, [sp, #0xb4]
	cmp	r1, #0
	beq	.L080BAD56
	ldrh	r3, [r5, #4]
.L080BAD56:
	adds	r6, r2, #0
	ldr	r5, [sp, #0x94]
	lsls	r0, r5, #4
	subs	r0, r0, r5
	ldr	r7, [sp, #0x90]
	adds	r2, r0, r7
	lsls	r0, r2, #5
	ldr	r4, [pc, #0x48]
	adds	r2, r0, r4
	ldr	r0, [sp, #0x9c]
	bl	func_08008F14
	ldr	r5, [sp, #0x9c]
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BADB4
	cmp	r1, #0
	beq	.L080BAD8A
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAD8A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r4, [sp, #0x94]
	lsls	r4, r4, #3
	str	r4, [sp, #0xac]
	ldr	r5, [sp, #0x94]
	adds	r5, #1
	str	r5, [sp, #0xa4]
	b	.L080BAE86
	.word	0x07DC0000
	.word	0x088C0000
	.word	0x087C0000
	.word	0x08940000
	.word	0x09600000
	.byte	0x01
	.byte	0x06
.L080BADB4:
	str	r1, [sp, #0xe8]
	movs	r0, #1
	str	r0, [sp, #0x74]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x70]
	add	r1, sp, #0x74
	add	r0, sp, #0x70
	cmp	r4, #1
	bhs	.L080BADCE
	adds	r0, r1, #0
.L080BADCE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BADEC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BADF0
	mov	r0, r8
	bl	func_080D3378
	b	.L080BADF0
.L080BADEC:
	movs	r0, #0
	mov	r8, r0
.L080BADF0:
	adds	r5, r0, #0
	str	r5, [sp, #0xec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r0, [sp, #0x94]
	lsls	r0, r0, #3
	str	r0, [sp, #0xac]
	ldr	r1, [sp, #0x94]
	adds	r1, #1
	str	r1, [sp, #0xa4]
	ldr	r4, [sp, #0xe8]
	cmp	r2, r4
	beq	.L080BAE24
.L080BAE0A:
	cmp	r3, #0
	beq	.L080BAE1A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAE1A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0xe8]
	cmp	r2, r5
	bne	.L080BAE0A
.L080BAE24:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x74]
	cmp	r0, #1
	bne	.L080BAE40
	cmp	r5, #0
	beq	.L080BAE3C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAE3C:
	adds	r5, #0x10
	b	.L080BAE62
.L080BAE40:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BAE60
.L080BAE48:
	cmp	r2, #0
	beq	.L080BAE58
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAE58:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BAE48
.L080BAE60:
	adds	r5, r2, #0
.L080BAE62:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BAE72
.L080BAE6C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BAE6C
.L080BAE72:
	cmp	r0, #0
	beq	.L080BAE7A
	bl	func_080CFAE4
.L080BAE7A:
	ldr	r0, [sp, #0xec]
	add	r0, r8
	ldr	r1, [sp, #0xec]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BAE86:
	mov	r0, sb
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r0, [sp, #0xb4]
	add	r0, sb
	ldr	r4, [pc, #0x58]
	adds	r0, r0, r4
	ldr	r5, [r0]
	ldr	r0, [sp, #0xac]
	add	r0, sb
	ldr	r2, [pc, #0x50]
	adds	r0, r0, r2
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r1, [sp, #0xb4]
	add	r1, sb
	adds	r1, r1, r4
	ldr	r0, [r1]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BAEB8
	ldrh	r3, [r1, #4]
.L080BAEB8:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	add	r0, sp, #0x40
	adds	r1, r5, #0
	bl	func_08008F14
	ldr	r5, [sp, #0xb8]
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BAEF8
	cmp	r1, #0
	beq	.L080BAEE2
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAEE2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BAFBE
	.word	0x089C0000
	.word	0x07640000
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L080BAEF8:
	str	r1, [sp, #0xe8]
	movs	r0, #1
	str	r0, [sp, #0x7c]
	ldr	r0, [r6]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x78]
	add	r1, sp, #0x7c
	add	r0, sp, #0x78
	cmp	r4, #1
	bhs	.L080BAF12
	adds	r0, r1, #0
.L080BAF12:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BAF30
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BAF34
	mov	r0, r8
	bl	func_080D3378
	b	.L080BAF34
.L080BAF30:
	movs	r0, #0
	mov	r8, r0
.L080BAF34:
	adds	r5, r0, #0
	str	r5, [sp, #0xec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0xe8]
	cmp	r2, r5
	beq	.L080BAF5C
.L080BAF42:
	cmp	r3, #0
	beq	.L080BAF52
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAF52:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0xe8]
	cmp	r2, r7
	bne	.L080BAF42
.L080BAF5C:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x7c]
	cmp	r0, #1
	bne	.L080BAF78
	cmp	r5, #0
	beq	.L080BAF74
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAF74:
	adds	r5, #0x10
	b	.L080BAF9A
.L080BAF78:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BAF98
.L080BAF80:
	cmp	r2, #0
	beq	.L080BAF90
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BAF90:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BAF80
.L080BAF98:
	adds	r5, r2, #0
.L080BAF9A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BAFAA
.L080BAFA4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BAFA4
.L080BAFAA:
	cmp	r0, #0
	beq	.L080BAFB2
	bl	func_080CFAE4
.L080BAFB2:
	ldr	r0, [sp, #0xec]
	add	r0, r8
	ldr	r7, [sp, #0xec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BAFBE:
	mov	r0, sb
	bl	func_08008928
	adds	r5, r0, #0
	ldr	r0, [sp, #0xb4]
	add	r0, sb
	ldr	r1, [pc, #0xb0]
	adds	r0, r0, r1
	ldr	r4, [r0]
	ldr	r3, [sp, #0xb4]
	add	r3, sb
	adds	r3, r3, r1
	ldr	r0, [r3]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080BAFE0
	ldrh	r2, [r3, #4]
.L080BAFE0:
	ldr	r0, [sp, #0xa8]
	add	r0, sb
	ldr	r1, [pc, #0x98]
	adds	r0, r0, r1
	ldr	r3, [r0]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0805E6E0
	ldr	r2, [sp, #0xa4]
	str	r2, [sp, #0x94]
	cmp	r2, #1
	bgt	.L080BAFFC
	b	.L080BACEE
.L080BAFFC:
	ldr	r4, [pc, #0x84]
	add	r4, sb
	ldr	r0, [pc, #0x84]
	add	r0, sb
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0xb8]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0xb8]
	ldm	r0!, {r3, r5, r7}
	stm	r4!, {r3, r5, r7}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r5, r7}
	stm	r4!, {r5, r7}
	mov	r0, sb
	bl	func_08008918
	ldr	r2, [pc, #0x50]
	add	r2, sb
	ldr	r1, [r2]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BB048
	ldrh	r3, [r2, #4]
.L080BB048:
	adds	r6, r0, #0
	ldr	r0, [sp, #0xb0]
	ldr	r4, [pc, #0x40]
	adds	r2, r0, r4
	ldr	r0, [sp, #0xb8]
	bl	func_08008F14
	ldr	r5, [sp, #0xb8]
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BB094
	cmp	r1, #0
	beq	.L080BB072
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB072:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BB15C
	.word	0x088C0000
	.word	0x08840000
	.word	0x08D40000
	.word	0x08CC0000
	.word	0x08DC0000
	.word	0x0D200000
	.byte	0x01
	.byte	0x06
.L080BB094:
	str	r1, [sp, #0xe8]
	movs	r0, #1
	add	r1, sp, #0x84
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0xe8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x80
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080BB0B0
	adds	r0, r1, #0
.L080BB0B0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BB0CE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BB0D2
	mov	r0, r8
	bl	func_080D3378
	b	.L080BB0D2
.L080BB0CE:
	movs	r0, #0
	mov	r8, r0
.L080BB0D2:
	adds	r5, r0, #0
	str	r5, [sp, #0xec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0xe8]
	cmp	r2, r5
	beq	.L080BB0FA
.L080BB0E0:
	cmp	r3, #0
	beq	.L080BB0F0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB0F0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0xe8]
	cmp	r2, r7
	bne	.L080BB0E0
.L080BB0FA:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x84]
	cmp	r1, #1
	bne	.L080BB116
	cmp	r5, #0
	beq	.L080BB112
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB112:
	adds	r5, #0x10
	b	.L080BB138
.L080BB116:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BB136
.L080BB11E:
	cmp	r2, #0
	beq	.L080BB12E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB12E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BB11E
.L080BB136:
	adds	r5, r2, #0
.L080BB138:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BB148
.L080BB142:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BB142
.L080BB148:
	cmp	r0, #0
	beq	.L080BB150
	bl	func_080CFAE4
.L080BB150:
	ldr	r0, [sp, #0xec]
	add	r0, r8
	ldr	r7, [sp, #0xec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BB15C:
	mov	r0, sb
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r4, [pc, #0x4c]
	add	r4, sb
	ldr	r7, [r4]
	ldr	r0, [pc, #0x4c]
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BB180
	ldrh	r3, [r4, #4]
.L080BB180:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x34]
	adds	r2, r2, r0
	add	r0, sp, #0x40
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r1, [sp, #0xb8]
	mov	r8, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BB1C0
	cmp	r1, #0
	beq	.L080BB1AC
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB1AC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BB288
	.word	0x000008E4
	.word	0x00000774
	.word	0x05000200
.L080BB1C0:
	str	r1, [sp, #0xe8]
	movs	r0, #1
	add	r1, sp, #0x8c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0xe8]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x88
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080BB1DC
	adds	r0, r1, #0
.L080BB1DC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BB1FA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080BB1FE
	mov	r0, sl
	bl	func_080D3378
	b	.L080BB1FE
.L080BB1FA:
	movs	r0, #0
	mov	sl, r0
.L080BB1FE:
	adds	r5, r0, #0
	str	r5, [sp, #0xec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xe8]
	cmp	r2, r7
	beq	.L080BB226
.L080BB20C:
	cmp	r3, #0
	beq	.L080BB21C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB21C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xe8]
	cmp	r2, r0
	bne	.L080BB20C
.L080BB226:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x8c]
	cmp	r1, #1
	bne	.L080BB242
	cmp	r5, #0
	beq	.L080BB23E
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB23E:
	adds	r5, #0x10
	b	.L080BB264
.L080BB242:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BB262
.L080BB24A:
	cmp	r2, #0
	beq	.L080BB25A
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB25A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BB24A
.L080BB262:
	adds	r5, r2, #0
.L080BB264:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BB274
.L080BB26E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BB26E
.L080BB274:
	cmp	r0, #0
	beq	.L080BB27C
	bl	func_080CFAE4
.L080BB27C:
	ldr	r0, [sp, #0xec]
	add	r0, sl
	ldr	r7, [sp, #0xec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BB288:
	mov	r0, sb
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r3, [pc, #0x2c]
	add	r3, sb
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080BB2A0
	ldrh	r2, [r3, #4]
.L080BB2A0:
	movs	r0, #0x8d
	lsls	r0, r0, #4
	add	r0, sb
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	add	sp, #0xf0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000008D4
	.size func_080BA6D0, .-func_080BA6D0

@ ------------------------------------------------------------
@ func_080BB2C4  @ ROM 0x0BB2C4  (86 bytes, 36 ins)  [Stan: func_080BB890 @ 080BB890]
@   refs: 0x08107844, 0x0810784E, 0x0810786E
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BB2C4
	.type func_080BB2C4, %function
func_080BB2C4:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0
	cmp	r1, #1
	beq	.L080BB2E8
	cmp	r1, #1
	bgt	.L080BB2D8
	cmp	r1, #0
	beq	.L080BB2DE
	b	.L080BB314
.L080BB2D8:
	cmp	r1, #2
	beq	.L080BB30C
	b	.L080BB314
.L080BB2DE:
	ldr	r1, [pc, #4]
	lsls	r0, r2, #1
	b	.L080BB310
	.word	0x08107844
.L080BB2E8:
	cmp	r2, #0
	beq	.L080BB2F4
	ldr	r1, [pc, #0x14]
	adds	r0, r4, r1
	ldr	r0, [r0]
	adds	r2, r2, r0
.L080BB2F4:
	ldr	r0, [pc, #0x10]
	lsls	r1, r3, #1
	lsls	r2, r2, #3
	adds	r1, r1, r2
	adds	r1, r1, r0
	ldrh	r0, [r1]
	b	.L080BB314
	.word	0x0B180000
	.word	0x784E0000
	.byte	0x10
	.byte	0x08
.L080BB30C:
	ldr	r1, [pc, #0xc]
	lsls	r0, r3, #1
.L080BB310:
	adds	r0, r0, r1
	ldrh	r0, [r0]
.L080BB314:
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x0810786E
	.size func_080BB2C4, .-func_080BB2C4

@ ------------------------------------------------------------
@ func_080BB320  @ ROM 0x0BB320  (2404 bytes, 1097 ins)  [Stan: func_080BB8EC @ 080BB8EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BB320
	.type func_080BB320, %function
func_080BB320:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x84
	mov	r8, r0
	str	r1, [sp, #0x50]
	movs	r0, #0
	str	r0, [sp, #0x54]
	movs	r1, #0
	str	r1, [sp, #0x68]
	ldr	r2, [pc, #0x9c]
	add	r2, r8
	str	r2, [sp, #0x6c]
	ldr	r3, [sp, #0x50]
	str	r3, [sp, #0x70]
	ldr	r4, [pc, #0x98]
	add	r4, r8
	str	r4, [sp, #0x74]
	ldr	r5, [pc, #0x94]
	add	r5, r8
	str	r5, [sp, #0x78]
.L080BB34E:
	ldr	r7, [sp, #0x74]
	ldr	r0, [r7]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080BB35E
	b	.L080BB5DA
.L080BB35E:
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sp
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r1, [sp, #0x78]
	mov	r0, sp
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	mov	r0, r8
	bl	func_08008918
	adds	r2, r0, #0
	ldr	r5, [sp, #0x78]
	ldr	r0, [r5, #8]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BB3A6
	ldrh	r3, [r5, #0xc]
.L080BB3A6:
	adds	r6, r2, #0
	ldr	r7, [sp, #0x70]
	lsls	r2, r7, #5
	ldr	r0, [pc, #0x34]
	adds	r2, r2, r0
	mov	r0, sp
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BB3E8
	cmp	r1, #0
	beq	.L080BB3D0
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB3D0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BB4AE
	.word	0x0000073C
	.word	0x000007B4
	.word	0x000007DC
	.word	0x06010000
.L080BB3E8:
	str	r1, [sp, #0x7c]
	movs	r0, #1
	str	r0, [sp, #0x24]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x20]
	add	r1, sp, #0x24
	add	r0, sp, #0x20
	cmp	r4, #1
	bhs	.L080BB402
	adds	r0, r1, #0
.L080BB402:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BB420
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BB424
	mov	r0, sb
	bl	func_080D3378
	b	.L080BB424
.L080BB420:
	movs	r0, #0
	mov	sb, r0
.L080BB424:
	adds	r5, r0, #0
	str	r5, [sp, #0x80]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x7c]
	cmp	r2, r7
	beq	.L080BB44C
.L080BB432:
	cmp	r3, #0
	beq	.L080BB442
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB442:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x7c]
	cmp	r2, r0
	bne	.L080BB432
.L080BB44C:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x24]
	cmp	r0, #1
	bne	.L080BB468
	cmp	r5, #0
	beq	.L080BB464
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB464:
	adds	r5, #0x10
	b	.L080BB48A
.L080BB468:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BB488
.L080BB470:
	cmp	r2, #0
	beq	.L080BB480
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB480:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BB470
.L080BB488:
	adds	r5, r2, #0
.L080BB48A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BB49A
.L080BB494:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BB494
.L080BB49A:
	cmp	r0, #0
	beq	.L080BB4A2
	bl	func_080CFAE4
.L080BB4A2:
	ldr	r0, [sp, #0x80]
	add	r0, sb
	ldr	r7, [sp, #0x80]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BB4AE:
	mov	r0, r8
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r0, [sp, #0x68]
	add	r0, r8
	ldr	r4, [pc, #0x50]
	adds	r0, r0, r4
	ldr	r5, [r0]
	ldr	r0, [sp, #0x6c]
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r1, [sp, #0x68]
	add	r1, r8
	adds	r1, r1, r4
	ldr	r0, [r1]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BB4DA
	ldrh	r3, [r1, #4]
.L080BB4DA:
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x30]
	adds	r2, r2, r1
	mov	r0, sp
	adds	r1, r5, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BB514
	cmp	r1, #0
	beq	.L080BB502
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB502:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BB5DA
	.word	0x07EC0000
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L080BB514:
	str	r1, [sp, #0x7c]
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r1, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L080BB52E
	adds	r0, r1, #0
.L080BB52E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BB54C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BB550
	mov	r0, sb
	bl	func_080D3378
	b	.L080BB550
.L080BB54C:
	movs	r0, #0
	mov	sb, r0
.L080BB550:
	adds	r5, r0, #0
	str	r5, [sp, #0x80]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x7c]
	cmp	r2, r7
	beq	.L080BB578
.L080BB55E:
	cmp	r3, #0
	beq	.L080BB56E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB56E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x7c]
	cmp	r2, r0
	bne	.L080BB55E
.L080BB578:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L080BB594
	cmp	r5, #0
	beq	.L080BB590
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB590:
	adds	r5, #0x10
	b	.L080BB5B6
.L080BB594:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BB5B4
.L080BB59C:
	cmp	r2, #0
	beq	.L080BB5AC
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB5AC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BB59C
.L080BB5B4:
	adds	r5, r2, #0
.L080BB5B6:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BB5C6
.L080BB5C0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BB5C0
.L080BB5C6:
	cmp	r0, #0
	beq	.L080BB5CE
	bl	func_080CFAE4
.L080BB5CE:
	ldr	r0, [sp, #0x80]
	add	r0, sb
	ldr	r7, [sp, #0x80]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BB5DA:
	mov	r0, r8
	bl	func_08008928
	adds	r5, r0, #0
	ldr	r0, [sp, #0x68]
	add	r0, r8
	ldr	r1, [pc, #0x144]
	adds	r0, r0, r1
	ldr	r4, [r0]
	ldr	r3, [sp, #0x68]
	add	r3, r8
	adds	r3, r3, r1
	ldr	r0, [r3]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080BB5FC
	ldrh	r2, [r3, #4]
.L080BB5FC:
	ldr	r0, [sp, #0x74]
	ldr	r3, [r0, #0x14]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0805E6E0
	ldr	r1, [sp, #0x68]
	adds	r1, #0x20
	str	r1, [sp, #0x68]
	ldr	r2, [sp, #0x6c]
	adds	r2, #8
	str	r2, [sp, #0x6c]
	ldr	r3, [sp, #0x70]
	adds	r3, #0xf
	str	r3, [sp, #0x70]
	ldr	r4, [sp, #0x74]
	adds	r4, #4
	str	r4, [sp, #0x74]
	ldr	r5, [sp, #0x78]
	adds	r5, #0x20
	str	r5, [sp, #0x78]
	ldr	r7, [sp, #0x54]
	adds	r7, #1
	str	r7, [sp, #0x54]
	cmp	r7, #4
	bgt	.L080BB632
	b	.L080BB34E
.L080BB632:
	movs	r0, #0
	str	r0, [sp, #0x54]
.L080BB636:
	ldr	r2, [sp, #0x54]
	lsls	r1, r2, #2
	ldr	r0, [pc, #0xf4]
	add	r0, r8
	adds	r6, r0, r1
	movs	r0, #0xb4
	lsls	r0, r0, #4
	add	r0, r8
	adds	r5, r0, r1
	ldr	r0, [r6]
	ldr	r3, [r5]
	str	r1, [sp, #0x5c]
	cmp	r0, r3
	beq	.L080BB674
	adds	r0, r1, #0
	add	r0, r8
	ldr	r4, [pc, #0xdc]
	adds	r0, r0, r4
	ldr	r4, [r0]
	mov	r0, r8
	movs	r1, #1
	bl	func_080BB2C4
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r0, [r5]
	str	r0, [r6]
.L080BB674:
	ldr	r0, [sp, #0x5c]
	add	r0, r8
	ldr	r5, [pc, #0xb8]
	adds	r0, r0, r5
	ldr	r0, [r0]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	ldr	r7, [sp, #0x54]
	lsls	r7, r7, #5
	str	r7, [sp, #0x64]
	ldr	r1, [sp, #0x54]
	adds	r1, #1
	str	r1, [sp, #0x58]
	ldr	r1, [sp, #0x5c]
	add	r1, r8
	cmp	r0, #0
	blt	.L080BB69A
	b	.L080BB946
.L080BB69A:
	adds	r5, r7, #0
	add	r5, r8
	ldr	r2, [pc, #0x98]
	adds	r4, r5, r2
	ldr	r3, [pc, #0x90]
	adds	r0, r1, r3
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sp
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sp
	ldm	r0!, {r1, r2, r7}
	stm	r4!, {r1, r2, r7}
	ldm	r0!, {r1, r3, r7}
	stm	r4!, {r1, r3, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	mov	r0, r8
	bl	func_08008918
	ldr	r4, [pc, #0x5c]
	adds	r5, r5, r4
	ldr	r1, [r5]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BB6EA
	ldrh	r3, [r5, #4]
.L080BB6EA:
	adds	r6, r0, #0
	ldr	r5, [sp, #0x54]
	lsls	r0, r5, #4
	subs	r0, r0, r5
	ldr	r7, [sp, #0x50]
	adds	r2, r0, r7
	lsls	r0, r2, #5
	ldr	r4, [pc, #0x44]
	adds	r2, r0, r4
	mov	r0, sp
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BB744
	cmp	r1, #0
	beq	.L080BB71C
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB71C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r3, [sp, #0x54]
	lsls	r3, r3, #3
	str	r3, [sp, #0x60]
	b	.L080BB812
	.word	0x07DC0000
	.word	0x0B480000
	.word	0x087C0000
	.word	0x088C0000
	.word	0x08940000
	.word	0x09600000
	.byte	0x01
	.byte	0x06
.L080BB744:
	str	r1, [sp, #0x7c]
	movs	r0, #1
	str	r0, [sp, #0x34]
	ldr	r0, [r6]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x30]
	add	r1, sp, #0x34
	add	r0, sp, #0x30
	cmp	r4, #1
	bhs	.L080BB75E
	adds	r0, r1, #0
.L080BB75E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BB77C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BB780
	mov	r0, sb
	bl	func_080D3378
	b	.L080BB780
.L080BB77C:
	movs	r0, #0
	mov	sb, r0
.L080BB780:
	adds	r5, r0, #0
	str	r5, [sp, #0x80]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x54]
	lsls	r5, r5, #3
	str	r5, [sp, #0x60]
	ldr	r7, [sp, #0x54]
	adds	r7, #1
	str	r7, [sp, #0x58]
	b	.L080BB7AA
.L080BB796:
	cmp	r3, #0
	beq	.L080BB7A6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB7A6:
	adds	r2, #0x10
	adds	r3, #0x10
.L080BB7AA:
	ldr	r0, [sp, #0x7c]
	cmp	r2, r0
	bne	.L080BB796
	adds	r5, r3, #0
	ldr	r0, [sp, #0x34]
	cmp	r0, #1
	bne	.L080BB7CC
	cmp	r5, #0
	beq	.L080BB7C8
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB7C8:
	adds	r5, #0x10
	b	.L080BB7EE
.L080BB7CC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BB7EC
.L080BB7D4:
	cmp	r2, #0
	beq	.L080BB7E4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB7E4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BB7D4
.L080BB7EC:
	adds	r5, r2, #0
.L080BB7EE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BB7FE
.L080BB7F8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BB7F8
.L080BB7FE:
	cmp	r0, #0
	beq	.L080BB806
	bl	func_080CFAE4
.L080BB806:
	ldr	r0, [sp, #0x80]
	add	r0, sb
	ldr	r7, [sp, #0x80]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BB812:
	mov	r0, r8
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r0, [sp, #0x64]
	add	r0, r8
	ldr	r4, [pc, #0x54]
	adds	r0, r0, r4
	ldr	r5, [r0]
	ldr	r0, [sp, #0x60]
	add	r0, r8
	ldr	r1, [pc, #0x4c]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r1, [sp, #0x64]
	add	r1, r8
	adds	r1, r1, r4
	ldr	r0, [r1]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BB844
	ldrh	r3, [r1, #4]
.L080BB844:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	mov	r0, sp
	adds	r1, r5, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BB880
	cmp	r1, #0
	beq	.L080BB86C
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB86C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BB946
	.word	0x0000089C
	.word	0x00000764
	.word	0x05000200
.L080BB880:
	str	r1, [sp, #0x7c]
	movs	r0, #1
	str	r0, [sp, #0x3c]
	ldr	r0, [r6]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x38]
	add	r1, sp, #0x3c
	add	r0, sp, #0x38
	cmp	r4, #1
	bhs	.L080BB89A
	adds	r0, r1, #0
.L080BB89A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BB8B8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BB8BC
	mov	r0, sb
	bl	func_080D3378
	b	.L080BB8BC
.L080BB8B8:
	movs	r0, #0
	mov	sb, r0
.L080BB8BC:
	adds	r5, r0, #0
	str	r5, [sp, #0x80]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x7c]
	cmp	r2, r4
	beq	.L080BB8E4
.L080BB8CA:
	cmp	r3, #0
	beq	.L080BB8DA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB8DA:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x7c]
	cmp	r2, r5
	bne	.L080BB8CA
.L080BB8E4:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L080BB900
	cmp	r5, #0
	beq	.L080BB8FC
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB8FC:
	adds	r5, #0x10
	b	.L080BB922
.L080BB900:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BB920
.L080BB908:
	cmp	r2, #0
	beq	.L080BB918
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BB918:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BB908
.L080BB920:
	adds	r5, r2, #0
.L080BB922:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BB932
.L080BB92C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BB92C
.L080BB932:
	cmp	r0, #0
	beq	.L080BB93A
	bl	func_080CFAE4
.L080BB93A:
	ldr	r0, [sp, #0x80]
	add	r0, sb
	ldr	r1, [sp, #0x80]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BB946:
	mov	r0, r8
	bl	func_08008928
	adds	r6, r0, #0
	ldr	r0, [sp, #0x64]
	add	r0, r8
	ldr	r1, [pc, #0xf0]
	adds	r0, r0, r1
	ldr	r4, [r0]
	ldr	r5, [sp, #0x64]
	add	r5, r8
	adds	r5, r5, r1
	ldr	r0, [r5]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080BB968
	ldrh	r2, [r5, #4]
.L080BB968:
	ldr	r0, [sp, #0x5c]
	add	r0, r8
	ldr	r3, [pc, #0xd8]
	adds	r0, r0, r3
	ldr	r3, [r0]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_0805E6E0
	ldr	r4, [sp, #0x58]
	str	r4, [sp, #0x54]
	cmp	r4, #1
	bgt	.L080BB984
	b	.L080BB636
.L080BB984:
	ldr	r6, [pc, #0xc4]
	add	r6, r8
	movs	r5, #0xb5
	lsls	r5, r5, #4
	add	r5, r8
	ldr	r0, [r6]
	ldr	r3, [r5]
	cmp	r0, r3
	beq	.L080BB9B6
	ldr	r0, [pc, #0xb8]
	add	r0, r8
	ldr	r4, [r0]
	mov	r0, r8
	movs	r1, #2
	movs	r2, #0
	bl	func_080BB2C4
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r0, [r5]
	str	r0, [r6]
.L080BB9B6:
	ldr	r5, [pc, #0x98]
	add	r5, r8
	ldr	r0, [r5]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080BB9C8
	b	.L080BBC4E
.L080BB9C8:
	ldr	r4, [pc, #0x88]
	add	r4, r8
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sp
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sp
	ldm	r0!, {r1, r5, r7}
	stm	r4!, {r1, r5, r7}
	ldm	r0!, {r2, r3, r5}
	stm	r4!, {r2, r3, r5}
	ldm	r0!, {r1, r7}
	stm	r4!, {r1, r7}
	mov	r0, r8
	bl	func_08008918
	ldr	r2, [pc, #0x54]
	add	r2, r8
	ldr	r1, [r2]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BBA10
	ldrh	r3, [r2, #4]
.L080BBA10:
	adds	r6, r0, #0
	ldr	r4, [sp, #0x50]
	lsls	r2, r4, #5
	ldr	r5, [pc, #0x44]
	adds	r2, r2, r5
	mov	r0, sp
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BBA60
	cmp	r1, #0
	beq	.L080BBA3A
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBA3A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BBB26
	.word	0x088C0000
	.word	0x08840000
	.word	0x0B540000
	.word	0x08CC0000
	.word	0x08D40000
	.word	0x08DC0000
	.word	0x0D200000
	.byte	0x01
	.byte	0x06
.L080BBA60:
	str	r1, [sp, #0x7c]
	movs	r0, #1
	str	r0, [sp, #0x44]
	ldr	r0, [r6]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x40]
	add	r1, sp, #0x44
	add	r0, sp, #0x40
	cmp	r4, #1
	bhs	.L080BBA7A
	adds	r0, r1, #0
.L080BBA7A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BBA98
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BBA9C
	mov	r0, sb
	bl	func_080D3378
	b	.L080BBA9C
.L080BBA98:
	movs	r0, #0
	mov	sb, r0
.L080BBA9C:
	adds	r5, r0, #0
	str	r5, [sp, #0x80]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x7c]
	cmp	r2, r5
	beq	.L080BBAC4
.L080BBAAA:
	cmp	r3, #0
	beq	.L080BBABA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBABA:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x7c]
	cmp	r2, r7
	bne	.L080BBAAA
.L080BBAC4:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x44]
	cmp	r0, #1
	bne	.L080BBAE0
	cmp	r5, #0
	beq	.L080BBADC
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBADC:
	adds	r5, #0x10
	b	.L080BBB02
.L080BBAE0:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BBB00
.L080BBAE8:
	cmp	r2, #0
	beq	.L080BBAF8
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBAF8:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BBAE8
.L080BBB00:
	adds	r5, r2, #0
.L080BBB02:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BBB12
.L080BBB0C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BBB0C
.L080BBB12:
	cmp	r0, #0
	beq	.L080BBB1A
	bl	func_080CFAE4
.L080BBB1A:
	ldr	r0, [sp, #0x80]
	add	r0, sb
	ldr	r7, [sp, #0x80]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BBB26:
	mov	r0, r8
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r4, [pc, #0x4c]
	add	r4, r8
	ldr	r7, [r4]
	ldr	r0, [pc, #0x48]
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BBB4A
	ldrh	r3, [r4, #4]
.L080BBB4A:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x34]
	adds	r2, r2, r0
	mov	r0, sp
	adds	r1, r7, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BBB88
	cmp	r1, #0
	beq	.L080BBB74
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBB74:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BBC4E
	.word	0x000008E4
	.word	0x00000774
	.word	0x05000200
.L080BBB88:
	str	r1, [sp, #0x7c]
	movs	r0, #1
	str	r0, [sp, #0x4c]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x48]
	add	r1, sp, #0x4c
	add	r0, sp, #0x48
	cmp	r4, #1
	bhs	.L080BBBA2
	adds	r0, r1, #0
.L080BBBA2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BBBC0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BBBC4
	mov	r0, sb
	bl	func_080D3378
	b	.L080BBBC4
.L080BBBC0:
	movs	r0, #0
	mov	sb, r0
.L080BBBC4:
	adds	r5, r0, #0
	str	r5, [sp, #0x80]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x7c]
	cmp	r2, r7
	beq	.L080BBBEC
.L080BBBD2:
	cmp	r3, #0
	beq	.L080BBBE2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBBE2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x7c]
	cmp	r2, r0
	bne	.L080BBBD2
.L080BBBEC:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x4c]
	cmp	r0, #1
	bne	.L080BBC08
	cmp	r5, #0
	beq	.L080BBC04
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBC04:
	adds	r5, #0x10
	b	.L080BBC2A
.L080BBC08:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BBC28
.L080BBC10:
	cmp	r2, #0
	beq	.L080BBC20
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBC20:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BBC10
.L080BBC28:
	adds	r5, r2, #0
.L080BBC2A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BBC3A
.L080BBC34:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BBC34
.L080BBC3A:
	cmp	r0, #0
	beq	.L080BBC42
	bl	func_080CFAE4
.L080BBC42:
	ldr	r0, [sp, #0x80]
	add	r0, sb
	ldr	r7, [sp, #0x80]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BBC4E:
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r3, [pc, #0x2c]
	add	r3, r8
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080BBC66
	ldrh	r2, [r3, #4]
.L080BBC66:
	movs	r0, #0x8d
	lsls	r0, r0, #4
	add	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	add	sp, #0x84
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000008D4
	.size func_080BB320, .-func_080BB320

@ ------------------------------------------------------------
@ func_080BBC88  @ ROM 0x0BBC88  (46 bytes, 23 ins)  [Stan: func_080BC254 @ 080BC254]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BBC88
	.type func_080BBC88, %function
func_080BBC88:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r6, r3, #0
	movs	r3, #0
	lsls	r4, r1, #1
	cmp	r3, r4
	bge	.L080BBCAC
	ldr	r0, [pc, #0x20]
	adds	r5, r7, r0
	lsls	r0, r2, #1
	adds	r2, r0, r6
.L080BBC9E:
	adds	r1, r5, r3
	ldrb	r0, [r2]
	strb	r0, [r1]
	adds	r2, #1
	adds	r3, #1
	cmp	r3, r4
	blt	.L080BBC9E
.L080BBCAC:
	ldr	r1, [pc, #8]
	adds	r0, r7, r1
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000B35
	.size func_080BBC88, .-func_080BBC88

@ ------------------------------------------------------------
@ func_080BBCBC  @ ROM 0x0BBCBC  (1544 bytes, 684 ins)  [Stan: func_080BC288 @ 080BC288]
@   refs: 0x08107874
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BBCBC
	.type func_080BBCBC, %function
func_080BBCBC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x98
	mov	r8, r0
	str	r1, [sp, #0x88]
	mov	r0, sp
	bl	func_0800787C
	movs	r4, #0
	str	r4, [sp, #4]
	add	r5, sp, #8
	adds	r0, r5, #0
	bl	func_0800787C
	str	r4, [r5, #4]
	ldr	r1, [sp, #4]
	mov	r0, sp
	bl	func_08007C30
	mov	r0, sp
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [sp, #4]
	ldr	r1, [sp, #0xc]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [sp, #0xc]
	add	r4, sp, #0x10
	ldr	r1, [pc, #0xf4]
	adds	r0, r4, #0
	movs	r2, #0x40
	bl	func_080D314C
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r7, [pc, #0xe8]
	add	r7, r8
	ldr	r1, [r7]
	movs	r2, #0x80
	lsls	r2, r2, #1
	mov	sb, r2
	movs	r2, #0
	mov	r3, sb
	bl	func_0805E568
	adds	r5, r0, #0
	ldr	r6, [pc, #0xd4]
	add	r6, r8
	ldr	r0, [r6]
	cmp	r5, r0
	beq	.L080BBD3A
	bl	func_08000608
.L080BBD3A:
	str	r5, [r6]
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [r7]
	movs	r2, #0
	mov	r3, sb
	bl	func_0805E568
	adds	r5, r0, #0
	ldr	r4, [pc, #0xb8]
	add	r4, r8
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080BBD5C
	bl	func_08000608
.L080BBD5C:
	str	r5, [r4]
	ldr	r0, [r6]
	ldr	r1, [pc, #0xa8]
	bl	func_0805E5A4
	ldr	r0, [r4]
	ldr	r1, [pc, #0xa4]
	bl	func_0805E5A4
	ldr	r4, [pc, #0xa4]
	add	r4, r8
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x50
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r5, sp, #0x50
	adds	r0, r5, #0
	adds	r1, r5, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r0, r5, #0
	ldm	r0!, {r1, r3, r7}
	stm	r4!, {r1, r3, r7}
	ldm	r0!, {r2, r3, r7}
	stm	r4!, {r2, r3, r7}
	ldm	r0!, {r1, r2}
	stm	r4!, {r1, r2}
	mov	r0, r8
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0xab
	lsls	r4, r4, #4
	add	r4, r8
	ldr	r7, [r4]
	ldr	r1, [sp, #4]
	mov	r0, sp
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BBDC8
	ldrh	r3, [r4, #4]
.L080BBDC8:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x4c]
	adds	r2, r2, r4
	add	r0, sp, #0x50
	adds	r1, r7, #0
	bl	func_08008F14
	add	r5, sp, #0x50
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BBE1C
	cmp	r1, #0
	beq	.L080BBDF2
	adds	r0, r1, #0
	add	r1, sp, #0x50
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBDF2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BBEE2
	.word	0x78740000
	.word	0x077C0810
	.word	0x0AA40000
	.word	0x0AC80000
	.word	0x091A0000
	.word	0x091B0000
	.word	0x0AA80000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080BBE1C:
	str	r1, [sp, #0x8c]
	movs	r0, #1
	str	r0, [sp, #0x74]
	ldr	r0, [r6]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x70]
	add	r1, sp, #0x74
	add	r0, sp, #0x70
	cmp	r4, #1
	bhs	.L080BBE36
	adds	r0, r1, #0
.L080BBE36:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BBE54
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BBE58
	mov	r0, sb
	bl	func_080D3378
	b	.L080BBE58
.L080BBE54:
	movs	r0, #0
	mov	sb, r0
.L080BBE58:
	adds	r5, r0, #0
	str	r5, [sp, #0x90]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x8c]
	cmp	r2, r5
	beq	.L080BBE80
.L080BBE66:
	cmp	r3, #0
	beq	.L080BBE76
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBE76:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x8c]
	cmp	r2, r7
	bne	.L080BBE66
.L080BBE80:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x74]
	cmp	r0, #1
	bne	.L080BBE9C
	cmp	r5, #0
	beq	.L080BBE98
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBE98:
	adds	r5, #0x10
	b	.L080BBEBE
.L080BBE9C:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BBEBC
.L080BBEA4:
	cmp	r2, #0
	beq	.L080BBEB4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBEB4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BBEA4
.L080BBEBC:
	adds	r5, r2, #0
.L080BBEBE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BBECE
.L080BBEC8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BBEC8
.L080BBECE:
	cmp	r0, #0
	beq	.L080BBED6
	bl	func_080CFAE4
.L080BBED6:
	ldr	r0, [sp, #0x90]
	add	r0, sb
	ldr	r7, [sp, #0x90]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BBEE2:
	mov	r0, r8
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r4, [pc, #0x4c]
	add	r4, r8
	ldr	r7, [r4]
	ldr	r0, [sp, #0x88]
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BBF04
	ldrh	r3, [r4, #4]
.L080BBF04:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x30]
	adds	r2, r2, r1
	add	r0, sp, #0x50
	adds	r1, r7, #0
	bl	func_08008F14
	add	r2, sp, #0x50
	mov	sl, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BBF40
	cmp	r1, #0
	beq	.L080BBF30
	adds	r0, r1, #0
	add	r1, sp, #0x50
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBF30:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BC002
	.word	0x00000AB8
	.word	0x05000200
.L080BBF40:
	str	r1, [sp, #0x8c]
	movs	r0, #1
	str	r0, [sp, #0x7c]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x78]
	add	r1, sp, #0x7c
	add	r0, sp, #0x78
	cmp	r4, #1
	bhs	.L080BBF5A
	adds	r0, r1, #0
.L080BBF5A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BBF78
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BBF7C
	mov	r0, sb
	bl	func_080D3378
	b	.L080BBF7C
.L080BBF78:
	movs	r0, #0
	mov	sb, r0
.L080BBF7C:
	adds	r5, r0, #0
	str	r5, [sp, #0x90]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080BBF9A
.L080BBF86:
	cmp	r3, #0
	beq	.L080BBF96
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBF96:
	adds	r2, #0x10
	adds	r3, #0x10
.L080BBF9A:
	ldr	r0, [sp, #0x8c]
	cmp	r2, r0
	bne	.L080BBF86
	adds	r5, r3, #0
	ldr	r0, [sp, #0x7c]
	cmp	r0, #1
	bne	.L080BBFBC
	cmp	r5, #0
	beq	.L080BBFB8
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBFB8:
	adds	r5, #0x10
	b	.L080BBFDE
.L080BBFBC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BBFDC
.L080BBFC4:
	cmp	r2, #0
	beq	.L080BBFD4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BBFD4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BBFC4
.L080BBFDC:
	adds	r5, r2, #0
.L080BBFDE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BBFEE
.L080BBFE8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BBFE8
.L080BBFEE:
	cmp	r0, #0
	beq	.L080BBFF6
	bl	func_080CFAE4
.L080BBFF6:
	ldr	r0, [sp, #0x90]
	add	r0, sb
	ldr	r7, [sp, #0x90]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BC002:
	ldr	r5, [pc, #0x8c]
	add	r5, r8
	ldr	r0, [pc, #0x8c]
	add	r0, r8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x50
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x50
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldm	r4!, {r0, r1, r2}
	stm	r5!, {r0, r1, r2}
	ldm	r4!, {r0, r3, r7}
	stm	r5!, {r0, r3, r7}
	ldm	r4!, {r1, r2}
	stm	r5!, {r1, r2}
	mov	r0, r8
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r4, [pc, #0x54]
	add	r4, r8
	ldr	r7, [r4]
	ldr	r1, [sp, #0xc]
	add	r0, sp, #8
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BC05C
	ldrh	r3, [r4, #4]
.L080BC05C:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	add	r0, sp, #0x50
	adds	r1, r7, #0
	bl	func_08008F14
	add	r5, sp, #0x50
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BC0A0
	cmp	r1, #0
	beq	.L080BC088
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BC088:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BC168
	.word	0x00000ACC
	.word	0x00000AC8
	.word	0x00000AD4
	.word	0x06010000
.L080BC0A0:
	str	r1, [sp, #0x8c]
	movs	r0, #1
	add	r1, sp, #0x84
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x8c]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x80
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080BC0BC
	adds	r0, r1, #0
.L080BC0BC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BC0DA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BC0DE
	mov	r0, sb
	bl	func_080D3378
	b	.L080BC0DE
.L080BC0DA:
	movs	r0, #0
	mov	sb, r0
.L080BC0DE:
	adds	r4, r0, #0
	str	r4, [sp, #0x94]
	ldr	r2, [r6]
	adds	r3, r4, #0
	ldr	r5, [sp, #0x8c]
	cmp	r2, r5
	beq	.L080BC106
.L080BC0EC:
	cmp	r3, #0
	beq	.L080BC0FC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BC0FC:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x8c]
	cmp	r2, r7
	bne	.L080BC0EC
.L080BC106:
	adds	r4, r3, #0
	ldr	r1, [sp, #0x84]
	cmp	r1, #1
	bne	.L080BC122
	cmp	r4, #0
	beq	.L080BC11E
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BC11E:
	adds	r4, #0x10
	b	.L080BC144
.L080BC122:
	adds	r3, r1, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080BC142
.L080BC12A:
	cmp	r2, #0
	beq	.L080BC13A
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BC13A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BC12A
.L080BC142:
	adds	r4, r2, #0
.L080BC144:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BC154
.L080BC14E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BC14E
.L080BC154:
	cmp	r0, #0
	beq	.L080BC15C
	bl	func_080CFAE4
.L080BC15C:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r7, [sp, #0x94]
	str	r7, [r6]
	str	r4, [r6, #4]
	str	r0, [r6, #0xc]
.L080BC168:
	movs	r7, #0
	ldr	r5, [pc, #0x98]
	add	r5, r8
	ldr	r6, [pc, #0x98]
	add	r6, r8
	movs	r0, #0
	mov	sb, r0
	movs	r1, #0
	mov	sl, r1
.L080BC17A:
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	mov	r2, sl
	strb	r2, [r4, #0x10]
	strb	r2, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r2, [r4, #0x18]
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080BC1A4
	bl	func_08000608
.L080BC1A4:
	str	r4, [r5]
	cmp	r7, #7
	bhi	.L080BC210
	lsls	r1, r7, #3
	mov	r0, sp
	adds	r0, r0, r1
	adds	r0, #0x10
	ldr	r0, [r0]
	strh	r0, [r4]
	add	r0, sp, #0x14
	adds	r0, r0, r1
	ldr	r0, [r0]
	strh	r0, [r4, #2]
	ldr	r1, [sp, #0xc]
	add	r0, sp, #8
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r4, [r5]
	ldr	r3, [sp, #0x88]
	ldr	r1, [r3, #4]
	adds	r0, r3, #0
	bl	func_080074C8
	strh	r0, [r4, #4]
	ldr	r1, [r5]
	movs	r0, #2
	strh	r0, [r1, #8]
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r3, [pc, #0x24]
	add	r3, r8
	ldr	r1, [r3]
	movs	r2, #0
	mov	r0, sb
	add	r0, r8
	cmp	r1, #0
	beq	.L080BC1F6
	ldrh	r2, [r3, #4]
.L080BC1F6:
	ldr	r3, [pc, #0xc]
	adds	r0, r0, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	b	.L080BC26E
	.word	0x00000AEC
	.word	0xFFFFFE8A
	.word	0x00000ACC
.L080BC210:
	ldrh	r0, [r6]
	lsrs	r0, r0, #8
	strh	r0, [r4]
	ldrh	r0, [r6, #2]
	lsrs	r0, r0, #8
	strh	r0, [r4, #2]
	ldr	r1, [sp, #4]
	mov	r0, sp
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r4, [r5]
	ldr	r0, [sp, #0x88]
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	ldr	r1, [r5]
	ldrh	r0, [r6]
	lsrs	r0, r0, #8
	strh	r0, [r1]
	ldr	r1, [r5]
	ldrh	r0, [r6, #2]
	lsrs	r0, r0, #8
	strh	r0, [r1, #2]
	ldr	r1, [r5]
	ldrb	r0, [r6, #0xb]
	strh	r0, [r1, #8]
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r3, [pc, #0x70]
	add	r3, r8
	ldr	r1, [r3]
	movs	r2, #0
	mov	r0, sb
	add	r0, r8
	cmp	r1, #0
	beq	.L080BC262
	ldrh	r2, [r3, #4]
.L080BC262:
	ldr	r3, [pc, #0x64]
	adds	r0, r0, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080BC26E:
	ldm	r5!, {r1}
	movs	r0, #1
	strb	r0, [r1, #0x18]
	adds	r6, #0x40
	movs	r4, #4
	add	sb, r4
	adds	r7, #1
	cmp	r7, #9
	bhi	.L080BC282
	b	.L080BC17A
.L080BC282:
	ldr	r1, [sp, #0xc]
	add	r0, sp, #8
	bl	func_08007C30
	add	r0, sp, #8
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [sp, #4]
	mov	r0, sp
	bl	func_08007C30
	mov	r0, sp
	movs	r1, #2
	bl	func_080079F0
	ldr	r5, [sp, #0x88]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_080073E8
	ldr	r0, [sp, #0x88]
	movs	r1, #2
	bl	func_0800718C
	add	sp, #0x98
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000AA8
	.word	0x00000AEC
	.size func_080BBCBC, .-func_080BBCBC

@ ------------------------------------------------------------
@ func_080BC2CC  @ ROM 0x0BC2CC  (32 bytes, 14 ins)  [Stan: func_080BC898 @ 080BC898]
@   refs: 0x080E7958
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BC2CC
	.type func_080BC2CC, %function
func_080BC2CC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x18]
	str	r0, [r4]
	ldr	r0, [pc, #0x18]
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_080B36FC
	str	r0, [r4, #4]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E7958
	.word	0x00000B78
	.size func_080BC2CC, .-func_080BC2CC

@ ------------------------------------------------------------
@ func_080BC2F4  @ ROM 0x0BC2F4  (42 bytes, 19 ins)  [Stan: func_080BC8C0 @ 080BC8C0]
@   refs: 0x080E7958
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BC2F4
	.type func_080BC2F4, %function
func_080BC2F4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080BC310
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080BC310:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7958
	.size func_080BC2F4, .-func_080BC2F4

@ ------------------------------------------------------------
@ func_080BC324  @ ROM 0x0BC324  (12 bytes, 5 ins)  [Stan: func_080BC8F0 @ 080BC8F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BC324
	.type func_080BC324, %function
func_080BC324:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080B3F14
	pop	{r1}
	bx	r1
	.size func_080BC324, .-func_080BC324

@ ------------------------------------------------------------
@ func_080BC330  @ ROM 0x0BC330  (58 bytes, 27 ins)  [Stan: func_080BC8FC @ 080BC8FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BC330
	.type func_080BC330, %function
func_080BC330:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_080B3F20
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
	beq	.L080BC360
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080BC360:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080BC330, .-func_080BC330

@ ------------------------------------------------------------
@ func_080BC36C  @ ROM 0x0BC36C  (830 bytes, 376 ins)  [Stan: func_080BC938 @ 080BC938]
@   refs: 0x080E4FA0, 0x080E4FB0, 0x080E4FC0, 0x080E7968, 0x08311B84, 0x083ED9FC, 0x084A3678, 0x084B1FCC ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BC36C
	.type func_080BC36C, %function
func_080BC36C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x14
	adds	r6, r0, #0
	mov	r8, r1
	bl	func_0800844C
	ldr	r0, [pc, #0x32c]
	str	r0, [r6, #4]
	movs	r0, #2
	add	r7, sp, #0x10
	movs	r1, #1
	rsbs	r1, r1, #0
.L080BC388:
	subs	r0, #1
	cmp	r0, r1
	bne	.L080BC388
	movs	r0, #4
	bl	func_080005D4
	adds	r5, r0, #0
	add	r0, sp, #0xc
	bl	func_08008364
	adds	r0, r7, #0
	bl	func_08007714
	movs	r4, #0
	str	r4, [sp]
	add	r0, sp, #0xc
	str	r0, [sp, #4]
	str	r7, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0
	movs	r2, #0x18
	movs	r3, #0
	bl	func_08050A4C
	movs	r2, #0x83
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	adds	r0, r7, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x2d8]
	bl	func_0805E410
	ldr	r2, [pc, #0x2d4]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x2cc]
	bl	func_0805E410
	movs	r2, #0x84
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x2bc]
	bl	func_0805E410
	ldr	r2, [pc, #0x2bc]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x2b4]
	bl	func_0805E410
	movs	r2, #0x85
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x2a4]
	bl	func_0805E410
	ldr	r2, [pc, #0x2a0]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x298]
	bl	func_0805E410
	movs	r2, #0x86
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x288]
	bl	func_0805E410
	ldr	r2, [pc, #0x288]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x280]
	bl	func_0805E410
	movs	r2, #0x87
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r5, r0, #0
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	str	r4, [r5]
	str	r4, [r5, #4]
	ldr	r0, [pc, #0x260]
	str	r0, [r5, #8]
	adds	r0, r5, #0
	adds	r0, #0xc
	bl	func_08009308
	ldr	r1, [pc, #0x258]
	adds	r0, r6, r1
	str	r5, [r0]
	movs	r2, #0x8c
	lsls	r2, r2, #3
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #0x28
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r2, #8
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0x10
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r2, #8
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0x10
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r2, #8
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0x10
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r2, #8
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0x10
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r2, #8
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0x10
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r2, #8
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0x10
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r2, #8
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0xc
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r1, #0x10
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r2, #0x10
	adds	r0, r6, r2
	movs	r1, #0
	bl	func_08008B5C
	ldr	r1, [pc, #0x118]
	adds	r0, r6, r1
	movs	r1, #1
	bl	func_08008B5C
	movs	r2, #0xb0
	lsls	r2, r2, #3
	adds	r0, r6, r2
	movs	r1, #2
	bl	func_08008B5C
	ldr	r1, [pc, #0x104]
	adds	r0, r6, r1
	movs	r1, #3
	bl	func_08008B5C
	movs	r2, #0xb1
	lsls	r2, r2, #3
	adds	r0, r6, r2
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r1, [pc, #0xf4]
	str	r1, [r0, #8]
	ldr	r1, [pc, #0xf4]
	adds	r0, r6, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r1, [pc, #0xf0]
	str	r1, [r0, #8]
	adds	r2, #0x28
	adds	r5, r6, r2
	adds	r0, r5, #0
	bl	func_0800787C
	str	r4, [r5, #4]
	movs	r0, #0xb7
	lsls	r0, r0, #3
	adds	r5, r6, r0
	adds	r0, r5, #0
	bl	func_0800787C
	str	r4, [r5, #4]
	movs	r1, #0xb8
	lsls	r1, r1, #3
	adds	r5, r6, r1
	adds	r0, r5, #0
	bl	func_0800787C
	str	r4, [r5, #4]
	movs	r2, #0xb9
	lsls	r2, r2, #3
	adds	r5, r6, r2
	adds	r0, r5, #0
	bl	func_0800787C
	str	r4, [r5, #4]
	movs	r0, #0xba
	lsls	r0, r0, #3
	adds	r5, r6, r0
	adds	r0, r5, #0
	bl	func_0800787C
	str	r4, [r5, #4]
	movs	r1, #0xbb
	lsls	r1, r1, #3
	adds	r5, r6, r1
	adds	r0, r5, #0
	bl	func_0800787C
	str	r4, [r5, #4]
	movs	r2, #0xbc
	lsls	r2, r2, #3
	adds	r5, r6, r2
	adds	r0, r5, #0
	bl	func_0800787C
	str	r4, [r5, #4]
	movs	r0, #0xbd
	lsls	r0, r0, #3
	adds	r5, r6, r0
	adds	r0, r5, #0
	bl	func_0800787C
	str	r4, [r5, #4]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r5, r6, r1
	adds	r0, r5, #0
	bl	func_0800787C
	str	r4, [r5, #4]
	ldr	r2, [pc, #0x74]
	adds	r0, r6, r2
	str	r4, [r0]
	ldr	r0, [pc, #0x74]
	adds	r1, r6, r0
	mov	r2, r8
	ldr	r0, [r2]
	str	r0, [r1]
	ldrb	r1, [r2, #4]
	ldr	r2, [pc, #0x6c]
	adds	r0, r6, r2
	strb	r1, [r0]
	adds	r0, r6, #0
	add	sp, #0x14
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7968
	.word	0x084C4718
	.word	0x0000041C
	.word	0x084C3FAC
	.word	0x083ED9FC
	.word	0x00000424
	.word	0x084C6708
	.word	0x08311B84
	.word	0x0000042C
	.word	0x084A3678
	.word	0x084B1FCC
	.word	0x00000434
	.word	0x084C3840
	.word	0x080E4FC0
	.word	0x0000043C
	.word	0x0000057C
	.word	0x00000584
	.word	0x080E4FB0
	.word	0x00000594
	.word	0x080E4FA0
	.word	0x00000604
	.word	0x00000614
	.word	0x0000061C
	.size func_080BC36C, .-func_080BC36C

@ ------------------------------------------------------------
@ func_080BC708  @ ROM 0x0BC708  (12 bytes, 6 ins)  [Stan: func_080BCCD4 @ 080BCCD4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BC708
	.type func_080BC708, %function
func_080BC708:
	movs	r1, #0xc2
	lsls	r1, r1, #3
	adds	r0, r0, r1
	ldrb	r0, [r0]
	bx	lr
	movs	r0, r0
	.size func_080BC708, .-func_080BC708

@ ------------------------------------------------------------
@ func_080BC714  @ ROM 0x0BC714  (462 bytes, 173 ins)  [Stan: func_080BCCE0 @ 080BCCE0]
@   refs: 0x080BC7C0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BC714
	.type func_080BC714, %function
func_080BC714:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	str	r0, [sp, #0x1c]
	adds	r7, r1, #0
	adds	r0, r7, #0
	bl	func_080BC8F0
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	ldr	r0, [pc, #0x78]
	adds	r4, r7, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0x74]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [r4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	adds	r0, r7, #0
	bl	func_080BE390
	adds	r0, r7, #0
	bl	func_080BE470
	adds	r0, r7, #0
	bl	func_080BC9E0
	adds	r0, r7, #0
	bl	func_080BCA98
	movs	r1, #0xaf
	lsls	r1, r1, #3
	adds	r0, r7, r1
	movs	r1, #0x22
	bl	func_08008B74
	movs	r1, #0xb4
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r0, [r0]
	mov	r1, sp
	adds	r1, #0x10
	str	r1, [sp, #0x24]
	adds	r1, #4
	str	r1, [sp, #0x28]
	cmp	r0, #5
	beq	.L080BC806
.L080BC796:
	adds	r0, r7, #0
	bl	func_080087D0
	movs	r1, #0xb4
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #4
	bhi	.L080BC7FA
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000043C
	.word	0x00000889
	.word	0x080BC7C0
	.word	0x080BC7D4
	.word	0x080BC7DC
	.word	0x080BC7E4
	.word	0x080BC7EC
	.word	0x080BC7F4
	.word	0xF0011C38
	.word	0xE00EFE9B
	.word	0xF0021C38
	.word	0xE00AF9A3
	.word	0xF0021C38
	.word	0xE006FA97
	.word	0xF0021C38
	.word	0xE002FAC1
	.word	0xF0021C38
	.byte	0xCB
	.byte	0xFC
.L080BC7FA:
	movs	r1, #0xb4
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #5
	bne	.L080BC796
.L080BC806:
	ldr	r0, [pc, #0xdc]
	adds	r4, r7, r0
	ldr	r2, [r4]
	ldr	r1, [r2]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080BC834
	ldr	r1, [pc, #0xd0]
	adds	r0, r2, #0
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [r4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
.L080BC834:
	ldr	r0, [r4]
	ldr	r0, [r0]
	rsbs	r2, r0, #0
	orrs	r2, r0
	cmp	r2, #0
	bge	.L080BC8AA
	movs	r1, #0x83
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x20]
	ldr	r0, [pc, #0xa0]
	adds	r0, r0, r7
	mov	sl, r0
.L080BC84E:
	adds	r0, r7, #0
	bl	func_080087D0
	ldr	r1, [sp, #0x20]
	ldr	r1, [r1]
	mov	sb, r1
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
	str	r4, [sp]
	str	r0, [sp, #4]
	mov	r0, sl
	str	r0, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	adds	r0, r7, #0
	bl	func_080BD974
	ldr	r1, [pc, #0x48]
	adds	r0, r7, r1
	ldr	r0, [r0]
	ldr	r0, [r0]
	rsbs	r2, r0, #0
	orrs	r2, r0
	cmp	r2, #0
	blt	.L080BC84E
.L080BC8AA:
	movs	r0, #0
	str	r0, [sp, #0x10]
	ldr	r1, [sp, #0x24]
	str	r1, [sp, #0x14]
	ldr	r1, [sp, #0x28]
	str	r0, [r1, #4]
	ldr	r1, [sp, #0x24]
	str	r0, [r1]
	ldr	r1, [sp, #0x1c]
	str	r0, [r1]
	ldr	r1, [sp, #0x10]
	cmp	r1, #0
	beq	.L080BC8D0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080BC8D0:
	ldr	r0, [sp, #0x1c]
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000043C
	.word	0x00000889
	.word	0x0000057C
	.size func_080BC714, .-func_080BC714

@ ------------------------------------------------------------
@ func_080BC8F0  @ ROM 0x0BC8F0  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BC8F0
	.type func_080BC8F0, %function
func_080BC8F0:
	push	{lr}
	bl	func_0800872C
	pop	{r0}
	bx	r0
	.size func_080BC8F0, .-func_080BC8F0

@ ------------------------------------------------------------
@ func_080BC8FC  @ ROM 0x0BC8FC  (226 bytes, 95 ins)  [Stan: func_080BCEC8 @ 080BCEC8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BC8FC
	.type func_080BC8FC, %function
func_080BC8FC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	movs	r0, #0xb6
	lsls	r0, r0, #3
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xb7
	lsls	r0, r0, #3
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xb8
	lsls	r0, r0, #3
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xb9
	lsls	r0, r0, #3
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xba
	lsls	r0, r0, #3
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xbb
	lsls	r0, r0, #3
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xbe
	lsls	r0, r0, #3
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xbd
	lsls	r0, r0, #3
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xbc
	lsls	r0, r0, #3
	adds	r5, r5, r0
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r5, #4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080BC8FC, .-func_080BC8FC

@ ------------------------------------------------------------
@ func_080BC9E0  @ ROM 0x0BC9E0  (150 bytes, 66 ins)  [Stan: func_080BCFAC @ 080BCFAC]
@   refs: 0x084C1F8C, 0x084C20B0, 0x084C2158, 0x084C2D5C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BC9E0
	.type func_080BC9E0, %function
func_080BC9E0:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #4
	mov	sb, r0
	movs	r5, #1
	rsbs	r5, r5, #0
	ldr	r0, [pc, #0x84]
	mov	r8, r0
	movs	r6, #0x80
	lsls	r6, r6, #4
	adds	r0, r5, #0
	mov	r1, r8
	adds	r2, r6, #0
	bl	func_08008EC0
	ldr	r4, [pc, #0x78]
	adds	r0, r5, #0
	adds	r1, r4, #0
	adds	r2, r6, #0
	bl	func_08008EC0
	ldr	r0, [pc, #0x70]
	adds	r1, r4, #0
	bl	func_080D07E4
	ldr	r0, [pc, #0x6c]
	mov	r1, r8
	bl	func_080D07E4
	ldr	r0, [pc, #0x68]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	ldr	r0, [pc, #0x60]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x80
	lsls	r2, r2, #2
	bl	func_08008E6C
	mov	r0, sb
	bl	func_08008920
	mov	r2, sp
	movs	r3, #0xb2
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	mov	r0, sb
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x3c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	mov	r0, sb
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x30]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x0600F000
	.word	0x0600F800
	.word	0x084C1F8C
	.word	0x084C20B0
	.word	0x084C2158
	.word	0x084C2D5C
	.word	0x00001E41
	.word	0x00001F42
	.size func_080BC9E0, .-func_080BC9E0

@ ------------------------------------------------------------
@ func_080BCA98  @ ROM 0x0BCA98  (3804 bytes, 1738 ins)  [Stan: func_080BD064 @ 080BD064]
@   refs: 0x080F97D4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BCA98
	.type func_080BCA98, %function
func_080BCA98:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xb0
	mov	sb, r0
	ldr	r0, [pc, #0x108]
	ldr	r0, [r0]
	ldr	r1, [pc, #0x108]
	movs	r2, #0x20
	bl	func_08008E6C
	mov	r0, sb
	bl	func_080BC8FC
	ldr	r1, [pc, #0xfc]
	ldr	r0, [pc, #0x100]
	ldrh	r0, [r0]
	strh	r0, [r1]
	adds	r1, #2
	ldr	r0, [pc, #0xfc]
	ldrh	r0, [r0]
	strh	r0, [r1]
	adds	r1, #2
	movs	r0, #0x1f
	strh	r0, [r1]
	adds	r1, #2
	ldr	r2, [pc, #0xf0]
	adds	r0, r2, #0
	strh	r0, [r1]
	movs	r1, #0x88
	lsls	r1, r1, #3
	add	r1, sb
	movs	r0, #0
	movs	r2, #8
	bl	func_08008EC0
	ldr	r0, [pc, #0xe0]
	add	r0, sb
	ldrb	r0, [r0]
	add	r1, sp, #0x10
	movs	r2, #0
	bl	func_0804E98C
	ldr	r1, [pc, #0xd8]
	movs	r3, #0xf8
	lsls	r3, r3, #2
	adds	r0, r3, #0
	strh	r0, [r1]
	adds	r1, #2
	ldr	r4, [pc, #0xd0]
	adds	r0, r4, #0
	strh	r0, [r1]
	adds	r1, #2
	ldr	r5, [pc, #0xcc]
	adds	r0, r5, #0
	strh	r0, [r1]
	adds	r1, #2
	ldr	r6, [pc, #0xc8]
	adds	r0, r6, #0
	strh	r0, [r1]
	adds	r1, #2
	ldr	r7, [pc, #0xc4]
	adds	r0, r7, #0
	strh	r0, [r1]
	add	r0, sp, #0x48
	movs	r5, #4
	movs	r6, #2
	movs	r1, #0
	mov	r8, r1
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x48]
	mov	r4, sb
	adds	r4, #0xc
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	movs	r2, #1
	mov	sl, r2
	add	r0, sp, #0x4c
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x4c]
	add	r3, sp, #0x10
	str	r3, [sp]
	mov	r5, r8
	str	r5, [sp, #4]
	str	r2, [sp, #8]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	mov	r0, sb
	bl	func_08008918
	adds	r5, r0, #0
	movs	r0, #0xb6
	lsls	r0, r0, #3
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	lsls	r2, r2, #5
	ldr	r6, [pc, #0x68]
	adds	r2, r2, r6
	add	r0, sp, #0x18
	adds	r1, r4, #0
	bl	func_08008F14
	add	r7, sp, #0x18
	mov	r8, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080BCBE4
	cmp	r1, #0
	beq	.L080BCB9C
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCB9C:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	mov	r5, sp
	adds	r5, #0x58
	str	r5, [sp, #0xa4]
	mov	r6, sp
	adds	r6, #0x28
	str	r6, [sp, #0xa0]
	b	.L080BCCB4
	.word	0x080F97D4
	.word	0x05000320
	.word	0x0500024A
	.word	0x05000322
	.word	0x05000324
	.word	0x0000675E
	.word	0x000005FD
	.word	0x05000240
	.word	0x00000303
	.word	0x00004F15
	.word	0x00007FFF
	.word	0x000052F8
	.word	0x06010000
.L080BCBE4:
	str	r1, [sp, #0xa8]
	mov	r7, sl
	str	r7, [sp, #0x54]
	ldr	r0, [r5]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x50]
	add	r1, sp, #0x54
	add	r0, sp, #0x50
	cmp	r4, #1
	bhs	.L080BCBFC
	adds	r0, r1, #0
.L080BCBFC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BCC1A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080BCC1E
	mov	r0, sl
	bl	func_080D3378
	b	.L080BCC1E
.L080BCC1A:
	movs	r0, #0
	mov	sl, r0
.L080BCC1E:
	adds	r6, r0, #0
	str	r6, [sp, #0xac]
	ldr	r2, [r5]
	adds	r3, r6, #0
	mov	r4, sp
	adds	r4, #0x58
	str	r4, [sp, #0xa4]
	mov	r6, sp
	adds	r6, #0x28
	str	r6, [sp, #0xa0]
	ldr	r7, [sp, #0xa8]
	cmp	r2, r7
	beq	.L080BCC52
.L080BCC38:
	cmp	r3, #0
	beq	.L080BCC48
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCC48:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xa8]
	cmp	r2, r0
	bne	.L080BCC38
.L080BCC52:
	adds	r6, r3, #0
	ldr	r0, [sp, #0x54]
	cmp	r0, #1
	bne	.L080BCC6E
	cmp	r6, #0
	beq	.L080BCC6A
	adds	r0, r6, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCC6A:
	adds	r6, #0x10
	b	.L080BCC90
.L080BCC6E:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080BCC8E
.L080BCC76:
	cmp	r2, #0
	beq	.L080BCC86
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCC86:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BCC76
.L080BCC8E:
	adds	r6, r2, #0
.L080BCC90:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BCCA0
.L080BCC9A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BCC9A
.L080BCCA0:
	cmp	r0, #0
	beq	.L080BCCA8
	bl	func_080CFAE4
.L080BCCA8:
	ldr	r0, [sp, #0xac]
	add	r0, sl
	ldr	r7, [sp, #0xac]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080BCCB4:
	movs	r4, #0x88
	lsls	r4, r4, #3
	add	r4, sb
	movs	r0, #0xb6
	lsls	r0, r0, #3
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r3, r0, #0
	movs	r0, #2
	str	r0, [sp]
	movs	r5, #0
	str	r5, [sp, #4]
	str	r0, [sp, #8]
	movs	r0, #1
	mov	r8, r0
	str	r0, [sp, #0xc]
	ldr	r0, [sp, #0xa4]
	movs	r1, #0xc8
	movs	r2, #8
	bl	func_0804E8BC
	ldr	r0, [sp, #0x58]
	ldr	r1, [sp, #0x5c]
	str	r0, [r4]
	str	r1, [r4, #4]
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x104]
	add	r1, sb
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0x8c
	lsls	r7, r7, #3
	add	r7, sb
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080BCD12
	bl	func_08000608
.L080BCD12:
	str	r4, [r7]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r0, #0
	strh	r5, [r4]
	strh	r5, [r4, #2]
	strh	r5, [r4, #4]
	strh	r5, [r4, #6]
	strh	r5, [r4, #8]
	str	r5, [r4, #0xc]
	strb	r0, [r4, #0x10]
	strb	r0, [r4, #0x11]
	str	r5, [r4, #0x14]
	strb	r0, [r4, #0x18]
	ldr	r6, [pc, #0xc8]
	add	r6, sb
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080BCD40
	bl	func_08000608
.L080BCD40:
	str	r4, [r6]
	ldr	r0, [r7]
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r0, [r6]
	movs	r1, #0x40
	strh	r1, [r0]
	ldr	r0, [r6]
	strh	r1, [r0, #2]
	ldr	r4, [r6]
	movs	r5, #0xb7
	lsls	r5, r5, #3
	add	r5, sb
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #3
	strh	r0, [r1, #4]
	movs	r4, #0x8d
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x28
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0xa0]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0xa0]
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	mov	r0, sb
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0x8e
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r7, [r4]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BCDC6
	ldrh	r3, [r4, #4]
.L080BCDC6:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	add	r0, sp, #0x18
	adds	r1, r7, #0
	bl	func_08008F14
	add	r5, sp, #0x18
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BCE04
	cmp	r1, #0
	beq	.L080BCDF0
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCDF0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BCECA
	.word	0x0000041C
	.word	0x00000464
	.word	0x06010000
.L080BCE04:
	str	r1, [sp, #0xa8]
	mov	r4, r8
	str	r4, [sp, #0x64]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x60]
	add	r1, sp, #0x64
	add	r0, sp, #0x60
	cmp	r4, #1
	bhs	.L080BCE1E
	adds	r0, r1, #0
.L080BCE1E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BCE3C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BCE40
	mov	r0, r8
	bl	func_080D3378
	b	.L080BCE40
.L080BCE3C:
	movs	r0, #0
	mov	r8, r0
.L080BCE40:
	adds	r5, r0, #0
	str	r5, [sp, #0xac]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xa8]
	cmp	r2, r7
	beq	.L080BCE68
.L080BCE4E:
	cmp	r3, #0
	beq	.L080BCE5E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCE5E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xa8]
	cmp	r2, r0
	bne	.L080BCE4E
.L080BCE68:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x64]
	cmp	r0, #1
	bne	.L080BCE84
	cmp	r5, #0
	beq	.L080BCE80
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCE80:
	adds	r5, #0x10
	b	.L080BCEA6
.L080BCE84:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BCEA4
.L080BCE8C:
	cmp	r2, #0
	beq	.L080BCE9C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCE9C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BCE8C
.L080BCEA4:
	adds	r5, r2, #0
.L080BCEA6:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BCEB6
.L080BCEB0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BCEB0
.L080BCEB6:
	cmp	r0, #0
	beq	.L080BCEBE
	bl	func_080CFAE4
.L080BCEBE:
	ldr	r0, [sp, #0xac]
	add	r0, r8
	ldr	r7, [sp, #0xac]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BCECA:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0x8f
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BCEE4
	ldrh	r3, [r2, #4]
.L080BCEE4:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BCF18
	cmp	r1, #0
	beq	.L080BCF0A
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCF0A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BCFDE
	.word	0x02600000
	.byte	0x00
	.byte	0x05
.L080BCF18:
	str	r1, [sp, #0xa8]
	movs	r0, #1
	str	r0, [sp, #0x6c]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x68]
	add	r1, sp, #0x6c
	add	r0, sp, #0x68
	cmp	r4, #1
	bhs	.L080BCF32
	adds	r0, r1, #0
.L080BCF32:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BCF50
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BCF54
	mov	r0, r8
	bl	func_080D3378
	b	.L080BCF54
.L080BCF50:
	movs	r0, #0
	mov	r8, r0
.L080BCF54:
	adds	r5, r0, #0
	str	r5, [sp, #0xac]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xa8]
	cmp	r2, r7
	beq	.L080BCF7C
.L080BCF62:
	cmp	r3, #0
	beq	.L080BCF72
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCF72:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xa8]
	cmp	r2, r0
	bne	.L080BCF62
.L080BCF7C:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x6c]
	cmp	r0, #1
	bne	.L080BCF98
	cmp	r5, #0
	beq	.L080BCF94
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCF94:
	adds	r5, #0x10
	b	.L080BCFBA
.L080BCF98:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BCFB8
.L080BCFA0:
	cmp	r2, #0
	beq	.L080BCFB0
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BCFB0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BCFA0
.L080BCFB8:
	adds	r5, r2, #0
.L080BCFBA:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BCFCA
.L080BCFC4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BCFC4
.L080BCFCA:
	cmp	r0, #0
	beq	.L080BCFD2
	bl	func_080CFAE4
.L080BCFD2:
	ldr	r0, [sp, #0xac]
	add	r0, r8
	ldr	r7, [sp, #0xac]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BCFDE:
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0x85
	lsls	r1, r1, #3
	add	r1, sb
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0x96
	lsls	r7, r7, #3
	add	r7, sb
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080BD008
	bl	func_08000608
.L080BD008:
	str	r4, [r7]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r0, #0
	movs	r5, #0
	strh	r5, [r4]
	strh	r5, [r4, #2]
	strh	r5, [r4, #4]
	strh	r5, [r4, #6]
	strh	r5, [r4, #8]
	str	r5, [r4, #0xc]
	strb	r0, [r4, #0x10]
	strb	r0, [r4, #0x11]
	str	r5, [r4, #0x14]
	strb	r0, [r4, #0x18]
	ldr	r6, [pc, #0xd4]
	add	r6, sb
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080BD038
	bl	func_08000608
.L080BD038:
	str	r4, [r6]
	ldr	r0, [r7]
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r1, [r6]
	movs	r0, #0xc0
	strh	r0, [r1]
	ldr	r0, [r6]
	strh	r5, [r0, #2]
	ldr	r4, [r6]
	movs	r5, #0xba
	lsls	r5, r5, #3
	add	r5, sb
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #5
	strh	r0, [r1, #4]
	ldr	r0, [r6]
	movs	r1, #1
	movs	r2, #1
	mov	r8, r2
	mov	r3, r8
	strh	r3, [r0, #8]
	ldr	r0, [r6]
	strb	r1, [r0, #0x18]
	movs	r4, #0x97
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x18
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x18
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x18
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3, r6}
	stm	r4!, {r2, r3, r6}
	ldm	r0!, {r1, r7}
	stm	r4!, {r1, r7}
	mov	r0, sb
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0x98
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r7, [r4]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BD0CE
	ldrh	r3, [r4, #4]
.L080BD0CE:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x30]
	adds	r2, r2, r4
	add	r0, sp, #0x18
	adds	r1, r7, #0
	bl	func_08008F14
	add	r5, sp, #0x18
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BD108
	cmp	r1, #0
	beq	.L080BD0F8
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD0F8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BD1CE
	.word	0x000004B4
	.word	0x06010000
.L080BD108:
	str	r1, [sp, #0xa8]
	mov	r4, r8
	str	r4, [sp, #0x74]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x70]
	add	r1, sp, #0x74
	add	r0, sp, #0x70
	cmp	r4, #1
	bhs	.L080BD122
	adds	r0, r1, #0
.L080BD122:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BD140
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BD144
	mov	r0, r8
	bl	func_080D3378
	b	.L080BD144
.L080BD140:
	movs	r0, #0
	mov	r8, r0
.L080BD144:
	adds	r5, r0, #0
	str	r5, [sp, #0xac]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xa8]
	cmp	r2, r7
	beq	.L080BD16C
.L080BD152:
	cmp	r3, #0
	beq	.L080BD162
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD162:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xa8]
	cmp	r2, r0
	bne	.L080BD152
.L080BD16C:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x74]
	cmp	r0, #1
	bne	.L080BD188
	cmp	r5, #0
	beq	.L080BD184
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD184:
	adds	r5, #0x10
	b	.L080BD1AA
.L080BD188:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BD1A8
.L080BD190:
	cmp	r2, #0
	beq	.L080BD1A0
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD1A0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BD190
.L080BD1A8:
	adds	r5, r2, #0
.L080BD1AA:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BD1BA
.L080BD1B4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BD1B4
.L080BD1BA:
	cmp	r0, #0
	beq	.L080BD1C2
	bl	func_080CFAE4
.L080BD1C2:
	ldr	r0, [sp, #0xac]
	add	r0, r8
	ldr	r7, [sp, #0xac]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BD1CE:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0x99
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BD1E8
	ldrh	r3, [r2, #4]
.L080BD1E8:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BD21C
	cmp	r1, #0
	beq	.L080BD20E
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD20E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BD2E2
	.word	0x02A00000
	.byte	0x00
	.byte	0x05
.L080BD21C:
	str	r1, [sp, #0xa8]
	movs	r0, #1
	str	r0, [sp, #0x7c]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x78]
	add	r1, sp, #0x7c
	add	r0, sp, #0x78
	cmp	r4, #1
	bhs	.L080BD236
	adds	r0, r1, #0
.L080BD236:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BD254
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BD258
	mov	r0, r8
	bl	func_080D3378
	b	.L080BD258
.L080BD254:
	movs	r0, #0
	mov	r8, r0
.L080BD258:
	adds	r5, r0, #0
	str	r5, [sp, #0xac]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xa8]
	cmp	r2, r7
	beq	.L080BD280
.L080BD266:
	cmp	r3, #0
	beq	.L080BD276
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD276:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xa8]
	cmp	r2, r0
	bne	.L080BD266
.L080BD280:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x7c]
	cmp	r0, #1
	bne	.L080BD29C
	cmp	r5, #0
	beq	.L080BD298
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD298:
	adds	r5, #0x10
	b	.L080BD2BE
.L080BD29C:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BD2BC
.L080BD2A4:
	cmp	r2, #0
	beq	.L080BD2B4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD2B4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BD2A4
.L080BD2BC:
	adds	r5, r2, #0
.L080BD2BE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BD2CE
.L080BD2C8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BD2C8
.L080BD2CE:
	cmp	r0, #0
	beq	.L080BD2D6
	bl	func_080CFAE4
.L080BD2D6:
	ldr	r0, [sp, #0xac]
	add	r0, r8
	ldr	r7, [sp, #0xac]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BD2E2:
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0x86
	lsls	r1, r1, #3
	add	r1, sb
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0xa5
	lsls	r7, r7, #3
	add	r7, sb
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080BD30C
	bl	func_08000608
.L080BD30C:
	str	r4, [r7]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	ldr	r6, [pc, #0xc8]
	add	r6, sb
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080BD33C
	bl	func_08000608
.L080BD33C:
	str	r4, [r6]
	ldr	r0, [r7]
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r1, [r6]
	movs	r0, #0x80
	strh	r0, [r1]
	ldr	r1, [r6]
	movs	r0, #0x30
	strh	r0, [r1, #2]
	ldr	r4, [r6]
	movs	r5, #0xbb
	lsls	r5, r5, #3
	add	r5, sb
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #6
	strh	r0, [r1, #4]
	movs	r4, #0xa6
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x18
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x18
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x18
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	mov	r0, sb
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0xa7
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r7, [r4]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BD3C4
	ldrh	r3, [r4, #4]
.L080BD3C4:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	add	r0, sp, #0x18
	adds	r1, r7, #0
	bl	func_08008F14
	add	r5, sp, #0x18
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BD400
	cmp	r1, #0
	beq	.L080BD3EE
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD3EE:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BD4C6
	.word	0x052C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080BD400:
	str	r1, [sp, #0xa8]
	movs	r0, #1
	str	r0, [sp, #0x84]
	ldr	r0, [r6]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x80]
	add	r1, sp, #0x84
	add	r0, sp, #0x80
	cmp	r4, #1
	bhs	.L080BD41A
	adds	r0, r1, #0
.L080BD41A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BD438
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BD43C
	mov	r0, r8
	bl	func_080D3378
	b	.L080BD43C
.L080BD438:
	movs	r0, #0
	mov	r8, r0
.L080BD43C:
	adds	r5, r0, #0
	str	r5, [sp, #0xac]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0xa8]
	cmp	r2, r5
	beq	.L080BD464
.L080BD44A:
	cmp	r3, #0
	beq	.L080BD45A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD45A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0xa8]
	cmp	r2, r7
	bne	.L080BD44A
.L080BD464:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x84]
	cmp	r0, #1
	bne	.L080BD480
	cmp	r5, #0
	beq	.L080BD47C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD47C:
	adds	r5, #0x10
	b	.L080BD4A2
.L080BD480:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BD4A0
.L080BD488:
	cmp	r2, #0
	beq	.L080BD498
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD498:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BD488
.L080BD4A0:
	adds	r5, r2, #0
.L080BD4A2:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BD4B2
.L080BD4AC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BD4AC
.L080BD4B2:
	cmp	r0, #0
	beq	.L080BD4BA
	bl	func_080CFAE4
.L080BD4BA:
	ldr	r0, [sp, #0xac]
	add	r0, r8
	ldr	r7, [sp, #0xac]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BD4C6:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xa8
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BD4E0
	ldrh	r3, [r2, #4]
.L080BD4E0:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BD514
	cmp	r1, #0
	beq	.L080BD506
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD506:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BD5DA
	.word	0x02C00000
	.byte	0x00
	.byte	0x05
.L080BD514:
	str	r1, [sp, #0xa8]
	movs	r0, #1
	str	r0, [sp, #0x8c]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x88]
	add	r1, sp, #0x8c
	add	r0, sp, #0x88
	cmp	r4, #1
	bhs	.L080BD52E
	adds	r0, r1, #0
.L080BD52E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BD54C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BD550
	mov	r0, r8
	bl	func_080D3378
	b	.L080BD550
.L080BD54C:
	movs	r0, #0
	mov	r8, r0
.L080BD550:
	adds	r5, r0, #0
	str	r5, [sp, #0xac]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xa8]
	cmp	r2, r7
	beq	.L080BD578
.L080BD55E:
	cmp	r3, #0
	beq	.L080BD56E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD56E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xa8]
	cmp	r2, r0
	bne	.L080BD55E
.L080BD578:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x8c]
	cmp	r0, #1
	bne	.L080BD594
	cmp	r5, #0
	beq	.L080BD590
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD590:
	adds	r5, #0x10
	b	.L080BD5B6
.L080BD594:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BD5B4
.L080BD59C:
	cmp	r2, #0
	beq	.L080BD5AC
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD5AC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BD59C
.L080BD5B4:
	adds	r5, r2, #0
.L080BD5B6:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BD5C6
.L080BD5C0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BD5C0
.L080BD5C6:
	cmp	r0, #0
	beq	.L080BD5CE
	bl	func_080CFAE4
.L080BD5CE:
	ldr	r0, [sp, #0xac]
	add	r0, r8
	ldr	r7, [sp, #0xac]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BD5DA:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r7, [pc, #0x18c]
	add	r7, sb
	ldr	r1, [r7]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r5, r0, #0
	movs	r4, #0x9b
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080BD602
	bl	func_08000608
.L080BD602:
	str	r5, [r4]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r0, #0
	mov	r8, r0
	movs	r6, #0
	strh	r6, [r4]
	strh	r6, [r4, #2]
	strh	r6, [r4, #4]
	strh	r6, [r4, #6]
	strh	r6, [r4, #8]
	str	r6, [r4, #0xc]
	mov	r1, r8
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r6, [r4, #0x14]
	strb	r1, [r4, #0x18]
	ldr	r5, [pc, #0x148]
	add	r5, sb
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080BD636
	bl	func_08000608
.L080BD636:
	str	r4, [r5]
	movs	r0, #0x85
	strh	r0, [r4]
	movs	r0, #0x50
	strh	r0, [r4, #2]
	movs	r0, #0xbe
	lsls	r0, r0, #3
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r5]
	movs	r0, #0xa
	strh	r0, [r1, #4]
	ldr	r0, [r5]
	movs	r2, #1
	mov	sl, r2
	strh	r2, [r0, #8]
	ldr	r0, [r5]
	mov	r3, sl
	strb	r3, [r0, #0x18]
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [r7]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0xa0
	lsls	r7, r7, #3
	add	r7, sb
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080BD686
	bl	func_08000608
.L080BD686:
	str	r4, [r7]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	strh	r6, [r4]
	strh	r6, [r4, #2]
	strh	r6, [r4, #4]
	strh	r6, [r4, #6]
	strh	r6, [r4, #8]
	str	r6, [r4, #0xc]
	mov	r5, r8
	strb	r5, [r4, #0x10]
	strb	r5, [r4, #0x11]
	str	r6, [r4, #0x14]
	strb	r5, [r4, #0x18]
	ldr	r6, [pc, #0xd0]
	add	r6, sb
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080BD6B4
	bl	func_08000608
.L080BD6B4:
	str	r4, [r6]
	ldr	r0, [r7]
	ldr	r1, [pc, #0xc0]
	bl	func_0805E5A4
	ldr	r4, [r6]
	movs	r5, #0xbd
	lsls	r5, r5, #3
	add	r5, sb
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #8
	strh	r0, [r1, #4]
	ldr	r0, [r6]
	movs	r1, #1
	strh	r1, [r0, #8]
	ldr	r0, [r6]
	mov	r2, sl
	strb	r2, [r0, #0x18]
	movs	r4, #0xa1
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x18
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x18
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x18
	ldm	r0!, {r3, r6, r7}
	stm	r4!, {r3, r6, r7}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r6, r7}
	stm	r4!, {r6, r7}
	mov	r0, sb
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0xa2
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r7, [r4]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BD73C
	ldrh	r3, [r4, #4]
.L080BD73C:
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x40]
	adds	r2, r2, r0
	add	r0, sp, #0x18
	adds	r1, r7, #0
	bl	func_08008F14
	add	r1, sp, #0x18
	mov	sl, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BD784
	cmp	r1, #0
	beq	.L080BD766
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD766:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BD848
	.word	0x042C0000
	.word	0x04DC0000
	.word	0x05040000
	.word	0x091A0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080BD784:
	str	r1, [sp, #0xa8]
	add	r1, sp, #0x94
	movs	r5, #1
	str	r5, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0xa8]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x90
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080BD7A0
	adds	r0, r1, #0
.L080BD7A0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BD7BE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BD7C2
	mov	r0, r8
	bl	func_080D3378
	b	.L080BD7C2
.L080BD7BE:
	movs	r0, #0
	mov	r8, r0
.L080BD7C2:
	adds	r5, r0, #0
	str	r5, [sp, #0xac]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080BD7E0
.L080BD7CC:
	cmp	r3, #0
	beq	.L080BD7DC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD7DC:
	adds	r2, #0x10
	adds	r3, #0x10
.L080BD7E0:
	ldr	r0, [sp, #0xa8]
	cmp	r2, r0
	bne	.L080BD7CC
	adds	r5, r3, #0
	ldr	r1, [sp, #0x94]
	cmp	r1, #1
	bne	.L080BD802
	cmp	r5, #0
	beq	.L080BD7FE
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD7FE:
	adds	r5, #0x10
	b	.L080BD824
.L080BD802:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BD822
.L080BD80A:
	cmp	r2, #0
	beq	.L080BD81A
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD81A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BD80A
.L080BD822:
	adds	r5, r2, #0
.L080BD824:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BD834
.L080BD82E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BD82E
.L080BD834:
	cmp	r0, #0
	beq	.L080BD83C
	bl	func_080CFAE4
.L080BD83C:
	ldr	r0, [sp, #0xac]
	add	r0, r8
	ldr	r7, [sp, #0xac]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BD848:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r1, #0xa3
	lsls	r1, r1, #3
	add	r1, sb
	ldr	r0, [r1]
	adds	r2, r0, #0
	movs	r3, #0
	cmp	r2, #0
	beq	.L080BD862
	ldrh	r3, [r1, #4]
.L080BD862:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	adds	r1, r2, #0
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	r8, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BD898
	cmp	r1, #0
	beq	.L080BD88A
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD88A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BD964
	.word	0x03000000
	.byte	0x00
	.byte	0x05
.L080BD898:
	str	r1, [sp, #0xa8]
	movs	r0, #1
	add	r1, sp, #0x9c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0xa8]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x98
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080BD8B6
	mov	r0, sl
.L080BD8B6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BD8D4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BD8D8
	mov	r0, sb
	bl	func_080D3378
	b	.L080BD8D8
.L080BD8D4:
	movs	r0, #0
	mov	sb, r0
.L080BD8D8:
	adds	r5, r0, #0
	str	r5, [sp, #0xac]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xa8]
	cmp	r2, r7
	beq	.L080BD900
.L080BD8E6:
	cmp	r3, #0
	beq	.L080BD8F6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD8F6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xa8]
	cmp	r2, r0
	bne	.L080BD8E6
.L080BD900:
	adds	r5, r3, #0
	mov	r2, sl
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L080BD91E
	cmp	r5, #0
	beq	.L080BD91A
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD91A:
	adds	r5, #0x10
	b	.L080BD940
.L080BD91E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BD93E
.L080BD926:
	cmp	r2, #0
	beq	.L080BD936
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BD936:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BD926
.L080BD93E:
	adds	r5, r2, #0
.L080BD940:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BD950
.L080BD94A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BD94A
.L080BD950:
	cmp	r0, #0
	beq	.L080BD958
	bl	func_080CFAE4
.L080BD958:
	ldr	r0, [sp, #0xac]
	add	r0, sb
	ldr	r1, [sp, #0xac]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BD964:
	add	sp, #0xb0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080BCA98, .-func_080BCA98

@ ------------------------------------------------------------
@ func_080BD974  @ ROM 0x0BD974  (2002 bytes, 917 ins)  [Stan: func_080BDF40 @ 080BDF40]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BD974
	.type func_080BD974, %function
func_080BD974:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	adds	r5, r0, #0
	ldr	r1, [pc, #0x1ac]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080BD9BC
	movs	r2, #0x89
	lsls	r2, r2, #3
	adds	r4, r5, r2
	movs	r6, #2
.L080BD994:
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L080BD9B4
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [r4]
	str	r0, [r1]
	ldrh	r0, [r4, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L080BD9B4:
	adds	r4, #8
	subs	r6, #1
	cmp	r6, #0
	bge	.L080BD994
.L080BD9BC:
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	movs	r4, #0x88
	lsls	r4, r4, #3
	adds	r1, r5, r4
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L080BD9E6
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r1, [r1]
	str	r1, [r0]
	ldr	r6, [pc, #0x158]
	adds	r1, r5, r6
	ldrh	r1, [r1]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L080BD9E6:
	ldr	r7, [pc, #0x150]
	adds	r0, r5, r7
	ldr	r0, [r0]
	subs	r0, #2
	cmp	r0, #1
	bls	.L080BD9FE
	movs	r1, #0xb4
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	cmp	r0, #2
	bne	.L080BDA22
.L080BD9FE:
	adds	r0, r5, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r2, #0x8d
	lsls	r2, r2, #3
	adds	r0, r5, r2
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080BDA16
	ldrh	r2, [r0, #4]
.L080BDA16:
	ldr	r3, [pc, #0x124]
	adds	r0, r5, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080BDA22:
	ldr	r4, [pc, #0x10c]
	adds	r0, r5, r4
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080BDA52
	adds	r0, r5, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r6, #0x92
	lsls	r6, r6, #3
	adds	r3, r5, r6
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080BDA46
	ldrh	r2, [r3, #4]
.L080BDA46:
	ldr	r7, [pc, #0xf8]
	adds	r0, r5, r7
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080BDA52:
	adds	r0, r5, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r0, #0x97
	lsls	r0, r0, #3
	adds	r3, r5, r0
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080BDA6C
	ldrh	r2, [r3, #4]
.L080BDA6C:
	ldr	r3, [pc, #0xd4]
	adds	r0, r5, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	movs	r4, #0xb4
	lsls	r4, r4, #3
	adds	r0, r5, r4
	ldr	r0, [r0]
	subs	r0, #4
	cmp	r0, #1
	bhi	.L080BDA88
	b	.L080BDD78
.L080BDA88:
	movs	r7, #0xa5
	lsls	r7, r7, #3
	adds	r6, r5, r7
	ldr	r0, [r6]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080BDA9C
	b	.L080BDD3C
.L080BDA9C:
	movs	r0, #0xa6
	lsls	r0, r0, #3
	adds	r4, r5, r0
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sp
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sp
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	adds	r0, r5, #0
	bl	func_08008918
	adds	r6, r0, #0
	movs	r7, #0xa7
	lsls	r7, r7, #3
	adds	r4, r5, r7
	ldr	r7, [r4]
	movs	r1, #0xbb
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BDAFA
	ldrh	r3, [r4, #4]
.L080BDAFA:
	str	r6, [sp, #0x40]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x48]
	adds	r2, r2, r4
	mov	r0, sp
	adds	r1, r7, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BDB4C
	cmp	r1, #0
	beq	.L080BDB24
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDB24:
	ldr	r3, [sp, #0x40]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L080BDC1C
	.word	0x060B0000
	.word	0x04440000
	.word	0x05A40000
	.word	0x04640000
	.word	0x048C0000
	.word	0x04B40000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080BDB4C:
	str	r1, [sp, #0x44]
	movs	r0, #1
	str	r0, [sp, #0x24]
	ldr	r4, [sp, #0x40]
	ldr	r0, [r4]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x20]
	add	r1, sp, #0x24
	add	r0, sp, #0x20
	cmp	r4, #1
	bhs	.L080BDB68
	adds	r0, r1, #0
.L080BDB68:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BDB86
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BDB8A
	mov	r0, sb
	bl	func_080D3378
	b	.L080BDB8A
.L080BDB86:
	movs	r0, #0
	mov	sb, r0
.L080BDB8A:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r7, [sp, #0x40]
	ldr	r2, [r7]
	mov	r3, r8
	b	.L080BDBAA
.L080BDB96:
	cmp	r3, #0
	beq	.L080BDBA6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDBA6:
	adds	r2, #0x10
	adds	r3, #0x10
.L080BDBAA:
	ldr	r0, [sp, #0x44]
	cmp	r2, r0
	bne	.L080BDB96
	adds	r4, r3, #0
	ldr	r0, [sp, #0x24]
	cmp	r0, #1
	bne	.L080BDBCC
	cmp	r4, #0
	beq	.L080BDBC8
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDBC8:
	adds	r4, #0x10
	b	.L080BDBF4
.L080BDBCC:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080BDBF2
.L080BDBD4:
	cmp	r2, #0
	beq	.L080BDBE4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDBE4:
	movs	r6, #1
	rsbs	r6, r6, #0
	add	ip, r6
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L080BDBD4
.L080BDBF2:
	adds	r4, r2, #0
.L080BDBF4:
	ldr	r0, [sp, #0x40]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BDC06
.L080BDC00:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BDC00
.L080BDC06:
	cmp	r0, #0
	beq	.L080BDC0E
	bl	func_080CFAE4
.L080BDC0E:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x40]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080BDC1C:
	adds	r0, r5, #0
	bl	func_08008918
	adds	r4, r0, #0
	movs	r3, #0xa8
	lsls	r3, r3, #3
	adds	r2, r5, r3
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BDC36
	ldrh	r3, [r2, #4]
.L080BDC36:
	str	r4, [sp, #0x40]
	mov	r0, sp
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L080BDC68
	cmp	r1, #0
	beq	.L080BDC5A
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDC5A:
	ldr	r1, [sp, #0x40]
	ldr	r0, [r1, #4]
	adds	r0, #0x10
	str	r0, [r1, #4]
	b	.L080BDD3C
	.word	0x050002C0
.L080BDC68:
	str	r1, [sp, #0x44]
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r2, [sp, #0x40]
	ldr	r0, [r2]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r1, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L080BDC84
	adds	r0, r1, #0
.L080BDC84:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BDCA2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BDCA6
	mov	r0, sb
	bl	func_080D3378
	b	.L080BDCA6
.L080BDCA2:
	movs	r0, #0
	mov	sb, r0
.L080BDCA6:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r4, [sp, #0x40]
	ldr	r2, [r4]
	mov	r3, r8
	ldr	r6, [sp, #0x44]
	cmp	r2, r6
	beq	.L080BDCD0
.L080BDCB6:
	cmp	r3, #0
	beq	.L080BDCC6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDCC6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x44]
	cmp	r2, r7
	bne	.L080BDCB6
.L080BDCD0:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L080BDCEC
	cmp	r4, #0
	beq	.L080BDCE8
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDCE8:
	adds	r4, #0x10
	b	.L080BDD14
.L080BDCEC:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080BDD12
.L080BDCF4:
	cmp	r2, #0
	beq	.L080BDD04
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDD04:
	movs	r6, #1
	rsbs	r6, r6, #0
	add	ip, r6
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L080BDCF4
.L080BDD12:
	adds	r4, r2, #0
.L080BDD14:
	ldr	r0, [sp, #0x40]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BDD26
.L080BDD20:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BDD20
.L080BDD26:
	cmp	r0, #0
	beq	.L080BDD2E
	bl	func_080CFAE4
.L080BDD2E:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x40]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080BDD3C:
	ldr	r3, [pc, #0x30]
	adds	r0, r5, r3
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L080BDDA6
	adds	r0, r5, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r6, #0xa6
	lsls	r6, r6, #3
	adds	r3, r5, r6
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080BDD60
	ldrh	r2, [r3, #4]
.L080BDD60:
	ldr	r7, [pc, #0x10]
	adds	r0, r5, r7
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	b	.L080BDDA6
	.word	0x05AC0000
	.word	0x052C0000
	.byte	0x00
	.byte	0x00
.L080BDD78:
	ldr	r1, [pc, #0x58]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080BDDA6
	adds	r0, r5, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r2, #0xa6
	lsls	r2, r2, #3
	adds	r0, r5, r2
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080BDD9A
	ldrh	r2, [r0, #4]
.L080BDD9A:
	ldr	r3, [pc, #0x3c]
	adds	r0, r5, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080BDDA6:
	movs	r4, #0xb4
	lsls	r4, r4, #3
	adds	r0, r5, r4
	ldr	r0, [r0]
	cmp	r0, #3
	beq	.L080BDDDC
	cmp	r0, #0
	beq	.L080BDDDC
	movs	r6, #0x9b
	lsls	r6, r6, #3
	adds	r0, r5, r6
	ldr	r4, [r0]
	adds	r0, r5, #0
	bl	func_080C0404
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	b	.L080BDE04
	.word	0x060B0000
	.word	0x052C0000
	.byte	0x00
	.byte	0x00
.L080BDDDC:
	ldr	r7, [pc, #0xcc]
	adds	r6, r5, r7
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.L080BDE04
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r4, [r0]
	adds	r0, r5, #0
	bl	func_080C0404
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	movs	r0, #0
	strb	r0, [r6]
.L080BDE04:
	movs	r2, #0x9b
	lsls	r2, r2, #3
	adds	r6, r5, r2
	ldr	r0, [r6]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080BDE18
	b	.L080BE0A4
.L080BDE18:
	movs	r3, #0x9c
	lsls	r3, r3, #3
	adds	r4, r5, r3
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sp
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sp
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3, r6}
	stm	r4!, {r2, r3, r6}
	ldm	r0!, {r1, r7}
	stm	r4!, {r1, r7}
	adds	r0, r5, #0
	bl	func_08008918
	adds	r6, r0, #0
	movs	r2, #0x9d
	lsls	r2, r2, #3
	adds	r4, r5, r2
	ldr	r7, [r4]
	movs	r3, #0xbe
	lsls	r3, r3, #3
	adds	r0, r5, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BDE76
	ldrh	r3, [r4, #4]
.L080BDE76:
	str	r6, [sp, #0x40]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	mov	r0, sp
	adds	r1, r7, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BDEB4
	cmp	r1, #0
	beq	.L080BDEA0
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDEA0:
	ldr	r3, [sp, #0x40]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L080BDF84
	.word	0x060E0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080BDEB4:
	str	r1, [sp, #0x44]
	movs	r0, #1
	str	r0, [sp, #0x34]
	ldr	r4, [sp, #0x40]
	ldr	r0, [r4]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x30]
	add	r1, sp, #0x34
	add	r0, sp, #0x30
	cmp	r4, #1
	bhs	.L080BDED0
	adds	r0, r1, #0
.L080BDED0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BDEEE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BDEF2
	mov	r0, sb
	bl	func_080D3378
	b	.L080BDEF2
.L080BDEEE:
	movs	r0, #0
	mov	sb, r0
.L080BDEF2:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r7, [sp, #0x40]
	ldr	r2, [r7]
	mov	r3, r8
	b	.L080BDF12
.L080BDEFE:
	cmp	r3, #0
	beq	.L080BDF0E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDF0E:
	adds	r2, #0x10
	adds	r3, #0x10
.L080BDF12:
	ldr	r0, [sp, #0x44]
	cmp	r2, r0
	bne	.L080BDEFE
	adds	r4, r3, #0
	ldr	r0, [sp, #0x34]
	cmp	r0, #1
	bne	.L080BDF34
	cmp	r4, #0
	beq	.L080BDF30
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDF30:
	adds	r4, #0x10
	b	.L080BDF5C
.L080BDF34:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080BDF5A
.L080BDF3C:
	cmp	r2, #0
	beq	.L080BDF4C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDF4C:
	movs	r6, #1
	rsbs	r6, r6, #0
	add	ip, r6
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L080BDF3C
.L080BDF5A:
	adds	r4, r2, #0
.L080BDF5C:
	ldr	r0, [sp, #0x40]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BDF6E
.L080BDF68:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BDF68
.L080BDF6E:
	cmp	r0, #0
	beq	.L080BDF76
	bl	func_080CFAE4
.L080BDF76:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x40]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080BDF84:
	adds	r0, r5, #0
	bl	func_08008918
	adds	r4, r0, #0
	movs	r3, #0x9e
	lsls	r3, r3, #3
	adds	r2, r5, r3
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BDF9E
	ldrh	r3, [r2, #4]
.L080BDF9E:
	str	r4, [sp, #0x40]
	mov	r0, sp
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L080BDFD0
	cmp	r1, #0
	beq	.L080BDFC2
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BDFC2:
	ldr	r1, [sp, #0x40]
	ldr	r0, [r1, #4]
	adds	r0, #0x10
	str	r0, [r1, #4]
	b	.L080BE0A4
	.word	0x05000340
.L080BDFD0:
	str	r1, [sp, #0x44]
	movs	r0, #1
	str	r0, [sp, #0x3c]
	ldr	r2, [sp, #0x40]
	ldr	r0, [r2]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x38]
	add	r1, sp, #0x3c
	add	r0, sp, #0x38
	cmp	r4, #1
	bhs	.L080BDFEC
	adds	r0, r1, #0
.L080BDFEC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BE00A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BE00E
	mov	r0, sb
	bl	func_080D3378
	b	.L080BE00E
.L080BE00A:
	movs	r0, #0
	mov	sb, r0
.L080BE00E:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r4, [sp, #0x40]
	ldr	r2, [r4]
	mov	r3, r8
	ldr	r6, [sp, #0x44]
	cmp	r2, r6
	beq	.L080BE038
.L080BE01E:
	cmp	r3, #0
	beq	.L080BE02E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BE02E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x44]
	cmp	r2, r7
	bne	.L080BE01E
.L080BE038:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L080BE054
	cmp	r4, #0
	beq	.L080BE050
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BE050:
	adds	r4, #0x10
	b	.L080BE07C
.L080BE054:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080BE07A
.L080BE05C:
	cmp	r2, #0
	beq	.L080BE06C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BE06C:
	movs	r6, #1
	rsbs	r6, r6, #0
	add	ip, r6
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L080BE05C
.L080BE07A:
	adds	r4, r2, #0
.L080BE07C:
	ldr	r0, [sp, #0x40]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BE08E
.L080BE088:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BE088
.L080BE08E:
	cmp	r0, #0
	beq	.L080BE096
	bl	func_080CFAE4
.L080BE096:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x40]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080BE0A4:
	adds	r0, r5, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r6, #0x9c
	lsls	r6, r6, #3
	adds	r3, r5, r6
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080BE0BE
	ldrh	r2, [r3, #4]
.L080BE0BE:
	ldr	r7, [pc, #0x88]
	adds	r0, r5, r7
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	ldr	r1, [pc, #0x80]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080BE106
	ldr	r2, [pc, #0x78]
	adds	r4, r5, r2
	ldr	r1, [r4]
	movs	r3, #0xc1
	lsls	r3, r3, #3
	adds	r0, r5, r3
	ldrb	r0, [r0]
	strh	r0, [r1]
	ldr	r1, [r4]
	movs	r0, #0x50
	strh	r0, [r1, #2]
	adds	r0, r5, #0
	bl	func_08008928
	movs	r6, #0xa1
	lsls	r6, r6, #3
	adds	r3, r5, r6
	ldr	r1, [r3]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080BE100
	ldrh	r2, [r3, #4]
.L080BE100:
	ldr	r3, [r4]
	bl	func_0805E6E0
.L080BE106:
	ldr	r7, [pc, #0x4c]
	adds	r0, r5, r7
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080BE136
	adds	r0, r5, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r0, #0xab
	lsls	r0, r0, #3
	adds	r3, r5, r0
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080BE12A
	ldrh	r2, [r3, #4]
.L080BE12A:
	ldr	r3, [pc, #0x2c]
	adds	r0, r5, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080BE136:
	add	sp, #0x48
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000004DC
	.word	0x0000060D
	.word	0x00000504
	.word	0x0000060C
	.word	0x00000554
	.size func_080BD974, .-func_080BD974

@ ------------------------------------------------------------
@ func_080BE15C  @ ROM 0x0BE15C  (554 bytes, 257 ins)  [Stan: func_080BE728 @ 080BE728]
@   refs: 0x081078C0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BE15C
	.type func_080BE15C, %function
func_080BE15C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x44
	mov	sb, r0
	cmp	r1, #0x3c
	beq	.L080BE170
	b	.L080BE376
.L080BE170:
	ldr	r5, [pc, #0x90]
	add	r5, sb
	ldrb	r0, [r5]
	subs	r0, #1
	movs	r1, #0
	mov	sl, r1
	strb	r0, [r5]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #9
	bne	.L080BE194
	movs	r0, #0xaf
	lsls	r0, r0, #3
	add	r0, sb
	movs	r1, #0xc0
	lsls	r1, r1, #1
	bl	func_08008C30
.L080BE194:
	ldrb	r0, [r5]
	add	r1, sp, #0xc
	movs	r2, #0
	bl	func_0804E98C
	ldrb	r0, [r5]
	cmp	r0, #9
	bhi	.L080BE1C4
	add	r0, sp, #0x14
	ldr	r1, [pc, #0x60]
	movs	r2, #3
	bl	func_080D314C
	add	r1, sp, #0xc
	adds	r0, r1, #0
	ldrb	r0, [r0]
	strb	r0, [r1, #2]
	adds	r0, r1, #0
	ldrb	r0, [r0, #1]
	strb	r0, [r1, #3]
	movs	r0, #0x82
	strb	r0, [r1]
	movs	r0, #0x4f
	strb	r0, [r1, #1]
.L080BE1C4:
	add	r0, sp, #0x28
	movs	r6, #4
	movs	r7, #2
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x28]
	mov	r4, sb
	adds	r4, #0xc
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	ldrb	r0, [r5]
	mov	r8, r4
	cmp	r0, #9
	bls	.L080BE20C
	movs	r1, #1
	add	r0, sp, #0x2c
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x2c]
	add	r2, sp, #0xc
	str	r2, [sp]
	mov	r3, sl
	str	r3, [sp, #4]
	str	r1, [sp, #8]
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	b	.L080BE22A
	.word	0x000005FD
	.word	0x081078C0
.L080BE20C:
	movs	r1, #3
	add	r0, sp, #0x30
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x30]
	add	r4, sp, #0xc
	str	r4, [sp]
	mov	r6, sl
	str	r6, [sp, #4]
	str	r1, [sp, #8]
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
.L080BE22A:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r0, #0xb6
	lsls	r0, r0, #3
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r5, r4, #0
	lsls	r2, r2, #5
	ldr	r7, [pc, #0x2c]
	adds	r2, r2, r7
	add	r0, sp, #0x18
	mov	r1, r8
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	r8, r0
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080BE27C
	cmp	r1, #0
	beq	.L080BE270
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BE270:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080BE342
	.word	0x06010000
.L080BE27C:
	str	r1, [sp, #0x3c]
	movs	r0, #1
	str	r0, [sp, #0x38]
	ldr	r0, [r5]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x34]
	add	r1, sp, #0x38
	add	r0, sp, #0x34
	cmp	r4, #1
	bhs	.L080BE296
	adds	r0, r1, #0
.L080BE296:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BE2B4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080BE2B8
	mov	r0, sl
	bl	func_080D3378
	b	.L080BE2B8
.L080BE2B4:
	movs	r0, #0
	mov	sl, r0
.L080BE2B8:
	adds	r4, r0, #0
	str	r4, [sp, #0x40]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r7, [sp, #0x3c]
	cmp	r2, r7
	beq	.L080BE2E0
.L080BE2C6:
	cmp	r3, #0
	beq	.L080BE2D6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BE2D6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x3c]
	cmp	r2, r0
	bne	.L080BE2C6
.L080BE2E0:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x38]
	cmp	r0, #1
	bne	.L080BE2FC
	cmp	r4, #0
	beq	.L080BE2F8
	adds	r0, r4, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BE2F8:
	adds	r4, #0x10
	b	.L080BE31E
.L080BE2FC:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080BE31C
.L080BE304:
	cmp	r2, #0
	beq	.L080BE314
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BE314:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BE304
.L080BE31C:
	adds	r4, r2, #0
.L080BE31E:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BE32E
.L080BE328:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BE328
.L080BE32E:
	cmp	r0, #0
	beq	.L080BE336
	bl	func_080CFAE4
.L080BE336:
	ldr	r0, [sp, #0x40]
	add	r0, sl
	ldr	r7, [sp, #0x40]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080BE342:
	ldr	r0, [pc, #0x44]
	add	r0, sb
	ldrb	r2, [r0]
	cmp	r2, #0
	bne	.L080BE376
	movs	r1, #0xb4
	lsls	r1, r1, #3
	add	r1, sb
	movs	r0, #4
	str	r0, [r1]
	ldr	r0, [pc, #0x34]
	add	r0, sb
	str	r2, [r0]
	movs	r0, #0xaf
	lsls	r0, r0, #3
	add	r0, sb
	movs	r1, #0x80
	lsls	r1, r1, #1
	bl	func_08008C30
	movs	r0, #0xb0
	lsls	r0, r0, #3
	add	r0, sb
	movs	r1, #0xbb
	bl	func_08008B74
.L080BE376:
	add	sp, #0x44
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000005FD
	.word	0x000005AC
	.size func_080BE15C, .-func_080BE15C

@ ------------------------------------------------------------
@ func_080BE390  @ ROM 0x0BE390  (222 bytes, 104 ins)  [Stan: func_080BE954 @ 080BE954]
@   refs: 0x081078C4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BE390
	.type func_080BE390, %function
func_080BE390:
	push	{r4, r5, lr}
	sub	sp, #0x1c
	adds	r2, r0, #0
	mov	r1, sp
	ldr	r0, [pc, #0x34]
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	movs	r0, #0xc3
	lsls	r0, r0, #3
	adds	r1, r2, r0
	ldr	r3, [pc, #0x24]
	adds	r0, r2, r3
	ldr	r0, [r0]
	lsls	r0, r0, #2
	add	r0, sp, r0
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r4, [pc, #0x1c]
	adds	r0, r2, r4
	ldrb	r1, [r0]
	cmp	r1, #2
	bhi	.L080BE3DC
	movs	r5, #0xc0
	lsls	r5, r5, #3
	adds	r1, r2, r5
	movs	r0, #2
	b	.L080BE464
	.word	0x78C40000
	.word	0x06140810
	.word	0x061C0000
	.byte	0x00
	.byte	0x00
.L080BE3DC:
	subs	r0, r1, #3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080BE3F0
	movs	r0, #0xc0
	lsls	r0, r0, #3
	adds	r1, r2, r0
	movs	r0, #3
	b	.L080BE464
.L080BE3F0:
	subs	r0, r1, #6
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080BE404
	movs	r3, #0xc0
	lsls	r3, r3, #3
	adds	r1, r2, r3
	movs	r0, #4
	b	.L080BE464
.L080BE404:
	adds	r0, r1, #0
	subs	r0, #9
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #1
	bhi	.L080BE41A
	movs	r4, #0xc0
	lsls	r4, r4, #3
	adds	r1, r2, r4
	movs	r0, #5
	b	.L080BE464
.L080BE41A:
	adds	r0, r1, #0
	subs	r0, #0xb
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080BE430
	movs	r5, #0xc0
	lsls	r5, r5, #3
	adds	r1, r2, r5
	movs	r0, #7
	b	.L080BE464
.L080BE430:
	adds	r0, r1, #0
	subs	r0, #0xe
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080BE446
	movs	r0, #0xc0
	lsls	r0, r0, #3
	adds	r1, r2, r0
	movs	r0, #9
	b	.L080BE464
.L080BE446:
	adds	r0, r1, #0
	subs	r0, #0x11
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080BE45C
	movs	r3, #0xc0
	lsls	r3, r3, #3
	adds	r1, r2, r3
	movs	r0, #0xa
	b	.L080BE464
.L080BE45C:
	movs	r4, #0xc0
	lsls	r4, r4, #3
	adds	r1, r2, r4
	movs	r0, #0xb
.L080BE464:
	strb	r0, [r1]
	add	sp, #0x1c
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080BE390, .-func_080BE390

@ ------------------------------------------------------------
@ func_080BE470  @ ROM 0x0BE470  (142 bytes, 71 ins)  [Stan: func_080BEA34 @ 080BEA34]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BE470
	.type func_080BE470, %function
func_080BE470:
	push	{r4, lr}
	movs	r2, #0xb4
	lsls	r2, r2, #3
	adds	r1, r0, r2
	movs	r2, #0
	str	r2, [r1]
	ldr	r3, [pc, #0x80]
	adds	r1, r0, r3
	str	r2, [r1]
	movs	r4, #0xb5
	lsls	r4, r4, #3
	adds	r1, r0, r4
	str	r2, [r1]
	adds	r3, #8
	adds	r1, r0, r3
	str	r2, [r1]
	adds	r4, #0x53
	adds	r1, r0, r4
	strb	r2, [r1]
	adds	r3, #0x4e
	adds	r1, r0, r3
	strb	r2, [r1]
	subs	r4, #2
	adds	r1, r0, r4
	strb	r2, [r1]
	subs	r3, #2
	adds	r1, r0, r3
	strb	r2, [r1]
	adds	r4, #4
	adds	r3, r0, r4
	movs	r1, #0x3c
	strb	r1, [r3]
	ldr	r3, [pc, #0x50]
	adds	r1, r0, r3
	strb	r2, [r1]
	adds	r4, #2
	adds	r1, r0, r4
	strb	r2, [r1]
	movs	r1, #0xc1
	lsls	r1, r1, #3
	adds	r3, r0, r1
	movs	r1, #0x85
	strb	r1, [r3]
	ldr	r3, [pc, #0x40]
	adds	r1, r0, r3
	strb	r2, [r1]
	adds	r4, #0xb
	adds	r1, r0, r4
	strb	r2, [r1]
	adds	r3, #2
	adds	r1, r0, r3
	strb	r2, [r1]
	adds	r4, #4
	adds	r1, r0, r4
	movs	r3, #1
	strb	r3, [r1]
	subs	r4, #2
	adds	r1, r0, r4
	strb	r2, [r1]
	adds	r4, #1
	adds	r1, r0, r4
	strb	r3, [r1]
	ldr	r3, [pc, #0x1c]
	adds	r1, r0, r3
	strb	r2, [r1]
	adds	r4, #3
	adds	r0, r0, r4
	strb	r2, [r0]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x000005A4
	.word	0x000005FE
	.word	0x00000609
	.word	0x0000060F
	.size func_080BE470, .-func_080BE470

@ ------------------------------------------------------------
@ func_080BE510  @ ROM 0x0BE510  (1558 bytes, 352 ins)  [Stan: func_080BEAD4 @ 080BEAD4]
@   refs: 0x080BE634
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BE510
	.type func_080BE510, %function
func_080BE510:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x24
	adds	r7, r0, #0
	movs	r0, #0
	str	r0, [sp, #0x10]
	movs	r1, #0
	str	r1, [sp, #0x14]
	ldr	r2, [pc, #0x8c]
	adds	r0, r7, r2
	strb	r1, [r0]
	ldr	r1, [pc, #0x88]
	adds	r0, r7, r1
	mov	r2, sp
	ldrb	r2, [r2, #0x14]
	strb	r2, [r0]
	movs	r3, #0
	str	r3, [sp, #0x18]
	movs	r0, #0x85
	lsls	r0, r0, #8
	str	r0, [sp, #0x1c]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r3, #0xba
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	movs	r0, #0x83
	lsls	r0, r0, #3
	adds	r0, r0, r7
	mov	r8, r0
	ldr	r1, [r0]
	mov	sl, r1
	adds	r0, r7, #0
	bl	func_080088E4
	mov	sb, r0
	adds	r0, r7, #0
	bl	func_08008928
	str	r0, [sp, #0x20]
	adds	r0, r7, #0
	bl	func_08008920
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	ldr	r2, [pc, #0x34]
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sl
	mov	r1, sb
	ldr	r2, [sp, #0x20]
	adds	r3, r5, #0
	bl	func_08050AC8
	mov	r3, r8
	ldr	r4, [r3]
	adds	r0, r7, #0
	bl	func_080C0584
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_08050BDC
	b	.L080BEB08
	.word	0x06110000
	.word	0x06120000
	.word	0x057C0000
	.byte	0x00
	.byte	0x00
.L080BE5C0:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	movs	r2, #0x83
	lsls	r2, r2, #3
	adds	r4, r7, r2
	ldr	r0, [r4]
	bl	func_08050AC0
	adds	r6, r0, #0
	ldr	r4, [r4]
	mov	sb, r4
	adds	r0, r7, #0
	bl	func_080088E4
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_08008928
	mov	sl, r0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	ldr	r3, [pc, #0x24]
	adds	r1, r7, r3
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	mov	r2, sl
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bls	.L080BE620
	b	.L080BE8E2
.L080BE620:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000057C
	.word	0x080BE634
	.word	0x080BE650
	.word	0x080BE8E2
	.word	0x080BE8E2
	.word	0x080BE6F8
	.word	0x080BE8C6
	.word	0x080BE8E2
	.word	0x080BE8E2
	.word	0x28089804
	.word	0x22B4D105
	.word	0x18B900D2
	.word	0x60082001
	.word	0x2383E13F
	.word	0x18F800DB
	.word	0xF7926800
	.word	0x9804FA3D
	.word	0xD0002805
	.word	0x490CE135
	.word	0x6822187C
	.word	0x42486811
	.word	0x28004308
	.word	0x4909DB0E
	.word	0x300C1C10
	.word	0x23012201
	.word	0xFE76F74A
	.word	0xF74A1C38
	.word	0x6882F957
	.word	0x69126821
	.word	0xFD14F014
	.word	0xE00C6820
	.word	0x0000043C
	.word	0x00000889
	.word	0xF74A1C38
	.word	0x1C38F88D
	.word	0xF95CF7FF
	.word	0x18B84A0C
	.word	0x68006800
	.word	0x43024242
	.word	0xDBF12A00
	.word	0x18FC4B08
	.word	0x49086820
	.word	0x2201300C
	.word	0xF74A2301
	.word	0x1C38FE3B
	.word	0xF932F74A
	.word	0x68216882
	.word	0xF0146912
	.word	0xE0F8FCEF
	.word	0x0000043C
	.word	0x00000889
	.word	0xDC052E05
	.word	0xDB002E04
	.word	0x2E01E0EF
	.word	0xE002D00A
	.word	0xD1002E06
	.word	0x2183E0B6
	.word	0x187800C9
	.word	0xF7926800
	.word	0xE0E2F9F3
	.word	0x2A079A04
	.word	0xE0DED900
	.word	0x49020090
	.word	0x68001840
	.word	0x00004687
	.word	0x080BE734
	.word	0x080BE754
	.word	0x080BE77C
	.word	0x080BE798
	.word	0x080BE7B4
	.word	0x080BE7D4
	.word	0x080BE804
	.word	0x080BE8E2
	.word	0x080BE85C
	.word	0x00DB2383
	.word	0x680018F8
	.word	0x4A054904
	.word	0x24004B05
	.word	0x94019400
	.word	0xF7929402
	.word	0xE0B8FA27
	.word	0x081078E0
	.word	0x081078F4
	.word	0x081078FC
	.word	0x00C92183
	.word	0x68001878
	.word	0xF7924903
	.word	0x9A04F9C7
	.word	0x92043201
	.word	0x0000E0A7
	.word	0x08107904
	.word	0x00DB2383
	.word	0x680018F8
	.word	0xF7924903
	.word	0x9804F9B9
	.word	0x90043001
	.word	0x0000E099
	.word	0x0810792C
	.word	0x00C92183
	.word	0x68001878
	.word	0xF7924904
	.word	0x2200F9AB
	.word	0x9B049205
	.word	0x93043301
	.word	0x0000E089
	.word	0x08107968
	.word	0x00C02083
	.word	0x6820183C
	.word	0xF7924907
	.word	0x6820F99B
	.word	0xF9BEF792
	.word	0x91052100
	.word	0x32019A04
	.word	0x4B039204
	.word	0x700118F8
	.word	0x0000E073
	.word	0x081079CC
	.word	0x00000611
	.word	0x00D22283
	.word	0x680018B8
	.word	0x4A0E490D
	.word	0x24004B0E
	.word	0x94019400
	.word	0xF7929402
	.word	0x4B0CF9CF
	.word	0x700418F8
	.word	0x1878490B
	.word	0x4A0B6004
	.word	0x700418B8
	.word	0x18F93B04
	.word	0x70082001
	.word	0x30019804
	.word	0x21009004
	.word	0xE04E9105
	.word	0x08107A18
	.word	0x08107A28
	.word	0x08107A34
	.word	0x00000612
	.word	0x000005AC
	.word	0x00000609
	.word	0x00D22283
	.word	0x680018B8
	.word	0xF7924904
	.word	0x9B04F957
	.word	0x93043301
	.word	0x90052000
	.word	0x0000E035
	.word	0x08107A40
	.word	0x00C92183
	.word	0x68001878
	.word	0xF97AF792
	.word	0xD0022801
	.word	0xD00C2802
	.word	0x9A04E027
	.word	0xD1022A00
	.word	0x93042301
	.word	0x9804E021
	.word	0xD11E2806
	.word	0x91042107
	.word	0x9A04E01B
	.word	0xD1022A00
	.word	0x93042307
	.word	0x9804E015
	.word	0xD1122806
	.word	0x91042101
	.word	0x92062200
	.word	0x2E05E00D
	.word	0x9B06D10B
	.word	0xD1082B00
	.word	0x28049804
	.word	0x2183D105
	.word	0x187800C9
	.word	0xF7926800
	.byte	0x41
	.byte	0xF9
.L080BE8E2:
	ldr	r4, [sp, #0x10]
	subs	r4, #1
	cmp	r4, #3
	beq	.L080BE92C
	cmp	r4, #3
	bgt	.L080BE8F4
	cmp	r4, #2
	beq	.L080BE8FC
	b	.L080BEB02
.L080BE8F4:
	cmp	r4, #4
	bne	.L080BE8FA
	b	.L080BEA28
.L080BE8FA:
	b	.L080BEB02
.L080BE8FC:
	ldr	r2, [sp, #0x14]
	cmp	r2, #0
	bne	.L080BE914
	ldr	r3, [pc, #0x20]
	adds	r0, r7, r3
	movs	r1, #1
	strb	r1, [r0]
	ldr	r2, [pc, #0x1c]
	adds	r0, r7, r2
	strb	r1, [r0]
	movs	r3, #1
	str	r3, [sp, #0x14]
.L080BE914:
	movs	r1, #0xb0
	lsls	r1, r1, #3
	adds	r0, r7, r1
	movs	r1, #0xbd
	bl	func_08008B90
	b	.L080BEB02
	.word	0x06090000
	.word	0x060E0000
	.byte	0x00
	.byte	0x00
.L080BE92C:
	ldr	r2, [pc, #0x28]
	adds	r5, r7, r2
	ldrb	r0, [r5]
	cmp	r0, #0
	bne	.L080BE942
	movs	r3, #0xb0
	lsls	r3, r3, #3
	adds	r0, r7, r3
	movs	r1, #0xbd
	bl	func_08008B90
.L080BE942:
	ldr	r0, [sp, #0x14]
	cmp	r0, #0x1e
	bne	.L080BE964
	ldr	r1, [pc, #0x10]
	adds	r0, r7, r1
	movs	r1, #1
	str	r1, [r0]
	ldr	r2, [pc, #0xc]
	adds	r0, r7, r2
	strb	r1, [r0]
	b	.L080BEA16
	.word	0x00000611
	.word	0x000005AC
	.word	0x0000060E
.L080BE964:
	ldr	r3, [sp, #0x14]
	cmp	r3, #0x3c
	bne	.L080BE978
	ldr	r0, [pc, #8]
	adds	r1, r7, r0
	movs	r0, #2
	str	r0, [r1]
	b	.L080BE984
	.word	0x000005AC
.L080BE978:
	ldr	r3, [sp, #0x14]
	cmp	r3, #0x5a
	bne	.L080BE998
	ldr	r1, [pc, #0x10]
	adds	r0, r7, r1
	str	r4, [r0]
.L080BE984:
	ldr	r2, [pc, #0xc]
	adds	r1, r7, r2
	movs	r0, #1
	strb	r0, [r1]
	b	.L080BEA16
	.word	0x05AC0000
	.word	0x060E0000
	.byte	0x00
	.byte	0x00
.L080BE998:
	ldr	r3, [sp, #0x14]
	cmp	r3, #0x78
	bne	.L080BE9BC
	movs	r0, #1
	strb	r0, [r5]
	ldr	r2, [pc, #0x14]
	adds	r1, r7, r2
	strb	r0, [r1]
	movs	r3, #0xb0
	lsls	r3, r3, #3
	adds	r0, r7, r3
	movs	r1, #0xc7
	bl	func_08008B74
	b	.L080BEA16
	.word	0x060E0000
	.byte	0x00
	.byte	0x00
.L080BE9BC:
	ldr	r0, [sp, #0x14]
	subs	r0, #0x79
	cmp	r0, #0x1c
	bhi	.L080BE9DA
	ldr	r0, [sp, #0x1c]
	adds	r0, #0x20
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	str	r1, [sp, #0x1c]
	lsrs	r0, r0, #0x18
	movs	r2, #0xc1
	lsls	r2, r2, #3
	adds	r1, r7, r2
	strb	r0, [r1]
	b	.L080BEA16
.L080BE9DA:
	ldr	r3, [sp, #0x14]
	cmp	r3, #0x96
	bne	.L080BEA16
	movs	r0, #0x85
	lsls	r0, r0, #8
	str	r0, [sp, #0x1c]
	movs	r2, #0xc1
	lsls	r2, r2, #3
	adds	r1, r7, r2
	movs	r2, #0
	movs	r0, #0x85
	strb	r0, [r1]
	strb	r2, [r5]
	ldr	r3, [pc, #0x28]
	adds	r0, r7, r3
	str	r2, [r0]
	ldr	r0, [pc, #0x28]
	adds	r1, r7, r0
	movs	r0, #1
	strb	r0, [r1]
	movs	r1, #0
	str	r1, [sp, #0x14]
	movs	r2, #1
	str	r2, [sp, #0x18]
	movs	r3, #0x83
	lsls	r3, r3, #3
	adds	r0, r7, r3
	ldr	r0, [r0]
	bl	func_08050B70
.L080BEA16:
	ldr	r0, [sp, #0x14]
	adds	r0, #1
	str	r0, [sp, #0x14]
	b	.L080BEB02
	.word	0x05AC0000
	.word	0x060E0000
	.byte	0x00
	.byte	0x00
.L080BEA28:
	ldr	r1, [pc, #0x28]
	adds	r4, r7, r1
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L080BEA3E
	movs	r2, #0xb0
	lsls	r2, r2, #3
	adds	r0, r7, r2
	movs	r1, #0xbd
	bl	func_08008B90
.L080BEA3E:
	ldr	r3, [sp, #0x14]
	cmp	r3, #0
	bne	.L080BEA60
	strb	r3, [r4]
	ldr	r1, [pc, #0x10]
	adds	r0, r7, r1
	ldr	r2, [sp, #0x14]
	str	r2, [r0]
	ldr	r3, [pc, #0xc]
	adds	r1, r7, r3
	b	.L080BEA92
	.word	0x00000612
	.word	0x000005AC
	.word	0x0000060E
.L080BEA60:
	ldr	r0, [sp, #0x14]
	cmp	r0, #0x1e
	beq	.L080BEAA6
	ldr	r3, [sp, #0x14]
	cmp	r3, #0x3c
	beq	.L080BEA86
	ldr	r3, [sp, #0x14]
	cmp	r3, #0x5a
	bne	.L080BEA80
	ldr	r0, [pc, #8]
	adds	r1, r7, r0
	movs	r0, #3
	b	.L080BEA8C
	.word	0x05AC0000
	.byte	0x00
	.byte	0x00
.L080BEA80:
	ldr	r3, [sp, #0x14]
	cmp	r3, #0x78
	bne	.L080BEAA0
.L080BEA86:
	ldr	r0, [pc, #0x10]
	adds	r1, r7, r0
	movs	r0, #2
.L080BEA8C:
	str	r0, [r1]
	ldr	r2, [pc, #0xc]
	adds	r1, r7, r2
.L080BEA92:
	movs	r0, #1
	strb	r0, [r1]
	b	.L080BEAFC
	.word	0x000005AC
	.word	0x0000060E
.L080BEAA0:
	ldr	r3, [sp, #0x14]
	cmp	r3, #0x96
	bne	.L080BEAC0
.L080BEAA6:
	ldr	r1, [pc, #0x10]
	adds	r0, r7, r1
	movs	r1, #1
	str	r1, [r0]
	ldr	r2, [pc, #0xc]
	adds	r0, r7, r2
	strb	r1, [r0]
	b	.L080BEAFC
	.word	0x05AC0000
	.word	0x060E0000
	.byte	0x00
	.byte	0x00
.L080BEAC0:
	ldr	r3, [sp, #0x14]
	cmp	r3, #0xb4
	bne	.L080BEAE4
	movs	r0, #1
	strb	r0, [r4]
	ldr	r2, [pc, #0x14]
	adds	r1, r7, r2
	strb	r0, [r1]
	movs	r3, #0xb0
	lsls	r3, r3, #3
	adds	r0, r7, r3
	movs	r1, #0xbc
	bl	func_08008B74
	b	.L080BEAFC
	.word	0x060E0000
	.byte	0x00
	.byte	0x00
.L080BEAE4:
	ldr	r0, [sp, #0x14]
	cmp	r0, #0xd2
	bne	.L080BEAFC
	movs	r1, #0x83
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r0, [r0]
	bl	func_08050B70
	movs	r2, #1
	rsbs	r2, r2, #0
	str	r2, [sp, #0x14]
.L080BEAFC:
	ldr	r3, [sp, #0x14]
	adds	r3, #1
	str	r3, [sp, #0x14]
.L080BEB02:
	adds	r0, r7, #0
	bl	func_080BD974
.L080BEB08:
	movs	r1, #0xb4
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080BEB16
	b	.L080BE5C0
.L080BEB16:
	add	sp, #0x24
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080BE510, .-func_080BE510

@ ------------------------------------------------------------
@ func_080BEB28  @ ROM 0x0BEB28  (496 bytes, 166 ins)  [Stan: func_080BF0EC @ 080BF0EC]
@   refs: 0x080BEC78, 0x08107A5C, 0x08107A68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BEB28
	.type func_080BEB28, %function
func_080BEB28:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x64
	adds	r7, r0, #0
	movs	r1, #0xc0
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldrb	r0, [r0]
	add	r1, sp, #0xc
	movs	r2, #0
	bl	func_0804E98C
	add	r0, sp, #0x14
	ldr	r4, [pc, #0xb0]
	adds	r1, r4, #0
	movs	r2, #0xa
	bl	func_080D314C
	add	r0, sp, #0x20
	ldr	r6, [pc, #0xa8]
	adds	r1, r6, #0
	movs	r2, #0x12
	bl	func_080D314C
	add	r5, sp, #0x34
	adds	r1, r5, #0
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldrh	r0, [r0]
	strh	r0, [r1]
	adds	r0, r5, #0
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	ldrh	r1, [r4]
	strh	r1, [r0]
	adds	r0, r5, #0
	add	r1, sp, #0xc
	bl	func_080D3294
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080D3294
	movs	r3, #1
	str	r3, [sp, #0x5c]
	movs	r0, #0
	str	r0, [sp, #0x60]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0x58
	movs	r3, #0xba
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	movs	r0, #0x83
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r0, [r4]
	bl	func_08050BE8
	ldr	r4, [r4]
	mov	sl, r4
	adds	r0, r7, #0
	bl	func_080088E4
	mov	sb, r0
	adds	r0, r7, #0
	bl	func_08008928
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r6, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	ldr	r2, [pc, #0x2c]
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sl
	mov	r1, sb
	mov	r2, r8
	adds	r3, r6, #0
	bl	func_08050AC8
	adds	r0, r7, #0
	bl	func_080BD974
	movs	r3, #0xb4
	lsls	r3, r3, #3
	adds	r0, r7, r3
	b	.L080BED00
	.word	0x7A5C0000
	.word	0x7A680810
	.word	0x057C0810
	.byte	0x00
	.byte	0x00
.L080BEC08:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	movs	r0, #0x83
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r0, [r4]
	bl	func_08050AC0
	mov	sl, r0
	ldr	r4, [r4]
	mov	sb, r4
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
	ldr	r2, [pc, #0x20]
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bhi	.L080BECD2
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000057C
	.word	0x080BEC78
	.word	0x080BEC94
	.word	0x080BECD2
	.word	0x080BECD2
	.word	0x080BECB4
	.word	0x080BECD2
	.word	0x080BECD2
	.word	0x080BECD2
	.word	0x2B009B17
	.word	0x20B4D105
	.word	0x183900C0
	.word	0x60082002
	.word	0x2183E015
	.word	0x187800C9
	.word	0xF7916800
	.word	0xE00EFF1B
	.word	0x2A014652
	.word	0x2383D10B
	.word	0x18FC00DB
	.word	0xA90D6820
	.word	0xFF28F791
	.word	0xF7916820
	.word	0x2000FF4B
	.byte	0x17
	.byte	0x90
.L080BECD2:
	ldr	r1, [sp, #0x5c]
	cmp	r1, #0
	bne	.L080BECF4
	ldr	r2, [sp, #0x60]
	adds	r2, #1
	str	r2, [sp, #0x60]
	cmp	r2, #0x78
	ble	.L080BECF4
	movs	r3, #0x83
	lsls	r3, r3, #3
	adds	r4, r7, r3
	ldr	r0, [r4]
	bl	func_08050B70
	ldr	r0, [r4]
	bl	func_08050B00
.L080BECF4:
	adds	r0, r7, #0
	bl	func_080BD974
	movs	r1, #0xb4
	lsls	r1, r1, #3
	adds	r0, r7, r1
.L080BED00:
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080BED08
	b	.L080BEC08
.L080BED08:
	add	sp, #0x64
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080BEB28, .-func_080BEB28

@ ------------------------------------------------------------
@ func_080BED18  @ ROM 0x0BED18  (92 bytes, 41 ins)  [Stan: func_080BF2EC @ 080BF2EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BED18
	.type func_080BED18, %function
func_080BED18:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r4, r0, #0
	movs	r6, #0
	bl	func_08008920
	mov	r2, sp
	movs	r3, #0xb2
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	adds	r0, r4, #0
	bl	func_080BD974
	movs	r1, #0xb0
	lsls	r1, r1, #3
	adds	r0, r4, r1
	movs	r1, #0xbb
	bl	func_08008B74
	movs	r3, #0xb4
	lsls	r3, r3, #3
	adds	r0, r4, r3
	ldr	r0, [r0]
	cmp	r0, #2
	bne	.L080BED6C
	adds	r5, r4, r3
	movs	r7, #3
.L080BED52:
	adds	r0, r4, #0
	bl	func_080087D0
	adds	r0, r4, #0
	bl	func_080BD974
	adds	r6, #1
	cmp	r6, #0x78
	ble	.L080BED66
	str	r7, [r5]
.L080BED66:
	ldr	r0, [r5]
	cmp	r0, #2
	beq	.L080BED52
.L080BED6C:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080BED18, .-func_080BED18

@ ------------------------------------------------------------
@ func_080BED74  @ ROM 0x0BED74  (1036 bytes, 478 ins)  [Stan: func_080BF348 @ 080BF348]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BED74
	.type func_080BED74, %function
func_080BED74:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x44
	adds	r5, r0, #0
	movs	r0, #0
	str	r0, [sp, #0x34]
	movs	r1, #0
	str	r1, [sp, #0x30]
	movs	r2, #0x85
	lsls	r2, r2, #8
	str	r2, [sp, #0x38]
	movs	r0, #0x14
	bl	func_080005D4
	movs	r3, #0x84
	lsls	r3, r3, #3
	adds	r1, r5, r3
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0x8c
	lsls	r7, r7, #3
	adds	r6, r5, r7
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080BEDBA
	bl	func_08000608
.L080BEDBA:
	str	r4, [r6]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_0805E5A4
	movs	r0, #0x8d
	lsls	r0, r0, #3
	adds	r4, r5, r0
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sp
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sp
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	adds	r0, r5, #0
	bl	func_08008918
	adds	r6, r0, #0
	movs	r7, #0x8e
	lsls	r7, r7, #3
	adds	r4, r5, r7
	ldr	r7, [r4]
	movs	r1, #0xb7
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BEE22
	ldrh	r3, [r4, #4]
.L080BEE22:
	str	r6, [sp, #0x3c]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x30]
	adds	r2, r2, r4
	mov	r0, sp
	adds	r1, r7, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BEE5C
	cmp	r1, #0
	beq	.L080BEE4C
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BEE4C:
	ldr	r3, [sp, #0x3c]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L080BEF2C
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080BEE5C:
	str	r1, [sp, #0x40]
	movs	r0, #1
	str	r0, [sp, #0x24]
	ldr	r4, [sp, #0x3c]
	ldr	r0, [r4]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x20]
	add	r1, sp, #0x24
	add	r0, sp, #0x20
	cmp	r4, #1
	bhs	.L080BEE78
	adds	r0, r1, #0
.L080BEE78:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BEE96
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BEE9A
	mov	r0, sb
	bl	func_080D3378
	b	.L080BEE9A
.L080BEE96:
	movs	r0, #0
	mov	sb, r0
.L080BEE9A:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r7, [sp, #0x3c]
	ldr	r2, [r7]
	mov	r3, r8
	b	.L080BEEBA
.L080BEEA6:
	cmp	r3, #0
	beq	.L080BEEB6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BEEB6:
	adds	r2, #0x10
	adds	r3, #0x10
.L080BEEBA:
	ldr	r0, [sp, #0x40]
	cmp	r2, r0
	bne	.L080BEEA6
	adds	r4, r3, #0
	ldr	r0, [sp, #0x24]
	cmp	r0, #1
	bne	.L080BEEDC
	cmp	r4, #0
	beq	.L080BEED8
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BEED8:
	adds	r4, #0x10
	b	.L080BEF04
.L080BEEDC:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080BEF02
.L080BEEE4:
	cmp	r2, #0
	beq	.L080BEEF4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BEEF4:
	movs	r6, #1
	rsbs	r6, r6, #0
	add	ip, r6
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L080BEEE4
.L080BEF02:
	adds	r4, r2, #0
.L080BEF04:
	ldr	r0, [sp, #0x3c]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BEF16
.L080BEF10:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BEF10
.L080BEF16:
	cmp	r0, #0
	beq	.L080BEF1E
	bl	func_080CFAE4
.L080BEF1E:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x3c]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080BEF2C:
	adds	r0, r5, #0
	bl	func_08008918
	adds	r4, r0, #0
	movs	r3, #0x8f
	lsls	r3, r3, #3
	adds	r2, r5, r3
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BEF46
	ldrh	r3, [r2, #4]
.L080BEF46:
	str	r4, [sp, #0x3c]
	mov	r0, sp
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L080BEF78
	cmp	r1, #0
	beq	.L080BEF6A
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BEF6A:
	ldr	r1, [sp, #0x3c]
	ldr	r0, [r1, #4]
	adds	r0, #0x10
	str	r0, [r1, #4]
	b	.L080BF15C
	.word	0x05000260
.L080BEF78:
	str	r1, [sp, #0x40]
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r2, [sp, #0x3c]
	ldr	r0, [r2]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r1, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L080BEF94
	adds	r0, r1, #0
.L080BEF94:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BEFB2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080BEFB6
	mov	r0, sb
	bl	func_080D3378
	b	.L080BEFB6
.L080BEFB2:
	movs	r0, #0
	mov	sb, r0
.L080BEFB6:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r4, [sp, #0x3c]
	ldr	r2, [r4]
	mov	r3, r8
	ldr	r6, [sp, #0x40]
	cmp	r2, r6
	beq	.L080BEFE0
.L080BEFC6:
	cmp	r3, #0
	beq	.L080BEFD6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BEFD6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x40]
	cmp	r2, r7
	bne	.L080BEFC6
.L080BEFE0:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L080BEFFC
	cmp	r4, #0
	beq	.L080BEFF8
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BEFF8:
	adds	r4, #0x10
	b	.L080BF024
.L080BEFFC:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080BF022
.L080BF004:
	cmp	r2, #0
	beq	.L080BF014
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF014:
	movs	r6, #1
	rsbs	r6, r6, #0
	add	ip, r6
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L080BF004
.L080BF022:
	adds	r4, r2, #0
.L080BF024:
	ldr	r0, [sp, #0x3c]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BF036
.L080BF030:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BF030
.L080BF036:
	cmp	r0, #0
	beq	.L080BF03E
	bl	func_080CFAE4
.L080BF03E:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x3c]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
	b	.L080BF15C
.L080BF04E:
	adds	r0, r5, #0
	bl	func_080087D0
	adds	r0, r5, #0
	bl	func_080088C0
	ldr	r4, [pc, #0x14]
	adds	r0, r5, r4
	ldr	r4, [r0]
	cmp	r4, #1
	beq	.L080BF0C8
	cmp	r4, #1
	bgt	.L080BF074
	cmp	r4, #0
	beq	.L080BF080
	b	.L080BF15C
	.word	0x05A40000
	.byte	0x00
	.byte	0x00
.L080BF074:
	cmp	r4, #3
	bgt	.L080BF15C
	adds	r0, r5, #0
	bl	func_080C06D0
	b	.L080BF15C
.L080BF080:
	adds	r0, r5, #0
	bl	func_080C059C
	ldr	r6, [pc, #0x38]
	adds	r1, r5, r6
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	ldr	r7, [sp, #0x30]
	adds	r7, #1
	str	r7, [sp, #0x30]
	adds	r0, r5, #0
	adds	r1, r7, #0
	bl	func_080BE15C
	cmp	r7, #0x3c
	bne	.L080BF0A6
	movs	r0, #0
	str	r0, [sp, #0x30]
.L080BF0A6:
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080BF15C
	movs	r2, #0xb0
	lsls	r2, r2, #3
	adds	r0, r5, r2
	movs	r1, #0xbd
	bl	func_08008B90
	b	.L080BF15C
	.word	0x05FB0000
	.word	0x06090000
	.byte	0x00
	.byte	0x00
.L080BF0C8:
	adds	r0, r5, #0
	bl	func_080C06D0
	adds	r0, r5, #0
	bl	func_080088D4
	movs	r1, #8
	ands	r1, r0
	cmp	r1, #0
	bne	.L080BF15C
	ldr	r3, [sp, #0x30]
	adds	r3, #1
	str	r3, [sp, #0x30]
	adds	r0, r5, #0
	adds	r1, r3, #0
	bl	func_080BE15C
	ldr	r6, [sp, #0x30]
	cmp	r6, #0x3c
	bne	.L080BF0F4
	movs	r7, #0
	str	r7, [sp, #0x30]
.L080BF0F4:
	ldr	r0, [pc, #0x88]
	adds	r2, r5, r0
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L080BF140
	ldr	r1, [sp, #0x34]
	cmp	r1, #0x20
	bgt	.L080BF118
	ldr	r0, [sp, #0x38]
	adds	r0, #0x20
	lsls	r0, r0, #0x10
	lsrs	r3, r0, #0x10
	str	r3, [sp, #0x38]
	lsrs	r0, r0, #0x18
	movs	r6, #0xc1
	lsls	r6, r6, #3
	adds	r1, r5, r6
	strb	r0, [r1]
.L080BF118:
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L080BF140
	ldr	r7, [sp, #0x34]
	cmp	r7, #0x21
	bne	.L080BF140
	ldr	r1, [pc, #0x5c]
	adds	r0, r5, r1
	strb	r4, [r0]
	ldr	r2, [pc, #0x5c]
	adds	r0, r5, r2
	strb	r4, [r0]
	movs	r3, #0x85
	lsls	r3, r3, #8
	str	r3, [sp, #0x38]
	movs	r4, #0xc1
	lsls	r4, r4, #3
	adds	r1, r5, r4
	movs	r0, #0x85
	strb	r0, [r1]
.L080BF140:
	ldr	r6, [sp, #0x34]
	adds	r6, #1
	str	r6, [sp, #0x34]
	cmp	r6, #0x3c
	bne	.L080BF15C
	movs	r7, #0
	str	r7, [sp, #0x34]
	ldr	r1, [pc, #0x38]
	adds	r0, r5, r1
	movs	r1, #1
	strb	r1, [r0]
	ldr	r2, [pc, #0x34]
	adds	r0, r5, r2
	str	r7, [r0]
.L080BF15C:
	adds	r0, r5, #0
	bl	func_080BD974
	movs	r3, #0xb4
	lsls	r3, r3, #3
	adds	r0, r5, r3
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L080BF170
	b	.L080BF04E
.L080BF170:
	add	sp, #0x44
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000060A
	.word	0x0000060F
	.word	0x0000060E
	.word	0x000005A4
	.size func_080BED74, .-func_080BED74

@ ------------------------------------------------------------
@ func_080BF190  @ ROM 0x0BF190  (4522 bytes, 2040 ins)  [Stan: func_080BF764 @ 080BF764]
@   refs: 0x080BFDF0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080BF190
	.type func_080BF190, %function
func_080BF190:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10c
	mov	sl, r0
	ldr	r2, [pc, #0x230]
	add	r2, sl
	ldr	r4, [pc, #0x230]
	add	r4, sl
	ldrb	r0, [r4]
	ldr	r3, [pc, #0x22c]
	add	r3, sl
	ldrb	r1, [r3]
	subs	r0, r0, r1
	str	r0, [r2]
	cmp	r0, #0
	bge	.L080BF1BA
	movs	r0, #0
	str	r0, [r2]
.L080BF1BA:
	ldrb	r0, [r4]
	str	r0, [sp, #0x28]
	ldrb	r0, [r3]
	str	r0, [sp, #0x2c]
	ldr	r0, [r2]
	str	r0, [sp, #0x30]
	add	r5, sp, #0x1c
	add	r4, sp, #0x28
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #0xc
	bl	func_080D314C
	add	r0, sp, #0x10
	adds	r1, r5, #0
	movs	r2, #0xc
	bl	func_080D314C
	movs	r0, #0
	str	r0, [sp, #0xcc]
	mov	r0, sl
	bl	func_08008920
	movs	r2, #0xba
	lsls	r2, r2, #5
	adds	r1, r2, #0
	strh	r1, [r4]
	strh	r1, [r0]
	movs	r5, #0x83
	lsls	r5, r5, #3
	add	r5, sl
	ldr	r0, [r5]
	ldr	r3, [sp, #0xcc]
	cmp	r3, r0
	beq	.L080BF20A
	cmp	r0, #0
	beq	.L080BF20A
	movs	r1, #3
	bl	func_08050A98
.L080BF20A:
	movs	r0, #0
	str	r0, [r5]
	movs	r0, #4
	bl	func_080005D4
	adds	r5, r0, #0
	add	r0, sp, #0x28
	bl	func_08008364
	add	r4, sp, #0x2c
	adds	r0, r4, #0
	bl	func_08007714
	movs	r0, #0
	str	r0, [sp]
	add	r6, sp, #0x28
	str	r6, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0
	movs	r2, #0x18
	movs	r3, #0
	bl	func_08050A4C
	movs	r6, #0x83
	lsls	r6, r6, #3
	add	r6, sl
	adds	r5, r0, #0
	ldr	r0, [r6]
	cmp	r5, r0
	beq	.L080BF252
	cmp	r0, #0
	beq	.L080BF252
	movs	r1, #3
	bl	func_08050A98
.L080BF252:
	str	r5, [r6]
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0x28
	movs	r1, #2
	bl	func_0800836C
	movs	r0, #0x83
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r0, [r0]
	mov	sb, r0
	mov	r0, sl
	bl	func_080088E4
	mov	r8, r0
	mov	r0, sl
	bl	func_08008928
	adds	r6, r0, #0
	mov	r0, sl
	bl	func_08008920
	adds	r5, r0, #0
	mov	r0, sl
	bl	func_08008948
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_08008954
	ldr	r1, [pc, #0x144]
	add	r1, sl
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x12c]
	add	r1, sl
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0x91
	lsls	r7, r7, #3
	add	r7, sl
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080BF2D2
	bl	func_08000608
.L080BF2D2:
	str	r4, [r7]
	ldr	r1, [pc, #0x10c]
	adds	r0, r4, #0
	bl	func_0805E5A4
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	ldr	r5, [pc, #0xe8]
	add	r5, sl
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080BF30A
	bl	func_08000608
.L080BF30A:
	str	r4, [r5]
	movs	r0, #0x60
	strh	r0, [r4]
	movs	r0, #0x75
	strh	r0, [r4, #2]
	movs	r6, #0xb8
	lsls	r6, r6, #3
	add	r6, sl
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r5]
	movs	r0, #4
	strh	r0, [r1, #4]
	ldr	r0, [r5]
	movs	r1, #1
	mov	r8, r1
	mov	r2, r8
	strb	r2, [r0, #0x18]
	movs	r5, #0x92
	lsls	r5, r5, #3
	add	r5, sl
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x34
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x34
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldm	r4!, {r0, r3, r7}
	stm	r5!, {r0, r3, r7}
	ldm	r4!, {r1, r2, r3}
	stm	r5!, {r1, r2, r3}
	ldm	r4!, {r0, r7}
	stm	r5!, {r0, r7}
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	movs	r4, #0x93
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r7, [r4]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BF38E
	ldrh	r3, [r4, #4]
.L080BF38E:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x58]
	adds	r2, r2, r1
	add	r0, sp, #0x28
	adds	r1, r7, #0
	bl	func_08008F14
	add	r2, sp, #0x28
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BF3F0
	cmp	r1, #0
	beq	.L080BF3BA
	adds	r0, r1, #0
	add	r1, sp, #0x28
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF3BA:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r6, sp
	adds	r6, #0x6c
	str	r6, [sp, #0xf8]
	mov	r7, sp
	adds	r7, #0x30
	str	r7, [sp, #0xe8]
	b	.L080BF4C0
	.word	0x06040000
	.word	0x05FE0000
	.word	0x05FF0000
	.word	0x057C0000
	.word	0x04240000
	.word	0x01C90000
	.word	0x048C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080BF3F0:
	str	r1, [sp, #0x104]
	mov	r0, r8
	str	r0, [sp, #0x58]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x54]
	add	r1, sp, #0x58
	add	r0, sp, #0x54
	cmp	r4, #1
	bhs	.L080BF408
	adds	r0, r1, #0
.L080BF408:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BF426
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BF42A
	mov	r0, r8
	bl	func_080D3378
	b	.L080BF42A
.L080BF426:
	movs	r0, #0
	mov	r8, r0
.L080BF42A:
	adds	r5, r0, #0
	str	r5, [sp, #0x108]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r4, sp
	adds	r4, #0x6c
	str	r4, [sp, #0xf8]
	mov	r5, sp
	adds	r5, #0x30
	str	r5, [sp, #0xe8]
	ldr	r7, [sp, #0x104]
	cmp	r2, r7
	beq	.L080BF45E
.L080BF444:
	cmp	r3, #0
	beq	.L080BF454
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF454:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x104]
	cmp	r2, r0
	bne	.L080BF444
.L080BF45E:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x58]
	cmp	r0, #1
	bne	.L080BF47A
	cmp	r5, #0
	beq	.L080BF476
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF476:
	adds	r5, #0x10
	b	.L080BF49C
.L080BF47A:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BF49A
.L080BF482:
	cmp	r2, #0
	beq	.L080BF492
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF492:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BF482
.L080BF49A:
	adds	r5, r2, #0
.L080BF49C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BF4AC
.L080BF4A6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BF4A6
.L080BF4AC:
	cmp	r0, #0
	beq	.L080BF4B4
	bl	func_080CFAE4
.L080BF4B4:
	ldr	r0, [sp, #0x108]
	add	r0, r8
	ldr	r7, [sp, #0x108]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BF4C0:
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0x94
	lsls	r2, r2, #3
	add	r2, sl
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BF4DA
	ldrh	r3, [r2, #4]
.L080BF4DA:
	adds	r6, r4, #0
	add	r0, sp, #0x28
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x28
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BF50C
	cmp	r1, #0
	beq	.L080BF500
	adds	r0, r1, #0
	add	r1, sp, #0x28
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF500:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BF5D2
	.word	0x05000280
.L080BF50C:
	str	r1, [sp, #0x104]
	movs	r0, #1
	str	r0, [sp, #0x60]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x5c]
	add	r1, sp, #0x60
	add	r0, sp, #0x5c
	cmp	r4, #1
	bhs	.L080BF526
	adds	r0, r1, #0
.L080BF526:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BF544
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BF548
	mov	r0, r8
	bl	func_080D3378
	b	.L080BF548
.L080BF544:
	movs	r0, #0
	mov	r8, r0
.L080BF548:
	adds	r5, r0, #0
	str	r5, [sp, #0x108]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x104]
	cmp	r2, r7
	beq	.L080BF570
.L080BF556:
	cmp	r3, #0
	beq	.L080BF566
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF566:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x104]
	cmp	r2, r0
	bne	.L080BF556
.L080BF570:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x60]
	cmp	r0, #1
	bne	.L080BF58C
	cmp	r5, #0
	beq	.L080BF588
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF588:
	adds	r5, #0x10
	b	.L080BF5AE
.L080BF58C:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BF5AC
.L080BF594:
	cmp	r2, #0
	beq	.L080BF5A4
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF5A4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BF594
.L080BF5AC:
	adds	r5, r2, #0
.L080BF5AE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BF5BE
.L080BF5B8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BF5B8
.L080BF5BE:
	cmp	r0, #0
	beq	.L080BF5C6
	bl	func_080CFAE4
.L080BF5C6:
	ldr	r0, [sp, #0x108]
	add	r0, r8
	ldr	r7, [sp, #0x108]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BF5D2:
	ldr	r4, [pc, #0xc0]
	add	r4, sl
	ldr	r1, [r4]
	movs	r0, #0x58
	strh	r0, [r1]
	ldr	r1, [r4]
	movs	r0, #0x7d
	strh	r0, [r1, #2]
	ldr	r5, [r4]
	movs	r6, #0xbb
	lsls	r6, r6, #3
	add	r6, sl
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	strh	r0, [r5, #6]
	ldr	r0, [r4]
	movs	r1, #1
	mov	r8, r1
	mov	r2, r8
	strb	r2, [r0, #0x18]
	movs	r4, #0xa6
	lsls	r4, r4, #3
	add	r4, sl
	movs	r0, #0xa5
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x28
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x28
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x28
	ldm	r0!, {r3, r5, r7}
	stm	r4!, {r3, r5, r7}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r5, r7}
	stm	r4!, {r5, r7}
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	movs	r4, #0xa7
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r7, [r4]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BF65E
	ldrh	r3, [r4, #4]
.L080BF65E:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x34]
	adds	r2, r2, r0
	add	r0, sp, #0x28
	adds	r1, r7, #0
	bl	func_08008F14
	add	r1, sp, #0x28
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BF69C
	cmp	r1, #0
	beq	.L080BF68A
	adds	r0, r1, #0
	add	r1, sp, #0x28
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF68A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BF75E
	.word	0x052C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080BF69C:
	str	r1, [sp, #0x104]
	mov	r5, r8
	str	r5, [sp, #0x68]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x64]
	add	r1, sp, #0x68
	add	r0, sp, #0x64
	cmp	r4, #1
	bhs	.L080BF6B6
	adds	r0, r1, #0
.L080BF6B6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BF6D4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BF6D8
	mov	r0, r8
	bl	func_080D3378
	b	.L080BF6D8
.L080BF6D4:
	movs	r0, #0
	mov	r8, r0
.L080BF6D8:
	adds	r5, r0, #0
	str	r5, [sp, #0x108]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080BF6F6
.L080BF6E2:
	cmp	r3, #0
	beq	.L080BF6F2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF6F2:
	adds	r2, #0x10
	adds	r3, #0x10
.L080BF6F6:
	ldr	r0, [sp, #0x104]
	cmp	r2, r0
	bne	.L080BF6E2
	adds	r5, r3, #0
	ldr	r0, [sp, #0x68]
	cmp	r0, #1
	bne	.L080BF718
	cmp	r5, #0
	beq	.L080BF714
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF714:
	adds	r5, #0x10
	b	.L080BF73A
.L080BF718:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BF738
.L080BF720:
	cmp	r2, #0
	beq	.L080BF730
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF730:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BF720
.L080BF738:
	adds	r5, r2, #0
.L080BF73A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BF74A
.L080BF744:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BF744
.L080BF74A:
	cmp	r0, #0
	beq	.L080BF752
	bl	func_080CFAE4
.L080BF752:
	ldr	r0, [sp, #0x108]
	add	r0, r8
	ldr	r7, [sp, #0x108]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BF75E:
	movs	r0, #0
	str	r0, [sp, #0xc8]
	movs	r1, #0xb9
	lsls	r1, r1, #3
	add	r1, sl
	str	r1, [sp, #0xd0]
.L080BF76A:
	ldr	r2, [sp, #0xc8]
	lsls	r5, r2, #3
	movs	r3, #0x89
	lsls	r3, r3, #3
	adds	r1, r5, r3
	add	r1, sl
	movs	r0, #0
	movs	r2, #8
	bl	func_08008EC0
	movs	r0, #0
	add	r1, sp, #0x28
	movs	r2, #0
	bl	func_0804E98C
	ldr	r6, [sp, #0xc8]
	lsls	r4, r6, #6
	adds	r0, r4, r6
	lsls	r6, r0, #2
	mov	r7, sl
	adds	r1, r6, r7
	add	r0, sp, #0x6c
	movs	r2, #4
	strh	r2, [r0]
	movs	r7, #2
	ldr	r3, [sp, #0xf8]
	strh	r7, [r3, #2]
	ldr	r0, [sp, #0x6c]
	movs	r2, #0x88
	lsls	r2, r2, #1
	adds	r1, r1, r2
	movs	r2, #0
	bl	func_0804E5C8
	str	r5, [sp, #0xf4]
	ldr	r3, [sp, #0xc8]
	cmp	r3, #1
	beq	.L080BF7EA
	add	r0, sp, #0x28
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	mov	r5, sl
	adds	r1, r6, r5
	movs	r3, #5
	add	r0, sp, #0x70
	movs	r6, #4
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x70]
	movs	r5, #0x88
	lsls	r5, r5, #1
	adds	r1, r1, r5
	add	r6, sp, #0x28
	str	r6, [sp]
	movs	r7, #0
	str	r7, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	b	.L080BF81A
.L080BF7EA:
	add	r0, sp, #0x28
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	movs	r1, #7
	add	r0, sp, #0x74
	movs	r3, #4
	strh	r3, [r0]
	movs	r5, #2
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x74]
	add	r6, sp, #0x28
	str	r6, [sp]
	movs	r7, #0
	str	r7, [sp, #4]
	str	r1, [sp, #8]
	movs	r1, #0x85
	lsls	r1, r1, #2
	add	r1, sl
	movs	r3, #0
	bl	func_0804E780
.L080BF81A:
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r0, [sp, #0xc8]
	adds	r4, r4, r0
	lsls	r4, r4, #2
	add	r4, sl
	movs	r1, #0x88
	lsls	r1, r1, #1
	adds	r4, r4, r1
	ldr	r2, [sp, #0xd0]
	ldr	r1, [r2, #4]
	adds	r0, r2, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r3, [sp, #0xf4]
	adds	r2, r3, r2
	lsls	r2, r2, #5
	ldr	r6, [pc, #0x38]
	adds	r2, r2, r6
	add	r0, sp, #0x30
	adds	r1, r4, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_08008F14
	ldr	r7, [sp, #0xe8]
	mov	sb, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080BF880
	cmp	r1, #0
	beq	.L080BF86E
	adds	r0, r1, #0
	adds	r1, r7, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF86E:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r5, [sp, #0xc8]
	adds	r5, #1
	str	r5, [sp, #0xf0]
	b	.L080BF948
	.word	0x06010000
.L080BF880:
	str	r1, [sp, #0x104]
	movs	r0, #1
	str	r0, [sp, #0x7c]
	ldr	r0, [r5]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x78]
	add	r1, sp, #0x7c
	add	r0, sp, #0x78
	cmp	r4, #1
	bhs	.L080BF89A
	adds	r0, r1, #0
.L080BF89A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BF8B8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BF8BC
	mov	r0, r8
	bl	func_080D3378
	b	.L080BF8BC
.L080BF8B8:
	movs	r0, #0
	mov	r8, r0
.L080BF8BC:
	adds	r6, r0, #0
	str	r6, [sp, #0x108]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r7, [sp, #0xc8]
	adds	r7, #1
	str	r7, [sp, #0xf0]
	b	.L080BF8E0
.L080BF8CC:
	cmp	r3, #0
	beq	.L080BF8DC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF8DC:
	adds	r2, #0x10
	adds	r3, #0x10
.L080BF8E0:
	ldr	r0, [sp, #0x104]
	cmp	r2, r0
	bne	.L080BF8CC
	adds	r6, r3, #0
	ldr	r0, [sp, #0x7c]
	cmp	r0, #1
	bne	.L080BF902
	cmp	r6, #0
	beq	.L080BF8FE
	adds	r0, r6, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF8FE:
	adds	r6, #0x10
	b	.L080BF924
.L080BF902:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080BF922
.L080BF90A:
	cmp	r2, #0
	beq	.L080BF91A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BF91A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BF90A
.L080BF922:
	adds	r6, r2, #0
.L080BF924:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BF934
.L080BF92E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BF92E
.L080BF934:
	cmp	r0, #0
	beq	.L080BF93C
	bl	func_080CFAE4
.L080BF93C:
	ldr	r0, [sp, #0x108]
	add	r0, r8
	ldr	r7, [sp, #0x108]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080BF948:
	ldr	r0, [sp, #0xc8]
	cmp	r0, #2
	beq	.L080BF98A
	ldr	r4, [sp, #0xf4]
	add	r4, sl
	movs	r1, #0x89
	lsls	r1, r1, #3
	adds	r4, r4, r1
	ldr	r2, [sp, #0xd0]
	ldr	r1, [r2, #4]
	adds	r0, r2, #0
	bl	func_08007D54
	adds	r3, r0, #0
	ldr	r5, [sp, #0xf4]
	adds	r3, r3, r5
	ldr	r6, [sp, #0xc8]
	lsls	r2, r6, #4
	adds	r2, #0x6d
	movs	r7, #2
	str	r7, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	str	r7, [sp, #8]
	movs	r0, #1
	str	r0, [sp, #0xc]
	add	r0, sp, #0x80
	movs	r1, #0x68
	bl	func_0804E8BC
	ldr	r0, [sp, #0x80]
	ldr	r1, [sp, #0x84]
	b	.L080BF9BA
.L080BF98A:
	movs	r4, #0x8b
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r2, [sp, #0xd0]
	ldr	r1, [r2, #4]
	adds	r0, r2, #0
	bl	func_08007D54
	adds	r3, r0, #0
	adds	r3, #0x10
	ldr	r5, [sp, #0xc8]
	str	r5, [sp]
	movs	r6, #0
	str	r6, [sp, #4]
	str	r5, [sp, #8]
	movs	r0, #1
	str	r0, [sp, #0xc]
	add	r0, sp, #0x88
	movs	r1, #0xb8
	movs	r2, #0x8d
	bl	func_0804E8BC
	ldr	r0, [sp, #0x88]
	ldr	r1, [sp, #0x8c]
.L080BF9BA:
	str	r0, [r4]
	str	r1, [r4, #4]
	ldr	r7, [sp, #0xf0]
	str	r7, [sp, #0xc8]
	adds	r0, r7, #0
	cmp	r0, #2
	bgt	.L080BF9CA
	b	.L080BF76A
.L080BF9CA:
	ldr	r0, [pc, #0x40]
	add	r0, sl
	movs	r1, #0xc0
	lsls	r1, r1, #3
	add	r1, sl
	ldr	r0, [r0]
	ldrb	r1, [r1]
	cmp	r0, r1
	bge	.L080BFA10
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0x87
	lsls	r1, r1, #3
	add	r1, sl
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r5, r0, #0
	movs	r4, #0xaa
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080BFA06
	bl	func_08000608
.L080BFA06:
	str	r5, [r4]
	b	.L080BFA44
	.word	0x06040000
	.byte	0x00
	.byte	0x00
.L080BFA10:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x124]
	add	r1, sl
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r5, r0, #0
	movs	r4, #0xaa
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080BFA38
	bl	func_08000608
.L080BFA38:
	str	r5, [r4]
	movs	r1, #0xc2
	lsls	r1, r1, #3
	add	r1, sl
	movs	r0, #1
	strb	r0, [r1]
.L080BFA44:
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	ldr	r7, [pc, #0xd8]
	add	r7, sl
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080BFA72
	bl	func_08000608
.L080BFA72:
	str	r4, [r7]
	movs	r6, #0xaa
	lsls	r6, r6, #3
	add	r6, sl
	ldr	r0, [r6]
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r0, [r7]
	movs	r1, #0x40
	strh	r1, [r0]
	ldr	r0, [r7]
	strh	r1, [r0, #2]
	ldr	r4, [r7]
	movs	r5, #0xbc
	lsls	r5, r5, #3
	add	r5, sl
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r7]
	movs	r0, #7
	strh	r0, [r1, #4]
	ldr	r0, [r7]
	movs	r1, #1
	mov	r8, r1
	mov	r2, r8
	strb	r2, [r0, #0x18]
	movs	r4, #0xab
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x30
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0xe8]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0xe8]
	ldm	r0!, {r3, r6, r7}
	stm	r4!, {r3, r6, r7}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r6, r7}
	stm	r4!, {r6, r7}
	mov	r0, sl
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0xac
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r7, [r4]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080BFB08
	ldrh	r3, [r4, #4]
.L080BFB08:
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x38]
	adds	r2, r2, r0
	ldr	r0, [sp, #0xe8]
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r1, [sp, #0xe8]
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BFB48
	cmp	r1, #0
	beq	.L080BFB32
	adds	r0, r1, #0
	ldr	r1, [sp, #0xe8]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BFB32:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BFC0C
	.word	0x04340000
	.word	0x05540000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080BFB48:
	str	r1, [sp, #0x104]
	add	r1, sp, #0x94
	mov	r5, r8
	str	r5, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x104]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x90
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080BFB64
	adds	r0, r1, #0
.L080BFB64:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BFB82
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BFB86
	mov	r0, r8
	bl	func_080D3378
	b	.L080BFB86
.L080BFB82:
	movs	r0, #0
	mov	r8, r0
.L080BFB86:
	adds	r5, r0, #0
	str	r5, [sp, #0x108]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080BFBA4
.L080BFB90:
	cmp	r3, #0
	beq	.L080BFBA0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BFBA0:
	adds	r2, #0x10
	adds	r3, #0x10
.L080BFBA4:
	ldr	r0, [sp, #0x104]
	cmp	r2, r0
	bne	.L080BFB90
	adds	r5, r3, #0
	ldr	r1, [sp, #0x94]
	cmp	r1, #1
	bne	.L080BFBC6
	cmp	r5, #0
	beq	.L080BFBC2
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BFBC2:
	adds	r5, #0x10
	b	.L080BFBE8
.L080BFBC6:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BFBE6
.L080BFBCE:
	cmp	r2, #0
	beq	.L080BFBDE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BFBDE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BFBCE
.L080BFBE6:
	adds	r5, r2, #0
.L080BFBE8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BFBF8
.L080BFBF2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BFBF2
.L080BFBF8:
	cmp	r0, #0
	beq	.L080BFC00
	bl	func_080CFAE4
.L080BFC00:
	ldr	r0, [sp, #0x108]
	add	r0, r8
	ldr	r7, [sp, #0x108]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BFC0C:
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xad
	lsls	r2, r2, #3
	add	r2, sl
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080BFC26
	ldrh	r3, [r2, #4]
.L080BFC26:
	adds	r6, r4, #0
	add	r0, sp, #0x30
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	ldr	r0, [sp, #0xe8]
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080BFC58
	cmp	r1, #0
	beq	.L080BFC4C
	adds	r0, r1, #0
	ldr	r1, [sp, #0xe8]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BFC4C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080BFD20
	.word	0x050002E0
.L080BFC58:
	str	r1, [sp, #0x104]
	movs	r0, #1
	add	r1, sp, #0x9c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x104]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x98
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080BFC74
	adds	r0, r1, #0
.L080BFC74:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BFC92
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BFC96
	mov	r0, r8
	bl	func_080D3378
	b	.L080BFC96
.L080BFC92:
	movs	r0, #0
	mov	r8, r0
.L080BFC96:
	adds	r5, r0, #0
	str	r5, [sp, #0x108]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x104]
	cmp	r2, r7
	beq	.L080BFCBE
.L080BFCA4:
	cmp	r3, #0
	beq	.L080BFCB4
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BFCB4:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x104]
	cmp	r2, r0
	bne	.L080BFCA4
.L080BFCBE:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x9c]
	cmp	r1, #1
	bne	.L080BFCDA
	cmp	r5, #0
	beq	.L080BFCD6
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BFCD6:
	adds	r5, #0x10
	b	.L080BFCFC
.L080BFCDA:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080BFCFA
.L080BFCE2:
	cmp	r2, #0
	beq	.L080BFCF2
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BFCF2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080BFCE2
.L080BFCFA:
	adds	r5, r2, #0
.L080BFCFC:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080BFD0C
.L080BFD06:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080BFD06
.L080BFD0C:
	cmp	r0, #0
	beq	.L080BFD14
	bl	func_080CFAE4
.L080BFD14:
	ldr	r0, [sp, #0x108]
	add	r0, r8
	ldr	r7, [sp, #0x108]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080BFD20:
	movs	r0, #0xaf
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r2, [pc, #0x2c]
	movs	r1, #0xcd
	bl	func_08008C40
	mov	r0, sl
	bl	func_080BD974
	movs	r0, #0
	str	r0, [sp, #0xd4]
	movs	r1, #0
	str	r1, [sp, #0xd8]
	ldr	r1, [sp, #0xe8]
	movs	r2, #0
	adds	r0, r1, #0
	adds	r0, #8
.L080BFD44:
	str	r2, [r0]
	subs	r0, #4
	cmp	r0, r1
	bge	.L080BFD44
	movs	r2, #0
	str	r2, [sp, #0xdc]
	b	.L080C031C
	.word	0xFFFF0000
	.byte	0x00
	.byte	0x00
.L080BFD58:
	mov	r0, sl
	bl	func_080087D0
	mov	r0, sl
	bl	func_080088C0
	movs	r1, #0xb5
	lsls	r1, r1, #3
	add	r1, sl
	ldr	r0, [r1]
	cmp	r0, #0
	bne	.L080BFD84
	ldr	r3, [sp, #0xd4]
	adds	r3, #1
	str	r3, [sp, #0xd4]
	cmp	r3, #0x78
	beq	.L080BFD7C
	b	.L080C0316
.L080BFD7C:
	movs	r4, #0
	str	r4, [sp, #0xd4]
	movs	r0, #1
	b	.L080C0314
.L080BFD84:
	mov	r0, sl
	bl	func_080088DC
	str	r0, [sp, #0xe0]
	movs	r4, #0x83
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r0, [r4]
	bl	func_08050AC0
	adds	r7, r0, #0
	ldr	r4, [r4]
	mov	sb, r4
	mov	r0, sl
	bl	func_080088E4
	mov	r8, r0
	mov	r0, sl
	bl	func_08008928
	adds	r6, r0, #0
	mov	r0, sl
	bl	func_08008920
	adds	r5, r0, #0
	mov	r0, sl
	bl	func_08008948
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_08008954
	ldr	r1, [pc, #0x20]
	add	r1, sl
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bhi	.L080BFE38
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000057C
	.word	0x080BFDF0
	.word	0x080BFE0C
	.word	0x080BFE38
	.word	0x080BFE38
	.word	0x080BFE1A
	.word	0x080BFE38
	.word	0x080BFE38
	.word	0x080BFE38
	.word	0x00C02083
	.word	0x68004450
	.word	0xFE68F790
	.word	0x2F01E00E
	.word	0x2483D10C
	.word	0x445400E4
	.word	0x490A6820
	.word	0xFE76F790
	.word	0xF7906820
	.word	0x4808FE99
	.word	0x70074450
.L080BFE38:
	movs	r0, #0xb5
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r0, [r0]
	cmp	r0, #2
	bne	.L080BFE46
	b	.L080C02A4
.L080BFE46:
	cmp	r0, #2
	bgt	.L080BFE58
	cmp	r0, #1
	beq	.L080BFE60
	b	.L080C0316
	.word	0x08107A7C
	.word	0x0000060B
.L080BFE58:
	cmp	r0, #3
	bne	.L080BFE5E
	b	.L080C02F4
.L080BFE5E:
	b	.L080C0316
.L080BFE60:
	ldr	r0, [pc, #0x9c]
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080BFE6C
	b	.L080C0316
.L080BFE6C:
	ldr	r5, [sp, #0xcc]
	adds	r5, #1
	str	r5, [sp, #0xcc]
	ldr	r6, [sp, #0xdc]
	lsls	r6, r6, #2
	str	r6, [sp, #0x100]
	cmp	r5, #0x14
	beq	.L080BFE7E
	b	.L080C005C
.L080BFE7E:
	movs	r7, #0
	str	r7, [sp, #0xcc]
	ldr	r0, [sp, #0xe8]
	adds	r4, r0, r6
	ldr	r0, [r4]
	adds	r0, #1
	str	r0, [r4]
	movs	r0, #0xb0
	lsls	r0, r0, #3
	add	r0, sl
	movs	r1, #0x6a
	bl	func_08008B74
	ldr	r0, [r4]
	add	r1, sp, #0x28
	movs	r2, #0
	bl	func_0804E98C
	ldr	r1, [sp, #0xdc]
	lsls	r4, r1, #6
	adds	r0, r4, r1
	lsls	r5, r0, #2
	mov	r2, sl
	adds	r1, r5, r2
	add	r0, sp, #0xa0
	movs	r6, #4
	movs	r7, #2
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [r0]
	movs	r3, #0x88
	lsls	r3, r3, #1
	adds	r1, r1, r3
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [sp, #0xdc]
	cmp	r0, #1
	beq	.L080BFF04
	add	r0, sp, #0x28
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	mov	r3, sl
	adds	r1, r5, r3
	movs	r3, #5
	add	r0, sp, #0xa4
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [r0]
	movs	r5, #0x88
	lsls	r5, r5, #1
	adds	r1, r1, r5
	add	r6, sp, #0x28
	str	r6, [sp]
	ldr	r7, [sp, #0xcc]
	str	r7, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	b	.L080BFF30
	.word	0x060B0000
	.byte	0x00
	.byte	0x00
.L080BFF04:
	add	r0, sp, #0x28
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	movs	r3, #7
	add	r0, sp, #0xa8
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [r0]
	movs	r1, #0x85
	lsls	r1, r1, #2
	add	r1, sl
	add	r5, sp, #0x28
	str	r5, [sp]
	ldr	r6, [sp, #0xcc]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
.L080BFF30:
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0xdc]
	adds	r4, r4, r7
	lsls	r4, r4, #2
	add	r4, sl
	movs	r0, #0x88
	lsls	r0, r0, #1
	adds	r4, r4, r0
	movs	r0, #0xb9
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r2, r7, #3
	adds	r2, r2, r0
	movs	r3, #0x80
	lsls	r3, r3, #1
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x30]
	adds	r2, r2, r1
	add	r0, sp, #0x3c
	adds	r1, r4, #0
	bl	func_08008F14
	add	r2, sp, #0x3c
	mov	sb, r2
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	mov	r3, sb
	str	r3, [sp, #0xec]
	cmp	r1, r0
	beq	.L080BFF94
	cmp	r1, #0
	beq	.L080BFF88
	adds	r0, r1, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BFF88:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080C005C
	.word	0x06010000
.L080BFF94:
	str	r1, [sp, #0x104]
	movs	r0, #1
	add	r1, sp, #0xb0
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r2, [sp, #0x104]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xac
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080BFFB0
	adds	r0, r1, #0
.L080BFFB0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080BFFCE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080BFFD2
	mov	r0, r8
	bl	func_080D3378
	b	.L080BFFD2
.L080BFFCE:
	movs	r0, #0
	mov	r8, r0
.L080BFFD2:
	adds	r6, r0, #0
	str	r6, [sp, #0x108]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r4, [sp, #0x104]
	cmp	r2, r4
	beq	.L080BFFFA
.L080BFFE0:
	cmp	r3, #0
	beq	.L080BFFF0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080BFFF0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x104]
	cmp	r2, r6
	bne	.L080BFFE0
.L080BFFFA:
	adds	r6, r3, #0
	ldr	r1, [sp, #0xb0]
	cmp	r1, #1
	bne	.L080C0016
	cmp	r6, #0
	beq	.L080C0012
	adds	r0, r6, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C0012:
	adds	r6, #0x10
	b	.L080C0038
.L080C0016:
	adds	r3, r1, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080C0036
.L080C001E:
	cmp	r2, #0
	beq	.L080C002E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C002E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C001E
.L080C0036:
	adds	r6, r2, #0
.L080C0038:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C0048
.L080C0042:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C0042
.L080C0048:
	cmp	r0, #0
	beq	.L080C0050
	bl	func_080CFAE4
.L080C0050:
	ldr	r0, [sp, #0x108]
	add	r0, r8
	ldr	r1, [sp, #0x108]
	str	r1, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080C005C:
	ldr	r2, [sp, #0xe8]
	ldr	r3, [sp, #0x100]
	adds	r0, r2, r3
	adds	r1, r3, #0
	add	r1, sp, r1
	adds	r1, #0x10
	ldr	r2, [r0]
	ldr	r0, [r1]
	cmp	r2, r0
	bne	.L080C0076
	ldr	r4, [sp, #0xdc]
	adds	r4, #1
	str	r4, [sp, #0xdc]
.L080C0076:
	movs	r0, #9
	ldr	r5, [sp, #0xe0]
	ands	r0, r5
	cmp	r0, #0
	bne	.L080C0082
	b	.L080C0280
.L080C0082:
	movs	r6, #0
	str	r6, [sp, #0xc8]
	mov	r7, sp
	adds	r7, #0x3c
	str	r7, [sp, #0xec]
	mov	r0, sp
	adds	r0, #0xb4
	str	r0, [sp, #0xfc]
	mov	r1, sp
	adds	r1, #0xb8
	str	r1, [sp, #0xe4]
.L080C0098:
	ldr	r2, [sp, #0xc8]
	lsls	r0, r2, #2
	ldr	r3, [sp, #0xe8]
	adds	r1, r3, r0
	add	r0, sp, r0
	adds	r0, #0x10
	ldr	r0, [r0]
	str	r0, [r1]
	add	r1, sp, #0x28
	movs	r2, #0
	bl	func_0804E98C
	ldr	r5, [sp, #0xc8]
	lsls	r4, r5, #6
	adds	r0, r4, r5
	lsls	r5, r0, #2
	mov	r6, sl
	adds	r1, r5, r6
	add	r0, sp, #0xb4
	movs	r7, #4
	strh	r7, [r0]
	movs	r3, #2
	ldr	r2, [sp, #0xfc]
	strh	r3, [r2, #2]
	ldr	r0, [r0]
	movs	r6, #0x88
	lsls	r6, r6, #1
	adds	r1, r1, r6
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r7, [sp, #0xc8]
	cmp	r7, #1
	beq	.L080C0112
	add	r0, sp, #0x28
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	mov	r0, sl
	adds	r1, r5, r0
	movs	r3, #5
	movs	r6, #4
	ldr	r5, [sp, #0xe4]
	strh	r6, [r5]
	movs	r7, #2
	strh	r7, [r5, #2]
	ldr	r0, [r5]
	movs	r5, #0x88
	lsls	r5, r5, #1
	adds	r1, r1, r5
	add	r6, sp, #0x28
	str	r6, [sp]
	movs	r7, #0
	str	r7, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	b	.L080C0142
.L080C0112:
	add	r0, sp, #0x28
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	movs	r1, #7
	add	r0, sp, #0xbc
	movs	r3, #4
	strh	r3, [r0]
	movs	r5, #2
	strh	r5, [r0, #2]
	ldr	r0, [r0]
	add	r6, sp, #0x28
	str	r6, [sp]
	movs	r7, #0
	str	r7, [sp, #4]
	str	r1, [sp, #8]
	movs	r1, #0x85
	lsls	r1, r1, #2
	add	r1, sl
	movs	r3, #0
	bl	func_0804E780
.L080C0142:
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r0, [sp, #0xc8]
	adds	r4, r4, r0
	lsls	r4, r4, #2
	add	r4, sl
	movs	r1, #0x88
	lsls	r1, r1, #1
	adds	r4, r4, r1
	movs	r0, #0xb9
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	ldr	r3, [sp, #0xc8]
	lsls	r2, r3, #3
	adds	r2, r2, r0
	lsls	r2, r2, #5
	ldr	r6, [pc, #0x38]
	adds	r2, r2, r6
	add	r0, sp, #0x3c
	adds	r1, r4, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_08008F14
	ldr	r7, [sp, #0xec]
	mov	sb, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080C01AC
	cmp	r1, #0
	beq	.L080C0198
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C0198:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r5, [sp, #0xc8]
	adds	r5, #1
	str	r5, [sp, #0xf0]
	b	.L080C0276
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C01AC:
	str	r1, [sp, #0x104]
	movs	r0, #1
	add	r1, sp, #0xc4
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r6, [sp, #0x104]
	subs	r0, r6, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C01C8
	adds	r0, r1, #0
.L080C01C8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C01E6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C01EA
	mov	r0, r8
	bl	func_080D3378
	b	.L080C01EA
.L080C01E6:
	movs	r0, #0
	mov	r8, r0
.L080C01EA:
	adds	r6, r0, #0
	str	r6, [sp, #0x108]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r7, [sp, #0xc8]
	adds	r7, #1
	str	r7, [sp, #0xf0]
	b	.L080C020E
.L080C01FA:
	cmp	r3, #0
	beq	.L080C020A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C020A:
	adds	r2, #0x10
	adds	r3, #0x10
.L080C020E:
	ldr	r0, [sp, #0x104]
	cmp	r2, r0
	bne	.L080C01FA
	adds	r6, r3, #0
	ldr	r1, [sp, #0xc4]
	cmp	r1, #1
	bne	.L080C0230
	cmp	r6, #0
	beq	.L080C022C
	adds	r0, r6, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C022C:
	adds	r6, #0x10
	b	.L080C0252
.L080C0230:
	adds	r3, r1, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080C0250
.L080C0238:
	cmp	r2, #0
	beq	.L080C0248
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C0248:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C0238
.L080C0250:
	adds	r6, r2, #0
.L080C0252:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C0262
.L080C025C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C025C
.L080C0262:
	cmp	r0, #0
	beq	.L080C026A
	bl	func_080CFAE4
.L080C026A:
	ldr	r0, [sp, #0x108]
	add	r0, r8
	ldr	r7, [sp, #0x108]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080C0276:
	ldr	r0, [sp, #0xf0]
	str	r0, [sp, #0xc8]
	cmp	r0, #2
	bgt	.L080C0280
	b	.L080C0098
.L080C0280:
	ldr	r1, [sp, #0x30]
	ldr	r0, [sp, #0x10]
	cmp	r1, r0
	bne	.L080C0316
	ldr	r2, [sp, #0xe8]
	ldr	r1, [r2, #4]
	ldr	r0, [sp, #0x14]
	cmp	r1, r0
	bne	.L080C0316
	ldr	r1, [r2, #8]
	ldr	r0, [sp, #0x18]
	cmp	r1, r0
	bne	.L080C0316
	movs	r1, #0xb5
	lsls	r1, r1, #3
	add	r1, sl
	movs	r0, #2
	b	.L080C0314
.L080C02A4:
	ldr	r3, [sp, #0xd8]
	adds	r3, #1
	str	r3, [sp, #0xd8]
	cmp	r3, #0x3c
	bne	.L080C02E0
	ldr	r1, [pc, #0x20]
	add	r1, sl
	movs	r0, #1
	strb	r0, [r1]
	movs	r0, #0xc2
	lsls	r0, r0, #3
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C02D4
	movs	r0, #0xb0
	lsls	r0, r0, #3
	add	r0, sl
	movs	r1, #0xb7
	bl	func_08008B74
	b	.L080C02E0
	.word	0x0000060C
.L080C02D4:
	movs	r0, #0xb0
	lsls	r0, r0, #3
	add	r0, sl
	movs	r1, #0xb6
	bl	func_08008B74
.L080C02E0:
	ldr	r4, [sp, #0xd8]
	cmp	r4, #0xf0
	bne	.L080C0316
	movs	r5, #0
	str	r5, [sp, #0xd8]
	movs	r1, #0xb5
	lsls	r1, r1, #3
	add	r1, sl
	movs	r0, #3
	b	.L080C0314
.L080C02F4:
	ldr	r6, [sp, #0xd8]
	adds	r6, #1
	str	r6, [sp, #0xd8]
	movs	r0, #9
	ldr	r7, [sp, #0xe0]
	ands	r0, r7
	cmp	r0, #0
	bne	.L080C030C
	movs	r0, #0x96
	lsls	r0, r0, #2
	cmp	r6, r0
	bne	.L080C0316
.L080C030C:
	movs	r1, #0xb4
	lsls	r1, r1, #3
	add	r1, sl
	movs	r0, #5
.L080C0314:
	str	r0, [r1]
.L080C0316:
	mov	r0, sl
	bl	func_080BD974
.L080C031C:
	movs	r0, #0xb4
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r0, [r0]
	cmp	r0, #4
	bne	.L080C032A
	b	.L080BFD58
.L080C032A:
	add	sp, #0x10c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080BF190, .-func_080BF190
