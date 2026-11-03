@ reconstruction of sram_proxy_1.s
@ functions: 6   rom range: 0x0002E0 - 0x0004C2
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_080002E0   stan 0x080002E0   ours 0x080002E0 (rom 0x0002E0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080002E0
	.type func_080002E0, %function
func_080002E0:
	push	{r4, r5, lr}
	sub	sp, #0x28
	adds	r4, r0, #0
	mov	r1, sp
	movs	r2, #0
	movs	r3, #0x20
	bl	func_080006E4
	ldr	r5, [pc, #0x30]
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L08000320
	str	r0, [sp, #0x20]
	add	r1, sp, #0x20
	adds	r0, r4, #0
	movs	r2, #0x20
	movs	r3, #4
	bl	func_080006E4
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L08000320
	str	r0, [sp, #0x24]
	add	r1, sp, #0x24
	adds	r0, r4, #0
	movs	r2, #0x24
	movs	r3, #4
	bl	func_080006E4
	ldrh	r0, [r5]
	cmp	r0, #0
	beq	.L08000328
.L08000320:
	movs	r0, #0
	b	.L0800034C
	.word	0x03000400
.L08000328:
	movs	r4, #0
	ldr	r1, [pc, #0x28]
	mov	r0, sp
	movs	r2, #0x20
	bl	memcmp
	cmp	r0, #0
	bne	.L0800034A
	ldr	r1, [sp, #0x20]
	movs	r0, #3
	ands	r0, r1
	cmp	r0, r1
	bne	.L0800034A
	ldr	r0, [sp, #0x24]
	cmp	r0, #1
	bhi	.L0800034A
	movs	r4, #1
.L0800034A:
	adds	r0, r4, #0
.L0800034C:
	add	sp, #0x28
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E7A5C
	.size func_080002E0, .-func_080002E0

@ ============================================================
@ func_08000358   stan 0x08000358   ours 0x08000358 (rom 0x000358)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000358
	.type func_08000358, %function
func_08000358:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r2, [pc, #0x38]
	movs	r1, #0
	movs	r3, #0x20
	bl	func_080006A4
	ldr	r5, [pc, #0x30]
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L08000390
	str	r0, [sp]
	adds	r0, r4, #0
	movs	r1, #0x20
	mov	r2, sp
	movs	r3, #4
	bl	func_080006A4
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L08000390
	adds	r0, r4, #0
	movs	r1, #0x24
	mov	r2, sp
	movs	r3, #4
	bl	func_080006A4
.L08000390:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7A5C
	.word	0x03000400
	.size func_08000358, .-func_08000358

@ ============================================================
@ func_080003A0   stan 0x080003A0   ours 0x080003A0 (rom 0x0003A0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080003A0
	.type func_080003A0, %function
func_080003A0:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	bl	func_080002E0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080003D0
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #0x20
	movs	r3, #4
	bl	func_080006E4
	ldr	r0, [pc, #8]
	ldrh	r0, [r0]
	cmp	r0, #0
	bne	.L080003D0
	ldr	r0, [sp]
	b	.L080003D2
	.word	0x03000400
.L080003D0:
	movs	r0, #0
.L080003D2:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x43484801
	.word	0x47703028
	.word	0x00003FEC
	.size func_080003A0, .-func_080003A0

@ ============================================================
@ func_080003E8   stan 0x080003E8   ours 0x080003E8 (rom 0x0003E8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080003E8
	.type func_080003E8, %function
func_080003E8:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #0x20
	movs	r3, #4
	bl	func_080006E4
	ldr	r0, [pc, #0x24]
	ldrh	r0, [r0]
	cmp	r0, #0
	bne	.L0800041E
	movs	r1, #1
	lsls	r1, r5
	ldr	r0, [sp]
	orrs	r0, r1
	str	r0, [sp]
	adds	r0, r4, #0
	movs	r1, #0x20
	mov	r2, sp
	movs	r3, #4
	bl	func_080006A4
.L0800041E:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x03000400
	.word	0xB081B530
	.word	0x1C0D1C04
	.word	0x90002000
	.word	0x46691C20
	.word	0x23042220
	.word	0xF950F000
	.word	0x88004809
	.word	0xD10A2800
	.word	0x40A92101
	.word	0x43889800
	.word	0x1C209000
	.word	0x466A2120
	.word	0xF0002304
	.word	0xB001F921
	.word	0xBC01BC30
	.word	0x00004700
	.word	0x03000400
	.size func_080003E8, .-func_080003E8

@ ============================================================
@ func_08000470   stan 0x08000470   ours 0x08000470 (rom 0x000470)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000470
	.type func_08000470, %function
func_08000470:
	push	{lr}
	sub	sp, #4
	str	r1, [sp]
	movs	r1, #0x24
	mov	r2, sp
	movs	r3, #4
	bl	func_080006A4
	add	sp, #4
	pop	{r0}
	bx	r0
	.size func_08000470, .-func_08000470

@ ============================================================
@ func_08000488   stan 0x08000488   ours 0x08000488 (rom 0x000488)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000488
	.type func_08000488, %function
func_08000488:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	bl	func_080002E0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080004B8
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #0x24
	movs	r3, #4
	bl	func_080006E4
	ldr	r0, [pc, #8]
	ldrh	r0, [r0]
	cmp	r0, #0
	bne	.L080004B8
	ldr	r0, [sp]
	b	.L080004BA
	.word	0x03000400
.L080004B8:
	movs	r0, #0
.L080004BA:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08000488, .-func_08000488
