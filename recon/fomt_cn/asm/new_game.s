@ reconstruction of new_game.s
@ functions: 48   rom range: 0x0037A8 - 0x007178
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_08003788   stan 0x08003788   ours 0x080037A8 (rom 0x0037A8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08003788
	.type func_08003788, %function
func_08003788:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	adds	r6, r1, #0
	mov	sl, r2
	movs	r0, #0
	mov	r8, r0
	mov	r1, r8
	strb	r1, [r6]
	movs	r0, #0x10
	add	r0, sl
	mov	sb, r0
	movs	r3, #0xc8
	str	r3, [sp, #0x18]
	ldrb	r0, [r2, #0x10]
	lsrs	r2, r0, #3
	lsls	r1, r2, #3
	subs	r1, r1, r2
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r1, r1, r0
	str	r1, [sp, #0x1c]
	add	r2, sp, #0x1c
	add	r0, sp, #0x18
	cmp	r3, r1
	bls	.L080037E4
	adds	r0, r2, #0
.L080037E4:
	ldr	r0, [r0]
	mov	r1, sp
	movs	r2, #0
	bl	sub_0804E98C
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0800381C
	mov	r0, sp
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0800380C
	adds	r4, r5, #0
.L0800380C:
	adds	r0, r7, #0
	mov	r1, sp
	adds	r2, r4, #0
	bl	memcpy
	adds	r0, r7, r4
	mov	r1, r8
	strb	r1, [r0]
.L0800381C:
	ldr	r0, [pc, #0x31c]
	mov	r8, r0
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0800384E
	mov	r0, r8
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0800383E
	adds	r4, r5, #0
.L0800383E:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L0800384E:
	mov	r1, sb
	ldrb	r0, [r1, #1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	bl	sub_0800E2C4
	mov	r8, r0
	mov	r4, r8
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0800388C
	adds	r0, r4, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0800387C
	adds	r4, r5, #0
.L0800387C:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L0800388C:
	ldr	r0, [pc, #0x2b0]
	mov	r8, r0
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080038BE
	mov	r0, r8
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080038AE
	adds	r4, r5, #0
.L080038AE:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L080038BE:
	mov	r1, sb
	ldrb	r0, [r1, #1]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	mov	r1, sp
	movs	r2, #0
	bl	sub_0804E98C
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080038FE
	mov	r0, sp
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080038EE
	adds	r4, r5, #0
.L080038EE:
	adds	r0, r7, #0
	mov	r1, sp
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L080038FE:
	ldr	r0, [pc, #0x244]
	mov	r8, r0
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08003930
	mov	r0, r8
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08003920
	adds	r4, r5, #0
.L08003920:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08003930:
	ldr	r1, [pc, #0x214]
	mov	r8, r1
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08003962
	mov	r0, r8
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08003952
	adds	r4, r5, #0
.L08003952:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08003962:
	mov	r0, sb
	ldrb	r2, [r0]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	ldrb	r3, [r0, #1]
	lsls	r0, r3, #0x1e
	lsrs	r0, r0, #0x1e
	lsls	r3, r3, #0x19
	lsrs	r3, r3, #0x1b
	adds	r2, #6
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #1
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r2, r3, r1
	cmp	r2, #6
	bls	.L08003994
	adds	r0, r2, #0
	movs	r1, #7
	bl	__umodsi3
	adds	r2, r0, #0
.L08003994:
	movs	r0, #7
	ands	r2, r0
	adds	r0, r2, #0
	bl	sub_0800E2E4
	mov	r8, r0
	mov	sb, r6
	mov	r4, r8
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080039D2
	adds	r0, r4, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080039C2
	adds	r4, r5, #0
.L080039C2:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L080039D2:
	ldr	r1, [pc, #0x178]
	mov	r8, r1
	mov	r0, sb
	bl	strlen
	mov	r1, sb
	adds	r7, r1, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08003A06
	mov	r0, r8
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080039F6
	adds	r4, r5, #0
.L080039F6:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08003A06:
	movs	r1, #0xd
	add	r0, sp, #0x20
	strb	r1, [r0]
	adds	r0, r6, #0
	bl	strlen
	adds	r3, r0, #1
	cmp	r3, #0x7f
	bhi	.L08003A24
	adds	r1, r6, r0
	movs	r2, #0
	movs	r0, #0xd
	strb	r0, [r1]
	adds	r0, r6, r3
	strb	r2, [r0]
.L08003A24:
	movs	r1, #0xa
	mov	r0, sp
	adds	r0, #0x21
	strb	r1, [r0]
	adds	r0, r6, #0
	bl	strlen
	adds	r3, r0, #1
	cmp	r3, #0x7f
	bhi	.L08003A44
	adds	r1, r6, r0
	movs	r2, #0
	movs	r0, #0xa
	strb	r0, [r1]
	adds	r0, r6, r3
	strb	r2, [r0]
.L08003A44:
	mov	r0, sl
	adds	r0, #0x14
	bl	sub_08009AFC
	mov	r8, r0
	mov	r4, r8
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08003A7E
	adds	r0, r4, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08003A6E
	adds	r4, r5, #0
.L08003A6E:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08003A7E:
	ldr	r0, [pc, #0xd0]
	mov	r8, r0
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08003AB0
	mov	r0, r8
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08003AA0
	adds	r4, r5, #0
.L08003AA0:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08003AB0:
	movs	r1, #0xd
	mov	r0, sp
	adds	r0, #0x22
	strb	r1, [r0]
	adds	r0, r6, #0
	bl	strlen
	adds	r3, r0, #1
	cmp	r3, #0x7f
	bhi	.L08003AD0
	adds	r1, r6, r0
	movs	r2, #0
	movs	r0, #0xd
	strb	r0, [r1]
	adds	r0, r6, r3
	strb	r2, [r0]
.L08003AD0:
	movs	r1, #0xa
	mov	r0, sp
	adds	r0, #0x23
	strb	r1, [r0]
	adds	r0, r6, #0
	bl	strlen
	adds	r3, r0, #1
	cmp	r3, #0x7f
	bhi	.L08003AF0
	adds	r1, r6, r0
	movs	r2, #0
	movs	r0, #0xa
	strb	r0, [r1]
	adds	r0, r6, r3
	strb	r2, [r0]
.L08003AF0:
	ldr	r0, [pc, #0x60]
	add	r0, sl
	bl	sub_0800E4C0
	adds	r7, r0, #0
	adds	r4, r7, #0
	adds	r0, r6, #0
	bl	strlen
	adds	r6, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08003B2A
	adds	r0, r4, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08003B1A
	adds	r4, r5, #0
.L08003B1A:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L08003B2A:
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E7B7C
	.word	0x080E7B84
	.word	0x080E7B8C
	.word	0x080E7B90
	.word	0x080E7B94
	.word	0x080E7B98
	.word	0x00001BD8
	.size func_08003788, .-func_08003788

@ ============================================================
@ func_08003B40   stan 0x08003B40   ours 0x08003B58 (rom 0x003B58)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08003B40
	.type func_08003B40, %function
func_08003B40:
	push	{r4, r5, lr}
	sub	sp, #0x14
	adds	r5, r0, #0
	bl	sub_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	adds	r0, r5, #0
	bl	sub_08008920
	adds	r1, r0, #0
	add	r4, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #0xc]
	add	r0, sp, #0x10
	bl	func_08009300
	ldr	r1, [pc, #0x20]
	add	r0, sp, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0800934C
	adds	r0, r5, #0
	bl	sub_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	sub_080D30CC
	b	.L08003BB2
	.word	0x080E4FC0
	.word	0x00000889
.L08003BAC:
	adds	r0, r5, #0
	bl	func_080087C8
.L08003BB2:
	ldr	r1, [sp, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08003BAC
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080094B8
	add	sp, #0x14
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08003B40, .-func_08003B40

@ ============================================================
@ func_08003BB4   stan 0x08003BB4   ours 0x08003BCC (rom 0x003BCC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08003BB4
	.type func_08003BB4, %function
func_08003BB4:
	push	{r4, r5, lr}
	sub	sp, #0x14
	adds	r5, r0, #0
	bl	sub_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	adds	r0, r5, #0
	bl	sub_08008920
	adds	r1, r0, #0
	add	r4, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #0xc]
	add	r0, sp, #0x10
	bl	func_08009300
	ldr	r1, [pc, #0x20]
	add	r0, sp, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_08009378
	adds	r0, r5, #0
	bl	sub_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	sub_080D30CC
	b	.L08003C26
	.word	0x080E4FC0
	.word	0x00000889
.L08003C20:
	adds	r0, r5, #0
	bl	func_080087C8
.L08003C26:
	ldr	r1, [sp, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08003C20
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080094B8
	add	sp, #0x14
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08003BB4, .-func_08003BB4

@ ============================================================
@ func_08003C28   stan 0x08003C28   ours 0x08003C40 (rom 0x003C40)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08003C28
	.type func_08003C28, %function
func_08003C28:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #0xc
	adds	r4, r0, #0
	bl	sub_080088E4
	mov	sb, r0
	adds	r0, r4, #0
	bl	sub_08008928
	mov	r8, r0
	adds	r0, r4, #0
	bl	sub_08008920
	adds	r6, r0, #0
	adds	r0, r4, #0
	bl	sub_08008948
	adds	r5, r0, #0
	adds	r0, r4, #0
	bl	func_0800894C
	adds	r1, r4, #0
	adds	r1, #0x10
	adds	r4, #0x14
	str	r5, [sp]
	str	r0, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r1, #0
	mov	r1, sb
	mov	r2, r8
	adds	r3, r6, #0
	bl	func_08050D3C
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08003C28, .-func_08003C28

@ ============================================================
@ func_08003C80   stan 0x08003C80   ours 0x08003C98 (rom 0x003C98)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08003C80
	.type func_08003C80, %function
func_08003C80:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x130]
	add	sp, r4
	ldr	r4, [pc, #0x130]
	ldr	r1, [pc, #0x130]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EB8
	movs	r0, #1
	rsbs	r0, r0, #0
	movs	r2, #0x80
	lsls	r2, r2, #4
	adds	r1, r4, #0
	bl	func_08008EB8
	movs	r3, #0
	movs	r2, #0
	ldr	r5, [pc, #0x118]
	add	r5, sp, r5
	mov	r0, sp
	adds	r0, #8
	ldr	r1, [pc, #0x114]
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r0, [pc, #0x114]
	add	r0, sp, r0
	ldr	r1, [pc, #0x114]
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r0, [pc, #0x110]
	add	r0, sp, r0
	ldr	r1, [pc, #0x110]
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r0, [pc, #0x110]
	add	r0, sp, r0
	ldr	r1, [pc, #0x110]
	add	r1, sp, r1
	str	r0, [r1]
	adds	r4, #0x40
.L08003CF2:
	movs	r1, #0
	lsls	r0, r2, #6
	adds	r2, #1
	adds	r0, r0, r4
.L08003CFA:
	strh	r3, [r0]
	adds	r3, #1
	adds	r0, #2
	adds	r1, #1
	cmp	r1, #0x1d
	bls	.L08003CFA
	cmp	r2, #0xb
	bls	.L08003CF2
	movs	r1, #0x1e
	movs	r2, #0xc
	ldr	r0, [pc, #0xd0]
	add	r0, sp, r0
	strh	r1, [r0]
	strh	r2, [r5, #2]
	ldr	r0, [r0]
	ldr	r2, [pc, #0xc8]
	add	r2, sp, r2
	ldr	r1, [r2]
	movs	r2, #0
	bl	func_0804E7A0
	movs	r7, #0
	movs	r3, #0xc
	mov	sl, r3
	ldr	r0, [pc, #0xb8]
	add	r0, sp, r0
	ldr	r6, [r0]
	movs	r1, #0
	mov	sb, r1
	ldr	r2, [pc, #0xb0]
	add	r2, sp, r2
	mov	r8, r2
.L08003D3A:
	ldr	r4, [pc, #0xc4]
	add	r4, sb
	lsls	r5, r7, #4
	ldr	r1, [r4]
	movs	r0, #0x1e
	mov	r3, r8
	strh	r0, [r3]
	mov	r3, sl
	ldr	r2, [pc, #0xa0]
	add	r2, sp, r2
	ldr	r2, [r2]
	strh	r3, [r2, #2]
	mov	r3, r8
	ldr	r0, [r3]
	str	r1, [sp]
	adds	r1, r6, #0
	movs	r2, #0x10
	adds	r3, r5, #0
	bl	func_0804E8F0
	ldr	r1, [r4, #4]
	ldr	r0, [pc, #0x88]
	add	r0, sp, r0
	movs	r2, #0x1e
	strh	r2, [r0]
	mov	r2, sl
	ldr	r3, [pc, #0x84]
	add	r3, sp, r3
	ldr	r3, [r3]
	strh	r2, [r3, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	adds	r1, r6, #0
	movs	r2, #0x80
	adds	r3, r5, #0
	bl	func_0804E8F0
	ldr	r1, [r4, #8]
	ldr	r0, [pc, #0x70]
	add	r0, sp, r0
	movs	r2, #0x1e
	strh	r2, [r0]
	mov	r2, sl
	ldr	r3, [pc, #0x68]
	add	r3, sp, r3
	ldr	r3, [r3]
	strh	r2, [r3, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	adds	r1, r6, #0
	movs	r2, #0xc0
	adds	r3, r5, #0
	bl	func_0804E8F0
	movs	r0, #0xc
	add	sb, r0
	adds	r7, #1
	cmp	r7, #5
	bls	.L08003D3A
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	movs	r2, #0xb4
	lsls	r2, r2, #6
	ldr	r3, [pc, #0x28]
	add	r3, sp, r3
	ldr	r0, [r3]
	bl	func_08008E64
	ldr	r3, [pc, #0x40]
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFD2D8
	.word	0x0600E800
	.word	0x06007FE0
	.word	0x00002D08
	.word	0x00002D24
	.word	0x00002D0C
	.word	0x00002D18
	.word	0x00002D10
	.word	0x00002D1C
	.word	0x00002D14
	.word	0x00002D20
	.word	0x080E7B34
	.word	0x00002D28
	.size func_08003C80, .-func_08003C80

@ ============================================================
@ func_08003DF0   stan 0x08003DF0   ours 0x08003E08 (rom 0x003E08)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08003DF0
	.type func_08003DF0, %function
func_08003DF0:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	str	r3, [sp, #4]
	mov	r0, sp
	ldrb	r1, [r0]
	adds	r1, #8
	lsls	r0, r4, #1
	adds	r0, #1
	lsls	r0, r0, #3
	adds	r1, r1, r0
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	ldr	r0, [pc, #0x68]
	ldr	r2, [sp]
	ands	r2, r0
	orrs	r2, r1
	str	r2, [sp]
	lsls	r0, r2, #7
	lsrs	r3, r0, #0x17
	adds	r0, r5, #0
	adds	r0, #0x84
	adds	r0, r0, r4
	ldrb	r0, [r0]
	adds	r1, r3, #0
	adds	r1, #0x80
	cmp	r0, #0
	beq	.L08003E46
	adds	r1, #0x40
.L08003E46:
	ldr	r0, [pc, #0x4c]
	ands	r1, r0
	lsls	r0, r1, #0x10
	ldr	r1, [pc, #0x48]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp]
	cmp	r4, #1
	bne	.L08003E6E
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r0, [r0]
	cmp	r0, #1
	beq	.L08003E6E
	ldr	r0, [pc, #0x38]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #2
	orrs	r0, r1
	str	r0, [sp]
.L08003E6E:
	adds	r0, r5, #0
	bl	sub_08008928
	mov	r2, sp
	movs	r1, #0x7f
	ands	r1, r4
	lsls	r1, r1, #3
	adds	r1, #4
	adds	r0, r0, r1
	ldr	r1, [sp]
	str	r1, [r0]
	ldrh	r1, [r2, #4]
	strh	r1, [r0, #4]
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFFFFF00
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFCFF
	.size func_08003DF0, .-func_08003DF0

@ ============================================================
@ func_08003E88   stan 0x08003E88   ours 0x08003EA0 (rom 0x003EA0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08003E88
	.type func_08003E88, %function
func_08003E88:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	cmp	r4, #1
	bne	.L08003EAE
	movs	r4, #0
.L08003EAE:
	str	r2, [sp]
	str	r3, [sp, #4]
	mov	r0, sp
	ldrb	r1, [r0]
	adds	r1, #8
	lsls	r0, r4, #1
	adds	r0, #1
	lsls	r0, r0, #3
	adds	r1, r1, r0
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	ldr	r0, [pc, #0x30]
	ldr	r2, [sp]
	ands	r2, r0
	orrs	r2, r1
	lsls	r1, r2, #7
	lsrs	r1, r1, #0x17
	adds	r1, #0x10
	ldr	r0, [pc, #0x28]
	ands	r1, r0
	lsls	r1, r1, #0x10
	ldr	r0, [pc, #0x24]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp]
	adds	r0, r5, #0
	bl	sub_08008928
	mov	r2, sp
	ldr	r1, [sp]
	str	r1, [r0, #0x34]
	ldrh	r1, [r2, #4]
	strh	r1, [r0, #0x38]
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFFFFF00
	.word	0x000001FF
	.word	0xFE00FFFF
	.size func_08003E88, .-func_08003E88

@ ============================================================
@ func_08003EEC   stan 0x08003EEC   ours 0x08003F04 (rom 0x003F04)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08003EEC
	.type func_08003EEC, %function
func_08003EEC:
	push	{lr}
	adds	r2, r0, #0
	movs	r1, #0
	adds	r0, #0x80
	ldr	r0, [r0]
	cmp	r0, #5
	bhi	.L08003F96
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08003F20
	.word	0x08003F38
	.word	0x08003F50
	.word	0x08003F7C
	.word	0x08003F84
	.word	0x08003F8C
	.word	0x08003F94
	.word	0x30841C10
	.word	0x49027800
	.word	0xD0282800
	.word	0xE0264901
	.word	0x080E7BAC
	.word	0x080E7BA0
	.word	0x30851C10
	.word	0x01C17800
	.word	0x30981888
	.word	0x78002300
	.word	0xD1002800
	.word	0x2B002301
	.word	0x1888D103
	.word	0x31981C01
	.word	0x4901E011
	.word	0x0000E00F
	.word	0x080E7BBC
	.word	0xE00A4900
	.word	0x080E7BD8
	.word	0xE0064900
	.word	0x080E7C28
	.word	0xE0024900
	.word	0x080E7C5C
	.byte	0x05
	.byte	0x49
.L08003F96:
	adds	r0, r2, #0
	adds	r0, #0x10
	cmp	r1, #0
	bne	.L08003FA0
	ldr	r1, [pc, #0x10]
.L08003FA0:
	movs	r2, #0
	movs	r3, #0
	bl	func_08050DC8
	pop	{r0}
	bx	r0
	.word	0x080E7CAC
	.word	0x080E7AE0
	.size func_08003EEC, .-func_08003EEC

@ ============================================================
@ func_08003F9C   stan 0x08003F9C   ours 0x08003FB4 (rom 0x003FB4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08003F9C
	.type func_08003F9C, %function
func_08003F9C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r5, r0, #0
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L08004082
	adds	r0, r5, #0
	adds	r0, #0x85
	ldrb	r0, [r0]
	mov	r8, r0
	adds	r4, r5, #0
	adds	r4, #0x90
	adds	r0, r4, #0
	mov	r1, r8
	bl	sub_080003DC
	str	r0, [sp, #4]
	movs	r0, #3
	mov	sb, r0
	adds	r7, r4, #0
	adds	r1, r5, #0
	adds	r1, #0x10
	str	r1, [sp, #0x10]
	adds	r0, r5, #0
	adds	r0, #0x8c
	str	r0, [sp, #0xc]
	adds	r1, #8
	str	r1, [sp, #0x14]
	mov	r0, sp
	str	r0, [sp, #8]
	mov	r1, r8
	lsls	r6, r1, #7
	adds	r4, r6, r5
	adds	r4, #0x98
	movs	r0, #0x80
	lsls	r0, r0, #5
	mov	sl, r0
.L08004006:
	mov	r0, sl
	bl	func_08000528
	mov	r1, sl
	ands	r1, r0
	ldr	r0, [sp, #8]
	strh	r1, [r0]
	ldr	r0, [r5, #8]
	adds	r1, r7, #0
	ldr	r2, [sp, #4]
	bl	func_080115B0
	cmp	r0, #0
	bne	.L0800406A
	adds	r1, r6, #0
	adds	r1, #0x98
	ldr	r2, [r5, #8]
	adds	r0, r5, #0
	adds	r1, r5, r1
	bl	func_08003788
	ldr	r0, [sp, #0x10]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050DC8
	movs	r0, #3
	ldr	r1, [sp, #0xc]
	str	r0, [r1]
	ldr	r0, [sp, #0x14]
	movs	r1, #0xc5
	bl	func_08008B6C
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_080003E8
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_08000470
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L08004066
	bl	func_080004F4
.L08004066:
	movs	r0, #1
	b	.L080040A4
.L0800406A:
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L08004076
	bl	func_080004F4
.L08004076:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	sb, r0
	mov	r1, sb
	cmp	r1, #0
	bne	.L08004006
.L08004082:
	adds	r0, r5, #0
	adds	r0, #0x10
	ldr	r1, [pc, #0x2c]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050DC8
	adds	r1, r5, #0
	adds	r1, #0x8c
	movs	r0, #3
	str	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x18
	movs	r1, #0xc7
	bl	func_08008B6C
	movs	r0, #0
.L080040A4:
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7CFC
	.size func_08003F9C, .-func_08003F9C

@ ============================================================
@ func_080040A0   stan 0x080040A0   ours 0x080040B8 (rom 0x0040B8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080040A0
	.type func_080040A0, %function
func_080040A0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r0, #0x85
	ldrb	r0, [r0]
	mov	r8, r0
	adds	r4, r6, #0
	adds	r4, #0x90
	adds	r0, r4, #0
	mov	r1, r8
	bl	sub_080003DC
	mov	sl, r0
	movs	r0, #0
	str	r0, [sp, #8]
	movs	r7, #3
	add	r0, sp, #8
	mov	sb, r0
	str	r4, [sp, #0xc]
.L080040E6:
	mov	r5, sp
	movs	r4, #0x80
	lsls	r4, r4, #5
	adds	r0, r4, #0
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5]
	ldr	r0, [pc, #0x38]
	bl	sub_080005D4
	adds	r1, r6, #0
	adds	r1, #0x90
	mov	r2, sl
	mov	r3, sb
	bl	func_08011650
	adds	r1, r0, #0
	str	r1, [sp, #4]
	ldr	r0, [sp, #8]
	cmp	r0, #0
	bne	.L08004194
	ldr	r4, [r6, #8]
	cmp	r4, #0
	beq	.L08004134
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080D4480
	ldr	r0, [r6, #8]
	cmp	r0, #0
	beq	.L08004162
	ldr	r1, [sp, #4]
	bl	func_080D4178
	b	.L08004162
	.word	0x34F40000
	.byte	0x00
	.byte	0x00
.L08004134:
	movs	r0, #8
	bl	sub_080005D4
	ldr	r1, [pc, #0x54]
	str	r1, [r0]
	ldr	r1, [sp, #4]
	str	r4, [sp, #4]
	str	r1, [r0, #4]
	adds	r5, r6, #0
	adds	r5, #0xc
	adds	r4, r0, #0
	ldr	r1, [r6, #0xc]
	cmp	r4, r1
	beq	.L08004160
	cmp	r1, #0
	beq	.L08004160
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08004160:
	str	r4, [r5]
.L08004162:
	adds	r0, r6, #0
	adds	r0, #0x18
	movs	r1, #0xc5
	bl	func_08008B6C
	ldr	r0, [sp, #0xc]
	mov	r1, r8
	bl	func_08000470
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L08004180
	movs	r1, #3
	bl	func_080D4480
.L08004180:
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L0800418C
	bl	func_080004F4
.L0800418C:
	movs	r0, #1
	b	.L080041DE
	.word	0x080E4E8C
.L08004194:
	movs	r0, #0
	str	r0, [sp, #4]
	adds	r0, r1, #0
	bl	sub_08000608
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L080041AA
	movs	r1, #3
	bl	func_080D4480
.L080041AA:
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L080041B6
	bl	func_080004F4
.L080041B6:
	subs	r7, #1
	cmp	r7, #0
	bne	.L080040E6
	adds	r0, r6, #0
	adds	r0, #0x10
	ldr	r1, [pc, #0x2c]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050DC8
	adds	r1, r6, #0
	adds	r1, #0x8c
	movs	r0, #3
	str	r0, [r1]
	adds	r0, r6, #0
	adds	r0, #0x18
	movs	r1, #0xc7
	bl	func_08008B6C
	movs	r0, #0
.L080041DE:
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7D14
	.size func_080040A0, .-func_080040A0

@ ============================================================
@ func_080041DC   stan 0x080041DC   ours 0x080041F4 (rom 0x0041F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080041DC
	.type func_080041DC, %function
func_080041DC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x70
	adds	r7, r0, #0
	adds	r4, r1, #0
	str	r2, [sp, #0x40]
	add	r1, sp, #0x38
	movs	r0, #7
	movs	r5, #0
	strb	r0, [r1]
	strb	r5, [r1, #1]
	adds	r0, r7, #0
	bl	func_08008574
	ldr	r0, [pc, #0x1b0]
	str	r0, [r7, #4]
	str	r4, [r7, #8]
	ldr	r1, [sp, #0x40]
	ldr	r0, [r1]
	str	r5, [r1]
	str	r0, [r7, #0xc]
	add	r0, sp, #0xc
	bl	sub_08008364
	add	r4, sp, #0x10
	adds	r0, r4, #0
	bl	sub_08007714
	adds	r0, r7, #0
	adds	r0, #0x10
	str	r5, [sp]
	add	r2, sp, #0xc
	str	r2, [sp, #4]
	str	r4, [sp, #8]
	movs	r1, #0
	movs	r2, #0x1f
	movs	r3, #0xf
	bl	func_08050CC0
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007714
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_08008364
	adds	r0, r7, #0
	adds	r0, #0x14
	movs	r1, #1
	bl	func_08008B54
	adds	r0, r7, #0
	adds	r0, #0x18
	movs	r1, #2
	bl	func_08008B54
	adds	r6, r7, #0
	adds	r6, #0x1c
	ldr	r1, [pc, #0x158]
	adds	r0, r6, #0
	bl	func_0805E6CC
	adds	r4, r7, #0
	adds	r4, #0x4c
	adds	r0, r4, #0
	bl	func_08007874
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B54
	str	r0, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_0800736C
	str	r0, [r4, #4]
	movs	r0, #0
	movs	r1, #0
	str	r0, [r7, #0x5c]
	str	r1, [r7, #0x60]
	adds	r0, r7, #0
	adds	r0, #0x64
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_0805E824
	adds	r0, r7, #0
	adds	r0, #0x80
	str	r5, [r0]
	adds	r0, #0xc
	str	r5, [r0]
	adds	r0, #4
	bl	func_08000640
	adds	r0, r7, #0
	adds	r0, #0x98
	movs	r1, #1
	mov	r3, sp
	adds	r3, #0x14
	str	r3, [sp, #0x6c]
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080042D6:
	strb	r3, [r0]
	adds	r0, #0x80
	subs	r1, #1
	cmp	r1, r2
	bne	.L080042D6
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r4, r7, r0
	movs	r5, #1
	movs	r1, #0x1c
	adds	r1, r1, r7
	mov	sl, r1
	movs	r2, #0x4c
	adds	r2, r2, r7
	mov	r8, r2
	adds	r3, r7, #0
	adds	r3, #0x54
	str	r3, [sp, #0x44]
	movs	r0, #0x90
	adds	r0, r0, r7
	mov	sb, r0
	adds	r1, r7, #0
	adds	r1, #0x60
	str	r1, [sp, #0x4c]
	adds	r2, r7, #0
	adds	r2, #0x61
	str	r2, [sp, #0x50]
	adds	r3, #9
	str	r3, [sp, #0x48]
	adds	r0, r7, #0
	adds	r0, #0x84
	str	r0, [sp, #0x54]
	adds	r1, #0x25
	str	r1, [sp, #0x58]
	adds	r2, #0x25
	str	r2, [sp, #0x5c]
	adds	r3, #0x2a
	str	r3, [sp, #0x60]
	adds	r0, #4
	str	r0, [sp, #0x64]
	adds	r1, #4
	str	r1, [sp, #0x68]
	movs	r6, #1
	rsbs	r6, r6, #0
.L0800432E:
	adds	r0, r4, #0
	bl	func_080114F8
	adds	r4, #4
	subs	r5, #1
	cmp	r5, r6
	bne	.L0800432E
	ldr	r0, [sp, #0x6c]
	mov	r1, sl
	movs	r2, #0
	bl	func_0805E790
	ldr	r0, [sp, #0x14]
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [r7, #0x5c]
	str	r1, [r7, #0x60]
	mov	r2, r8
	ldr	r1, [r2, #4]
	mov	r0, r8
	bl	func_08007D4C
	ldr	r3, [pc, #0x74]
	adds	r1, r3, #0
	ands	r0, r1
	ldr	r1, [sp, #0x4c]
	ldrh	r2, [r1]
	ldr	r1, [pc, #0x6c]
	ands	r1, r2
	orrs	r1, r0
	ldr	r2, [sp, #0x4c]
	strh	r1, [r2]
	ldr	r3, [sp, #0x44]
	ldr	r1, [r3, #4]
	adds	r0, r3, #0
	bl	func_080074C0
	lsls	r0, r0, #4
	ldr	r1, [sp, #0x50]
	ldrb	r2, [r1]
	movs	r1, #0xf
	ands	r1, r2
	orrs	r1, r0
	ldr	r2, [sp, #0x50]
	strb	r1, [r2]
	ldr	r3, [sp, #0x48]
	ldrb	r0, [r3]
	movs	r1, #0x10
	orrs	r0, r1
	strb	r0, [r3]
	ldr	r0, [r7, #0x5c]
	ldr	r1, [r7, #0x60]
	str	r0, [r7, #0x78]
	str	r1, [r7, #0x7c]
	movs	r4, #0
.L0800439C:
	mov	r0, sb
	bl	func_080003A0
	movs	r1, #1
	lsls	r1, r4
	ands	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	adds	r1, r4, #1
	mov	sl, r1
	cmp	r0, #0
	bge	.L0800443E
	mov	r0, sb
	adds	r1, r4, #0
	bl	sub_080003DC
	mov	r8, r0
	movs	r0, #0
	str	r0, [sp, #0x3c]
	movs	r5, #3
	add	r6, sp, #0x3c
	b	.L080043F8
	.word	0x080E4E9C
	.word	0x084AE370
	.word	0x000003FF
	.word	0xFFFFFC00
.L080043D8:
	movs	r0, #0
	str	r0, [sp, #0x34]
	adds	r0, r2, #0
	bl	sub_08000608
	ldr	r0, [sp, #0x34]
	cmp	r0, #0
	beq	.L080043EE
	movs	r1, #3
	bl	func_080D4480
.L080043EE:
	subs	r5, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r5, r0
	beq	.L0800443E
.L080043F8:
	ldr	r0, [pc, #0xd4]
	bl	sub_080005D4
	mov	r1, sb
	mov	r2, r8
	adds	r3, r6, #0
	bl	func_08011650
	adds	r2, r0, #0
	str	r2, [sp, #0x34]
	ldr	r0, [sp, #0x3c]
	cmp	r0, #0
	bne	.L080043D8
	lsls	r1, r4, #7
	adds	r1, #0x98
	adds	r1, r7, r1
	adds	r0, r7, #0
	bl	func_08003788
	ldr	r2, [sp, #0x34]
	lsls	r0, r4, #2
	adds	r0, r0, r7
	movs	r3, #0xcc
	lsls	r3, r3, #1
	adds	r0, r0, r3
	ldr	r3, [pc, #0xa8]
	adds	r1, r2, r3
	ldr	r1, [r1]
	str	r1, [r0]
	cmp	r2, #0
	beq	.L0800443E
	adds	r0, r2, #0
	movs	r1, #3
	bl	func_080D4480
.L0800443E:
	mov	r4, sl
	cmp	r4, #1
	bls	.L0800439C
	mov	r0, sb
	bl	func_08000488
	adds	r2, r0, #0
	ldr	r0, [r7, #8]
	cmp	r0, #0
	beq	.L080044D8
	movs	r0, #0
	ldr	r1, [sp, #0x54]
	strb	r0, [r1]
	rsbs	r0, r2, #0
	orrs	r0, r2
	lsrs	r0, r0, #0x1f
	ldr	r2, [sp, #0x58]
	strb	r0, [r2]
	ldr	r0, [r7, #8]
	ldr	r3, [pc, #0x6c]
	adds	r5, r0, r3
	movs	r1, #0
	ldr	r0, [r5]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	beq	.L08004474
	movs	r1, #1
.L08004474:
	ldr	r0, [sp, #0x5c]
	strb	r1, [r0]
	ldr	r2, [r7, #0x5c]
	ldr	r3, [r7, #0x60]
	adds	r0, r7, #0
	movs	r1, #2
	bl	func_08003DF0
	ldrb	r0, [r5]
	lsrs	r0, r0, #1
	movs	r4, #1
	eors	r0, r4
	ands	r0, r4
	ldr	r1, [sp, #0x60]
	strb	r0, [r1]
	ldr	r2, [r7, #0x5c]
	ldr	r3, [r7, #0x60]
	adds	r0, r7, #0
	movs	r1, #3
	bl	func_08003DF0
	ldrb	r0, [r5]
	lsrs	r0, r0, #2
	eors	r0, r4
	ands	r0, r4
	ldr	r2, [sp, #0x64]
	strb	r0, [r2]
	ldr	r2, [r7, #0x5c]
	ldr	r3, [r7, #0x60]
	adds	r0, r7, #0
	movs	r1, #4
	bl	func_08003DF0
	ldrb	r0, [r5]
	lsrs	r0, r0, #3
	eors	r0, r4
	ands	r0, r4
	ldr	r3, [sp, #0x68]
	strb	r0, [r3]
	ldr	r2, [r7, #0x5c]
	ldr	r3, [r7, #0x60]
	adds	r0, r7, #0
	movs	r1, #5
	bl	func_08003DF0
	b	.L08004560
	.word	0x000034F4
	.word	0x00002210
.L080044D8:
	adds	r0, r7, #0
	adds	r0, #0x80
	movs	r1, #1
	str	r1, [r0]
	movs	r5, #1
	ldr	r0, [sp, #0x54]
	strb	r1, [r0]
	rsbs	r0, r2, #0
	orrs	r0, r2
	lsrs	r0, r0, #0x1f
	ldr	r1, [sp, #0x58]
	strb	r0, [r1]
	ldrb	r0, [r1]
	lsls	r0, r0, #2
	adds	r4, r0, r7
	movs	r2, #0xcc
	lsls	r2, r2, #1
	adds	r4, r4, r2
	movs	r1, #0
	ldr	r0, [r4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	beq	.L08004508
	movs	r1, #1
.L08004508:
	ldr	r3, [sp, #0x5c]
	strb	r1, [r3]
	ldr	r2, [r7, #0x5c]
	ldr	r3, [r7, #0x60]
	adds	r0, r7, #0
	movs	r1, #2
	bl	func_08003DF0
	ldrb	r0, [r4]
	lsrs	r0, r0, #1
	eors	r0, r5
	ands	r0, r5
	ldr	r1, [sp, #0x60]
	strb	r0, [r1]
	ldr	r2, [r7, #0x5c]
	ldr	r3, [r7, #0x60]
	adds	r0, r7, #0
	movs	r1, #3
	bl	func_08003DF0
	ldrb	r0, [r4]
	lsrs	r0, r0, #2
	eors	r0, r5
	ands	r0, r5
	ldr	r2, [sp, #0x64]
	strb	r0, [r2]
	ldr	r2, [r7, #0x5c]
	ldr	r3, [r7, #0x60]
	adds	r0, r7, #0
	movs	r1, #4
	bl	func_08003DF0
	ldrb	r0, [r4]
	lsrs	r0, r0, #3
	eors	r0, r5
	ands	r0, r5
	ldr	r3, [sp, #0x68]
	strb	r0, [r3]
	ldr	r2, [r7, #0x5c]
	ldr	r3, [r7, #0x60]
	adds	r0, r7, #0
	movs	r1, #5
	bl	func_08003DF0
.L08004560:
	ldr	r0, [sp, #0x40]
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L08004574
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08004574:
	adds	r0, r7, #0
	add	sp, #0x70
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080041DC, .-func_080041DC

@ ============================================================
@ func_08004570   stan 0x08004570   ours 0x08004588 (rom 0x004588)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08004570
	.type func_08004570, %function
func_08004570:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x5c
	str	r0, [sp, #0x58]
	adds	r6, r1, #0
	adds	r0, r6, #0
	bl	func_08008724
	adds	r0, r6, #0
	bl	sub_08008920
	adds	r5, r0, #0
	add	r0, sp, #0xc
	movs	r2, #0xe2
	lsls	r2, r2, #5
	adds	r1, r2, #0
	strh	r1, [r0]
	movs	r4, #0
	strh	r1, [r5]
	ldr	r0, [pc, #0x104]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	ldr	r2, [pc, #0x100]
	ldr	r2, [r2]
	bl	func_08008E64
	add	r1, sp, #0xc
	ldr	r2, [pc, #0xfc]
	adds	r0, r2, #0
	strh	r0, [r1]
	strh	r0, [r5, #0xe]
	ldr	r0, [pc, #0xf8]
	ldr	r0, [r0]
	ldr	r1, [pc, #0xf8]
	ldr	r2, [pc, #0xf8]
	ldr	r2, [r2]
	bl	func_08008E64
	ldr	r0, [pc, #0xf4]
	movs	r1, #0x14
	str	r1, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	movs	r1, #0
	movs	r2, #0
	movs	r3, #0x1e
	bl	func_08051320
	add	r1, sp, #0xc
	movs	r2, #0xea
	lsls	r2, r2, #5
	adds	r0, r2, #0
	strh	r0, [r1]
	strh	r0, [r5, #0xc]
	adds	r0, r6, #0
	bl	func_08003C80
	adds	r4, r6, #0
	adds	r4, #0x10
	adds	r0, r4, #0
	movs	r1, #0x2c
	bl	func_08050E98
	adds	r0, r4, #0
	bl	func_08050D68
	adds	r0, r6, #0
	bl	func_08003C28
	ldrh	r0, [r5, #8]
	movs	r1, #0x40
	orrs	r0, r1
	strh	r0, [r5, #8]
	adds	r0, r6, #0
	bl	func_08003EEC
	add	r0, sp, #0x10
	adds	r1, r6, #0
	adds	r1, #0x1c
	movs	r2, #0
	bl	func_0805E790
	ldr	r4, [sp, #0x18]
	adds	r0, r6, #0
	adds	r0, #0x4c
	ldr	r1, [r0, #4]
	bl	func_08007D4C
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0x90]
	adds	r1, r1, r0
	adds	r0, r4, #0
	movs	r2, #0x80
	bl	func_08008E64
	ldr	r4, [sp, #0x20]
	adds	r0, r6, #0
	adds	r0, #0x54
	ldr	r1, [r0, #4]
	bl	func_080074C0
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r2, [pc, #0x78]
	adds	r1, r1, r2
	adds	r0, r4, #0
	movs	r2, #0x20
	bl	func_08008E64
	movs	r4, #0
.L0800466E:
	ldr	r2, [r6, #0x5c]
	ldr	r3, [r6, #0x60]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_08003DF0
	adds	r4, #1
	cmp	r4, #5
	bls	.L0800466E
	adds	r0, r6, #0
	bl	func_08003B40
	movs	r0, #0x8c
	adds	r0, r0, r6
	mov	sl, r0
.L0800468C:
	adds	r0, r6, #0
	bl	func_080087C8
	adds	r0, r6, #0
	bl	func_080088B8
	adds	r0, r6, #0
	bl	func_08003C28
	adds	r0, r6, #0
	bl	sub_080088DC
	adds	r7, r0, #0
	mov	r5, sl
	ldr	r0, [r5]
	cmp	r0, #1
	bne	.L080046B0
	b	.L08004AB6
.L080046B0:
	cmp	r0, #1
	bgt	.L080046E0
	cmp	r0, #0
	beq	.L080046EE
	b	.L0800468C
	.word	0x97D40000
	.word	0x97D8080F
	.word	0x1E4C080F
	.word	0x97CC0000
	.word	0xC000080F
	.word	0x97D00600
	.word	0xF000080F
	.word	0x00000600
	.word	0x02000601
	.byte	0x00
	.byte	0x05
.L080046E0:
	cmp	r0, #2
	bne	.L080046E6
	b	.L08004ADC
.L080046E6:
	cmp	r0, #3
	bne	.L080046EC
	b	.L08004B32
.L080046EC:
	b	.L0800468C
.L080046EE:
	adds	r4, r6, #0
	adds	r4, #0x64
	adds	r0, r4, #0
	bl	func_0805E8F0
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L08004762
	ldr	r1, [r6, #0x64]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x68]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x30
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r1, sp, #0x30
	adds	r0, r1, #0
	movs	r2, #0x20
	bl	memcpy
	ldr	r1, [sp, #0x30]
	ldrb	r0, [r1]
	adds	r5, r6, #0
	adds	r5, #0x78
	strb	r0, [r5]
	ldrh	r1, [r1, #2]
	lsls	r1, r1, #0x17
	adds	r3, r6, #0
	adds	r3, #0x7a
	lsrs	r1, r1, #0x17
	ldrh	r2, [r3]
	ldr	r0, [pc, #0x7c]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	adds	r4, #0x1c
	ldr	r1, [r4]
	ldr	r2, [r6, #0x78]
	ldr	r3, [r6, #0x7c]
	adds	r0, r6, #0
	bl	func_08003DF0
	ldr	r1, [r4]
	ldr	r0, [r6, #8]
	adds	r2, r6, #0
	adds	r2, #0x5c
	cmp	r0, #0
	beq	.L08004758
	adds	r2, r5, #0
.L08004758:
	ldr	r3, [r2, #4]
	ldr	r2, [r2]
	adds	r0, r6, #0
	bl	func_08003E88
.L08004762:
	movs	r1, #2
	mov	sb, r1
	adds	r0, r7, #0
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r5, r0, #0x18
	cmp	r5, #0
	beq	.L080047C6
	ldr	r0, [r6, #8]
	cmp	r0, #0
	beq	.L080047B8
	adds	r4, r6, #0
	adds	r4, #0x80
	ldr	r0, [r4]
	cmp	r0, #1
	beq	.L08004784
	b	.L08004B4E
.L08004784:
	adds	r0, r6, #0
	adds	r0, #0x18
	movs	r1, #0xc6
	bl	func_08008B6C
	movs	r0, #0
	str	r0, [r4]
	adds	r0, r6, #0
	bl	func_08003EEC
	ldr	r2, [r6, #0x5c]
	ldr	r3, [r6, #0x60]
	adds	r0, r6, #0
	movs	r1, #1
	bl	func_08003DF0
	ldr	r2, [r6, #0x78]
	ldr	r3, [r6, #0x7c]
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_08003DF0
	b	.L0800468C
	.word	0xFE000000
	.byte	0xFF
	.byte	0xFF
.L080047B8:
	adds	r0, r6, #0
	adds	r0, #0x18
	movs	r1, #0xc6
	bl	func_08008B6C
	add	r4, sp, #0x50
	b	.L08004B0A
.L080047C6:
	movs	r2, #1
	mov	r8, r2
	movs	r1, #1
	adds	r0, r7, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L080048B8
	adds	r0, r6, #0
	adds	r0, #0x80
	ldr	r7, [r0]
	cmp	r7, #0
	bne	.L0800480A
	str	r1, [r0]
	ldr	r2, [r6, #0x5c]
	ldr	r3, [r6, #0x60]
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_08003DF0
	ldr	r2, [r6, #0x78]
	ldr	r3, [r6, #0x7c]
	adds	r0, r6, #0
	movs	r1, #1
	bl	func_08003DF0
	adds	r0, r6, #0
	bl	func_08003EEC
	adds	r0, r6, #0
	adds	r0, #0x18
	movs	r1, #0xc5
	bl	func_08008B6C
	b	.L0800468C
.L0800480A:
	cmp	r7, #1
	beq	.L08004810
	b	.L0800468C
.L08004810:
	adds	r0, r6, #0
	adds	r0, #0x85
	ldrb	r1, [r0]
	subs	r0, #1
	ldrb	r4, [r0]
	cmp	r4, #0
	beq	.L0800487C
	lsls	r0, r1, #7
	adds	r0, r0, r6
	adds	r0, #0x98
	movs	r1, #0
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0800482E
	movs	r1, #1
.L0800482E:
	cmp	r1, r8
	beq	.L08004858
	adds	r0, r6, #0
	adds	r0, #0x10
	ldr	r1, [pc, #0x14]
	ldr	r2, [pc, #0x14]
	ldr	r3, [pc, #0x18]
	str	r5, [sp]
	str	r5, [sp, #4]
	str	r5, [sp, #8]
	bl	func_08050E30
	mov	r0, sb
	b	.L08004B48
	.word	0x7D480000
	.word	0x7D5C080E
	.word	0x7D64080E
	.byte	0x0E
	.byte	0x08
.L08004858:
	adds	r0, r6, #0
	adds	r0, #0x10
	ldr	r1, [pc, #0x18]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050DC8
	movs	r0, #3
	mov	r2, sl
	str	r0, [r2]
	adds	r0, r6, #0
	adds	r0, #0x18
	movs	r1, #0xc7
	bl	func_08008B6C
	b	.L0800468C
	.word	0x080E7BBC
.L0800487C:
	lsls	r0, r1, #7
	adds	r0, r0, r6
	adds	r0, #0x98
	movs	r1, #0
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0800488C
	movs	r1, #1
.L0800488C:
	cmp	r1, r8
	bne	.L08004892
	b	.L08004AD4
.L08004892:
	adds	r0, r6, #0
	adds	r0, #0x10
	ldr	r1, [pc, #0x14]
	ldr	r2, [pc, #0x14]
	ldr	r3, [pc, #0x18]
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	bl	func_08050E30
	mov	r0, sl
	str	r7, [r0]
	b	.L0800468C
	.word	0x080E7D6C
	.word	0x080E7D5C
	.word	0x080E7D64
.L080048B8:
	adds	r0, r7, #0
	lsls	r1, r0, #0x1b
	lsls	r0, r0, #0x1a
	lsrs	r1, r1, #0x1f
	lsrs	r0, r0, #0x1f
	cmp	r1, r0
	bne	.L080048C8
	b	.L08004A2E
.L080048C8:
	adds	r2, r6, #0
	adds	r2, #0x80
	adds	r1, r6, #0
	adds	r1, #0x84
	ldr	r0, [r2]
	adds	r1, r1, r0
	ldrb	r4, [r1]
	mov	r0, r8
	eors	r4, r0
	strb	r4, [r1]
	ldr	r0, [r6, #8]
	adds	r5, r2, #0
	cmp	r0, #0
	beq	.L08004998
	ldr	r0, [r5]
	cmp	r0, #5
	bls	.L080048EC
	b	.L08004A20
.L080048EC:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080048FC
	.word	0x08004914
	.word	0x08004914
	.word	0x0800491C
	.word	0x0800493C
	.word	0x08004958
	.word	0x08004974
	.word	0xF7FF1C30
	.word	0xE081FAF5
	.word	0x426168B3
	.word	0x4A054321
	.word	0x0FC9189B
	.word	0x2002781A
	.word	0x40104240
	.word	0x70184308
	.word	0x0000E074
	.word	0x00002210
	.word	0x230168B2
	.word	0xD0002C00
	.word	0x48032300
	.word	0x005B1812
	.word	0x20037811
	.word	0xE01A4240
	.word	0x00002210
	.word	0x230168B2
	.word	0xD0002C00
	.word	0x49032300
	.word	0x009B1852
	.word	0x20057811
	.word	0xE00C4240
	.word	0x00002210
	.word	0x230168B2
	.word	0xD0002C00
	.word	0x48052300
	.word	0x00DB1812
	.word	0x20097811
	.word	0x40084240
	.word	0x70104318
	.word	0x0000E046
	.word	0x00002210
.L08004998:
	adds	r0, r6, #0
	bl	func_08003EEC
	adds	r0, r6, #0
	adds	r0, #0x85
	ldrb	r0, [r0]
	lsls	r0, r0, #2
	adds	r4, r0, r6
	movs	r1, #0xcc
	lsls	r1, r1, #1
	adds	r4, r4, r1
	movs	r1, #0
	ldr	r0, [r4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	beq	.L080049BA
	movs	r1, #1
.L080049BA:
	adds	r0, r6, #0
	adds	r0, #0x86
	strb	r1, [r0]
	ldr	r2, [r6, #0x5c]
	ldr	r3, [r6, #0x60]
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_08003DF0
	ldrb	r0, [r4]
	lsrs	r0, r0, #1
	mov	r2, r8
	eors	r0, r2
	ands	r0, r2
	adds	r1, r6, #0
	adds	r1, #0x87
	strb	r0, [r1]
	ldr	r2, [r6, #0x5c]
	ldr	r3, [r6, #0x60]
	adds	r0, r6, #0
	movs	r1, #3
	bl	func_08003DF0
	ldrb	r0, [r4]
	lsrs	r0, r0, #2
	mov	r1, r8
	eors	r0, r1
	ands	r0, r1
	adds	r1, r6, #0
	adds	r1, #0x88
	strb	r0, [r1]
	ldr	r2, [r6, #0x5c]
	ldr	r3, [r6, #0x60]
	adds	r0, r6, #0
	movs	r1, #4
	bl	func_08003DF0
	ldrb	r0, [r4]
	lsrs	r0, r0, #3
	mov	r2, r8
	eors	r0, r2
	ands	r0, r2
	adds	r1, r6, #0
	adds	r1, #0x89
	strb	r0, [r1]
	ldr	r2, [r6, #0x5c]
	ldr	r3, [r6, #0x60]
	adds	r0, r6, #0
	movs	r1, #5
	bl	func_08003DF0
.L08004A20:
	ldr	r1, [r5]
	ldr	r2, [r6, #0x78]
	ldr	r3, [r6, #0x7c]
	adds	r0, r6, #0
	bl	func_08003DF0
	b	.L08004AAA
.L08004A2E:
	ldr	r0, [r6, #8]
	cmp	r0, #0
	bne	.L08004A36
	b	.L0800468C
.L08004A36:
	lsls	r1, r7, #0x18
	lsls	r0, r7, #0x19
	lsrs	r1, r1, #0x1f
	lsrs	r0, r0, #0x1f
	cmp	r1, r0
	bne	.L08004A44
	b	.L0800468C
.L08004A44:
	adds	r1, r6, #0
	adds	r1, #0x80
	ldr	r4, [r1]
	movs	r0, #0x80
	ands	r0, r7
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	adds	r5, r1, #0
	cmp	r0, #0
	beq	.L08004A6A
	cmp	r4, #0
	bne	.L08004A60
	mov	r0, sb
	b	.L08004A7E
.L08004A60:
	movs	r0, #0
	cmp	r4, #5
	beq	.L08004A7E
	adds	r0, r4, #1
	b	.L08004A7E
.L08004A6A:
	cmp	r4, #2
	beq	.L08004A7E
	cmp	r4, #1
	bne	.L08004A76
	movs	r0, #5
	b	.L08004A7E
.L08004A76:
	movs	r0, #5
	cmp	r4, #0
	beq	.L08004A7E
	subs	r0, r4, #1
.L08004A7E:
	str	r0, [r5]
	ldr	r2, [r6, #0x5c]
	ldr	r3, [r6, #0x60]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_08003DF0
	ldr	r1, [r5]
	ldr	r2, [r6, #0x78]
	ldr	r3, [r6, #0x7c]
	adds	r0, r6, #0
	bl	func_08003DF0
	ldr	r1, [r5]
	ldr	r2, [r6, #0x78]
	ldr	r3, [r6, #0x7c]
	adds	r0, r6, #0
	bl	func_08003E88
	adds	r0, r6, #0
	bl	func_08003EEC
.L08004AAA:
	adds	r0, r6, #0
	adds	r0, #0x18
	movs	r1, #0xcb
	bl	func_08008B6C
	b	.L0800468C
.L08004AB6:
	adds	r4, r6, #0
	adds	r4, #0x10
	adds	r0, r4, #0
	bl	sub_08050AC0
	cmp	r0, #3
	beq	.L08004ACA
	cmp	r0, #6
	bne	.L08004ACA
	b	.L0800468C
.L08004ACA:
	adds	r0, r4, #0
	bl	func_08050DF0
	cmp	r0, #1
	bne	.L08004B1C
.L08004AD4:
	adds	r0, r6, #0
	bl	func_08003F9C
	b	.L0800468C
.L08004ADC:
	adds	r4, r6, #0
	adds	r4, #0x10
	adds	r0, r4, #0
	bl	sub_08050AC0
	cmp	r0, #3
	beq	.L08004AF0
	cmp	r0, #6
	bne	.L08004AF0
	b	.L0800468C
.L08004AF0:
	adds	r0, r4, #0
	bl	func_08050DF0
	cmp	r0, #1
	bne	.L08004B1C
	adds	r0, r6, #0
	bl	func_080040A0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08004B08
	b	.L0800468C
.L08004B08:
	add	r4, sp, #0x54
.L08004B0A:
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_08008B54
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08008BF8
	b	.L08004B4E
.L08004B1C:
	adds	r0, r6, #0
	adds	r0, #0x18
	movs	r1, #0xc5
	bl	func_08008B6C
	adds	r0, r6, #0
	bl	func_08003EEC
	movs	r0, #0
	str	r0, [r5]
	b	.L0800468C
.L08004B32:
	adds	r0, r6, #0
	adds	r0, #0x10
	bl	sub_08050AC0
	cmp	r0, #5
	bne	.L08004B40
	b	.L0800468C
.L08004B40:
	adds	r0, r6, #0
	bl	func_08003EEC
	movs	r0, #0
.L08004B48:
	mov	r1, sl
	str	r0, [r1]
	b	.L0800468C
.L08004B4E:
	adds	r0, r6, #0
	bl	func_08003BB4
	ldr	r1, [r6, #0xc]
	movs	r0, #0
	str	r0, [r6, #0xc]
	ldr	r2, [sp, #0x58]
	str	r1, [r2]
	ldr	r0, [sp, #0x58]
	add	sp, #0x5c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08004570, .-func_08004570

@ ============================================================
@ func_08004B58   stan 0x08004B58   ours 0x08004B70 (rom 0x004B70)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08004B58
	.type func_08004B58, %function
func_08004B58:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [pc, #0x2c]
	str	r0, [r4]
	movs	r0, #4
	bl	sub_080005D4
	ldr	r1, [pc, #0x24]
	str	r1, [r0]
	str	r0, [sp]
	movs	r0, #0xd0
	lsls	r0, r0, #1
	bl	sub_080005D4
	movs	r1, #0
	mov	r2, sp
	bl	func_080041DC
	str	r0, [r4, #4]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E4EA8
	.word	0x080E4E7C
	.size func_08004B58, .-func_08004B58

@ ============================================================
@ func_08004B94   stan 0x08004B94   ours 0x08004BAC (rom 0x004BAC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08004B94
	.type func_08004B94, %function
func_08004B94:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r5, r1, #0
	adds	r4, r2, #0
	ldr	r0, [pc, #0x38]
	str	r0, [r6]
	ldr	r1, [r4]
	movs	r0, #0
	str	r0, [r4]
	str	r1, [sp]
	movs	r0, #0xd0
	lsls	r0, r0, #1
	bl	sub_080005D4
	adds	r1, r5, #0
	mov	r2, sp
	bl	func_080041DC
	str	r0, [r6, #4]
	ldr	r4, [r4]
	cmp	r4, #0
	beq	.L08004BE6
	ldr	r0, [r4]
	ldr	r2, [r0, #8]
	adds	r0, r4, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08004BE6:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E4EA8
	.size func_08004B94, .-func_08004B94

@ ============================================================
@ func_08004BDC   stan 0x08004BDC   ours 0x08004BF4 (rom 0x004BF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08004BDC
	.type func_08004BDC, %function
func_08004BDC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08004C10
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08004C10:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4EA8
	.size func_08004BDC, .-func_08004BDC

@ ============================================================
@ func_08004C0C   stan 0x08004C0C   ours 0x08004C24 (rom 0x004C24)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08004C0C
	.type func_08004C0C, %function
func_08004C0C:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_08004570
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
	beq	.L08004C54
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08004C54:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x60014901
	.word	0x00004770
	.word	0x080E4EC8
	.size func_08004C0C, .-func_08004C0C

@ ============================================================
@ func_08004C54   stan 0x08004C54   ours 0x08004C6C (rom 0x004C6C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08004C54
	.type func_08004C54, %function
func_08004C54:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0]
	bl	sub_080007EC
	pop	{r0}
	bx	r0
	.word	0x080E4EC8
	.size func_08004C54, .-func_08004C54

@ ============================================================
@ func_08004C68   stan 0x08004C68   ours 0x08004C80 (rom 0x004C80)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08004C68
	.type func_08004C68, %function
func_08004C68:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x5c
	str	r0, [sp, #0x4c]
	add	r0, sp, #4
	bl	func_08008980
	movs	r0, #0x23
	bl	func_08008DB8
	add	r4, sp, #8
	movs	r0, #0
	strb	r0, [r4]
	add	r3, sp, #0x18
	strb	r0, [r3]
	add	r2, sp, #0x28
	strb	r0, [r2]
	subs	r0, #4
	mov	r1, r8
	ands	r0, r1
	movs	r1, #0x7d
	rsbs	r1, r1, #0
	ands	r0, r1
	mov	r8, r0
	mov	sb, r3
	mov	r0, sp
	adds	r0, #0x38
	str	r0, [sp, #0x54]
	mov	r1, sp
	adds	r1, #0x44
	str	r1, [sp, #0x58]
	adds	r6, r0, #0
	add	r0, sp, #8
	mov	sl, r0
	add	r7, sp, #0x40
.L08004CCC:
	adds	r0, r6, #0
	ldr	r1, [pc, #0x230]
	mov	r2, sl
	bl	func_08007078
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_080070D4
	ldr	r1, [sp, #0x40]
	cmp	r1, #0
	beq	.L08004CF0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08004CF0:
	adds	r0, r6, #0
	bl	sub_08007118
	adds	r5, r0, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L08004D04
	movs	r4, #0xc
.L08004D04:
	mov	r0, sl
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r1, sl
	adds	r0, r1, r4
	movs	r1, #0
	strb	r1, [r0]
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_080070A4
	adds	r0, r6, #0
	mov	r1, r8
	bl	sub_0806E634
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0806EA30
	ldr	r1, [sp, #0x40]
	cmp	r1, #0
	beq	.L08004D40
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08004D40:
	adds	r0, r6, #0
	bl	func_0806EA6C
	mov	r8, r0
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_0806EA00
	adds	r0, r6, #0
	ldr	r1, [pc, #0x1b0]
	mov	r2, sb
	bl	func_08007078
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_080070D4
	ldr	r1, [sp, #0x40]
	cmp	r1, #0
	beq	.L08004D74
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08004D74:
	adds	r0, r6, #0
	bl	sub_08007118
	adds	r5, r0, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L08004D88
	movs	r4, #0xc
.L08004D88:
	mov	r0, sb
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r1, sb
	adds	r0, r1, r4
	movs	r1, #0
	strb	r1, [r0]
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_080070A4
	adds	r0, r6, #0
	ldr	r1, [pc, #0x160]
	add	r2, sp, #0x28
	bl	func_08007078
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_080070D4
	ldr	r1, [sp, #0x40]
	cmp	r1, #0
	beq	.L08004DC6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08004DC6:
	adds	r0, r6, #0
	bl	sub_08007118
	adds	r5, r0, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L08004DDA
	movs	r4, #0xc
.L08004DDA:
	add	r0, sp, #0x28
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r0, sp
	adds	r0, r0, r4
	adds	r0, #0x28
	movs	r1, #0
	strb	r1, [r0]
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_080070A4
	add	r0, sp, #0x28
	str	r0, [sp]
	adds	r0, r6, #0
	mov	r1, sl
	mov	r2, r8
	mov	r3, sb
	bl	func_0800598C
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_08005A00
	ldr	r1, [sp, #0x40]
	cmp	r1, #0
	beq	.L08004E20
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08004E20:
	adds	r0, r6, #0
	bl	func_08005A3C
	adds	r4, r0, #0
	lsls	r4, r4, #0x18
	lsrs	r4, r4, #0x18
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_080059D0
	cmp	r4, #0
	bne	.L08004E3A
	b	.L08004CCC
.L08004E3A:
	movs	r0, #0x38
	bl	sub_080005D4
	adds	r6, r0, #0
	mov	r0, sb
	add	r1, sp, #8
	mov	sl, r1
	mov	r1, sp
	adds	r1, #0x28
	str	r1, [sp, #0x50]
	ldr	r1, [pc, #0xbc]
	str	r1, [r6]
	ldr	r1, [pc, #0xbc]
	adds	r5, r6, #0
	stm	r5!, {r1}
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L08004E64
	movs	r4, #0xc
.L08004E64:
	adds	r0, r5, #0
	mov	r1, sb
	adds	r2, r4, #0
	bl	memcpy
	adds	r0, r5, r4
	movs	r7, #0
	strb	r7, [r0]
	adds	r5, r6, #0
	adds	r5, #0x14
	mov	r0, sl
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L08004E86
	movs	r4, #0xc
.L08004E86:
	adds	r0, r5, #0
	add	r1, sp, #8
	adds	r2, r4, #0
	bl	memcpy
	adds	r0, r5, r4
	strb	r7, [r0]
	adds	r0, r6, #0
	adds	r0, #0x24
	mov	r1, r8
	strb	r1, [r0]
	adds	r5, r6, #0
	adds	r5, #0x28
	ldr	r0, [sp, #0x50]
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L08004EAE
	movs	r4, #0xc
.L08004EAE:
	adds	r0, r5, #0
	add	r1, sp, #0x28
	adds	r2, r4, #0
	bl	memcpy
	adds	r0, r5, r4
	movs	r1, #0
	strb	r1, [r0]
	str	r6, [sp, #0x38]
	ldr	r0, [sp, #0x54]
	str	r0, [sp, #0x44]
	ldr	r1, [sp, #0x58]
	str	r6, [r1, #4]
	movs	r0, #0
	ldr	r1, [sp, #0x54]
	str	r0, [r1]
	ldr	r0, [sp, #0x4c]
	str	r6, [r0]
	ldr	r1, [sp, #0x38]
	cmp	r1, #0
	beq	.L08004EE4
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08004EE4:
	add	r0, sp, #4
	movs	r1, #2
	bl	func_08008A68
	ldr	r0, [sp, #0x4c]
	add	sp, #0x5c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7D94
	.word	0x080E7D9C
	.word	0x080E7DA4
	.word	0x080E4E1C
	.word	0x080E4EB8
	.size func_08004C68, .-func_08004C68

@ ============================================================
@ func_08004EFC   stan 0x08004EFC   ours 0x08004F14 (rom 0x004F14)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08004EFC
	.type func_08004EFC, %function
func_08004EFC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	mov	r8, r0
	adds	r6, r1, #0
	adds	r7, r2, #0
	str	r3, [sp, #0x24]
	bl	func_08008444
	ldr	r0, [pc, #0x1dc]
	mov	r1, r8
	str	r0, [r1, #4]
	movs	r0, #7
	add	r5, sp, #0x10
	add	r1, sp, #0x14
	mov	sb, r1
	movs	r1, #1
	rsbs	r1, r1, #0
.L08004F3E:
	subs	r0, #1
	cmp	r0, r1
	bne	.L08004F3E
	ldr	r1, [pc, #0x1c8]
	add	r1, r8
	movs	r0, #2
	str	r0, [r1]
	movs	r0, #4
	bl	sub_080005D4
	adds	r4, r0, #0
	add	r0, sp, #0xc
	bl	sub_08008364
	adds	r0, r5, #0
	bl	sub_08007714
	movs	r0, #0
	str	r0, [sp]
	add	r0, sp, #0xc
	str	r0, [sp, #4]
	str	r5, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0x1c
	movs	r3, #4
	bl	func_08050CC0
	ldr	r1, [pc, #0x19c]
	add	r1, r8
	str	r0, [r1]
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_08007714
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_08008364
	ldr	r4, [pc, #0x188]
	add	r4, r8
	movs	r0, #0xc8
	bl	func_08008D3C
	str	r0, [r4]
	ldr	r0, [pc, #0x180]
	add	r0, r8
	movs	r1, #3
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L08004FA4:
	strb	r3, [r0]
	adds	r0, #0x10
	subs	r1, #1
	cmp	r1, r2
	bne	.L08004FA4
	ldr	r0, [pc, #0x170]
	add	r0, r8
	movs	r1, #0
	mov	sl, r1
	mov	r1, sl
	strb	r1, [r0]
	ldr	r5, [pc, #0x160]
	add	r5, r8
	adds	r0, r6, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0xf
	bls	.L08004FCC
	movs	r4, #0xf
.L08004FCC:
	adds	r0, r5, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	memcpy
	adds	r0, r5, r4
	mov	r1, sl
	strb	r1, [r0]
	lsls	r0, r7, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	mov	r1, sb
	movs	r2, #2
	bl	sub_0804E98C
	lsls	r0, r7, #0x1e
	lsrs	r0, r0, #0x1e
	bl	sub_0800E2C4
	mov	sb, r0
	ldr	r6, [pc, #0x12c]
	add	r6, r8
	mov	r4, sb
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0xf
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08005028
	adds	r0, r4, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08005018
	adds	r4, r5, #0
.L08005018:
	adds	r0, r7, #0
	mov	r1, sb
	adds	r2, r4, #0
	bl	memcpy
	adds	r0, r7, r4
	mov	r1, sl
	strb	r1, [r0]
.L08005028:
	ldr	r0, [pc, #0xfc]
	mov	sb, r0
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0xf
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0800505A
	mov	r0, sb
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0800504A
	adds	r4, r5, #0
.L0800504A:
	adds	r0, r7, #0
	mov	r1, sb
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L0800505A:
	adds	r0, r6, #0
	bl	strlen
	adds	r7, r6, r0
	movs	r1, #0xf
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08005088
	add	r0, sp, #0x14
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08005078
	adds	r4, r5, #0
.L08005078:
	adds	r0, r7, #0
	add	r1, sp, #0x14
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08005088:
	ldr	r7, [pc, #0xa0]
	adds	r0, r6, #0
	bl	strlen
	adds	r6, r6, r0
	movs	r1, #0xf
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080050B8
	adds	r0, r7, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080050A8
	adds	r4, r5, #0
.L080050A8:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L080050B8:
	ldr	r5, [pc, #0x74]
	add	r5, r8
	ldr	r0, [sp, #0x24]
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0xf
	bls	.L080050CA
	movs	r4, #0xf
.L080050CA:
	adds	r0, r5, #0
	ldr	r1, [sp, #0x24]
	adds	r2, r4, #0
	bl	memcpy
	adds	r0, r5, r4
	movs	r6, #0
	strb	r6, [r0]
	ldr	r5, [pc, #0x58]
	add	r5, r8
	ldr	r0, [sp, #0x48]
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0xf
	bls	.L080050EC
	movs	r4, #0xf
.L080050EC:
	adds	r0, r5, #0
	ldr	r1, [sp, #0x48]
	adds	r2, r4, #0
	bl	memcpy
	adds	r0, r5, r4
	strb	r6, [r0]
	mov	r0, r8
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E4ED8
	.word	0x00001828
	.word	0x0000182C
	.word	0x00001830
	.word	0x00001834
	.word	0x00001876
	.word	0x00001844
	.word	0x080E7DB8
	.word	0x080E7DC0
	.word	0x00001854
	.word	0x00001864
	.size func_08004EFC, .-func_08004EFC

@ ============================================================
@ func_080050C8   stan 0x080050C8   ours 0x08005138 (rom 0x005138)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080050C8
	.type func_080050C8, %function
func_080050C8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08005152
	movs	r1, #3
	bl	func_08050D0C
.L08005152:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080086BC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4ED8
	.word	0x0000182C
	.size func_080050C8, .-func_080050C8

@ ============================================================
@ func_080050F8   stan 0x080050F8   ours 0x08005168 (rom 0x005168)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080050F8
	.type func_080050F8, %function
func_080050F8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x14
	mov	sb, r0
	adds	r6, r1, #0
	adds	r0, r6, #0
	bl	sub_080052C4
	adds	r0, r6, #0
	bl	func_08005260
	adds	r0, r6, #0
	bl	func_08005278
	adds	r0, r6, #0
	bl	sub_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	sub_080005D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	sub_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x58]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009300
	str	r4, [sp, #4]
	ldr	r1, [pc, #0x4c]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_0800934C
	adds	r0, r6, #0
	bl	sub_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	sub_080D30CC
	movs	r4, #0
	movs	r5, #0
	add	r7, sp, #8
	add	r0, sp, #0xc
	mov	r8, r0
.L080051E4:
	adds	r0, r6, #0
	bl	func_080087C8
	adds	r0, r6, #0
	bl	func_080088B8
	adds	r0, r6, #0
	bl	sub_080088DC
	adds	r0, r4, #0
	cmp	r0, #1
	beq	.L0800522A
	cmp	r0, #1
	bgt	.L08005210
	cmp	r0, #0
	beq	.L0800521A
	b	.L0800527A
	.word	0x4FC00000
	.word	0x0889080E
	.byte	0x00
	.byte	0x00
.L08005210:
	cmp	r0, #2
	beq	.L08005244
	cmp	r0, #3
	beq	.L0800526C
	b	.L0800527A
.L0800521A:
	ldr	r0, [sp, #4]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0800527A
	movs	r4, #1
	b	.L0800527A
.L0800522A:
	adds	r0, r6, #0
	bl	func_08005800
	ldr	r1, [pc, #0xc]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0800527A
	movs	r4, #2
	b	.L0800527A
	.word	0x18740000
	.byte	0x00
	.byte	0x00
.L08005244:
	ldr	r0, [sp, #4]
	adds	r0, #0xc
	ldr	r1, [pc, #0x1c]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009378
	adds	r0, r6, #0
	bl	sub_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	sub_080D30CC
	movs	r4, #3
	b	.L0800527A
	.word	0x08890000
	.byte	0x00
	.byte	0x00
.L0800526C:
	ldr	r0, [sp, #4]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0800527A
	movs	r5, #1
.L0800527A:
	cmp	r5, #0
	beq	.L080051E4
	movs	r0, #0
	str	r0, [sp, #8]
	str	r7, [sp, #0xc]
	mov	r1, r8
	str	r0, [r1, #4]
	str	r0, [r7]
	mov	r1, sb
	str	r0, [r1]
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L080052A0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080052A0:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080052B2
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080052B2:
	mov	r0, sb
	add	sp, #0x14
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080050F8, .-func_080050F8

@ ============================================================
@ sub_080052C4   no stan match   ours 0x080052C4 (rom 0x0052C4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080052C4
	.type sub_080052C4, %function
sub_080052C4:
	push	{lr}
	bl	func_08008724
	pop	{r0}
	bx	r0
	.size sub_080052C4, .-sub_080052C4

@ ============================================================
@ func_08005260   stan 0x08005260   ours 0x080052D0 (rom 0x0052D0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08005260
	.type func_08005260, %function
func_08005260:
	ldr	r2, [pc, #0xc]
	adds	r1, r0, r2
	movs	r2, #0
	strb	r2, [r1]
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	strb	r2, [r0]
	bx	lr
	.word	0x00001875
	.word	0x00001874
	.size func_08005260, .-func_08005260

@ ============================================================
@ func_08005278   stan 0x08005278   ours 0x080052E8 (rom 0x0052E8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08005278
	.type func_08005278, %function
func_08005278:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x70
	mov	sl, r0
	ldr	r0, [pc, #0x1b8]
	ldr	r0, [r0]
	ldr	r1, [pc, #0x1b8]
	ldr	r2, [pc, #0x1b8]
	ldr	r2, [r2]
	bl	func_08008E64
	ldr	r0, [pc, #0x1b4]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E64
	mov	r0, sl
	bl	sub_08008920
	add	r1, sp, #0xc
	movs	r3, #0xba
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r4, #0
	strh	r2, [r0]
	mov	r0, sl
	bl	sub_08008920
	add	r2, sp, #0xc
	ldr	r5, [pc, #0x190]
	adds	r1, r5, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	mov	r0, sl
	bl	sub_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x184]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	ldr	r0, [pc, #0x180]
	movs	r1, #0x14
	str	r1, [sp]
	movs	r1, #0x96
	lsls	r1, r1, #2
	str	r1, [sp, #4]
	str	r4, [sp, #8]
	movs	r1, #0
	movs	r2, #0
	movs	r3, #0x1e
	bl	func_08051320
	ldr	r1, [pc, #0x16c]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EB8
	movs	r7, #0
	add	r5, sp, #0x20
	add	r4, sp, #0x24
	mov	sb, r4
	mov	r0, sp
	adds	r0, #0x28
	str	r0, [sp, #0x44]
	mov	r1, sp
	adds	r1, #0x2c
	str	r1, [sp, #0x4c]
	mov	r2, sp
	adds	r2, #0x30
	str	r2, [sp, #0x50]
	mov	r3, sp
	adds	r3, #0x34
	str	r3, [sp, #0x54]
	mov	r4, sp
	adds	r4, #0x10
	str	r4, [sp, #0x60]
	movs	r0, #0xc
	mov	r8, r0
	movs	r6, #2
	mov	r4, sl
	adds	r4, #0xc
.L08005398:
	add	r0, sp, #0x20
	mov	r1, r8
	strh	r1, [r0]
	strh	r6, [r5, #2]
	ldr	r0, [sp, #0x20]
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E7A0
	movs	r2, #0xc1
	lsls	r2, r2, #2
	adds	r4, r4, r2
	adds	r7, #1
	cmp	r7, #7
	bls	.L08005398
	movs	r7, #0
	ldr	r3, [pc, #0x114]
	add	r3, sl
	mov	r8, r3
	movs	r4, #0xf2
	lsls	r4, r4, #4
	add	r4, sl
	str	r4, [sp, #0x48]
	ldr	r5, [pc, #0x10c]
	add	r5, sl
	str	r5, [sp, #0x5c]
	ldr	r0, [pc, #0x108]
	add	r0, sl
	str	r0, [sp, #0x58]
	movs	r6, #0xc
	movs	r5, #2
	mov	r4, sl
	adds	r4, #0xc
.L080053DA:
	lsls	r1, r7, #4
	add	r1, sl
	ldr	r2, [pc, #0xfc]
	adds	r1, r1, r2
	add	r0, sp, #0x24
	strh	r6, [r0]
	mov	r3, sb
	strh	r5, [r3, #2]
	ldr	r0, [sp, #0x24]
	str	r1, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E8F0
	movs	r0, #0xc1
	lsls	r0, r0, #2
	adds	r4, r4, r0
	adds	r7, #1
	cmp	r7, #3
	bls	.L080053DA
	ldr	r1, [pc, #0xd8]
	movs	r4, #0xc
	movs	r5, #2
	add	r0, sp, #0x28
	strh	r4, [r0]
	ldr	r2, [sp, #0x44]
	strh	r5, [r2, #2]
	ldr	r0, [sp, #0x28]
	str	r1, [sp]
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E8F0
	ldr	r1, [pc, #0xc0]
	add	r0, sp, #0x2c
	strh	r4, [r0]
	ldr	r3, [sp, #0x4c]
	strh	r5, [r3, #2]
	ldr	r0, [sp, #0x2c]
	str	r1, [sp]
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E8F0
	ldr	r1, [pc, #0xac]
	add	r0, sp, #0x30
	strh	r4, [r0]
	ldr	r0, [sp, #0x50]
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x30]
	str	r1, [sp]
	ldr	r1, [sp, #0x5c]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E8F0
	ldr	r1, [pc, #0x98]
	add	r0, sp, #0x34
	strh	r4, [r0]
	ldr	r2, [sp, #0x54]
	strh	r5, [r2, #2]
	ldr	r0, [sp, #0x34]
	str	r1, [sp]
	ldr	r1, [sp, #0x58]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E8F0
	movs	r7, #0
	ldr	r3, [sp, #0x60]
	str	r3, [sp, #0x40]
	movs	r4, #0xc0
	lsls	r4, r4, #0x13
	str	r4, [sp, #0x64]
	mov	r5, sl
	adds	r5, #0xc
	str	r5, [sp, #0x68]
.L0800547A:
	mov	r0, sl
	bl	sub_08008918
	adds	r6, r0, #0
	add	r0, sp, #0x10
	ldr	r1, [sp, #0x68]
	ldr	r2, [sp, #0x64]
	movs	r3, #0xc0
	lsls	r3, r3, #2
	bl	func_08008F0C
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080054F0
	cmp	r1, #0
	beq	.L080054A8
	adds	r0, r1, #0
	ldr	r1, [sp, #0x40]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080054A8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080055BA
	.word	0x080F97CC
	.word	0x06004B00
	.word	0x080F97D0
	.word	0x080F97D4
	.word	0x00001841
	.word	0x00001F01
	.word	0x0600F800
	.word	0x06FFC000
	.word	0x00000C1C
	.word	0x00001224
	.word	0x00001528
	.word	0x00001834
	.word	0x080E7DC4
	.word	0x080E7DD4
	.word	0x080E7DE4
	.word	0x080E7DF4
.L080054F0:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x3c]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x38]
	add	r1, sp, #0x3c
	add	r0, sp, #0x38
	cmp	r4, #1
	bhs	.L08005508
	adds	r0, r1, #0
.L08005508:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08005526
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L0800552A
	mov	r0, sb
	bl	func_080D3BC0
	b	.L0800552A
.L08005526:
	movs	r0, #0
	mov	sb, r0
.L0800552A:
	adds	r5, r0, #0
	str	r5, [sp, #0x6c]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L08005552
.L08005536:
	mov	r5, ip
	cmp	r5, #0
	beq	.L08005548
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08005548:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L08005536
.L08005552:
	mov	r5, ip
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L0800556E
	cmp	r5, #0
	beq	.L0800556A
	adds	r0, r5, #0
	ldr	r1, [sp, #0x40]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0800556A:
	adds	r5, #0x10
	b	.L08005596
.L0800556E:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L08005594
.L08005576:
	cmp	r2, #0
	beq	.L08005586
	adds	r0, r2, #0
	ldr	r1, [sp, #0x40]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08005586:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L08005576
.L08005594:
	adds	r5, r2, #0
.L08005596:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080055A6
.L080055A0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080055A0
.L080055A6:
	cmp	r0, #0
	beq	.L080055AE
	bl	free
.L080055AE:
	ldr	r0, [sp, #0x6c]
	add	r0, sb
	ldr	r1, [sp, #0x6c]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080055BA:
	ldr	r2, [sp, #0x64]
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r2, r2, r3
	str	r2, [sp, #0x64]
	ldr	r4, [sp, #0x68]
	movs	r5, #0xc1
	lsls	r5, r5, #2
	adds	r4, r4, r5
	str	r4, [sp, #0x68]
	adds	r7, #1
	cmp	r7, #7
	bhi	.L080055D6
	b	.L0800547A
.L080055D6:
	movs	r0, #1
	rsbs	r0, r0, #0
	ldr	r4, [pc, #0xe0]
	movs	r2, #0x80
	lsls	r2, r2, #4
	adds	r1, r4, #0
	bl	func_08008EB8
	movs	r7, #0
	movs	r1, #0xaa
.L080055EA:
	movs	r5, #0
	lsls	r0, r7, #6
	adds	r0, r0, r4
.L080055F0:
	strh	r1, [r0]
	adds	r0, #2
	adds	r5, #1
	cmp	r5, #0x1d
	bls	.L080055F0
	adds	r7, #1
	cmp	r7, #0x13
	bls	.L080055EA
	movs	r5, #2
	ldr	r6, [pc, #0xbc]
.L08005604:
	movs	r7, #0
	lsls	r1, r5, #1
	adds	r4, r5, #0
	adds	r4, #0x6a
	adds	r3, r5, #0
	adds	r3, #0x5e
	ldr	r0, [pc, #0xb0]
	adds	r2, r1, r0
.L08005614:
	strh	r3, [r2]
	adds	r0, r1, r6
	strh	r4, [r0]
	adds	r4, #0x18
	adds	r3, #0x18
	adds	r2, #0xc0
	adds	r1, #0xc0
	adds	r7, #1
	cmp	r7, #3
	bls	.L08005614
	adds	r5, #1
	cmp	r5, #0xd
	bls	.L08005604
	movs	r5, #0x10
	ldr	r1, [pc, #0x94]
	mov	r8, r1
	ldr	r2, [pc, #0x88]
	mov	sb, r2
.L08005638:
	movs	r7, #0
	lsls	r1, r5, #1
	adds	r6, r5, #1
	adds	r0, r5, #0
	adds	r0, #0xc
	mov	r3, r8
	adds	r4, r0, r3
	adds	r3, r5, r3
	ldr	r5, [pc, #0x78]
	adds	r2, r1, r5
.L0800564C:
	strh	r3, [r2]
	mov	r5, sb
	adds	r0, r1, r5
	strh	r4, [r0]
	adds	r4, #0x18
	adds	r3, #0x18
	adds	r2, #0xc0
	adds	r1, #0xc0
	adds	r7, #1
	cmp	r7, #3
	bls	.L0800564C
	adds	r5, r6, #0
	cmp	r5, #0x1b
	bls	.L08005638
	ldr	r0, [pc, #0x60]
	add	r0, sl
	ldr	r0, [r0]
	mov	sb, r0
	mov	r0, sl
	bl	sub_080088E4
	mov	r8, r0
	mov	r0, sl
	bl	sub_08008928
	adds	r6, r0, #0
	mov	r0, sl
	bl	sub_08008920
	adds	r5, r0, #0
	mov	r0, sl
	bl	sub_08008948
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_0800894C
	ldr	r1, [pc, #0x38]
	add	r1, sl
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050D3C
	add	sp, #0x70
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0600C000
	.word	0x0600C080
	.word	0x0600C040
	.word	0x0000FFF0
	.word	0x0000182C
	.word	0x00001830
	.size func_08005278, .-func_08005278

@ ============================================================
@ func_08005800   stan 0x08005800   ours 0x080056D4 (rom 0x0056D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08005800
	.type func_08005800, %function
func_08005800:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	ldr	r0, [pc, #0x5c]
	adds	r4, r7, r0
	ldr	r0, [r4]
	bl	sub_08050AC0
	adds	r6, r0, #0
	ldr	r4, [r4]
	mov	sb, r4
	adds	r0, r7, #0
	bl	sub_080088E4
	mov	r8, r0
	adds	r0, r7, #0
	bl	sub_08008928
	mov	sl, r0
	adds	r0, r7, #0
	bl	sub_08008920
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	sub_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_0800894C
	ldr	r2, [pc, #0x28]
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	mov	r2, sl
	adds	r3, r5, #0
	bl	func_08050D3C
	cmp	r0, #6
	bls	.L08005734
	b	.L08005848
.L08005734:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000182C
	.word	0x00001830
	.word	0x0800574C
	.word	0x08005768
	.word	0x08005848
	.word	0x08005848
	.word	0x08005794
	.word	0x08005848
	.word	0x08005848
	.word	0x08005848
	.word	0x18784907
	.word	0x28007800
	.word	0x4A06D003
	.word	0x200118B9
	.word	0x49057008
	.word	0x68001878
	.word	0xF9B2F04B
	.word	0x0000E060
	.word	0x00001875
	.word	0x00001874
	.word	0x0000182C
	.word	0xDC042E05
	.word	0xDA552E04
	.word	0xD00B2E01
	.word	0x2E06E001
	.word	0x4A03D01E
	.word	0x680018B8
	.word	0xF9A8F04B
	.word	0x0000E04A
	.word	0x0000182C
	.word	0x18784906
	.word	0x49066800
	.word	0x4B074A06
	.word	0x94002400
	.word	0x94029401
	.word	0xF9F6F04B
	.word	0x0000E03A
	.word	0x0000182C
	.word	0x080E7E04
	.word	0x080E7E14
	.word	0x080E7E1C
	.word	0x18B84A05
	.word	0xF04B6800
	.word	0x2806F9C7
	.word	0x0080D82A
	.word	0x18404902
	.word	0x46876800
	.word	0x0000182C
	.word	0x08005804
	.word	0x08005848
	.word	0x08005820
	.word	0x08005838
	.word	0x08005848
	.word	0x08005848
	.word	0x08005848
	.word	0x08005848
	.word	0x18784903
	.word	0x70012101
	.word	0x18B84A02
	.word	0xE00B7001
	.word	0x00001875
	.word	0x00001876
	.word	0x18394807
	.word	0x20012200
	.word	0x49067008
	.word	0x70021878
.L08005848:
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001875
	.word	0x00001876
	.size func_08005800, .-func_08005800

@ ============================================================
@ func_0800598C   stan 0x0800598C   ours 0x08005860 (rom 0x005860)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800598C
	.type func_0800598C, %function
func_0800598C:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r6, r1, #0
	mov	r8, r2
	mov	sb, r3
	ldr	r5, [sp, #0x1c]
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r0, [pc, #0x24]
	bl	sub_080005D4
	str	r5, [sp]
	adds	r1, r6, #0
	mov	r2, r8
	mov	r3, sb
	bl	func_08004EFC
	str	r0, [r4, #4]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E4EE4
	.word	0x00001878
	.size func_0800598C, .-func_0800598C

@ ============================================================
@ func_080059D0   stan 0x080059D0   ours 0x080058A4 (rom 0x0058A4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080059D0
	.type func_080059D0, %function
func_080059D0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080058C0
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080058C0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4EE4
	.size func_080059D0, .-func_080059D0

@ ============================================================
@ func_08005A00   stan 0x08005A00   ours 0x080058D4 (rom 0x0058D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08005A00
	.type func_08005A00, %function
func_08005A00:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_080050F8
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
	beq	.L08005904
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08005904:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08005A00, .-func_08005A00

@ ============================================================
@ func_08005A3C   stan 0x08005A3C   ours 0x08005910 (rom 0x005910)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08005A3C
	.type func_08005A3C, %function
func_08005A3C:
	ldr	r0, [r0, #4]
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	bx	lr
	movs	r0, r0
	.word	0x00001876
	.word	0x18404901
	.word	0x47707800
	.word	0x00001876
	.size func_08005A3C, .-func_08005A3C

@ ============================================================
@ func_08005A58   stan 0x08005A58   ours 0x0800592C (rom 0x00592C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08005A58
	.type func_08005A58, %function
func_08005A58:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x14
	adds	r5, r0, #0
	mov	r8, r1
	adds	r7, r2, #0
	bl	func_08008444
	ldr	r0, [pc, #0xb0]
	str	r0, [r5, #4]
	movs	r0, #7
	add	r6, sp, #0x10
	movs	r1, #1
	rsbs	r1, r1, #0
.L0800594A:
	subs	r0, #1
	cmp	r0, r1
	bne	.L0800594A
	ldr	r1, [pc, #0xa0]
	adds	r0, r5, r1
	movs	r1, #1
	bl	func_08008B54
	ldr	r2, [pc, #0x9c]
	adds	r0, r5, r2
	movs	r1, #2
	bl	func_08008B54
	movs	r0, #4
	bl	sub_080005D4
	adds	r4, r0, #0
	add	r0, sp, #0xc
	bl	sub_08008364
	adds	r0, r6, #0
	bl	sub_08007714
	movs	r0, #0
	str	r0, [sp]
	add	r3, sp, #0xc
	str	r3, [sp, #4]
	str	r6, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0xf
	movs	r3, #4
	bl	func_08050CC0
	ldr	r4, [pc, #0x6c]
	adds	r1, r5, r4
	str	r0, [r1]
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_08007714
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_08008364
	ldr	r6, [pc, #0x58]
	adds	r0, r5, r6
	mov	r1, r8
	str	r1, [r0]
	ldr	r3, [pc, #0x54]
	adds	r2, r5, r3
	adds	r1, r2, #0
	ldr	r0, [pc, #0x54]
	ldm	r0!, {r3, r4, r6}
	stm	r1!, {r3, r4, r6}
	ldrb	r0, [r0]
	strb	r0, [r1]
	cmp	r7, #0
	beq	.L080059E0
	movs	r3, #0
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.L080059E0
	adds	r4, r2, #0
	adds	r2, r7, #0
.L080059CC:
	adds	r1, r4, r3
	ldrb	r0, [r2]
	strb	r0, [r1]
	adds	r2, #1
	adds	r3, #1
	cmp	r3, #0xc
	bgt	.L080059E0
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L080059CC
.L080059E0:
	adds	r0, r5, #0
	add	sp, #0x14
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E4EF4
	.word	0x00004530
	.word	0x00004534
	.word	0x00004538
	.word	0x0000453C
	.word	0x0000455C
	.word	0x080E805C
	.size func_08005A58, .-func_08005A58

@ ============================================================
@ func_08005B38   stan 0x08005B38   ours 0x08005A0C (rom 0x005A0C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08005B38
	.type func_08005B38, %function
func_08005B38:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08005A26
	movs	r1, #3
	bl	func_08050D0C
.L08005A26:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080086BC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4EF4
	.word	0x00004538
	.size func_08005B38, .-func_08005B38

@ ============================================================
@ func_08005B68   stan 0x08005B68   ours 0x08005A3C (rom 0x005A3C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08005B68
	.type func_08005B68, %function
func_08005B68:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x28
	adds	r7, r0, #0
	adds	r6, r1, #0
	adds	r0, r6, #0
	bl	func_08008724
	mov	r0, sp
	bl	func_08007874
	movs	r5, #0
	str	r5, [sp, #4]
	mov	r0, sp
	movs	r1, #0
	bl	func_08007C28
	mov	r0, sp
	movs	r1, #3
	bl	func_08007B54
	adds	r1, r0, #0
	str	r1, [sp, #4]
	mov	r0, sp
	bl	func_08007D4C
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08005CDC
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	sub_08006078
	adds	r0, r6, #0
	bl	func_08006334
	adds	r0, r6, #0
	bl	func_0800637C
	adds	r0, r6, #0
	bl	sub_08008920
	add	r1, sp, #8
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	adds	r0, r6, #0
	bl	sub_08008920
	adds	r1, r0, #0
	add	r4, sp, #0xc
	str	r5, [sp, #0xc]
	str	r5, [r4, #4]
	ldr	r0, [pc, #0x44]
	str	r0, [sp, #0x14]
	add	r0, sp, #0x18
	bl	func_08009300
	ldr	r1, [pc, #0x40]
	add	r0, sp, #0x18
	movs	r2, #1
	movs	r3, #1
	bl	func_0800934C
	adds	r0, r6, #0
	bl	sub_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	sub_080D30CC
	ldr	r0, [sp, #0xc]
	rsbs	r1, r0, #0
	orrs	r1, r0
	mov	r8, r4
	add	r5, sp, #0x1c
	add	r4, sp, #0x20
	cmp	r1, #0
	bge	.L08005B2C
.L08005AE2:
	adds	r0, r6, #0
	bl	func_080087C8
	ldr	r0, [sp, #0xc]
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	blt	.L08005AE2
	b	.L08005B2C
	.word	0x080E4FC0
	.word	0x00000889
.L08005AFC:
	adds	r0, r6, #0
	bl	func_080088B8
	adds	r0, r6, #0
	bl	func_08006CDC
	adds	r0, r6, #0
	bl	func_080068CC
	adds	r0, r6, #0
	bl	func_0800637C
	adds	r0, r6, #0
	bl	func_080064E8
	adds	r0, r6, #0
	bl	func_08006858
	adds	r0, r6, #0
	bl	func_08006ED8
	adds	r0, r6, #0
	bl	func_080087C8
.L08005B2C:
	ldr	r1, [pc, #0x24]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08005AFC
	ldr	r1, [pc, #0x20]
	add	r0, sp, #0x18
	movs	r2, #1
	movs	r3, #1
	bl	func_08009378
	adds	r0, r6, #0
	bl	sub_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	mov	r1, r8
	bl	sub_080D30CC
	b	.L08005B62
	.word	0x00004576
	.word	0x00000889
.L08005B5C:
	adds	r0, r6, #0
	bl	func_080087C8
.L08005B62:
	ldr	r1, [sp, #0xc]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08005B5C
	movs	r0, #0
	str	r0, [sp, #0x1c]
	str	r5, [sp, #0x20]
	str	r0, [r4, #4]
	str	r0, [r5]
	str	r0, [r7]
	ldr	r1, [sp, #0x1c]
	cmp	r1, #0
	beq	.L08005B8A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08005B8A:
	mov	r0, r8
	movs	r1, #2
	bl	func_080094B8
	ldr	r1, [sp, #4]
	mov	r0, sp
	bl	func_08007C28
	mov	r0, sp
	movs	r1, #2
	bl	func_080079E8
	adds	r0, r7, #0
	add	sp, #0x28
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08005B68, .-func_08005B68

@ ============================================================
@ func_08005CDC   stan 0x08005CDC   ours 0x08005BB0 (rom 0x005BB0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08005CDC
	.type func_08005CDC, %function
func_08005CDC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x54
	mov	sl, r0
	ldr	r0, [pc, #0x1dc]
	ldr	r0, [r0]
	ldr	r1, [pc, #0x1dc]
	ldr	r2, [pc, #0x1dc]
	ldr	r2, [r2]
	bl	func_08008E64
	ldr	r0, [pc, #0x1d8]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E64
	mov	r0, sl
	bl	sub_08008920
	add	r1, sp, #0xc
	movs	r3, #0xba
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r4, #0
	strh	r2, [r0]
	mov	r0, sl
	bl	sub_08008920
	add	r2, sp, #0xc
	ldr	r5, [pc, #0x1b4]
	adds	r1, r5, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	mov	r0, sl
	bl	sub_08008920
	add	r2, sp, #0xc
	ldr	r7, [pc, #0x1a8]
	adds	r1, r7, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	ldr	r0, [pc, #0x1a4]
	movs	r1, #0x14
	str	r1, [sp]
	movs	r1, #0x96
	lsls	r1, r1, #2
	str	r1, [sp, #4]
	str	r4, [sp, #8]
	movs	r1, #0
	movs	r2, #0
	movs	r3, #0x1e
	bl	func_08051320
	movs	r0, #1
	rsbs	r0, r0, #0
	ldr	r4, [pc, #0x18c]
	movs	r2, #0x80
	lsls	r2, r2, #4
	adds	r1, r4, #0
	bl	func_08008EB8
	movs	r1, #0
	add	r0, sp, #0x20
	mov	r8, r0
	add	r2, sp, #0x24
	mov	sb, r2
	mov	r3, sp
	adds	r3, #0x10
	str	r3, [sp, #0x44]
	mov	r5, sp
	adds	r5, #0x30
	str	r5, [sp, #0x48]
	mov	r7, sl
	adds	r7, #0xc
	ldr	r0, [pc, #0x168]
	add	r0, sl
	str	r0, [sp, #0x40]
	movs	r2, #0xd1
	lsls	r2, r2, #1
	adds	r6, r2, #0
.L08005C5C:
	movs	r3, #0
	lsls	r2, r1, #6
	adds	r5, r1, #1
	adds	r0, r2, r4
.L08005C64:
	strh	r6, [r0]
	adds	r0, #2
	adds	r3, #1
	cmp	r3, #0x1d
	bls	.L08005C64
	adds	r1, r5, #0
	cmp	r1, #0x13
	bls	.L08005C5C
	movs	r3, #0xa
	ldr	r2, [pc, #0x148]
	ldr	r1, [pc, #0x148]
.L08005C7A:
	strh	r3, [r1]
	adds	r0, r3, #0
	adds	r0, #0x1e
	strh	r0, [r2]
	adds	r2, #2
	adds	r1, #2
	adds	r3, #1
	cmp	r3, #0xf
	bls	.L08005C7A
	movs	r3, #3
	movs	r4, #0xd2
	lsls	r4, r4, #1
	adds	r5, r4, #0
	movs	r0, #0xe1
	lsls	r0, r0, #1
	adds	r4, r0, #0
	ldr	r2, [pc, #0x12c]
	ldr	r1, [pc, #0x12c]
.L08005C9E:
	adds	r0, r3, r5
	strh	r0, [r1]
	adds	r0, r3, r4
	strh	r0, [r2]
	adds	r2, #2
	adds	r1, #2
	adds	r3, #1
	cmp	r3, #0x1a
	bls	.L08005C9E
	movs	r1, #4
	ldr	r4, [pc, #0x104]
.L08005CB4:
	movs	r3, #0
	lsls	r2, r1, #6
	adds	r5, r1, #1
	subs	r1, #2
	lsls	r0, r1, #4
	subs	r0, r0, r1
	lsls	r1, r0, #1
	adds	r2, r2, r4
.L08005CC4:
	adds	r0, r1, r3
	strh	r0, [r2]
	adds	r2, #2
	adds	r3, #1
	cmp	r3, #0x1d
	bls	.L08005CC4
	adds	r1, r5, #0
	cmp	r1, #0xf
	bls	.L08005CB4
	movs	r3, #0x12
	movs	r1, #0xf0
	lsls	r1, r1, #1
	adds	r5, r1, #0
	movs	r2, #0xff
	lsls	r2, r2, #1
	adds	r4, r2, #0
	ldr	r2, [pc, #0xe8]
	ldr	r1, [pc, #0xec]
.L08005CE8:
	adds	r0, r3, r5
	strh	r0, [r1]
	adds	r0, r3, r4
	strh	r0, [r2]
	adds	r2, #2
	adds	r1, #2
	adds	r3, #1
	cmp	r3, #0x1d
	bls	.L08005CE8
	ldr	r0, [pc, #0xdc]
	add	r0, sl
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08005D26
	movs	r3, #4
	movs	r4, #0x86
	lsls	r4, r4, #2
	adds	r5, r4, #0
	ldr	r0, [pc, #0xcc]
	adds	r4, r0, #0
	ldr	r2, [pc, #0xcc]
	ldr	r1, [pc, #0xd0]
.L08005D14:
	adds	r0, r3, r5
	strh	r0, [r1]
	adds	r0, r3, r4
	strh	r0, [r2]
	adds	r2, #2
	adds	r1, #2
	adds	r3, #1
	cmp	r3, #9
	bls	.L08005D14
.L08005D26:
	ldr	r1, [pc, #0xc0]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EB8
	movs	r4, #0x1e
	movs	r5, #2
	add	r0, sp, #0x20
	strh	r4, [r0]
	mov	r1, r8
	strh	r5, [r1, #2]
	ldr	r0, [sp, #0x20]
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_0804E7A0
	ldr	r1, [pc, #0xa4]
	add	r0, sp, #0x24
	strh	r4, [r0]
	mov	r2, sb
	strh	r5, [r2, #2]
	ldr	r0, [sp, #0x24]
	str	r1, [sp]
	adds	r1, r7, #0
	movs	r2, #0x50
	movs	r3, #0
	bl	func_0804E8F0
	mov	r0, sl
	bl	sub_08008918
	movs	r3, #0xf0
	lsls	r3, r3, #3
	adds	r6, r0, #0
	add	r0, sp, #0x10
	adds	r1, r7, #0
	movs	r2, #0xc0
	lsls	r2, r2, #0x13
	bl	func_08008F0C
	ldr	r3, [sp, #0x44]
	mov	r8, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08005DF0
	cmp	r1, #0
	beq	.L08005D92
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08005D92:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08005EB4
	.word	0x97CC0000
	.word	0x4B00080F
	.word	0x97D00600
	.word	0x97D4080F
	.word	0x1841080F
	.word	0x1F020000
	.word	0xF8000000
	.word	0xC0000600
	.word	0x43B00600
	.word	0xC0940000
	.word	0xC0540600
	.word	0xC4860600
	.word	0xC4460600
	.word	0xC0A40600
	.word	0xC0640600
	.word	0x453C0600
	.word	0x021E0000
	.word	0xC0880000
	.word	0xC0480600
	.word	0xC0000600
	.word	0x806C06FF
	.byte	0x0E
	.byte	0x08
.L08005DF0:
	str	r1, [sp, #0x4c]
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r1, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L08005E08
	adds	r0, r1, #0
.L08005E08:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08005E26
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L08005E2A
	mov	r0, sb
	bl	func_080D3BC0
	b	.L08005E2A
.L08005E26:
	movs	r0, #0
	mov	sb, r0
.L08005E2A:
	adds	r5, r0, #0
	str	r5, [sp, #0x50]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x4c]
	cmp	r2, r4
	beq	.L08005E52
.L08005E38:
	cmp	r3, #0
	beq	.L08005E48
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08005E48:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x4c]
	cmp	r2, r5
	bne	.L08005E38
.L08005E52:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L08005E6E
	cmp	r5, #0
	beq	.L08005E6A
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08005E6A:
	adds	r5, #0x10
	b	.L08005E90
.L08005E6E:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08005E8E
.L08005E76:
	cmp	r2, #0
	beq	.L08005E86
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08005E86:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08005E76
.L08005E8E:
	adds	r5, r2, #0
.L08005E90:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08005EA0
.L08005E9A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08005E9A
.L08005EA0:
	cmp	r0, #0
	beq	.L08005EA8
	bl	free
.L08005EA8:
	ldr	r0, [sp, #0x50]
	add	r0, sb
	ldr	r1, [sp, #0x50]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08005EB4:
	ldr	r1, [pc, #0x90]
	add	r1, sl
	movs	r0, #0
	str	r0, [r1]
	ldr	r0, [pc, #0x8c]
	add	r0, sl
	movs	r2, #1
	mov	r8, r2
	mov	r3, r8
	strb	r3, [r0]
	mov	r0, sl
	bl	func_080064E8
	movs	r5, #6
	movs	r6, #2
	add	r0, sp, #0x30
	strh	r5, [r0]
	ldr	r4, [sp, #0x48]
	strh	r6, [r4, #2]
	ldr	r0, [sp, #0x30]
	ldr	r4, [sp, #0x40]
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E7A0
	ldr	r0, [pc, #0x68]
	add	r0, sl
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L08005F04
	add	r0, sp, #0x34
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x34]
	str	r1, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E8F0
.L08005F04:
	mov	r0, sl
	bl	sub_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #1
	adds	r6, r0, #0
	movs	r2, #0xf0
	lsls	r2, r2, #3
	lsls	r2, r2, #3
	ldr	r5, [pc, #0x3c]
	adds	r2, r2, r5
	add	r0, sp, #0xc
	ldr	r1, [sp, #0x40]
	bl	func_08008F0C
	add	r7, sp, #0xc
	mov	sb, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08005F58
	cmp	r1, #0
	beq	.L08005F3E
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08005F3E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0800601A
	.word	0x45400000
	.word	0x45770000
	.word	0x453C0000
	.word	0x07800000
	.byte	0x00
	.byte	0x06
.L08005F58:
	str	r1, [sp, #0x4c]
	mov	r5, r8
	str	r5, [sp, #0x3c]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x38]
	add	r1, sp, #0x3c
	add	r0, sp, #0x38
	cmp	r4, #1
	bhs	.L08005F72
	adds	r0, r1, #0
.L08005F72:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08005F90
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	r8, r4
	cmp	r0, #0
	bne	.L08005F94
	mov	r0, r8
	bl	func_080D3BC0
	b	.L08005F94
.L08005F90:
	movs	r0, #0
	mov	r8, r0
.L08005F94:
	adds	r5, r0, #0
	str	r5, [sp, #0x50]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L08005FB2
.L08005F9E:
	cmp	r3, #0
	beq	.L08005FAE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08005FAE:
	adds	r2, #0x10
	adds	r3, #0x10
.L08005FB2:
	ldr	r0, [sp, #0x4c]
	cmp	r2, r0
	bne	.L08005F9E
	adds	r5, r3, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L08005FD4
	cmp	r5, #0
	beq	.L08005FD0
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08005FD0:
	adds	r5, #0x10
	b	.L08005FF6
.L08005FD4:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08005FF4
.L08005FDC:
	cmp	r2, #0
	beq	.L08005FEC
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08005FEC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08005FDC
.L08005FF4:
	adds	r5, r2, #0
.L08005FF6:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08006006
.L08006000:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08006000
.L08006006:
	cmp	r0, #0
	beq	.L0800600E
	bl	free
.L0800600E:
	ldr	r0, [sp, #0x50]
	add	r0, r8
	ldr	r7, [sp, #0x50]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0800601A:
	ldr	r0, [pc, #0x54]
	add	r0, sl
	ldr	r0, [r0]
	mov	sb, r0
	mov	r0, sl
	bl	sub_080088E4
	mov	r8, r0
	mov	r0, sl
	bl	sub_08008928
	adds	r6, r0, #0
	mov	r0, sl
	bl	sub_08008920
	adds	r5, r0, #0
	mov	r0, sl
	bl	sub_08008948
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_0800894C
	ldr	r1, [pc, #0x28]
	add	r1, sl
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050D3C
	add	sp, #0x54
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00004538
	.word	0x00004530
	.size func_08005CDC, .-func_08005CDC

@ ============================================================
@ sub_08006078   no stan match   ours 0x08006078 (rom 0x006078)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08006078
	.type sub_08006078, %function
sub_08006078:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r7, r0, #0
	mov	r8, r1
	ldr	r0, [pc, #0x13c]
	adds	r1, r7, r0
	movs	r0, #0
	movs	r2, #8
	bl	func_08008EB8
	ldr	r2, [pc, #0x134]
	adds	r1, r7, r2
	movs	r0, #0
	movs	r2, #8
	bl	func_08008EB8
	ldr	r5, [pc, #0x12c]
	adds	r3, r7, r5
	ldrb	r2, [r3]
	movs	r1, #0x3f
	adds	r0, r1, #0
	ands	r0, r2
	movs	r6, #0x40
	orrs	r0, r6
	strb	r0, [r3]
	ldr	r0, [pc, #0x11c]
	adds	r2, r7, r0
	ldrb	r0, [r2]
	ands	r1, r0
	orrs	r1, r6
	strb	r1, [r2]
	ldr	r2, [pc, #0x114]
	adds	r3, r7, r2
	ldrb	r2, [r3]
	movs	r1, #0xd
	rsbs	r1, r1, #0
	adds	r0, r1, #0
	ands	r0, r2
	movs	r4, #4
	orrs	r0, r4
	strb	r0, [r3]
	adds	r5, #0xa
	adds	r2, r7, r5
	ldrb	r0, [r2]
	ands	r1, r0
	orrs	r1, r4
	strb	r1, [r2]
	ldr	r0, [pc, #0xf8]
	adds	r4, r7, r0
	ldr	r2, [pc, #0xf8]
	adds	r5, r2, #0
	mov	r2, r8
	ands	r2, r5
	ldrh	r3, [r4]
	ldr	r1, [pc, #0xf4]
	adds	r0, r1, #0
	ands	r0, r3
	orrs	r0, r2
	strh	r0, [r4]
	ldr	r0, [pc, #0xec]
	adds	r3, r7, r0
	ands	r2, r5
	ldrh	r0, [r3]
	ands	r1, r0
	orrs	r1, r2
	strh	r1, [r3]
	ldr	r2, [pc, #0xe4]
	adds	r3, r7, r2
	ldrb	r2, [r3]
	movs	r1, #0xf
	adds	r0, r1, #0
	ands	r0, r2
	orrs	r0, r6
	strb	r0, [r3]
	ldr	r5, [pc, #0xd8]
	adds	r2, r7, r5
	ldrb	r0, [r2]
	ands	r1, r0
	orrs	r1, r6
	strb	r1, [r2]
	movs	r3, #0
	mov	r0, r8
	lsls	r4, r0, #5
	ldr	r2, [pc, #0xc8]
.L08006122:
	lsls	r1, r3, #2
	adds	r1, r4, r1
	ldr	r5, [pc, #0xc8]
	adds	r0, r1, r5
	str	r2, [r0]
	adds	r5, #0x20
	adds	r0, r1, r5
	str	r2, [r0]
	adds	r5, #0x20
	adds	r0, r1, r5
	str	r2, [r0]
	adds	r5, #0x20
	adds	r0, r1, r5
	str	r2, [r0]
	adds	r5, #0x20
	adds	r0, r1, r5
	str	r2, [r0]
	adds	r5, #0x20
	adds	r0, r1, r5
	str	r2, [r0]
	adds	r5, #0x20
	adds	r0, r1, r5
	str	r2, [r0]
	ldr	r0, [pc, #0xa0]
	adds	r1, r1, r0
	str	r2, [r1]
	adds	r0, r3, #1
	lsls	r0, r0, #0x18
	lsrs	r3, r0, #0x18
	cmp	r3, #7
	bls	.L08006122
	ldr	r1, [pc, #0x94]
	ldr	r2, [pc, #0x98]
	adds	r0, r2, #0
	strh	r0, [r1]
	ldr	r5, [pc, #0x94]
	adds	r3, r7, r5
	ldrh	r1, [r3]
	ldr	r2, [pc, #0x94]
	adds	r0, r2, #0
	ands	r0, r1
	movs	r1, #0x90
	orrs	r0, r1
	strh	r0, [r3]
	ldr	r0, [pc, #0x48]
	adds	r1, r7, r0
	movs	r4, #8
	movs	r0, #8
	strb	r0, [r1]
	subs	r5, #0xc
	adds	r1, r7, r5
	ldrh	r0, [r1]
	ands	r2, r0
	strh	r2, [r1]
	ldr	r0, [pc, #0x30]
	adds	r1, r7, r0
	movs	r0, #0x20
	strb	r0, [r1]
	ldr	r2, [pc, #0x50]
	adds	r3, r7, r2
	ldrb	r2, [r3]
	movs	r1, #0xd
	rsbs	r1, r1, #0
	adds	r0, r1, #0
	ands	r0, r2
	orrs	r0, r4
	strb	r0, [r3]
	adds	r5, #3
	adds	r2, r7, r5
	ldrb	r0, [r2]
	ands	r1, r0
	orrs	r1, r4
	strb	r1, [r2]
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00004548
	.word	0x00004554
	.word	0x0000454B
	.word	0x00004557
	.word	0x00004549
	.word	0x0000454C
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x00004558
	.word	0x0000454D
	.word	0x00004559
	.word	0x88888888
	.word	0x06010000
	.word	0x060100E0
	.word	0x05000290
	.word	0x0000027F
	.word	0x00004556
	.word	0xFFFFFE00
	.size sub_08006078, .-sub_08006078

@ ============================================================
@ func_08006334   stan 0x08006334   ours 0x08006208 (rom 0x006208)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08006334
	.type func_08006334, %function
func_08006334:
	ldr	r2, [pc, #0x38]
	adds	r1, r0, r2
	movs	r2, #0
	strb	r2, [r1]
	ldr	r3, [pc, #0x34]
	adds	r1, r0, r3
	strb	r2, [r1]
	subs	r3, #2
	adds	r1, r0, r3
	strb	r2, [r1]
	adds	r3, #1
	adds	r1, r0, r3
	strb	r2, [r1]
	subs	r3, #0x32
	adds	r1, r0, r3
	strb	r2, [r1]
	subs	r3, #1
	adds	r1, r0, r3
	strb	r2, [r1]
	subs	r3, #4
	adds	r1, r0, r3
	str	r2, [r1]
	adds	r3, #0x10
	adds	r1, r0, r3
	strb	r2, [r1]
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	str	r2, [r0]
	bx	lr
	movs	r0, r0
	.word	0x00004579
	.word	0x00004578
	.word	0x0000457C
	.size func_08006334, .-func_08006334

@ ============================================================
@ func_0800637C   stan 0x0800637C   ours 0x08006250 (rom 0x006250)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800637C
	.type func_0800637C, %function
func_0800637C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	adds	r5, r0, #0
	movs	r0, #0xf0
	lsls	r0, r0, #3
	mov	sb, r0
	movs	r1, #0x60
	movs	r2, #0x10
	movs	r3, #0
	add	r0, sp, #0x1c
	movs	r6, #0x1e
	movs	r4, #2
	mov	r8, r4
	strh	r6, [r0]
	mov	r7, r8
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x1c]
	ldr	r7, [pc, #0x68]
	adds	r4, r5, r7
	str	r1, [sp]
	str	r2, [sp, #4]
	str	r3, [sp, #8]
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E7DC
	ldr	r0, [pc, #0x58]
	adds	r1, r5, r0
	add	r0, sp, #0x20
	strh	r6, [r0]
	mov	r2, r8
	strh	r2, [r0, #2]
	ldr	r0, [sp, #0x20]
	str	r1, [sp]
	adds	r1, r4, #0
	movs	r2, #0x90
	movs	r3, #0
	bl	func_0804E8F0
	adds	r0, r5, #0
	bl	sub_08008918
	adds	r6, r0, #0
	mov	r3, sb
	lsls	r2, r3, #3
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0xc
	adds	r1, r4, #0
	bl	func_08008F0C
	add	r4, sp, #0xc
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080062EC
	cmp	r1, #0
	beq	.L080062DC
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080062DC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080063AC
	.word	0x00003C2C
	.word	0x0000455C
.L080062EC:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x28]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x24]
	add	r1, sp, #0x28
	add	r0, sp, #0x24
	cmp	r4, #1
	bhs	.L08006304
	adds	r0, r1, #0
.L08006304:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08006322
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	r8, r4
	cmp	r0, #0
	bne	.L08006326
	mov	r0, r8
	bl	func_080D3BC0
	b	.L08006326
.L08006322:
	movs	r0, #0
	mov	r8, r0
.L08006326:
	adds	r5, r0, #0
	str	r5, [sp, #0x2c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L0800634A
.L08006332:
	cmp	r3, #0
	beq	.L08006342
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08006342:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08006332
.L0800634A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L08006366
	cmp	r5, #0
	beq	.L08006362
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08006362:
	adds	r5, #0x10
	b	.L08006388
.L08006366:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08006386
.L0800636E:
	cmp	r2, #0
	beq	.L0800637E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0800637E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0800636E
.L08006386:
	adds	r5, r2, #0
.L08006388:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08006398
.L08006392:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08006392
.L08006398:
	cmp	r0, #0
	beq	.L080063A0
	bl	free
.L080063A0:
	ldr	r0, [sp, #0x2c]
	add	r0, r8
	ldr	r7, [sp, #0x2c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080063AC:
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0800637C, .-func_0800637C

@ ============================================================
@ func_080064E8   stan 0x080064E8   ours 0x080063BC (rom 0x0063BC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080064E8
	.type func_080064E8, %function
func_080064E8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x5c
	mov	sl, r0
	ldr	r0, [pc, #0xd8]
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080063D6
	b	.L0800671E
.L080063D6:
	movs	r0, #1
	mov	r8, r0
	mov	r1, sp
	adds	r1, #0x14
	str	r1, [sp, #0x40]
	mov	r2, sp
	adds	r2, #0x18
	str	r2, [sp, #0x44]
	mov	r3, sp
	adds	r3, #0x24
	str	r3, [sp, #0x48]
	ldr	r4, [pc, #0xb8]
	add	r4, sl
	str	r4, [sp, #0x50]
	mov	r6, sp
	adds	r6, #4
	str	r6, [sp, #0x3c]
.L080063F8:
	mov	r7, r8
	lsls	r4, r7, #4
	subs	r4, r4, r7
	lsls	r4, r4, #5
	add	r4, r8
	lsls	r4, r4, #2
	mov	r0, sl
	adds	r1, r4, r0
	add	r0, sp, #0x14
	movs	r2, #0x1e
	strh	r2, [r0]
	movs	r6, #2
	ldr	r3, [sp, #0x40]
	strh	r6, [r3, #2]
	ldr	r0, [sp, #0x14]
	adds	r1, #0xc
	movs	r2, #0
	bl	func_0804E7A0
	ldr	r0, [pc, #0x8c]
	add	r0, sl
	ldr	r3, [r0]
	mov	r7, sl
	adds	r1, r4, r7
	mov	r0, r8
	lsls	r2, r0, #5
	subs	r2, r2, r0
	movs	r0, #0xba
	muls	r0, r3, r0
	adds	r2, r2, r0
	ldr	r0, [pc, #0x78]
	adds	r2, r2, r0
	add	r0, sp, #0x18
	movs	r3, #0x1e
	strh	r3, [r0]
	ldr	r7, [sp, #0x44]
	strh	r6, [r7, #2]
	ldr	r0, [sp, #0x18]
	adds	r1, #0xc
	str	r2, [sp]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E8F0
	mov	r0, sl
	bl	sub_08008918
	add	r4, sl
	adds	r4, #0xc
	movs	r1, #0xf0
	lsls	r1, r1, #3
	mov	r2, r8
	muls	r2, r1, r2
	adds	r5, r0, #0
	movs	r3, #0xc0
	lsls	r3, r3, #0x13
	adds	r2, r2, r3
	add	r0, sp, #4
	adds	r1, r4, #0
	movs	r3, #0xf0
	lsls	r3, r3, #3
	bl	func_08008F0C
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080064B4
	cmp	r1, #0
	beq	.L0800648E
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0800648E:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	movs	r0, #1
	add	r8, r0
	movs	r1, #0xf0
	lsls	r1, r1, #3
	lsls	r1, r1, #3
	str	r1, [sp, #0x4c]
	b	.L08006586
	.word	0x45770000
	.word	0x34A80000
	.word	0x45400000
	.word	0x7E0F0000
	.byte	0x0E
	.byte	0x08
.L080064B4:
	str	r1, [sp, #0x54]
	movs	r0, #1
	str	r0, [sp, #0x20]
	ldr	r0, [r5]
	adds	r2, r1, #0
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x1c]
	add	r1, sp, #0x20
	add	r0, sp, #0x1c
	cmp	r4, #1
	bhs	.L080064CE
	adds	r0, r1, #0
.L080064CE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080064EC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L080064F0
	mov	r0, sb
	bl	func_080D3BC0
	b	.L080064F0
.L080064EC:
	movs	r0, #0
	mov	sb, r0
.L080064F0:
	adds	r4, r0, #0
	str	r4, [sp, #0x58]
	ldr	r2, [r5]
	adds	r3, r4, #0
	movs	r4, #1
	add	r8, r4
	movs	r6, #0xf0
	lsls	r6, r6, #3
	lsls	r6, r6, #3
	str	r6, [sp, #0x4c]
	ldr	r7, [sp, #0x54]
	cmp	r2, r7
	beq	.L08006524
.L0800650A:
	cmp	r3, #0
	beq	.L0800651A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0800651A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x54]
	cmp	r2, r0
	bne	.L0800650A
.L08006524:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L08006540
	cmp	r4, #0
	beq	.L0800653C
	adds	r0, r4, #0
	ldr	r1, [sp, #0x3c]
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0800653C:
	adds	r4, #0x10
	b	.L08006562
.L08006540:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L08006560
.L08006548:
	cmp	r2, #0
	beq	.L08006558
	adds	r0, r2, #0
	ldr	r1, [sp, #0x3c]
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08006558:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08006548
.L08006560:
	adds	r4, r2, #0
.L08006562:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08006572
.L0800656C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0800656C
.L08006572:
	cmp	r0, #0
	beq	.L0800657A
	bl	free
.L0800657A:
	ldr	r0, [sp, #0x58]
	add	r0, sb
	ldr	r7, [sp, #0x58]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L08006586:
	mov	r0, r8
	cmp	r0, #6
	bhi	.L0800658E
	b	.L080063F8
.L0800658E:
	movs	r4, #0x1e
	movs	r5, #2
	add	r0, sp, #0x24
	strh	r4, [r0]
	ldr	r1, [sp, #0x48]
	strh	r5, [r1, #2]
	ldr	r0, [sp, #0x24]
	ldr	r1, [sp, #0x50]
	movs	r2, #0
	bl	func_0804E7A0
	ldr	r0, [pc, #0x10]
	add	r0, sl
	ldr	r2, [r0]
	cmp	r2, #1
	beq	.L080065D4
	cmp	r2, #1
	bgt	.L080065BC
	cmp	r2, #0
	beq	.L080065C2
	b	.L08006606
	.word	0x00004540
.L080065BC:
	cmp	r2, #2
	beq	.L080065F0
	b	.L08006606
.L080065C2:
	ldr	r1, [pc, #0xc]
	add	r0, sp, #0x28
	strh	r4, [r0]
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x28]
	b	.L080065DE
	.word	0x80740000
	.byte	0x0E
	.byte	0x08
.L080065D4:
	ldr	r1, [pc, #0x14]
	add	r0, sp, #0x2c
	strh	r4, [r0]
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x2c]
.L080065DE:
	str	r1, [sp]
	ldr	r1, [sp, #0x50]
	movs	r2, #0x18
	movs	r3, #0
	bl	func_0804E8F0
	b	.L08006606
	.word	0x080E8090
.L080065F0:
	ldr	r1, [pc, #0x58]
	add	r0, sp, #0x30
	strh	r4, [r0]
	strh	r2, [r0, #2]
	ldr	r0, [sp, #0x30]
	str	r1, [sp]
	ldr	r1, [sp, #0x50]
	movs	r2, #0x18
	movs	r3, #0
	bl	func_0804E8F0
.L08006606:
	mov	r0, sl
	bl	sub_08008918
	adds	r5, r0, #0
	ldr	r3, [sp, #0x4c]
	movs	r4, #0xf0
	lsls	r4, r4, #3
	subs	r2, r3, r4
	movs	r6, #0xc0
	lsls	r6, r6, #0x13
	adds	r2, r2, r6
	add	r0, sp, #4
	ldr	r1, [sp, #0x50]
	adds	r3, r4, #0
	bl	func_08008F0C
	add	r7, sp, #4
	mov	sb, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08006650
	cmp	r1, #0
	beq	.L08006642
	adds	r0, r1, #0
	add	r1, sp, #4
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08006642:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08006716
	.word	0x80AC0000
	.byte	0x0E
	.byte	0x08
.L08006650:
	str	r1, [sp, #0x54]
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
	bhs	.L0800666A
	adds	r0, r1, #0
.L0800666A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08006688
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	r8, r4
	cmp	r0, #0
	bne	.L0800668C
	mov	r0, r8
	bl	func_080D3BC0
	b	.L0800668C
.L08006688:
	movs	r0, #0
	mov	r8, r0
.L0800668C:
	adds	r4, r0, #0
	str	r4, [sp, #0x58]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r7, [sp, #0x54]
	cmp	r2, r7
	beq	.L080066B4
.L0800669A:
	cmp	r3, #0
	beq	.L080066AA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080066AA:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x54]
	cmp	r2, r0
	bne	.L0800669A
.L080066B4:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x38]
	cmp	r0, #1
	bne	.L080066D0
	cmp	r4, #0
	beq	.L080066CC
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080066CC:
	adds	r4, #0x10
	b	.L080066F2
.L080066D0:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080066F0
.L080066D8:
	cmp	r2, #0
	beq	.L080066E8
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080066E8:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080066D8
.L080066F0:
	adds	r4, r2, #0
.L080066F2:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08006702
.L080066FC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080066FC
.L08006702:
	cmp	r0, #0
	beq	.L0800670A
	bl	free
.L0800670A:
	ldr	r0, [sp, #0x58]
	add	r0, r8
	ldr	r7, [sp, #0x58]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L08006716:
	ldr	r1, [pc, #0x18]
	add	r1, sl
	movs	r0, #0
	strb	r0, [r1]
.L0800671E:
	add	sp, #0x5c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00004577
	.size func_080064E8, .-func_080064E8

@ ============================================================
@ func_08006858   stan 0x08006858   ours 0x08006734 (rom 0x006734)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08006858
	.type func_08006858, %function
func_08006858:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x5c]
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L0800676A
	adds	r0, r4, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r5, [pc, #0x50]
	adds	r1, r4, r5
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L0800676A
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r1, [r1]
	str	r1, [r0]
	adds	r5, #4
	adds	r1, r4, r5
	ldrh	r1, [r1]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L0800676A:
	adds	r0, r4, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [pc, #0x2c]
	adds	r1, r4, r0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L08006792
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r1, [r1]
	str	r1, [r0]
	ldr	r5, [pc, #0x1c]
	adds	r1, r4, r5
	ldrh	r1, [r1]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L08006792:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000457C
	.word	0x00004548
	.word	0x00004554
	.word	0x00004558
	.size func_08006858, .-func_08006858

@ ============================================================
@ func_080068CC   stan 0x080068CC   ours 0x080067A8 (rom 0x0067A8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080068CC
	.type func_080068CC, %function
func_080068CC:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x78]
	adds	r0, r4, r1
	ldrb	r1, [r0]
	lsls	r1, r1, #4
	adds	r1, #0x90
	ldr	r2, [pc, #0x74]
	adds	r3, r4, r2
	ldr	r0, [pc, #0x74]
	adds	r7, r0, #0
	ands	r1, r7
	ldrh	r2, [r3]
	ldr	r6, [pc, #0x70]
	adds	r0, r6, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	ldr	r2, [pc, #0x68]
	adds	r1, r4, r2
	movs	r0, #8
	strb	r0, [r1]
	ldr	r0, [pc, #0x64]
	adds	r5, r4, r0
	movs	r0, #0
	ldrsb	r0, [r5, r0]
	cmp	r0, #5
	bgt	.L08006850
	ldr	r1, [pc, #0x5c]
	adds	r0, r4, r1
	movs	r1, #0
	ldrsb	r1, [r0, r1]
	lsls	r1, r1, #4
	subs	r2, #0xa
	adds	r3, r4, r2
	ands	r1, r7
	ldrh	r2, [r3]
	adds	r0, r6, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	movs	r0, #0
	ldrsb	r0, [r5, r0]
	lsls	r0, r0, #4
	adds	r0, #0x20
	ldr	r2, [pc, #0x40]
	adds	r1, r4, r2
	strb	r0, [r1]
	ldr	r0, [pc, #0x3c]
	adds	r3, r4, r0
	ldrb	r1, [r3]
	movs	r2, #0x3f
	adds	r0, r2, #0
	ands	r0, r1
	movs	r1, #0x40
	orrs	r0, r1
	strb	r0, [r3]
	ldr	r0, [pc, #0x30]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	ands	r2, r0
	strb	r2, [r1]
	b	.L080068B0
	.word	0x45500000
	.word	0x45560000
	.word	0x01FF0000
	.word	0xFE000000
	.word	0x4554FFFF
	.word	0x45450000
	.word	0x45440000
	.word	0x45480000
	.word	0x454B0000
	.word	0x45490000
	.byte	0x00
	.byte	0x00
.L08006850:
	movs	r2, #0
	ldr	r1, [pc, #0x64]
	adds	r0, r4, r1
	ldrb	r1, [r0]
	cmp	r1, #4
	bls	.L0800686C
.L0800685C:
	subs	r0, r1, #5
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
	adds	r0, r2, #1
	lsls	r0, r0, #0x18
	lsrs	r2, r0, #0x18
	cmp	r1, #4
	bhi	.L0800685C
.L0800686C:
	lsls	r1, r2, #2
	adds	r1, r1, r2
	lsls	r1, r1, #4
	adds	r1, #0x18
	ldr	r2, [pc, #0x44]
	adds	r3, r4, r2
	ldr	r2, [pc, #0x44]
	adds	r0, r2, #0
	ands	r1, r0
	ldrh	r2, [r3]
	ldr	r0, [pc, #0x40]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	ldr	r0, [pc, #0x3c]
	adds	r1, r4, r0
	movs	r0, #0x88
	strb	r0, [r1]
	ldr	r1, [pc, #0x38]
	adds	r3, r4, r1
	ldrb	r2, [r3]
	movs	r1, #0x3f
	adds	r0, r1, #0
	ands	r0, r2
	movs	r2, #0x80
	orrs	r0, r2
	strb	r0, [r3]
	ldr	r0, [pc, #0x2c]
	adds	r2, r4, r0
	ldrb	r0, [r2]
	ands	r1, r0
	movs	r0, #0x40
	orrs	r1, r0
	strb	r1, [r2]
.L080068B0:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00004544
	.word	0x0000454A
	.word	0x000001FF
	.word	0xFFFFFE00
	.word	0x00004548
	.word	0x0000454B
	.word	0x00004549
	.size func_080068CC, .-func_080068CC

@ ============================================================
@ func_080069F4   stan 0x080069F4   ours 0x080068D4 (rom 0x0068D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080069F4
	.type func_080069F4, %function
func_080069F4:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	bl	sub_080088DC
	adds	r1, r0, #0
	movs	r0, #0x40
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r6, r0, #0x18
	cmp	r6, #0
	beq	.L08006948
	ldr	r1, [pc, #0x4c]
	adds	r0, r4, r1
	movs	r1, #0xcb
	bl	func_08008B6C
	ldr	r2, [pc, #0x44]
	adds	r1, r4, r2
	ldrb	r0, [r1]
	subs	r0, #1
	strb	r0, [r1]
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bge	.L08006908
	movs	r0, #6
	strb	r0, [r1]
.L08006908:
	ldrb	r3, [r1]
	movs	r0, #0
	ldrsb	r0, [r1, r0]
	cmp	r0, #5
	beq	.L08006914
	b	.L08006ABA
.L08006914:
	ldr	r5, [pc, #0x28]
	adds	r0, r4, r5
	ldr	r0, [r0]
	movs	r2, #9
	cmp	r0, #2
	bne	.L08006922
	movs	r2, #0xc
.L08006922:
	ldr	r5, [pc, #0x20]
	adds	r0, r4, r5
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, r2
	bgt	.L08006932
	b	.L08006ABA
.L08006932:
	subs	r0, r3, #1
	strb	r0, [r1]
	b	.L08006ABA
	.word	0x00004534
	.word	0x00004545
	.word	0x00004540
	.word	0x00004544
.L08006948:
	movs	r0, #0x80
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r5, r0, #0x18
	cmp	r5, #0
	beq	.L080069B4
	ldr	r1, [pc, #0x4c]
	adds	r0, r4, r1
	movs	r1, #0xcb
	bl	func_08008B6C
	ldr	r2, [pc, #0x48]
	adds	r1, r4, r2
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #6
	ble	.L08006972
	strb	r6, [r1]
.L08006972:
	ldrb	r3, [r1]
	movs	r0, #0
	ldrsb	r0, [r1, r0]
	cmp	r0, #5
	beq	.L0800697E
	b	.L08006ABA
.L0800697E:
	ldr	r5, [pc, #0x2c]
	adds	r0, r4, r5
	ldr	r0, [r0]
	movs	r2, #9
	cmp	r0, #2
	bne	.L0800698C
	movs	r2, #0xc
.L0800698C:
	ldr	r5, [pc, #0x20]
	adds	r0, r4, r5
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, r2
	bgt	.L0800699C
	b	.L08006ABA
.L0800699C:
	adds	r0, r3, #1
	strb	r0, [r1]
	b	.L08006ABA
	.word	0x45340000
	.word	0x45450000
	.word	0x45400000
	.word	0x45440000
	.byte	0x00
	.byte	0x00
.L080069B4:
	movs	r0, #0x10
	ands	r0, r1
	cmp	r0, #0
	beq	.L08006A30
	ldr	r1, [pc, #0x24]
	adds	r0, r4, r1
	movs	r1, #0xcb
	bl	func_08008B6C
	ldr	r2, [pc, #0x20]
	adds	r3, r4, r2
	movs	r0, #0
	ldrsb	r0, [r3, r0]
	cmp	r0, #6
	bne	.L080069F0
	ldr	r3, [pc, #0x18]
	adds	r1, r4, r3
	movs	r0, #0
	ldrsb	r0, [r1, r0]
	cmp	r0, #4
	ble	.L08006A70
	cmp	r0, #9
	bgt	.L08006A76
	b	.L08006A5A
	.word	0x00004534
	.word	0x00004545
	.word	0x00004544
.L080069F0:
	ldr	r0, [pc, #0x28]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	adds	r2, r0, #1
	strb	r2, [r1]
	movs	r0, #0
	ldrsb	r0, [r3, r0]
	cmp	r0, #5
	bne	.L08006A24
	ldr	r2, [pc, #0x1c]
	adds	r0, r4, r2
	ldr	r0, [r0]
	movs	r2, #9
	cmp	r0, #2
	bne	.L08006A10
	movs	r2, #0xc
.L08006A10:
	movs	r0, #0
	ldrsb	r0, [r1, r0]
	cmp	r0, r2
	ble	.L08006ABA
	strb	r5, [r1]
	b	.L08006ABA
	.word	0x00004544
	.word	0x00004540
.L08006A24:
	lsls	r0, r2, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #0xe
	ble	.L08006ABA
	strb	r5, [r1]
	b	.L08006ABA
.L08006A30:
	movs	r0, #0x20
	ands	r0, r1
	cmp	r0, #0
	beq	.L08006ABA
	ldr	r3, [pc, #0x24]
	adds	r0, r4, r3
	movs	r1, #0xcb
	bl	func_08008B6C
	ldr	r5, [pc, #0x20]
	adds	r3, r4, r5
	movs	r0, #0
	ldrsb	r0, [r3, r0]
	cmp	r0, #6
	bne	.L08006A7C
	ldr	r0, [pc, #0x18]
	adds	r1, r4, r0
	movs	r0, #0
	ldrsb	r0, [r1, r0]
	cmp	r0, #4
	bgt	.L08006A6C
.L08006A5A:
	movs	r0, #0xc
	strb	r0, [r1]
	b	.L08006ABA
	.word	0x00004534
	.word	0x00004545
	.word	0x00004544
.L08006A6C:
	cmp	r0, #9
	ble	.L08006A76
.L08006A70:
	movs	r0, #7
	strb	r0, [r1]
	b	.L08006ABA
.L08006A76:
	movs	r0, #2
	strb	r0, [r1]
	b	.L08006ABA
.L08006A7C:
	ldr	r1, [pc, #0x28]
	adds	r2, r4, r1
	ldrb	r0, [r2]
	subs	r1, r0, #1
	strb	r1, [r2]
	movs	r0, #0
	ldrsb	r0, [r3, r0]
	cmp	r0, #5
	bne	.L08006AB0
	ldr	r3, [pc, #0x1c]
	adds	r0, r4, r3
	ldr	r0, [r0]
	movs	r3, #9
	cmp	r0, #2
	bne	.L08006A9C
	movs	r3, #0xc
.L08006A9C:
	lsls	r0, r1, #0x18
	cmp	r0, #0
	bge	.L08006ABA
	strb	r3, [r2]
	b	.L08006ABA
	.word	0x45440000
	.word	0x45400000
	.byte	0x00
	.byte	0x00
.L08006AB0:
	lsls	r0, r1, #0x18
	cmp	r0, #0
	bge	.L08006ABA
	movs	r0, #0xe
	strb	r0, [r2]
.L08006ABA:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x4647B5F0
	.word	0xB081B480
	.word	0x466D1C07
	.word	0x4680481C
	.word	0x187E491C
	.word	0x56712100
	.word	0x4A1B0049
	.word	0x220018BC
	.word	0x015056A2
	.word	0x18091A80
	.word	0x18B84A18
	.word	0x20BA6802
	.word	0x43431C13
	.word	0x444118C9
	.word	0x70287808
	.word	0x56712100
	.word	0x22000049
	.word	0x015056A2
	.word	0x30011A80
	.word	0x18C91809
	.word	0x780C4441
	.word	0x480E706C
	.word	0x7835183E
	.word	0x490D006B
	.word	0x18D0187A
	.word	0x78004669
	.word	0x42887809
	.word	0x1C58D114
	.word	0x78001810
	.word	0xD10F42A0
	.word	0x70301C68
	.word	0x0000E020
	.word	0x080E7E2E
	.word	0x00004544
	.word	0x00004545
	.word	0x00004540
	.word	0x00004550
	.word	0x0000455C
	.word	0x18BB4A14
	.word	0x00407818
	.word	0x187A4913
	.word	0x46691810
	.word	0x70017809
	.word	0x00407818
	.word	0x18123001
	.word	0x78404668
	.word	0x78187010
	.word	0x70183001
	.word	0x183A480A
	.word	0x28057810
	.word	0x480AD909
	.word	0x200C1839
	.word	0x48097008
	.word	0x20061839
	.word	0x20057008
	.word	0xB0017010
	.word	0x4698BC08
	.word	0xBC01BCF0
	.word	0x00004700
	.word	0x00004550
	.word	0x0000455C
	.word	0x00004544
	.word	0x00004545
	.size func_080069F4, .-func_080069F4

@ ============================================================
@ func_08006C28   stan 0x08006C28   ours 0x08006BBC (rom 0x006BBC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08006C28
	.type func_08006C28, %function
func_08006C28:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	lsls	r1, r1, #0x19
	lsrs	r3, r1, #0x18
	cmp	r3, #9
	bhi	.L08006BEA
	ldr	r0, [pc, #0x34]
	adds	r4, r5, r0
.L08006BCC:
	adds	r1, r4, r3
	adds	r2, r3, #2
	adds	r0, r4, r2
	ldrb	r0, [r0]
	strb	r0, [r1]
	adds	r1, r3, #1
	adds	r1, r4, r1
	adds	r0, r3, #3
	adds	r0, r4, r0
	ldrb	r0, [r0]
	strb	r0, [r1]
	lsls	r2, r2, #0x18
	lsrs	r3, r2, #0x18
	cmp	r3, #9
	bls	.L08006BCC
.L08006BEA:
	ldr	r0, [pc, #0x18]
	adds	r1, r5, r0
	movs	r0, #0x81
	strb	r0, [r1]
	ldr	r0, [pc, #0x14]
	adds	r1, r5, r0
	movs	r0, #0x51
	strb	r0, [r1]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000455C
	.word	0x00004566
	.word	0x00004567
	.size func_08006C28, .-func_08006C28

@ ============================================================
@ func_08006C60   stan 0x08006C60   ours 0x08006C0C (rom 0x006C0C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08006C60
	.type func_08006C60, %function
func_08006C60:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	movs	r6, #0
	movs	r5, #0
	ldr	r0, [pc, #0x2c]
	adds	r4, r7, r0
	subs	r0, #0xd
	adds	r1, r7, r0
	adds	r0, r4, #0
	bl	strcpy
	movs	r2, #0
	ldr	r1, [pc, #0x20]
	mov	ip, r1
	ldr	r3, [pc, #0x20]
.L08006C2A:
	adds	r0, r4, r2
	ldrb	r1, [r0]
	lsls	r1, r1, #8
	adds	r0, r2, #1
	adds	r0, r4, r0
	ldrb	r0, [r0]
	orrs	r0, r1
	cmp	r0, ip
	bne	.L08006C50
	adds	r5, #1
	adds	r0, r2, #2
	b	.L08006C5A
	.word	0x45690000
	.word	0x81510000
	.word	0x81400000
	.byte	0x00
	.byte	0x00
.L08006C50:
	cmp	r0, r3
	bne	.L08006C56
	adds	r5, #1
.L08006C56:
	adds	r6, r2, #2
	adds	r0, r6, #0
.L08006C5A:
	adds	r2, r0, #0
	cmp	r2, #0xb
	ble	.L08006C2A
	cmp	r5, #6
	bne	.L08006C68
	movs	r6, #0
	b	.L08006C92
.L08006C68:
	movs	r3, #0
	cmp	r3, r6
	bge	.L08006C92
	ldr	r0, [pc, #0x38]
	mov	ip, r0
	ldr	r1, [pc, #0x38]
	adds	r2, r7, r1
	movs	r5, #0x81
	movs	r4, #0x40
.L08006C7A:
	ldrb	r1, [r2]
	lsls	r1, r1, #8
	ldrb	r0, [r2, #1]
	orrs	r0, r1
	cmp	r0, ip
	bne	.L08006C8A
	strb	r5, [r2]
	strb	r4, [r2, #1]
.L08006C8A:
	adds	r2, #2
	adds	r3, #2
	cmp	r3, r6
	blt	.L08006C7A
.L08006C92:
	ldr	r1, [pc, #0x18]
	adds	r0, r7, r1
	adds	r0, r0, r6
	movs	r1, #0
	strb	r1, [r0]
	rsbs	r0, r6, #0
	orrs	r0, r6
	lsrs	r0, r0, #0x1f
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00008151
	.word	0x00004569
	.size func_08006C60, .-func_08006C60

@ ============================================================
@ func_08006CDC   stan 0x08006CDC   ours 0x08006CB0 (rom 0x006CB0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08006CDC
	.type func_08006CDC, %function
func_08006CDC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [pc, #0x48]
	adds	r5, r4, r0
	ldr	r6, [r5]
	cmp	r6, #0
	beq	.L08006CC2
	b	.L08006ED0
.L08006CC2:
	adds	r0, r4, #0
	bl	func_080069F4
	adds	r0, r4, #0
	bl	sub_080088DC
	str	r0, [sp]
	mov	r0, sp
	ldrb	r1, [r0]
	movs	r7, #1
	adds	r0, r7, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L08006D60
	ldr	r1, [pc, #0x24]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #5
	bgt	.L08006D08
	subs	r1, #0x11
	adds	r0, r4, r1
	movs	r1, #0x6a
	bl	func_08008B6C
	adds	r0, r4, #0
	bl	sub_08006AC0
	b	.L08006ED0
	.word	0x457C0000
	.word	0x45450000
	.byte	0x00
	.byte	0x00
.L08006D08:
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	ldrb	r1, [r0]
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #4
	bgt	.L08006D30
	ldr	r0, [pc, #0x10]
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #2
	bne	.L08006DFC
	str	r6, [r1]
	b	.L08006E00
	.word	0x45440000
	.word	0x45400000
	.byte	0x00
	.byte	0x00
.L08006D30:
	subs	r0, r1, #5
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #4
	bhi	.L08006D50
	ldr	r0, [pc, #0xc]
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #0
	bne	.L08006D4C
	movs	r0, #2
	b	.L08006DFE
	.word	0x00004540
.L08006D4C:
	subs	r0, #1
	b	.L08006DFE
.L08006D50:
	adds	r0, r4, #0
	bl	func_08006C60
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08006D5E
	b	.L08006E50
.L08006D5E:
	b	.L08006DB0
.L08006D60:
	movs	r3, #2
	adds	r0, r3, #0
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r2, r0, #0x18
	cmp	r2, #0
	beq	.L08006DE0
	ldr	r0, [pc, #0x14]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L08006D88
	subs	r0, #1
	strb	r0, [r1]
	ldrb	r1, [r1]
	adds	r0, r4, #0
	b	.L08006DCC
	.word	0x45500000
	.byte	0x00
	.byte	0x00
.L08006D88:
	movs	r5, #0
	ldr	r6, [pc, #0x30]
	ldr	r0, [pc, #0x30]
	adds	r2, r4, r0
	movs	r3, #0xa
.L08006D92:
	ldrb	r1, [r2]
	lsls	r1, r1, #8
	ldrb	r0, [r2, #1]
	orrs	r0, r1
	cmp	r0, r6
	bne	.L08006DA4
	adds	r0, r5, #1
	lsls	r0, r0, #0x18
	lsrs	r5, r0, #0x18
.L08006DA4:
	adds	r2, #2
	subs	r3, #2
	cmp	r3, #0
	bge	.L08006D92
	cmp	r5, #6
	bne	.L08006DC8
.L08006DB0:
	ldr	r1, [pc, #0x10]
	adds	r0, r4, r1
	movs	r1, #0xc7
	bl	func_08008B6C
	b	.L08006ED0
	.word	0x00008151
	.word	0x0000455C
	.word	0x00004534
.L08006DC8:
	adds	r0, r4, #0
	movs	r1, #0
.L08006DCC:
	bl	func_08006C28
	ldr	r1, [pc, #8]
	adds	r0, r4, r1
	movs	r1, #0x6c
	bl	func_08008B6C
	b	.L08006ED0
	.word	0x00004534
.L08006DE0:
	movs	r0, #4
	ands	r0, r1
	cmp	r0, #0
	beq	.L08006E1C
	ldr	r0, [pc, #0xc]
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #2
	bne	.L08006DFC
	str	r2, [r1]
	b	.L08006E00
	.word	0x45400000
	.byte	0x00
	.byte	0x00
.L08006DFC:
	adds	r0, #1
.L08006DFE:
	str	r0, [r1]
.L08006E00:
	ldr	r1, [pc, #0x10]
	adds	r0, r4, r1
	movs	r1, #1
	strb	r1, [r0]
	ldr	r1, [pc, #0xc]
	adds	r0, r4, r1
	movs	r1, #0xca
	bl	func_08008B6C
	b	.L08006ED0
	.word	0x00004577
	.word	0x00004534
.L08006E1C:
	movs	r0, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L08006E80
	ldr	r1, [pc, #0x38]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #6
	bne	.L08006E68
	subs	r1, #1
	adds	r0, r4, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #9
	ble	.L08006E68
	cmp	r0, #0xe
	bgt	.L08006E68
	adds	r0, r4, #0
	bl	func_08006C60
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08006E52
.L08006E50:
	str	r7, [r5]
.L08006E52:
	ldr	r1, [pc, #0x10]
	adds	r0, r4, r1
	movs	r1, #0xc5
	bl	func_08008B6C
	b	.L08006ED0
	.word	0x45450000
	.word	0x45340000
	.byte	0x00
	.byte	0x00
.L08006E68:
	ldr	r0, [pc, #0xc]
	adds	r1, r4, r0
	movs	r0, #0xc
	strb	r0, [r1]
	ldr	r0, [pc, #8]
	adds	r1, r4, r0
	movs	r0, #6
	b	.L08006E98
	.word	0x00004544
	.word	0x00004545
.L08006E80:
	mov	r0, sp
	ldrb	r1, [r0, #1]
	adds	r0, r3, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L08006EB0
	ldr	r0, [pc, #0x18]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L08006E9A
	subs	r0, #1
.L08006E98:
	strb	r0, [r1]
.L08006E9A:
	ldr	r1, [pc, #0x10]
	adds	r0, r4, r1
	movs	r1, #0xcb
	bl	func_08008B6C
	b	.L08006ED0
	.word	0x45500000
	.word	0x45340000
	.byte	0x00
	.byte	0x00
.L08006EB0:
	adds	r0, r7, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L08006ED0
	ldr	r0, [pc, #0x1c]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	cmp	r0, #5
	beq	.L08006EC6
	adds	r0, #1
	strb	r0, [r1]
.L08006EC6:
	ldr	r1, [pc, #0x14]
	adds	r0, r4, r1
	movs	r1, #0xcb
	bl	func_08008B6C
.L08006ED0:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00004550
	.word	0x00004534
	.size func_08006CDC, .-func_08006CDC

@ ============================================================
@ func_08006ED8   stan 0x08006ED8   ours 0x08006EE0 (rom 0x006EE0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08006ED8
	.type func_08006ED8, %function
func_08006ED8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	ldr	r1, [pc, #0x68]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L08006EFA
	b	.L0800706C
.L08006EFA:
	ldr	r2, [pc, #0x60]
	adds	r4, r7, r2
	ldr	r0, [r4]
	bl	sub_08050AC0
	adds	r6, r0, #0
	ldr	r4, [r4]
	mov	sb, r4
	adds	r0, r7, #0
	bl	sub_080088E4
	mov	r8, r0
	adds	r0, r7, #0
	bl	sub_08008928
	mov	sl, r0
	adds	r0, r7, #0
	bl	sub_08008920
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	sub_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_0800894C
	ldr	r2, [pc, #0x2c]
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	mov	r2, sl
	adds	r3, r5, #0
	bl	func_08050D3C
	cmp	r0, #6
	bls	.L08006F4C
	b	.L0800706C
.L08006F4C:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000457C
	.word	0x00004538
	.word	0x00004530
	.word	0x08006F68
	.word	0x08006F84
	.word	0x0800706C
	.word	0x0800706C
	.word	0x08006FE0
	.word	0x0800706C
	.word	0x0800706C
	.word	0x0800706C
	.word	0x183A4810
	.word	0x28007810
	.word	0x480FD004
	.word	0x20001839
	.word	0x70106008
	.word	0x18B94A0D
	.word	0x28007808
	.word	0x2000D00B
	.word	0x480B7008
	.word	0x20011839
	.word	0x490A7008
	.word	0x3A101878
	.word	0xF0CC18B9
	.word	0x4908F993
	.word	0x68001878
	.word	0xFD92F049
	.word	0x0000E052
	.word	0x00004578
	.word	0x0000457C
	.word	0x00004579
	.word	0x00004576
	.word	0x0000455C
	.word	0x00004538
	.word	0xDC042E05
	.word	0xDA412E04
	.word	0xD00B2E01
	.word	0x2E06E001
	.word	0x4A03D024
	.word	0x680018B8
	.word	0xFD82F049
	.word	0x0000E036
	.word	0x00004538
	.word	0x18784908
	.word	0x28016800
	.word	0x4A07D12E
	.word	0x680018B8
	.word	0x4A074906
	.word	0x24004B07
	.word	0x94019400
	.word	0xF0499402
	.word	0xE021FDCB
	.word	0x0000457C
	.word	0x00004538
	.word	0x080E80C8
	.word	0x080E80DC
	.word	0x080E80E4
	.word	0x18784905
	.word	0xF0496800
	.word	0x1C02FD9B
	.word	0xD0052A01
	.word	0xD0092A02
	.word	0x0000E00C
	.word	0x00004538
	.word	0x18784901
	.word	0xE0057002
	.word	0x00004579
	.word	0x18B94A05
	.word	0x70082001
.L0800706C:
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00004578
	.size func_08006ED8, .-func_08006ED8

@ ============================================================
@ func_08007078   stan 0x08007078   ours 0x08007080 (rom 0x007080)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08007078
	.type func_08007078, %function
func_08007078:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	ldr	r0, [pc, #0x1c]
	str	r0, [r4]
	movs	r0, #0x8b
	lsls	r0, r0, #7
	bl	sub_080005D4
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_08005A58
	str	r0, [r4, #4]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E4F00
	.size func_08007078, .-func_08007078

@ ============================================================
@ func_080070A4   stan 0x080070A4   ours 0x080070AC (rom 0x0070AC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080070A4
	.type func_080070A4, %function
func_080070A4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080070C8
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080070C8:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4F00
	.size func_080070A4, .-func_080070A4

@ ============================================================
@ func_080070D4   stan 0x080070D4   ours 0x080070DC (rom 0x0070DC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080070D4
	.type func_080070D4, %function
func_080070D4:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_08005B68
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
	beq	.L0800710C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L0800710C:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x49016840
	.word	0x47701840
	.word	0x0000455C
	.word	0x18404901
	.word	0x00004770
	.word	0x0000455C
	.size func_080070D4, .-func_080070D4

@ ============================================================
@ sub_08007130   no stan match   ours 0x08007130 (rom 0x007130)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08007130
	.type sub_08007130, %function
sub_08007130:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	ldr	r6, [pc, #0x40]
	ldr	r5, [r6]
	cmp	r5, #0
	bne	.L08007168
	movs	r0, #0x54
	bl	sub_080005D4
	adds	r4, r0, #0
	adds	r0, r4, #4
	movs	r1, #0x10
	movs	r2, #0
	bl	func_080D6D98
	str	r0, [r4]
	str	r5, [r4, #0x44]
	adds	r0, r4, #0
	adds	r0, #0x48
	movs	r1, #0
	strh	r5, [r0]
	str	r5, [r4, #0x4c]
	adds	r0, #8
	strb	r1, [r0]
	adds	r0, #1
	strb	r1, [r0]
	str	r5, [r4, #0x44]
	str	r4, [r6]
.L08007168:
	ldr	r1, [r6]
	ldr	r0, [r1, #0x4c]
	adds	r0, #1
	str	r0, [r1, #0x4c]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x03000404
	.word	0x680A4902
	.word	0x31016CD1
	.word	0x477064D1
	.word	0x03000404
	.word	0x1C07B5F0
	.word	0x4E0B1C0D
	.word	0x6CC86831
	.word	0x64CC1E44
	.word	0xD1052C00
	.word	0xD0022900
	.word	0xF7F91C08
	.word	0x6034FA2F
	.word	0x40282001
	.word	0xD0022800
	.word	0xF7F91C38
	.word	0xBCF0FA27
	.word	0x4700BC01
	.word	0x03000404
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB083B4E0
	.word	0x92004689
	.word	0x68044866
	.word	0x31511C21
	.word	0x28007808
	.word	0x1C20D02E
	.word	0x78033050
	.word	0x181E7808
	.word	0x42B39102
	.word	0x271FD223
	.word	0x46842001
	.word	0x30040098
	.word	0x20001905
	.word	0xD8082B0F
	.word	0x40381C18
	.word	0x40824662
	.word	0x40116C61
	.word	0x43084248
	.word	0x28000FC0
	.word	0x6820D00B
	.word	0x60256028
	.word	0xD8062B0F
	.word	0x40381C18
	.word	0x40814661
	.word	0x43886C60
	.word	0x35046460
	.word	0x42B33301
	.word	0x2000D3E1
	.word	0x70089902
	.word	0x28009800
	.word	0xE08BD100
	.word	0x46824448
	.word	0x1C212300
	.word	0x91023151
	.word	0x30501C20
	.word	0x211F9001
	.word	0x2001468C
	.word	0x1C274680
	.word	0x1D263748
	.word	0x20001C35
	.word	0xD8092B0F
	.word	0x46611C18
	.word	0x46424008
	.word	0x6C614082
	.word	0x42484011
	.word	0x0FC04308
	.word	0xD0152800
	.word	0xD8134599
	.word	0xD2114553
	.word	0x80682000
	.word	0x60286820
	.word	0x2B0F6026
	.word	0x1C18D807
	.word	0x40084661
	.word	0x40814641
	.word	0x43886C60
	.word	0x88386460
	.word	0x80383801
	.word	0x36043504
	.word	0x2B0F3301
	.word	0x2600D9D5
	.word	0x99002001
	.word	0x1E434088
	.word	0x40834648
	.word	0x271F2501
	.word	0x1C016820
	.word	0xD0012800
	.word	0x60206800
	.word	0xD0122900
	.word	0x1B001F08
	.word	0x2A0F1082
	.word	0x1C10D806
	.word	0x1C294038
	.word	0x6C604081
	.word	0x64604308
	.word	0x40901C28
	.word	0x1C304306
	.word	0x42984018
	.word	0x2500D1E4
	.word	0x1C3043D9
	.word	0x46884008
	.word	0xD01E2800
	.word	0x1D232701
	.word	0x40AA1C3A
	.word	0x40101C30
	.word	0x28004008
	.word	0x6820D00C
	.word	0x60236018
	.word	0xD8062D0F
	.word	0x4028201F
	.word	0x40811C39
	.word	0x43886C60
	.word	0x43966460
	.word	0x35013304
	.word	0x1C304641
	.word	0x28004008
	.word	0x2D0FD001
	.word	0x4648D9E2
	.word	0x70089901
	.word	0x78084669
	.word	0x70089902
	.word	0xBC38B003
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.word	0x03000404
	.size sub_08007130, .-sub_08007130
