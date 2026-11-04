@ reconstruction of code_linkonce.s
@ functions: 430   rom range: 0x0D3378 - 0x0E6BEE
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_080D3378   stan 0x080D3BC0   ours 0x080D3378 (rom 0x0D3378)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3378
	.type func_080D3378, %function
func_080D3378:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	ldr	r5, [pc, #8]
.L080D337E:
	ldr	r0, [r5]
	cmp	r0, #0
	bne	.L080D338C
.L080D3384:
	b	.L080D3384
	.word	0x0CD40000
	.byte	0x00
	.byte	0x03
.L080D338C:
	bl	sub_080D30C4
	adds	r0, r4, #0
	bl	malloc
	cmp	r0, #0
	beq	.L080D337E
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080D3378, .-func_080D3378

@ ============================================================
@ func_080D33A0   stan 0x080D3BE8   ours 0x080D33A0 (rom 0x0D33A0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D33A0
	.type func_080D33A0, %function
func_080D33A0:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	movs	r0, #4
	bl	sub_080005D4
	bl	sub_08004C60
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #4]
	str	r0, [sp, #8]
	adds	r2, r1, #0
	movs	r1, #0
	str	r1, [r2]
	str	r0, [r4]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080D33D2
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D33D2:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080D33A0, .-func_080D33A0

@ ============================================================
@ func_080D33DC   stan 0x080D3C24   ours 0x080D33DC (rom 0x0D33DC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D33DC
	.type func_080D33DC, %function
func_080D33DC:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	movs	r0, #8
	bl	sub_080005D4
	bl	func_08004B58
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #4]
	str	r0, [sp, #8]
	adds	r2, r1, #0
	movs	r1, #0
	str	r1, [r2]
	str	r0, [r4]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080D340E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D340E:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xF72DB500
	.word	0xBC01F9F7
	.word	0x00004700
	.size func_080D33DC, .-func_080D33DC

@ ============================================================
@ sub_080D3424   no stan match   ours 0x080D3424 (rom 0x0D3424)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D3424
	.type sub_080D3424, %function
sub_080D3424:
	push	{lr}
	bl	sub_0800080C
	pop	{r0}
	bx	r0
	.size sub_080D3424, .-sub_080D3424

@ ============================================================
@ func_080D3430   stan 0x080D3C78   ours 0x080D3430 (rom 0x0D3430)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3430
	.type func_080D3430, %function
func_080D3430:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x1f0]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r1, [pc, #0x1e0]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r2, [pc, #0x1d0]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r0, [pc, #0x1c0]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xda
	lsls	r1, r1, #7
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r2, [pc, #0x198]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0x188]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0x178]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r2, [pc, #0x168]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0x158]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0x148]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r2, [pc, #0x138]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r0, [pc, #0x128]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0x118]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r2, [pc, #0x108]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0xf8]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0xe8]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r2, [pc, #0xd8]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0xc8]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r1, [pc, #0xb8]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xd9
	lsls	r2, r2, #7
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r0, [pc, #0x94]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0x84]
	adds	r0, r5, r1
	movs	r1, #2
	bl	sub_0800718C
	ldr	r2, [pc, #0x7c]
	adds	r0, r5, r2
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0x78]
	adds	r0, r5, r1
	ldr	r1, [pc, #0x78]
	str	r1, [r0]
	ldr	r2, [pc, #0x78]
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080086C4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00006D20
	.word	0x00006D18
	.word	0x00006D10
	.word	0x00006D08
	.word	0x00006CF8
	.word	0x00006CF0
	.word	0x00006CE8
	.word	0x00006CE0
	.word	0x00006CD8
	.word	0x00006CD0
	.word	0x00006CC8
	.word	0x00006CC0
	.word	0x00006CB8
	.word	0x00006CB0
	.word	0x00006CA8
	.word	0x00006CA0
	.word	0x00006C98
	.word	0x00006C90
	.word	0x00006C88
	.word	0x00006C78
	.word	0x00006C74
	.word	0x00006C70
	.word	0x00006A70
	.word	0x080E4E68
	.word	0x00006A40
	.size func_080D3430, .-func_080D3430

@ ============================================================
@ func_080D368C   stan 0x080D3ED4   ours 0x080D368C (rom 0x0D368C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D368C
	.type func_080D368C, %function
func_080D368C:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080D36A2
	adds	r0, r2, #0
	bl	sub_08000608
.L080D36A2:
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080D368C, .-func_080D368C

@ ============================================================
@ func_080D36AC   stan 0x080D3EF4   ours 0x080D36AC (rom 0x0D36AC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D36AC
	.type func_080D36AC, %function
func_080D36AC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	mov	sb, r0
	adds	r5, r1, #0
	str	r0, [sp, #0x10]
	mov	sl, sp
	ldr	r0, [pc, #0xe0]
	bl	sub_080005D4
	ldr	r1, [r5, #4]
	movs	r4, #0
	str	r4, [r5, #4]
	adds	r6, r0, #0
	ldr	r0, [pc, #0xd8]
	str	r0, [r6]
	str	r4, [sp, #4]
	str	r1, [r6, #4]
	adds	r0, r6, #0
	adds	r0, #8
	bl	sub_0803F478
	movs	r1, #0xd9
	lsls	r1, r1, #2
	adds	r0, r6, r1
	strb	r4, [r0]
	movs	r0, #0xdb
	lsls	r0, r0, #2
	adds	r1, r6, r0
	strb	r4, [r1]
	movs	r0, #0x1d
	str	r0, [r1, #4]
	movs	r1, #0xdd
	lsls	r1, r1, #2
	adds	r2, r6, r1
	ldrb	r1, [r2]
	subs	r0, #0x3d
	ands	r0, r1
	movs	r1, #6
	orrs	r0, r1
	strb	r0, [r2]
	ldrh	r1, [r2]
	ldr	r0, [pc, #0xa4]
	ands	r0, r1
	strh	r0, [r2]
	movs	r1, #0xde
	lsls	r1, r1, #2
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r1, #0x14
	adds	r0, r6, r1
	str	r4, [r0]
	movs	r1, #0x9a
	lsls	r1, r1, #3
	adds	r0, r6, r1
	str	r4, [r0]
	ldr	r0, [pc, #0x8c]
	adds	r4, r6, r0
	movs	r5, #5
	add	r1, sp, #8
	mov	r8, r1
	movs	r7, #1
	rsbs	r7, r7, #0
.L080D3730:
	adds	r0, r4, #0
	bl	func_080D38E8
	adds	r4, #0xc
	subs	r5, #1
	cmp	r5, r7
	bne	.L080D3730
	ldr	r0, [pc, #0x74]
	adds	r4, r6, r0
	movs	r5, #3
	movs	r7, #1
	rsbs	r7, r7, #0
.L080D3748:
	adds	r0, r4, #0
	bl	func_080D3884
	adds	r4, #0xc
	subs	r5, #1
	cmp	r5, r7
	bne	.L080D3748
	ldr	r0, [pc, #0x60]
	str	r6, [r0]
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L080D3766
	movs	r1, #3
	bl	func_080D3C38
.L080D3766:
	mov	r1, sl
	str	r6, [r1]
	ldr	r2, [sp]
	mov	r0, sp
	str	r0, [sp, #8]
	mov	r1, r8
	str	r2, [r1, #4]
	ldr	r1, [sp, #8]
	movs	r0, #0
	str	r0, [r1]
	ldr	r0, [sp, #0x10]
	str	r2, [r0]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080D3790
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D3790:
	mov	r0, sb
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000554
	.word	0x080E5038
	.word	0xFFFFF81F
	.word	0x000004DC
	.word	0x00000524
	.word	0x0300040C
	.size func_080D36AC, .-func_080D36AC

@ ============================================================
@ func_080D37BC   stan 0x080D4004   ours 0x080D37BC (rom 0x0D37BC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D37BC
	.type func_080D37BC, %function
func_080D37BC:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	movs	r0, #8
	bl	sub_080005D4
	bl	func_08003718
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #4]
	str	r0, [sp, #8]
	adds	r2, r1, #0
	movs	r1, #0
	str	r1, [r2]
	str	r0, [r4]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080D37EE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D37EE:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xF72DB500
	.word	0xBC01F807
	.word	0x00004700
	.size func_080D37BC, .-func_080D37BC

@ ============================================================
@ func_080D3804   stan 0x080D404C   ours 0x080D3804 (rom 0x0D3804)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3804
	.type func_080D3804, %function
func_080D3804:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.L080D3816
	movs	r1, #3
	bl	func_080D3C38
.L080D3816:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D3804, .-func_080D3804

@ ============================================================
@ func_080D3824   stan 0x080D406C   ours 0x080D3824 (rom 0x0D3824)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3824
	.type func_080D3824, %function
func_080D3824:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r4, r5, #0
	adds	r4, #0x54
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0x2c]
	str	r0, [r5, #0x1c]
	adds	r0, r5, #0
	adds	r0, #0x10
	movs	r1, #2
	bl	func_08050A98
	ldr	r1, [r5, #0xc]
	cmp	r1, #0
	beq	.L080D3870
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D3870:
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080086C4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080D3824, .-func_080D3824

@ ============================================================
@ func_080D3884   stan 0x080D40CC   ours 0x080D3884 (rom 0x0D3884)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3884
	.type func_080D3884, %function
func_080D3884:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #8
	adds	r5, r0, #0
	mov	r2, sp
	movs	r4, #0x8d
	lsls	r4, r4, #2
	movs	r6, #0
	ldrh	r1, [r2]
	ldr	r3, [pc, #0x48]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r4
	strh	r0, [r2]
	movs	r0, #0
	mov	r8, r0
	ldrb	r4, [r2, #1]
	movs	r1, #3
	adds	r0, r1, #0
	ands	r0, r4
	strb	r0, [r2, #1]
	ldrh	r4, [r2, #2]
	adds	r0, r3, #0
	ands	r0, r4
	strh	r0, [r2, #2]
	ldrb	r0, [r2, #3]
	ands	r1, r0
	strb	r1, [r2, #3]
	ldrh	r0, [r2, #4]
	ands	r3, r0
	strh	r3, [r2, #4]
	adds	r0, r5, #0
	mov	r1, sp
	movs	r2, #6
	bl	memcpy
	mov	r0, r8
	strb	r0, [r5, #6]
	strh	r6, [r5, #8]
	strh	r6, [r5, #0xa]
	adds	r0, r5, #0
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.size func_080D3884, .-func_080D3884

@ ============================================================
@ func_080D38E8   stan 0x080D4130   ours 0x080D38E8 (rom 0x0D38E8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D38E8
	.type func_080D38E8, %function
func_080D38E8:
	push	{r4, r5, lr}
	ldrb	r2, [r0]
	movs	r1, #4
	rsbs	r1, r1, #0
	ands	r1, r2
	strb	r1, [r0]
	adds	r4, r0, #2
	movs	r5, #0x8d
	lsls	r5, r5, #2
	ldrh	r2, [r0, #2]
	ldr	r3, [pc, #0x2c]
	adds	r1, r3, #0
	ands	r1, r2
	orrs	r1, r5
	strh	r1, [r0, #2]
	ldrb	r5, [r4, #1]
	movs	r2, #3
	adds	r1, r2, #0
	ands	r1, r5
	strb	r1, [r4, #1]
	ldrh	r5, [r4, #2]
	adds	r1, r3, #0
	ands	r1, r5
	strh	r1, [r4, #2]
	ldrb	r1, [r4, #3]
	ands	r2, r1
	strb	r2, [r4, #3]
	ldrh	r1, [r4, #4]
	ands	r3, r1
	strh	r3, [r4, #4]
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.size func_080D38E8, .-func_080D38E8

@ ============================================================
@ func_080D3930   stan 0x080D4178   ours 0x080D3930 (rom 0x0D3930)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3930
	.type func_080D3930, %function
func_080D3930:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldrb	r3, [r6]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r5]
	movs	r4, #2
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #2
	ands	r1, r3
	movs	r2, #3
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r3
	subs	r2, #2
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	subs	r2, #4
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	subs	r2, #8
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r5]
	ldrh	r0, [r6]
	movs	r1, #0xff
	lsls	r1, r1, #5
	ands	r1, r0
	ldrh	r2, [r5]
	ldr	r0, [pc, #0x248]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r5]
	ldr	r2, [r6]
	movs	r0, #0xf8
	lsls	r0, r0, #0xa
	ands	r2, r0
	ldr	r0, [r5]
	ldr	r1, [pc, #0x23c]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r5]
	ldrh	r0, [r6, #2]
	movs	r1, #0xfe
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r5, #2]
	ldr	r0, [pc, #0x22c]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r5, #2]
	ldrb	r2, [r6, #3]
	movs	r1, #0x7e
	ands	r1, r2
	ldrb	r3, [r5, #3]
	movs	r0, #0x7f
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5, #3]
	ldrb	r0, [r6, #4]
	lsls	r0, r0, #0x1f
	lsrs	r0, r0, #0x1f
	ldrb	r1, [r5, #4]
	ands	r4, r1
	orrs	r4, r0
	strb	r4, [r5, #4]
	adds	r1, r5, #0
	adds	r1, #8
	adds	r0, r6, #0
	adds	r0, #8
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	adds	r0, r5, #0
	adds	r0, #0x14
	adds	r1, r6, #0
	adds	r1, #0x14
	bl	func_080D5C80
	ldr	r1, [pc, #0x1e8]
	adds	r0, r5, r1
	adds	r1, r6, r1
	bl	func_080D62F8
	ldr	r1, [pc, #0x1e0]
	adds	r0, r5, r1
	adds	r1, r6, r1
	bl	func_080D6078
	ldr	r1, [pc, #0x1dc]
	adds	r0, r5, r1
	adds	r1, r6, r1
	bl	func_080D5F80
	movs	r0, #0xe5
	lsls	r0, r0, #5
	adds	r1, r5, r0
	adds	r0, r0, r6
	mov	ip, r0
	movs	r0, #0
	str	r0, [r1]
	mov	r0, ip
	ldr	r7, [r0]
	ldr	r2, [pc, #0x1c4]
	adds	r0, r6, r2
	adds	r4, r0, r7
	adds	r2, r0, #0
	ldr	r0, [pc, #0x1bc]
	adds	r3, r5, r0
	cmp	r2, r4
	beq	.L080D3A46
.L080D3A36:
	cmp	r3, #0
	beq	.L080D3A3E
	ldrb	r0, [r2]
	strb	r0, [r3]
.L080D3A3E:
	adds	r2, #1
	adds	r3, #1
	cmp	r2, r4
	bne	.L080D3A36
.L080D3A46:
	str	r7, [r1]
	adds	r0, r1, #0
	adds	r0, #0x24
	mov	r1, ip
	adds	r1, #0x24
	movs	r2, #6
	bl	memcpy
	ldr	r1, [pc, #0x198]
	adds	r0, r5, r1
	adds	r1, r6, r1
	movs	r2, #6
	bl	memcpy
	ldr	r1, [pc, #0x190]
	adds	r0, r5, r1
	adds	r1, r6, r1
	bl	func_080D5868
	ldr	r1, [pc, #0x188]
	adds	r0, r5, r1
	adds	r1, r6, r1
	bl	func_080D3C8C
	ldr	r0, [pc, #0x184]
	adds	r4, r5, r0
	adds	r0, r0, r6
	mov	ip, r0
	ldr	r0, [r0]
	str	r0, [r4]
	mov	r1, ip
	ldr	r0, [r1, #4]
	str	r0, [r4, #4]
	ldr	r3, [pc, #0x174]
	adds	r2, r5, r3
	movs	r3, #7
	ldr	r0, [pc, #0x170]
	adds	r1, r6, r0
	movs	r7, #1
	rsbs	r7, r7, #0
.L080D3A96:
	ldrb	r0, [r1]
	strb	r0, [r2]
	adds	r2, #1
	adds	r1, #1
	subs	r3, #1
	cmp	r3, r7
	bne	.L080D3A96
	adds	r3, r4, #0
	adds	r3, #0x10
	movs	r1, #3
	mov	r2, ip
	adds	r2, #0x10
	adds	r7, r4, #0
	adds	r7, #0x14
	movs	r0, #0x14
	add	r0, ip
	mov	r8, r0
	movs	r0, #0x24
	adds	r0, r0, r4
	mov	sb, r0
	movs	r0, #0x24
	add	r0, ip
	mov	sl, r0
	adds	r4, #0x34
	str	r4, [sp]
	mov	r4, ip
	adds	r4, #0x34
	str	r4, [sp, #4]
	movs	r4, #1
	rsbs	r4, r4, #0
.L080D3AD2:
	ldrb	r0, [r2]
	strb	r0, [r3]
	adds	r3, #1
	adds	r2, #1
	subs	r1, #1
	cmp	r1, r4
	bne	.L080D3AD2
	adds	r0, r7, #0
	mov	r1, r8
	bl	strcpy
	mov	r0, sb
	mov	r1, sl
	bl	strcpy
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	bl	strcpy
	ldr	r0, [pc, #0x108]
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r1, [pc, #0x104]
	adds	r0, r5, r1
	adds	r1, r6, r1
	ldr	r2, [pc, #0x100]
	bl	memcpy
	ldr	r1, [pc, #0x100]
	adds	r0, r5, r1
	adds	r1, r6, r1
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r0, [pc, #0xec]
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0xdc]
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	movs	r1, #0xb2
	lsls	r1, r1, #6
	adds	r0, r5, r1
	adds	r1, r6, r1
	movs	r2, #0xec
	lsls	r2, r2, #1
	bl	memcpy
	ldr	r1, [pc, #0xc4]
	adds	r0, r5, r1
	adds	r1, r6, r1
	movs	r2, #0xc5
	lsls	r2, r2, #3
	bl	memcpy
	movs	r0, #0xd2
	lsls	r0, r0, #6
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r1, [pc, #0xac]
	adds	r0, r5, r1
	adds	r1, r6, r1
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r0, [pc, #0x98]
	adds	r1, r6, r0
	ldrb	r1, [r1]
	adds	r0, r5, r0
	strb	r1, [r0]
	ldr	r0, [pc, #0x94]
	adds	r1, r6, r0
	ldrb	r1, [r1]
	adds	r0, r5, r0
	strb	r1, [r0]
	ldr	r0, [pc, #0x8c]
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0x84]
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r1, [pc, #0x7c]
	adds	r0, r5, r1
	adds	r1, r6, r1
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	adds	r0, r5, #0
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFE01F
	.word	0xFFFC1FFF
	.word	0xFFFFFE03
	.word	0x00001AA8
	.word	0x00001BD8
	.word	0x00001C70
	.word	0x00001CA4
	.word	0x00001CCC
	.word	0x00001CD4
	.word	0x0000214C
	.word	0x000021CC
	.word	0x000021D4
	.word	0x00002210
	.word	0x00002214
	.word	0x00000A08
	.word	0x00002C1C
	.word	0x00002C4C
	.word	0x00002C74
	.word	0x00002E58
	.word	0x00003494
	.word	0x000034C4
	.word	0x000034C5
	.word	0x000034C8
	.word	0x000034D8
	.word	0x000034DC
	.size func_080D3930, .-func_080D3930

@ ============================================================
@ func_080D3C38   stan 0x080D4480   ours 0x080D3C38 (rom 0x0D3C38)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3C38
	.type func_080D3C38, %function
func_080D3C38:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r0, #0xe5
	lsls	r0, r0, #5
	adds	r1, r4, r0
	ldr	r0, [r1]
	adds	r0, #4
	adds	r1, r1, r0
	ldr	r2, [pc, #0x34]
	adds	r0, r4, r2
	cmp	r0, r1
	beq	.L080D3C58
.L080D3C52:
	adds	r0, #1
	cmp	r0, r1
	bne	.L080D3C52
.L080D3C58:
	ldr	r1, [pc, #0x28]
	adds	r0, r4, r1
	movs	r1, #2
	bl	func_080D62B8
	ldr	r2, [pc, #0x24]
	adds	r0, r4, r2
	movs	r1, #2
	bl	func_080D63C0
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080D3C7A
	adds	r0, r4, #0
	bl	sub_08000608
.L080D3C7A:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00001CA4
	.word	0x00001C38
	.word	0x00001AA8
	.size func_080D3C38, .-func_080D3C38

@ ============================================================
@ func_080D3C8C   stan 0x080D44D4   ours 0x080D3C8C (rom 0x0D3C8C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3C8C
	.type func_080D3C8C, %function
func_080D3C8C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	mov	sl, r1
	movs	r0, #0
	adds	r3, r7, #0
	stm	r3!, {r0}
	ldm	r1!, {r4}
	lsls	r0, r4, #1
	adds	r0, r0, r1
	cmp	r0, r1
	beq	.L080D3CB4
	subs	r2, r0, r1
	adds	r0, r3, #0
	bl	memmove
.L080D3CB4:
	str	r4, [r7]
	mov	r1, sl
	ldrh	r0, [r1, #0xc]
	strh	r0, [r7, #0xc]
	ldrb	r2, [r1, #0xe]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r3, [r7, #0xe]
	movs	r4, #2
	rsbs	r4, r4, #0
	mov	ip, r4
	mov	r0, ip
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #6
	ands	r1, r2
	subs	r4, #5
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	movs	r5, #9
	rsbs	r5, r5, #0
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r6, #0x31
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r7, #0xe]
	mov	r3, sl
	ldrb	r2, [r3, #0xf]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r3, [r7, #0xf]
	mov	r0, ip
	ands	r0, r3
	orrs	r1, r0
	movs	r0, #2
	ands	r0, r2
	adds	r6, #0x2e
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #4
	ands	r0, r2
	movs	r3, #5
	rsbs	r3, r3, #0
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r2
	subs	r6, #0x16
	mov	r8, r6
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x20
	ands	r0, r2
	subs	r3, #0x1c
	ands	r1, r3
	orrs	r1, r0
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r1, r6
	orrs	r1, r2
	strb	r1, [r7, #0xf]
	mov	r0, sl
	ldrb	r2, [r0, #0x10]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r3, [r7, #0x10]
	mov	r0, ip
	ands	r0, r3
	orrs	r1, r0
	movs	r0, #6
	ands	r0, r2
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r2
	ands	r1, r5
	orrs	r1, r0
	movs	r0, #0x10
	ands	r0, r2
	movs	r3, #0x11
	rsbs	r3, r3, #0
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #0x20
	ands	r0, r2
	subs	r6, #0x60
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x40
	ands	r0, r2
	subs	r3, #0x30
	ands	r1, r3
	orrs	r1, r0
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r1, r6
	orrs	r1, r2
	strb	r1, [r7, #0x10]
	mov	r0, sl
	ldrb	r3, [r0, #0x11]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r7, #0x11]
	mov	r0, ip
	ands	r0, r2
	orrs	r1, r0
	movs	r0, #2
	ands	r0, r3
	movs	r2, #3
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #4
	ands	r0, r3
	subs	r6, #0x84
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r3
	ands	r1, r5
	orrs	r1, r0
	movs	r0, #0x10
	ands	r0, r3
	subs	r2, #0xe
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r3
	movs	r3, #0x61
	rsbs	r3, r3, #0
	ands	r1, r3
	orrs	r1, r0
	strb	r1, [r7, #0x11]
	mov	r5, sl
	ldr	r1, [r5, #0x10]
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r1, r0
	ldr	r0, [r7, #0x10]
	ldr	r6, [pc, #0x3e8]
	ands	r0, r6
	orrs	r0, r1
	str	r0, [r7, #0x10]
	ldrb	r3, [r5, #0x12]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x12]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r2, r8
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r3, #0x61
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r7, #0x12]
	ldrh	r0, [r5, #0x12]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x12]
	ldr	r0, [pc, #0x3b4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x12]
	ldrb	r3, [r5, #0x13]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x13]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r5, r8
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r6, #0x61
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r1, sl
	ldrb	r2, [r1, #0x14]
	movs	r5, #1
	ands	r2, r5
	lsls	r2, r2, #1
	orrs	r2, r3
	adds	r1, r2, #0
	ands	r1, r5
	lsls	r1, r1, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r7, #0x13]
	lsrs	r2, r2, #1
	ands	r2, r5
	ldrb	r1, [r7, #0x14]
	mov	r0, ip
	ands	r0, r1
	orrs	r0, r2
	mov	r1, sl
	ldrb	r2, [r1, #0x14]
	movs	r1, #6
	ands	r1, r2
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	subs	r5, #0x62
	ands	r0, r5
	orrs	r0, r1
	strb	r0, [r7, #0x14]
	mov	r6, sl
	ldrh	r0, [r6, #0x14]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x14]
	ldr	r0, [pc, #0x334]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x14]
	ldrb	r3, [r6, #0x15]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x15]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r2, r8
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	ands	r0, r5
	orrs	r0, r1
	strb	r0, [r7, #0x15]
	ldr	r1, [r6, #0x14]
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r1, r0
	ldr	r0, [r7, #0x14]
	ldr	r3, [pc, #0x2fc]
	ands	r0, r3
	orrs	r0, r1
	str	r0, [r7, #0x14]
	ldrb	r3, [r6, #0x16]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x16]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r5, r8
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r6, #0x61
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r7, #0x16]
	mov	r1, sl
	ldrh	r0, [r1, #0x16]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x16]
	ldr	r0, [pc, #0x2c4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x16]
	mov	r2, sl
	ldrb	r3, [r2, #0x17]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x17]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r5, sl
	ldrb	r1, [r5, #0x18]
	movs	r6, #1
	ands	r1, r6
	lsls	r1, r1, #1
	orrs	r1, r3
	adds	r2, r1, #0
	ands	r2, r6
	lsls	r2, r2, #7
	movs	r3, #0x7f
	ands	r0, r3
	orrs	r0, r2
	strb	r0, [r7, #0x17]
	lsrs	r1, r1, #1
	ands	r1, r6
	ldrb	r2, [r7, #0x18]
	mov	r0, ip
	ands	r0, r2
	orrs	r1, r0
	ldrb	r2, [r5, #0x18]
	movs	r0, #6
	ands	r0, r2
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r2
	mov	r5, r8
	ands	r1, r5
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r2
	subs	r6, #0x62
	ands	r1, r6
	orrs	r1, r0
	strb	r1, [r7, #0x18]
	mov	r1, sl
	ldrh	r0, [r1, #0x18]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x18]
	ldr	r0, [pc, #0x248]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x18]
	mov	r2, sl
	ldrb	r3, [r2, #0x19]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x19]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r7, #0x19]
	mov	r3, sl
	ldr	r1, [r3, #0x18]
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r1, r0
	ldr	r0, [r7, #0x18]
	ldr	r5, [pc, #0x210]
	ands	r0, r5
	orrs	r0, r1
	str	r0, [r7, #0x18]
	ldrb	r3, [r3, #0x1a]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x1a]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r7, #0x1a]
	mov	r3, sl
	ldrh	r0, [r3, #0x1a]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x1a]
	ldr	r0, [pc, #0x1d8]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x1a]
	ldrb	r3, [r3, #0x1b]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x1b]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r5, #0x61
	rsbs	r5, r5, #0
	ands	r0, r5
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r6, sl
	ldrb	r1, [r6, #0x1c]
	movs	r2, #1
	ands	r1, r2
	lsls	r1, r1, #1
	orrs	r1, r3
	adds	r2, r1, #0
	movs	r3, #1
	ands	r2, r3
	lsls	r2, r2, #7
	movs	r5, #0x7f
	ands	r0, r5
	orrs	r0, r2
	strb	r0, [r7, #0x1b]
	lsrs	r1, r1, #1
	ands	r1, r3
	ldrb	r2, [r7, #0x1c]
	mov	r0, ip
	ands	r0, r2
	orrs	r1, r0
	ldrb	r2, [r6, #0x1c]
	movs	r0, #6
	ands	r0, r2
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r2
	mov	r6, r8
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r2
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r7, #0x1c]
	mov	r3, sl
	ldrh	r0, [r3, #0x1c]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x1c]
	ldr	r0, [pc, #0x158]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x1c]
	ldrb	r3, [r3, #0x1d]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x1d]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r5, #0xe0
	ands	r0, r5
	orrs	r0, r1
	strb	r0, [r7, #0x1d]
	mov	r6, sl
	ldr	r1, [r6, #0x1c]
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r1, r0
	ldr	r0, [r7, #0x1c]
	ldr	r2, [pc, #0x11c]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r7, #0x1c]
	ldrb	r3, [r6, #0x1e]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x1e]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r5, r8
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r6, #0x61
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r7, #0x1e]
	mov	r1, sl
	ldrh	r0, [r1, #0x1e]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x1e]
	ldr	r0, [pc, #0xe8]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x1e]
	mov	r2, sl
	ldrb	r3, [r2, #0x1f]
	movs	r0, #6
	ands	r0, r3
	ldrb	r2, [r7, #0x1f]
	adds	r1, r4, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r3
	ands	r1, r5
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r3
	ands	r1, r6
	orrs	r1, r0
	lsrs	r3, r3, #7
	mov	r5, sl
	adds	r5, #0x20
	ldrb	r0, [r5]
	movs	r6, #1
	ands	r0, r6
	lsls	r0, r0, #1
	orrs	r0, r3
	adds	r2, r0, #0
	ands	r2, r6
	lsls	r2, r2, #7
	movs	r3, #0x7f
	ands	r1, r3
	orrs	r1, r2
	strb	r1, [r7, #0x1f]
	lsrs	r0, r0, #1
	ands	r0, r6
	adds	r3, r7, #0
	adds	r3, #0x20
	ldrb	r1, [r3]
	mov	r6, ip
	ands	r6, r1
	orrs	r0, r6
	ldrb	r2, [r5]
	movs	r1, #6
	ands	r1, r2
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	mov	r5, r8
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	movs	r6, #0x61
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r3]
	mov	r1, sl
	ldrh	r0, [r1, #0x20]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x20]
	ldr	r0, [pc, #0x64]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x20]
	mov	r0, sl
	adds	r0, #0x21
	ldrb	r3, [r0]
	adds	r5, r7, #0
	adds	r5, #0x21
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r5]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r2, r8
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r5]
	mov	r3, sl
	ldr	r1, [r3, #0x20]
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r1, r0
	ldr	r0, [r7, #0x20]
	ldr	r5, [pc, #0x20]
	ands	r0, r5
	orrs	r0, r1
	str	r0, [r7, #0x20]
	mov	r0, sl
	adds	r0, #0x22
	ldrb	r3, [r0]
	adds	r5, r7, #0
	adds	r5, #0x22
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r5]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	b	.L080D41D8
	.word	0x7FFF0000
	.word	0xFE7FFFFE
	.byte	0xFF
	.byte	0xFF
.L080D41D8:
	ands	r1, r3
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	movs	r2, #0x21
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	movs	r3, #0x41
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x23
	ldrb	r0, [r0]
	lsrs	r0, r0, #4
	mov	r5, sl
	adds	r5, #0x24
	str	r5, [sp, #0x14]
	ldrb	r1, [r5]
	movs	r5, #7
	ands	r1, r5
	lsls	r1, r1, #4
	orrs	r1, r0
	movs	r0, #0xf
	adds	r2, r1, #0
	ands	r2, r0
	movs	r6, #0x23
	lsls	r2, r2, #4
	ldrb	r3, [r6, r7]
	ands	r0, r3
	orrs	r0, r2
	strb	r0, [r6, r7]
	lsrs	r1, r1, #4
	adds	r3, r7, #0
	adds	r3, #0x24
	ands	r1, r5
	ldrb	r2, [r3]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	ldr	r5, [sp, #0x14]
	ldrb	r2, [r5]
	movs	r1, #0x18
	ands	r1, r2
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	mov	r3, sl
	ldrh	r1, [r3, #0x24]
	movs	r0, #0xc0
	lsls	r0, r0, #1
	ands	r0, r1
	ldrh	r1, [r7, #0x24]
	ldr	r5, [pc, #0x3e8]
	ands	r5, r1
	orrs	r5, r0
	strh	r5, [r7, #0x24]
	mov	r0, sl
	adds	r0, #0x25
	ldrb	r1, [r0]
	adds	r3, r7, #0
	adds	r3, #0x25
	movs	r0, #6
	ands	r0, r1
	ldrb	r2, [r3]
	ands	r4, r2
	orrs	r4, r0
	movs	r0, #0x18
	ands	r0, r1
	ands	r4, r6
	orrs	r4, r0
	movs	r0, #0x60
	ands	r0, r1
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r4, r2
	orrs	r4, r0
	lsrs	r1, r1, #7
	lsls	r1, r1, #7
	movs	r5, #0x7f
	ands	r4, r5
	orrs	r4, r1
	strb	r4, [r3]
	mov	r0, sl
	adds	r0, #0x26
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r5, r7, #0
	adds	r5, #0x26
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	movs	r4, #4
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r6, #0xd
	rsbs	r6, r6, #0
	mov	r8, r6
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r3, #0x31
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x27
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r5, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	subs	r6, #0x70
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x28
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r5, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x29
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r5, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r5]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r3
	mov	r2, r8
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	movs	r2, #0x11
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	subs	r6, #0x60
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r2, #0x30
	ands	r0, r2
	orrs	r0, r1
	lsrs	r3, r3, #7
	lsls	r3, r3, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x2a
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r5, #1
	ldrb	r2, [r5]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r1, r0
	movs	r0, #6
	ands	r0, r3
	movs	r2, #7
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r3
	adds	r6, #8
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r3
	subs	r2, #0x5a
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r5]
	mov	r3, sl
	ldrh	r0, [r3, #0x2a]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x2a]
	ldr	r0, [pc, #0x278]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x2a]
	mov	r0, sl
	adds	r0, #0x2b
	ldrb	r3, [r0]
	adds	r5, #1
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r5]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	movs	r2, #9
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r3
	subs	r6, #0x18
	ands	r0, r6
	orrs	r0, r1
	lsrs	r3, r3, #6
	lsls	r3, r3, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x2c
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r5, #1
	ldrb	r2, [r5]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r1, r0
	movs	r0, #6
	ands	r0, r3
	movs	r2, #7
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0x38
	ands	r0, r3
	subs	r2, #0x32
	ands	r1, r2
	orrs	r1, r0
	lsrs	r3, r3, #6
	lsls	r3, r3, #6
	movs	r6, #0x3f
	ands	r1, r6
	orrs	r1, r3
	strb	r1, [r5]
	mov	r0, sl
	adds	r0, #0x2d
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r5, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r5]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r3
	mov	r2, r8
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r3
	movs	r3, #0x31
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r5]
	mov	r5, sl
	ldr	r1, [r5, #0x2c]
	movs	r0, #0xf0
	lsls	r0, r0, #0xa
	ands	r1, r0
	ldr	r0, [r7, #0x2c]
	ldr	r6, [pc, #0x1cc]
	ands	r0, r6
	orrs	r0, r1
	str	r0, [r7, #0x2c]
	mov	r0, sl
	adds	r0, #0x2e
	ldrb	r2, [r0]
	adds	r5, r7, #0
	adds	r5, #0x2e
	movs	r1, #4
	ands	r1, r2
	ldrb	r3, [r5]
	movs	r0, #5
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	movs	r3, #0x19
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	movs	r6, #0x61
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x2f
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1b
	movs	r2, #0x2f
	adds	r2, r2, r7
	mov	ip, r2
	lsrs	r0, r0, #0x1b
	ldrb	r1, [r2]
	movs	r2, #0x20
	rsbs	r2, r2, #0
	ands	r2, r1
	orrs	r2, r0
	movs	r0, #0x60
	ands	r0, r3
	ands	r2, r6
	orrs	r2, r0
	lsrs	r3, r3, #7
	mov	r5, sl
	adds	r5, #0x30
	ldrb	r1, [r5]
	movs	r6, #1
	ands	r1, r6
	lsls	r1, r1, #1
	orrs	r1, r3
	adds	r0, r1, #0
	ands	r0, r6
	lsls	r0, r0, #7
	movs	r3, #0x7f
	ands	r2, r3
	orrs	r2, r0
	mov	r6, ip
	strb	r2, [r6]
	lsrs	r1, r1, #1
	adds	r3, r7, #0
	adds	r3, #0x30
	movs	r0, #1
	ands	r1, r0
	ldrb	r2, [r3]
	subs	r0, #3
	ands	r0, r2
	orrs	r0, r1
	ldrb	r2, [r5]
	movs	r1, #6
	ands	r1, r2
	movs	r5, #7
	rsbs	r5, r5, #0
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	movs	r6, #0x19
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	subs	r5, #0x5a
	ands	r0, r5
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x31
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r5, r7, #0
	adds	r5, #0x31
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	subs	r6, #0xb0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x32
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r5, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x33
	ldrb	r1, [r0]
	lsls	r0, r1, #0x1e
	adds	r3, r7, #0
	adds	r3, #0x33
	lsrs	r0, r0, #0x1e
	ldrb	r2, [r3]
	ands	r4, r2
	orrs	r4, r0
	movs	r0, #0xc
	ands	r0, r1
	mov	r2, r8
	ands	r4, r2
	orrs	r4, r0
	movs	r0, #0x30
	ands	r0, r1
	movs	r5, #0x31
	rsbs	r5, r5, #0
	mov	ip, r5
	ands	r4, r5
	orrs	r4, r0
	lsrs	r1, r1, #6
	lsls	r1, r1, #6
	ands	r4, r6
	orrs	r4, r1
	strb	r4, [r3]
	mov	r0, sl
	adds	r0, #0x34
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x34
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r5, #0x2d
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	subs	r6, #0x4c
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r3, ip
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x35
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	b	.L080D4650
	.word	0xFFFFFE7F
	.word	0xFFFC3FFF
.L080D4650:
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x36
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r4]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r3
	movs	r2, #5
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	movs	r6, #0x19
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r2, #0x5c
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sl
	ldrh	r0, [r3, #0x36]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x36]
	ldr	r0, [pc, #0x3e8]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x36]
	mov	r0, sl
	adds	r0, #0x37
	ldrb	r3, [r0]
	movs	r4, #0x37
	adds	r4, r4, r7
	mov	r8, r4
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r6, #0x48
	ands	r0, r6
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x38
	ldrb	r1, [r4]
	movs	r2, #1
	ands	r1, r2
	lsls	r1, r1, #1
	orrs	r1, r3
	adds	r2, r1, #0
	movs	r3, #1
	ands	r2, r3
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r2
	mov	r2, r8
	strb	r0, [r2]
	lsrs	r1, r1, #1
	ands	r1, r3
	movs	r3, #0x38
	adds	r3, r3, r7
	mov	r8, r3
	ldrb	r2, [r3]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r1, r0
	ldrb	r3, [r4]
	movs	r0, #2
	ands	r0, r3
	movs	r2, #3
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0xc
	ands	r0, r3
	movs	r4, #0xd
	rsbs	r4, r4, #0
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #0x30
	ands	r0, r3
	mov	r6, ip
	ands	r1, r6
	orrs	r1, r0
	lsrs	r3, r3, #6
	lsls	r3, r3, #6
	movs	r0, #0x3f
	ands	r1, r0
	orrs	r1, r3
	mov	r2, r8
	strb	r1, [r2]
	mov	r0, sl
	adds	r0, #0x39
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x39
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x3a
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r4]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x1c
	ands	r1, r3
	movs	r2, #0x1d
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r2, #0x44
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sl
	ldrh	r0, [r3, #0x3a]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x3a]
	ldr	r0, [pc, #0x2e0]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x3a]
	mov	r0, sl
	adds	r0, #0x3b
	ldrb	r3, [r0]
	movs	r4, #0x3b
	adds	r4, r4, r7
	mov	r8, r4
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	subs	r6, #0x58
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x3c
	ldrb	r1, [r4]
	movs	r6, #1
	ands	r1, r6
	lsls	r1, r1, #1
	orrs	r1, r3
	adds	r2, r1, #0
	ands	r2, r6
	lsls	r2, r2, #7
	movs	r3, #0x7f
	ands	r0, r3
	orrs	r0, r2
	mov	r6, r8
	strb	r0, [r6]
	lsrs	r1, r1, #1
	movs	r0, #1
	ands	r1, r0
	adds	r3, r7, #0
	adds	r3, #0x3c
	ldrb	r2, [r3]
	subs	r0, #3
	ands	r0, r2
	orrs	r1, r0
	ldrb	r2, [r4]
	movs	r0, #6
	ands	r0, r2
	movs	r4, #7
	rsbs	r4, r4, #0
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r2
	movs	r6, #0x19
	rsbs	r6, r6, #0
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r2
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r3]
	mov	r3, sl
	ldrh	r0, [r3, #0x3c]
	movs	r1, #0xe0
	lsls	r1, r1, #2
	ands	r1, r0
	ldrh	r2, [r7, #0x3c]
	ldr	r0, [pc, #0x244]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x3c]
	mov	r0, sl
	adds	r0, #0x3d
	ldrb	r3, [r0]
	adds	r4, r7, #0
	adds	r4, #0x3d
	movs	r1, #0xc
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #0xd
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r3
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r4]
	mov	r0, sl
	ldr	r1, [r0, #0x3c]
	movs	r0, #0xf0
	lsls	r0, r0, #0xa
	ands	r1, r0
	ldr	r0, [r7, #0x3c]
	ldr	r2, [pc, #0x210]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r7, #0x3c]
	mov	r0, sl
	adds	r0, #0x3e
	ldrb	r2, [r0]
	adds	r4, #1
	movs	r1, #0xc
	ands	r1, r2
	ldrb	r3, [r4]
	movs	r0, #0xd
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r3, #0x3f
	ands	r0, r3
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x3f
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1e
	movs	r4, #0x3f
	adds	r4, r4, r7
	mov	r8, r4
	lsrs	r0, r0, #0x1e
	ldrb	r2, [r4]
	adds	r1, r5, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #4
	ands	r0, r3
	movs	r6, #5
	rsbs	r6, r6, #0
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r3
	movs	r2, #0x19
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	lsrs	r3, r3, #5
	mov	r4, sl
	adds	r4, #0x40
	ldrb	r0, [r4]
	movs	r6, #1
	ands	r0, r6
	lsls	r0, r0, #3
	orrs	r0, r3
	lsls	r3, r3, #5
	movs	r2, #0x1f
	ands	r1, r2
	orrs	r1, r3
	mov	r2, r8
	strb	r1, [r2]
	lsrs	r0, r0, #3
	ands	r0, r6
	adds	r3, r7, #0
	adds	r3, #0x40
	ldrb	r1, [r3]
	movs	r2, #2
	rsbs	r2, r2, #0
	ands	r2, r1
	orrs	r0, r2
	ldrb	r2, [r4]
	movs	r1, #6
	ands	r1, r2
	subs	r6, #8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	subs	r6, #0x12
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	ldrh	r1, [r4]
	movs	r0, #0xc0
	lsls	r0, r0, #1
	ands	r0, r1
	ldrh	r1, [r3]
	ldr	r2, [pc, #0x14c]
	ands	r2, r1
	orrs	r2, r0
	strh	r2, [r3]
	mov	r0, sl
	adds	r0, #0x41
	ldrb	r3, [r0]
	adds	r4, r7, #0
	adds	r4, #0x41
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sl
	ldr	r2, [r3, #0x40]
	movs	r0, #0xf0
	lsls	r0, r0, #9
	ands	r2, r0
	ldr	r0, [r7, #0x40]
	ldr	r1, [pc, #0x120]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r7, #0x40]
	mov	r0, sl
	adds	r0, #0x42
	ldrb	r1, [r0]
	adds	r3, r7, #0
	adds	r3, #0x42
	movs	r0, #6
	ands	r0, r1
	ldrb	r2, [r3]
	movs	r4, #7
	rsbs	r4, r4, #0
	ands	r4, r2
	orrs	r4, r0
	movs	r0, #0x18
	ands	r0, r1
	ands	r4, r6
	orrs	r4, r0
	movs	r0, #0x20
	ands	r0, r1
	subs	r6, #8
	ands	r4, r6
	orrs	r4, r0
	lsrs	r1, r1, #6
	lsls	r1, r1, #6
	movs	r0, #0x3f
	mov	r8, r0
	ands	r4, r0
	orrs	r4, r1
	strb	r4, [r3]
	mov	r0, sl
	adds	r0, #0x43
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x43
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	subs	r6, #0x10
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x44
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x45
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r6, #0x31
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x46
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, r8
	ands	r0, r6
	b	.L080D4A9C
	.word	0xFE7F0000
	.word	0xFC7FFFFF
	.word	0x3FFFFFFF
	.word	0x1FFFFFFC
	.byte	0xFE
	.byte	0xFF
.L080D4A9C:
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x47
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r6, #0x31
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x48
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x49
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r6, #0x31
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x4a
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x4b
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r6, #0x31
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x4c
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x4d
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r4]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r3
	movs	r2, #5
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	movs	r6, #9
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	subs	r2, #0xc
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	subs	r6, #0x18
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r2, #0x30
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sl
	ldr	r2, [r3, #0x4c]
	movs	r4, #3
	mov	r8, r4
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r2, r0
	ldr	r0, [r7, #0x4c]
	ldr	r1, [pc, #0x3e8]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r7, #0x4c]
	movs	r6, #0x4e
	add	r6, sl
	mov	sb, r6
	ldrb	r3, [r6]
	adds	r4, r7, #0
	adds	r4, #0x4e
	movs	r1, #2
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #3
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r3
	movs	r2, #0xd
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	movs	r6, #0x11
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r2, #0x54
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sb
	ldrh	r0, [r3]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0x39c]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	mov	r0, sl
	adds	r0, #0x4f
	ldrb	r3, [r0]
	movs	r4, #0x4f
	adds	r4, r4, r7
	mov	ip, r4
	movs	r1, #0xe
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #0xf
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r3
	subs	r6, #0x20
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	movs	r2, #0x41
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x50
	ldrb	r2, [r4]
	mov	r6, r8
	ands	r2, r6
	lsls	r2, r2, #1
	orrs	r2, r3
	adds	r1, r2, #0
	movs	r3, #1
	ands	r1, r3
	lsls	r1, r1, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r1
	mov	r1, ip
	strb	r0, [r1]
	lsrs	r2, r2, #1
	adds	r3, r7, #0
	adds	r3, #0x50
	mov	r6, r8
	ands	r2, r6
	ldrb	r1, [r3]
	adds	r0, r5, #0
	ands	r0, r1
	orrs	r0, r2
	ldrb	r2, [r4]
	movs	r1, #0xc
	ands	r1, r2
	movs	r4, #0xd
	rsbs	r4, r4, #0
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	movs	r6, #0x11
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	subs	r4, #0x54
	ands	r0, r4
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x51
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x51
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	movs	r3, #5
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	subs	r6, #0x98
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	subs	r3, #0x1c
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	mov	ip, r6
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x52
	str	r0, [sp, #8]
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r4, #1
	ldrb	r2, [r4]
	subs	r6, #0x41
	mov	r8, r6
	mov	r0, r8
	ands	r0, r2
	orrs	r1, r0
	movs	r0, #6
	ands	r0, r3
	movs	r2, #7
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r3
	subs	r6, #7
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x30
	ands	r0, r3
	subs	r2, #0x2a
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r4]
	ldr	r3, [sp, #8]
	ldrh	r0, [r3]
	movs	r1, #0xe0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0x278]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	mov	r0, sl
	adds	r0, #0x53
	ldrb	r2, [r0]
	adds	r4, #1
	movs	r1, #6
	ands	r1, r2
	ldrb	r3, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	subs	r6, #0x28
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, ip
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x54
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	movs	r3, #5
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	adds	r6, #0x28
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r3, #0xc
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	subs	r6, #0x58
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x55
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	movs	r3, #5
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	adds	r6, #0x48
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	subs	r3, #0x1c
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x56
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r4, #1
	ldrb	r3, [r4]
	mov	r0, r8
	ands	r0, r3
	orrs	r1, r0
	movs	r0, #6
	ands	r0, r2
	movs	r3, #7
	rsbs	r3, r3, #0
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r2
	movs	r6, #9
	rsbs	r6, r6, #0
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x30
	ands	r0, r2
	subs	r3, #0x2a
	ands	r1, r3
	orrs	r1, r0
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, ip
	ands	r1, r6
	orrs	r1, r2
	strb	r1, [r4]
	mov	r0, sl
	adds	r0, #0x57
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1e
	movs	r1, #0x57
	adds	r1, r1, r7
	mov	ip, r1
	lsrs	r0, r0, #0x1e
	ldrb	r2, [r1]
	adds	r1, r5, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0xc
	ands	r0, r3
	movs	r2, #0xd
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0x30
	ands	r0, r3
	movs	r4, #0x31
	rsbs	r4, r4, #0
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #0x40
	ands	r0, r3
	movs	r6, #0x41
	rsbs	r6, r6, #0
	ands	r1, r6
	orrs	r1, r0
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x58
	ldrb	r0, [r4]
	movs	r2, #1
	ands	r0, r2
	lsls	r0, r0, #1
	orrs	r0, r3
	adds	r2, r0, #0
	movs	r3, #1
	ands	r2, r3
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r1, r6
	orrs	r1, r2
	mov	r2, ip
	strb	r1, [r2]
	lsrs	r0, r0, #1
	ands	r0, r3
	adds	r3, r7, #0
	adds	r3, #0x58
	ldrb	r2, [r3]
	mov	r1, r8
	ands	r1, r2
	orrs	r0, r1
	ldrb	r2, [r4]
	movs	r1, #2
	ands	r1, r2
	movs	r4, #3
	rsbs	r4, r4, #0
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	subs	r6, #0x8c
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r4, #0xe
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	subs	r6, #0x54
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x59
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x59
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r4]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r3
	movs	r2, #5
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	adds	r6, #0x48
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r2, #0x5c
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sl
	ldr	r2, [r3, #0x58]
	movs	r0, #0xe0
	lsls	r0, r0, #0xa
	ands	r2, r0
	ldr	r0, [r7, #0x58]
	ldr	r1, [pc, #0x88]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r7, #0x58]
	movs	r4, #0x5a
	add	r4, sl
	mov	ip, r4
	ldrb	r3, [r4]
	adds	r4, r7, #0
	adds	r4, #0x5a
	movs	r1, #4
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #5
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	adds	r6, #0x10
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	movs	r2, #0x11
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	subs	r6, #0x18
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r2, #0x30
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, ip
	ldrh	r1, [r3]
	movs	r0, #0xc0
	lsls	r0, r0, #1
	ands	r0, r1
	ldrh	r1, [r4]
	ldr	r6, [pc, #0x28]
	ands	r6, r1
	orrs	r6, r0
	strh	r6, [r4]
	mov	r0, sl
	adds	r0, #0x5b
	ldrb	r3, [r0]
	movs	r1, #0x5b
	adds	r1, r1, r7
	mov	sb, r1
	movs	r1, #6
	ands	r1, r3
	mov	r4, sb
	ldrb	r2, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r2
	b	.L080D503C
	.word	0x7FFF0000
	.word	0xFE7FFFFE
	.word	0xFE3FFFFF
	.word	0x7FFFFFFF
	.byte	0xFC
	.byte	0xFF
.L080D503C:
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	movs	r6, #0x19
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x5c
	ldrb	r2, [r4]
	movs	r6, #1
	ands	r2, r6
	lsls	r2, r2, #1
	orrs	r2, r3
	adds	r1, r2, #0
	ands	r1, r6
	lsls	r1, r1, #7
	movs	r3, #0x7f
	ands	r0, r3
	orrs	r0, r1
	mov	r6, sb
	strb	r0, [r6]
	lsrs	r2, r2, #1
	adds	r3, r7, #0
	adds	r3, #0x5c
	movs	r0, #1
	ands	r2, r0
	ldrb	r1, [r3]
	mov	r0, r8
	ands	r0, r1
	orrs	r0, r2
	ldrb	r2, [r4]
	movs	r1, #6
	ands	r1, r2
	movs	r4, #7
	rsbs	r4, r4, #0
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	movs	r6, #0x19
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #5
	lsls	r2, r2, #5
	movs	r1, #0x1f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x5d
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x5d
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	adds	r6, #8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	subs	r3, #0x14
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r6, #0x30
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x5e
	ldrb	r2, [r0]
	lsls	r0, r2, #0x1f
	lsrs	r0, r0, #0x1f
	adds	r4, #1
	ldrb	r3, [r4]
	mov	r1, r8
	ands	r1, r3
	orrs	r0, r1
	movs	r1, #2
	ands	r1, r2
	movs	r3, #3
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	adds	r6, #0x3c
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	subs	r3, #6
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r6, #0xc
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	subs	r3, #0x18
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r6, #0x30
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x5f
	ldrb	r2, [r0]
	lsls	r0, r2, #0x1f
	lsrs	r0, r0, #0x1f
	adds	r3, r7, #0
	adds	r3, #0x5f
	ldrb	r1, [r3]
	mov	r4, r8
	ands	r4, r1
	orrs	r0, r4
	movs	r1, #2
	ands	r1, r2
	adds	r6, #0x3e
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	movs	r4, #5
	rsbs	r4, r4, #0
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	subs	r6, #6
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	subs	r4, #0x2c
	mov	ip, r4
	ands	r0, r4
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x60
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x60
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x61
	ldrb	r1, [r0]
	lsls	r0, r1, #0x1e
	adds	r3, r7, #0
	adds	r3, #0x61
	lsrs	r0, r0, #0x1e
	ldrb	r2, [r3]
	ands	r5, r2
	orrs	r5, r0
	movs	r0, #0xc
	ands	r0, r1
	movs	r2, #0xd
	rsbs	r2, r2, #0
	ands	r5, r2
	orrs	r5, r0
	movs	r0, #0x30
	ands	r0, r1
	ands	r5, r6
	orrs	r5, r0
	lsrs	r1, r1, #6
	lsls	r1, r1, #6
	movs	r4, #0x3f
	ands	r5, r4
	orrs	r5, r1
	strb	r5, [r3]
	mov	r0, sl
	adds	r0, #0x62
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r5, #0x62
	adds	r5, r5, r7
	mov	r8, r5
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	subs	r4, #0x43
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r5, #0xd
	rsbs	r5, r5, #0
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	mov	r1, r8
	strb	r0, [r1]
	mov	r0, sl
	adds	r0, #0x63
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r3, #0x63
	adds	r3, r3, r7
	mov	r8, r3
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r3]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	mov	r2, r8
	strb	r0, [r2]
	mov	r0, sl
	adds	r0, #0x64
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r3, #0x64
	adds	r3, r3, r7
	mov	r8, r3
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r3]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	mov	r1, r8
	strb	r0, [r1]
	mov	r0, sl
	adds	r0, #0x65
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r3, #0x65
	adds	r3, r3, r7
	mov	r8, r3
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r3]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	mov	r2, r8
	strb	r0, [r2]
	mov	r0, sl
	adds	r0, #0x66
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r3, #0x66
	adds	r3, r3, r7
	mov	r8, r3
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r3]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	mov	r1, r8
	strb	r0, [r1]
	mov	r0, sl
	adds	r0, #0x67
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r3, #0x67
	adds	r3, r3, r7
	mov	r8, r3
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r3]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	mov	r2, r8
	strb	r0, [r2]
	movs	r3, #0x68
	add	r3, sl
	mov	r8, r3
	ldrb	r2, [r3]
	lsls	r0, r2, #0x1e
	adds	r3, r7, #0
	adds	r3, #0x68
	lsrs	r0, r0, #0x1e
	ldrb	r1, [r3]
	ands	r4, r1
	orrs	r4, r0
	movs	r0, #0xc
	ands	r0, r2
	ands	r4, r5
	orrs	r4, r0
	movs	r0, #0x30
	ands	r0, r2
	ands	r4, r6
	orrs	r4, r0
	strb	r4, [r3]
	mov	r4, r8
	ldrh	r0, [r4]
	movs	r1, #0xff
	lsls	r1, r1, #6
	ands	r1, r0
	ldrh	r2, [r3]
	ldr	r4, [pc, #0x3e8]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r5, sl
	ldr	r1, [r5, #0x68]
	movs	r0, #0xff
	lsls	r0, r0, #0xe
	ands	r1, r0
	ldr	r0, [r7, #0x68]
	ldr	r6, [pc, #0x3d4]
	ands	r0, r6
	orrs	r0, r1
	str	r0, [r7, #0x68]
	mov	r0, sl
	adds	r0, #0x6a
	ldrh	r0, [r0]
	adds	r3, #2
	movs	r1, #0xff
	lsls	r1, r1, #6
	ands	r1, r0
	ldrh	r2, [r3]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, sl
	adds	r0, #0x6b
	ldrb	r0, [r0]
	lsrs	r0, r0, #6
	movs	r1, #0x6c
	add	r1, sl
	mov	r8, r1
	ldrb	r1, [r1]
	movs	r2, #0x3f
	ands	r1, r2
	lsls	r1, r1, #2
	orrs	r1, r0
	adds	r2, r1, #0
	movs	r3, #3
	ands	r2, r3
	adds	r5, r7, #0
	adds	r5, #0x6b
	lsls	r2, r2, #6
	ldrb	r3, [r5]
	movs	r0, #0x3f
	ands	r0, r3
	orrs	r0, r2
	strb	r0, [r5]
	lsrs	r1, r1, #2
	adds	r3, r7, #0
	adds	r3, #0x6c
	movs	r5, #0x3f
	ands	r1, r5
	ldrb	r2, [r3]
	subs	r5, #0x7f
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	mov	r6, r8
	ldrh	r0, [r6]
	movs	r1, #0xff
	lsls	r1, r1, #6
	ands	r1, r0
	ldrh	r2, [r3]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, sl
	ldr	r1, [r0, #0x6c]
	movs	r0, #0xff
	lsls	r0, r0, #0xe
	ands	r1, r0
	ldr	r0, [r7, #0x6c]
	ldr	r2, [pc, #0x350]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r7, #0x6c]
	mov	r0, sl
	adds	r0, #0x6e
	ldrh	r0, [r0]
	adds	r3, #2
	movs	r1, #0xff
	lsls	r1, r1, #6
	ands	r1, r0
	ldrh	r2, [r3]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, sl
	adds	r0, #0x6f
	ldrb	r0, [r0]
	lsrs	r0, r0, #6
	movs	r3, #0x70
	add	r3, sl
	mov	r8, r3
	ldrb	r1, [r3]
	movs	r6, #0x3f
	ands	r1, r6
	lsls	r1, r1, #2
	orrs	r1, r0
	adds	r2, r1, #0
	movs	r0, #3
	ands	r2, r0
	movs	r3, #0x6f
	adds	r3, r3, r7
	mov	ip, r3
	lsls	r2, r2, #6
	ldrb	r3, [r3]
	movs	r0, #0x3f
	ands	r0, r3
	orrs	r0, r2
	mov	r6, ip
	strb	r0, [r6]
	lsrs	r1, r1, #2
	adds	r3, r7, #0
	adds	r3, #0x70
	movs	r0, #0x3f
	ands	r1, r0
	ldrb	r2, [r3]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	mov	r1, r8
	ldrh	r0, [r1]
	movs	r1, #0xff
	lsls	r1, r1, #6
	ands	r1, r0
	ldrh	r2, [r3]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r2, sl
	ldr	r1, [r2, #0x70]
	movs	r0, #0xff
	lsls	r0, r0, #0xe
	ands	r1, r0
	ldr	r0, [r7, #0x70]
	ldr	r3, [pc, #0x2cc]
	ands	r0, r3
	orrs	r0, r1
	str	r0, [r7, #0x70]
	mov	r0, sl
	adds	r0, #0x72
	ldrh	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #0x72
	movs	r0, #0xff
	lsls	r0, r0, #6
	ands	r0, r1
	ldrh	r1, [r2]
	ands	r4, r1
	orrs	r4, r0
	strh	r4, [r2]
	mov	r0, sl
	adds	r0, #0x73
	ldrb	r0, [r0]
	lsrs	r0, r0, #6
	mov	r4, sl
	adds	r4, #0x74
	ldrb	r1, [r4]
	movs	r6, #0x3f
	ands	r1, r6
	lsls	r1, r1, #2
	orrs	r1, r0
	adds	r2, r1, #0
	movs	r0, #3
	ands	r2, r0
	movs	r3, #0x73
	adds	r3, r3, r7
	mov	r8, r3
	lsls	r2, r2, #6
	ldrb	r3, [r3]
	movs	r0, #0x3f
	ands	r0, r3
	orrs	r0, r2
	mov	r6, r8
	strb	r0, [r6]
	lsrs	r1, r1, #2
	adds	r3, r7, #0
	adds	r3, #0x74
	movs	r0, #0x3f
	ands	r1, r0
	ldrb	r0, [r3]
	ands	r5, r0
	orrs	r5, r1
	strb	r5, [r3]
	ldrh	r0, [r4]
	movs	r1, #0xe0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r3]
	ldr	r0, [pc, #0x264]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, sl
	adds	r0, #0x75
	ldrb	r2, [r0]
	adds	r4, r7, #0
	adds	r4, #0x75
	movs	r1, #6
	ands	r1, r2
	ldrb	r3, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	movs	r3, #9
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	movs	r5, #0x11
	rsbs	r5, r5, #0
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	movs	r6, #0x21
	rsbs	r6, r6, #0
	mov	r8, r6
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r3, #0x38
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r5, #0x7f
	ands	r0, r5
	orrs	r0, r2
	strb	r0, [r4]
	mov	r6, sl
	adds	r6, #0x76
	str	r6, [sp, #0x10]
	ldrb	r2, [r6]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r4, #1
	ldrb	r3, [r4]
	subs	r5, #0x81
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r1, r0
	movs	r0, #2
	ands	r0, r2
	movs	r3, #3
	rsbs	r3, r3, #0
	mov	ip, r3
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #4
	ands	r0, r2
	movs	r6, #5
	rsbs	r6, r6, #0
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r2
	subs	r3, #6
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #0x10
	ands	r0, r2
	subs	r6, #0xc
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x20
	ands	r0, r2
	mov	r3, r8
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #0x40
	ands	r0, r2
	subs	r6, #0x30
	ands	r1, r6
	orrs	r1, r0
	strb	r1, [r4]
	ldr	r1, [sp, #0x10]
	ldrh	r0, [r1]
	movs	r1, #0xf0
	lsls	r1, r1, #3
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0x1a4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	mov	r0, sl
	adds	r0, #0x77
	ldrb	r3, [r0]
	movs	r2, #0x77
	adds	r2, r2, r7
	mov	sb, r2
	movs	r1, #0x78
	ands	r1, r3
	ldrb	r2, [r2]
	movs	r0, #0x79
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x78
	ldrb	r2, [r4]
	movs	r1, #7
	lsls	r3, r3, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r3
	mov	r3, sb
	strb	r0, [r3]
	adds	r3, r7, #0
	adds	r3, #0x78
	ands	r2, r1
	ldrb	r1, [r3]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	ldrb	r2, [r4]
	movs	r1, #8
	ands	r1, r2
	movs	r4, #9
	rsbs	r4, r4, #0
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r6, #0x90
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	mov	r4, r8
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r6, #0x30
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x79
	ldrb	r2, [r0]
	lsls	r0, r2, #0x1f
	lsrs	r0, r0, #0x1f
	adds	r4, r7, #0
	adds	r4, #0x79
	ldrb	r3, [r4]
	adds	r1, r5, #0
	ands	r1, r3
	orrs	r0, r1
	movs	r1, #2
	ands	r1, r2
	mov	r3, ip
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	adds	r6, #0x3c
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	movs	r3, #9
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r6, #0xc
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r6, #0x30
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r4, sl
	adds	r4, #0x7a
	ldrb	r1, [r4]
	lsls	r1, r1, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r3, r7, #0
	adds	r3, #0x7a
	ldrb	r2, [r3]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r1, r0
	strb	r1, [r3]
	ldrh	r0, [r4]
	movs	r1, #0xff
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r3]
	ldr	r0, [pc, #0xa4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, sl
	adds	r0, #0x7b
	ldrb	r2, [r0]
	adds	r4, r7, #0
	adds	r4, #0x7b
	movs	r1, #2
	ands	r1, r2
	ldrb	r3, [r4]
	mov	r0, ip
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	movs	r3, #5
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	adds	r6, #0x38
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r3, #0xc
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r3, #0x30
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x7c
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r4, #1
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r1, r0
	movs	r0, #2
	ands	r0, r2
	mov	r3, ip
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #4
	ands	r0, r2
	subs	r6, #0x84
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r2
	movs	r3, #9
	rsbs	r3, r3, #0
	ands	r1, r3
	orrs	r1, r0
	lsrs	r2, r2, #4
	lsls	r2, r2, #4
	b	.L080D5794
	.word	0xFFFFC03F
	.word	0xFFC03FFF
	.word	0xFFFFFE3F
	.word	0xFFFFF87F
	.word	0xFFFFFE01
.L080D5794:
	movs	r0, #0xf
	ands	r1, r0
	orrs	r1, r2
	strb	r1, [r4]
	mov	r0, sl
	adds	r0, #0x7d
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1f
	lsrs	r0, r0, #0x1f
	adds	r4, #1
	ldrb	r1, [r4]
	ands	r5, r1
	orrs	r0, r5
	movs	r1, #0x1e
	ands	r1, r3
	movs	r2, #0x1f
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	mov	r5, r8
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r6, #0x3c
	ands	r0, r6
	orrs	r0, r1
	lsrs	r3, r3, #7
	lsls	r3, r3, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r4]
	mov	r5, sl
	adds	r5, #0x7e
	ldrb	r3, [r5]
	lsls	r1, r3, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r4]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r3
	movs	r2, #5
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	adds	r6, #0x38
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	subs	r2, #0xc
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r2, #0x30
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	ldrh	r0, [r5]
	movs	r1, #0xe0
	lsls	r1, r1, #2
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0x30]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	mov	r0, sl
	adds	r0, #0x7f
	ldrb	r1, [r0]
	lsrs	r1, r1, #2
	adds	r3, r7, #0
	adds	r3, #0x7f
	lsls	r1, r1, #2
	ldrb	r2, [r3]
	movs	r0, #3
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	adds	r0, r7, #0
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC7F
	.size func_080D3C8C, .-func_080D3C8C

@ ============================================================
@ func_080D5868   stan 0x080D60B0   ours 0x080D5868 (rom 0x0D5868)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D5868
	.type func_080D5868, %function
func_080D5868:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldrb	r1, [r5]
	lsls	r1, r1, #0x1a
	lsrs	r1, r1, #0x1a
	ldrb	r2, [r4]
	movs	r0, #0x40
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	ldrh	r0, [r5]
	movs	r1, #0xfe
	lsls	r1, r1, #5
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0x3d8]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	ldr	r2, [r5]
	movs	r0, #0xff
	lsls	r0, r0, #0xd
	ands	r2, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0x3c8]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r4]
	ldrb	r0, [r5, #2]
	movs	r1, #0x20
	ands	r1, r0
	ldrb	r2, [r4, #2]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #2]
	ldrh	r0, [r5, #2]
	movs	r1, #0xe0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r4, #2]
	ldr	r0, [pc, #0x3a8]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4, #2]
	ldrb	r3, [r5, #3]
	movs	r1, #2
	ands	r1, r3
	ldrb	r2, [r4, #3]
	movs	r0, #3
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x1c
	ands	r1, r3
	movs	r2, #0x1d
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #3]
	adds	r1, r4, #4
	adds	r0, r5, #4
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r0, r4, #0
	adds	r0, #0x18
	adds	r1, r5, #0
	adds	r1, #0x18
	bl	strcpy
	adds	r1, r4, #0
	adds	r1, #0x28
	adds	r0, r5, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x29
	ldrb	r0, [r0]
	adds	r1, #1
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x2a
	ldrb	r1, [r0]
	lsls	r1, r1, #0x1f
	adds	r3, r4, #0
	adds	r3, #0x2a
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r3]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	ldr	r0, [r5, #0x2c]
	str	r0, [r4, #0x2c]
	adds	r1, r4, #0
	adds	r1, #0x30
	adds	r0, r5, #0
	adds	r0, #0x30
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	adds	r1, r4, #0
	adds	r1, #0x38
	adds	r0, r5, #0
	adds	r0, #0x38
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	adds	r1, r4, #0
	adds	r1, #0x40
	adds	r0, r5, #0
	adds	r0, #0x40
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r1, r4, #0
	adds	r1, #0x48
	adds	r0, r5, #0
	adds	r0, #0x48
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	adds	r1, r4, #0
	adds	r1, #0x50
	adds	r0, r5, #0
	adds	r0, #0x50
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	adds	r1, r4, #0
	adds	r1, #0x58
	adds	r0, r5, #0
	adds	r0, #0x58
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r1, r4, #0
	adds	r1, #0x60
	adds	r0, r5, #0
	adds	r0, #0x60
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	adds	r1, r4, #0
	adds	r1, #0x68
	adds	r0, r5, #0
	adds	r0, #0x68
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	adds	r1, r4, #0
	adds	r1, #0x70
	adds	r0, r5, #0
	adds	r0, #0x70
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r1, r4, #0
	adds	r1, #0x84
	adds	r0, r5, #0
	adds	r0, #0x84
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	adds	r1, r4, #0
	adds	r1, #0x98
	adds	r0, r5, #0
	adds	r0, #0x98
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	adds	r1, r4, #0
	adds	r1, #0xb0
	adds	r0, r5, #0
	adds	r0, #0xb0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	adds	r1, r4, #0
	adds	r1, #0xc4
	adds	r0, r5, #0
	adds	r0, #0xc4
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r1, r4, #0
	adds	r1, #0xd8
	adds	r0, r5, #0
	adds	r0, #0xd8
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	adds	r1, r4, #0
	adds	r1, #0xf0
	adds	r0, r5, #0
	adds	r0, #0xf0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r0, #0x8c
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r0, #0x96
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r0, #0xa0
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r1, #0xaa
	lsls	r1, r1, #1
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0xb6
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r0, #0xc0
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r0, #0xca
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r0, #0xd4
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r0, #0xde
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r0, #0xe8
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0xfe
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r1, #0x84
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0x8a
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r0, #0x8f
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r0, #0x94
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r1, #0x99
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0x9f
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r1, #0xa4
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r0, #0xaf
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r0, #0xb4
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r1, #0xb9
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0xbf
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r1, #0xc4
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0xca
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r1, #0xcf
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0xd8
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0xe1
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0xea
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0xf3
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0xfc
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [pc, #0x44]
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0x87
	lsls	r1, r1, #3
	adds	r0, r4, r1
	adds	r1, r5, r1
	movs	r2, #0x38
	bl	memcpy
	movs	r0, #0x8e
	lsls	r0, r0, #3
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0x1c]
	adds	r5, r5, r0
	ldrb	r1, [r5]
	adds	r0, r4, r0
	strb	r1, [r0]
	adds	r0, r4, #0
	b	.L080D5C78
	.word	0xFFFFE03F
	.word	0xFFE01FFF
	.word	0xFFFFFE3F
	.word	0x00000414
	.word	0x00000474
.L080D5C78:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080D5868, .-func_080D5868

@ ============================================================
@ func_080D5C80   stan 0x080D64C8   ours 0x080D5C80 (rom 0x0D5C80)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D5C80
	.type func_080D5C80, %function
func_080D5C80:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	strcpy
	ldrh	r1, [r5, #0x10]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrh	r2, [r4, #0x10]
	ldr	r0, [pc, #0x90]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4, #0x10]
	ldrb	r3, [r5, #0x11]
	movs	r1, #4
	ands	r1, r3
	ldrb	r2, [r4, #0x11]
	movs	r0, #5
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	movs	r2, #9
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	subs	r2, #8
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #0x11]
	adds	r3, r4, #0
	adds	r3, #0x14
	movs	r1, #0xa
	adds	r2, r5, #0
	adds	r2, #0x14
	movs	r6, #1
	rsbs	r6, r6, #0
.L080D5CD0:
	ldm	r2!, {r0}
	stm	r3!, {r0}
	subs	r1, #1
	cmp	r1, r6
	bne	.L080D5CD0
	adds	r0, r4, #0
	adds	r0, #0x40
	adds	r1, r5, #0
	adds	r1, #0x40
	movs	r2, #0xd0
	lsls	r2, r2, #1
	bl	memcpy
	movs	r1, #0xf0
	lsls	r1, r1, #1
	adds	r0, r4, r1
	adds	r1, r5, r1
	movs	r2, #0x87
	lsls	r2, r2, #2
	bl	memcpy
	movs	r1, #0xff
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	bl	func_080D5E5C
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	adds	r1, r5, r1
	bl	func_080D5D34
	ldr	r1, [pc, #0x18]
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldr	r2, [pc, #0x18]
	bl	memcpy
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x000005DC
	.word	0x000009C8
	.word	0x000010CC
	.size func_080D5C80, .-func_080D5C80

@ ============================================================
@ func_080D5D34   stan 0x080D657C   ours 0x080D5D34 (rom 0x0D5D34)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D5D34
	.type func_080D5D34, %function
func_080D5D34:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldrb	r1, [r4]
	lsls	r1, r1, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r6]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r6]
	ldrh	r0, [r4]
	ldr	r1, [pc, #0xe8]
	ands	r1, r0
	ldrh	r2, [r6]
	ldr	r0, [pc, #0xe4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r6]
	ldrb	r3, [r4, #1]
	movs	r1, #8
	ands	r1, r3
	ldrb	r2, [r6, #1]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	movs	r2, #0x11
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r6, #1]
	ldr	r2, [r4]
	ldr	r0, [pc, #0xc0]
	ands	r2, r0
	ldr	r0, [r6]
	ldr	r1, [pc, #0xc0]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r6]
	ldrb	r2, [r4, #3]
	movs	r1, #0x60
	ands	r1, r2
	ldrb	r3, [r6, #3]
	movs	r0, #0x61
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r6, #3]
	ldrb	r1, [r4, #4]
	lsls	r1, r1, #0x1c
	lsrs	r1, r1, #0x1c
	ldrb	r2, [r6, #4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r6, #4]
	ldrh	r0, [r4, #4]
	ldr	r1, [pc, #0x8c]
	ands	r1, r0
	ldrh	r2, [r6, #4]
	ldr	r0, [pc, #0x88]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r6, #4]
	ldr	r2, [r4, #4]
	ldr	r0, [pc, #0x84]
	ands	r2, r0
	ldr	r0, [r6, #4]
	ldr	r1, [pc, #0x80]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r6, #4]
	adds	r2, r6, #7
	movs	r3, #1
	adds	r1, r4, #7
	movs	r5, #1
	rsbs	r5, r5, #0
.L080D5DE6:
	ldrb	r0, [r1]
	strb	r0, [r2]
	adds	r2, #1
	adds	r1, #1
	subs	r3, #1
	cmp	r3, r5
	bne	.L080D5DE6
	adds	r0, r6, #0
	adds	r0, #0xc
	adds	r1, r4, #0
	adds	r1, #0xc
	bl	strcpy
	adds	r0, r6, #0
	adds	r0, #0x1c
	adds	r1, r4, #0
	adds	r1, #0x1c
	bl	strcpy
	adds	r5, r6, #0
	adds	r5, #0x2c
	movs	r7, #0xf
	adds	r4, #0x2c
	movs	r0, #1
	rsbs	r0, r0, #0
	mov	r8, r0
.L080D5E1A:
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #0x3c
	bl	memcpy
	adds	r5, #0x3c
	adds	r4, #0x3c
	subs	r7, #1
	cmp	r7, r8
	bne	.L080D5E1A
	adds	r0, r6, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000007FE
	.word	0xFFFFF801
	.word	0x1FFFE000
	.word	0xE0001FFF
	.word	0x00003FF0
	.word	0xFFFFC00F
	.word	0x00FFC000
	.word	0xFF003FFF
	.size func_080D5D34, .-func_080D5D34

@ ============================================================
@ func_080D5E5C   stan 0x080D66A4   ours 0x080D5E5C (rom 0x0D5E5C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D5E5C
	.type func_080D5E5C, %function
func_080D5E5C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r4, r0, #0
	adds	r6, r1, #0
	ldrb	r1, [r6]
	lsls	r1, r1, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r4]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	ldrh	r0, [r6]
	ldr	r1, [pc, #0xf4]
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0xf4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	ldrb	r0, [r6, #1]
	movs	r1, #8
	ands	r1, r0
	ldrb	r2, [r4, #1]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #1]
	ldr	r2, [r6]
	movs	r0, #0xff
	lsls	r0, r0, #0xc
	ands	r2, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0xd4]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r4]
	ldrb	r2, [r6, #2]
	movs	r1, #0x10
	ands	r1, r2
	ldrb	r3, [r4, #2]
	movs	r0, #0x11
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #5
	lsls	r2, r2, #5
	movs	r1, #0x1f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4, #2]
	ldrb	r2, [r6, #3]
	ldrb	r0, [r6, #4]
	movs	r3, #3
	ands	r0, r3
	lsrs	r1, r2, #8
	strb	r2, [r4, #3]
	orrs	r1, r0
	ands	r1, r3
	ldrb	r2, [r4, #4]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #4]
	adds	r0, r4, #0
	adds	r0, #8
	adds	r1, r6, #0
	adds	r1, #8
	bl	strcpy
	movs	r0, #0x18
	adds	r0, r0, r4
	mov	ip, r0
	movs	r1, #7
	mov	r8, r1
	adds	r2, r6, #0
	adds	r2, #0x18
	movs	r3, #1
	rsbs	r3, r3, #0
	mov	sb, r3
.L080D5F06:
	mov	r1, ip
	adds	r0, r2, #0
	ldm	r0!, {r3, r5, r7}
	stm	r1!, {r3, r5, r7}
	ldm	r0!, {r3, r5, r7}
	stm	r1!, {r3, r5, r7}
	ldm	r0!, {r3, r5, r7}
	stm	r1!, {r3, r5, r7}
	ldm	r0!, {r3, r5, r7}
	stm	r1!, {r3, r5, r7}
	movs	r5, #0x30
	add	ip, r5
	adds	r2, #0x30
	movs	r7, #1
	rsbs	r7, r7, #0
	add	r8, r7
	cmp	r8, sb
	bne	.L080D5F06
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r3, r4, r0
	movs	r1, #7
	mov	r8, r1
	adds	r2, r6, r0
	adds	r5, r7, #0
	mov	sb, r5
.L080D5F3A:
	adds	r1, r3, #0
	adds	r0, r2, #0
	ldm	r0!, {r5, r7}
	stm	r1!, {r5, r7}
	adds	r3, #8
	adds	r2, #8
	movs	r7, #1
	rsbs	r7, r7, #0
	add	r8, r7
	cmp	r8, sb
	bne	.L080D5F3A
	movs	r0, #0xec
	lsls	r0, r0, #1
	adds	r2, r4, r0
	movs	r3, #1
	adds	r1, r6, r0
	adds	r5, r7, #0
.L080D5F5C:
	ldm	r1!, {r0}
	stm	r2!, {r0}
	subs	r3, #1
	cmp	r3, r5
	bne	.L080D5F5C
	adds	r0, r4, #0
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000007FE
	.word	0xFFFFF801
	.word	0xFFF00FFF
	.size func_080D5E5C, .-func_080D5E5C

@ ============================================================
@ func_080D5F80   stan 0x080D67C8   ours 0x080D5F80 (rom 0x0D5F80)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D5F80
	.type func_080D5F80, %function
func_080D5F80:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	sub_080D6004
	ldrb	r0, [r5, #0x1c]
	strb	r0, [r4, #0x1c]
	ldrb	r3, [r5, #0x1d]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r4, #0x1d]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #2
	ands	r1, r3
	movs	r2, #3
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #0x1d]
	ldr	r0, [r5, #0x20]
	str	r0, [r4, #0x20]
	ldr	r0, [r5, #0x24]
	ldr	r1, [r5, #0x28]
	str	r0, [r4, #0x24]
	str	r1, [r4, #0x28]
	ldrh	r1, [r5, #0x2c]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrh	r2, [r4, #0x2c]
	ldr	r0, [pc, #0x38]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4, #0x2c]
	adds	r0, r5, #0
	adds	r0, #0x2d
	ldrb	r0, [r0]
	adds	r3, r4, #0
	adds	r3, #0x2d
	movs	r1, #0x1c
	ands	r1, r0
	ldrb	r2, [r3]
	movs	r0, #0x1d
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	ldr	r2, [r5, #0x2c]
	movs	r0, #0xff
	lsls	r0, r0, #0xd
	ands	r2, r0
	ldr	r0, [r4, #0x2c]
	ldr	r1, [pc, #0x10]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r4, #0x2c]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0xFFE01FFF
	.word	0x1C04B530
	.word	0x1C211C0D
	.word	0xC80C1C28
	.word	0x1C20C10C
	.word	0x1C293008
	.word	0xF7FD3108
	.word	0x8B29F961
	.word	0x0D890589
	.word	0x48128B22
	.word	0x43084010
	.word	0x7E6B8320
	.word	0x40192104
	.word	0x20057E62
	.word	0x40104240
	.word	0x21084308
	.word	0x22094019
	.word	0x40104252
	.word	0x21104308
	.word	0x3A084019
	.word	0x43084010
	.word	0x69AA7660
	.word	0x034020FF
	.word	0x69A04002
	.word	0x40084904
	.word	0x61A04310
	.word	0xBC301C20
	.word	0x4708BC02
	.word	0xFFFFFC00
	.word	0xFFE01FFF
	.size func_080D5F80, .-func_080D5F80

@ ============================================================
@ func_080D6078   stan 0x080D68C0   ours 0x080D6078 (rom 0x0D6078)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6078
	.type func_080D6078, %function
func_080D6078:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r7, r0, #0
	mov	r8, r1
	bl	strcpy
	adds	r0, r7, #0
	adds	r0, #0x10
	mov	r1, r8
	adds	r1, #0x10
	bl	strcpy
	adds	r1, r7, #0
	adds	r1, #0x20
	mov	r0, r8
	adds	r0, #0x20
	ldrb	r0, [r0]
	strb	r0, [r1]
	adds	r1, #4
	mov	r0, r8
	adds	r0, #0x24
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r3, r7, #0
	adds	r3, #0x2c
	movs	r1, #5
	mov	r2, r8
	adds	r2, #0x2c
	movs	r4, #1
	rsbs	r4, r4, #0
.L080D60B6:
	ldm	r2!, {r0}
	stm	r3!, {r0}
	subs	r1, #1
	cmp	r1, r4
	bne	.L080D60B6
	mov	r4, r8
	adds	r4, #0x44
	ldrb	r3, [r4]
	lsls	r1, r3, #0x1c
	adds	r5, r7, #0
	adds	r5, #0x44
	lsrs	r1, r1, #0x1c
	ldrb	r2, [r5]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	movs	r2, #0x11
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	subs	r2, #0x10
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r2, #0x20
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r5]
	ldrh	r0, [r4]
	movs	r1, #0xff
	lsls	r1, r1, #7
	ands	r1, r0
	ldrh	r2, [r5]
	ldr	r4, [pc, #0x118]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r5]
	mov	r0, r8
	ldr	r2, [r0, #0x44]
	movs	r0, #0xff
	lsls	r0, r0, #0xf
	ands	r2, r0
	ldr	r0, [r7, #0x44]
	ldr	r1, [pc, #0x108]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r7, #0x44]
	mov	r0, r8
	adds	r0, #0x46
	ldrh	r0, [r0]
	adds	r3, r7, #0
	adds	r3, #0x46
	movs	r1, #0xff
	lsls	r1, r1, #7
	ands	r1, r0
	ldrh	r2, [r3]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, r8
	adds	r0, #0x47
	ldrb	r1, [r0]
	lsrs	r1, r1, #7
	mov	r2, r8
	ldr	r3, [r2, #0x48]
	ldr	r5, [pc, #0xdc]
	adds	r6, r7, #0
	adds	r6, #0x47
	lsls	r1, r1, #7
	ldrb	r2, [r6]
	movs	r0, #0x7f
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r6]
	ands	r3, r5
	ldr	r0, [r7, #0x48]
	movs	r1, #0xe0
	lsls	r1, r1, #0x18
	ands	r0, r1
	orrs	r0, r3
	str	r0, [r7, #0x48]
	mov	r0, r8
	adds	r0, #0x4b
	ldrb	r1, [r0]
	lsrs	r1, r1, #5
	adds	r3, r7, #0
	adds	r3, #0x4b
	lsls	r1, r1, #5
	ldrb	r2, [r3]
	movs	r5, #0x1f
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	mov	r6, r8
	adds	r6, #0x4c
	ldrb	r1, [r6]
	lsls	r1, r1, #0x19
	adds	r3, #1
	lsrs	r1, r1, #0x19
	ldrb	r2, [r3]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	ldrh	r1, [r6]
	movs	r0, #0xff
	lsls	r0, r0, #7
	ands	r0, r1
	ldrh	r1, [r3]
	ands	r4, r1
	orrs	r4, r0
	strh	r4, [r3]
	mov	r3, r8
	ldr	r2, [r3, #0x4c]
	lsrs	r2, r2, #0xf
	mov	r0, r8
	adds	r0, #0x50
	ldrh	r4, [r0]
	ldr	r6, [pc, #0x74]
	ands	r4, r6
	lsrs	r3, r2, #0x11
	lsls	r2, r2, #0xf
	ldr	r0, [r7, #0x4c]
	ldr	r1, [pc, #0x6c]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r7, #0x4c]
	orrs	r3, r4
	adds	r2, r7, #0
	adds	r2, #0x50
	ands	r3, r6
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x60]
	ands	r0, r1
	orrs	r0, r3
	strh	r0, [r2]
	mov	r0, r8
	adds	r0, #0x51
	ldrb	r0, [r0]
	lsrs	r0, r0, #5
	adds	r2, #1
	lsls	r0, r0, #5
	ldrb	r1, [r2]
	ands	r5, r1
	orrs	r5, r0
	strb	r5, [r2]
	adds	r1, r7, #0
	adds	r1, #0x54
	mov	r0, r8
	adds	r0, #0x54
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r0, r7, #0
	adds	r0, #0x5c
	mov	r1, r8
	adds	r1, #0x5c
	movs	r2, #2
	bl	memcpy
	adds	r0, r7, #0
	adds	r0, #0x60
	mov	r1, r8
	adds	r1, #0x60
	bl	func_080D6238
	adds	r0, r7, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFF807F
	.word	0xFF807FFF
	.word	0x1FFFFFFF
	.word	0x00001FFF
	.word	0x00007FFF
	.word	0xFFFFE000
	.size func_080D6078, .-func_080D6078

@ ============================================================
@ func_080D6238   stan 0x080D6A80   ours 0x080D6238 (rom 0x0D6238)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6238
	.type func_080D6238, %function
func_080D6238:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r7, r0, #0
	adds	r4, r1, #0
	movs	r0, #0
	adds	r2, r7, #0
	stm	r2!, {r0}
	adds	r0, r4, #0
	ldm	r0!, {r5}
	lsls	r1, r5, #2
	adds	r1, r1, r0
	adds	r3, r0, #0
	cmp	r3, r1
	beq	.L080D6268
.L080D6258:
	cmp	r2, #0
	beq	.L080D6260
	ldr	r0, [r3]
	str	r0, [r2]
.L080D6260:
	adds	r3, #4
	adds	r2, #4
	cmp	r3, r1
	bne	.L080D6258
.L080D6268:
	str	r5, [r7]
	movs	r0, #0x24
	adds	r0, r0, r7
	mov	sb, r0
	movs	r0, #0
	str	r0, [r7, #0x24]
	ldr	r1, [r4, #0x24]
	mov	r8, r1
	adds	r1, r4, #0
	adds	r1, #0x28
	mov	r2, r8
	lsls	r0, r2, #1
	adds	r6, r0, r1
	adds	r4, r1, #0
	adds	r5, r7, #0
	adds	r5, #0x28
	cmp	r4, r6
	beq	.L080D62A2
.L080D628C:
	cmp	r5, #0
	beq	.L080D629A
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	memcpy
.L080D629A:
	adds	r4, #2
	adds	r5, #2
	cmp	r4, r6
	bne	.L080D628C
.L080D62A2:
	mov	r0, r8
	mov	r1, sb
	str	r0, [r1]
	adds	r0, r7, #0
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D6238, .-func_080D6238

@ ============================================================
@ func_080D62B8   stan 0x080D6B00   ours 0x080D62B8 (rom 0x0D62B8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D62B8
	.type func_080D62B8, %function
func_080D62B8:
	push	{lr}
	adds	r3, r0, #0
	ldr	r0, [r3, #0x24]
	lsls	r0, r0, #1
	adds	r0, r0, r3
	adds	r0, #0x28
	adds	r2, r3, #0
	adds	r2, #0x28
	cmp	r2, r0
	beq	.L080D62D2
.L080D62CC:
	adds	r2, #2
	cmp	r2, r0
	bne	.L080D62CC
.L080D62D2:
	ldr	r0, [r3]
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r3, r0
	adds	r0, r3, #4
	cmp	r0, r2
	beq	.L080D62E6
.L080D62E0:
	adds	r0, #4
	cmp	r0, r2
	bne	.L080D62E0
.L080D62E6:
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080D62F4
	adds	r0, r3, #0
	bl	sub_08000608
.L080D62F4:
	pop	{r0}
	bx	r0
	.size func_080D62B8, .-func_080D62B8

@ ============================================================
@ func_080D62F8   stan 0x080D6B40   ours 0x080D62F8 (rom 0x0D62F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D62F8
	.type func_080D62F8, %function
func_080D62F8:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [r6]
	str	r0, [r5]
	ldrb	r3, [r6, #4]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r5, #4]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #2
	ands	r1, r3
	movs	r2, #3
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r5, #4]
	movs	r0, #8
	adds	r0, r0, r5
	mov	ip, r0
	movs	r0, #0
	str	r0, [r5, #8]
	ldr	r7, [r6, #8]
	adds	r1, r6, #0
	adds	r1, #0xc
	lsls	r0, r7, #3
	adds	r4, r0, r1
	adds	r2, r1, #0
	adds	r3, r5, #0
	adds	r3, #0xc
	cmp	r2, r4
	beq	.L080D6352
.L080D633E:
	cmp	r3, #0
	beq	.L080D634A
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	str	r0, [r3]
	str	r1, [r3, #4]
.L080D634A:
	adds	r2, #8
	adds	r3, #8
	cmp	r2, r4
	bne	.L080D633E
.L080D6352:
	mov	r2, ip
	str	r7, [r2]
	movs	r0, #0xfc
	adds	r0, r0, r5
	mov	ip, r0
	adds	r1, r6, #0
	adds	r1, #0xfc
	movs	r0, #0
	mov	r2, ip
	str	r0, [r2]
	ldr	r7, [r1]
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r1, r6, r0
	lsls	r0, r7, #3
	adds	r4, r0, r1
	adds	r2, r1, #0
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r3, r5, r0
	cmp	r2, r4
	beq	.L080D6392
.L080D637E:
	cmp	r3, #0
	beq	.L080D638A
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	str	r0, [r3]
	str	r1, [r3, #4]
.L080D638A:
	adds	r2, #8
	adds	r3, #8
	cmp	r2, r4
	bne	.L080D637E
.L080D6392:
	mov	r2, ip
	str	r7, [r2]
	movs	r0, #0x90
	lsls	r0, r0, #1
	adds	r2, r5, r0
	adds	r0, r6, r0
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [r2]
	str	r1, [r2, #4]
	movs	r0, #0x94
	lsls	r0, r0, #1
	adds	r2, r5, r0
	adds	r0, r6, r0
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [r2]
	str	r1, [r2, #4]
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D62F8, .-func_080D62F8

@ ============================================================
@ func_080D63C0   stan 0x080D6C08   ours 0x080D63C0 (rom 0x0D63C0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D63C0
	.type func_080D63C0, %function
func_080D63C0:
	push	{r4, lr}
	adds	r2, r0, #0
	adds	r3, r1, #0
	adds	r1, r2, #0
	adds	r1, #0xfc
	ldr	r0, [r1]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	movs	r4, #0x80
	lsls	r4, r4, #1
	adds	r0, r2, r4
	cmp	r0, r1
	beq	.L080D63E2
.L080D63DC:
	adds	r0, #8
	cmp	r0, r1
	bne	.L080D63DC
.L080D63E2:
	adds	r1, r2, #0
	adds	r1, #8
	ldr	r0, [r2, #8]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	adds	r0, r2, #0
	adds	r0, #0xc
	cmp	r0, r1
	beq	.L080D63FC
.L080D63F6:
	adds	r0, #8
	cmp	r0, r1
	bne	.L080D63F6
.L080D63FC:
	movs	r0, #1
	ands	r0, r3
	cmp	r0, #0
	beq	.L080D640A
	adds	r0, r2, #0
	bl	sub_08000608
.L080D640A:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D63C0, .-func_080D63C0

@ ============================================================
@ func_080D6410   stan 0x080D6C58   ours 0x080D6410 (rom 0x0D6410)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6410
	.type func_080D6410, %function
func_080D6410:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	mov	sb, r0
	adds	r5, r1, #0
	str	r0, [sp, #0x10]
	add	r1, sp, #4
	mov	sl, r1
	ldr	r0, [pc, #0x100]
	bl	sub_080005D4
	adds	r6, r5, #4
	movs	r1, #0x14
	adds	r1, r1, r5
	mov	r8, r1
	adds	r4, r5, #0
	adds	r4, #0x28
	adds	r7, r0, #0
	adds	r0, r5, #0
	adds	r0, #0x24
	ldrb	r5, [r0]
	ldr	r0, [pc, #0xe8]
	str	r0, [r7]
	ldr	r0, [pc, #0xe8]
	bl	sub_080005D4
	str	r4, [sp]
	adds	r1, r6, #0
	mov	r2, r8
	adds	r3, r5, #0
	bl	func_08010338
	adds	r1, r0, #0
	str	r1, [r7, #4]
	adds	r0, r7, #0
	adds	r0, #8
	bl	sub_0803F478
	movs	r0, #0xd9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	movs	r3, #0
	movs	r0, #1
	strb	r0, [r1]
	movs	r0, #0xda
	lsls	r0, r0, #2
	adds	r1, r7, r0
	movs	r0, #0xab
	str	r0, [r1]
	movs	r0, #0xdb
	lsls	r0, r0, #2
	adds	r1, r7, r0
	strb	r3, [r1]
	movs	r0, #0x1d
	str	r0, [r1, #4]
	movs	r1, #0xdd
	lsls	r1, r1, #2
	adds	r2, r7, r1
	ldrb	r1, [r2]
	subs	r0, #0x3d
	ands	r0, r1
	movs	r1, #6
	orrs	r0, r1
	strb	r0, [r2]
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x98]
	ands	r0, r1
	strh	r0, [r2]
	movs	r1, #0xde
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r3, [r0]
	adds	r1, #0x14
	adds	r0, r7, r1
	str	r3, [r0]
	movs	r1, #0x9a
	lsls	r1, r1, #3
	adds	r0, r7, r1
	str	r3, [r0]
	ldr	r0, [pc, #0x80]
	adds	r4, r7, r0
	movs	r5, #5
	add	r1, sp, #8
	mov	r8, r1
	movs	r6, #1
	rsbs	r6, r6, #0
.L080D64C2:
	adds	r0, r4, #0
	bl	func_080D38E8
	adds	r4, #0xc
	subs	r5, #1
	cmp	r5, r6
	bne	.L080D64C2
	ldr	r0, [pc, #0x68]
	adds	r4, r7, r0
	movs	r5, #3
	movs	r6, #1
	rsbs	r6, r6, #0
.L080D64DA:
	adds	r0, r4, #0
	bl	func_080D3884
	adds	r4, #0xc
	subs	r5, #1
	cmp	r5, r6
	bne	.L080D64DA
	ldr	r0, [pc, #0x54]
	str	r7, [r0]
	mov	r1, sl
	str	r7, [r1]
	ldr	r2, [sp, #4]
	add	r0, sp, #4
	str	r0, [sp, #8]
	mov	r1, r8
	str	r2, [r1, #4]
	ldr	r1, [sp, #8]
	movs	r0, #0
	str	r0, [r1]
	ldr	r0, [sp, #0x10]
	str	r2, [r0]
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080D6516
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D6516:
	mov	r0, sb
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000554
	.word	0x080E5038
	.word	0x000034F4
	.word	0xFFFFF81F
	.word	0x000004DC
	.word	0x00000524
	.word	0x0300040C
	.word	0xF72AB500
	.word	0xBC01F961
	.word	0x00004700
	.size func_080D6410, .-func_080D6410

@ ============================================================
@ func_080D6550   stan 0x080D6D98   ours 0x080D6550 (rom 0x0D6550)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6550
	.type func_080D6550, %function
func_080D6550:
	push	{lr}
	adds	r3, r0, #0
	lsls	r1, r1, #2
	subs	r1, #4
	adds	r1, r3, r1
	str	r2, [r1]
	cmp	r1, r3
	beq	.L080D656A
.L080D6560:
	adds	r0, r1, #0
	subs	r1, #4
	str	r0, [r1]
	cmp	r1, r3
	bne	.L080D6560
.L080D656A:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_080D6550, .-func_080D6550

@ ============================================================
@ func_080D6570   stan 0x080D6DB8   ours 0x080D6570 (rom 0x0D6570)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6570
	.type func_080D6570, %function
func_080D6570:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r7, r0, #0
	ldr	r0, [r7, #0xc]
	ldr	r2, [r7]
	subs	r0, r0, r2
	asrs	r0, r0, #3
	cmp	r0, r1
	bhs	.L080D6640
	ldr	r3, [r7, #4]
	subs	r0, r3, r2
	asrs	r0, r0, #3
	mov	sl, r0
	cmp	r2, #0
	beq	.L080D660C
	adds	r5, r2, #0
	adds	r6, r3, #0
	cmp	r1, #0
	beq	.L080D65B2
	lsls	r4, r1, #3
	adds	r0, r4, #0
	bl	malloc
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D65B6
	mov	r0, r8
	bl	func_080D3378
	b	.L080D65B6
.L080D65B2:
	movs	r0, #0
	mov	r8, r0
.L080D65B6:
	mov	sb, r0
	mov	r4, sb
	mov	r0, sl
	lsls	r0, r0, #3
	mov	sl, r0
	cmp	r5, r6
	beq	.L080D65E0
.L080D65C4:
	cmp	r4, #0
	beq	.L080D65D8
	adds	r0, r4, #0
	bl	sub_08007130
	ldr	r1, [r5, #4]
	adds	r0, r4, #0
	bl	func_08007464
	str	r0, [r4, #4]
.L080D65D8:
	adds	r5, #8
	adds	r4, #8
	cmp	r5, r6
	bne	.L080D65C4
.L080D65E0:
	mov	r6, sb
	ldr	r5, [r7, #4]
	ldr	r4, [r7]
	cmp	r4, r5
	beq	.L080D6600
.L080D65EA:
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	adds	r4, #8
	cmp	r4, r5
	bne	.L080D65EA
.L080D6600:
	ldr	r0, [r7]
	cmp	r0, #0
	beq	.L080D6632
	bl	free
	b	.L080D6632
.L080D660C:
	cmp	r1, #0
	beq	.L080D6626
	lsls	r4, r1, #3
	adds	r0, r4, #0
	bl	malloc
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D662A
	mov	r0, r8
	bl	func_080D3378
	b	.L080D662A
.L080D6626:
	movs	r0, #0
	mov	r8, r0
.L080D662A:
	adds	r6, r0, #0
	mov	r1, sl
	lsls	r1, r1, #3
	mov	sl, r1
.L080D6632:
	mov	r2, sl
	adds	r0, r2, r6
	mov	r2, r8
	adds	r1, r2, r6
	str	r6, [r7]
	str	r0, [r7, #4]
	str	r1, [r7, #0xc]
.L080D6640:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080D6570, .-func_080D6570

@ ============================================================
@ func_080D6650   stan 0x080D6E98   ours 0x080D6650 (rom 0x0D6650)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6650
	.type func_080D6650, %function
func_080D6650:
	movs	r1, #1
	rsbs	r1, r1, #0
	str	r1, [r0, #4]
	str	r1, [r0, #8]
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	strb	r2, [r0, #1]
	bx	lr
	movs	r0, r0
	.size func_080D6650, .-func_080D6650

@ ============================================================
@ func_080D6664   stan 0x080D6EAC   ours 0x080D6664 (rom 0x0D6664)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6664
	.type func_080D6664, %function
func_080D6664:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, r4, #4
	bl	func_080D6650
	adds	r0, r4, #0
	adds	r0, #0x10
	bl	func_080D6650
	movs	r1, #0
	movs	r0, #1
	strb	r0, [r4]
	strb	r1, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D6664, .-func_080D6664

@ ============================================================
@ func_080D6684   stan 0x080D6ECC   ours 0x080D6684 (rom 0x0D6684)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6684
	.type func_080D6684, %function
func_080D6684:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, r4, #4
	bl	func_080D6664
	adds	r0, r4, #0
	adds	r0, #0x20
	bl	func_080D6664
	movs	r1, #0
	movs	r0, #1
	strb	r0, [r4]
	strb	r1, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D6684, .-func_080D6684

@ ============================================================
@ func_080D66A4   stan 0x080D6EEC   ours 0x080D66A4 (rom 0x0D66A4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D66A4
	.type func_080D66A4, %function
func_080D66A4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, r4, #4
	bl	func_080D6684
	adds	r0, r4, #0
	adds	r0, #0x40
	bl	func_080D6684
	movs	r1, #0
	movs	r0, #1
	strb	r0, [r4]
	strb	r1, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D66A4, .-func_080D66A4

@ ============================================================
@ func_080D66C4   stan 0x080D6F0C   ours 0x080D66C4 (rom 0x0D66C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D66C4
	.type func_080D66C4, %function
func_080D66C4:
	movs	r1, #0
	str	r1, [r0, #8]
	str	r1, [r0, #4]
	strb	r1, [r0]
	movs	r1, #1
	strb	r1, [r0, #1]
	bx	lr
	movs	r0, r0
	.size func_080D66C4, .-func_080D66C4

@ ============================================================
@ func_080D66D4   stan 0x080D6F1C   ours 0x080D66D4 (rom 0x0D66D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D66D4
	.type func_080D66D4, %function
func_080D66D4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x10
	bl	func_080D66C4
	adds	r0, r4, #4
	bl	func_080D66C4
	movs	r0, #0
	strb	r0, [r4]
	movs	r0, #1
	strb	r0, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D66D4, .-func_080D66D4

@ ============================================================
@ func_080D66F4   stan 0x080D6F3C   ours 0x080D66F4 (rom 0x0D66F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D66F4
	.type func_080D66F4, %function
func_080D66F4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x20
	bl	func_080D66D4
	adds	r0, r4, #4
	bl	func_080D66D4
	movs	r0, #0
	strb	r0, [r4]
	movs	r0, #1
	strb	r0, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D66F4, .-func_080D66F4

@ ============================================================
@ func_080D6714   stan 0x080D6F5C   ours 0x080D6714 (rom 0x0D6714)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6714
	.type func_080D6714, %function
func_080D6714:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x40
	bl	func_080D66F4
	adds	r0, r4, #4
	bl	func_080D66F4
	movs	r0, #0
	strb	r0, [r4]
	movs	r0, #1
	strb	r0, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D6714, .-func_080D6714

@ ============================================================
@ func_080D6734   stan 0x080D6F7C   ours 0x080D6734 (rom 0x0D6734)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6734
	.type func_080D6734, %function
func_080D6734:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r3, r1, #0
	str	r2, [sp]
	cmp	r3, #0x3f
	bhi	.L080D67C4
	cmp	r2, #0
	beq	.L080D67C4
	cmp	r3, #0
	bne	.L080D6754
	cmp	r2, #0x3f
	bls	.L080D6754
	bl	func_080D6650
	b	.L080D67C4
.L080D6754:
	cmp	r3, #0x1f
	bhi	.L080D6778
	movs	r0, #0x20
	subs	r0, r0, r3
	str	r0, [sp, #4]
	add	r1, sp, #4
	mov	r5, sp
	cmp	r2, r0
	bls	.L080D6768
	adds	r5, r1, #0
.L080D6768:
	ldr	r0, [r5]
	movs	r1, #1
	lsls	r1, r0
	subs	r1, #1
	lsls	r1, r3
	ldr	r0, [r4, #4]
	orrs	r0, r1
	str	r0, [r4, #4]
.L080D6778:
	adds	r0, r3, r2
	cmp	r0, #0x20
	bls	.L080D679A
	movs	r2, #0
	cmp	r3, #0x1f
	bls	.L080D6788
	adds	r2, r3, #0
	subs	r2, #0x20
.L080D6788:
	subs	r0, #0x20
	subs	r0, r0, r2
	movs	r1, #1
	lsls	r1, r0
	subs	r1, #1
	lsls	r1, r2
	ldr	r0, [r4, #8]
	orrs	r0, r1
	str	r0, [r4, #8]
.L080D679A:
	movs	r2, #0
	movs	r1, #0
	ldr	r0, [r4, #4]
	adds	r0, #1
	cmp	r0, #0
	bne	.L080D67A8
	movs	r1, #1
.L080D67A8:
	cmp	r1, #0
	beq	.L080D67BE
	movs	r1, #0
	ldr	r0, [r4, #8]
	adds	r0, #1
	cmp	r0, #0
	bne	.L080D67B8
	movs	r1, #1
.L080D67B8:
	cmp	r1, #0
	beq	.L080D67BE
	movs	r2, #1
.L080D67BE:
	movs	r0, #0
	strb	r2, [r4]
	strb	r0, [r4, #1]
.L080D67C4:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D6734, .-func_080D6734

@ ============================================================
@ func_080D67CC   stan 0x080D7014   ours 0x080D67CC (rom 0x0D67CC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D67CC
	.type func_080D67CC, %function
func_080D67CC:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	cmp	r4, #0x7f
	bhi	.L080D6844
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D6844
	cmp	r4, #0
	bne	.L080D67F0
	cmp	r0, #0x7f
	bls	.L080D67F0
	adds	r0, r5, #0
	bl	func_080D6664
	b	.L080D6844
.L080D67F0:
	cmp	r4, #0x3f
	bhi	.L080D6810
	movs	r0, #0x40
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6806
	adds	r2, r3, #0
.L080D6806:
	ldr	r2, [r2]
	adds	r0, r5, #4
	adds	r1, r4, #0
	bl	func_080D6734
.L080D6810:
	ldr	r0, [sp]
	adds	r0, r4, r0
	cmp	r0, #0x40
	bls	.L080D6830
	movs	r1, #0
	cmp	r4, #0x3f
	bls	.L080D6822
	adds	r1, r4, #0
	subs	r1, #0x40
.L080D6822:
	adds	r2, r0, #0
	subs	r2, #0x40
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x10
	bl	func_080D6734
.L080D6830:
	movs	r1, #0
	ldrb	r0, [r5, #4]
	cmp	r0, #0
	beq	.L080D683E
	ldrb	r0, [r5, #0x10]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D683E:
	movs	r0, #0
	strb	r1, [r5]
	strb	r0, [r5, #1]
.L080D6844:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D67CC, .-func_080D67CC

@ ============================================================
@ func_080D684C   stan 0x080D7094   ours 0x080D684C (rom 0x0D684C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D684C
	.type func_080D684C, %function
func_080D684C:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	cmp	r4, #0xff
	bhi	.L080D68C8
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D68C8
	cmp	r4, #0
	bne	.L080D6870
	cmp	r0, #0xff
	bls	.L080D6870
	adds	r0, r5, #0
	bl	func_080D6684
	b	.L080D68C8
.L080D6870:
	cmp	r4, #0x7f
	bhi	.L080D6890
	movs	r0, #0x80
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6886
	adds	r2, r3, #0
.L080D6886:
	ldr	r2, [r2]
	adds	r0, r5, #4
	adds	r1, r4, #0
	bl	func_080D67CC
.L080D6890:
	ldr	r0, [sp]
	adds	r0, r4, r0
	cmp	r0, #0x80
	bls	.L080D68B0
	movs	r1, #0
	cmp	r4, #0x7f
	bls	.L080D68A2
	adds	r1, r4, #0
	subs	r1, #0x80
.L080D68A2:
	adds	r2, r0, #0
	subs	r2, #0x80
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x20
	bl	func_080D67CC
.L080D68B0:
	movs	r1, #0
	ldrb	r0, [r5, #4]
	cmp	r0, #0
	beq	.L080D68C2
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D68C2:
	movs	r0, #0
	strb	r1, [r5]
	strb	r0, [r5, #1]
.L080D68C8:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D684C, .-func_080D684C

@ ============================================================
@ func_080D68D0   stan 0x080D7118   ours 0x080D68D0 (rom 0x0D68D0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D68D0
	.type func_080D68D0, %function
func_080D68D0:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	ldr	r1, [pc, #0x1c]
	cmp	r4, r1
	bhi	.L080D6958
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D6958
	cmp	r4, #0
	bne	.L080D68FC
	cmp	r0, r1
	bls	.L080D68FC
	adds	r0, r5, #0
	bl	func_080D66A4
	b	.L080D6958
	.word	0x01FF0000
	.byte	0x00
	.byte	0x00
.L080D68FC:
	cmp	r4, #0xff
	bhi	.L080D691E
	movs	r0, #0x80
	lsls	r0, r0, #1
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6914
	adds	r2, r3, #0
.L080D6914:
	ldr	r2, [r2]
	adds	r0, r5, #4
	adds	r1, r4, #0
	bl	func_080D684C
.L080D691E:
	ldr	r0, [sp]
	adds	r2, r4, r0
	movs	r0, #0x80
	lsls	r0, r0, #1
	cmp	r2, r0
	bls	.L080D6940
	movs	r1, #0
	cmp	r4, #0xff
	bls	.L080D6934
	ldr	r3, [pc, #0x2c]
	adds	r1, r4, r3
.L080D6934:
	subs	r2, r2, r0
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x40
	bl	func_080D684C
.L080D6940:
	movs	r1, #0
	ldrb	r0, [r5, #4]
	cmp	r0, #0
	beq	.L080D6952
	adds	r0, r5, #0
	adds	r0, #0x40
	ldrb	r0, [r0]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6952:
	movs	r0, #0
	strb	r1, [r5]
	strb	r0, [r5, #1]
.L080D6958:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFFFFF00
	.size func_080D68D0, .-func_080D68D0

@ ============================================================
@ func_080D6964   stan 0x080D71AC   ours 0x080D6964 (rom 0x0D6964)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6964
	.type func_080D6964, %function
func_080D6964:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r3, r1, #0
	str	r2, [sp]
	cmp	r3, #0x3f
	bhi	.L080D69F0
	cmp	r2, #0
	beq	.L080D69F0
	cmp	r3, #0
	bne	.L080D6984
	cmp	r2, #0x3f
	bls	.L080D6984
	bl	func_080D66C4
	b	.L080D69F0
.L080D6984:
	cmp	r3, #0x1f
	bhi	.L080D69A8
	movs	r0, #0x20
	subs	r0, r0, r3
	str	r0, [sp, #4]
	add	r1, sp, #4
	mov	r5, sp
	cmp	r2, r0
	bls	.L080D6998
	adds	r5, r1, #0
.L080D6998:
	ldr	r0, [r5]
	movs	r1, #1
	lsls	r1, r0
	subs	r1, #1
	lsls	r1, r3
	ldr	r0, [r4, #4]
	bics	r0, r1
	str	r0, [r4, #4]
.L080D69A8:
	adds	r0, r3, r2
	cmp	r0, #0x20
	bls	.L080D69CA
	movs	r2, #0
	cmp	r3, #0x1f
	bls	.L080D69B8
	adds	r2, r3, #0
	subs	r2, #0x20
.L080D69B8:
	subs	r0, #0x20
	subs	r0, r0, r2
	movs	r1, #1
	lsls	r1, r0
	subs	r1, #1
	lsls	r1, r2
	ldr	r0, [r4, #8]
	bics	r0, r1
	str	r0, [r4, #8]
.L080D69CA:
	movs	r0, #0
	strb	r0, [r4]
	movs	r2, #0
	movs	r1, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0
	bne	.L080D69DA
	movs	r1, #1
.L080D69DA:
	cmp	r1, #0
	beq	.L080D69EE
	movs	r1, #0
	ldr	r0, [r4, #8]
	cmp	r0, #0
	bne	.L080D69E8
	movs	r1, #1
.L080D69E8:
	cmp	r1, #0
	beq	.L080D69EE
	movs	r2, #1
.L080D69EE:
	strb	r2, [r4, #1]
.L080D69F0:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D6964, .-func_080D6964

@ ============================================================
@ func_080D69F8   stan 0x080D7240   ours 0x080D69F8 (rom 0x0D69F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D69F8
	.type func_080D69F8, %function
func_080D69F8:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	cmp	r4, #0x7f
	bhi	.L080D6A72
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D6A72
	cmp	r4, #0
	bne	.L080D6A1C
	cmp	r0, #0x7f
	bls	.L080D6A1C
	adds	r0, r5, #0
	bl	func_080D66D4
	b	.L080D6A72
.L080D6A1C:
	adds	r6, r5, #4
	cmp	r4, #0x3f
	bhi	.L080D6A3E
	movs	r0, #0x40
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6A34
	adds	r2, r3, #0
.L080D6A34:
	ldr	r2, [r2]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080D6964
.L080D6A3E:
	ldr	r0, [sp]
	adds	r0, r4, r0
	cmp	r0, #0x40
	bls	.L080D6A5E
	movs	r1, #0
	cmp	r4, #0x3f
	bls	.L080D6A50
	adds	r1, r4, #0
	subs	r1, #0x40
.L080D6A50:
	adds	r2, r0, #0
	subs	r2, #0x40
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x10
	bl	func_080D6964
.L080D6A5E:
	movs	r0, #0
	strb	r0, [r5]
	movs	r1, #0
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6A70
	ldrb	r0, [r5, #0x11]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6A70:
	strb	r1, [r5, #1]
.L080D6A72:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080D69F8, .-func_080D69F8

@ ============================================================
@ func_080D6A7C   stan 0x080D72C4   ours 0x080D6A7C (rom 0x0D6A7C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6A7C
	.type func_080D6A7C, %function
func_080D6A7C:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	cmp	r4, #0xff
	bhi	.L080D6AFA
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D6AFA
	cmp	r4, #0
	bne	.L080D6AA0
	cmp	r0, #0xff
	bls	.L080D6AA0
	adds	r0, r5, #0
	bl	func_080D66F4
	b	.L080D6AFA
.L080D6AA0:
	adds	r6, r5, #4
	cmp	r4, #0x7f
	bhi	.L080D6AC2
	movs	r0, #0x80
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6AB8
	adds	r2, r3, #0
.L080D6AB8:
	ldr	r2, [r2]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080D69F8
.L080D6AC2:
	ldr	r0, [sp]
	adds	r0, r4, r0
	cmp	r0, #0x80
	bls	.L080D6AE2
	movs	r1, #0
	cmp	r4, #0x7f
	bls	.L080D6AD4
	adds	r1, r4, #0
	subs	r1, #0x80
.L080D6AD4:
	adds	r2, r0, #0
	subs	r2, #0x80
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x20
	bl	func_080D69F8
.L080D6AE2:
	movs	r0, #0
	strb	r0, [r5]
	movs	r1, #0
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6AF8
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0, #1]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6AF8:
	strb	r1, [r5, #1]
.L080D6AFA:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080D6A7C, .-func_080D6A7C

@ ============================================================
@ func_080D6B04   stan 0x080D734C   ours 0x080D6B04 (rom 0x0D6B04)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6B04
	.type func_080D6B04, %function
func_080D6B04:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	ldr	r1, [pc, #0x1c]
	cmp	r4, r1
	bhi	.L080D6B8E
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D6B8E
	cmp	r4, #0
	bne	.L080D6B30
	cmp	r0, r1
	bls	.L080D6B30
	adds	r0, r5, #0
	bl	func_080D6714
	b	.L080D6B8E
	.word	0x01FF0000
	.byte	0x00
	.byte	0x00
.L080D6B30:
	adds	r6, r5, #4
	cmp	r4, #0xff
	bhi	.L080D6B54
	movs	r0, #0x80
	lsls	r0, r0, #1
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6B4A
	adds	r2, r3, #0
.L080D6B4A:
	ldr	r2, [r2]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080D6A7C
.L080D6B54:
	ldr	r0, [sp]
	adds	r2, r4, r0
	movs	r0, #0x80
	lsls	r0, r0, #1
	cmp	r2, r0
	bls	.L080D6B76
	movs	r1, #0
	cmp	r4, #0xff
	bls	.L080D6B6A
	ldr	r3, [pc, #0x30]
	adds	r1, r4, r3
.L080D6B6A:
	subs	r2, r2, r0
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x40
	bl	func_080D6A7C
.L080D6B76:
	movs	r0, #0
	strb	r0, [r5]
	movs	r1, #0
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6B8C
	adds	r0, r5, #0
	adds	r0, #0x40
	ldrb	r0, [r0, #1]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6B8C:
	strb	r1, [r5, #1]
.L080D6B8E:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0xFFFFFF00
	.size func_080D6B04, .-func_080D6B04

@ ============================================================
@ func_080D6B9C   stan 0x080D73E4   ours 0x080D6B9C (rom 0x0D6B9C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6B9C
	.type func_080D6B9C, %function
func_080D6B9C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r6, r0, #0
	adds	r7, r1, #0
	cmp	r7, #5
	bhi	.L080D6C16
	movs	r0, #0
	mov	r8, r0
	adds	r4, r6, #4
.L080D6BB0:
	movs	r1, #0
	ldr	r0, [r4]
	adds	r0, #1
	cmp	r0, #0
	bne	.L080D6BBC
	movs	r1, #1
.L080D6BBC:
	adds	r5, r1, #0
	cmp	r5, #0
	bne	.L080D6C08
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_080077E4
	adds	r2, r0, #0
	movs	r0, #0
	cmp	r2, #0x1f
	bhi	.L080D6BD4
	movs	r0, #1
.L080D6BD4:
	cmp	r0, #0
	beq	.L080D6C08
	strb	r5, [r6, #1]
	movs	r3, #0
	movs	r1, #0
	ldr	r0, [r6, #4]
	adds	r0, #1
	cmp	r0, #0
	bne	.L080D6BE8
	movs	r1, #1
.L080D6BE8:
	cmp	r1, #0
	beq	.L080D6BFE
	movs	r1, #0
	ldr	r0, [r6, #8]
	adds	r0, #1
	cmp	r0, #0
	bne	.L080D6BF8
	movs	r1, #1
.L080D6BF8:
	cmp	r1, #0
	beq	.L080D6BFE
	movs	r3, #1
.L080D6BFE:
	strb	r3, [r6]
	mov	r1, r8
	lsls	r0, r1, #5
	orrs	r0, r2
	b	.L080D6C2C
.L080D6C08:
	adds	r4, #4
	movs	r0, #1
	add	r8, r0
	mov	r1, r8
	cmp	r1, #1
	ble	.L080D6BB0
	b	.L080D6C2A
.L080D6C16:
	cmp	r7, #6
	bne	.L080D6C2A
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6C2A
	adds	r0, r6, #0
	bl	func_080D6650
	movs	r0, #0
	b	.L080D6C2C
.L080D6C2A:
	movs	r0, #0x40
.L080D6C2C:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D6B9C, .-func_080D6B9C

@ ============================================================
@ func_080D6C38   stan 0x080D7480   ours 0x080D6C38 (rom 0x0D6C38)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6C38
	.type func_080D6C38, %function
func_080D6C38:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r7, r1, #0
	cmp	r7, #6
	bhi	.L080D6C8A
	movs	r3, #0
	adds	r4, r6, #4
.L080D6C48:
	ldrb	r5, [r4]
	cmp	r5, #0
	bne	.L080D6C80
	adds	r0, r4, #0
	adds	r1, r7, #0
	str	r3, [sp]
	bl	func_080D6B9C
	adds	r2, r0, #0
	movs	r0, #0
	ldr	r3, [sp]
	cmp	r2, #0x3f
	bhi	.L080D6C64
	movs	r0, #1
.L080D6C64:
	cmp	r0, #0
	beq	.L080D6C80
	strb	r5, [r6, #1]
	movs	r1, #0
	ldrb	r0, [r6, #4]
	cmp	r0, #0
	beq	.L080D6C78
	ldrb	r0, [r6, #0x10]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6C78:
	strb	r1, [r6]
	lsls	r0, r3, #6
	orrs	r0, r2
	b	.L080D6CA0
.L080D6C80:
	adds	r4, #0xc
	adds	r3, #1
	cmp	r3, #1
	ble	.L080D6C48
	b	.L080D6C9E
.L080D6C8A:
	cmp	r7, #7
	bne	.L080D6C9E
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6C9E
	adds	r0, r6, #0
	bl	func_080D6664
	movs	r0, #0
	b	.L080D6CA0
.L080D6C9E:
	movs	r0, #0x80
.L080D6CA0:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D6C38, .-func_080D6C38

@ ============================================================
@ func_080D6CA8   stan 0x080D74F0   ours 0x080D6CA8 (rom 0x0D6CA8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6CA8
	.type func_080D6CA8, %function
func_080D6CA8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r7, r1, #0
	cmp	r7, #7
	bhi	.L080D6CFE
	movs	r3, #0
	adds	r4, r6, #4
.L080D6CB8:
	ldrb	r5, [r4]
	cmp	r5, #0
	bne	.L080D6CF4
	adds	r0, r4, #0
	adds	r1, r7, #0
	str	r3, [sp]
	bl	func_080D6C38
	adds	r2, r0, #0
	movs	r0, #0
	ldr	r3, [sp]
	cmp	r2, #0x7f
	bhi	.L080D6CD4
	movs	r0, #1
.L080D6CD4:
	cmp	r0, #0
	beq	.L080D6CF4
	strb	r5, [r6, #1]
	movs	r1, #0
	ldrb	r0, [r6, #4]
	cmp	r0, #0
	beq	.L080D6CEC
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6CEC:
	strb	r1, [r6]
	lsls	r0, r3, #7
	orrs	r0, r2
	b	.L080D6D16
.L080D6CF4:
	adds	r4, #0x1c
	adds	r3, #1
	cmp	r3, #1
	ble	.L080D6CB8
	b	.L080D6D12
.L080D6CFE:
	cmp	r7, #8
	bne	.L080D6D12
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6D12
	adds	r0, r6, #0
	bl	func_080D6684
	movs	r0, #0
	b	.L080D6D16
.L080D6D12:
	movs	r0, #0x80
	lsls	r0, r0, #1
.L080D6D16:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D6CA8, .-func_080D6CA8

@ ============================================================
@ func_080D6D20   stan 0x080D7568   ours 0x080D6D20 (rom 0x0D6D20)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6D20
	.type func_080D6D20, %function
func_080D6D20:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r7, r1, #0
	cmp	r7, #8
	bhi	.L080D6D76
	movs	r3, #0
	adds	r4, r6, #4
.L080D6D30:
	ldrb	r5, [r4]
	cmp	r5, #0
	bne	.L080D6D6C
	adds	r0, r4, #0
	adds	r1, r7, #0
	str	r3, [sp]
	bl	func_080D6CA8
	adds	r2, r0, #0
	movs	r0, #0
	ldr	r3, [sp]
	cmp	r2, #0xff
	bhi	.L080D6D4C
	movs	r0, #1
.L080D6D4C:
	cmp	r0, #0
	beq	.L080D6D6C
	strb	r5, [r6, #1]
	movs	r1, #0
	ldrb	r0, [r6, #4]
	cmp	r0, #0
	beq	.L080D6D64
	adds	r0, r6, #0
	adds	r0, #0x40
	ldrb	r0, [r0]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6D64:
	strb	r1, [r6]
	lsls	r0, r3, #8
	orrs	r0, r2
	b	.L080D6D8E
.L080D6D6C:
	adds	r4, #0x3c
	adds	r3, #1
	cmp	r3, #1
	ble	.L080D6D30
	b	.L080D6D8A
.L080D6D76:
	cmp	r7, #9
	bne	.L080D6D8A
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6D8A
	adds	r0, r6, #0
	bl	func_080D66A4
	movs	r0, #0
	b	.L080D6D8E
.L080D6D8A:
	movs	r0, #0x80
	lsls	r0, r0, #2
.L080D6D8E:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D6D20, .-func_080D6D20

@ ============================================================
@ func_080D6D98   stan 0x080D75E0   ours 0x080D6D98 (rom 0x0D6D98)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6D98
	.type func_080D6D98, %function
func_080D6D98:
	push	{r4, lr}
	adds	r4, r0, #0
	cmp	r2, #5
	bhi	.L080D6DDA
	movs	r0, #0x20
	ands	r0, r1
	adds	r3, r4, #4
	cmp	r0, #0
	beq	.L080D6DAC
	adds	r3, #4
.L080D6DAC:
	adds	r0, r3, #0
	bl	func_0800784C
	movs	r0, #0
	strb	r0, [r4]
	movs	r2, #0
	movs	r1, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0
	bne	.L080D6DC2
	movs	r1, #1
.L080D6DC2:
	cmp	r1, #0
	beq	.L080D6DD6
	movs	r1, #0
	ldr	r0, [r4, #8]
	cmp	r0, #0
	bne	.L080D6DD0
	movs	r1, #1
.L080D6DD0:
	cmp	r1, #0
	beq	.L080D6DD6
	movs	r2, #1
.L080D6DD6:
	strb	r2, [r4, #1]
	b	.L080D6DE4
.L080D6DDA:
	cmp	r2, #6
	bne	.L080D6DE4
	adds	r0, r4, #0
	bl	func_080D66C4
.L080D6DE4:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D6D98, .-func_080D6D98

@ ============================================================
@ func_080D6DEC   stan 0x080D7634   ours 0x080D6DEC (rom 0x0D6DEC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6DEC
	.type func_080D6DEC, %function
func_080D6DEC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	cmp	r2, #6
	bhi	.L080D6E20
	movs	r0, #0x40
	ands	r0, r1
	adds	r5, r4, #4
	adds	r3, r5, #0
	cmp	r0, #0
	beq	.L080D6E04
	adds	r3, r4, #0
	adds	r3, #0x10
.L080D6E04:
	adds	r0, r3, #0
	bl	func_080D6D98
	movs	r0, #0
	strb	r0, [r4]
	movs	r1, #0
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	beq	.L080D6E1C
	ldrb	r0, [r4, #0x11]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6E1C:
	strb	r1, [r4, #1]
	b	.L080D6E2A
.L080D6E20:
	cmp	r2, #7
	bne	.L080D6E2A
	adds	r0, r4, #0
	bl	func_080D66D4
.L080D6E2A:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D6DEC, .-func_080D6DEC

@ ============================================================
@ func_080D6E30   stan 0x080D7678   ours 0x080D6E30 (rom 0x0D6E30)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6E30
	.type func_080D6E30, %function
func_080D6E30:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	cmp	r2, #7
	bhi	.L080D6E68
	movs	r0, #0x80
	ands	r0, r1
	adds	r5, r4, #4
	adds	r3, r5, #0
	cmp	r0, #0
	beq	.L080D6E48
	adds	r3, r4, #0
	adds	r3, #0x20
.L080D6E48:
	adds	r0, r3, #0
	bl	func_080D6DEC
	movs	r0, #0
	strb	r0, [r4]
	movs	r1, #0
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	beq	.L080D6E64
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0, #1]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6E64:
	strb	r1, [r4, #1]
	b	.L080D6E72
.L080D6E68:
	cmp	r2, #8
	bne	.L080D6E72
	adds	r0, r4, #0
	bl	func_080D66F4
.L080D6E72:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D6E30, .-func_080D6E30

@ ============================================================
@ func_080D6E78   stan 0x080D76C0   ours 0x080D6E78 (rom 0x0D6E78)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6E78
	.type func_080D6E78, %function
func_080D6E78:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	cmp	r2, #8
	bhi	.L080D6EB2
	movs	r0, #0x80
	lsls	r0, r0, #1
	ands	r0, r1
	adds	r5, r4, #4
	adds	r3, r5, #0
	cmp	r0, #0
	beq	.L080D6E92
	adds	r3, r4, #0
	adds	r3, #0x40
.L080D6E92:
	adds	r0, r3, #0
	bl	func_080D6E30
	movs	r0, #0
	strb	r0, [r4]
	movs	r1, #0
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	beq	.L080D6EAE
	adds	r0, r4, #0
	adds	r0, #0x40
	ldrb	r0, [r0, #1]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6EAE:
	strb	r1, [r4, #1]
	b	.L080D6EBC
.L080D6EB2:
	cmp	r2, #9
	bne	.L080D6EBC
	adds	r0, r4, #0
	bl	func_080D6714
.L080D6EBC:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D6E78, .-func_080D6E78

@ ============================================================
@ func_080D6EC4   stan 0x080D770C   ours 0x080D6EC4 (rom 0x0D6EC4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6EC4
	.type func_080D6EC4, %function
func_080D6EC4:
	push	{lr}
	adds	r3, r0, #0
	lsls	r1, r1, #3
	subs	r1, #8
	adds	r1, r3, r1
	str	r2, [r1]
	cmp	r1, r3
	beq	.L080D6EDE
.L080D6ED4:
	adds	r0, r1, #0
	subs	r1, #8
	str	r0, [r1]
	cmp	r1, r3
	bne	.L080D6ED4
.L080D6EDE:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_080D6EC4, .-func_080D6EC4

@ ============================================================
@ func_080D6EE4   stan 0x080D772C   ours 0x080D6EE4 (rom 0x0D6EE4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6EE4
	.type func_080D6EE4, %function
func_080D6EE4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r7, r0, #0
	ldr	r0, [r7, #0xc]
	ldr	r2, [r7]
	subs	r0, r0, r2
	asrs	r0, r0, #3
	cmp	r0, r1
	bhs	.L080D6FB4
	ldr	r3, [r7, #4]
	subs	r0, r3, r2
	asrs	r0, r0, #3
	mov	sl, r0
	cmp	r2, #0
	beq	.L080D6F80
	adds	r5, r2, #0
	adds	r6, r3, #0
	cmp	r1, #0
	beq	.L080D6F26
	lsls	r4, r1, #3
	adds	r0, r4, #0
	bl	malloc
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D6F2A
	mov	r0, r8
	bl	func_080D3378
	b	.L080D6F2A
.L080D6F26:
	movs	r0, #0
	mov	r8, r0
.L080D6F2A:
	mov	sb, r0
	mov	r4, sb
	mov	r0, sl
	lsls	r0, r0, #3
	mov	sl, r0
	cmp	r5, r6
	beq	.L080D6F54
.L080D6F38:
	cmp	r4, #0
	beq	.L080D6F4C
	adds	r0, r4, #0
	bl	func_0800787C
	ldr	r1, [r5, #4]
	adds	r0, r4, #0
	bl	func_08007CE0
	str	r0, [r4, #4]
.L080D6F4C:
	adds	r5, #8
	adds	r4, #8
	cmp	r5, r6
	bne	.L080D6F38
.L080D6F54:
	mov	r6, sb
	ldr	r5, [r7, #4]
	ldr	r4, [r7]
	cmp	r4, r5
	beq	.L080D6F74
.L080D6F5E:
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r4, #8
	cmp	r4, r5
	bne	.L080D6F5E
.L080D6F74:
	ldr	r0, [r7]
	cmp	r0, #0
	beq	.L080D6FA6
	bl	free
	b	.L080D6FA6
.L080D6F80:
	cmp	r1, #0
	beq	.L080D6F9A
	lsls	r4, r1, #3
	adds	r0, r4, #0
	bl	malloc
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D6F9E
	mov	r0, r8
	bl	func_080D3378
	b	.L080D6F9E
.L080D6F9A:
	movs	r0, #0
	mov	r8, r0
.L080D6F9E:
	adds	r6, r0, #0
	mov	r1, sl
	lsls	r1, r1, #3
	mov	sl, r1
.L080D6FA6:
	mov	r2, sl
	adds	r0, r2, r6
	mov	r2, r8
	adds	r1, r2, r6
	str	r6, [r7]
	str	r0, [r7, #4]
	str	r1, [r7, #0xc]
.L080D6FB4:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080D6EE4, .-func_080D6EE4

@ ============================================================
@ func_080D6FC4   stan 0x080D780C   ours 0x080D6FC4 (rom 0x0D6FC4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6FC4
	.type func_080D6FC4, %function
func_080D6FC4:
	push	{lr}
	ldr	r0, [r0, #0xc]
	bl	func_080096F8
	movs	r0, #0
	pop	{r1}
	bx	r1
	.size func_080D6FC4, .-func_080D6FC4

@ ============================================================
@ func_080D6FD4   stan 0x080D781C   ours 0x080D6FD4 (rom 0x0D6FD4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6FD4
	.type func_080D6FD4, %function
func_080D6FD4:
	push	{lr}
	ldr	r0, [r0, #0xc]
	bl	func_0800986C
	movs	r0, #0
	pop	{r1}
	bx	r1
	.size func_080D6FD4, .-func_080D6FD4

@ ============================================================
@ func_080D6FE4   stan 0x080D782C   ours 0x080D6FE4 (rom 0x0D6FE4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D6FE4
	.type func_080D6FE4, %function
func_080D6FE4:
	push	{r4, lr}
	ldr	r4, [r0, #0xc]
	movs	r2, #0
	ldr	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r0, r1
	bne	.L080D6FF4
	movs	r2, #1
.L080D6FF4:
	cmp	r2, #0
	bne	.L080D7016
	subs	r1, r1, r0
	asrs	r1, r1, #4
	lsls	r1, r1, #4
	adds	r1, r0, r1
	bl	func_08008FEC
	ldr	r0, [r4]
	adds	r2, r0, #0
	ldr	r1, [r4, #4]
	cmp	r2, r1
	beq	.L080D7014
.L080D700E:
	adds	r0, #0x10
	cmp	r0, r1
	bne	.L080D700E
.L080D7014:
	str	r2, [r4, #4]
.L080D7016:
	movs	r0, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080D6FE4, .-func_080D6FE4

@ ============================================================
@ sub_080D7020   no stan match   ours 0x080D7020 (rom 0x0D7020)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D7020
	.type sub_080D7020, %function
sub_080D7020:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size sub_080D7020, .-sub_080D7020

@ ============================================================
@ sub_080D702C   no stan match   ours 0x080D702C (rom 0x0D702C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D702C
	.type sub_080D702C, %function
sub_080D702C:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size sub_080D702C, .-sub_080D702C

@ ============================================================
@ sub_080D7038   no stan match   ours 0x080D7038 (rom 0x0D7038)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D7038
	.type sub_080D7038, %function
sub_080D7038:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size sub_080D7038, .-sub_080D7038

@ ============================================================
@ sub_080D7044   no stan match   ours 0x080D7044 (rom 0x0D7044)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D7044
	.type sub_080D7044, %function
sub_080D7044:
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
	beq	.L080D706A
	bl	func_080004F4
.L080D706A:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size sub_080D7044, .-sub_080D7044

@ ============================================================
@ sub_080D7074   no stan match   ours 0x080D7074 (rom 0x0D7074)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D7074
	.type sub_080D7074, %function
sub_080D7074:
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
	.size sub_080D7074, .-sub_080D7074

@ ============================================================
@ func_080D7098   stan 0x080D78E0   ours 0x080D7098 (rom 0x0D7098)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D7098
	.type func_080D7098, %function
func_080D7098:
	push	{lr}
	ldr	r0, [pc, #0x10]
	ldr	r0, [r0]
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	ldr	r1, [r1, #8]
	bl	sub_080D30C8
	pop	{r0}
	bx	r0
	.word	0x03000410
	.size func_080D7098, .-func_080D7098

@ ============================================================
@ func_080D70B0   stan 0x080D78F8   ours 0x080D70B0 (rom 0x0D70B0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D70B0
	.type func_080D70B0, %function
func_080D70B0:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r5, #0x14]
	ldr	r0, [r1]
	str	r0, [r5]
	movs	r4, #1
	movs	r0, #1
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5, #4]
	ldr	r0, [pc, #0x24]
	ldr	r1, [r0]
	str	r5, [r0]
	str	r1, [r5, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [r5, #0xc]
	ldr	r1, [pc, #0x20]
	movs	r0, #0
	bl	func_080D07C4
	str	r0, [r5, #0x10]
	movs	r0, #1
	bl	func_0800050C
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E4F7C
	.word	0x03000410
	.word	0x080E4F88
	.word	0x080D7099
	.size func_080D70B0, .-func_080D70B0

@ ============================================================
@ func_080D70FC   stan 0x080D7944   ours 0x080D70FC (rom 0x0D70FC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D70FC
	.type func_080D70FC, %function
func_080D70FC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x38]
	str	r0, [r4, #0x14]
	movs	r0, #1
	bl	func_08000528
	ldr	r1, [r4, #0x10]
	movs	r0, #0
	bl	func_080D07C4
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0xc]
	ldr	r1, [pc, #0x28]
	ldr	r0, [r4, #8]
	str	r0, [r1]
	ldrh	r0, [r4, #4]
	cmp	r0, #0
	beq	.L080D7128
	bl	func_080004F4
.L080D7128:
	movs	r0, #1
	ands	r5, r0
	cmp	r5, #0
	beq	.L080D7136
	adds	r0, r4, #0
	bl	sub_08000608
.L080D7136:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4F7C
	.word	0x080E4F94
	.word	0x03000410
	.word	0x4646B570
	.word	0xB081B440
	.word	0x46881C06
	.word	0x2401466D
	.word	0xF7292001
	.word	0x4004F9E5
	.word	0x1C30802C
	.word	0xF7324641
	.word	0x4669FBEF
	.word	0x28008808
	.word	0xF729D001
	.word	0xB001F9BF
	.word	0x4698BC08
	.word	0xBC01BC70
	.word	0x00004700
	.size func_080D70FC, .-func_080D70FC

@ ============================================================
@ func_080D7184   stan 0x080D79CC   ours 0x080D7184 (rom 0x0D7184)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D7184
	.type func_080D7184, %function
func_080D7184:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	adds	r4, r0, #0
	subs	r4, #0x1c
	ldr	r1, [pc, #0x18]
	str	r1, [r4, #0x30]
	ldr	r1, [pc, #0x18]
	str	r1, [r4, #8]
	movs	r1, #0
	bl	func_080D70FC
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080095A4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4F4C
	.word	0x080E4F58
	.word	0x4646B570
	.word	0xB081B440
	.word	0x46881C06
	.word	0x2401466D
	.word	0xF7292001
	.word	0x4004F9B1
	.word	0x1C30802C
	.word	0xF7324641
	.word	0x4669FBCF
	.word	0x28008808
	.word	0xF729D001
	.word	0xB001F98B
	.word	0x4698BC08
	.word	0xBC01BC70
	.word	0x00004700
	.size func_080D7184, .-func_080D7184

@ ============================================================
@ sub_080D71EC   no stan match   ours 0x080D71EC (rom 0x0D71EC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D71EC
	.type sub_080D71EC, %function
sub_080D71EC:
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
	beq	.L080D721A
	bl	func_080004F4
.L080D721A:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size sub_080D71EC, .-sub_080D71EC

@ ============================================================
@ sub_080D7228   no stan match   ours 0x080D7228 (rom 0x0D7228)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D7228
	.type sub_080D7228, %function
sub_080D7228:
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
	beq	.L080D7256
	bl	func_080004F4
.L080D7256:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size sub_080D7228, .-sub_080D7228

@ ============================================================
@ func_080D7264   stan 0x080D7AAC   ours 0x080D7264 (rom 0x0D7264)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D7264
	.type func_080D7264, %function
func_080D7264:
	push	{lr}
	adds	r3, r0, #0
	ldr	r0, [pc, #0x18]
	str	r0, [r3, #4]
	ldr	r2, [pc, #0x18]
	ldr	r0, [r3]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080D7280
	adds	r0, r3, #0
	bl	sub_08000608
.L080D7280:
	pop	{r0}
	bx	r0
	.word	0x080E4F94
	.word	0x03000410
	.size func_080D7264, .-func_080D7264

@ ============================================================
@ func_080D728C   stan 0x080D7AD4   ours 0x080D728C (rom 0x0D728C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D728C
	.type func_080D728C, %function
func_080D728C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #0x30]
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0x1c
	movs	r1, #0
	bl	func_080D70FC
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080095A4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4F4C
	.word	0x080E4F58
	.size func_080D728C, .-func_080D728C

@ ============================================================
@ func_080D72BC   stan 0x080D7B04   ours 0x080D72BC (rom 0x0D72BC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D72BC
	.type func_080D72BC, %function
func_080D72BC:
	push	{lr}
	adds	r3, r0, #0
	ldr	r0, [pc, #0x18]
	str	r0, [r3, #4]
	ldr	r2, [pc, #0x18]
	ldr	r0, [r3]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080D72D8
	adds	r0, r3, #0
	bl	sub_08000608
.L080D72D8:
	pop	{r0}
	bx	r0
	.word	0x080E4F94
	.word	0x03000410
	.word	0xF732B500
	.word	0xBC01FAE5
	.word	0x00004700
	.size func_080D72BC, .-func_080D72BC

@ ============================================================
@ sub_080D72F0   no stan match   ours 0x080D72F0 (rom 0x0D72F0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D72F0
	.type sub_080D72F0, %function
sub_080D72F0:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size sub_080D72F0, .-sub_080D72F0

@ ============================================================
@ sub_080D72FC   no stan match   ours 0x080D72FC (rom 0x0D72FC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D72FC
	.type sub_080D72FC, %function
sub_080D72FC:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size sub_080D72FC, .-sub_080D72FC

@ ============================================================
@ sub_080D7308   no stan match   ours 0x080D7308 (rom 0x0D7308)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D7308
	.type sub_080D7308, %function
sub_080D7308:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_080D73F8
	adds	r0, r4, #0
	adds	r0, #0x24
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1f
	adds	r6, r5, #0
	adds	r6, #0x24
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r6]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x3e
	ands	r1, r3
	movs	r2, #0x3f
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r6]
	ldrh	r0, [r4, #0x24]
	movs	r1, #0xf8
	lsls	r1, r1, #3
	ands	r1, r0
	ldrh	r2, [r5, #0x24]
	ldr	r0, [pc, #0x34]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r5, #0x24]
	ldr	r0, [r4, #0x28]
	str	r0, [r5, #0x28]
	ldr	r0, [r4, #0x2c]
	ldr	r1, [r4, #0x30]
	str	r0, [r5, #0x2c]
	str	r1, [r5, #0x30]
	adds	r4, #0x34
	ldrb	r1, [r4]
	lsls	r1, r1, #0x1d
	adds	r3, r5, #0
	adds	r3, #0x34
	lsrs	r1, r1, #0x1d
	ldrb	r2, [r3]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	adds	r0, r5, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFF83F
	.word	0x4646B570
	.word	0x1C05B440
	.word	0xF0001C0C
	.word	0x1C20F837
	.word	0x78063024
	.word	0x202407F1
	.word	0x46801940
	.word	0x78020FC9
	.word	0x425B2302
	.word	0x40101C18
	.word	0x213E4308
	.word	0x223F4031
	.word	0x40104252
	.word	0x46414308
	.word	0x8CA07008
	.word	0x00C921F8
	.word	0x8CAA4001
	.word	0x4010480C
	.word	0x84A84308
	.word	0x62A86AA0
	.word	0x6B216AE0
	.word	0x632962E8
	.word	0x78203434
	.word	0x1C2A07C0
	.word	0x0FC03234
	.word	0x400B7811
	.word	0x70134303
	.word	0xBC081C28
	.word	0xBC704698
	.word	0x4708BC02
	.word	0xFFFFF83F
	.word	0x4646B570
	.word	0x1C04B440
	.word	0xF7FE1C0D
	.word	0x7F2BFDFF
	.word	0x0EC906D9
	.word	0x20207F22
	.word	0x40104240
	.word	0x21204308
	.word	0x22214019
	.word	0x40104252
	.word	0x26014308
	.word	0x40192140
	.word	0x40103A20
	.word	0x09DB4308
	.word	0x217F01DB
	.word	0x40084688
	.word	0x77204318
	.word	0x07997F6B
	.word	0x7F620F89
	.word	0x42402004
	.word	0x43084010
	.word	0x4019211C
	.word	0x4252221D
	.word	0x43084010
	.word	0x015B095B
	.word	0x4008211F
	.word	0x77604318
	.word	0x05C98BE9
	.word	0x8BE20DC9
	.word	0x1C184B0F
	.word	0x43084010
	.word	0x7FE883E0
	.word	0x8C290840
	.word	0x40294D0C
	.word	0x430101C9
	.word	0x46421C08
	.word	0x00404010
	.word	0x40167FE2
	.word	0x77E64306
	.word	0x402909C9
	.word	0x40038C20
	.word	0x8423430B
	.word	0xBC081C20
	.word	0xBC704698
	.word	0x4708BC02
	.word	0xFFFFFE00
	.word	0x000001FF
	.size sub_080D7308, .-sub_080D7308

@ ============================================================
@ sub_080D74B4   no stan match   ours 0x080D74B4 (rom 0x0D74B4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D74B4
	.type sub_080D74B4, %function
sub_080D74B4:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	adds	r1, r4, #4
	ldr	r0, [r4, #4]
	str	r0, [sp, #4]
	ldr	r0, [r4]
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r4, r0
	adds	r3, r1, #4
	subs	r0, r0, r3
	asrs	r2, r0, #2
	cmp	r2, #0
	ble	.L080D74E0
.L080D74D6:
	ldm	r3!, {r0}
	stm	r1!, {r0}
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080D74D6
.L080D74E0:
	ldr	r0, [r4]
	lsls	r0, r0, #2
	adds	r0, r4, r0
	ldr	r1, [sp]
	str	r1, [r0]
	ldr	r0, [sp, #4]
	str	r0, [r5]
	adds	r0, r5, #0
	add	sp, #8
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xB082B530
	.word	0x1C0C1C05
	.word	0x68219200
	.word	0x18200088
	.word	0x90016800
	.word	0x00891D20
	.word	0x18613104
	.word	0x1A181F0B
	.word	0x2A001082
	.word	0x3904DD06
	.word	0x68183B04
	.word	0x3A016008
	.word	0xDCF82A00
	.word	0x60609800
	.word	0x60289801
	.word	0xB0021C28
	.word	0xBC02BC30
	.word	0x00004708
	.size sub_080D74B4, .-sub_080D74B4

@ ============================================================
@ sub_080D7540   no stan match   ours 0x080D7540 (rom 0x0D7540)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D7540
	.type sub_080D7540, %function
sub_080D7540:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	mov	r8, r0
	adds	r7, r1, #0
	mov	sb, r2
	adds	r4, r7, #4
	mov	r0, sp
	adds	r1, r4, #0
	movs	r2, #2
	bl	memcpy
	ldr	r0, [r7]
	lsls	r0, r0, #1
	adds	r6, r7, #6
	adds	r5, r4, #0
	subs	r0, #2
	asrs	r4, r0, #1
	cmp	r4, #0
	ble	.L080D7580
.L080D756C:
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #2
	bl	memcpy
	adds	r6, #2
	adds	r5, #2
	subs	r4, #1
	cmp	r4, #0
	bgt	.L080D756C
.L080D7580:
	ldr	r0, [r7]
	lsls	r0, r0, #1
	adds	r0, #2
	adds	r0, r7, r0
	mov	r1, sb
	movs	r2, #2
	bl	memcpy
	mov	r0, r8
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	mov	r0, r8
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_080D7540, .-sub_080D7540

@ ============================================================
@ sub_080D75AC   no stan match   ours 0x080D75AC (rom 0x0D75AC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D75AC
	.type sub_080D75AC, %function
sub_080D75AC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	mov	r8, r0
	adds	r7, r1, #0
	mov	sb, r2
	ldr	r1, [r7]
	lsls	r1, r1, #1
	adds	r1, #2
	adds	r1, r7, r1
	mov	r0, sp
	movs	r2, #2
	bl	memcpy
	adds	r1, r7, #4
	ldr	r0, [r7]
	lsls	r0, r0, #1
	adds	r0, #4
	adds	r0, r7, r0
	subs	r5, r0, #2
	adds	r6, r0, #0
	subs	r1, r5, r1
	asrs	r4, r1, #1
	cmp	r4, #0
	ble	.L080D75F6
.L080D75E2:
	subs	r6, #2
	subs	r5, #2
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r2, #2
	bl	memcpy
	subs	r4, #1
	cmp	r4, #0
	bgt	.L080D75E2
.L080D75F6:
	adds	r0, r7, #4
	mov	r1, sb
	movs	r2, #2
	bl	memcpy
	mov	r0, r8
	mov	r1, sp
	movs	r2, #2
	bl	memcpy
	mov	r0, r8
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_080D75AC, .-sub_080D75AC

@ ============================================================
@ func_080D761C   stan 0x080D7E64   ours 0x080D761C (rom 0x0D761C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D761C
	.type func_080D761C, %function
func_080D761C:
	push	{r4, r5, lr}
	adds	r3, r0, #0
	adds	r5, r1, #0
	movs	r0, #0xac
	lsls	r0, r0, #1
	adds	r1, r3, r0
	ldr	r0, [r1]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	movs	r2, #0xae
	lsls	r2, r2, #1
	adds	r0, r3, r2
	cmp	r0, r1
	beq	.L080D7640
.L080D763A:
	adds	r0, #8
	cmp	r0, r1
	bne	.L080D763A
.L080D7640:
	adds	r1, r3, #0
	adds	r1, #0x14
	ldr	r0, [r3, #0x14]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	adds	r2, r3, #0
	adds	r2, #0x18
	adds	r4, r3, #4
	ldr	r0, [r3]
	cmp	r2, r1
	beq	.L080D765E
.L080D7658:
	adds	r2, #8
	cmp	r2, r1
	bne	.L080D7658
.L080D765E:
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r3, r0
	adds	r1, r4, #0
	cmp	r1, r0
	beq	.L080D7670
.L080D766A:
	adds	r1, #8
	cmp	r1, r0
	bne	.L080D766A
.L080D7670:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080D767E
	adds	r0, r3, #0
	bl	sub_08000608
.L080D767E:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D761C, .-func_080D761C

@ ============================================================
@ func_080D7684   stan 0x080D7ECC   ours 0x080D7684 (rom 0x0D7684)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D7684
	.type func_080D7684, %function
func_080D7684:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	subs	r1, r1, r4
	asrs	r1, r1, #3
	cmp	r1, #0
	ble	.L080D76B6
	ldr	r5, [r2]
.L080D7692:
	asrs	r3, r1, #1
	lsls	r0, r3, #3
	adds	r0, r4, r0
	movs	r2, #0
	ldrh	r6, [r0]
	cmp	r5, r6
	bhs	.L080D76A2
	movs	r2, #1
.L080D76A2:
	cmp	r2, #0
	beq	.L080D76AA
	adds	r1, r3, #0
	b	.L080D76B2
.L080D76AA:
	adds	r4, r0, #0
	adds	r4, #8
	subs	r0, r1, r3
	subs	r1, r0, #1
.L080D76B2:
	cmp	r1, #0
	bgt	.L080D7692
.L080D76B6:
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080D7684, .-func_080D7684

@ ============================================================
@ func_080D76C0   stan 0x080D7F08   ours 0x080D76C0 (rom 0x0D76C0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D76C0
	.type func_080D76C0, %function
func_080D76C0:
	push	{r4, r5, lr}
	movs	r4, #1
	adds	r5, r0, #0
	adds	r5, #0xa8
.L080D76C8:
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	adds	r1, r4, #0
	bl	sub_080D30CC
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L080D76E6
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #0x3c]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D76E6:
	adds	r4, #1
	cmp	r4, #0x23
	bls	.L080D76C8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D76C0, .-func_080D76C0

@ ============================================================
@ func_080D76F4   stan 0x080D7F3C   ours 0x080D76F4 (rom 0x0D76F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D76F4
	.type func_080D76F4, %function
func_080D76F4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	movs	r2, #0x92
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	adds	r4, #0x9c
	movs	r0, #2
	str	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D76F4, .-func_080D76F4

@ ============================================================
@ func_080D7718   stan 0x080D7F60   ours 0x080D7718 (rom 0x0D7718)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D7718
	.type func_080D7718, %function
func_080D7718:
	push	{lr}
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080D7726
	bl	func_08050E8C
.L080D7726:
	pop	{r0}
	bx	r0
	.size func_080D7718, .-func_080D7718

@ ============================================================
@ func_080D772C   stan 0x080D7F74   ours 0x080D772C (rom 0x0D772C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D772C
	.type func_080D772C, %function
func_080D772C:
	push	{lr}
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080D773A
	bl	func_08050E5C
.L080D773A:
	pop	{r0}
	bx	r0
	.size func_080D772C, .-func_080D772C

@ ============================================================
@ func_080D7740   stan 0x080D7F88   ours 0x080D7740 (rom 0x0D7740)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D7740
	.type func_080D7740, %function
func_080D7740:
	push	{lr}
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080D774E
	bl	func_08050E74
.L080D774E:
	pop	{r0}
	bx	r0
	.size func_080D7740, .-func_080D7740

@ ============================================================
@ func_080D7754   stan 0x080D7F9C   ours 0x080D7754 (rom 0x0D7754)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D7754
	.type func_080D7754, %function
func_080D7754:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	str	r0, [sp, #0x10]
	str	r1, [sp, #0x14]
	adds	r4, r3, #0
	mov	sl, r2
	cmp	r1, #0x49
	bgt	.L080D7810
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	ldr	r1, [sp, #0x14]
	bl	sub_080D30CC
	adds	r7, r0, #0
	cmp	r7, #0
	bne	.L080D7782
	b	.L080D78BE
.L080D7782:
	add	r1, sp, #8
	ldr	r0, [pc, #0x80]
	mov	r8, r0
	mov	r2, sl
	mov	r0, r8
	ands	r2, r0
	ldrh	r3, [r1]
	ldr	r5, [pc, #0x78]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r2
	strh	r0, [r1]
	lsls	r4, r4, #0x10
	lsrs	r2, r4, #0x10
	movs	r0, #0x3f
	mov	sb, r0
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r6, [r1, #1]
	movs	r3, #3
	adds	r0, r3, #0
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r1, #1]
	lsrs	r4, r4, #0x16
	mov	r2, r8
	ands	r4, r2
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r4
	strh	r0, [r1, #2]
	ldr	r4, [sp, #0x38]
	lsls	r2, r4, #0x10
	lsrs	r0, r2, #0x10
	mov	r4, sb
	ands	r0, r4
	lsls	r0, r0, #2
	ldrb	r4, [r1, #3]
	ands	r3, r4
	orrs	r3, r0
	strb	r3, [r1, #3]
	lsrs	r2, r2, #0x16
	mov	r0, r8
	ands	r2, r0
	ldrh	r0, [r1, #4]
	ands	r5, r0
	orrs	r5, r2
	strh	r5, [r1, #4]
	mov	r4, sp
	mov	r0, sp
	movs	r2, #6
	bl	memcpy
	ldr	r0, [sp, #0x3c]
	strb	r0, [r4, #6]
	adds	r0, r7, #0
	mov	r1, sp
	bl	sub_08031EB0
	ldr	r0, [r7, #0x14]
	ldr	r1, [r0, #0x20]
	adds	r0, r7, #0
	bl	sub_080D30C8
	b	.L080D78BE
	.word	0x03FF0000
	.word	0xFC000000
	.byte	0xFF
	.byte	0xFF
.L080D7810:
	ldr	r0, [sp, #0x10]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	ldr	r1, [sp, #0x14]
	bl	sub_080D30CC
	adds	r7, r0, #0
	cmp	r7, #0
	beq	.L080D78BE
	mov	r5, sp
	ldr	r1, [pc, #0xbc]
	mov	r8, r1
	mov	r1, sl
	mov	r2, r8
	ands	r1, r2
	ldrh	r2, [r5]
	ldr	r3, [pc, #0xb4]
	adds	r0, r3, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r5]
	lsls	r2, r4, #0x10
	lsrs	r0, r2, #0x10
	movs	r4, #0x3f
	mov	sb, r4
	ands	r0, r4
	lsls	r0, r0, #2
	ldrb	r1, [r5, #1]
	movs	r4, #3
	adds	r6, r4, #0
	ands	r6, r1
	orrs	r6, r0
	strb	r6, [r5, #1]
	lsrs	r2, r2, #0x16
	mov	r0, r8
	ands	r2, r0
	ldrh	r1, [r5, #2]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r5, #2]
	ldr	r2, [sp, #0x38]
	lsls	r1, r2, #0x10
	lsrs	r0, r1, #0x10
	mov	r2, sb
	ands	r0, r2
	lsls	r0, r0, #2
	ldrb	r2, [r5, #3]
	ands	r4, r2
	orrs	r4, r0
	strb	r4, [r5, #3]
	lsrs	r1, r1, #0x16
	mov	r0, r8
	ands	r1, r0
	ldrh	r0, [r5, #4]
	ands	r3, r0
	orrs	r3, r1
	strh	r3, [r5, #4]
	mov	r0, sp
	ldrh	r1, [r0]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	lsrs	r6, r6, #2
	ldrh	r2, [r0, #2]
	ldr	r5, [pc, #0x50]
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r6
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	lsrs	r4, r4, #2
	ldrh	r3, [r0, #4]
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r4
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	adds	r0, r7, #0
	bl	sub_0801FC0C
	ldr	r0, [r7, #0x14]
	ldr	r1, [r0, #0x20]
	adds	r0, r7, #0
	bl	sub_080D30C8
.L080D78BE:
	ldr	r1, [sp, #0x14]
	cmp	r1, #0
	bne	.L080D7912
	mov	r2, sl
	cmp	r2, #0x19
	bne	.L080D78D8
	ldr	r0, [sp, #0x10]
	adds	r0, #0x8c
	ldr	r0, [r0]
	ldr	r4, [pc, #0x1c]
	adds	r0, r0, r4
	bl	func_080A04C8
.L080D78D8:
	movs	r1, #0
	mov	r0, sl
	subs	r0, #0x35
	cmp	r0, #0xfe
	bhi	.L080D78F4
	mov	r1, sl
	subs	r1, #0x34
	b	.L080D7900
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x00001CD4
.L080D78F4:
	ldr	r0, [pc, #0x2c]
	add	r0, sl
	cmp	r0, #0xfe
	bhi	.L080D7900
	ldr	r1, [pc, #0x28]
	add	r1, sl
.L080D7900:
	cmp	r1, #0
	ble	.L080D7912
	ldr	r0, [sp, #0x10]
	adds	r0, #0x8c
	ldr	r0, [r0]
	ldr	r2, [pc, #0x20]
	adds	r0, r0, r2
	bl	sub_0800EEAC
.L080D7912:
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFECB
	.word	0xFFFFFECC
	.word	0x00001BD8
	.size func_080D7754, .-func_080D7754

@ ============================================================
@ sub_080D7930   stan 0x080D8178   ours 0x080D7930 (rom 0x0D7930)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D7930
	.type sub_080D7930, %function
sub_080D7930:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x154]
	add	sp, r4
	ldr	r2, [pc, #0x154]
	add	r2, sp, r2
	str	r0, [r2]
	mov	sl, r1
	add	r0, sp, #0x10
	movs	r1, #0x1e
	movs	r2, #4
	bl	func_080091AC
	add	r6, sp, #0x34
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #0x20
	bl	func_0800974C
	mov	r7, sl
	adds	r7, #0x10
	movs	r2, #0
	mov	r3, sl
	ldrh	r0, [r3, #0x10]
	movs	r1, #0x80
	orrs	r0, r1
	strh	r0, [r3, #0x10]
	movs	r4, #0x87
	lsls	r4, r4, #3
	add	r4, sp, r4
	str	r2, [r4]
	str	r2, [r4, #4]
	ldr	r0, [pc, #0x120]
	str	r0, [r4, #8]
	str	r7, [r4, #0xc]
	mov	r5, sl
	adds	r5, #0x68
	adds	r0, r5, #0
	bl	sub_08008AE8
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	sub_080D30CC
	adds	r0, r5, #0
	bl	func_08008AF8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080098B4
	movs	r1, #0x87
	lsls	r1, r1, #3
	add	r1, sp, r1
	movs	r5, #0xf2
	lsls	r5, r5, #5
	adds	r0, r5, #0
	strh	r0, [r1]
	ldrh	r0, [r4]
	mov	r2, sl
	strh	r0, [r2, #0x10]
	movs	r0, #0x3f
	strh	r0, [r1]
	mov	r1, sl
	adds	r1, #0x60
	ldrh	r0, [r4]
	strh	r0, [r1]
	mov	r5, sl
	adds	r5, #0xd0
	adds	r2, #0xc0
	ldr	r0, [pc, #0xd4]
	add	r0, sp, r0
	str	r2, [r0]
	ldr	r3, [pc, #0xd0]
	add	r3, sp, r3
	movs	r0, #0x9c
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080D7AC0
	cmp	r1, #0
	beq	.L080D79E4
	str	r2, [r1]
.L080D79E4:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	ldr	r1, [pc, #0xb4]
	add	r1, sp, r1
	str	r7, [r1]
	adds	r6, r5, #0
	movs	r2, #0xc4
	add	r2, sl
	mov	r8, r2
	movs	r3, #0x8f
	lsls	r3, r3, #3
	add	r3, sp, r3
	movs	r4, #0xa7
	lsls	r4, r4, #3
	add	r4, sp, r4
	str	r3, [r4]
	mov	r5, sl
	adds	r5, #0xc8
	ldr	r7, [pc, #0x98]
	add	r7, sp, r7
	str	r5, [r7]
	ldr	r0, [pc, #0x94]
	add	r0, sp, r0
	ldr	r1, [pc, #0x94]
	add	r1, sp, r1
	str	r0, [r1]
	mov	r2, sl
	adds	r2, #0xcc
	movs	r3, #0xae
	lsls	r3, r3, #3
	add	r3, sp, r3
	str	r2, [r3]
	movs	r4, #0x92
	lsls	r4, r4, #3
	add	r4, sp, r4
	movs	r5, #0xa8
	lsls	r5, r5, #3
	add	r5, sp, r5
	str	r4, [r5]
	mov	r7, sl
	adds	r7, #0xa0
	ldr	r0, [pc, #0x74]
	add	r0, sp, r0
	str	r7, [r0]
	mov	r1, sl
	adds	r1, #0x8c
	movs	r2, #0xaa
	lsls	r2, r2, #3
	add	r2, sp, r2
	str	r1, [r2]
	mov	r3, sl
	adds	r3, #0xb0
	movs	r4, #0xad
	lsls	r4, r4, #3
	add	r4, sp, r4
	str	r3, [r4]
	mov	r5, sl
	adds	r5, #0x90
	ldr	r7, [pc, #0x58]
	add	r7, sp, r7
	str	r5, [r7]
	mov	r0, sl
	adds	r0, #0xa8
	ldr	r1, [pc, #0x50]
	add	r1, sp, r1
	str	r0, [r1]
	mov	r2, sl
	adds	r2, #0x88
	ldr	r3, [pc, #0x4c]
	add	r3, sp, r3
	str	r2, [r3]
	mov	r4, sl
	adds	r4, #0x9c
	movs	r5, #0xab
	lsls	r5, r5, #3
	add	r5, sp, r5
	str	r4, [r5]
	mov	r7, sl
	adds	r7, #0xa4
	movs	r0, #0xac
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r7, [r0]
	b	.L080D7BF2
	.word	0xFA700000
	.word	0x04DCFFFF
	.word	0x4F300000
	.word	0x046C080E
	.word	0x05440000
	.word	0x056C0000
	.word	0x04840000
	.word	0x053C0000
	.word	0x055C0000
	.word	0x05540000
	.word	0x05640000
	.word	0x054C0000
	.byte	0x00
	.byte	0x00
.L080D7AC0:
	adds	r6, r1, #0
	movs	r0, #1
	ldr	r1, [pc, #0x40]
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r0, [r5]
	subs	r0, r6, r0
	asrs	r4, r0, #2
	movs	r0, #0x8e
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r4, [r0]
	ldr	r2, [pc, #0x2c]
	add	r2, sp, r2
	ldr	r0, [r1]
	movs	r1, #0x8e
	lsls	r1, r1, #3
	add	r1, sp, r1
	cmp	r4, r0
	bhs	.L080D7AEA
	adds	r1, r2, #0
.L080D7AEA:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080D7B0C
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L080D7B10
	mov	r0, sb
	bl	func_080D3378
	b	.L080D7B10
	.word	0x00000474
.L080D7B0C:
	movs	r0, #0
	mov	sb, r0
.L080D7B10:
	adds	r7, r0, #0
	ldr	r1, [r5]
	cmp	r6, r1
	beq	.L080D7B24
	subs	r4, r6, r1
	adds	r2, r4, #0
	bl	memmove
	adds	r4, r0, r4
	b	.L080D7B26
.L080D7B24:
	adds	r4, r7, #0
.L080D7B26:
	ldr	r0, [pc, #0xfc]
	add	r0, sp, r0
	ldr	r1, [r0]
	mov	r2, sl
	adds	r2, #0x10
	ldr	r3, [pc, #0xf4]
	add	r3, sp, r3
	str	r2, [r3]
	mov	r6, sl
	adds	r6, #0xd0
	ldr	r2, [r5]
	movs	r0, #0xc4
	add	r0, sl
	mov	r8, r0
	movs	r3, #0x8f
	lsls	r3, r3, #3
	add	r3, sp, r3
	movs	r0, #0xa7
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	mov	r3, sl
	adds	r3, #0xc8
	ldr	r0, [pc, #0xd4]
	add	r0, sp, r0
	str	r3, [r0]
	ldr	r3, [pc, #0xd4]
	add	r3, sp, r3
	ldr	r0, [pc, #0xd4]
	add	r0, sp, r0
	str	r3, [r0]
	mov	r3, sl
	adds	r3, #0xcc
	movs	r0, #0xae
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	movs	r3, #0x92
	lsls	r3, r3, #3
	add	r3, sp, r3
	movs	r0, #0xa8
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	mov	r3, sl
	adds	r3, #0xa0
	ldr	r0, [pc, #0xb4]
	add	r0, sp, r0
	str	r3, [r0]
	subs	r3, #0x14
	movs	r0, #0xaa
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	adds	r3, #0x24
	movs	r0, #0xad
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	subs	r3, #0x20
	ldr	r0, [pc, #0x9c]
	add	r0, sp, r0
	str	r3, [r0]
	adds	r3, #0x18
	ldr	r0, [pc, #0x98]
	add	r0, sp, r0
	str	r3, [r0]
	subs	r3, #0x20
	ldr	r0, [pc, #0x94]
	add	r0, sp, r0
	str	r3, [r0]
	adds	r3, #0x14
	movs	r0, #0xab
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	adds	r3, #8
	movs	r0, #0xac
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	cmp	r1, #0
	beq	.L080D7BDE
.L080D7BCC:
	movs	r3, #0x9c
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080D7BCC
.L080D7BDE:
	cmp	r2, #0
	beq	.L080D7BE8
	adds	r0, r2, #0
	bl	free
.L080D7BE8:
	mov	r1, sb
	adds	r0, r1, r7
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080D7BF2:
	mov	sb, r6
	movs	r0, #0x8f
	lsls	r0, r0, #3
	add	r0, sp, r0
	mov	r2, r8
	str	r2, [r0]
	movs	r3, #0xa7
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r4, [pc, #0x40]
	add	r4, sp, r4
	str	r3, [r4]
	ldr	r4, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r4, r0
	beq	.L080D7C4C
	cmp	r4, #0
	beq	.L080D7C1A
	str	r2, [r4]
.L080D7C1A:
	ldr	r0, [r6, #4]
	adds	r0, #4
	str	r0, [r6, #4]
	b	.L080D7CEA
	.word	0x04740000
	.word	0x05440000
	.word	0x056C0000
	.word	0x04840000
	.word	0x053C0000
	.word	0x055C0000
	.word	0x05540000
	.word	0x05640000
	.word	0x054C0000
	.word	0x04E40000
	.byte	0x00
	.byte	0x00
.L080D7C4C:
	adds	r7, r4, #0
	movs	r0, #1
	movs	r1, #0x90
	lsls	r1, r1, #3
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r0, [r6]
	subs	r0, r7, r0
	asrs	r4, r0, #2
	ldr	r0, [pc, #0x34]
	add	r0, sp, r0
	str	r4, [r0]
	movs	r2, #0x90
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r0, [r1]
	ldr	r1, [pc, #0x24]
	add	r1, sp, r1
	cmp	r4, r0
	bhs	.L080D7C76
	adds	r1, r2, #0
.L080D7C76:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080D7C98
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	malloc
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D7C9C
	mov	r0, r8
	bl	func_080D3378
	b	.L080D7C9C
	.word	0x0000047C
.L080D7C98:
	movs	r0, #0
	mov	r8, r0
.L080D7C9C:
	adds	r5, r0, #0
	mov	r4, sb
	ldr	r1, [r4]
	cmp	r7, r1
	beq	.L080D7CB2
	subs	r4, r7, r1
	adds	r2, r4, #0
	bl	memmove
	adds	r4, r0, r4
	b	.L080D7CB4
.L080D7CB2:
	adds	r4, r5, #0
.L080D7CB4:
	movs	r0, #0x90
	lsls	r0, r0, #3
	add	r0, sp, r0
	ldr	r1, [r0]
	mov	r7, sb
	ldr	r2, [r7]
	cmp	r1, #0
	beq	.L080D7CD4
.L080D7CC4:
	ldr	r3, [pc, #0x54]
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080D7CC4
.L080D7CD4:
	cmp	r2, #0
	beq	.L080D7CDE
	adds	r0, r2, #0
	bl	free
.L080D7CDE:
	mov	r7, r8
	adds	r0, r7, r5
	mov	r1, sb
	str	r5, [r1]
	str	r4, [r1, #4]
	str	r0, [r1, #0xc]
.L080D7CEA:
	mov	sb, r6
	ldr	r0, [pc, #0x30]
	add	r0, sp, r0
	ldr	r2, [pc, #0x30]
	add	r2, sp, r2
	ldr	r2, [r2]
	str	r2, [r0]
	ldr	r3, [pc, #0x2c]
	add	r3, sp, r3
	ldr	r3, [r3]
	movs	r4, #0x9d
	lsls	r4, r4, #3
	add	r4, sp, r4
	str	r3, [r4]
	ldr	r4, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r4, r0
	beq	.L080D7D2C
	cmp	r4, #0
	beq	.L080D7D14
	str	r2, [r4]
.L080D7D14:
	ldr	r0, [r6, #4]
	adds	r0, #4
	str	r0, [r6, #4]
	b	.L080D7DCC
	.word	0x000004E4
	.word	0x00000484
	.word	0x0000056C
	.word	0x0000053C
.L080D7D2C:
	adds	r7, r4, #0
	movs	r0, #1
	ldr	r1, [pc, #0x40]
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r0, [r6]
	subs	r0, r7, r0
	asrs	r4, r0, #2
	movs	r0, #0x91
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r4, [r0]
	ldr	r2, [pc, #0x2c]
	add	r2, sp, r2
	ldr	r0, [r1]
	movs	r1, #0x91
	lsls	r1, r1, #3
	add	r1, sp, r1
	cmp	r4, r0
	bhs	.L080D7D56
	adds	r1, r2, #0
.L080D7D56:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080D7D78
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	malloc
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D7D7C
	mov	r0, r8
	bl	func_080D3378
	b	.L080D7D7C
	.word	0x0000048C
.L080D7D78:
	movs	r0, #0
	mov	r8, r0
.L080D7D7C:
	adds	r5, r0, #0
	mov	r0, sb
	ldr	r1, [r0]
	cmp	r7, r1
	beq	.L080D7D94
	subs	r4, r7, r1
	adds	r0, r5, #0
	adds	r2, r4, #0
	bl	memmove
	adds	r4, r0, r4
	b	.L080D7D96
.L080D7D94:
	adds	r4, r5, #0
.L080D7D96:
	ldr	r0, [pc, #0x68]
	add	r0, sp, r0
	ldr	r1, [r0]
	mov	r3, sb
	ldr	r2, [r3]
	cmp	r1, #0
	beq	.L080D7DB6
.L080D7DA4:
	movs	r7, #0x9d
	lsls	r7, r7, #3
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r0, [r7]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080D7DA4
.L080D7DB6:
	cmp	r2, #0
	beq	.L080D7DC0
	adds	r0, r2, #0
	bl	free
.L080D7DC0:
	mov	r1, r8
	adds	r0, r1, r5
	mov	r2, sb
	str	r5, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080D7DCC:
	adds	r5, r6, #0
	movs	r0, #0x92
	lsls	r0, r0, #3
	add	r0, sp, r0
	movs	r3, #0xae
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	str	r3, [r0]
	movs	r4, #0xa8
	lsls	r4, r4, #3
	add	r4, sp, r4
	ldr	r4, [r4]
	mov	sb, r4
	ldr	r4, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r4, r0
	beq	.L080D7E04
	cmp	r4, #0
	beq	.L080D7DF6
	str	r3, [r4]
.L080D7DF6:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	b	.L080D7E98
	.word	0x048C0000
	.byte	0x00
	.byte	0x00
.L080D7E04:
	adds	r7, r4, #0
	movs	r0, #1
	movs	r1, #0x93
	lsls	r1, r1, #3
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r0, [r5]
	subs	r0, r7, r0
	asrs	r4, r0, #2
	ldr	r0, [pc, #0x34]
	add	r0, sp, r0
	str	r4, [r0]
	movs	r2, #0x93
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r0, [r1]
	ldr	r1, [pc, #0x24]
	add	r1, sp, r1
	cmp	r4, r0
	bhs	.L080D7E2E
	adds	r1, r2, #0
.L080D7E2E:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080D7E50
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	malloc
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D7E54
	mov	r0, r8
	bl	func_080D3378
	b	.L080D7E54
	.word	0x00000494
.L080D7E50:
	movs	r0, #0
	mov	r8, r0
.L080D7E54:
	adds	r6, r0, #0
	ldr	r1, [r5]
	cmp	r7, r1
	beq	.L080D7E68
	subs	r4, r7, r1
	adds	r2, r4, #0
	bl	memmove
	adds	r4, r0, r4
	b	.L080D7E6A
.L080D7E68:
	adds	r4, r6, #0
.L080D7E6A:
	movs	r0, #0x93
	lsls	r0, r0, #3
	add	r0, sp, r0
	ldr	r1, [r0]
	ldr	r2, [r5]
	cmp	r1, #0
	beq	.L080D7E84
.L080D7E78:
	mov	r7, sb
	ldr	r0, [r7]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080D7E78
.L080D7E84:
	cmp	r2, #0
	beq	.L080D7E8E
	adds	r0, r2, #0
	bl	free
.L080D7E8E:
	mov	r1, r8
	adds	r0, r1, r6
	str	r6, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080D7E98:
	movs	r0, #4
	bl	sub_080005D4
	ldr	r2, [pc, #0x114]
	add	r2, sp, r2
	ldr	r1, [r2]
	bl	func_08009308
	ldr	r3, [pc, #0x10c]
	add	r3, sp, r3
	ldr	r5, [r3]
	adds	r4, r0, #0
	adds	r6, r5, #0
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080D7EC2
	cmp	r0, #0
	beq	.L080D7EC2
	movs	r1, #3
	bl	func_0800932C
.L080D7EC2:
	str	r4, [r5]
	movs	r0, #0x68
	bl	sub_080005D4
	movs	r7, #0xaa
	lsls	r7, r7, #3
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r1, [r7]
	bl	func_0803B244
	movs	r1, #0xad
	lsls	r1, r1, #3
	add	r1, sp, r1
	ldr	r5, [r1]
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080D7EF8
	cmp	r1, #0
	beq	.L080D7EF8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D7EF8:
	str	r4, [r5]
	ldr	r2, [pc, #0xc0]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r0, [r2]
	cmp	r0, #0x29
	bne	.L080D7FCC
	mov	r0, sl
	adds	r0, #0x94
	ldrb	r1, [r0]
	adds	r6, r0, #0
	cmp	r1, #0
	beq	.L080D7FCC
	ldr	r3, [pc, #0xac]
	add	r3, sp, r3
	ldr	r5, [r3]
	movs	r4, #0xaa
	lsls	r4, r4, #3
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r1, [r4]
	ldr	r7, [pc, #0xa0]
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r2, [r7]
	movs	r4, #0x87
	lsls	r4, r4, #3
	add	r4, sp, r4
	adds	r0, r4, #0
	movs	r3, #0
	bl	func_0801F910
	ldr	r2, [r4]
	ldr	r1, [pc, #0x8c]
	add	r1, sp, r1
	ldr	r0, [pc, #0x88]
	add	r0, sp, r0
	str	r4, [r0]
	str	r2, [r1, #4]
	movs	r0, #0
	str	r0, [r4]
	adds	r4, r2, #0
	ldr	r0, [pc, #0x70]
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r1, [r0]
	cmp	r4, r1
	beq	.L080D7F68
	cmp	r1, #0
	beq	.L080D7F68
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D7F68:
	str	r4, [r5]
	movs	r0, #0x87
	lsls	r0, r0, #3
	add	r0, sp, r0
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080D7F82
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D7F82:
	ldr	r1, [r6]
	lsls	r1, r1, #8
	lsrs	r1, r1, #0x10
	mov	r0, sl
	adds	r0, #0x98
	movs	r2, #0
	ldrsh	r5, [r0, r2]
	adds	r0, #2
	movs	r3, #0
	ldrsh	r4, [r0, r3]
	mov	r0, sl
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_080DBA6C
	movs	r0, #0
	str	r0, [sp]
	mov	r0, sl
	movs	r1, #0
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_080DBB18
	b	.L080D803C
	.word	0x05440000
	.word	0x055C0000
	.word	0x05540000
	.word	0x05640000
	.word	0x054C0000
	.word	0x049C0000
	.byte	0x00
	.byte	0x00
.L080D7FCC:
	ldr	r4, [pc, #0x90]
	add	r4, sp, r4
	ldr	r5, [r4]
	movs	r6, #0xaa
	lsls	r6, r6, #3
	add	r6, sp, r6
	ldr	r6, [r6]
	ldr	r1, [r6]
	ldr	r7, [pc, #0x84]
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r2, [r7]
	movs	r4, #0x87
	lsls	r4, r4, #3
	add	r4, sp, r4
	adds	r0, r4, #0
	movs	r3, #1
	bl	func_0801F910
	ldr	r2, [r4]
	ldr	r1, [pc, #0x70]
	add	r1, sp, r1
	ldr	r0, [pc, #0x6c]
	add	r0, sp, r0
	str	r4, [r0]
	str	r2, [r1, #4]
	movs	r0, #0
	str	r0, [r4]
	adds	r4, r2, #0
	ldr	r0, [pc, #0x58]
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r1, [r0]
	cmp	r4, r1
	beq	.L080D8022
	cmp	r1, #0
	beq	.L080D8022
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D8022:
	str	r4, [r5]
	movs	r0, #0x87
	lsls	r0, r0, #3
	add	r0, sp, r0
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080D803C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080D803C:
	movs	r0, #0
	movs	r1, #0xab
	lsls	r1, r1, #3
	add	r1, sp, r1
	ldr	r1, [r1]
	str	r0, [r1]
	ldr	r2, [pc, #0x20]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r0, [r2]
	cmp	r0, #0x2e
	bls	.L080D8056
	b	.L080D879C
.L080D8056:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	lsls	r4, r4, #0x15
	movs	r0, r0
	lsls	r4, r1, #0x15
	movs	r0, r0
	lsls	r4, r4, #0x12
	movs	r0, r0
	.word	0x00000554
	.word	0x080D8074
	.word	0x080D8130
	.word	0x080D8188
	.word	0x080D837C
	.word	0x080D8322
	.word	0x080D83E4
	.word	0x080D8440
	.word	0x080D8278
	.word	0x080D82D4
	.word	0x080D849C
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D85D8
	.word	0x080D875C
	.word	0x080D875C
	.word	0x080D875C
	.word	0x080D875C
	.word	0x080D8620
	.word	0x080D8594
	.word	0x080D86F0
	.word	0x080D8594
	.word	0x080D8558
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D86A8
	.word	0x080D8594
	.word	0x080D8594
	.word	0x46504910
	.word	0xF0032200
	.word	0x480FFC87
	.word	0x23DB6802
	.word	0x18D2009B
	.word	0x42402020
	.word	0x446C4C0C
	.word	0x40208824
	.word	0x43082106
	.word	0x0E000600
	.word	0x4D084909
	.word	0x882D446D
	.word	0x43014029
	.word	0x40014807
	.word	0x2001231D
	.word	0x60537010
	.word	0xE3138111
	.word	0x00000363
	.word	0x0300040C
	.word	0x000004EC
	.word	0xFFFFFF00
	.word	0xFFFFF81F
	.word	0x446E4E37
	.word	0x68306836
	.word	0x27946801
	.word	0x19C9007F
	.word	0xF7FA6809
	.word	0x200CFF95
	.word	0xFA18F728
	.word	0x91002101
	.word	0x221F2100
	.word	0xF7642300
	.word	0x4654F897
	.word	0x1C0534B4
	.word	0x1C266821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFF7EF7FA
	.word	0x20AA6025
	.word	0x446800C0
	.word	0x68016800
	.word	0x18884A23
	.word	0x07807800
	.word	0xDA092800
	.word	0x18C84B21
	.word	0x28007800
	.word	0x6830D104
	.word	0x68C96841
	.word	0xFF66F7FA
	.word	0x25006834
	.word	0x446F4F19
	.word	0x6838683F
	.word	0x31B06801
	.word	0xF7FA6809
	.word	0x0600FF5B
	.word	0xD10B2800
	.word	0x00C921AA
	.word	0x68094469
	.word	0x8A416808
	.word	0x0E890549
	.word	0x40082001
	.word	0xD0002800
	.word	0x1C2A2501
	.word	0x00DB23AA
	.word	0x681B446B
	.word	0x31106819
	.word	0x30081C20
	.word	0xFC64F764
	.word	0x24AA6830
	.word	0x446C00E4
	.word	0x68216824
	.word	0x30086889
	.word	0xFEDCF764
	.word	0x446D4D05
	.word	0x6828682D
	.word	0x0000E164
	.word	0x00000564
	.word	0x00002210
	.word	0x000034C4
	.word	0x0000055C
	.word	0x26AB2401
	.word	0x446E00F6
	.word	0x60346836
	.word	0xF7282010
	.word	0x9400F9A5
	.word	0x91012104
	.word	0x221F2100
	.word	0xF7632300
	.word	0x4654FD39
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFF0AF7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFF02F7FA
	.word	0x446F4F02
	.word	0x6838683F
	.word	0x0000E130
	.word	0x0000055C
	.word	0x20AB2401
	.word	0x446800C0
	.word	0x60046800
	.word	0xF7282010
	.word	0x9400F977
	.word	0x91012105
	.word	0x221F2100
	.word	0xF7632300
	.word	0x4654FD0B
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFEDCF7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFED4F7FA
	.word	0x2401E102
	.word	0x00D222AB
	.word	0x6812446A
	.word	0x20106014
	.word	0xF950F728
	.word	0x94019400
	.word	0x221F2100
	.word	0xF7632300
	.word	0x4654FCE5
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFEB6F7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFEAEF7FA
	.word	0x446B4B02
	.word	0x6818681B
	.word	0x0000E0DC
	.word	0x0000055C
	.word	0x25AB2401
	.word	0x446D00ED
	.word	0x602C682D
	.word	0x446E4E15
	.word	0x68306836
	.word	0x27946801
	.word	0x19C9007F
	.word	0xF7FA6809
	.word	0x2010FE95
	.word	0xF918F728
	.word	0x21009400
	.word	0x221F9101
	.word	0xF7632300
	.word	0x4654FCAD
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFE7EF7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFE76F7FA
	.word	0x0000E0A4
	.word	0x00000564
	.word	0x22AB2401
	.word	0x446A00D2
	.word	0x60146812
	.word	0xF7282010
	.word	0x9400F8EF
	.word	0x91012102
	.word	0x221F2100
	.word	0xF7632300
	.word	0x4654FC83
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFE54F7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFE4CF7FA
	.word	0x446B4B02
	.word	0x6818681B
	.word	0x0000E07A
	.word	0x0000055C
	.word	0x25AB2401
	.word	0x446D00ED
	.word	0x602C682D
	.word	0xF7282010
	.word	0x9400F8C1
	.word	0x91012103
	.word	0x221F2100
	.word	0xF7632300
	.word	0x4654FC55
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFE26F7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFE1EF7FA
	.word	0x446E4E02
	.word	0x68306836
	.word	0x0000E04C
	.word	0x0000055C
	.word	0x27AB2006
	.word	0x446F00FF
	.word	0x6038683F
	.word	0xF7282004
	.word	0x1C06F893
	.word	0x00ED2587
	.word	0x1C28446D
	.word	0xFF54F72F
	.word	0x446C4C1F
	.word	0xF72F1C20
	.word	0x2001F927
	.word	0x95019000
	.word	0x1C309402
	.word	0x221F2100
	.word	0xF7782300
	.word	0x4654FAB9
	.word	0x1C0534AC
	.word	0x1C266820
	.word	0xD0044285
	.word	0xD0022800
	.word	0xF7782103
	.word	0x6025FAD3
	.word	0x44684811
	.word	0xF72F2102
	.word	0x2087F90F
	.word	0x446800C0
	.word	0xF72F2102
	.word	0x6830FF31
	.word	0xFAF2F778
	.word	0x490B6830
	.word	0x4B0C4A0B
	.word	0x24004D0C
	.word	0x94019500
	.word	0x94039402
	.word	0xFB38F778
	.word	0x44694909
	.word	0x68086809
	.word	0x22014908
	.word	0xF7302301
	.word	0xE12FFF0D
	.word	0x0000043C
	.word	0x080EFDF8
	.word	0x080EFE08
	.word	0x080EFE18
	.word	0x080EFE24
	.word	0x0000055C
	.word	0x00000889
	.word	0x6802481A
	.word	0x009B23DB
	.word	0x202018D2
	.word	0x249E4240
	.word	0x446C00E4
	.word	0x40208824
	.word	0x43082106
	.word	0x0E000600
	.word	0x259E4913
	.word	0x446D00ED
	.word	0x4029882D
	.word	0x48114301
	.word	0x231D4001
	.word	0x70102001
	.word	0x81116053
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A314656
	.word	0x40084809
	.word	0x46528230
	.word	0x88113260
	.word	0x40084807
	.word	0x46508010
	.word	0x8003305C
	.word	0x0000E0BF
	.word	0x0300040C
	.word	0xFFFFFF00
	.word	0xFFFFF81F
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A394657
	.word	0x40084809
	.word	0x46528238
	.word	0x88113260
	.word	0x40084807
	.word	0x46508010
	.word	0x8003305C
	.word	0x68004805
	.word	0x46513008
	.word	0x68093194
	.word	0x0000E095
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x0300040C
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A014650
	.word	0x4008480D
	.word	0x82084651
	.word	0x32604652
	.word	0x480B8811
	.word	0x80104008
	.word	0x305C4650
	.word	0x22AA8003
	.word	0x446A00D2
	.word	0x68116812
	.word	0x18C84B06
	.word	0x06507802
	.word	0xDA092800
	.word	0x42492101
	.word	0x0000E017
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x00002C4A
	.word	0x19084C06
	.word	0x20037801
	.word	0x28034008
	.word	0x09D0D108
	.word	0x28002102
	.word	0x2101D005
	.word	0x0000E003
	.word	0x00002C48
	.word	0x48022100
	.word	0x30086800
	.word	0x0000E04D
	.word	0x0300040C
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A294655
	.word	0x40084809
	.word	0x46528228
	.word	0x88113260
	.word	0x40084807
	.word	0x46508010
	.word	0x8003305C
	.word	0x68004805
	.word	0x46513008
	.word	0x68093194
	.word	0x0000E02D
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x0300040C
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A314656
	.word	0x40084811
	.word	0x46528230
	.word	0x88113260
	.word	0x4008480F
	.word	0x46508010
	.word	0x8003305C
	.word	0x6800480D
	.word	0x32081C02
	.word	0x00FF27AA
	.word	0x683F446F
	.word	0x490A6838
	.word	0x21001840
	.word	0x28007800
	.word	0x2101D100
	.word	0xF7661C10
	.word	0x4650FEF5
	.word	0xFFD6F7FE
	.word	0x0000E028
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x0300040C
	.word	0x00002C4C
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A114652
	.word	0x40084819
	.word	0x32608210
	.word	0x48188811
	.word	0x80104008
	.word	0x305C4650
	.word	0x48168003
	.word	0x30086800
	.word	0x31944651
	.word	0xF7667809
	.word	0x4650FECB
	.word	0xFFACF7FE
.L080D879C:
	add	r0, sp, #0x10
	bl	func_08009270
	movs	r3, #0xaa
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3]
	ldr	r1, [r0, #0x10]
	ldr	r0, [pc, #0x34]
	add	r0, sp, r0
	str	r1, [r0]
	bl	sub_080D099C
	movs	r4, #0
	ldr	r5, [pc, #0x2c]
	add	r5, sp, r5
	str	r4, [r5]
	movs	r6, #0xab
	lsls	r6, r6, #3
	add	r6, sp, r6
	ldr	r6, [r6]
	ldr	r0, [r6]
	cmp	r0, #0x1d
	bhi	.L080D88A8
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x0300040C
	.word	0x000004CC
	.word	0x000004F4
	.word	0x080D87F0
	.word	0x080D8868
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D8890
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D8890
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x446F4F07
	.word	0x6838683F
	.word	0xFE1CF730
	.word	0x14000400
	.word	0x43014241
	.word	0x48030FC9
	.word	0x60014468
	.word	0x0000E010
	.word	0x0000055C
	.word	0x000004F4
	.word	0x4A022101
	.word	0x6011446A
	.word	0x0000E006
	.word	0x000004F4
	.word	0x4C082300
	.word	0x6023446C
.L080D88A8:
	movs	r5, #0xab
	lsls	r5, r5, #3
	add	r5, sp, r5
	ldr	r5, [r5]
	ldr	r0, [r5]
	cmp	r0, #0x1d
	bls	.L080D88B8
	b	.L080D8B9C
.L080D88B8:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	lsls	r4, r6, #0x13
	movs	r0, r0
	.word	0x080D88CC
	.word	0x080D8944
	.word	0x080D8970
	.word	0x080D89D0
	.word	0x080D8944
	.word	0x080D8944
	.word	0x080D8944
	.word	0x080D89A8
	.word	0x080D8944
	.word	0x080D8970
	.word	0x080D8970
	.word	0x080D89A8
	.word	0x080D89A8
	.word	0x080D89A8
	.word	0x080D8970
	.word	0x080D8A3C
	.word	0x080D8A3C
	.word	0x080D8A3C
	.word	0x080D8A78
	.word	0x080D8B10
	.word	0x080D8B68
	.word	0x080D8A3C
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x30B44650
	.word	0x46566805
	.word	0x384C366C
	.word	0xF8CAF730
	.word	0x90006869
	.word	0x1C286ACC
	.word	0x4F03A90D
	.word	0x683A446F
	.word	0xF7FA1C33
	.word	0xE117FBB5
	.word	0x00000544
	.word	0x30B84650
	.word	0x46546805
	.word	0x3850346C
	.word	0xF8B4F730
	.word	0x90019400
	.word	0x44684806
	.word	0x90026800
	.word	0xA9041C28
	.word	0x4C04AA0D
	.word	0x6823446C
	.word	0xFA02F763
	.word	0x0000E0FE
	.word	0x0000056C
	.word	0x00000544
	.word	0x30AC4650
	.word	0x46546805
	.word	0x3844346C
	.word	0xF898F730
	.word	0x90019400
	.word	0x446E4E03
	.word	0x96026836
	.word	0xA9041C28
	.word	0x0000E095
	.word	0x0000056C
	.word	0x30AC4650
	.word	0x2D006805
	.word	0x4654D012
	.word	0x3844346C
	.word	0xF882F730
	.word	0x90019400
	.word	0x44684812
	.word	0x90026800
	.word	0xA9041C28
	.word	0x4C10AA0D
	.word	0x6823446C
	.word	0xF864F778
	.word	0x30E84650
	.word	0x28007800
	.word	0xE0C7D000
	.word	0x30B44650
	.word	0x2E006806
	.word	0xE0C1D100
	.word	0x356C4655
	.word	0xF730384C
	.word	0x6871F863
	.word	0x6ACC9000
	.word	0xA90D1C30
	.word	0x446E4E02
	.word	0xE0906832
	.word	0x0000056C
	.word	0x00000544
	.word	0x30AC4650
	.word	0x2D006805
	.word	0xE0A9D100
	.word	0x346C4654
	.word	0xF7303844
	.word	0x9400F84B
	.word	0x4F069001
	.word	0x683F446F
	.word	0x1C289702
	.word	0xAA0DA904
	.word	0x446C4C03
	.word	0xF7786823
	.word	0xE095F82D
	.word	0x0000056C
	.word	0x00000544
	.word	0x30AC4650
	.word	0x2D006805
	.word	0xE08BD100
	.word	0x8902A804
	.word	0x42402003
	.word	0x06004010
	.word	0x4B1C0E00
	.word	0x40111C19
	.word	0x20414301
	.word	0x40084240
	.word	0x0E000600
	.word	0x43014019
	.word	0x4008207F
	.word	0x43014019
	.word	0x42402021
	.word	0x06004008
	.word	0x40190E00
	.word	0x20114301
	.word	0x40084240
	.word	0x0E000600
	.word	0x43014019
	.word	0x00C02089
	.word	0xF7304468
	.word	0x4654FB8D
	.word	0x4650346C
	.word	0xF7303068
	.word	0x9400F803
	.word	0x4E089001
	.word	0x6836446E
	.word	0x1C289602
	.word	0x00C92189
	.word	0xAA0D4469
	.word	0x446F4F04
	.word	0xF777683B
	.word	0xE04BFFE3
	.word	0xFFFFFF00
	.word	0x0000056C
	.word	0x00000544
	.word	0x44694913
	.word	0x68086809
	.word	0xFCC8F730
	.word	0x14000400
	.word	0x43014241
	.word	0xDA392900
	.word	0x30E84650
	.word	0x28007800
	.word	0x4650D134
	.word	0x680630B4
	.word	0xD02F2E00
	.word	0x356C4655
	.word	0xF72F384C
	.word	0x6871FFD1
	.word	0x6ACC9000
	.word	0xA90D1C30
	.word	0x446B4B04
	.word	0x1C2B681A
	.word	0xFABCF7FA
	.word	0x0000E01E
	.word	0x0000055C
	.word	0x00000544
	.word	0x30E84650
	.word	0x28007800
	.word	0x4650D114
	.word	0x680630B4
	.word	0xD00F2E00
	.word	0x356C4655
	.word	0xF72F384C
	.word	0x6871FFB1
	.word	0x6ACC9000
	.word	0xA90D1C30
	.word	0x446E4E09
	.word	0x1C2B6832
	.word	0xFA9CF7FA
.L080D8B9C:
	movs	r7, #0xab
	lsls	r7, r7, #3
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r0, [r7]
	cmp	r0, #0x1d
	bls	.L080D8BAE
	bl	sub_080DA29A
.L080D8BAE:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	lsls	r4, r0, #0x15
	movs	r0, r0
	.word	0x080D8BC0
	.word	0x080D8C38
	.word	0x080D94FA
	.word	0x080D9A2C
	.word	0x080D8DE4
	.word	0x080D8EBC
	.word	0x080D8F98
	.word	0x080D9168
	.word	0x080D9488
	.word	0x080D98EE
	.word	0x080D99EC
	.word	0x080D93DC
	.word	0x080D944A
	.word	0x080D9128
	.word	0x080D9088
	.word	0x080D9D38
	.word	0x080D9D4A
	.word	0x080D9D70
	.word	0x080D9D82
	.word	0x080D9E9C
	.word	0x080D9EEC
	.word	0x080D9F50
	.word	0x080D9F0C
	.word	0x080D9F2C
	.word	0x080D9F7C
	.word	0x080DA204
	.word	0x080D9F94
	.word	0x080D9FC8
	.word	0x080DA220
	.word	0x080DA250
	.word	0x080DA280
	.word	0x8885A804
	.word	0x48408801
	.word	0x60014468
	.word	0x4028200C
	.word	0xD1012800
	.word	0xFB25F001
	.word	0x30B44650
	.word	0xF7626800
	.word	0x1C06FFEB
	.word	0x44694939
	.word	0x68086809
	.word	0x6C0A6801
	.word	0xF7FA214B
	.word	0x1C03FA2F
	.word	0x68044835
	.word	0x009222DE
	.word	0x46901912
	.word	0x446F4F31
	.word	0x6838683F
	.word	0x6C0A6801
	.word	0x27B02100
	.word	0x446F00FF
	.word	0xF7FA603B
	.word	0x1C02FA1B
	.word	0x00C020B0
	.word	0x68034468
	.word	0xD0032E03
	.word	0xD0012E00
	.word	0xFAF7F001
	.word	0x21002600
	.word	0x68384647
	.word	0xD1002800
	.word	0x29002101
	.word	0x21E3D014
	.word	0x18600089
	.word	0x68002100
	.word	0xD1002800
	.word	0x29002101
	.word	0x279AD00A
	.word	0x19E000FF
	.word	0x68002100
	.word	0xD1002800
	.word	0x29002101
	.word	0x2601D000
	.word	0xD1012E00
	.word	0xFAD5F001
	.word	0xD00D2B00
	.word	0x49151C18
	.word	0x600A4469
	.word	0xF8CEF75F
	.word	0x4B120600
	.word	0x681A446B
	.word	0xD0012800
	.word	0xFAC5F001
	.word	0x30946950
	.word	0x1C106801
	.word	0xF9D6F7FA
	.word	0x28000600
	.word	0xF001D101
	.word	0x4806FABA
	.word	0x78414468
	.word	0x40082002
	.word	0xD0212800
	.word	0x40282008
	.word	0xD0092800
	.word	0xE03C2004
	.word	0x000004AC
	.word	0x00000564
	.word	0x0300040C
	.word	0x0000057C
	.word	0x40052004
	.word	0xD1012D00
	.word	0xFA9FF001
	.word	0x26AB2005
	.word	0x446E00F6
	.word	0x60306836
	.word	0x446F4F02
	.word	0x6838683F
	.word	0x0000E02C
	.word	0x0000055C
	.word	0x00C921AA
	.word	0x68094469
	.word	0x4A096808
	.word	0x78001880
	.word	0xD10F2800
	.word	0x40282008
	.word	0xD00B2800
	.word	0x30B44650
	.word	0x68416800
	.word	0xF7FA6949
	.word	0x2007F993
	.word	0xF908F001
	.word	0x000034C4
	.word	0x40052004
	.word	0xD1012D00
	.word	0xFA71F001
	.word	0x24AB2003
	.word	0x446C00E4
	.word	0x60206824
	.word	0x446D4D05
	.word	0x6828682D
	.word	0x22014904
	.word	0xF7302301
	.word	0xF001FAD5
	.word	0x0000FA60
	.word	0x0000055C
	.word	0x00000889
	.word	0x446E4E30
	.word	0x68306836
	.word	0xFB5EF730
	.word	0x14000400
	.word	0x43014241
	.word	0x2F000FCF
	.word	0xF001D001
	.word	0x2487FA4C
	.word	0x446C00E4
	.word	0x46802001
	.word	0x20146020
	.word	0xFBE0F727
	.word	0x00C921AA
	.word	0x68094469
	.word	0x46896809
	.word	0x00ED2589
	.word	0x1C29446D
	.word	0xC14CCC4C
	.word	0x6001491F
	.word	0x60414649
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9584469
	.word	0x4C1BC258
	.word	0x6020446C
	.word	0xF7272010
	.word	0x6822FBC3
	.word	0x602A6027
	.word	0x00C921AA
	.word	0x68094469
	.word	0x4915680B
	.word	0x602F6001
	.word	0x60836042
	.word	0x73024642
	.word	0x00DB23AC
	.word	0x681D446B
	.word	0x1C2E1C04
	.word	0x428C6831
	.word	0x2900D007
	.word	0x6808D005
	.word	0x1C086882
	.word	0xF7FA2103
	.word	0x602CF91F
	.word	0x00FF27AC
	.word	0x683F446F
	.word	0x21006838
	.word	0x4B066039
	.word	0x681B446B
	.word	0xE0D56018
	.word	0x0000055C
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E52F4
	.word	0x000004DC
	.word	0x446C4C30
	.word	0x68206824
	.word	0xFAF2F730
	.word	0x14000400
	.word	0x43014241
	.word	0x060C0FC9
	.word	0x2F000E27
	.word	0xF001D001
	.word	0x2010F9DE
	.word	0xFB78F727
	.word	0x25AA1C06
	.word	0x446D00ED
	.word	0x682D682D
	.word	0x482446A8
	.word	0x60756030
	.word	0xF7272014
	.word	0x4922FB6B
	.word	0x71076001
	.word	0x238D1D85
	.word	0x88C2009B
	.word	0x1C214C1F
	.word	0x43194011
	.word	0x786A80C1
	.word	0x1C192303
	.word	0x70694011
	.word	0x1C21886A
	.word	0x80694011
	.word	0x400B78E9
	.word	0x88A970EB
	.word	0x80AC400C
	.word	0x60014916
	.word	0x60C14641
	.word	0x60B06107
	.word	0x22AC60F7
	.word	0x446A00D2
	.word	0x1C236814
	.word	0x428E6819
	.word	0x2900D007
	.word	0x6808D005
	.word	0x1C086882
	.word	0xF7FA2103
	.word	0x6026F8B5
	.word	0x00E424AC
	.word	0x6824446C
	.word	0x20006821
	.word	0x4E086020
	.word	0x6836446E
	.word	0xF0016031
	.word	0x0000FC81
	.word	0x0000055C
	.word	0x080E5054
	.word	0x080E5284
	.word	0xFFFFFC00
	.word	0x080E5064
	.word	0x000004DC
	.word	0x446F4F36
	.word	0x6838683F
	.word	0xFA84F730
	.word	0x14000400
	.word	0x43014241
	.word	0x2E000FCE
	.word	0xF001D001
	.word	0x2487F972
	.word	0x446C00E4
	.word	0x60202001
	.word	0xF7272014
	.word	0x21AAFB07
	.word	0x446900C9
	.word	0x68096809
	.word	0x25894688
	.word	0x446D00ED
	.word	0xCC8C1C29
	.word	0x4926C18C
	.word	0x46416001
	.word	0x1C026041
	.word	0x21893208
	.word	0x446900C9
	.word	0xC298C998
	.word	0x446C4C21
	.word	0x200C6020
	.word	0xFAEAF727
	.word	0x60266823
	.word	0x21AA602B
	.word	0x446900C9
	.word	0x680A6809
	.word	0x6001491B
	.word	0x602E6042
	.word	0x22AC6083
	.word	0x446A00D2
	.word	0x1C046815
	.word	0x68191C2B
	.word	0xD007428C
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xF848F7FA
	.word	0x24AC602C
	.word	0x446C00E4
	.word	0x68206824
	.word	0x60212100
	.word	0x446E4E0D
	.word	0x60306836
	.word	0x44684809
	.word	0x29006801
	.word	0xF001D101
	.word	0x6808FC0F
	.word	0x1C086882
	.word	0xF7FA2103
	.word	0xF001F82F
	.word	0x0000FC07
	.word	0x0000055C
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E52D4
	.word	0x000004DC
	.word	0x34B84654
	.word	0xF7626820
	.word	0x2800FDCF
	.word	0xF001D001
	.word	0x2500F900
	.word	0x428D6821
	.word	0x2900D007
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF7FA2103
	.word	0x6025F80D
	.word	0xF7272004
	.word	0x1C06FA8D
	.word	0x00ED2587
	.word	0x1C28446D
	.word	0xF94EF72F
	.word	0x446C4C16
	.word	0xF72E1C20
	.word	0x2001FB21
	.word	0x95019000
	.word	0x1C309402
	.word	0x221F2100
	.word	0xF7772300
	.word	0x4654FCB3
	.word	0x1C0534AC
	.word	0x1C266820
	.word	0xD0044285
	.word	0xD0022800
	.word	0xF7772103
	.word	0x6025FCCD
	.word	0x44684808
	.word	0xF72E2102
	.word	0x2087FB09
	.word	0x446800C0
	.word	0xF72F2102
	.word	0x6830F92B
	.word	0xFCE6F777
	.word	0xF000200C
	.word	0x0000FF75
	.word	0x0000043C
	.word	0x34AC4654
	.word	0xF7776820
	.word	0x2803FCC7
	.word	0xF001D001
	.word	0x6820F8B0
	.word	0x4A074906
	.word	0x4D084B07
	.word	0x95002400
	.word	0x94029401
	.word	0xF7779403
	.word	0x2006FD23
	.word	0xF88BF001
	.word	0x080EFDF8
	.word	0x080EFE08
	.word	0x080EFE18
	.word	0x080EFE24
	.word	0x446A4A11
	.word	0x68106812
	.word	0xF99CF730
	.word	0x14000400
	.word	0x43014241
	.word	0x2E000FCE
	.word	0xF001D001
	.word	0x4654F88A
	.word	0x682034AC
	.word	0xFC98F777
	.word	0xD10F2806
	.word	0x8880A804
	.word	0x40082102
	.word	0xD1012800
	.word	0xF87BF001
	.word	0xF7776820
	.word	0x200AFCAB
	.word	0xFF04F000
	.word	0x0000055C
	.word	0xF7776820
	.word	0x2802FCE1
	.word	0x2802D050
	.word	0x2801DC03
	.word	0xF001D009
	.word	0x2803F868
	.word	0xE091D100
	.word	0xD1002804
	.word	0xF001E0FC
	.word	0x4C1DF860
	.word	0x6824446C
	.word	0x491C6820
	.word	0x23012201
	.word	0xF8CAF730
	.word	0x25AB200B
	.word	0x446D00ED
	.word	0x6028682D
	.word	0x00E42487
	.word	0x2008446C
	.word	0x20146020
	.word	0xF9E6F727
	.word	0x00FF27AA
	.word	0x683F446F
	.word	0x46B8683F
	.word	0x00ED2589
	.word	0x1C29446D
	.word	0xC18CCC8C
	.word	0x6001490D
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9984469
	.word	0x4909C298
	.word	0x600E4469
	.word	0x200C6028
	.word	0xF9C8F727
	.word	0x22001C29
	.word	0xF922F762
	.word	0x0000E095
	.word	0x0000055C
	.word	0x00000889
	.word	0x080E52B4
	.word	0x00000444
	.word	0x446B4B20
	.word	0x6818681B
	.word	0x2201491F
	.word	0xF7302301
	.word	0x200BF887
	.word	0x00E424AB
	.word	0x6824446C
	.word	0x24876020
	.word	0x446C00E4
	.word	0x60202008
	.word	0xF7272014
	.word	0x25AAF9A3
	.word	0x446D00ED
	.word	0x682D682D
	.word	0x258946A8
	.word	0x446D00ED
	.word	0xCC8C1C29
	.word	0x4911C18C
	.word	0x46446001
	.word	0x1C026044
	.word	0x21893208
	.word	0x446900C9
	.word	0xC298C998
	.word	0x4469490C
	.word	0x6028600E
	.word	0xF727200C
	.word	0x1C29F985
	.word	0xF7622201
	.word	0x26ACF8DF
	.word	0x446E00F6
	.word	0x1C046835
	.word	0x68391C2F
	.word	0x0000E052
	.word	0x0000055C
	.word	0x00000889
	.word	0x080E52B4
	.word	0x00000444
	.word	0x44694931
	.word	0x68086809
	.word	0x22014930
	.word	0xF7302301
	.word	0x200BF83D
	.word	0x00D222AB
	.word	0x6812446A
	.word	0x24876010
	.word	0x446C00E4
	.word	0x60202008
	.word	0xF7272014
	.word	0x23AAF959
	.word	0x446B00DB
	.word	0x681B681B
	.word	0x25894698
	.word	0x446D00ED
	.word	0xCC8C1C29
	.word	0x4922C18C
	.word	0x46446001
	.word	0x1C026044
	.word	0x21893208
	.word	0x446900C9
	.word	0xC298C998
	.word	0x446C4C1D
	.word	0x20106020
	.word	0xF93CF727
	.word	0x60266822
	.word	0x27AA602A
	.word	0x446F00FF
	.word	0x683B683F
	.word	0x49172488
	.word	0x602E6001
	.word	0x60836042
	.word	0x21AC60C4
	.word	0x446900C9
	.word	0x1C04680D
	.word	0x68111C2A
	.word	0xD007428C
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFE98F7F9
	.word	0x480A602C
	.word	0x68014468
	.word	0xD1012900
	.word	0xFF77F000
	.word	0x68826808
	.word	0x21031C08
	.word	0xFE8AF7F9
	.word	0xFF6FF000
	.word	0x0000055C
	.word	0x00000889
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E5194
	.word	0xF7776820
	.word	0x200AFB95
	.word	0xFDEEF000
	.word	0x34AC4654
	.word	0xF7776820
	.word	0x2800FB6D
	.word	0xF000D001
	.word	0x2500FF56
	.word	0x42856820
	.word	0x2800D004
	.word	0x2103D002
	.word	0xFB4CF777
	.word	0x20106025
	.word	0xF8E6F727
	.word	0x91002101
	.word	0x91012106
	.word	0x221F2100
	.word	0xF7622300
	.word	0x4654FC79
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFE4AF7F9
	.word	0x68386025
	.word	0x68C96841
	.word	0xFE42F7F9
	.word	0xF0002001
	.word	0x4D0DFD6B
	.word	0x682D446D
	.word	0xF7306828
	.word	0x0400F82B
	.word	0x42411400
	.word	0x0FC94301
	.word	0xD0012900
	.word	0xFF19F000
	.word	0x00F626AC
	.word	0x6836446E
	.word	0x60316830
	.word	0x44694903
	.word	0x60086809
	.word	0xFA00F001
	.word	0x0000055C
	.word	0x000004DC
	.word	0x34B44654
	.word	0xF7626820
	.word	0x2800FBCF
	.word	0xF000D001
	.word	0x2500FF00
	.word	0x428D6821
	.word	0x2900D007
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF7F92103
	.word	0x6025FE0D
	.word	0xF7272010
	.word	0x2101F88D
	.word	0x21009100
	.word	0x221F9101
	.word	0xF7622300
	.word	0x4654FC21
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFDF2F7F9
	.word	0x68386025
	.word	0x68C96841
	.word	0xFDEAF7F9
	.word	0xF0002001
	.word	0x4654FECB
	.word	0x682034B8
	.word	0xFB96F762
	.word	0x28031C27
	.word	0xF000D001
	.word	0xA804FEC6
	.word	0x20018882
	.word	0x28004010
	.word	0xE1D9D100
	.word	0x259F2300
	.word	0x446D00ED
	.word	0x6820602B
	.word	0xFED4F762
	.word	0xD9002806
	.word	0x0080E1B2
	.word	0x18404901
	.word	0x46876800
	.word	0x080D9540
	.word	0x080D955C
	.word	0x080D97C8
	.word	0x080D95D0
	.word	0x080D9670
	.word	0x080D96E4
	.word	0x080D975C
	.word	0x080D9878
	.word	0x00E42487
	.word	0x2002446C
	.word	0x20146020
	.word	0xF834F727
	.word	0x00F626AA
	.word	0x6836446E
	.word	0x46B06836
	.word	0x00F62689
	.word	0x1C31446E
	.word	0xC12CCC2C
	.word	0x6001490F
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9384469
	.word	0x4C0BC238
	.word	0x6020446C
	.word	0xF727200C
	.word	0x6825F817
	.word	0x60232300
	.word	0x21AA6035
	.word	0x446900C9
	.word	0x680A6809
	.word	0x60014904
	.word	0x60336042
	.word	0xE1346085
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E5294
	.word	0xF7262010
	.word	0x1C06FFFF
	.word	0x00E424AA
	.word	0x6824446C
	.word	0x46A06824
	.word	0x46A92501
	.word	0x6030481D
	.word	0x20146074
	.word	0xFFF0F726
	.word	0x6001491B
	.word	0x71012100
	.word	0x238D1D85
	.word	0x88C2009B
	.word	0x1C214C18
	.word	0x43194011
	.word	0x786A80C1
	.word	0x1C192303
	.word	0x70694011
	.word	0x1C21886A
	.word	0x80694011
	.word	0x400B78E9
	.word	0x88A970EB
	.word	0x80AC400C
	.word	0x6001490F
	.word	0x60C14641
	.word	0x6102464A
	.word	0x60F260B0
	.word	0x00DB23AC
	.word	0x681C446B
	.word	0x68291C25
	.word	0xD007428E
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFD38F7F9
	.word	0xE11B6026
	.word	0x080E5054
	.word	0x080E5284
	.word	0xFFFFFC00
	.word	0x080E5064
	.word	0x00E42487
	.word	0x2005446C
	.word	0x20146020
	.word	0xFFAAF726
	.word	0x00F626AA
	.word	0x6836446E
	.word	0x46B06836
	.word	0x00F62689
	.word	0x1C31446E
	.word	0xC12CCC2C
	.word	0x6001490F
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9384469
	.word	0x4C0BC238
	.word	0x6020446C
	.word	0xF726200C
	.word	0x6825FF8D
	.word	0x60232300
	.word	0x21AA6035
	.word	0x446900C9
	.word	0x680A6809
	.word	0x60014904
	.word	0x60336042
	.word	0xE0AA6085
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E52D4
	.word	0x00E42487
	.word	0x2006446C
	.word	0x20146020
	.word	0xFF70F726
	.word	0x00ED25AA
	.word	0x682D446D
	.word	0x46A8682D
	.word	0x00F62689
	.word	0x1C31446E
	.word	0xC12CCC2C
	.word	0x60014910
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9384469
	.word	0x4C0CC238
	.word	0x6020446C
	.word	0xF7262010
	.word	0x6825FF53
	.word	0x60222200
	.word	0x21AA6035
	.word	0x446900C9
	.word	0x680B6809
	.word	0x60014905
	.word	0x60456032
	.word	0x73026083
	.word	0x0000E06F
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E52F4
	.word	0x00E42487
	.word	0x2007446C
	.word	0x20146020
	.word	0xFF34F726
	.word	0x00ED25AA
	.word	0x682D446D
	.word	0x46A8682D
	.word	0x00F62689
	.word	0x1C31446E
	.word	0xC12CCC2C
	.word	0x6001490D
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9384469
	.word	0x4C09C238
	.word	0x6020446C
	.word	0xF726200C
	.word	0x6825FF17
	.word	0x60222200
	.word	0x21AA6035
	.word	0x446900C9
	.word	0x680B6809
	.word	0xE0344902
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E52E4
	.word	0x00E42487
	.word	0x2003446C
	.word	0x20146020
	.word	0xFEFEF726
	.word	0x00ED25AA
	.word	0x682D446D
	.word	0x46A8682D
	.word	0x00F62689
	.word	0x1C31446E
	.word	0xC12CCC2C
	.word	0x6001491E
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9384469
	.word	0x4C1AC238
	.word	0x6020446C
	.word	0xF726200C
	.word	0x6825FEE1
	.word	0x60222200
	.word	0x21AA6035
	.word	0x446900C9
	.word	0x680B6809
	.word	0x60014913
	.word	0x60456032
	.word	0x22AC6083
	.word	0x446A00D2
	.word	0x1C046815
	.word	0x68191C2B
	.word	0xD007428C
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFC3EF7F9
	.word	0x4807602C
	.word	0x68014468
	.word	0xD01D2900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFC32F7F9
	.word	0x0000E016
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E5134
	.word	0x259F2401
	.word	0x446D00ED
	.word	0x6838602C
	.word	0x69496841
	.word	0xFC1EF7F9
	.word	0x26AB200D
	.word	0x446E00F6
	.word	0x60306836
	.word	0x00C0209F
	.word	0x68004468
	.word	0xD0012800
	.word	0xFCF9F000
	.word	0xF7626838
	.word	0x4906FD15
	.word	0x68094469
	.word	0x49056808
	.word	0x23012201
	.word	0xFD60F72F
	.word	0xF0002009
	.word	0x0000FCE5
	.word	0x0000055C
	.word	0x00000889
	.word	0x0FC90711
	.word	0x0FC00790
	.word	0xD10142C1
	.word	0xFCDDF000
	.word	0x68416820
	.word	0xF7F96949
	.word	0x2008FBEF
	.word	0x4654E364
	.word	0x682034B8
	.word	0xF99CF762
	.word	0xD0012800
	.word	0xFCCDF000
	.word	0x68212500
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFBDAF7F9
	.word	0x200C6025
	.word	0xFE5AF726
	.word	0x91002101
	.word	0x221F2100
	.word	0xF7622300
	.word	0x4654FCD9
	.word	0x1C0534B4
	.word	0x1C266821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFBC0F7F9
	.word	0x24AA6025
	.word	0x446C00E4
	.word	0x68216824
	.word	0x19484D21
	.word	0x07807800
	.word	0xDA092800
	.word	0x19C84F1F
	.word	0x28007800
	.word	0x6830D104
	.word	0x68C96841
	.word	0xFBA8F7F9
	.word	0x25006834
	.word	0x4469491A
	.word	0x68086809
	.word	0x31B06801
	.word	0xF7F96809
	.word	0x0600FB9D
	.word	0xD10B2800
	.word	0x00D222AA
	.word	0x6812446A
	.word	0x8A416810
	.word	0x0E890549
	.word	0x40082001
	.word	0xD0002800
	.word	0x1C2A2501
	.word	0x00DB23AA
	.word	0x681B446B
	.word	0x31106819
	.word	0x30081C20
	.word	0xF8A6F763
	.word	0x30B44650
	.word	0x24AA6800
	.word	0x446C00E4
	.word	0x68216824
	.word	0x30086889
	.word	0xFB1CF763
	.word	0xE2B12000
	.word	0x00002210
	.word	0x000034C4
	.word	0x00000564
	.word	0x446E4E0D
	.word	0x68306836
	.word	0xFD5AF72F
	.word	0x14000400
	.word	0x43014241
	.word	0x29000FC9
	.word	0xF000D001
	.word	0x27ACFC48
	.word	0x446F00FF
	.word	0x6838683F
	.word	0x4B046039
	.word	0x681B446B
	.word	0xF0006018
	.word	0x0000FF2F
	.word	0x0000055C
	.word	0x000004DC
	.word	0x68214C30
	.word	0x30081C08
	.word	0x00AD25D5
	.word	0x68091949
	.word	0xF7F968C9
	.word	0x2800FB43
	.word	0xF000D001
	.word	0x6824FC28
	.word	0x00B626DE
	.word	0x220019A5
	.word	0x68282100
	.word	0xD1002800
	.word	0x29002101
	.word	0x27E3D014
	.word	0x19E000BF
	.word	0x68002100
	.word	0xD1002800
	.word	0x29002101
	.word	0x219AD00A
	.word	0x186000C9
	.word	0x68002100
	.word	0xD1002800
	.word	0x29002101
	.word	0x2201D000
	.word	0x2B001C13
	.word	0xE0C3D000
	.word	0x68282100
	.word	0xD1002800
	.word	0x29002101
	.word	0x1D2FD12A
	.word	0x68AA6869
	.word	0x446B4B12
	.word	0x605A6019
	.word	0x46A04C0F
	.word	0x00DB2396
	.word	0x2800446B
	.word	0x00C0D013
	.word	0x18283004
	.word	0x310C1C29
	.word	0xD0094281
	.word	0x1B801C0E
	.word	0x2A0010C2
	.word	0xCE03DD04
	.word	0x3A01C703
	.word	0xDCFA2A00
	.word	0x38016828
	.word	0x20966028
	.word	0x446800C0
	.word	0xE0344E01
	.word	0x0300040C
	.word	0x000004FC
	.word	0x34141C2C
	.word	0x69682100
	.word	0xD1002800
	.word	0x29002101
	.word	0x1C2FD132
	.word	0x69A93718
	.word	0x4B1569EA
	.word	0x6019446B
	.word	0x1C26605A
	.word	0x46A04C13
	.word	0x00DB2396
	.word	0x2800446B
	.word	0x00C0D013
	.word	0x18313004
	.word	0x30201C28
	.word	0xD0094288
	.word	0x1B481C05
	.word	0x2A0010C2
	.word	0xCD03DD04
	.word	0x3A01C703
	.word	0xDCFA2A00
	.word	0x38016830
	.word	0x20966030
	.word	0x446800C0
	.word	0x446E4E03
	.word	0x68766835
	.word	0x60466005
	.word	0x0000E04D
	.word	0x00000504
	.word	0x0300040C
	.word	0x007F27AC
	.word	0x210019EE
	.word	0x28006830
	.word	0x2101D100
	.word	0xD1332900
	.word	0x004921AE
	.word	0x6821186C
	.word	0x4B156862
	.word	0x6019446B
	.word	0x4F14605A
	.word	0x239646B8
	.word	0x446B00DB
	.word	0xD0152800
	.word	0x300400C0
	.word	0x22B21831
	.word	0x18A80052
	.word	0xD00A4288
	.word	0x1C271C05
	.word	0x10C21B48
	.word	0xDD042A00
	.word	0xC703CD03
	.word	0x2A003A01
	.word	0x6830DCFA
	.word	0x60303801
	.word	0x00C02096
	.word	0x4D034468
	.word	0x682C446D
	.word	0x6004686D
	.word	0xE00E6045
	.word	0x0000050C
	.word	0x0300040C
	.word	0x00C92196
	.word	0x20964469
	.word	0x446800C0
	.word	0x604B6003
	.word	0x46B04E06
	.word	0x46471C0B
	.word	0x30086838
	.word	0x00C92196
	.word	0x68094469
	.word	0xF765685A
	.word	0xE340FC6B
	.word	0x0300040C
	.word	0x34AC4654
	.word	0x28006820
	.word	0x2500D006
	.word	0xD0024285
	.word	0xF7762103
	.word	0x6025FF33
	.word	0x34F04654
	.word	0x68202500
	.word	0xD0014285
	.word	0xFCE2F726
	.word	0x49396025
	.word	0x68094469
	.word	0x68016808
	.word	0x00522294
	.word	0x68091889
	.word	0xFA36F7F9
	.word	0x30B44650
	.word	0x1C066801
	.word	0xD1172900
	.word	0xF726200C
	.word	0x2101FCB3
	.word	0x21009100
	.word	0x2300221F
	.word	0xFB32F762
	.word	0x1C041C35
	.word	0x428C6831
	.word	0x2900D007
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF7F92103
	.word	0x602CFA1B
	.word	0x00DB23AA
	.word	0x681B446B
	.word	0x4C236819
	.word	0x78001908
	.word	0x28000780
	.word	0x4D21DA09
	.word	0x78001948
	.word	0xD1042800
	.word	0x68416830
	.word	0xF7F96909
	.word	0x6834FA03
	.word	0x4E192500
	.word	0x6836446E
	.word	0x68016830
	.word	0x680931B0
	.word	0xF9F8F7F9
	.word	0x28000600
	.word	0x27AAD10B
	.word	0x446F00FF
	.word	0x6838683F
	.word	0x05498A41
	.word	0x20010E89
	.word	0x28004008
	.word	0x2501D000
	.word	0x20AA1C2A
	.word	0x446800C0
	.word	0x68016800
	.word	0x1C203110
	.word	0xF7623008
	.word	0x4650FF01
	.word	0x680030B4
	.word	0x00D222AA
	.word	0x6812446A
	.word	0x68896811
	.word	0xF7633008
	.word	0x2000F977
	.word	0x0000E146
	.word	0x00000564
	.word	0x00002210
	.word	0x000034C4
	.word	0x30AC4650
	.word	0xF7766800
	.word	0x2803FEBF
	.word	0xE2A8D000
	.word	0x4654E0E9
	.word	0x682034AC
	.word	0xFEB6F776
	.word	0xD0002800
	.word	0x2500E29F
	.word	0x42856820
	.word	0x2800D004
	.word	0x2103D002
	.word	0xFE96F776
	.word	0xE0E86025
	.word	0x30AC4650
	.word	0xF7766800
	.word	0x2803FEA3
	.word	0xE28CD000
	.word	0xA804E25C
	.word	0x46508904
	.word	0x680030AC
	.word	0xFE98F776
	.word	0xD9002806
	.word	0x0080E281
	.word	0x18404901
	.word	0x46876800
	.word	0x080D9DA4
	.word	0x080D9DC0
	.word	0x080D9DC0
	.word	0x080D9DC0
	.word	0x080D9DC0
	.word	0x080D9DE0
	.word	0x080D9DE0
	.word	0x080D9DC0
	.word	0x27AB2002
	.word	0x446F00FF
	.word	0x6038683F
	.word	0x68004803
	.word	0x21043008
	.word	0xFBAAF765
	.word	0x0000E25F
	.word	0x0300040C
	.word	0x1C202102
	.word	0x28004008
	.word	0x20ABD00E
	.word	0x446800C0
	.word	0x60016800
	.word	0x68004803
	.word	0x21053008
	.word	0xFB96F765
	.word	0x0000E24B
	.word	0x0300040C
	.word	0x40202040
	.word	0xD00D2800
	.word	0x00D222AB
	.word	0x6812446A
	.word	0x48036011
	.word	0x30086800
	.word	0xF7652100
	.word	0xE238FB83
	.word	0x0300040C
	.word	0x40202080
	.word	0xD00D2800
	.word	0x00DB23AB
	.word	0x681B446B
	.word	0x48036019
	.word	0x30086800
	.word	0xF7652101
	.word	0xE226FB71
	.word	0x0300040C
	.word	0x40202020
	.word	0xD00D2800
	.word	0x00E424AB
	.word	0x6824446C
	.word	0x48036021
	.word	0x30086800
	.word	0xF7652102
	.word	0xE214FB5F
	.word	0x0300040C
	.word	0x40042010
	.word	0xD1002C00
	.word	0x25ABE20D
	.word	0x446D00ED
	.word	0x6029682D
	.word	0x68004803
	.word	0x21033008
	.word	0xFB4CF765
	.word	0x0000E201
	.word	0x0300040C
	.word	0x446E4E10
	.word	0x68306836
	.word	0xFB02F72F
	.word	0x14000400
	.word	0x43014241
	.word	0x2B000FCB
	.word	0xE1F0D000
	.word	0x31E84651
	.word	0x70082001
	.word	0x8A394657
	.word	0x40084807
	.word	0x46528238
	.word	0x88113260
	.word	0x40084805
	.word	0x46508010
	.word	0x8003305C
	.word	0x0000E1C6
	.word	0x0000055C
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x446A4A06
	.word	0x68106812
	.word	0xFADAF72F
	.word	0x14000400
	.word	0x43014241
	.word	0xDA002900
	.word	0xE056E1C9
	.word	0x0000055C
	.word	0x31E04651
	.word	0x38018808
	.word	0x04008008
	.word	0xD0002800
	.word	0x2002E1BD
	.size sub_080D7930, .-sub_080D7930

@ ============================================================
@ sub_080D9F24   stan 0x080DA76C   ours 0x080D9F20 (rom 0x0D9F20)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080D9F24
	.type sub_080D9F24, %function
sub_080D9F24:
	movs	r4, #0xab
	lsls	r4, r4, #3
	add	r4, sp, r4
	ldr	r4, [r4]
	str	r0, [r4]
	b	.L080DA29A
	.word	0x34E44654
	.word	0xF7586820
	.word	0x0600F8E7
	.word	0xD1002800
	.word	0x2000E1AD
	.word	0x20026020
	.word	0x00ED25AB
	.word	0x682D446D
	.word	0xE1A46028
	.word	0x35AC4655
	.word	0xF7766828
	.word	0x2806FDB3
	.word	0xE19CD100
	.word	0x68044805
	.word	0x68283408
	.word	0xFE08F776
	.word	0x1C201C01
	.word	0xFADCF765
	.word	0x0000E162
	.word	0x0300040C
	.word	0x446F4F04
	.word	0x6838683F
	.word	0x6A896801
	.word	0xF89EF7F9
	.word	0x0000E16B
	.word	0x00000564
	.word	0x446A4A0B
	.word	0x68106812
	.word	0x6C0A6801
	.word	0xF7F92100
	.word	0x6941F893
	.word	0xF7F96BC9
	.word	0x0600F88D
	.word	0xD0002800
	.word	0x2002E171
	.word	0x00DB23AB
	.word	0x681B446B
	.word	0xE16A6018
	.word	0x00000564
	.word	0x30EF4650
	.word	0x24AF7801
	.word	0x446C00E4
	.word	0x29786020
	.word	0x3805D120
	.word	0x70032300
	.word	0x8A294655
	.word	0x4008480C
	.word	0x22878228
	.word	0x446A00D2
	.word	0x8010203F
	.word	0x31604651
	.word	0x00F62687
	.word	0x8830446E
	.word	0x80138008
	.word	0x88303102
	.word	0x20028008
	.word	0x00FF27AB
	.word	0x683F446F
	.word	0xE1406038
	.word	0x0000FEFF
	.word	0x30EC4650
	.word	0x46D08801
	.word	0x00C02087
	.word	0x4A134468
	.word	0xF72E2302
	.word	0x2087FF9B
	.word	0x446800C0
	.word	0x44694910
	.word	0x46526008
	.word	0x68D06851
	.word	0xD01B4281
	.word	0xD0072900
	.word	0x21871C08
	.word	0x446900C9
	.word	0xC038C938
	.word	0x60016809
	.word	0x68704656
	.word	0x60703010
	.word	0x27A93662
	.word	0x446F00FF
	.word	0x20EE603E
	.word	0x46814450
	.word	0x0000E09D
	.word	0x05000002
	.word	0x00000514
	.word	0x446A4A15
	.word	0x20016011
	.word	0x44694914
	.word	0x46536008
	.word	0x68146818
	.word	0x11041A20
	.word	0x00C02097
	.word	0x60044468
	.word	0x446A4A0E
	.word	0x21976808
	.word	0x446900C9
	.word	0xD2004284
	.word	0x68081C11
	.word	0x28001820
	.word	0x0104D012
	.word	0xF7F51C20
	.word	0x25B1FCDD
	.word	0x446D00ED
	.word	0x2800602C
	.word	0x1C20D10D
	.word	0xF952F7F9
	.word	0x0000E009
	.word	0x00000584
	.word	0x000004BC
	.word	0x26B12000
	.word	0x446E00F6
	.word	0x1C056030
	.word	0x46471C2C
	.word	0x1C23683A
	.word	0x30624650
	.word	0x00C921A9
	.word	0x60084469
	.word	0x445525EE
	.word	0x4E1346A9
	.word	0x6836446E
	.word	0xD00E42B2
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC0E0C9E0
	.word	0x60016809
	.word	0x33103210
	.word	0x446F4F0B
	.word	0x42BA683F
	.word	0x1C1DD1F0
	.word	0x44684809
	.word	0x28016800
	.word	0x2D00D112
	.word	0x1C28D007
	.word	0x446A4A06
	.word	0xC9C86811
	.word	0x6809C0C8
	.word	0x35106001
	.word	0x0000E019
	.word	0x00000584
	.word	0x000004BC
	.word	0x00000514
	.word	0x1C2A1C03
	.word	0xD00D2B00
	.word	0xD0072A00
	.word	0x4D231C10
	.word	0x6829446D
	.word	0xC0E0C9E0
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F12B00
	.word	0x46461C15
	.word	0x68306872
	.word	0x42901C01
	.word	0x3110D002
	.word	0xD1FC4291
	.word	0xD0012800
	.word	0xFCA2F7F5
	.word	0x00FF27B1
	.word	0x683F446F
	.word	0x46411938
	.word	0x604D600C
	.word	0x491360C8
	.word	0x00D222AF
	.word	0x6812446A
	.word	0x18407810
	.word	0x464B7800
	.word	0x22877018
	.word	0x446A00D2
	.word	0x24807818
	.word	0x1C210164
	.word	0x80101840
	.word	0x00ED2587
	.word	0x8828446D
	.word	0x00F626A9
	.word	0x6836446E
	.word	0x27AF8030
	.word	0x446F00FF
	.word	0x7838683F
	.word	0x70383001
	.word	0x0000E04F
	.word	0x00000514
	.word	0x080EFE2B
	.word	0x00D222AC
	.word	0x6812446A
	.word	0x20006811
	.word	0x4C026010
	.word	0x6824446C
	.word	0xE3316021
	.word	0x000004DC
	.word	0x446D4D0A
	.word	0x6828682D
	.word	0x6C0A6801
	.word	0xF7F8215D
	.word	0xF75EFF4D
	.word	0x0600F9B5
	.word	0xD12E2800
	.word	0x26AB2002
	.word	0x446E00F6
	.word	0x60306836
	.word	0x0000E027
	.word	0x00000564
	.word	0x446F4F0A
	.word	0x6838683F
	.word	0x6C0A6801
	.word	0xF7F8215D
	.word	0xF75EFF35
	.word	0x0600F983
	.word	0xD0162800
	.word	0x21AB2002
	.word	0x446900C9
	.word	0x60086809
	.word	0x0000E00F
	.word	0x00000564
	.word	0x30BC4650
	.word	0xFD28F72E
	.word	0x28000600
	.word	0x2002D105
	.word	0x00D222AB
	.word	0x6812446A
	.byte	0x10
	.byte	0x60
.L080DA29A:
	ldr	r3, [pc, #0x98]
	add	r3, sp, r3
	ldr	r3, [r3]
	cmp	r3, #0
	bne	.L080DA2C4
	movs	r1, #0x98
	lsls	r1, r1, #3
	add	r1, sp, r1
	movs	r0, #0x98
	lsls	r0, r0, #3
	add	r0, sp, r0
	add	r4, sp, #0x10
	str	r4, [r0]
	ldr	r5, [pc, #0x80]
	add	r5, sp, r5
	ldr	r5, [r5]
	ldr	r0, [r5]
	ldr	r2, [r0]
	ldr	r2, [r2, #0xc]
	bl	sub_080D30CC
.L080DA2C4:
	mov	r0, sl
	adds	r0, #0xe8
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080DA2D0
	b	.L080DA474
.L080DA2D0:
	mov	r0, sl
	adds	r0, #0xe9
	ldrb	r0, [r0]
	ldr	r1, [pc, #0x64]
	cmp	r0, #0
	beq	.L080DA2DE
	movs	r1, #0
.L080DA2DE:
	mov	r8, sl
	movs	r0, #0x87
	lsls	r0, r0, #3
	add	r0, sp, r0
	movs	r2, #0xa0
	lsls	r2, r2, #0x13
	movs	r3, #2
	bl	func_08008F68
	movs	r6, #0x87
	lsls	r6, r6, #3
	add	r6, sp, r6
	movs	r7, #0xa3
	lsls	r7, r7, #3
	add	r7, sp, r7
	str	r6, [r7]
	mov	r0, sl
	ldr	r1, [r0, #4]
	ldr	r0, [r0, #0xc]
	cmp	r1, r0
	beq	.L080DA344
	cmp	r1, #0
	beq	.L080DA31E
	adds	r0, r1, #0
	movs	r2, #0xa3
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r1, [r2]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DA31E:
	mov	r6, sl
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	adds	r6, #0xb4
	mov	r7, sl
	adds	r7, #0xea
	ldr	r0, [pc, #0x10]
	add	r0, sp, r0
	str	r7, [r0]
	b	.L080DA4AC
	.word	0x000004F4
	.word	0x00000564
	.word	0x0000FFFF
	.word	0x00000574
.L080DA344:
	movs	r2, #0xb1
	lsls	r2, r2, #3
	add	r2, sp, r2
	str	r1, [r2]
	movs	r0, #1
	movs	r1, #0x99
	lsls	r1, r1, #3
	add	r1, sp, r1
	str	r0, [r1]
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r4, [r2]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	ldr	r0, [pc, #0x34]
	add	r0, sp, r0
	str	r4, [r0]
	movs	r2, #0x99
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r0, [r1]
	ldr	r1, [pc, #0x28]
	add	r1, sp, r1
	cmp	r4, r0
	bhs	.L080DA378
	adds	r1, r2, #0
.L080DA378:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DA39C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DA3A0
	mov	r0, sb
	bl	func_080D3378
	b	.L080DA3A0
	.word	0x04C40000
	.byte	0x00
	.byte	0x00
.L080DA39C:
	movs	r0, #0
	mov	sb, r0
.L080DA3A0:
	adds	r5, r0, #0
	ldr	r6, [pc, #0x6c]
	add	r6, sp, r6
	str	r5, [r6]
	mov	r7, r8
	ldr	r2, [r7]
	adds	r3, r5, #0
	mov	r6, sl
	adds	r6, #0xb4
	mov	r0, sl
	adds	r0, #0xea
	ldr	r1, [pc, #0x5c]
	add	r1, sp, r1
	str	r0, [r1]
	movs	r4, #0xb1
	lsls	r4, r4, #3
	add	r4, sp, r4
	ldr	r4, [r4]
	cmp	r2, r4
	beq	.L080DA3E8
.L080DA3C8:
	cmp	r3, #0
	beq	.L080DA3D8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DA3D8:
	adds	r2, #0x10
	adds	r3, #0x10
	movs	r5, #0xb1
	lsls	r5, r5, #3
	add	r5, sp, r5
	ldr	r5, [r5]
	cmp	r2, r5
	bne	.L080DA3C8
.L080DA3E8:
	adds	r5, r3, #0
	movs	r0, #0x99
	lsls	r0, r0, #3
	add	r0, sp, r0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080DA418
	cmp	r5, #0
	beq	.L080DA40C
	adds	r0, r5, #0
	movs	r7, #0xa3
	lsls	r7, r7, #3
	add	r7, sp, r7
	ldr	r1, [r7]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DA40C:
	adds	r5, #0x10
	b	.L080DA440
	.word	0x0000058C
	.word	0x00000574
.L080DA418:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080DA43E
.L080DA420:
	cmp	r2, #0
	beq	.L080DA436
	adds	r0, r2, #0
	movs	r5, #0xa3
	lsls	r5, r5, #3
	add	r5, sp, r5
	ldr	r1, [r5]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DA436:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080DA420
.L080DA43E:
	adds	r5, r2, #0
.L080DA440:
	mov	r7, r8
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080DA452
.L080DA44C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080DA44C
.L080DA452:
	cmp	r0, #0
	beq	.L080DA45A
	bl	free
.L080DA45A:
	ldr	r1, [pc, #0x14]
	add	r1, sp, r1
	ldr	r0, [r1]
	add	r0, sb
	ldr	r2, [r1]
	mov	r3, r8
	str	r2, [r3]
	str	r5, [r3, #4]
	str	r0, [r3, #0xc]
	b	.L080DA4AC
	.word	0x058C0000
	.byte	0x00
	.byte	0x00
.L080DA474:
	mov	r0, sl
	adds	r0, #0x6c
	movs	r1, #0x87
	lsls	r1, r1, #3
	add	r1, sp, r1
	mov	r4, sl
	str	r4, [r1]
	ldr	r5, [pc, #0x16c]
	add	r5, sp, r5
	ldr	r5, [r5]
	str	r5, [r1, #4]
	add	r6, sp, #0x34
	str	r6, [r1, #8]
	str	r0, [r1, #0xc]
	ldr	r7, [pc, #0x160]
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r0, [r7]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x10]
	bl	sub_080D30CC
	mov	r6, sl
	adds	r6, #0xb4
	adds	r4, #0xea
	ldr	r0, [pc, #0x150]
	add	r0, sp, r0
	str	r4, [r0]
.L080DA4AC:
	ldr	r1, [r6]
	mov	r8, r1
	cmp	r1, #0
	bne	.L080DA4B6
	b	.L080DA644
.L080DA4B6:
	movs	r2, #0xaa
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r5, [r2]
	movs	r3, #0x10
	adds	r3, r3, r5
	mov	sb, r3
	ldr	r7, [pc, #0x134]
	add	r7, sp, r7
	ldr	r0, [r7]
	lsls	r0, r0, #5
	ldr	r1, [r5, #0x10]
	lsls	r4, r1, #5
	lsrs	r0, r0, #0x1a
	lsrs	r1, r4, #0x1a
	cmp	r0, r1
	beq	.L080DA5B6
	adds	r0, r1, #0
	movs	r1, #0xa
	bl	__umodsi3
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080DA5A2
	lsrs	r0, r4, #0x1a
	movs	r1, #0xa
	bl	__udivsi3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	lsls	r1, r0, #2
	adds	r1, r1, r0
	lsls	r1, r1, #1
	mov	r0, r8
	adds	r0, #8
	bl	func_0803CFB4
	ldr	r1, [r7]
	lsls	r1, r1, #0xb
	ldr	r0, [r5, #0x10]
	lsls	r2, r0, #0xb
	lsrs	r1, r1, #0x1b
	lsrs	r0, r2, #0x1b
	cmp	r1, r0
	beq	.L080DA5A2
	ldr	r0, [r6]
	lsrs	r1, r2, #0x1b
	adds	r0, #8
	bl	sub_0803CEA4
	ldr	r7, [pc, #0xdc]
	add	r7, sp, r7
	ldrb	r1, [r7, #1]
	lsls	r1, r1, #0x19
	lsrs	r1, r1, #0x1b
	adds	r1, #1
	ldrb	r3, [r5, #0x11]
	lsls	r0, r3, #0x19
	lsrs	r0, r0, #0x1b
	adds	r4, r0, #1
	cmp	r1, r4
	beq	.L080DA5A2
	ldr	r0, [r6]
	mov	r8, r0
	ldrb	r2, [r5, #0x10]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	lsls	r0, r3, #0x1e
	lsrs	r0, r0, #0x1e
	adds	r2, #6
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #1
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r1, r1, r4
	subs	r1, #1
	cmp	r1, #6
	bls	.L080DA564
	adds	r0, r1, #0
	movs	r1, #7
	bl	__umodsi3
	adds	r1, r0, #0
.L080DA564:
	movs	r0, #7
	ands	r1, r0
	movs	r2, #8
	rsbs	r2, r2, #0
	ldr	r3, [pc, #0x90]
	add	r3, sp, r3
	ldrb	r3, [r3]
	ands	r2, r3
	orrs	r2, r1
	ldr	r0, [pc, #0x88]
	add	r0, sp, r0
	strb	r2, [r0]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	mov	r0, r8
	adds	r0, #8
	adds	r1, r4, #0
	bl	func_0803CE00
	ldrb	r1, [r7, #1]
	lsls	r1, r1, #0x1e
	ldrb	r0, [r5, #0x11]
	lsls	r0, r0, #0x1e
	lsrs	r2, r0, #0x1e
	cmp	r1, r0
	beq	.L080DA5A2
	ldr	r0, [r6]
	adds	r0, #8
	adds	r1, r2, #0
	bl	func_0803CD90
.L080DA5A2:
	ldr	r0, [r6]
	mov	r1, sb
	ldr	r2, [r1]
	lsls	r2, r2, #5
	lsrs	r2, r2, #0x1a
	movs	r1, #1
	ands	r1, r2
	adds	r0, #8
	bl	func_0803CF5C
.L080DA5B6:
	ldr	r0, [r6]
	movs	r2, #0xaa
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r1, [r2]
	ldr	r1, [r1, #8]
	adds	r0, #8
	bl	func_0803D014
	movs	r3, #0xaa
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3]
	ldr	r4, [pc, #0x2c]
	adds	r5, r0, r4
	adds	r0, r5, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080DA608
	ldr	r0, [r6]
	adds	r0, #8
	bl	func_0803D0B4
	b	.L080DA644
	.word	0x05440000
	.word	0x05640000
	.word	0x05740000
	.word	0x04CC0000
	.word	0x051C0000
	.word	0x1C340000
	.byte	0x00
	.byte	0x00
.L080DA608:
	movs	r7, #0xaa
	lsls	r7, r7, #3
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r4, [r7]
	ldr	r0, [pc, #0x144]
	adds	r4, r4, r0
	adds	r0, r5, #0
	bl	sub_0800DBF0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E530
	movs	r1, #0x9a
	lsls	r1, r1, #3
	add	r1, sp, r1
	strb	r0, [r1]
	movs	r0, #0x9a
	lsls	r0, r0, #3
	add	r0, sp, r0
	bl	sub_0800DB40
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r0, [r6]
	adds	r0, #8
	bl	func_0803D078
.L080DA644:
	ldr	r1, [pc, #0x114]
	add	r1, sp, r1
	ldr	r1, [r1]
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080DA65C
	ldr	r2, [pc, #0x10c]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r0, [r2]
	bl	func_080093B4
.L080DA65C:
	movs	r3, #0xab
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3]
	cmp	r0, #0
	beq	.L080DA66C
	b	.L080DA870
.L080DA66C:
	ldr	r0, [pc, #0xf4]
	ldr	r1, [r0]
	movs	r5, #0xde
	lsls	r5, r5, #2
	adds	r4, r1, r5
	movs	r3, #0
	movs	r2, #0
	ldr	r0, [r4]
	cmp	r0, #0
	bne	.L080DA682
	movs	r2, #1
.L080DA682:
	cmp	r2, #0
	beq	.L080DA6B0
	movs	r6, #0xe3
	lsls	r6, r6, #2
	adds	r0, r1, r6
	movs	r2, #0
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080DA696
	movs	r2, #1
.L080DA696:
	cmp	r2, #0
	beq	.L080DA6B0
	movs	r7, #0x9a
	lsls	r7, r7, #3
	adds	r0, r1, r7
	movs	r1, #0
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080DA6AA
	movs	r1, #1
.L080DA6AA:
	cmp	r1, #0
	beq	.L080DA6B0
	movs	r3, #1
.L080DA6B0:
	cmp	r3, #0
	beq	.L080DA6B6
	b	.L080DA870
.L080DA6B6:
	ldr	r1, [pc, #0xa8]
	add	r1, sp, r1
	ldr	r1, [r1]
	ldr	r0, [r1]
	bl	func_080094AC
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r5, r1, #0x1f
	cmp	r5, #0
	beq	.L080DA6D2
	b	.L080DA870
.L080DA6D2:
	ldr	r2, [pc, #0x94]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r0, [r2]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	sub_080D30CC
	adds	r2, r0, #0
	cmp	r2, #0
	beq	.L080DA6FE
	ldr	r0, [r2, #0x14]
	adds	r0, #0x98
	ldr	r1, [r0]
	adds	r0, r2, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080DA6FE
	b	.L080DA870
.L080DA6FE:
	movs	r1, #0
	ldr	r0, [r4]
	cmp	r0, #0
	bne	.L080DA708
	movs	r1, #1
.L080DA708:
	cmp	r1, #0
	bne	.L080DA770
	adds	r6, r4, #4
	ldr	r1, [r4, #4]
	ldr	r2, [r4, #8]
	movs	r3, #0xa4
	lsls	r3, r3, #3
	add	r3, sp, r3
	str	r1, [r3]
	str	r2, [r3, #4]
	ldr	r3, [pc, #0x4c]
	add	r3, sp, r3
	cmp	r0, #0
	beq	.L080DA74C
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r4, r0
	adds	r1, r4, #0
	adds	r1, #0xc
	cmp	r1, r0
	beq	.L080DA746
	adds	r5, r1, #0
	subs	r0, r0, r5
	asrs	r2, r0, #3
	cmp	r2, #0
	ble	.L080DA746
.L080DA73C:
	ldm	r5!, {r0, r1}
	stm	r6!, {r0, r1}
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080DA73C
.L080DA746:
	ldr	r0, [r4]
	subs	r0, #1
	str	r0, [r4]
.L080DA74C:
	ldr	r0, [pc, #0x1c]
	add	r0, sp, r0
	movs	r5, #0xa4
	lsls	r5, r5, #3
	b	.L080DA7CE
	.word	0x1BD80000
	.word	0x05740000
	.word	0x055C0000
	.word	0x040C0000
	.word	0x05640300
	.word	0x04D40000
	.byte	0x00
	.byte	0x00
.L080DA770:
	adds	r7, r4, #0
	adds	r7, #0x14
	movs	r1, #0
	ldr	r0, [r4, #0x14]
	cmp	r0, #0
	bne	.L080DA77E
	movs	r1, #1
.L080DA77E:
	cmp	r1, #0
	bne	.L080DA7E0
	adds	r6, r4, #0
	adds	r6, #0x18
	ldr	r1, [r4, #0x18]
	ldr	r2, [r4, #0x1c]
	movs	r3, #0xa5
	lsls	r3, r3, #3
	add	r3, sp, r3
	str	r1, [r3]
	str	r2, [r3, #4]
	adds	r5, r7, #0
	ldr	r3, [pc, #0x44]
	add	r3, sp, r3
	cmp	r0, #0
	beq	.L080DA7C6
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r5, r0
	adds	r0, r4, #0
	adds	r0, #0x20
	cmp	r0, r1
	beq	.L080DA7C0
	adds	r4, r0, #0
	subs	r0, r1, r4
	asrs	r2, r0, #3
	cmp	r2, #0
	ble	.L080DA7C0
.L080DA7B6:
	ldm	r4!, {r0, r1}
	stm	r6!, {r0, r1}
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080DA7B6
.L080DA7C0:
	ldr	r0, [r5]
	subs	r0, #1
	str	r0, [r5]
.L080DA7C6:
	ldr	r0, [pc, #0x14]
	add	r0, sp, r0
	movs	r5, #0xa5
	lsls	r5, r5, #3
.L080DA7CE:
	add	r5, sp, r5
	ldr	r4, [r5]
	ldr	r5, [r5, #4]
	str	r4, [r0]
	str	r5, [r0, #4]
	b	.L080DA862
	.word	0x04D40000
	.byte	0x00
	.byte	0x00
.L080DA7E0:
	movs	r6, #0xac
	lsls	r6, r6, #1
	adds	r7, r4, r6
	movs	r1, #0
	ldr	r0, [r7]
	cmp	r0, #0
	bne	.L080DA7F0
	movs	r1, #1
.L080DA7F0:
	cmp	r1, #0
	bne	.L080DA854
	movs	r1, #0xae
	lsls	r1, r1, #1
	adds	r6, r4, r1
	ldr	r1, [r6]
	ldr	r2, [r6, #4]
	movs	r3, #0xa6
	lsls	r3, r3, #3
	add	r3, sp, r3
	str	r1, [r3]
	str	r2, [r3, #4]
	adds	r5, r7, #0
	ldr	r3, [pc, #0x44]
	add	r3, sp, r3
	cmp	r0, #0
	beq	.L080DA83C
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r5, r0
	movs	r7, #0xb2
	lsls	r7, r7, #1
	adds	r0, r4, r7
	cmp	r0, r1
	beq	.L080DA836
	adds	r4, r0, #0
	subs	r0, r1, r4
	asrs	r2, r0, #3
	cmp	r2, #0
	ble	.L080DA836
.L080DA82C:
	ldm	r4!, {r0, r1}
	stm	r6!, {r0, r1}
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080DA82C
.L080DA836:
	ldr	r0, [r5]
	subs	r0, #1
	str	r0, [r5]
.L080DA83C:
	ldr	r0, [pc, #0x10]
	add	r0, sp, r0
	movs	r2, #0xa6
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r1, [r2]
	ldr	r2, [r2, #4]
	str	r1, [r0]
	str	r2, [r0, #4]
	b	.L080DA862
	.word	0x000004D4
.L080DA854:
	ldr	r1, [pc, #0x24]
	add	r1, sp, r1
	ldr	r0, [pc, #0x20]
	add	r0, sp, r0
	str	r5, [r0]
	str	r5, [r1, #4]
	adds	r3, r1, #0
.L080DA862:
	ldr	r0, [pc, #0x18]
	add	r0, sp, r0
	ldr	r1, [r0]
	ldr	r2, [r3, #4]
	mov	r0, sl
	bl	func_080DBA4C
.L080DA870:
	mov	r0, sl
	add	r1, sp, #0x34
	bl	func_08011CB8
	bl	sub_080D879C
	lsls	r4, r2, #0x13
	movs	r0, r0
	ldr	r3, [pc, #0x18]
	add	r3, sp, r3
	ldr	r0, [r3]
	movs	r3, #0xb2
	lsls	r3, r3, #3
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000004DC
	.size sub_080D9F24, .-sub_080D9F24

@ ============================================================
@ func_080DA8A4   stan 0x080DB0EC   ours 0x080DA8A0 (rom 0x0DA8A0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DA8A4
	.type func_080DA8A4, %function
func_080DA8A4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r1, r4, #0
	adds	r1, #0xf4
	ldr	r0, [pc, #0xe8]
	str	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0xf0
	ldr	r0, [r0]
	bl	sub_08000608
	adds	r0, r4, #0
	adds	r0, #0xd0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080DA8C6
	bl	free
.L080DA8C6:
	adds	r0, r4, #0
	adds	r0, #0xb8
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DA8DC
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DA8DC:
	adds	r0, r4, #0
	adds	r0, #0xb4
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DA8F2
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DA8F2:
	adds	r0, r4, #0
	adds	r0, #0xb0
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DA908
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DA908:
	adds	r0, r4, #0
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080DA918
	movs	r1, #3
	bl	func_08050A98
.L080DA918:
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DA92E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DA92E:
	adds	r0, r4, #0
	adds	r0, #0xa4
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DA944
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DA944:
	adds	r0, r4, #0
	adds	r0, #0xa0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080DA954
	movs	r1, #3
	bl	func_0800932C
.L080DA954:
	adds	r0, r4, #0
	adds	r0, #0x6c
	movs	r1, #2
	bl	func_080098E4
	adds	r0, r4, #0
	adds	r0, #0x68
	movs	r1, #2
	bl	func_08008A70
	ldr	r1, [r4, #4]
	ldr	r0, [r4]
	cmp	r0, r1
	beq	.L080DA976
.L080DA970:
	adds	r0, #0x10
	cmp	r0, r1
	bne	.L080DA970
.L080DA976:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080DA980
	bl	free
.L080DA980:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080DA98E
	adds	r0, r4, #0
	bl	sub_08000608
.L080DA98E:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5048
	.size func_080DA8A4, .-func_080DA8A4

@ ============================================================
@ func_080DA99C   stan 0x080DB1E4   ours 0x080DA998 (rom 0x0DA998)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DA99C
	.type func_080DA99C, %function
func_080DA99C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r7, r0, #0
	adds	r5, r1, #0
	movs	r6, #0
	ldr	r0, [r5, #0xc]
	cmp	r0, #2
	bne	.L080DA9AA
	movs	r6, #1
.L080DA9AA:
	ldr	r0, [r5, #8]
	movs	r4, #0
	str	r4, [r5, #8]
	str	r0, [sp, #4]
	movs	r0, #8
	bl	sub_080005D4
	ldr	r1, [r5, #4]
	add	r2, sp, #4
	adds	r3, r6, #0
	bl	func_080781E4
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r4, [r1]
	str	r0, [r7]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DA9E0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DA9E0:
	adds	r0, r7, #0
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080DA99C, .-func_080DA99C

@ ============================================================
@ func_080DA9F0   stan 0x080DB238   ours 0x080DA9EC (rom 0x0DA9EC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DA9F0
	.type func_080DA9F0, %function
func_080DA9F0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x20
	adds	r6, r0, #0
	adds	r5, r1, #0
	movs	r0, #0x29
	str	r0, [sp]
	ldr	r0, [r5, #0x10]
	cmp	r0, #1
	beq	.L080DAA18
	cmp	r0, #1
	bgt	.L080DAA0A
	cmp	r0, #0
	beq	.L080DAA12
	add	r4, sp, #0xc
	b	.L080DAA62
.L080DAA0A:
	cmp	r0, #2
	beq	.L080DAA2A
	add	r4, sp, #0xc
	b	.L080DAA62
.L080DAA12:
	add	r2, sp, #0xc
	movs	r0, #1
	b	.L080DAA1C
.L080DAA18:
	add	r2, sp, #0xc
	movs	r0, #4
.L080DAA1C:
	str	r0, [sp, #0xc]
	mov	r1, sp
	adds	r0, r2, #0
	ldm	r0!, {r3, r4, r7}
	stm	r1!, {r3, r4, r7}
	adds	r4, r2, #0
	b	.L080DAA62
.L080DAA2A:
	mov	r1, sp
	ldrb	r0, [r5, #4]
	strb	r0, [r1, #4]
	lsls	r0, r0, #0x18
	add	r4, sp, #0xc
	cmp	r0, #0
	beq	.L080DAA62
	ldrh	r1, [r5, #6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0xe
	ldr	r0, [sp, #4]
	ldr	r2, [pc, #0x54]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #4]
	mov	r3, sp
	ldrb	r2, [r5, #7]
	lsrs	r2, r2, #2
	ldrh	r0, [r5, #8]
	ldr	r1, [pc, #0x48]
	ands	r0, r1
	lsls	r0, r0, #6
	orrs	r0, r2
	strh	r0, [r3, #8]
	mov	r1, sp
	ldr	r0, [r5, #8]
	lsrs	r0, r0, #0xa
	strh	r0, [r1, #0xa]
.L080DAA62:
	movs	r0, #8
	bl	sub_080005D4
	ldr	r1, [r5, #0xc]
	mov	r2, sp
	bl	func_08011DA4
	str	r0, [sp, #0xc]
	str	r4, [sp, #0x18]
	str	r0, [sp, #0x1c]
	movs	r1, #0
	str	r1, [r4]
	str	r0, [r6]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080DAA8E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAA8E:
	adds	r0, r6, #0
	add	sp, #0x20
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFF0000FF
	.word	0x000003FF
	.size func_080DA9F0, .-func_080DA9F0

@ ============================================================
@ func_080DAAA4   stan 0x080DB2EC   ours 0x080DAAA0 (rom 0x0DAAA0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAAA4
	.type func_080DAAA4, %function
func_080DAAA4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080DAAB8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAAB8:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAAA4, .-func_080DAAA4

@ ============================================================
@ sub_080DAAC8   no stan match   ours 0x080DAAC8 (rom 0x0DAAC8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DAAC8
	.type sub_080DAAC8, %function
sub_080DAAC8:
	push	{lr}
	bl	sub_0800080C
	pop	{r0}
	bx	r0
	.size sub_080DAAC8, .-sub_080DAAC8

@ ============================================================
@ func_080DAAD8   stan 0x080DB320   ours 0x080DAAD4 (rom 0x0DAAD4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAAD8
	.type func_080DAAD8, %function
func_080DAAD8:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	movs	r0, #0xc
	bl	sub_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldr	r3, [r4, #8]
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAB12
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAB12:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E52C4
	.size func_080DAAD8, .-func_080DAAD8

@ ============================================================
@ func_080DAB24   stan 0x080DB36C   ours 0x080DAB20 (rom 0x0DAB20)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAB24
	.type func_080DAB24, %function
func_080DAB24:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DAB38
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAB38:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAB24, .-func_080DAB24

@ ============================================================
@ func_080DAB4C   stan 0x080DB394   ours 0x080DAB48 (rom 0x0DAB48)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAB4C
	.type func_080DAB4C, %function
func_080DAB4C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0805FA14
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAB84
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAB84:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DAB4C, .-func_080DAB4C

@ ============================================================
@ func_080DAB94   stan 0x080DB3DC   ours 0x080DAB90 (rom 0x0DAB90)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAB94
	.type func_080DAB94, %function
func_080DAB94:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DABA8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DABA8:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAB94, .-func_080DAB94

@ ============================================================
@ sub_080DABB8   no stan match   ours 0x080DABB8 (rom 0x0DABB8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DABB8
	.type sub_080DABB8, %function
sub_080DABB8:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #8
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldr	r3, [r4, #0xc]
	bl	func_0806D6C0
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DABF6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DABF6:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x1C04B530
	.word	0x68611C0D
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFA5AF7F8
	.word	0x1C291C20
	.word	0xFDF6F725
	.word	0xBC01BC30
	.word	0x00004700
	.size sub_080DABB8, .-sub_080DABB8

@ ============================================================
@ sub_080DAC28   no stan match   ours 0x080DAC28 (rom 0x0DAC28)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DAC28
	.type sub_080DAC28, %function
sub_080DAC28:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r7, r0, #0
	adds	r4, r1, #0
	movs	r0, #0x14
	bl	sub_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldrb	r6, [r4, #0x10]
	ldr	r3, [r4, #8]
	ldr	r4, [r4, #0xc]
	ldr	r1, [pc, #0x34]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r6, [r0, #0x10]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r7]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAC6E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAC6E:
	adds	r0, r7, #0
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E76F8
	.word	0x1C04B530
	.word	0x68611C0D
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFA1CF7F8
	.word	0x1C291C20
	.word	0xFDB8F725
	.word	0xBC01BC30
	.word	0x00004700
	.size sub_080DAC28, .-sub_080DAC28

@ ============================================================
@ sub_080DACA4   no stan match   ours 0x080DACA4 (rom 0x0DACA4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DACA4
	.type sub_080DACA4, %function
sub_080DACA4:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	movs	r0, #0x10
	bl	sub_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldr	r3, [r4, #8]
	ldr	r4, [r4, #0xc]
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r4, [r0, #0xc]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DACE6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DACE6:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E76B8
	.word	0x1C04B530
	.word	0x68611C0D
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xF9E0F7F8
	.word	0x1C291C20
	.word	0xFD7CF725
	.word	0xBC01BC30
	.word	0x00004700
	.size sub_080DACA4, .-sub_080DACA4

@ ============================================================
@ sub_080DAD1C   no stan match   ours 0x080DAD1C (rom 0x0DAD1C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DAD1C
	.type sub_080DAD1C, %function
sub_080DAD1C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	movs	r0, #0x10
	bl	sub_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldr	r3, [r4, #8]
	ldr	r4, [r4, #0xc]
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r4, [r0, #0xc]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAD5E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAD5E:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E76C8
	.word	0x1C04B530
	.word	0x68611C0D
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xF9A4F7F8
	.word	0x1C291C20
	.word	0xFD40F725
	.word	0xBC01BC30
	.word	0x00004700
	.size sub_080DAD1C, .-sub_080DAD1C

@ ============================================================
@ sub_080DAD94   no stan match   ours 0x080DAD94 (rom 0x0DAD94)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DAD94
	.type sub_080DAD94, %function
sub_080DAD94:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	movs	r0, #0x10
	bl	sub_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldr	r3, [r4, #8]
	ldr	r4, [r4, #0xc]
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r4, [r0, #0xc]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DADD6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DADD6:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E76D8
	.size sub_080DAD94, .-sub_080DAD94

@ ============================================================
@ func_080DADE8   stan 0x080DB630   ours 0x080DADE4 (rom 0x0DADE4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DADE8
	.type func_080DADE8, %function
func_080DADE8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DADFC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DADFC:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DADE8, .-func_080DADE8

@ ============================================================
@ func_080DAE10   stan 0x080DB658   ours 0x080DAE0C (rom 0x0DAE0C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAE10
	.type func_080DAE10, %function
func_080DAE10:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	movs	r0, #0xc
	bl	sub_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldr	r3, [r4, #8]
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAE4A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAE4A:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E76E8
	.size func_080DAE10, .-func_080DAE10

@ ============================================================
@ func_080DAE5C   stan 0x080DB6A4   ours 0x080DAE58 (rom 0x0DAE58)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAE5C
	.type func_080DAE5C, %function
func_080DAE5C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DAE70
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAE70:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAE5C, .-func_080DAE5C

@ ============================================================
@ func_080DAE84   stan 0x080DB6CC   ours 0x080DAE80 (rom 0x0DAE80)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAE84
	.type func_080DAE84, %function
func_080DAE84:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_080A317C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAEBC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAEBC:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DAE84, .-func_080DAE84

@ ============================================================
@ func_080DAECC   stan 0x080DB714   ours 0x080DAEC8 (rom 0x0DAEC8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAECC
	.type func_080DAECC, %function
func_080DAECC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DAEE0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAEE0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAECC, .-func_080DAECC

@ ============================================================
@ func_080DAEF4   stan 0x080DB73C   ours 0x080DAEF0 (rom 0x0DAEF0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAEF4
	.type func_080DAEF4, %function
func_080DAEF4:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0808A678
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAF2C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAF2C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DAEF4, .-func_080DAEF4

@ ============================================================
@ func_080DAF3C   stan 0x080DB784   ours 0x080DAF38 (rom 0x0DAF38)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAF3C
	.type func_080DAF3C, %function
func_080DAF3C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DAF50
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAF50:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAF3C, .-func_080DAF3C

@ ============================================================
@ func_080DAF64   stan 0x080DB7AC   ours 0x080DAF60 (rom 0x0DAF60)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAF64
	.type func_080DAF64, %function
func_080DAF64:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0808E818
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAF9C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAF9C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DAF64, .-func_080DAF64

@ ============================================================
@ func_080DAFAC   stan 0x080DB7F4   ours 0x080DAFA8 (rom 0x0DAFA8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAFAC
	.type func_080DAFAC, %function
func_080DAFAC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DAFC0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DAFC0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAFAC, .-func_080DAFAC

@ ============================================================
@ func_080DAFD4   stan 0x080DB81C   ours 0x080DAFD0 (rom 0x0DAFD0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DAFD4
	.type func_080DAFD4, %function
func_080DAFD4:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_08090994
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB00C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB00C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DAFD4, .-func_080DAFD4

@ ============================================================
@ func_080DB01C   stan 0x080DB864   ours 0x080DB018 (rom 0x0DB018)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB01C
	.type func_080DB01C, %function
func_080DB01C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB030
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB030:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB01C, .-func_080DB01C

@ ============================================================
@ func_080DB044   stan 0x080DB88C   ours 0x080DB040 (rom 0x0DB040)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB044
	.type func_080DB044, %function
func_080DB044:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0808C0AC
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB07C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB07C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB044, .-func_080DB044

@ ============================================================
@ func_080DB08C   stan 0x080DB8D4   ours 0x080DB088 (rom 0x0DB088)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB08C
	.type func_080DB08C, %function
func_080DB08C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB0A0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB0A0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB08C, .-func_080DB08C

@ ============================================================
@ func_080DB0B4   stan 0x080DB8FC   ours 0x080DB0B0 (rom 0x0DB0B0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB0B4
	.type func_080DB0B4, %function
func_080DB0B4:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_08051F1C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB0EC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB0EC:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB0B4, .-func_080DB0B4

@ ============================================================
@ func_080DB0FC   stan 0x080DB944   ours 0x080DB0F8 (rom 0x0DB0F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB0FC
	.type func_080DB0FC, %function
func_080DB0FC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB110
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB110:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB0FC, .-func_080DB0FC

@ ============================================================
@ func_080DB124   stan 0x080DB96C   ours 0x080DB120 (rom 0x0DB120)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB124
	.type func_080DB124, %function
func_080DB124:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldrb	r3, [r4, #0xc]
	bl	func_08057B68
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB15E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB15E:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB124, .-func_080DB124

@ ============================================================
@ func_080DB16C   stan 0x080DB9B4   ours 0x080DB168 (rom 0x0DB168)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB16C
	.type func_080DB16C, %function
func_080DB16C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB180
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB180:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB16C, .-func_080DB16C

@ ============================================================
@ func_080DB194   stan 0x080DB9DC   ours 0x080DB190 (rom 0x0DB190)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB194
	.type func_080DB194, %function
func_080DB194:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0805E368
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB1CC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB1CC:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB194, .-func_080DB194

@ ============================================================
@ func_080DB1DC   stan 0x080DBA24   ours 0x080DB1D8 (rom 0x0DB1D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB1DC
	.type func_080DB1DC, %function
func_080DB1DC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB1F0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB1F0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB1DC, .-func_080DB1DC

@ ============================================================
@ func_080DB204   stan 0x080DBA4C   ours 0x080DB200 (rom 0x0DB200)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB204
	.type func_080DB204, %function
func_080DB204:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldrb	r3, [r4, #0xc]
	bl	func_0805CC00
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB23E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB23E:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB204, .-func_080DB204

@ ============================================================
@ func_080DB24C   stan 0x080DBA94   ours 0x080DB248 (rom 0x0DB248)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB24C
	.type func_080DB24C, %function
func_080DB24C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB260
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB260:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB24C, .-func_080DB24C

@ ============================================================
@ func_080DB274   stan 0x080DBABC   ours 0x080DB270 (rom 0x0DB270)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB274
	.type func_080DB274, %function
func_080DB274:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldrb	r3, [r4, #0xc]
	bl	func_08099F0C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB2AE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB2AE:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB274, .-func_080DB274

@ ============================================================
@ func_080DB2BC   stan 0x080DBB04   ours 0x080DB2B8 (rom 0x0DB2B8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB2BC
	.type func_080DB2BC, %function
func_080DB2BC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB2D0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB2D0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB2BC, .-func_080DB2BC

@ ============================================================
@ func_080DB2E4   stan 0x080DBB2C   ours 0x080DB2E0 (rom 0x0DB2E0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB2E4
	.type func_080DB2E4, %function
func_080DB2E4:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldr	r3, [r4, #0xc]
	bl	func_0807ABDC
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB31E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB31E:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB2E4, .-func_080DB2E4

@ ============================================================
@ func_080DB32C   stan 0x080DBB74   ours 0x080DB328 (rom 0x0DB328)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB32C
	.type func_080DB32C, %function
func_080DB32C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB340
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB340:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB32C, .-func_080DB32C

@ ============================================================
@ func_080DB354   stan 0x080DBB9C   ours 0x080DB350 (rom 0x0DB350)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB354
	.type func_080DB354, %function
func_080DB354:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_080815B8
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB38C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB38C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB354, .-func_080DB354

@ ============================================================
@ func_080DB39C   stan 0x080DBBE4   ours 0x080DB398 (rom 0x0DB398)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB39C
	.type func_080DB39C, %function
func_080DB39C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB3B0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB3B0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB39C, .-func_080DB39C

@ ============================================================
@ func_080DB3C4   stan 0x080DBC0C   ours 0x080DB3C0 (rom 0x0DB3C0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB3C4
	.type func_080DB3C4, %function
func_080DB3C4:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	ldr	r0, [r1, #4]
	movs	r4, #0
	str	r4, [r1, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	bl	func_080777C8
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r4, [r1]
	str	r0, [r5]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB3F8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB3F8:
	adds	r0, r5, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080DB3C4, .-func_080DB3C4

@ ============================================================
@ func_080DB408   stan 0x080DBC50   ours 0x080DB404 (rom 0x0DB404)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB408
	.type func_080DB408, %function
func_080DB408:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB41C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB41C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB408, .-func_080DB408

@ ============================================================
@ func_080DB430   stan 0x080DBC78   ours 0x080DB42C (rom 0x0DB42C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB430
	.type func_080DB430, %function
func_080DB430:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_08092C7C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB468
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB468:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB430, .-func_080DB430

@ ============================================================
@ func_080DB478   stan 0x080DBCC0   ours 0x080DB474 (rom 0x0DB474)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB478
	.type func_080DB478, %function
func_080DB478:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB48C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB48C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB478, .-func_080DB478

@ ============================================================
@ func_080DB4A0   stan 0x080DBCE8   ours 0x080DB49C (rom 0x0DB49C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB4A0
	.type func_080DB4A0, %function
func_080DB4A0:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0x14
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldr	r3, [r4, #0xc]
	bl	func_08087CA8
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB4DA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB4DA:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB4A0, .-func_080DB4A0

@ ============================================================
@ func_080DB4E8   stan 0x080DBD30   ours 0x080DB4E4 (rom 0x0DB4E4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB4E8
	.type func_080DB4E8, %function
func_080DB4E8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB4FC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB4FC:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB4E8, .-func_080DB4E8

@ ============================================================
@ func_080DB510   stan 0x080DBD58   ours 0x080DB50C (rom 0x0DB50C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB510
	.type func_080DB510, %function
func_080DB510:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0x14
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldr	r3, [r4, #0xc]
	bl	func_0807CBD8
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB54A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB54A:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB510, .-func_080DB510

@ ============================================================
@ func_080DB558   stan 0x080DBDA0   ours 0x080DB554 (rom 0x0DB554)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB558
	.type func_080DB558, %function
func_080DB558:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB56C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB56C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB558, .-func_080DB558

@ ============================================================
@ func_080DB580   stan 0x080DBDC8   ours 0x080DB57C (rom 0x0DB57C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB580
	.type func_080DB580, %function
func_080DB580:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0808090C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB5B8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB5B8:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB580, .-func_080DB580

@ ============================================================
@ func_080DB5C8   stan 0x080DBE10   ours 0x080DB5C4 (rom 0x0DB5C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB5C8
	.type func_080DB5C8, %function
func_080DB5C8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB5DC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB5DC:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB5C8, .-func_080DB5C8

@ ============================================================
@ func_080DB5F0   stan 0x080DBE38   ours 0x080DB5EC (rom 0x0DB5EC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB5F0
	.type func_080DB5F0, %function
func_080DB5F0:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0807F0E8
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB628
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB628:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB5F0, .-func_080DB5F0

@ ============================================================
@ func_080DB638   stan 0x080DBE80   ours 0x080DB634 (rom 0x0DB634)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB638
	.type func_080DB638, %function
func_080DB638:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB64C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB64C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB638, .-func_080DB638

@ ============================================================
@ func_080DB660   stan 0x080DBEA8   ours 0x080DB65C (rom 0x0DB65C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB660
	.type func_080DB660, %function
func_080DB660:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_08081C8C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB698
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB698:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB660, .-func_080DB660

@ ============================================================
@ func_080DB6A8   stan 0x080DBEF0   ours 0x080DB6A4 (rom 0x0DB6A4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB6A8
	.type func_080DB6A8, %function
func_080DB6A8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB6BC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB6BC:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB6A8, .-func_080DB6A8

@ ============================================================
@ func_080DB6D0   stan 0x080DBF18   ours 0x080DB6CC (rom 0x0DB6CC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB6D0
	.type func_080DB6D0, %function
func_080DB6D0:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0807FFC4
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB708
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB708:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB6D0, .-func_080DB6D0

@ ============================================================
@ func_080DB718   stan 0x080DBF60   ours 0x080DB714 (rom 0x0DB714)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB718
	.type func_080DB718, %function
func_080DB718:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB72C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB72C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB718, .-func_080DB718

@ ============================================================
@ func_080DB740   stan 0x080DBF88   ours 0x080DB73C (rom 0x0DB73C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB740
	.type func_080DB740, %function
func_080DB740:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0808506C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB778
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB778:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB740, .-func_080DB740

@ ============================================================
@ func_080DB788   stan 0x080DBFD0   ours 0x080DB784 (rom 0x0DB784)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB788
	.type func_080DB788, %function
func_080DB788:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB79C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB79C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB788, .-func_080DB788

@ ============================================================
@ func_080DB7B0   stan 0x080DBFF8   ours 0x080DB7AC (rom 0x0DB7AC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB7B0
	.type func_080DB7B0, %function
func_080DB7B0:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0807E97C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB7E8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB7E8:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB7B0, .-func_080DB7B0

@ ============================================================
@ func_080DB7F8   stan 0x080DC040   ours 0x080DB7F4 (rom 0x0DB7F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB7F8
	.type func_080DB7F8, %function
func_080DB7F8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB80C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB80C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB7F8, .-func_080DB7F8

@ ============================================================
@ func_080DB820   stan 0x080DC068   ours 0x080DB81C (rom 0x0DB81C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB820
	.type func_080DB820, %function
func_080DB820:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x20
	adds	r7, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r5, #4]
	movs	r6, #0
	str	r6, [r5, #4]
	str	r0, [sp, #0x14]
	movs	r0, #0x20
	bl	sub_080005D4
	add	r1, sp, #0x14
	ldr	r2, [r5, #8]
	ldrb	r3, [r5, #0x1c]
	ldr	r4, [r5, #0xc]
	str	r4, [sp]
	ldr	r4, [r5, #0x10]
	str	r4, [sp, #4]
	ldr	r4, [r5, #0x14]
	str	r4, [sp, #8]
	ldr	r4, [r5, #0x18]
	str	r4, [sp, #0xc]
	bl	func_080835F4
	str	r0, [sp, #0x10]
	add	r1, sp, #0x10
	str	r1, [sp, #0x18]
	str	r0, [sp, #0x1c]
	str	r6, [r1]
	str	r0, [r7]
	ldr	r1, [sp, #0x10]
	cmp	r1, #0
	beq	.L080DB86A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB86A:
	adds	r0, r7, #0
	add	sp, #0x20
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080DB820, .-func_080DB820

@ ============================================================
@ func_080DB878   stan 0x080DC0C0   ours 0x080DB874 (rom 0x0DB874)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB878
	.type func_080DB878, %function
func_080DB878:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB88C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB88C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB878, .-func_080DB878

@ ============================================================
@ func_080DB8A0   stan 0x080DC0E8   ours 0x080DB89C (rom 0x0DB89C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB8A0
	.type func_080DB8A0, %function
func_080DB8A0:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldr	r3, [r4, #0xc]
	bl	func_0807DFA0
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB8DA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB8DA:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB8A0, .-func_080DB8A0

@ ============================================================
@ func_080DB8E8   stan 0x080DC130   ours 0x080DB8E4 (rom 0x0DB8E4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB8E8
	.type func_080DB8E8, %function
func_080DB8E8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB8FC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB8FC:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB8E8, .-func_080DB8E8

@ ============================================================
@ func_080DB910   stan 0x080DC158   ours 0x080DB90C (rom 0x0DB90C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB910
	.type func_080DB910, %function
func_080DB910:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0807D8A0
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB948
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB948:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB910, .-func_080DB910

@ ============================================================
@ func_080DB958   stan 0x080DC1A0   ours 0x080DB954 (rom 0x0DB954)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB958
	.type func_080DB958, %function
func_080DB958:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB96C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB96C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB958, .-func_080DB958

@ ============================================================
@ sub_080DB97C   no stan match   ours 0x080DB97C (rom 0x0DB97C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DB97C
	.type sub_080DB97C, %function
sub_080DB97C:
	push	{lr}
	bl	sub_0800080C
	pop	{r0}
	bx	r0
	.size sub_080DB97C, .-sub_080DB97C

@ ============================================================
@ func_080DB98C   stan 0x080DC1D4   ours 0x080DB988 (rom 0x0DB988)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB98C
	.type func_080DB98C, %function
func_080DB98C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #8]
	movs	r5, #0
	str	r5, [r4, #8]
	str	r0, [sp, #4]
	movs	r0, #8
	bl	sub_080005D4
	ldr	r1, [r4, #4]
	add	r2, sp, #4
	bl	func_08004B94
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB9C4
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB9C4:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB98C, .-func_080DB98C

@ ============================================================
@ func_080DB9D4   stan 0x080DC21C   ours 0x080DB9D0 (rom 0x0DB9D0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB9D4
	.type func_080DB9D4, %function
func_080DB9D4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080DB9E8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DB9E8:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB9D4, .-func_080DB9D4

@ ============================================================
@ func_080DB9FC   stan 0x080DC244   ours 0x080DB9F8 (rom 0x0DB9F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DB9FC
	.type func_080DB9FC, %function
func_080DB9FC:
	push	{r4, r5, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	adds	r4, r1, #0
	movs	r0, #8
	bl	sub_080005D4
	ldr	r1, [r4, #4]
	adds	r4, #8
	adds	r2, r4, #0
	bl	func_08011DA4
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #4]
	str	r0, [sp, #8]
	adds	r2, r1, #0
	movs	r1, #0
	str	r1, [r2]
	str	r0, [r5]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DBA32
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DBA32:
	adds	r0, r5, #0
	add	sp, #0xc
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xF724B500
	.word	0xBC01FEE5
	.word	0x00004700
	.size func_080DB9FC, .-func_080DB9FC

@ ============================================================
@ func_080DBA4C   stan 0x080DC294   ours 0x080DBA48 (rom 0x0DBA48)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBA4C
	.type func_080DBA4C, %function
func_080DBA4C:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [pc, #0x14]
	ldr	r0, [r0]
	adds	r0, #8
	bl	sub_0803F4EC
	adds	r0, r4, #0
	bl	func_080D76F4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0300040C
	.size func_080DBA4C, .-func_080DBA4C

@ ============================================================
@ func_080DBA6C   stan 0x080DC2B4   ours 0x080DBA68 (rom 0x0DBA68)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBA6C
	.type func_080DBA6C, %function
func_080DBA6C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	str	r0, [sp, #8]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r4, [r0]
	mov	ip, r4
	movs	r5, #0xb4
	add	ip, r5
	mov	r8, sp
	ldr	r7, [pc, #0x84]
	mov	sl, r7
	mov	r4, sl
	ands	r1, r4
	mov	r7, r8
	ldrh	r5, [r7]
	ldr	r6, [pc, #0x7c]
	adds	r4, r6, #0
	ands	r4, r5
	orrs	r4, r1
	strh	r4, [r7]
	lsls	r2, r2, #0x10
	lsrs	r4, r2, #0x10
	movs	r1, #0x3f
	ands	r4, r1
	lsls	r4, r4, #2
	ldrb	r5, [r7, #1]
	mov	sb, r5
	movs	r5, #3
	adds	r1, r5, #0
	mov	r7, sb
	ands	r1, r7
	orrs	r1, r4
	mov	r4, r8
	strb	r1, [r4, #1]
	lsrs	r2, r2, #0x16
	mov	r7, sl
	ands	r2, r7
	ldrh	r4, [r4, #2]
	adds	r1, r6, #0
	ands	r1, r4
	orrs	r1, r2
	mov	r2, r8
	strh	r1, [r2, #2]
	lsls	r3, r3, #0x10
	lsrs	r1, r3, #0x10
	movs	r4, #0x3f
	ands	r1, r4
	lsls	r1, r1, #2
	ldrb	r2, [r2, #3]
	ands	r5, r2
	orrs	r5, r1
	mov	r7, r8
	strb	r5, [r7, #3]
	lsrs	r3, r3, #0x16
	mov	r1, sl
	ands	r3, r1
	ldrh	r1, [r7, #4]
	ands	r6, r1
	orrs	r6, r3
	strh	r6, [r7, #4]
	mov	r2, ip
	ldr	r3, [r2]
	mov	r1, sp
	movs	r2, #1
	bl	sub_080D30D0
	ldr	r0, [sp, #8]
	bl	func_080D76C0
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.word	0xFFFFFC00
	.size func_080DBA6C, .-func_080DBA6C

@ ============================================================
@ func_080DBB18   stan 0x080DC360   ours 0x080DBB14 (rom 0x0DBB14)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBB18
	.type func_080DBB18, %function
func_080DBB18:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r8, r1
	mov	sb, r2
	adds	r4, r3, #0
	ldr	r5, [sp, #0x20]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x14]
	bl	sub_080D30C8
	adds	r2, r0, #0
	str	r4, [sp]
	str	r5, [sp, #4]
	adds	r0, r6, #0
	mov	r1, r8
	mov	r3, sb
	bl	func_080D7754
	add	sp, #8
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080DBB18, .-func_080DBB18

@ ============================================================
@ func_080DBB58   stan 0x080DC3A0   ours 0x080DBB54 (rom 0x0DBB54)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBB58
	.type func_080DBB58, %function
func_080DBB58:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x18
	mov	r8, r0
	adds	r5, r1, #0
	add	r6, sp, #0xc
	movs	r7, #0
	str	r7, [sp, #0xc]
	ldr	r2, [r5, #8]
	mov	r0, sp
	adds	r1, r6, #0
	bl	func_08093524
	adds	r0, r6, #0
	mov	r1, sp
	bl	func_080935A0
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080DBB8A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DBB8A:
	ldr	r4, [r5, #4]
	mov	r0, sp
	bl	func_08093594
	str	r0, [r4, #0xc]
	ldr	r0, [r5, #4]
	str	r7, [r5, #4]
	str	r6, [sp, #0x10]
	str	r0, [sp, #0x14]
	str	r7, [sp, #0xc]
	mov	r1, r8
	str	r0, [r1]
	mov	r0, sp
	movs	r1, #2
	bl	func_08093554
	mov	r0, r8
	add	sp, #0x18
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080DBB58, .-func_080DBB58

@ ============================================================
@ func_080DBBBC   stan 0x080DC404   ours 0x080DBBB8 (rom 0x0DBBB8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBBBC
	.type func_080DBBBC, %function
func_080DBBBC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DBBD0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DBBD0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DBBBC, .-func_080DBBBC

@ ============================================================
@ func_080DBBE4   stan 0x080DC42C   ours 0x080DBBE0 (rom 0x0DBBE0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBBE4
	.type func_080DBBE4, %function
func_080DBBE4:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #8]
	movs	r5, #0
	str	r5, [r4, #8]
	str	r0, [sp, #4]
	movs	r0, #8
	bl	sub_080005D4
	ldr	r1, [r4, #4]
	add	r2, sp, #4
	bl	func_0806FE18
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DBC1C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DBC1C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DBBE4, .-func_080DBBE4

@ ============================================================
@ func_080DBC2C   stan 0x080DC474   ours 0x080DBC28 (rom 0x0DBC28)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBC2C
	.type func_080DBC2C, %function
func_080DBC2C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080DBC40
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DBC40:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DBC2C, .-func_080DBC2C

@ ============================================================
@ func_080DBC54   stan 0x080DC49C   ours 0x080DBC50 (rom 0x0DBC50)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBC54
	.type func_080DBC54, %function
func_080DBC54:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_08075248
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DBC8C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DBC8C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DBC54, .-func_080DBC54

@ ============================================================
@ func_080DBC9C   stan 0x080DC4E4   ours 0x080DBC98 (rom 0x0DBC98)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBC9C
	.type func_080DBC9C, %function
func_080DBC9C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DBCB0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DBCB0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DBC9C, .-func_080DBC9C

@ ============================================================
@ func_080DBCC4   stan 0x080DC50C   ours 0x080DBCC0 (rom 0x0DBCC0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBCC4
	.type func_080DBCC4, %function
func_080DBCC4:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldrb	r3, [r4, #0xc]
	bl	func_08069CA4
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DBCFE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DBCFE:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DBCC4, .-func_080DBCC4

@ ============================================================
@ func_080DBD0C   stan 0x080DC554   ours 0x080DBD08 (rom 0x0DBD08)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBD0C
	.type func_080DBD0C, %function
func_080DBD0C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DBD20
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DBD20:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DBD0C, .-func_080DBD0C

@ ============================================================
@ func_080DBD34   stan 0x080DC57C   ours 0x080DBD30 (rom 0x0DBD30)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBD34
	.type func_080DBD34, %function
func_080DBD34:
.L080DBD30:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r1, #0
	cmp	r4, #0
	beq	.L080DBD54
.L080DBD3A:
	ldr	r1, [r4, #0xc]
	adds	r0, r6, #0
	bl	.L080DBD30
	ldr	r5, [r4, #8]
	cmp	r4, #0
	beq	.L080DBD4E
	adds	r0, r4, #0
	bl	free
.L080DBD4E:
	adds	r4, r5, #0
	cmp	r4, #0
	bne	.L080DBD3A
.L080DBD54:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080DBD34, .-func_080DBD34

@ ============================================================
@ sub_080DBD5C   no stan match   ours 0x080DBD5C (rom 0x0DBD5C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DBD5C
	.type sub_080DBD5C, %function
sub_080DBD5C:
	push	{lr}
	bl	func_080A41EC
	pop	{r0}
	bx	r0
	.size sub_080DBD5C, .-sub_080DBD5C

@ ============================================================
@ sub_080DBD68   no stan match   ours 0x080DBD68 (rom 0x0DBD68)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DBD68
	.type sub_080DBD68, %function
sub_080DBD68:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DBD7E
	adds	r0, r2, #0
	bl	sub_08000608
.L080DBD7E:
	pop	{r0}
	bx	r0
	.word	0x080E55E0
	.word	0x1C02B500
	.word	0x60104805
	.word	0x40082001
	.word	0xD0022800
	.word	0xF7241C10
	.word	0xBC01FC35
	.word	0x00004700
	.word	0x080E55E0
	.word	0x1C05B530
	.word	0x30481C0C
	.word	0xF7C82102
	.word	0x1C28FA1B
	.word	0x21023008
	.word	0xFA16F7C8
	.word	0x60684805
	.word	0x40202001
	.word	0xD0022800
	.word	0xF7241C28
	.word	0xBC30FC1B
	.word	0x4700BC01
	.word	0x080E5A20
	.word	0x1C04B530
	.word	0x480A1C0D
	.word	0x69216160
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xF96AF7F7
	.word	0x40282001
	.word	0xD0022800
	.word	0xF7241C20
	.word	0xBC30FC01
	.word	0x4700BC01
	.word	0x080E5690
	.word	0x1C02B500
	.word	0x60504805
	.word	0x40082001
	.word	0xD0022800
	.word	0xF7241C10
	.word	0xBC01FBF1
	.word	0x00004700
	.word	0x080E5A20
	.size sub_080DBD68, .-sub_080DBD68

@ ============================================================
@ func_080DBE30   stan 0x080DC67C   ours 0x080DBE30 (rom 0x0DBE30)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBE30
	.type func_080DBE30, %function
func_080DBE30:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	adds	r4, r2, #0
	adds	r3, r0, #0
	subs	r0, r5, r3
	asrs	r2, r0, #2
	cmp	r2, #0
	ble	.L080DBE68
	ldrb	r1, [r4]
.L080DBE42:
	ldrb	r0, [r3]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
	ldrb	r0, [r3]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
	ldrb	r0, [r3]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
	ldrb	r0, [r3]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080DBE42
.L080DBE68:
	subs	r0, r5, r3
	cmp	r0, #1
	beq	.L080DBE8E
	cmp	r0, #1
	ble	.L080DBE9A
	cmp	r0, #2
	beq	.L080DBE84
	cmp	r0, #3
	bne	.L080DBE9A
	ldrb	r0, [r3]
	ldrb	r1, [r4]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
.L080DBE84:
	ldrb	r0, [r3]
	ldrb	r1, [r4]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
.L080DBE8E:
	ldrb	r0, [r3]
	ldrb	r4, [r4]
	cmp	r0, r4
	bne	.L080DBE9A
.L080DBE96:
	adds	r0, r3, #0
	b	.L080DBE9C
.L080DBE9A:
	adds	r0, r5, #0
.L080DBE9C:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080DBE30, .-func_080DBE30

@ ============================================================
@ sub_080DBEA4   no stan match   ours 0x080DBEA4 (rom 0x0DBEA4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DBEA4
	.type sub_080DBEA4, %function
sub_080DBEA4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0x14]
	ldr	r1, [r4, #0x10]
	cmp	r1, #0
	beq	.L080DBEC0
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DBEC0:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080DBECE
	adds	r0, r4, #0
	bl	sub_08000608
.L080DBECE:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5690
	.size sub_080DBEA4, .-sub_080DBEA4

@ ============================================================
@ func_080DBEDC   stan 0x080DC724   ours 0x080DBED8 (rom 0x0DBED8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBEDC
	.type func_080DBEDC, %function
func_080DBEDC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r0, #0x8c
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r5, #0
	adds	r0, #0x48
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r5, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A41EC
	ldr	r0, [pc, #0x18]
	str	r0, [r5, #4]
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L080DBF0C
	adds	r0, r5, #0
	bl	sub_08000608
.L080DBF0C:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DBEDC, .-func_080DBEDC

@ ============================================================
@ func_080DBF1C   stan 0x080DC764   ours 0x080DBF18 (rom 0x0DBF18)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBF1C
	.type func_080DBF1C, %function
func_080DBF1C:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r7, r1, #0
	adds	r2, r6, #0
	adds	r2, #0xcc
	ldr	r1, [r2]
	lsls	r0, r1, #3
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r5, r2, r0
	adds	r4, r6, #0
	adds	r4, #0xd0
	cmp	r4, r5
	beq	.L080DBF44
.L080DBF36:
	adds	r0, r4, #4
	movs	r1, #2
	bl	func_080A41EC
	adds	r4, #0x48
	cmp	r4, r5
	bne	.L080DBF36
.L080DBF44:
	adds	r0, r6, #0
	adds	r0, #0x8c
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r6, #0
	adds	r0, #0x48
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r6, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A41EC
	ldr	r0, [pc, #0x18]
	str	r0, [r6, #4]
	movs	r0, #1
	ands	r0, r7
	cmp	r0, #0
	beq	.L080DBF74
	adds	r0, r6, #0
	bl	sub_08000608
.L080DBF74:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.word	0x1C04B530
	.word	0x480A1C0D
	.word	0x69216160
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xF898F7F7
	.word	0x40282001
	.word	0xD0022800
	.word	0xF7241C20
	.word	0xBC30FB2F
	.word	0x4700BC01
	.word	0x080E5690
	.word	0x1C04B530
	.word	0x480A1C0D
	.word	0x69216160
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xF87EF7F7
	.word	0x40282001
	.word	0xD0022800
	.word	0xF7241C20
	.word	0xBC30FB15
	.word	0x4700BC01
	.word	0x080E5690
	.word	0xF7C8B500
	.word	0xBC01F8FF
	.word	0x00004700
	.size func_080DBF1C, .-func_080DBF1C

@ ============================================================
@ func_080DBFF4   stan 0x080DC840   ours 0x080DBFF4 (rom 0x0DBFF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DBFF4
	.type func_080DBFF4, %function
func_080DBFF4:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x44]
	str	r0, [r7, #0x24]
	adds	r6, r5, #0
	ldm	r6!, {r0}
	adds	r4, r7, #0
	stm	r4!, {r0}
	adds	r0, r4, #0
	bl	func_0800787C
	ldr	r1, [r6, #4]
	adds	r0, r4, #0
	bl	func_08007CE0
	str	r0, [r4, #4]
	ldrh	r0, [r5, #0xc]
	movs	r1, #0
	strh	r0, [r7, #0xc]
	str	r1, [r7, #0x10]
	ldr	r4, [r5, #0x10]
	adds	r1, r5, #0
	adds	r1, #0x14
	adds	r0, r7, #0
	adds	r0, #0x14
	adds	r2, r1, r4
	cmp	r2, r1
	beq	.L080DC034
	subs	r2, r2, r1
	bl	memmove
.L080DC034:
	str	r4, [r7, #0x10]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7708
	.word	0x1C05B530
	.word	0x30481C0C
	.word	0xF7C82102
	.word	0x1C28F8CD
	.word	0x21023008
	.word	0xF8C8F7C8
	.word	0x60684805
	.word	0x40202001
	.word	0xD0022800
	.word	0xF7241C28
	.word	0xBC30FACD
	.word	0x4700BC01
	.word	0x080E5A20
	.word	0x1C04B530
	.word	0x480A1C0D
	.word	0x69216160
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xF81CF7F7
	.word	0x40282001
	.word	0xD0022800
	.word	0xF7241C20
	.word	0xBC30FAB3
	.word	0x4700BC01
	.word	0x080E5690
	.word	0x1C05B530
	.word	0x30481C0C
	.word	0xF7C82102
	.word	0x1C28F899
	.word	0x21023008
	.word	0xF894F7C8
	.word	0x60684805
	.word	0x40202001
	.word	0xD0022800
	.word	0xF7241C28
	.word	0xBC30FA99
	.word	0x4700BC01
	.word	0x080E5A20
	.word	0x1C05B530
	.word	0x308C1C0C
	.word	0xF7C82102
	.word	0x1C28F87F
	.word	0x21023048
	.word	0xF87AF7C8
	.word	0x30081C28
	.word	0xF7C82102
	.word	0x4806F875
	.word	0x20016068
	.word	0x28004020
	.word	0x1C28D002
	.word	0xFA7AF724
	.word	0xBC01BC30
	.word	0x00004700
	.word	0x080E5A20
	.size func_080DBFF4, .-func_080DBFF4

@ ============================================================
@ func_080DC120   stan 0x080DC96C   ours 0x080DC120 (rom 0x0DC120)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC120
	.type func_080DC120, %function
func_080DC120:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	subs	r1, r1, r4
	asrs	r1, r1, #3
	cmp	r1, #0
	ble	.L080DC152
	ldr	r5, [r2]
.L080DC12E:
	asrs	r3, r1, #1
	lsls	r0, r3, #3
	adds	r0, r4, r0
	movs	r2, #0
	ldrh	r6, [r0]
	cmp	r5, r6
	bhs	.L080DC13E
	movs	r2, #1
.L080DC13E:
	cmp	r2, #0
	beq	.L080DC146
	adds	r1, r3, #0
	b	.L080DC14E
.L080DC146:
	adds	r4, r0, #0
	adds	r4, #8
	subs	r0, r1, r3
	subs	r1, r0, #1
.L080DC14E:
	cmp	r1, #0
	bgt	.L080DC12E
.L080DC152:
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DC120, .-func_080DC120

@ ============================================================
@ sub_080DC15C   no stan match   ours 0x080DC15C (rom 0x0DC15C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC15C
	.type sub_080DC15C, %function
sub_080DC15C:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC15C, .-sub_080DC15C

@ ============================================================
@ sub_080DC168   no stan match   ours 0x080DC168 (rom 0x0DC168)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC168
	.type sub_080DC168, %function
sub_080DC168:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC168, .-sub_080DC168

@ ============================================================
@ sub_080DC174   no stan match   ours 0x080DC174 (rom 0x0DC174)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC174
	.type sub_080DC174, %function
sub_080DC174:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC174, .-sub_080DC174

@ ============================================================
@ sub_080DC180   no stan match   ours 0x080DC180 (rom 0x0DC180)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC180
	.type sub_080DC180, %function
sub_080DC180:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC180, .-sub_080DC180

@ ============================================================
@ sub_080DC18C   no stan match   ours 0x080DC18C (rom 0x0DC18C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC18C
	.type sub_080DC18C, %function
sub_080DC18C:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC18C, .-sub_080DC18C

@ ============================================================
@ sub_080DC198   no stan match   ours 0x080DC198 (rom 0x0DC198)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC198
	.type sub_080DC198, %function
sub_080DC198:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC198, .-sub_080DC198

@ ============================================================
@ sub_080DC1A4   no stan match   ours 0x080DC1A4 (rom 0x0DC1A4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC1A4
	.type sub_080DC1A4, %function
sub_080DC1A4:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC1A4, .-sub_080DC1A4

@ ============================================================
@ sub_080DC1B0   no stan match   ours 0x080DC1B0 (rom 0x0DC1B0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC1B0
	.type sub_080DC1B0, %function
sub_080DC1B0:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC1B0, .-sub_080DC1B0

@ ============================================================
@ sub_080DC1BC   no stan match   ours 0x080DC1BC (rom 0x0DC1BC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC1BC
	.type sub_080DC1BC, %function
sub_080DC1BC:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC1BC, .-sub_080DC1BC

@ ============================================================
@ sub_080DC1C8   no stan match   ours 0x080DC1C8 (rom 0x0DC1C8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC1C8
	.type sub_080DC1C8, %function
sub_080DC1C8:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC1C8, .-sub_080DC1C8

@ ============================================================
@ sub_080DC1D4   no stan match   ours 0x080DC1D4 (rom 0x0DC1D4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC1D4
	.type sub_080DC1D4, %function
sub_080DC1D4:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC1D4, .-sub_080DC1D4

@ ============================================================
@ sub_080DC1E0   no stan match   ours 0x080DC1E0 (rom 0x0DC1E0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC1E0
	.type sub_080DC1E0, %function
sub_080DC1E0:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC1E0, .-sub_080DC1E0

@ ============================================================
@ sub_080DC1EC   no stan match   ours 0x080DC1EC (rom 0x0DC1EC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC1EC
	.type sub_080DC1EC, %function
sub_080DC1EC:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC1EC, .-sub_080DC1EC

@ ============================================================
@ sub_080DC1F8   no stan match   ours 0x080DC1F8 (rom 0x0DC1F8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC1F8
	.type sub_080DC1F8, %function
sub_080DC1F8:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC1F8, .-sub_080DC1F8

@ ============================================================
@ sub_080DC204   no stan match   ours 0x080DC204 (rom 0x0DC204)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC204
	.type sub_080DC204, %function
sub_080DC204:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC204, .-sub_080DC204

@ ============================================================
@ sub_080DC210   no stan match   ours 0x080DC210 (rom 0x0DC210)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC210
	.type sub_080DC210, %function
sub_080DC210:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC210, .-sub_080DC210

@ ============================================================
@ sub_080DC21C   no stan match   ours 0x080DC21C (rom 0x0DC21C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC21C
	.type sub_080DC21C, %function
sub_080DC21C:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC21C, .-sub_080DC21C

@ ============================================================
@ sub_080DC228   no stan match   ours 0x080DC228 (rom 0x0DC228)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC228
	.type sub_080DC228, %function
sub_080DC228:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC228, .-sub_080DC228

@ ============================================================
@ sub_080DC234   no stan match   ours 0x080DC234 (rom 0x0DC234)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC234
	.type sub_080DC234, %function
sub_080DC234:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC234, .-sub_080DC234

@ ============================================================
@ sub_080DC240   no stan match   ours 0x080DC240 (rom 0x0DC240)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC240
	.type sub_080DC240, %function
sub_080DC240:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC240, .-sub_080DC240

@ ============================================================
@ sub_080DC24C   no stan match   ours 0x080DC24C (rom 0x0DC24C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC24C
	.type sub_080DC24C, %function
sub_080DC24C:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC24C, .-sub_080DC24C

@ ============================================================
@ sub_080DC258   no stan match   ours 0x080DC258 (rom 0x0DC258)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC258
	.type sub_080DC258, %function
sub_080DC258:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC258, .-sub_080DC258

@ ============================================================
@ sub_080DC264   no stan match   ours 0x080DC264 (rom 0x0DC264)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC264
	.type sub_080DC264, %function
sub_080DC264:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC264, .-sub_080DC264

@ ============================================================
@ sub_080DC270   no stan match   ours 0x080DC270 (rom 0x0DC270)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC270
	.type sub_080DC270, %function
sub_080DC270:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC270, .-sub_080DC270

@ ============================================================
@ sub_080DC27C   no stan match   ours 0x080DC27C (rom 0x0DC27C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC27C
	.type sub_080DC27C, %function
sub_080DC27C:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC27C, .-sub_080DC27C

@ ============================================================
@ sub_080DC288   no stan match   ours 0x080DC288 (rom 0x0DC288)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC288
	.type sub_080DC288, %function
sub_080DC288:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC288, .-sub_080DC288

@ ============================================================
@ sub_080DC294   no stan match   ours 0x080DC294 (rom 0x0DC294)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC294
	.type sub_080DC294, %function
sub_080DC294:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC294, .-sub_080DC294

@ ============================================================
@ sub_080DC2A0   no stan match   ours 0x080DC2A0 (rom 0x0DC2A0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC2A0
	.type sub_080DC2A0, %function
sub_080DC2A0:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC2A0, .-sub_080DC2A0

@ ============================================================
@ sub_080DC2AC   no stan match   ours 0x080DC2AC (rom 0x0DC2AC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC2AC
	.type sub_080DC2AC, %function
sub_080DC2AC:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC2AC, .-sub_080DC2AC

@ ============================================================
@ sub_080DC2B8   no stan match   ours 0x080DC2B8 (rom 0x0DC2B8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC2B8
	.type sub_080DC2B8, %function
sub_080DC2B8:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC2B8, .-sub_080DC2B8

@ ============================================================
@ sub_080DC2C4   no stan match   ours 0x080DC2C4 (rom 0x0DC2C4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC2C4
	.type sub_080DC2C4, %function
sub_080DC2C4:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC2C4, .-sub_080DC2C4

@ ============================================================
@ sub_080DC2D0   no stan match   ours 0x080DC2D0 (rom 0x0DC2D0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC2D0
	.type sub_080DC2D0, %function
sub_080DC2D0:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC2D0, .-sub_080DC2D0

@ ============================================================
@ sub_080DC2DC   no stan match   ours 0x080DC2DC (rom 0x0DC2DC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC2DC
	.type sub_080DC2DC, %function
sub_080DC2DC:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC2DC, .-sub_080DC2DC

@ ============================================================
@ sub_080DC2E8   no stan match   ours 0x080DC2E8 (rom 0x0DC2E8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC2E8
	.type sub_080DC2E8, %function
sub_080DC2E8:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC2E8, .-sub_080DC2E8

@ ============================================================
@ sub_080DC2F4   no stan match   ours 0x080DC2F4 (rom 0x0DC2F4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC2F4
	.type sub_080DC2F4, %function
sub_080DC2F4:
	push	{lr}
	bl	sub_08034B44
	pop	{r0}
	bx	r0
	.size sub_080DC2F4, .-sub_080DC2F4

@ ============================================================
@ sub_080DC300   no stan match   ours 0x080DC300 (rom 0x0DC300)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC300
	.type sub_080DC300, %function
sub_080DC300:
	push	{lr}
	bl	func_08036DDC
	pop	{r0}
	bx	r0
	.size sub_080DC300, .-sub_080DC300

@ ============================================================
@ sub_080DC30C   no stan match   ours 0x080DC30C (rom 0x0DC30C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC30C
	.type sub_080DC30C, %function
sub_080DC30C:
	push	{lr}
	bl	func_08036DDC
	pop	{r0}
	bx	r0
	.size sub_080DC30C, .-sub_080DC30C

@ ============================================================
@ sub_080DC318   no stan match   ours 0x080DC318 (rom 0x0DC318)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC318
	.type sub_080DC318, %function
sub_080DC318:
	push	{lr}
	bl	func_08036DDC
	pop	{r0}
	bx	r0
	.size sub_080DC318, .-sub_080DC318

@ ============================================================
@ sub_080DC324   no stan match   ours 0x080DC324 (rom 0x0DC324)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DC324
	.type sub_080DC324, %function
sub_080DC324:
	push	{lr}
	bl	func_08036DDC
	pop	{r0}
	bx	r0
	.size sub_080DC324, .-sub_080DC324

@ ============================================================
@ func_080DC330   stan 0x080DCB7C   ours 0x080DC330 (rom 0x0DC330)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC330
	.type func_080DC330, %function
func_080DC330:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	mov	r8, r0
	mov	sl, r1
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	str	r2, [sp, #0x5c]
	movs	r0, #0
	mov	r1, r8
	str	r0, [r1]
	add	r5, sp, #0xc
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r1, [r0, #0x7c]
	mov	r0, sl
	bl	sub_080D30C8
	adds	r1, r0, #0
	ldr	r3, [sp, #0x5c]
	cmp	r3, #0
	beq	.L080DC36C
	ldr	r0, [pc, #4]
	ldrh	r2, [r0, #2]
	b	.L080DC370
	.word	0x080F0EE4
.L080DC36C:
	ldr	r0, [pc, #0xd4]
	ldrh	r2, [r0]
.L080DC370:
	movs	r0, #6
	str	r0, [sp]
	movs	r0, #0x1d
	str	r0, [sp, #4]
	add	r4, sp, #8
	movs	r0, #0
	strb	r0, [r4]
	adds	r0, r5, #0
	mov	r3, sl
	bl	func_080A4438
	movs	r0, #0xc8
	lsls	r0, r0, #0xf
	str	r0, [r5, #0x40]
	adds	r1, r5, #0
	adds	r1, #0x44
	movs	r0, #0x96
	lsls	r0, r0, #1
	strh	r0, [r1]
	ldr	r0, [pc, #0xb0]
	str	r0, [r5, #0x48]
	ldr	r0, [pc, #0xa8]
	ldrb	r1, [r0, #4]
	adds	r0, r5, #0
	adds	r0, #0x4c
	strb	r1, [r0]
	adds	r1, r5, #0
	adds	r1, #0x4d
	movs	r0, #1
	strb	r0, [r1]
	mov	r0, r8
	ldr	r1, [r0]
	str	r4, [sp, #0x68]
	cmp	r1, #4
	bhi	.L080DC3D2
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	adds	r0, #4
	add	r0, r8
	cmp	r0, #0
	beq	.L080DC3CA
	add	r1, sp, #0xc
	bl	func_080DC4E4
.L080DC3CA:
	mov	r1, r8
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080DC3D2:
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_080A41EC
	movs	r2, #0
	str	r2, [sp, #0x60]
	add	r7, sp, #0xc
	mov	r3, sp
	adds	r3, #0x59
	str	r3, [sp, #0x64]
.L080DC3E6:
	bl	sub_080D099C
	movs	r1, #3
	bl	sub_080D0688
	adds	r6, r0, #0
	bl	sub_080D099C
	movs	r1, #0xf0
	lsls	r1, r1, #1
	bl	__umodsi3
	adds	r5, r0, #0
	ldr	r4, [pc, #0x48]
	bl	sub_080D099C
	movs	r1, #3
	bl	sub_080D0688
	adds	r0, r0, r4
	ldrb	r4, [r0]
	bl	sub_080D099C
	movs	r1, #3
	bl	sub_080D0688
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x30]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	sb, r0
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r1, [r0, #0x7c]
	mov	r0, sl
	bl	sub_080D30C8
	adds	r1, r0, #0
	ldr	r3, [sp, #0x5c]
	cmp	r3, #0
	beq	.L080DC454
	lsls	r0, r6, #3
	ldr	r2, [pc, #8]
	adds	r0, r0, r2
	ldrh	r2, [r0, #2]
	b	.L080DC45C
	.word	0x0EE40000
	.word	0x2666080F
	.word	0x0ED20000
	.word	0x0ED8080F
	.byte	0x0F
	.byte	0x08
.L080DC454:
	lsls	r0, r6, #3
	ldr	r3, [pc, #0x84]
	adds	r0, r0, r3
	ldrh	r2, [r0]
.L080DC45C:
	movs	r0, #6
	str	r0, [sp]
	movs	r0, #0x1d
	str	r0, [sp, #4]
	movs	r0, #0
	ldr	r3, [sp, #0x68]
	strb	r0, [r3]
	adds	r0, r7, #0
	mov	r3, sl
	bl	func_080A4438
	lsls	r0, r5, #0x10
	str	r0, [r7, #0x40]
	adds	r0, r7, #0
	adds	r0, #0x44
	strh	r4, [r0]
	mov	r0, sb
	str	r0, [r7, #0x48]
	lsls	r0, r6, #3
	ldr	r1, [pc, #0x58]
	adds	r0, r0, r1
	ldrb	r1, [r0, #4]
	adds	r0, r7, #0
	adds	r0, #0x4c
	strb	r1, [r0]
	movs	r0, #1
	ldr	r2, [sp, #0x64]
	strb	r0, [r2]
	mov	r3, r8
	ldr	r1, [r3]
	cmp	r1, #4
	bhi	.L080DC4B8
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	adds	r0, #4
	add	r0, r8
	cmp	r0, #0
	beq	.L080DC4B0
	add	r1, sp, #0xc
	bl	func_080DC4E4
.L080DC4B0:
	mov	r1, r8
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080DC4B8:
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_080A41EC
	ldr	r2, [sp, #0x60]
	adds	r2, #1
	str	r2, [sp, #0x60]
	cmp	r2, #3
	bls	.L080DC3E6
	mov	r0, r8
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0EE4
	.size func_080DC330, .-func_080DC330

@ ============================================================
@ func_080DC4E4   stan 0x080DCD2C   ours 0x080DC4E0 (rom 0x0DC4E0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC4E4
	.type func_080DC4E4, %function
func_080DC4E4:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	func_080DBFF4
	ldr	r0, [pc, #0x74]
	str	r0, [r4, #0x24]
	adds	r1, r4, #0
	adds	r1, #0x28
	adds	r0, r5, #0
	adds	r0, #0x28
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r0, r4, #0
	adds	r0, #0x3c
	strb	r1, [r0]
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	adds	r1, r4, #0
	adds	r1, #0x3d
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x3e
	ldrb	r0, [r0]
	adds	r1, #1
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x3f
	ldrb	r0, [r0]
	adds	r1, #1
	strb	r0, [r1]
	ldr	r0, [r5, #0x40]
	str	r0, [r4, #0x40]
	adds	r0, r5, #0
	adds	r0, #0x44
	ldrh	r1, [r0]
	adds	r0, r4, #0
	adds	r0, #0x44
	strh	r1, [r0]
	ldr	r0, [r5, #0x48]
	str	r0, [r4, #0x48]
	adds	r0, r5, #0
	adds	r0, #0x4c
	ldrb	r1, [r0]
	adds	r0, r4, #0
	adds	r0, #0x4c
	strb	r1, [r0]
	adds	r0, r5, #0
	adds	r0, #0x4d
	ldrb	r0, [r0]
	adds	r2, r4, #0
	adds	r2, #0x4d
	strb	r0, [r2]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E5C5C
	.size func_080DC4E4, .-func_080DC4E4

@ ============================================================
@ func_080DC568   stan 0x080DCDB0   ours 0x080DC564 (rom 0x0DC564)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC568
	.type func_080DC568, %function
func_080DC568:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r7, r0, #0
	mov	r8, r1
	ldr	r0, [r7, #0x14]
	cmp	r0, #0
	beq	.L080DC59C
	adds	r6, r0, #0
	ldr	r1, [r6]
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r5, r6, r0
	adds	r4, r6, #4
	cmp	r4, r5
	beq	.L080DC596
.L080DC588:
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A41EC
	adds	r4, #0x50
	cmp	r4, r5
	bne	.L080DC588
.L080DC596:
	adds	r0, r6, #0
	bl	sub_08000608
.L080DC59C:
	ldr	r0, [r7, #0x10]
	cmp	r0, #0
	beq	.L080DC5CA
	adds	r6, r0, #0
	ldr	r0, [r6]
	lsls	r0, r0, #6
	adds	r0, #4
	adds	r5, r6, r0
	adds	r4, r6, #4
	cmp	r4, r5
	beq	.L080DC5C4
.L080DC5B2:
	ldr	r0, [r4, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_080D30CC
	adds	r4, #0x40
	cmp	r4, r5
	bne	.L080DC5B2
.L080DC5C4:
	adds	r0, r6, #0
	bl	sub_08000608
.L080DC5CA:
	ldr	r4, [r7, #0xc]
	cmp	r4, #0
	beq	.L080DC5DE
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r4, #0
	bl	sub_08000608
.L080DC5DE:
	ldr	r4, [r7, #8]
	cmp	r4, #0
	beq	.L080DC5F2
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r4, #0
	bl	sub_08000608
.L080DC5F2:
	ldr	r0, [pc, #0x1c]
	str	r0, [r7, #4]
	movs	r0, #1
	mov	r1, r8
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DC606
	adds	r0, r7, #0
	bl	sub_08000608
.L080DC606:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DC568, .-func_080DC568

@ ============================================================
@ func_080DC618   stan 0x080DCE60   ours 0x080DC614 (rom 0x0DC614)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC618
	.type func_080DC618, %function
func_080DC618:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0x14]
	ldr	r1, [r4, #0x10]
	cmp	r1, #0
	beq	.L080DC630
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DC630:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080DC63E
	adds	r0, r4, #0
	bl	sub_08000608
.L080DC63E:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5690
	.size func_080DC618, .-func_080DC618

@ ============================================================
@ func_080DC64C   stan 0x080DCE94   ours 0x080DC648 (rom 0x0DC648)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC64C
	.type func_080DC64C, %function
func_080DC64C:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A41EC
	ldr	r0, [pc, #0x18]
	str	r0, [r5, #4]
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L080DC668
	adds	r0, r5, #0
	bl	sub_08000608
.L080DC668:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DC64C, .-func_080DC64C

@ ============================================================
@ func_080DC678   stan 0x080DCEC0   ours 0x080DC674 (rom 0x0DC674)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC678
	.type func_080DC678, %function
func_080DC678:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A41EC
	ldr	r0, [pc, #0x18]
	str	r0, [r5, #4]
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L080DC694
	adds	r0, r5, #0
	bl	sub_08000608
.L080DC694:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DC678, .-func_080DC678

@ ============================================================
@ func_080DC6A4   stan 0x080DCEEC   ours 0x080DC6A0 (rom 0x0DC6A0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC6A4
	.type func_080DC6A4, %function
func_080DC6A4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0x14]
	ldr	r1, [r4, #0x10]
	cmp	r1, #0
	beq	.L080DC6BC
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DC6BC:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080DC6CA
	adds	r0, r4, #0
	bl	sub_08000608
.L080DC6CA:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5690
	.size func_080DC6A4, .-func_080DC6A4

@ ============================================================
@ func_080DC6D8   stan 0x080DCF20   ours 0x080DC6D4 (rom 0x0DC6D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC6D8
	.type func_080DC6D8, %function
func_080DC6D8:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A41EC
	ldr	r0, [pc, #0x18]
	str	r0, [r5, #4]
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L080DC6F4
	adds	r0, r5, #0
	bl	sub_08000608
.L080DC6F4:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DC6D8, .-func_080DC6D8

@ ============================================================
@ func_080DC704   stan 0x080DCF4C   ours 0x080DC700 (rom 0x0DC700)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC704
	.type func_080DC704, %function
func_080DC704:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	mov	r8, r0
	mov	sb, r1
	ldr	r0, [pc, #0x68]
	mov	r1, r8
	str	r0, [r1, #0x14]
	ldr	r0, [r1, #0x10]
	cmp	r0, #0
	beq	.L080DC744
	ldr	r1, [r1, #0x18]
	movs	r6, #0
	ldr	r7, [r0, #8]
	cmp	r6, r7
	bhs	.L080DC744
	adds	r5, r1, #0
	adds	r4, r0, #0
	adds	r4, #0xc
.L080DC728:
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L080DC73A
	ldr	r0, [r1, #0x4c]
	ldr	r2, [r0, #0x14]
	adds	r0, r1, #0
	adds	r1, r5, #0
	bl	sub_080D30CC
.L080DC73A:
	adds	r5, #0x10
	adds	r4, #4
	adds	r6, #1
	cmp	r6, r7
	blo	.L080DC728
.L080DC744:
	ldr	r0, [pc, #0x34]
	mov	r2, r8
	str	r0, [r2, #0x14]
	ldr	r1, [r2, #0x10]
	cmp	r1, #0
	beq	.L080DC75C
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DC75C:
	movs	r0, #1
	mov	r1, sb
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DC76C
	mov	r0, r8
	bl	sub_08000608
.L080DC76C:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E69A8
	.word	0x080E5690
	.size func_080DC704, .-func_080DC704

@ ============================================================
@ func_080DC784   stan 0x080DCFCC   ours 0x080DC780 (rom 0x0DC780)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC784
	.type func_080DC784, %function
func_080DC784:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	sub_0801FBB4
	movs	r0, #0
	strb	r0, [r4, #0x1c]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080DC784, .-func_080DC784

@ ============================================================
@ func_080DC798   stan 0x080DCFE0   ours 0x080DC794 (rom 0x0DC794)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DC798
	.type func_080DC798, %function
func_080DC798:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r4, r0, #0
	movs	r7, #0
	ldrb	r0, [r4, #0x1c]
	cmp	r0, #0
	bne	.L080DC7AA
	b	.L080DCACC
.L080DC7AA:
	movs	r0, #0x18
	bl	sub_080005D4
	adds	r6, r0, #0
	ldr	r0, [r4, #0x18]
	mov	sl, r0
	str	r4, [r6]
	ldr	r0, [pc, #0x2c]
	str	r0, [r6, #4]
	str	r7, [r6, #8]
	ldr	r4, [r4]
	mov	r8, r4
	movs	r1, #0
	mov	sb, r1
.L080DC7C6:
	mov	r2, sb
	lsls	r0, r2, #4
	mov	r1, sl
	adds	r7, r1, r0
	ldrb	r0, [r7]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	subs	r0, #1
	cmp	r0, #0xb
	bls	.L080DC7DC
	b	.L080DCAAE
.L080DC7DC:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080E6B14
	.word	0x080DC7F0
	.word	0x080DC820
	.word	0x080DC848
	.word	0x080DC868
	.word	0x080DC890
	.word	0x080DC8B8
	.word	0x080DC914
	.word	0x080DC988
	.word	0x080DC9B0
	.word	0x080DC9D8
	.word	0x080DCA00
	.word	0x080DCA28
	.word	0x080DCA48
	.word	0xF7232064
	.word	0x1C05FED7
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F9F9
	.word	0x0000E10F
	.word	0x000009B6
	.word	0x080E6AE4
	.word	0xF7232064
	.word	0x1C05FEC3
	.word	0x687A1D3C
	.word	0x46413210
	.word	0xF75D2301
	.word	0x4801F9E7
	.word	0x0000E0FD
	.word	0x080E6ACC
	.word	0xF7232064
	.word	0x1C05FEB3
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F9D5
	.word	0x0000E0EB
	.word	0x000003DB
	.word	0x080E6AB4
	.word	0xF7232064
	.word	0x1C05FE9F
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F9C1
	.word	0x0000E0D7
	.word	0x00000806
	.word	0x080E6A9C
	.word	0xF723206C
	.word	0x1C05FE8B
	.word	0x687A1D3C
	.word	0x18124811
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x480FF9AD
	.word	0x687864E8
	.word	0x88A06528
	.word	0x31541C29
	.word	0x23002200
	.word	0x88E08008
	.word	0x34561C2C
	.word	0x1C288020
	.word	0x80033060
	.word	0x70023002
	.word	0x5E882200
	.word	0x65A80400
	.word	0x5E602100
	.word	0x65E80400
	.word	0xE0C266AB
	.word	0x00000202
	.word	0x080E6A84
	.word	0xF7232088
	.word	0x1C05FE5D
	.word	0x687A1D3C
	.word	0x18124817
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4815F97F
	.word	0x687864E8
	.word	0x1C296528
	.word	0x20FF3179
	.word	0x39297008
	.word	0x07127A22
	.word	0x1C281712
	.word	0xFAC6F75D
	.word	0x31781C29
	.word	0x70082200
	.word	0x30601C28
	.word	0x80022100
	.word	0x70013002
	.word	0x2100380E
	.word	0x04005E40
	.word	0x1C2865A8
	.word	0x22003056
	.word	0x04005E80
	.word	0x1C2965E8
	.word	0x20F83184
	.word	0xE0887008
	.word	0x000002A3
	.word	0x080E6A6C
	.word	0xF7232064
	.word	0x1C05FE23
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F945
	.word	0x0000E05B
	.word	0x0000087B
	.word	0x080E6A54
	.word	0xF7232064
	.word	0x1C05FE0F
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F931
	.word	0x0000E047
	.word	0x0000065C
	.word	0x080E6A3C
	.word	0xF7232064
	.word	0x1C05FDFB
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F91D
	.word	0x0000E033
	.word	0x000008F9
	.word	0x080E6A24
	.word	0xF7232064
	.word	0x1C05FDE7
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F909
	.word	0x0000E01F
	.word	0x000009A9
	.word	0x080E6A0C
	.word	0xF7232064
	.word	0x1C05FDD3
	.word	0x46411D3C
	.word	0x23014A02
	.word	0xF8F8F75D
	.word	0xE00E4801
	.word	0x000008FD
	.word	0x080E69F4
	.word	0xF7232064
	.word	0x1C05FDC3
	.word	0x46411D3C
	.word	0x23002215
	.word	0xF8E8F75D
	.word	0x64E8481A
	.word	0x65286878
	.word	0x1C2A88A0
	.word	0x23003254
	.word	0x80102100
	.word	0x1C2C88E0
	.word	0x80203456
	.word	0x30601C28
	.word	0x30028001
	.word	0x21007003
	.word	0x04005E50
	.word	0x220065A8
	.word	0x04005EA0
	.word	0x1C3165E8
	.word	0x68B03108
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6005D000
	.word	0x300168B0
	.byte	0xB0
	.byte	0x60
.L080DCAAE:
	ldrb	r1, [r7]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r7]
	movs	r0, #1
	add	sb, r0
	mov	r1, sb
	cmp	r1, #2
	bhi	.L080DCAC4
	b	.L080DC7C6
.L080DCAC4:
	adds	r7, r6, #0
	b	.L080DCB22
	.word	0x080E69DC
.L080DCACC:
	movs	r0, #0x18
	bl	sub_080005D4
	adds	r5, r0, #0
	str	r4, [r5]
	ldr	r0, [pc, #0x5c]
	str	r0, [r5, #4]
	str	r7, [r5, #8]
	ldr	r4, [r4]
	ldr	r0, [r4]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r0, r0, r2
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	sub_080D30C8
	ldrb	r0, [r0, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	movs	r6, #0
	subs	r0, #6
	cmp	r0, #0xb
	bls	.L080DCAFE
	movs	r6, #1
.L080DCAFE:
	ldr	r0, [r4]
	movs	r1, #0xa2
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	sub_080D30C8
	adds	r0, #8
	bl	sub_0800E304
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	adds	r3, r6, #0
	bl	func_0803A128
	adds	r7, r5, #0
.L080DCB22:
	adds	r0, r7, #0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6B14
	.word	0x2210780B
	.word	0x401A4252
	.word	0x431A230C
	.word	0x6D02700A
	.word	0x1C02604A
	.word	0x88123254
	.word	0x3056810A
	.word	0x81488800
	.word	0x00004770
	.size func_080DC798, .-func_080DC798

@ ============================================================
@ func_080DCB60   stan 0x080DD3A8   ours 0x080DCB5C (rom 0x0DCB5C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCB60
	.type func_080DCB60, %function
func_080DCB60:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCB60, .-func_080DCB60

@ ============================================================
@ func_080DCB8C   stan 0x080DD3D4   ours 0x080DCB88 (rom 0x0DCB88)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCB8C
	.type func_080DCB8C, %function
func_080DCB8C:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080DCBAC
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080DCBB0
	adds	r1, r4, #0
	adds	r1, #0x44
	movs	r0, #1
	b	.L080DCBAE
.L080DCBAC:
	movs	r0, #0
.L080DCBAE:
	strb	r0, [r1]
.L080DCBB0:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080DCB8C, .-func_080DCB8C

@ ============================================================
@ sub_080DCBB8   no stan match   ours 0x080DCBB8 (rom 0x0DCBB8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DCBB8
	.type sub_080DCBB8, %function
sub_080DCBB8:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size sub_080DCBB8, .-sub_080DCBB8

@ ============================================================
@ func_080DCBC8   stan 0x080DD410   ours 0x080DCBC4 (rom 0x0DCBC4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCBC8
	.type func_080DCBC8, %function
func_080DCBC8:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #0xb
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DCBC8, .-func_080DCBC8

@ ============================================================
@ func_080DCBEC   stan 0x080DD434   ours 0x080DCBE8 (rom 0x0DCBE8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCBEC
	.type func_080DCBEC, %function
func_080DCBEC:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCBEC, .-func_080DCBEC

@ ============================================================
@ func_080DCC18   stan 0x080DD460   ours 0x080DCC14 (rom 0x0DCC14)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCC18
	.type func_080DCC18, %function
func_080DCC18:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r4, #0
	adds	r5, #0x62
	movs	r0, #0
	ldrsb	r0, [r5, r0]
	cmp	r0, #0
	beq	.L080DCC2A
	cmp	r0, #1
	beq	.L080DCC58
	b	.L080DCC6C
.L080DCC2A:
	bl	sub_080D099C
	asrs	r0, r0, #4
	movs	r1, #3
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DCC40
	adds	r0, r4, #0
	movs	r1, #0xcf
	bl	func_0803A0E4
.L080DCC40:
	movs	r0, #2
	bl	func_080AB1C0
	adds	r0, #6
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #2
	adds	r0, r4, #0
	adds	r0, #0x60
	strh	r1, [r0]
	movs	r0, #1
	b	.L080DCC6A
.L080DCC58:
	adds	r1, r4, #0
	adds	r1, #0x60
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080DCC6C
	movs	r0, #0
.L080DCC6A:
	strb	r0, [r5]
.L080DCC6C:
	adds	r1, r4, #0
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080DCC8C
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080DCC90
	adds	r1, r4, #0
	adds	r1, #0x44
	movs	r0, #1
	b	.L080DCC8E
.L080DCC8C:
	movs	r0, #0
.L080DCC8E:
	strb	r0, [r1]
.L080DCC90:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCC18, .-func_080DCC18

@ ============================================================
@ sub_080DCC98   no stan match   ours 0x080DCC98 (rom 0x0DCC98)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DCC98
	.type sub_080DCC98, %function
sub_080DCC98:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size sub_080DCC98, .-sub_080DCC98

@ ============================================================
@ func_080DCCA8   stan 0x080DD4F0   ours 0x080DCCA4 (rom 0x0DCCA4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCCA8
	.type func_080DCCA8, %function
func_080DCCA8:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #0xa
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DCCA8, .-func_080DCCA8

@ ============================================================
@ func_080DCCCC   stan 0x080DD514   ours 0x080DCCC8 (rom 0x0DCCC8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCCCC
	.type func_080DCCCC, %function
func_080DCCCC:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCCCC, .-func_080DCCCC

@ ============================================================
@ func_080DCCF8   stan 0x080DD540   ours 0x080DCCF4 (rom 0x0DCCF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCCF8
	.type func_080DCCF8, %function
func_080DCCF8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #9
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DCD32
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DCD32
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	strh	r5, [r4, #4]
.L080DCD32:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000009A9
	.size func_080DCCF8, .-func_080DCCF8

@ ============================================================
@ sub_080DCD3C   no stan match   ours 0x080DCD3C (rom 0x0DCD3C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DCD3C
	.type sub_080DCD3C, %function
sub_080DCD3C:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size sub_080DCD3C, .-sub_080DCD3C

@ ============================================================
@ func_080DCD4C   stan 0x080DD594   ours 0x080DCD48 (rom 0x0DCD48)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCD4C
	.type func_080DCD4C, %function
func_080DCD4C:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #9
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DCD4C, .-func_080DCD4C

@ ============================================================
@ func_080DCD70   stan 0x080DD5B8   ours 0x080DCD6C (rom 0x0DCD6C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCD70
	.type func_080DCD70, %function
func_080DCD70:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCD70, .-func_080DCD70

@ ============================================================
@ func_080DCD9C   stan 0x080DD5E4   ours 0x080DCD98 (rom 0x0DCD98)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCD9C
	.type func_080DCD9C, %function
func_080DCD9C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	adds	r5, r0, #0
	ldr	r4, [r5]
	ldr	r0, [r4]
	ldr	r2, [r0, #0x40]
	adds	r0, r4, #0
	movs	r1, #0
	bl	sub_080D30CC
	cmp	r0, #0
	beq	.L080DCEB2
	movs	r2, #0xa
	ldrsh	r1, [r0, r2]
	mov	sb, r1
	movs	r7, #0xe
	ldrsh	r3, [r0, r7]
	mov	r8, r3
	movs	r0, #0x54
	adds	r0, r0, r5
	mov	sl, r0
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	mov	r2, sb
	subs	r0, r2, r0
	cmp	r0, #0
	bge	.L080DCDD8
	rsbs	r0, r0, #0
.L080DCDD8:
	cmp	r0, #0xf
	bgt	.L080DCEB2
	adds	r6, r5, #0
	adds	r6, #0x56
	movs	r3, #0
	ldrsh	r0, [r6, r3]
	mov	r7, r8
	subs	r0, r7, r0
	cmp	r0, #0
	bge	.L080DCDEE
	rsbs	r0, r0, #0
.L080DCDEE:
	cmp	r0, #0xf
	bgt	.L080DCEB2
	ldr	r1, [r4]
	add	r0, sp, #8
	ldr	r3, [r1, #0x34]
	adds	r1, r4, #0
	movs	r2, #0
	bl	sub_080D30D0
	mov	r0, sl
	movs	r2, #0
	ldrsh	r1, [r0, r2]
	movs	r4, #0
	ldrsh	r3, [r6, r4]
	add	r2, sp, #0x48
	adds	r0, r1, #0
	subs	r0, #8
	movs	r7, #0
	mov	ip, r7
	strh	r0, [r2]
	adds	r0, r3, #0
	subs	r0, #8
	strh	r0, [r2, #2]
	adds	r1, #8
	strh	r1, [r2, #4]
	adds	r3, #8
	strh	r3, [r2, #6]
	add	r2, sp, #0x14
	movs	r1, #0x21
	str	r1, [sp, #0x14]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	str	r0, [r2, #4]
	str	r0, [r2, #8]
	str	r1, [r2, #0xc]
	add	r1, sp, #0x28
	add	r0, sp, #8
	ldm	r0!, {r3, r4, r7}
	stm	r1!, {r3, r4, r7}
	ldr	r0, [sp, #0x48]
	ldr	r1, [sp, #0x4c]
	str	r0, [sp, #0x34]
	str	r1, [sp, #0x38]
	movs	r0, #0x20
	str	r0, [r2, #0x28]
	mov	r1, ip
	str	r1, [r2, #0x2c]
	str	r1, [r2, #0x30]
	ldr	r4, [r5, #0x50]
	mov	r3, sl
	movs	r7, #0
	ldrsh	r0, [r3, r7]
	movs	r3, #0
	ldrsh	r1, [r6, r3]
	str	r2, [sp]
	str	r4, [sp, #4]
	mov	r2, sb
	mov	r3, r8
	bl	func_080AB890
	adds	r1, r0, #0
	str	r1, [r5, #0x50]
	adds	r6, r5, #0
	adds	r6, #0x62
	cmp	r4, r1
	bne	.L080DCE7A
	movs	r0, #0
	ldrsb	r0, [r6, r0]
	cmp	r0, #0
	bne	.L080DCEA6
.L080DCE7A:
	ldr	r7, [pc, #0x78]
	adds	r4, r1, r7
	ldrh	r0, [r5, #4]
	cmp	r0, r4
	beq	.L080DCEA6
	adds	r0, r5, #0
	adds	r0, #0x30
	adds	r1, r4, #0
	bl	func_0805E5A4
	adds	r0, r5, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r2, r5, #0
	adds	r2, #0x46
	movs	r0, #0
	strb	r0, [r2]
	adds	r0, r5, #0
	adds	r0, #0x47
	strb	r1, [r0]
	strh	r4, [r5, #4]
.L080DCEA6:
	movs	r0, #1
	strb	r0, [r6]
	adds	r1, r5, #0
	adds	r1, #0x60
	movs	r0, #0x3c
	strh	r0, [r1]
.L080DCEB2:
	adds	r1, r5, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #8
	adds	r0, r5, #0
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DCF26
	adds	r0, r5, #0
	adds	r0, #0x62
	movs	r6, #0
	ldrsb	r6, [r0, r6]
	cmp	r6, #0
	bne	.L080DCEFC
	ldr	r0, [r5, #0x50]
	ldr	r1, [pc, #0x24]
	adds	r4, r0, r1
	ldrh	r0, [r5, #4]
	cmp	r0, r4
	beq	.L080DCF26
	adds	r0, r5, #0
	adds	r0, #0x30
	adds	r1, r4, #0
	bl	func_0805E5A4
	adds	r0, r5, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r6, [r0]
	b	.L080DCF20
	.word	0x000008F9
	.word	0x000008F5
.L080DCEFC:
	ldr	r0, [r5, #0x50]
	ldr	r2, [pc, #0x38]
	adds	r4, r0, r2
	ldrh	r0, [r5, #4]
	cmp	r0, r4
	beq	.L080DCF26
	adds	r0, r5, #0
	adds	r0, #0x30
	adds	r1, r4, #0
	bl	func_0805E5A4
	adds	r0, r5, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
.L080DCF20:
	adds	r0, #1
	strb	r1, [r0]
	strh	r4, [r5, #4]
.L080DCF26:
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000008F9
	.size func_080DCD9C, .-func_080DCD9C

@ ============================================================
@ sub_080DCF3C   no stan match   ours 0x080DCF3C (rom 0x0DCF3C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DCF3C
	.type sub_080DCF3C, %function
sub_080DCF3C:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size sub_080DCF3C, .-sub_080DCF3C

@ ============================================================
@ func_080DCF4C   stan 0x080DD794   ours 0x080DCF48 (rom 0x0DCF48)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCF4C
	.type func_080DCF4C, %function
func_080DCF4C:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #8
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DCF4C, .-func_080DCF4C

@ ============================================================
@ func_080DCF70   stan 0x080DD7B8   ours 0x080DCF6C (rom 0x0DCF6C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCF70
	.type func_080DCF70, %function
func_080DCF70:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCF70, .-func_080DCF70

@ ============================================================
@ func_080DCF9C   stan 0x080DD7E4   ours 0x080DCF98 (rom 0x0DCF98)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DCF9C
	.type func_080DCF9C, %function
func_080DCF9C:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #8
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD008
	adds	r0, r4, #0
	adds	r0, #0x62
	movs	r6, #0
	ldrsb	r6, [r0, r6]
	cmp	r6, #0
	bne	.L080DCFDE
	ldr	r0, [r4, #0x50]
	movs	r1, #0xcb
	lsls	r1, r1, #3
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD008
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r6, [r0]
	b	.L080DD002
.L080DCFDE:
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD008
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
.L080DD002:
	adds	r0, #1
	strb	r1, [r0]
	strh	r5, [r4, #4]
.L080DD008:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x0000065C
	.size func_080DCF9C, .-func_080DCF9C

@ ============================================================
@ sub_080DD014   no stan match   ours 0x080DD014 (rom 0x0DD014)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DD014
	.type sub_080DD014, %function
sub_080DD014:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size sub_080DD014, .-sub_080DD014

@ ============================================================
@ func_080DD024   stan 0x080DD86C   ours 0x080DD020 (rom 0x0DD020)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD024
	.type func_080DD024, %function
func_080DD024:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #7
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD024, .-func_080DD024

@ ============================================================
@ func_080DD048   stan 0x080DD890   ours 0x080DD044 (rom 0x0DD044)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD048
	.type func_080DD048, %function
func_080DD048:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD048, .-func_080DD048

@ ============================================================
@ func_080DD074   stan 0x080DD8BC   ours 0x080DD070 (rom 0x0DD070)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD074
	.type func_080DD074, %function
func_080DD074:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #8
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD0E2
	adds	r0, r4, #0
	adds	r0, #0x62
	movs	r6, #0
	ldrsb	r6, [r0, r6]
	cmp	r6, #0
	bne	.L080DD0B8
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x20]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD0E2
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r6, [r0]
	b	.L080DD0DC
	.word	0x00000877
.L080DD0B8:
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD0E2
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
.L080DD0DC:
	adds	r0, #1
	strb	r1, [r0]
	strh	r5, [r4, #4]
.L080DD0E2:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x0000087B
	.size func_080DD074, .-func_080DD074

@ ============================================================
@ sub_080DD0EC   no stan match   ours 0x080DD0EC (rom 0x0DD0EC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DD0EC
	.type sub_080DD0EC, %function
sub_080DD0EC:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size sub_080DD0EC, .-sub_080DD0EC

@ ============================================================
@ func_080DD0FC   stan 0x080DD944   ours 0x080DD0F8 (rom 0x0DD0F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD0FC
	.type func_080DD0FC, %function
func_080DD0FC:
	push	{r4, lr}
	mov	ip, r0
	ldrb	r2, [r1]
	movs	r3, #0x10
	rsbs	r3, r3, #0
	adds	r0, r3, #0
	ands	r0, r2
	movs	r2, #6
	orrs	r0, r2
	strb	r0, [r1]
	mov	r2, ip
	ldr	r0, [r2, #0x50]
	str	r0, [r1, #4]
	mov	r0, ip
	adds	r0, #0x54
	ldrh	r0, [r0]
	strh	r0, [r1, #8]
	mov	r0, ip
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	mov	r0, ip
	adds	r0, #0x78
	ldrb	r2, [r0]
	movs	r4, #0xf
	adds	r0, r4, #0
	ands	r0, r2
	ldrb	r2, [r1, #0xc]
	ands	r3, r2
	orrs	r3, r0
	mov	r0, ip
	adds	r0, #0x79
	ldrb	r0, [r0]
	lsls	r0, r0, #4
	ands	r3, r4
	orrs	r3, r0
	strb	r3, [r1, #0xc]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080DD0FC, .-func_080DD0FC

@ ============================================================
@ func_080DD14C   stan 0x080DD994   ours 0x080DD148 (rom 0x0DD148)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD14C
	.type func_080DD14C, %function
func_080DD14C:
	push	{r4, lr}
	sub	sp, #0x10
	mov	ip, r0
	adds	r0, #0x54
	movs	r4, #0
	ldrsh	r0, [r0, r4]
	str	r0, [sp]
	mov	r0, ip
	adds	r0, #0x56
	movs	r4, #0
	ldrsh	r0, [r0, r4]
	str	r0, [sp, #4]
	mov	r0, ip
	adds	r0, #0x84
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	str	r0, [sp, #8]
	movs	r0, #1
	str	r0, [sp, #0xc]
	mov	r0, ip
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080DD14C, .-func_080DD14C

@ ============================================================
@ func_080DD184   stan 0x080DD9CC   ours 0x080DD180 (rom 0x0DD180)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD184
	.type func_080DD184, %function
func_080DD184:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r6, r5, #0
	adds	r6, #0x62
	movs	r4, #0
	ldrsb	r4, [r6, r4]
	cmp	r4, #1
	beq	.L080DD1C8
	cmp	r4, #1
	bgt	.L080DD19C
	cmp	r4, #0
	beq	.L080DD1AC
	subs	r6, #0x1b
	b	.L080DD38A
.L080DD19C:
	cmp	r4, #2
	beq	.L080DD220
	adds	r6, r5, #0
	adds	r6, #0x47
	cmp	r4, #3
	bne	.L080DD1AA
	b	.L080DD31A
.L080DD1AA:
	b	.L080DD38A
.L080DD1AC:
	movs	r0, #2
	bl	func_080AB1C0
	adds	r0, #0x1e
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #2
	adds	r0, r5, #0
	adds	r0, #0x60
	strh	r1, [r0]
	adds	r0, #0x26
	strh	r4, [r0]
	movs	r0, #1
	b	.L080DD1DC
.L080DD1C8:
	adds	r1, r5, #0
	adds	r1, #0x60
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080DD1E4
	movs	r0, #2
.L080DD1DC:
	strb	r0, [r6]
	adds	r6, r5, #0
	adds	r6, #0x47
	b	.L080DD38A
.L080DD1E4:
	movs	r2, #0xb4
	lsls	r2, r2, #1
	adds	r6, r5, #0
	adds	r6, #0x47
	cmp	r0, r2
	bgt	.L080DD1F2
	b	.L080DD38A
.L080DD1F2:
	adds	r1, r5, #0
	adds	r1, #0x86
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	ble	.L080DD204
	b	.L080DD38A
.L080DD204:
	strh	r2, [r1]
	bl	sub_080D099C
	asrs	r0, r0, #4
	movs	r1, #3
	ands	r0, r1
	cmp	r0, #0
	bne	.L080DD216
	b	.L080DD38A
.L080DD216:
	adds	r0, r5, #0
	movs	r1, #0xce
	bl	func_0803A0E4
	b	.L080DD38A
.L080DD220:
	adds	r2, r5, #0
	adds	r2, #0x79
	movs	r1, #0
	ldrsb	r1, [r2, r1]
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	bne	.L080DD23E
	adds	r0, r5, #0
	adds	r0, #0x78
	ldrb	r0, [r0]
	adds	r0, #1
	movs	r1, #3
	ands	r0, r1
	strb	r0, [r2]
.L080DD23E:
	adds	r1, r5, #0
	adds	r1, #0x64
	ldrb	r2, [r2]
	lsls	r2, r2, #0x18
	asrs	r2, r2, #0x18
	adds	r0, r5, #0
	bl	func_08039ED8
	adds	r0, r5, #0
	adds	r0, #0x68
	movs	r2, #0
	ldrsh	r1, [r0, r2]
	lsls	r1, r1, #0x10
	str	r1, [r5, #0x6c]
	adds	r0, #2
	movs	r3, #0
	ldrsh	r2, [r0, r3]
	lsls	r2, r2, #0x10
	str	r2, [r5, #0x70]
	ldr	r0, [r5, #0x58]
	subs	r1, r1, r0
	str	r1, [r5, #0x7c]
	adds	r1, r5, #0
	adds	r1, #0x80
	ldr	r0, [r5, #0x5c]
	subs	r2, r2, r0
	str	r2, [r1]
	ldr	r0, [r5, #0x7c]
	adds	r1, r0, #0
	cmp	r0, #0
	bge	.L080DD27E
	rsbs	r1, r0, #0
.L080DD27E:
	asrs	r7, r1, #0x11
	adds	r1, r2, #0
	cmp	r2, #0
	bge	.L080DD288
	rsbs	r1, r2, #0
.L080DD288:
	asrs	r6, r1, #0x11
	cmp	r7, r6
	ble	.L080DD2BA
	cmp	r0, #0
	bge	.L080DD296
	str	r4, [r5, #0x50]
	b	.L080DD29A
.L080DD296:
	movs	r0, #3
	str	r0, [r5, #0x50]
.L080DD29A:
	ldr	r0, [r5, #0x7c]
	adds	r1, r7, #0
	bl	sub_080D0680
	str	r0, [r5, #0x7c]
	adds	r4, r5, #0
	adds	r4, #0x80
	ldr	r0, [r4]
	adds	r1, r7, #0
	bl	sub_080D0680
	str	r0, [r4]
	adds	r0, r5, #0
	adds	r0, #0x60
	strh	r7, [r0]
	b	.L080DD2E4
.L080DD2BA:
	cmp	r2, #0
	bge	.L080DD2C2
	movs	r0, #1
	b	.L080DD2C4
.L080DD2C2:
	movs	r0, #0
.L080DD2C4:
	str	r0, [r5, #0x50]
	ldr	r0, [r5, #0x7c]
	adds	r1, r6, #0
	bl	sub_080D0680
	str	r0, [r5, #0x7c]
	adds	r4, r5, #0
	adds	r4, #0x80
	ldr	r0, [r4]
	adds	r1, r6, #0
	bl	sub_080D0680
	str	r0, [r4]
	adds	r0, r5, #0
	adds	r0, #0x60
	strh	r6, [r0]
.L080DD2E4:
	ldr	r4, [pc, #0xd4]
	ldrh	r0, [r5, #4]
	adds	r6, r5, #0
	adds	r6, #0x47
	cmp	r0, r4
	beq	.L080DD30C
	adds	r0, r5, #0
	adds	r0, #0x30
	adds	r1, r4, #0
	bl	func_0805E5A4
	adds	r1, r5, #0
	adds	r1, #0x44
	movs	r2, #0
	movs	r0, #1
	strb	r0, [r1]
	adds	r1, #2
	strb	r2, [r1]
	strb	r0, [r6]
	strh	r4, [r5, #4]
.L080DD30C:
	adds	r1, r5, #0
	adds	r1, #0x62
	movs	r0, #3
	strb	r0, [r1]
	adds	r1, #0x22
	movs	r0, #8
	strb	r0, [r1]
.L080DD31A:
	ldr	r0, [r5, #0x58]
	ldr	r1, [r5, #0x7c]
	adds	r0, r0, r1
	str	r0, [r5, #0x58]
	adds	r1, r5, #0
	adds	r1, #0x80
	ldr	r0, [r5, #0x5c]
	ldr	r1, [r1]
	adds	r0, r0, r1
	str	r0, [r5, #0x5c]
	adds	r1, r5, #0
	adds	r1, #0x60
	ldrh	r0, [r1]
	subs	r0, #1
	movs	r7, #0
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bgt	.L080DD38A
	adds	r2, r5, #0
	adds	r2, #0x79
	ldrb	r1, [r2]
	adds	r0, r5, #0
	adds	r0, #0x78
	strb	r1, [r0]
	movs	r0, #0xff
	strb	r0, [r2]
	ldr	r0, [r5, #0x6c]
	str	r0, [r5, #0x58]
	ldr	r0, [r5, #0x70]
	str	r0, [r5, #0x5c]
	adds	r0, r5, #0
	adds	r0, #0x62
	strb	r7, [r0]
	adds	r1, r5, #0
	adds	r1, #0x84
	movs	r0, #0xf8
	strb	r0, [r1]
	movs	r4, #0xa9
	lsls	r4, r4, #2
	ldrh	r0, [r5, #4]
	cmp	r0, r4
	beq	.L080DD38A
	adds	r0, r5, #0
	adds	r0, #0x30
	adds	r1, r4, #0
	bl	func_0805E5A4
	adds	r0, r5, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r7, [r0]
	strb	r1, [r6]
	strh	r4, [r5, #4]
.L080DD38A:
	ldr	r0, [r5, #0x58]
	asrs	r0, r0, #0x10
	adds	r1, r5, #0
	adds	r1, #0x54
	strh	r0, [r1]
	ldr	r0, [r5, #0x5c]
	asrs	r0, r0, #0x10
	adds	r1, #2
	strh	r0, [r1]
	ldrb	r0, [r6]
	cmp	r0, #0
	bne	.L080DD3C0
	adds	r0, r5, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080DD3C4
	adds	r1, r5, #0
	adds	r1, #0x44
	movs	r0, #1
	strb	r0, [r1]
	b	.L080DD3C4
	.word	0x02A90000
	.byte	0x00
	.byte	0x00
.L080DD3C0:
	movs	r0, #0
	strb	r0, [r6]
.L080DD3C4:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080DD184, .-func_080DD184

@ ============================================================
@ sub_080DD3CC   no stan match   ours 0x080DD3CC (rom 0x0DD3CC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DD3CC
	.type sub_080DD3CC, %function
sub_080DD3CC:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size sub_080DD3CC, .-sub_080DD3CC

@ ============================================================
@ func_080DD3DC   stan 0x080DDC24   ours 0x080DD3D8 (rom 0x0DD3D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD3DC
	.type func_080DD3DC, %function
func_080DD3DC:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #5
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD3DC, .-func_080DD3DC

@ ============================================================
@ func_080DD400   stan 0x080DDC48   ours 0x080DD3FC (rom 0x0DD3FC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD400
	.type func_080DD400, %function
func_080DD400:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	ldr	r4, [r0, #0x68]
	asrs	r4, r4, #0x10
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD400, .-func_080DD400

@ ============================================================
@ func_080DD430   stan 0x080DDC78   ours 0x080DD42C (rom 0x0DD42C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD430
	.type func_080DD430, %function
func_080DD430:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r6, r0, #0
	adds	r5, r6, #0
	adds	r5, #0x62
	movs	r4, #0
	ldrsb	r4, [r5, r4]
	cmp	r4, #1
	beq	.L080DD4D0
	cmp	r4, #1
	bgt	.L080DD456
	cmp	r4, #0
	beq	.L080DD468
	adds	r4, r6, #0
	adds	r4, #0x60
	movs	r0, #0x47
	adds	r0, r0, r6
	mov	r8, r0
	b	.L080DD5D2
.L080DD456:
	cmp	r4, #2
	bne	.L080DD45C
	b	.L080DD5BC
.L080DD45C:
	adds	r4, r6, #0
	adds	r4, #0x60
	movs	r1, #0x47
	adds	r1, r1, r6
	mov	r8, r1
	b	.L080DD5D2
.L080DD468:
	bl	sub_080D099C
	asrs	r0, r0, #8
	movs	r1, #1
	ands	r0, r1
	adds	r0, #1
	strb	r0, [r5]
	adds	r5, r0, #0
	cmp	r5, #1
	bne	.L080DD4A2
	movs	r0, #4
	bl	func_080AB1C0
	lsls	r0, r0, #8
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r0, r0, r2
	adds	r4, r6, #0
	adds	r4, #0x60
	strh	r0, [r4]
	bl	sub_080D099C
	asrs	r0, r0, #8
	ands	r0, r5
	lsls	r0, r0, #0xb
	adds	r1, r6, #0
	adds	r1, #0x64
	strh	r0, [r1]
	b	.L080DD4B8
.L080DD4A2:
	movs	r0, #2
	bl	func_080AB1C0
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #2
	adds	r1, #0xb4
	adds	r0, r6, #0
	adds	r0, #0x60
	strh	r1, [r0]
	adds	r4, r0, #0
.L080DD4B8:
	movs	r0, #2
	bl	func_080AB1C0
	lsls	r0, r0, #2
	adds	r0, #0xc
	adds	r1, r6, #0
	adds	r1, #0x66
	strh	r0, [r1]
	movs	r3, #0x47
	adds	r3, r3, r6
	mov	r8, r3
	b	.L080DD5D2
.L080DD4D0:
	adds	r1, r6, #0
	adds	r1, #0x64
	ldrh	r0, [r1]
	movs	r7, #0xff
	lsls	r7, r7, #4
	ands	r7, r0
	mov	sb, r1
	cmp	r7, #0
	bne	.L080DD510
	ldr	r5, [pc, #0x28]
	ldrh	r0, [r6, #4]
	movs	r1, #0x47
	adds	r1, r1, r6
	mov	r8, r1
	cmp	r0, r5
	beq	.L080DD544
	adds	r0, r6, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r6, #0
	adds	r0, #0x44
	strb	r4, [r0]
	adds	r0, #2
	strb	r7, [r0]
	mov	r2, r8
	strb	r4, [r2]
	b	.L080DD542
	.word	0x02050000
	.byte	0x00
	.byte	0x00
.L080DD510:
	movs	r0, #0x80
	lsls	r0, r0, #4
	movs	r3, #0x47
	adds	r3, r3, r6
	mov	r8, r3
	cmp	r7, r0
	bne	.L080DD544
	movs	r5, #0x81
	lsls	r5, r5, #2
	ldrh	r0, [r6, #4]
	cmp	r0, r5
	beq	.L080DD544
	adds	r0, r6, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r6, #0
	adds	r0, #0x44
	movs	r1, #0
	strb	r4, [r0]
	adds	r0, #2
	strb	r1, [r0]
	mov	r0, r8
	strb	r4, [r0]
.L080DD542:
	strh	r5, [r6, #4]
.L080DD544:
	mov	r2, sb
	ldrh	r1, [r2]
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x14
	movs	r5, #0xff
	ands	r1, r5
	adds	r0, r6, #0
	bl	func_0803A0B4
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	asrs	r4, r4, #0x10
	mov	r3, sb
	ldrh	r1, [r3]
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x14
	lsls	r1, r1, #1
	ands	r1, r5
	adds	r0, r6, #0
	bl	func_0803A0C8
	lsls	r0, r0, #0x10
	adds	r1, r6, #0
	adds	r1, #0x66
	ldrh	r1, [r1]
	mov	r2, sb
	ldrh	r2, [r2]
	adds	r1, r1, r2
	mov	r3, sb
	strh	r1, [r3]
	lsls	r4, r4, #6
	ldr	r2, [r6, #0x58]
	adds	r2, r2, r4
	str	r2, [r6, #0x58]
	asrs	r0, r0, #0xa
	ldr	r1, [r6, #0x5c]
	adds	r1, r1, r0
	str	r1, [r6, #0x5c]
	asrs	r2, r2, #0x10
	adds	r0, r6, #0
	adds	r0, #0x54
	strh	r2, [r0]
	ldr	r0, [r6, #0x5c]
	asrs	r0, r0, #0x10
	adds	r1, r6, #0
	adds	r1, #0x56
	strh	r0, [r1]
	ldr	r1, [r6, #0x68]
	ldr	r0, [pc, #0x10]
	adds	r4, r6, #0
	adds	r4, #0x60
	cmp	r1, r0
	bgt	.L080DD5D2
	movs	r2, #0x80
	lsls	r2, r2, #6
	adds	r0, r1, r2
	b	.L080DD5D0
	.word	0xFFFF0000
	.byte	0x07
	.byte	0x00
.L080DD5BC:
	ldr	r0, [r6, #0x68]
	adds	r4, r6, #0
	adds	r4, #0x60
	movs	r3, #0x47
	adds	r3, r3, r6
	mov	r8, r3
	cmp	r0, #0
	ble	.L080DD5D2
	ldr	r1, [pc, #0x38]
	adds	r0, r0, r1
.L080DD5D0:
	str	r0, [r6, #0x68]
.L080DD5D2:
	ldrh	r0, [r4]
	subs	r0, #1
	movs	r1, #0
	strh	r0, [r4]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080DD5E6
	adds	r0, r6, #0
	adds	r0, #0x62
	strb	r1, [r0]
.L080DD5E6:
	mov	r2, r8
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L080DD60C
	adds	r0, r6, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080DD610
	adds	r1, r6, #0
	adds	r1, #0x44
	movs	r0, #1
	strb	r0, [r1]
	b	.L080DD610
	.word	0xE0000000
	.byte	0xFF
	.byte	0xFF
.L080DD60C:
	mov	r3, r8
	strb	r1, [r3]
.L080DD610:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xF75CB500
	.word	0xBC01FB61
	.word	0x00004700
	.size func_080DD430, .-func_080DD430

@ ============================================================
@ func_080DD62C   stan 0x080DDE74   ours 0x080DD628 (rom 0x0DD628)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD62C
	.type func_080DD62C, %function
func_080DD62C:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #4
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD62C, .-func_080DD62C

@ ============================================================
@ func_080DD650   stan 0x080DDE98   ours 0x080DD64C (rom 0x0DD64C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD650
	.type func_080DD650, %function
func_080DD650:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD650, .-func_080DD650

@ ============================================================
@ func_080DD67C   stan 0x080DDEC4   ours 0x080DD678 (rom 0x0DD678)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD67C
	.type func_080DD67C, %function
func_080DD67C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #6
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD6B6
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD6B6
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	strh	r5, [r4, #4]
.L080DD6B6:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00000806
	.size func_080DD67C, .-func_080DD67C

@ ============================================================
@ sub_080DD6C0   no stan match   ours 0x080DD6C0 (rom 0x0DD6C0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DD6C0
	.type sub_080DD6C0, %function
sub_080DD6C0:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size sub_080DD6C0, .-sub_080DD6C0

@ ============================================================
@ func_080DD6D0   stan 0x080DDF18   ours 0x080DD6CC (rom 0x0DD6CC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD6D0
	.type func_080DD6D0, %function
func_080DD6D0:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #3
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD6D0, .-func_080DD6D0

@ ============================================================
@ func_080DD6F4   stan 0x080DDF3C   ours 0x080DD6F0 (rom 0x0DD6F0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD6F4
	.type func_080DD6F4, %function
func_080DD6F4:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #8
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD6F4, .-func_080DD6F4

@ ============================================================
@ func_080DD720   stan 0x080DDF68   ours 0x080DD71C (rom 0x0DD71C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD720
	.type func_080DD720, %function
func_080DD720:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #7
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD75A
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD75A
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	strh	r5, [r4, #4]
.L080DD75A:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000003DB
	.size func_080DD720, .-func_080DD720

@ ============================================================
@ sub_080DD764   no stan match   ours 0x080DD764 (rom 0x0DD764)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DD764
	.type sub_080DD764, %function
sub_080DD764:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size sub_080DD764, .-sub_080DD764

@ ============================================================
@ func_080DD774   stan 0x080DDFBC   ours 0x080DD770 (rom 0x0DD770)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD774
	.type func_080DD774, %function
func_080DD774:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #2
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD774, .-func_080DD774

@ ============================================================
@ func_080DD798   stan 0x080DDFE0   ours 0x080DD794 (rom 0x0DD794)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD798
	.type func_080DD798, %function
func_080DD798:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #8
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD798, .-func_080DD798

@ ============================================================
@ func_080DD7C4   stan 0x080DE00C   ours 0x080DD7C0 (rom 0x0DD7C0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD7C4
	.type func_080DD7C4, %function
func_080DD7C4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #8
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD7FE
	ldr	r0, [r4, #0x50]
	adds	r5, r0, #0
	adds	r5, #0x10
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD7FE
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	strh	r5, [r4, #4]
.L080DD7FE:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xF75CB500
	.word	0xBC01FA6D
	.word	0x00004700
	.size func_080DD7C4, .-func_080DD7C4

@ ============================================================
@ func_080DD814   stan 0x080DE05C   ours 0x080DD810 (rom 0x0DD810)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD814
	.type func_080DD814, %function
func_080DD814:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #1
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD814, .-func_080DD814

@ ============================================================
@ func_080DD838   stan 0x080DE080   ours 0x080DD834 (rom 0x0DD834)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD838
	.type func_080DD838, %function
func_080DD838:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD838, .-func_080DD838

@ ============================================================
@ func_080DD864   stan 0x080DE0AC   ours 0x080DD860 (rom 0x0DD860)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD864
	.type func_080DD864, %function
func_080DD864:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #8
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD8D2
	adds	r0, r4, #0
	adds	r0, #0x62
	movs	r6, #0
	ldrsb	r6, [r0, r6]
	cmp	r6, #0
	bne	.L080DD8A8
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x20]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD8D2
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r6, [r0]
	b	.L080DD8CC
	.word	0x000009B6
.L080DD8A8:
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD8D2
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
.L080DD8CC:
	adds	r0, #1
	strb	r1, [r0]
	strh	r5, [r4, #4]
.L080DD8D2:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000009BA
	.size func_080DD864, .-func_080DD864

@ ============================================================
@ sub_080DD8DC   no stan match   ours 0x080DD8DC (rom 0x0DD8DC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DD8DC
	.type sub_080DD8DC, %function
sub_080DD8DC:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size sub_080DD8DC, .-sub_080DD8DC

@ ============================================================
@ func_080DD8EC   stan 0x080DE134   ours 0x080DD8E8 (rom 0x0DD8E8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD8EC
	.type func_080DD8EC, %function
func_080DD8EC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	ldr	r2, [r0]
	ldr	r2, [r2]
	mov	sb, r2
	ldr	r2, [r1, #8]
	mov	r8, r2
	ldr	r7, [r1]
	adds	r5, r0, #0
	adds	r5, #0xc
	ldr	r1, [r0, #8]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	adds	r6, r1, #0
	adds	r6, #0xc
	cmp	r5, r6
	beq	.L080DD92A
.L080DD90E:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.L080DD924
	ldr	r0, [r1, #0x4c]
	ldr	r4, [r0, #0x10]
	adds	r0, r1, #0
	mov	r1, sb
	mov	r2, r8
	adds	r3, r7, #0
	bl	sub_080D30D4
.L080DD924:
	adds	r5, #4
	cmp	r5, r6
	bne	.L080DD90E
.L080DD92A:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080DD8EC, .-func_080DD8EC

@ ============================================================
@ func_080DD93C   stan 0x080DE184   ours 0x080DD938 (rom 0x0DD938)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD93C
	.type func_080DD93C, %function
func_080DD93C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r4, #0xc
	ldr	r1, [r0, #8]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	adds	r5, r1, #0
	adds	r5, #0xc
	cmp	r4, r5
	beq	.L080DD962
.L080DD94C:
	ldr	r2, [r4]
	cmp	r2, #0
	beq	.L080DD95C
	ldr	r0, [r2, #0x4c]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	sub_080D30C8
.L080DD95C:
	adds	r4, #4
	cmp	r4, r5
	bne	.L080DD94C
.L080DD962:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD93C, .-func_080DD93C

@ ============================================================
@ func_080DD96C   stan 0x080DE1B4   ours 0x080DD968 (rom 0x0DD968)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD96C
	.type func_080DD96C, %function
func_080DD96C:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #4]
	ldr	r0, [r4, #8]
	lsls	r0, r0, #2
	adds	r0, r0, r4
	adds	r0, #0xc
	str	r0, [sp, #4]
	adds	r0, r4, #0
	adds	r0, #0xc
	str	r0, [sp, #0xc]
	b	.L080DD9A6
	.word	0x6B140000
	.byte	0x0E
	.byte	0x08
.L080DD98C:
	subs	r0, r2, #4
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DD9A0
	ldr	r0, [r1, #0x4c]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DD9A0:
	ldr	r0, [sp, #4]
	subs	r0, #4
	str	r0, [sp, #4]
.L080DD9A6:
	ldr	r2, [sp, #4]
	ldr	r0, [sp, #0xc]
	movs	r1, #0
	cmp	r2, r0
	bne	.L080DD9B2
	movs	r1, #1
.L080DD9B2:
	cmp	r1, #0
	beq	.L080DD98C
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #4]
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080DD9C8
	adds	r0, r4, #0
	bl	sub_08000608
.L080DD9C8:
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DD96C, .-func_080DD96C

@ ============================================================
@ func_080DD9D8   stan 0x080DE220   ours 0x080DD9D4 (rom 0x0DD9D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DD9D8
	.type func_080DD9D8, %function
func_080DD9D8:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DD9EA
	adds	r0, r2, #0
	bl	sub_08000608
.L080DD9EA:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.word	0xB088B510
	.word	0x46691C04
	.word	0x70082000
	.word	0x1D207020
	.word	0xFC6CF7F5
	.word	0xB0081C20
	.word	0xBC02BC10
	.word	0x00004708
	.size func_080DD9D8, .-func_080DD9D8

@ ============================================================
@ sub_080DDA14   no stan match   ours 0x080DDA14 (rom 0x0DDA14)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DDA14
	.type sub_080DDA14, %function
sub_080DDA14:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DDA2A
	adds	r0, r2, #0
	bl	sub_08000608
.L080DDA2A:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size sub_080DDA14, .-sub_080DDA14

@ ============================================================
@ func_080DDA38   stan 0x080DE280   ours 0x080DDA34 (rom 0x0DDA34)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DDA38
	.type func_080DDA38, %function
func_080DDA38:
	push	{lr}
	subs	r0, #4
	bl	func_080E00C0
	pop	{r0}
	bx	r0
	.size func_080DDA38, .-func_080DDA38

@ ============================================================
@ func_080DDA44   stan 0x080DE28C   ours 0x080DDA40 (rom 0x0DDA40)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DDA44
	.type func_080DDA44, %function
func_080DDA44:
	push	{lr}
	subs	r0, #0xc
	bl	func_080E00C0
	pop	{r0}
	bx	r0
	.size func_080DDA44, .-func_080DDA44

@ ============================================================
@ func_080DDA50   stan 0x080DE298   ours 0x080DDA4C (rom 0x0DDA4C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DDA50
	.type func_080DDA50, %function
func_080DDA50:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	subs	r0, #0xc
	mov	r8, r0
	subs	r1, #2
	ldr	r0, [pc, #0x14]
	cmp	r1, r0
	bls	.L080DDA68
	bl	sub_080DF834
.L080DDA68:
	lsls	r0, r1, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00000141
	.word	0x080DDA7C
	.word	0x080DEF04
	.word	0x080DF07A
	.word	0x080DF0B8
	.word	0x080DF0F4
	.word	0x080DF150
	.word	0x080DF834
	.word	0x080DF1A2
	.word	0x080DF266
	.word	0x080DF204
	.word	0x080DF2C8
	.word	0x080DF32A
	.word	0x080DF36A
	.word	0x080DF3C4
	.word	0x080DF3D8
	.word	0x080DF834
	.word	0x080DF410
	.word	0x080DF476
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DECCE
	.word	0x080DED9C
	.word	0x080DEDEC
	.word	0x080DEE12
	.word	0x080DEE64
	.word	0x080DEE76
	.word	0x080DEEFC
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DDF84
	.word	0x080DE062
	.word	0x080DE130
	.word	0x080DE082
	.word	0x080DE0D8
	.word	0x080DE188
	.word	0x080DE258
	.word	0x080DE36C
	.word	0x080DE4C0
	.word	0x080DE568
	.word	0x080DE652
	.word	0x080DE782
	.word	0x080DE8EA
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DEACC
	.word	0x080DEBA4
	.word	0x080DF834
	.word	0x080DEAA0
	.word	0x080DF4AA
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF7F4
	.word	0x080DF834
	.word	0x080DF722
	.word	0x080DF7A6
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF80C
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF6EE
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF510
	.word	0x080DF534
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF4EC
	.word	0x080DF4D8
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF560
	.word	0x080DF5EA
	.word	0x080DF640
	.word	0x080DF6B2
	.word	0x080DF76E
	.word	0x080DF010
	.word	0x008020DB
	.word	0x68054440
	.word	0x2D001C06
	.word	0x20E8D157
	.word	0x44400080
	.word	0x28007800
	.word	0x2004D129
	.word	0xFB18F722
	.word	0xA8041C04
	.word	0xF9DCF72A
	.word	0xF729A805
	.word	0xA905FBB1
	.word	0x90002001
	.word	0x9001A804
	.word	0x1C209102
	.word	0x221F2100
	.word	0xF7722300
	.word	0x1C35FD41
	.word	0x68301C04
	.word	0xD0044284
	.word	0xD0022800
	.word	0xF7722103
	.word	0x602CFD5D
	.word	0x2102A805
	.word	0xFB9AF729
	.word	0x2102A804
	.word	0xF9BEF72A
	.word	0x2004E027
	.word	0xFAEEF722
	.word	0xA8041C04
	.word	0xF9B2F72A
	.word	0xF729A805
	.word	0xA805FB87
	.word	0xA9049500
	.word	0x90029101
	.word	0x21001C20
	.word	0x2300221F
	.word	0xFD18F772
	.word	0x1C041C35
	.word	0x42846830
	.word	0x2800D004
	.word	0x2103D002
	.word	0xFD34F772
	.word	0xA805602C
	.word	0xF7292102
	.word	0xA804FB71
	.word	0xF72A2102
	.word	0x6830F995
	.word	0xFD3CF772
	.word	0xD1012803
	.word	0xFBF0F001
	.word	0xF7726830
	.word	0x21D9FD49
	.word	0x44410089
	.word	0xF0012002
	.word	0x20DBFBE6
	.word	0x44400080
	.word	0x28006800
	.word	0xF001D101
	.word	0xF772FBDF
	.word	0x21D9FD45
	.word	0x44410089
	.word	0xF0012003
	.word	0x22E0FBD6
	.word	0x44420052
	.word	0x00886811
	.word	0x6AC34440
	.word	0xD0012900
	.word	0x60101E48
	.word	0x320C4642
	.word	0x42836910
	.word	0x6951D806
	.word	0x18400098
	.word	0x68006991
	.word	0xE0001809
	.word	0x20DB4908
	.word	0x44400080
	.word	0x28006800
	.word	0xF001D101
	.word	0x2240FBB7
	.word	0xFD3CF772
	.word	0x008921D9
	.word	0x20044441
	.word	0xFBADF001
	.word	0x080F11FC
	.word	0x005222E0
	.word	0x68114442
	.word	0x44400088
	.word	0x29006AC3
	.word	0x1E48D001
	.word	0x46426010
	.word	0x6910320C
	.word	0xD8064283
	.word	0x00986951
	.word	0x69911840
	.word	0x18096800
	.word	0x4909E000
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xFB8CF001
	.word	0xF7722200
	.word	0x21D9FD11
	.word	0x44410089
	.word	0xF0012004
	.word	0x0000FB82
	.word	0x080F11FC
	.word	0x005222E0
	.word	0x68114442
	.word	0x44400088
	.word	0x29006AC3
	.word	0x1E48D001
	.word	0x46426010
	.word	0x6910320C
	.word	0xD8064283
	.word	0x00986951
	.word	0x69911840
	.word	0x18096800
	.word	0x4909E000
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xFB60F001
	.word	0x00522280
	.word	0xFCE4F772
	.word	0x008921D9
	.word	0x20044441
	.word	0xFB55F001
	.word	0x080F11FC
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
	.word	0x38040088
	.word	0x68071818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006805
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x300C4640
	.word	0x1C046901
	.word	0xD806428B
	.word	0x00986961
	.word	0x69A11840
	.word	0x180E6800
	.word	0x4E05E000
	.word	0x42856920
	.word	0x6961D808
	.word	0x184000A8
	.word	0x680069A1
	.word	0xE002180A
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x21004B0E
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xFB02F001
	.word	0xD1012A00
	.word	0xFAFEF001
	.word	0xD1012B00
	.word	0xFAFAF001
	.word	0x91019100
	.word	0x1C319102
	.word	0xFCBAF772
	.word	0x008921D9
	.word	0x20074441
	.word	0xFAEDF001
	.word	0x080F11FC
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
	.word	0x38040088
	.word	0x68001818
	.word	0x29004681
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68071818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006806
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x300C4640
	.word	0x1C046901
	.word	0xD806428B
	.word	0x00986961
	.word	0x69A11840
	.word	0x180D6800
	.word	0x4D05E000
	.word	0x42866920
	.word	0x6961D808
	.word	0x184000B0
	.word	0x680069A1
	.word	0xE002180A
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204B05
	.word	0xD8094581
	.word	0x464E6961
	.word	0x184000B0
	.word	0x680069A1
	.word	0xE0021809
	.word	0x080F11FC
	.word	0x2400490D
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xFA82F001
	.word	0xD1012A00
	.word	0xFA7EF001
	.word	0xD1012B00
	.word	0xFA7AF001
	.word	0xD1092900
	.word	0x94019400
	.word	0x1C299402
	.word	0xFC38F772
	.word	0x0000E008
	.word	0x080F11FC
	.word	0x94019100
	.word	0x1C299402
	.word	0xFC2EF772
	.word	0x008921D9
	.word	0x20074441
	.word	0xFA61F001
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
	.word	0x38040088
	.word	0x68001818
	.word	0x29004682
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68001818
	.word	0x29004681
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68071818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006805
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x300C4640
	.word	0x1C046901
	.word	0xD806428B
	.word	0x00986961
	.word	0x69A11840
	.word	0x180E6800
	.word	0x4E05E000
	.word	0x42856920
	.word	0x6961D808
	.word	0x184000A8
	.word	0x680069A1
	.word	0xE002180A
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204B05
	.word	0xD8094581
	.word	0x464F6961
	.word	0x184000B8
	.word	0x680069A1
	.word	0xE002180D
	.word	0x080F11FC
	.word	0x69204D05
	.word	0xD8094582
	.word	0x46576961
	.word	0x184000B8
	.word	0x680069A1
	.word	0xE0021809
	.word	0x080F11FC
	.word	0x20DB490B
	.word	0x44400080
	.word	0x2C006804
	.word	0xF001D101
	.word	0x2A00F9E1
	.word	0xF001D101
	.word	0x2B00F9DD
	.word	0xF001D101
	.word	0x2D00F9D9
	.word	0x9500D106
	.word	0x95029501
	.word	0x0000E007
	.word	0x080F11FC
	.word	0xD1072900
	.word	0x91019500
	.word	0x1C209102
	.word	0xF7721C31
	.word	0xE007FB8D
	.word	0x91019500
	.word	0x90022000
	.word	0x1C311C20
	.word	0xFB84F772
	.word	0x008921D9
	.word	0x20074441
	.word	0xF9B7F001
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
	.word	0x38040088
	.word	0x68051818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x46406010
	.word	0x6901300C
	.word	0x428B1C04
	.word	0x6961D806
	.word	0x18400098
	.word	0x680069A1
	.word	0xE000180B
	.word	0x69204B05
	.word	0xD8094285
	.word	0x00A86961
	.word	0x69A11840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x21004A0F
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xF97CF001
	.word	0xD1012B00
	.word	0xF978F001
	.word	0xD1012A00
	.word	0xF974F001
	.word	0x91019100
	.word	0x91039102
	.word	0x23001C19
	.word	0xFB20F772
	.word	0x008921D9
	.word	0x20074441
	.word	0xF965F001
	.word	0x080F11FC
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
	.word	0x38040088
	.word	0x68071818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006806
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x300C4640
	.word	0x1C046901
	.word	0xD806428B
	.word	0x00986961
	.word	0x69A11840
	.word	0x180D6800
	.word	0x4D05E000
	.word	0x42866920
	.word	0x6961D808
	.word	0x184000B0
	.word	0x680069A1
	.word	0xE002180A
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x21004B0E
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xF912F001
	.word	0xD1012D00
	.word	0xF90EF001
	.word	0xD1012A00
	.word	0xF90AF001
	.word	0xD10B2B00
	.word	0x93019300
	.word	0x93039302
	.word	0x23001C29
	.word	0xFAB4F772
	.word	0x0000E009
	.word	0x080F11FC
	.word	0x91019100
	.word	0x91039102
	.word	0xF7721C29
	.word	0x21D9FAA9
	.word	0x44410089
	.word	0xF0012007
	.word	0x4643F8EE
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x46816800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006807
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68061818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x46406010
	.word	0x6901300C
	.word	0x428B1C04
	.word	0x6961D806
	.word	0x18400098
	.word	0x680069A1
	.word	0xE000180D
	.word	0x69204D05
	.word	0xD8094286
	.word	0x00B06961
	.word	0x69A11840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204B05
	.word	0xD8094581
	.word	0x464E6961
	.word	0x184000B0
	.word	0x680069A1
	.word	0xE0021809
	.word	0x080F11FC
	.word	0x2400490E
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xF884F001
	.word	0xD1012D00
	.word	0xF880F001
	.word	0xD1012A00
	.word	0xF87CF001
	.word	0xD10B2B00
	.word	0x93019300
	.word	0x93039302
	.word	0x23001C29
	.word	0xFA26F772
	.word	0x0000E013
	.word	0x080F11FC
	.word	0xD1072900
	.word	0x94019400
	.word	0x94039402
	.word	0xF7721C29
	.word	0xE006FA19
	.word	0x94019100
	.word	0x94039402
	.word	0xF7721C29
	.word	0x21D9FA11
	.word	0x44410089
	.word	0xF0012007
	.word	0x4643F856
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x46826800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x46816800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006807
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68051818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x46406010
	.word	0x6901300C
	.word	0x428B1C04
	.word	0x6961D806
	.word	0x18400098
	.word	0x680069A1
	.word	0xE000180E
	.word	0x69204E05
	.word	0xD8094285
	.word	0x00A86961
	.word	0x69A11840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204B05
	.word	0xD8094581
	.word	0x464F6961
	.word	0x184000B8
	.word	0x680069A1
	.word	0xE002180D
	.word	0x080F11FC
	.word	0x69204D05
	.word	0xD8094582
	.word	0x46576961
	.word	0x184000B8
	.word	0x680069A1
	.word	0xE0021809
	.word	0x080F11FC
	.word	0x2400490E
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xFFD4F000
	.word	0xD1012E00
	.word	0xFFD0F000
	.word	0xD1012A00
	.word	0xFFCCF000
	.word	0xD10B2B00
	.word	0x93019300
	.word	0x93039302
	.word	0x23001C31
	.word	0xF976F772
	.word	0x0000E017
	.word	0x080F11FC
	.word	0xD1012D00
	.word	0xE0029400
	.word	0xD1072900
	.word	0x94019500
	.word	0x94039402
	.word	0xF7721C31
	.word	0xE006F965
	.word	0x91019500
	.word	0x94039402
	.word	0xF7721C31
	.word	0x21D9F95D
	.word	0x44410089
	.word	0xF0002007
	.word	0x4643FFA2
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x46846800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x46826800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x46816800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006806
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68051818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x46406010
	.word	0x6901300C
	.word	0x428B1C04
	.word	0x6961D806
	.word	0x18400098
	.word	0x680069A1
	.word	0xE000180F
	.word	0x69204F05
	.word	0xD8094285
	.word	0x00A86961
	.word	0x69A11840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094286
	.word	0x00B06961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204B05
	.word	0xD8094581
	.word	0x464D6961
	.word	0x184000A8
	.word	0x680069A1
	.word	0xE002180E
	.word	0x080F11FC
	.word	0x69204E05
	.word	0xD8094582
	.word	0x46556961
	.word	0x184000A8
	.word	0x680069A1
	.word	0xE002180D
	.word	0x080F11FC
	.word	0x69204D06
	.word	0xD80B4584
	.word	0x46816960
	.word	0x00884661
	.word	0x69A14448
	.word	0x18096800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x20DB490E
	.word	0x44400080
	.word	0x2C006804
	.word	0xF000D101
	.word	0x2F00FF07
	.word	0xF000D101
	.word	0x2A00FF03
	.word	0xF000D101
	.word	0x2B00FEFF
	.word	0x9300D10C
	.word	0x93029301
	.word	0x1C209303
	.word	0x23001C39
	.word	0xF8A8F772
	.word	0x0000E024
	.word	0x080F11FC
	.word	0xD1042E00
	.word	0x96019600
	.word	0x96039602
	.word	0x2D00E00C
	.word	0x9600D104
	.word	0x95029501
	.word	0xE0059503
	.word	0xD1082900
	.word	0x95019600
	.word	0x91039102
	.word	0x1C391C20
	.word	0xF88CF772
	.word	0x9600E008
	.word	0x91029501
	.word	0x90032000
	.word	0x1C391C20
	.word	0xF882F772
	.word	0x008921D9
	.word	0x20074441
	.word	0xFEC7F000
	.word	0x005222E0
	.word	0x68104442
	.word	0x44400080
	.word	0x20E66AC1
	.word	0x44400080
	.word	0x68108001
	.word	0xD0012800
	.word	0x60103801
	.word	0x008921D9
	.word	0x20084441
	.word	0xFEB1F000
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
	.word	0x38040088
	.word	0x68041818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x2B046010
	.word	0xF000D901
	.word	0x0098FE97
	.word	0x18404901
	.word	0x46876800
	.word	0x080DEB10
	.word	0x080DEB24
	.word	0x080DEB2A
	.word	0x080DEB30
	.word	0x080DEB34
	.word	0x080DEB38
	.word	0x23002502
	.word	0x2501E008
	.word	0xE0052300
	.word	0xE0022502
	.word	0xE0002501
	.word	0x23012500
	.word	0xD00D2C01
	.word	0xDC032C01
	.word	0xD0052C00
	.word	0xFE72F000
	.word	0xD0092C02
	.word	0xFE6EF000
	.word	0xE0064900
	.word	0x00001112
	.word	0xE0024900
	.word	0x00000889
	.word	0x20DC490D
	.word	0x44400080
	.word	0x1C2A6800
	.word	0xFC06F72A
	.word	0x008921D9
	.word	0x20054441
	.word	0x21E86008
	.word	0x44410089
	.word	0x70082000
	.word	0x2D022100
	.word	0x2101D100
	.word	0x44404803
	.word	0xF0007001
	.word	0x0000FE4B
	.word	0x00000444
	.word	0x000003A1
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
	.word	0x38040088
	.word	0x68041818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x2B046010
	.word	0xF000D901
	.word	0x0098FE2B
	.word	0x18404901
	.word	0x46876800
	.word	0x080DEBE8
	.word	0x080DEBFC
	.word	0x080DEC02
	.word	0x080DEC08
	.word	0x080DEC0C
	.word	0x080DEC10
	.word	0x23002602
	.word	0x2601E008
	.word	0xE0052300
	.word	0xE0022602
	.word	0xE0002601
	.word	0x23012600
	.word	0xD00D2C01
	.word	0xDC032C01
	.word	0xD0052C00
	.word	0xFE06F000
	.word	0xD0092C02
	.word	0xFE02F000
	.word	0xE0064900
	.word	0x00001112
	.word	0xE0024900
	.word	0x00000889
	.word	0x20DC491A
	.word	0x44400080
	.word	0x1C326800
	.word	0xFB84F72A
	.word	0x008921D9
	.word	0x20064441
	.word	0x21E86008
	.word	0x44410089
	.word	0x70082000
	.word	0x2E022100
	.word	0x2101D100
	.word	0x44404810
	.word	0x46457001
	.word	0x1C283504
	.word	0xFE54F729
	.word	0x1C281C04
	.word	0xFE50F729
	.word	0x22E08800
	.word	0x1C110112
	.word	0x80204308
	.word	0xD10F2E01
	.word	0xF7291C28
	.word	0x1C04FE45
	.word	0x1C283450
	.word	0xFE40F729
	.word	0x88003050
	.word	0xE00E2180
	.word	0x00000444
	.word	0x000003A1
	.word	0xF7291C28
	.word	0x1C04FE35
	.word	0x1C283450
	.word	0xFE30F729
	.word	0x88003050
	.word	0x430821C0
	.word	0xF0008020
	.word	0x4643FDB1
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x900B6800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x008020DA
	.word	0x68004440
	.word	0x46AA6805
	.word	0x44B226B0
	.word	0x4F1CAE04
	.word	0x464946B9
	.word	0x8832400B
	.word	0x1C294D1A
	.word	0x43194011
	.word	0x04248031
	.word	0x273F0C22
	.word	0x466146BC
	.word	0x0092400A
	.word	0x46B87877
	.word	0x1C192303
	.word	0x40394647
	.word	0x70714311
	.word	0x46490DA4
	.word	0x8872400C
	.word	0x40111C29
	.word	0x80714321
	.word	0x04229C0B
	.word	0x46670C11
	.word	0x00894039
	.word	0x402378F4
	.word	0x70F3430B
	.word	0x46490D92
	.word	0x88B1400A
	.word	0x4315400D
	.word	0x465480B5
	.word	0x1C316822
	.word	0xF99EF7F4
	.word	0xFD50F000
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x36304646
	.word	0x006D25E0
	.word	0x68294445
	.word	0x38040088
	.word	0x68031830
	.word	0xD0012900
	.word	0x60281E48
	.word	0x00886829
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x682C6028
	.word	0x380400A0
	.word	0x68061830
	.word	0xD0012C00
	.word	0x60281E60
	.word	0x008020DA
	.word	0x68004440
	.word	0x6A4C6801
	.word	0xFC26F000
	.word	0x008020DA
	.word	0x68004440
	.word	0x6A896801
	.word	0xF966F7F4
	.word	0x28000600
	.word	0xF000D001
	.word	0x21D9FD15
	.word	0x44410089
	.word	0xF000200A
	.word	0x4643FD0E
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x0C010420
	.word	0x008020DD
	.word	0x2B014440
	.word	0x2B01D04E
	.word	0x2B00DC03
	.word	0xF000D046
	.word	0x2B02FCED
	.word	0xF000D001
	.word	0xE047FCE9
	.word	0x008020DD
	.word	0xF7294440
	.word	0xF000FEBD
	.word	0x6820FCE1
	.word	0x4643E029
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x29006807
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68061818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x008020E2
	.word	0x68044440
	.word	0x043F6845
	.word	0xD00842AC
	.word	0xF7296820
	.word	0x0600FF0F
	.word	0xD0D82800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x0C396800
	.word	0xD00D2E01
	.word	0xDC032E01
	.word	0xD0052E00
	.word	0xFCACF000
	.word	0xD0092E02
	.word	0xFCA8F000
	.word	0xFE46F729
	.word	0xFCA4F000
	.word	0xFE50F729
	.word	0xFCA0F000
	.word	0xFE60F729
	.word	0xFC9CF000
	.word	0xFF78F729
	.word	0xFC98F000
	.word	0x35304645
	.word	0x005B23E0
	.word	0x68194443
	.word	0x38040088
	.word	0x68001828
	.word	0x2900900A
	.word	0x1E48D001
	.word	0x68196018
	.word	0x38040088
	.word	0x68001828
	.word	0x29004682
	.word	0x1E48D001
	.word	0x68196018
	.word	0x38040088
	.word	0x68041828
	.word	0xD0012900
	.word	0x60181E48
	.word	0x0090681A
	.word	0x18283804
	.word	0x2A006806
	.word	0x1E50D001
	.word	0x25DA6018
	.word	0x444500AD
	.word	0x68016828
	.word	0x1C316C0A
	.word	0xF8B0F7F4
	.word	0x2F001C07
	.word	0xF000D101
	.word	0x6828FC5F
	.word	0x69496801
	.word	0xF8A4F7F4
	.word	0x4D21A906
	.word	0x464646A8
	.word	0x880B4030
	.word	0x1C2A4D1F
	.word	0x4302401A
	.word	0x0424800A
	.word	0x203F0C22
	.word	0x40024681
	.word	0x784E0092
	.word	0x1C182303
	.word	0x43104030
	.word	0x0DA47048
	.word	0x40144642
	.word	0x1C28884A
	.word	0x43204010
	.word	0x46548048
	.word	0x0C100422
	.word	0x4030464E
	.word	0x78CC0080
	.word	0x43034023
	.word	0x0D9270CB
	.word	0x40024640
	.word	0x40058888
	.word	0x808D4315
	.word	0x1C20AC04
	.word	0xF7F42206
	.word	0xA90AF8B1
	.word	0x71A17809
	.word	0xA9041C38
	.word	0xFF5CF752
	.word	0x6A016978
	.word	0xF7F41C38
	.word	0xF000F863
	.word	0x0000FC17
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x33304643
	.word	0x004921E0
	.word	0x680A4441
	.word	0x38040090
	.word	0x68061818
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x0090680A
	.word	0x18183804
	.word	0x2A006805
	.word	0x1E50D001
	.word	0x680A6008
	.word	0x38040090
	.word	0x68031818
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F41C19
	.word	0x1C04F835
	.word	0xD1002C00
	.word	0x1C29E3E4
	.word	0xF882F753
	.word	0x1C311C20
	.word	0xF886F753
	.word	0x4640E3DC
	.word	0x22E03030
	.word	0x44420052
	.word	0x00996813
	.word	0x18413904
	.word	0x1C05680E
	.word	0x2B001C14
	.word	0x1E58D001
	.word	0x20DA6020
	.word	0x44400080
	.word	0x68016800
	.word	0x1C316C0A
	.word	0xF810F7F4
	.word	0x28002100
	.word	0x6881D000
	.word	0xE06A140A
	.word	0x30304640
	.word	0x005222E0
	.word	0x68134442
	.word	0x39040099
	.word	0x680E1841
	.word	0x1C141C05
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C31
	.word	0x2100FFF1
	.word	0xD0E12800
	.word	0xE7DF68C1
	.word	0x33304643
	.word	0x004921E0
	.word	0x680A4441
	.word	0x38040090
	.word	0x68041818
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x0090680A
	.word	0x18183804
	.word	0x2A006803
	.word	0x1E50D001
	.word	0x20DA6008
	.word	0x44400080
	.word	0x68016800
	.word	0x1C196C0A
	.word	0xFFCCF7F3
	.word	0x29001C01
	.word	0xE37BD100
	.word	0x78003020
	.word	0xD10042A0
	.word	0x1C08E376
	.word	0xF7521C21
	.word	0xE371FEEF
	.word	0x30304640
	.word	0x005222E0
	.word	0x68134442
	.word	0x39040099
	.word	0x680E1841
	.word	0x1C141C05
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C31
	.word	0x2800FFA5
	.word	0x3020D002
	.word	0xE0007802
	.word	0x68212200
	.word	0xD9002963
	.word	0x0088E34E
	.word	0x60021828
	.word	0x60201C48
	.word	0x4644E348
	.word	0x23E03430
	.word	0x4443005B
	.word	0x00886819
	.word	0x18203804
	.word	0x29006806
	.word	0x1E48D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68051820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006804
	.word	0x1E50D001
	.word	0x20DA6018
	.word	0x44400080
	.word	0x68016800
	.word	0x1C216C0A
	.word	0xFF6CF7F3
	.word	0xD1002800
	.word	0x0432E31C
	.word	0xF7521C29
	.word	0xE317FF4D
	.word	0x34304644
	.word	0x005B23E0
	.word	0x68194443
	.word	0x38040088
	.word	0x68061820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006805
	.word	0x1E50D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68041820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C21
	.word	0x2800FF3B
	.word	0xE2EBD100
	.word	0x1C290432
	.word	0xFF36F752
	.word	0x4644E2E6
	.word	0x23E03430
	.word	0x4443005B
	.word	0x00886819
	.word	0x18203804
	.word	0x29006806
	.word	0x1E48D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68051820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006804
	.word	0x1E50D001
	.word	0x20DA6018
	.word	0x44400080
	.word	0x68016800
	.word	0x1C216C0A
	.word	0xFF0AF7F3
	.word	0xD1002800
	.word	0x1C29E2BA
	.word	0xF7521C32
	.word	0xE2B5FEEB
	.word	0x34304644
	.word	0x005B23E0
	.word	0x68194443
	.word	0x38040088
	.word	0x68061820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006805
	.word	0x1E50D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68041820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C21
	.word	0x2800FED9
	.word	0xE289D100
	.word	0x1C321C29
	.word	0xFED4F752
	.word	0x21E0E284
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC34440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C19
	.word	0x21E7FEBD
	.word	0x44410089
	.word	0x28006008
	.word	0xE267D100
	.word	0x008921D9
	.word	0x20094441
	.word	0x4643E261
	.word	0x21E03330
	.word	0x44410049
	.word	0x0090680A
	.word	0x18183804
	.word	0x2A006804
	.word	0x1E50D001
	.word	0x680A6008
	.word	0x38040090
	.word	0x68031818
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C19
	.word	0x1C01FE91
	.word	0xD1002900
	.word	0x8C48E240
	.word	0xD10042A0
	.word	0x1C08E23C
	.word	0xF7521C21
	.word	0xE237FDC1
	.word	0x004921E0
	.word	0x68084441
	.word	0xD1002800
	.word	0x3801E230
	.word	0xE22D6008
	.word	0x004921E0
	.word	0x680A4441
	.word	0x44400090
	.word	0x2A006AC3
	.word	0x1E50D001
	.word	0x20DA6008
	.word	0x44400080
	.word	0x68016800
	.word	0x1C196C0A
	.word	0xFE66F7F3
	.word	0xD1002800
	.word	0x218DE216
	.word	0xF7400089
	.word	0xE211FC5F
	.word	0x34304644
	.word	0x005B23E0
	.word	0x68194443
	.word	0x38040088
	.word	0x68051820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006806
	.word	0x1E50D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68041820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C21
	.word	0x2800FE35
	.word	0xE1E5D100
	.word	0x432A426A
	.word	0x1C310FD2
	.word	0xFE52F752
	.word	0x21E0E1DE
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC34440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C19
	.word	0x2800FE17
	.word	0xE1C7D100
	.word	0xFE5AF752
	.word	0x23E0E1C4
	.word	0x4443005B
	.word	0x0090681A
	.word	0x6AC14440
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x300C4640
	.word	0x00894A03
	.word	0x68091889
	.word	0xFB48F75F
	.word	0x0000E1B0
	.word	0x080F8230
	.word	0x008020DA
	.word	0x68004440
	.word	0x31806801
	.word	0xF7F36809
	.word	0xE1A3FDEF
	.word	0x004921E0
	.word	0x680A4441
	.word	0x44400090
	.word	0x2A006AC3
	.word	0x1E50D001
	.word	0x20DA6008
	.word	0x44400080
	.word	0x68016800
	.word	0xE022319C
	.word	0x004921E0
	.word	0x680A4441
	.word	0x44400090
	.word	0x2A006AC3
	.word	0x1E50D001
	.word	0x20DA6008
	.word	0x44400080
	.word	0x68016800
	.word	0xE01031A0
	.word	0x004921E0
	.word	0x680A4441
	.word	0x44400090
	.word	0x2A006AC3
	.word	0x1E50D001
	.word	0x20DA6008
	.word	0x44400080
	.word	0x68016800
	.word	0x680A31AC
	.word	0xF7F31C19
	.word	0xE169FDB7
	.word	0x36304646
	.word	0x006D25E0
	.word	0x68294445
	.word	0x38040088
	.word	0x68031830
	.word	0xD0012900
	.word	0x60281E48
	.word	0x00886829
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x682C6028
	.word	0x380400A0
	.word	0x68011830
	.word	0xD0012C00
	.word	0x60281E60
	.word	0x00A0682C
	.word	0x18303804
	.word	0x46816800
	.word	0xD0012C00
	.word	0x60281E60
	.word	0x00A0682C
	.word	0x18303804
	.word	0x2C006807
	.word	0x1E60D001
	.word	0x20DA6028
	.word	0x44400080
	.word	0x682C6805
	.word	0xAE0834B4
	.word	0xF72A1C30
	.word	0x6824FCFB
	.word	0x1C391C28
	.word	0x1C33464A
	.word	0xFD76F7F3
	.word	0x4646E124
	.word	0x25E03630
	.word	0x4445006D
	.word	0x00886829
	.word	0x18303804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x68296028
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60281E48
	.word	0x00A0682C
	.word	0x18303804
	.word	0x2C006806
	.word	0x1E60D001
	.word	0x20DA6028
	.word	0x44400080
	.word	0x68016800
	.word	0x680C31B8
	.size func_080DDA50, .-func_080DDA50

@ ============================================================
@ sub_080DF63C   stan 0x080DFE84   ours 0x080DF638 (rom 0x0DF638)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080DF63C
	.type sub_080DF63C, %function
sub_080DF63C:
	adds	r1, r6, #0
	bl	sub_080D30D4
	b	.L080DF834
	.word	0x35304645
	.word	0x006424E0
	.word	0x68224444
	.word	0x38040090
	.word	0x68011828
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x00906822
	.word	0x18283804
	.word	0x2A006807
	.word	0x1E50D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68061828
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x00AD25DA
	.word	0x68284445
	.word	0x31626802
	.word	0xF7F36C12
	.word	0x1C04FD1D
	.word	0xD1002C00
	.word	0x6828E0CC
	.word	0x69496801
	.word	0xFD12F7F3
	.word	0x1C201C01
	.word	0x1C3B1C32
	.word	0xFAAEF740
	.word	0x23E0E0C0
	.word	0x4443005B
	.word	0x0090681A
	.word	0x6AC14440
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x31626802
	.word	0xF7F36C12
	.word	0x2800FCF9
	.word	0xE0A9D100
	.word	0x0089218D
	.word	0x23002200
	.word	0xFA90F740
	.word	0x21E0E0A2
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC44440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x6941FCDB
	.word	0x1C216C0A
	.word	0xFCD6F7F3
	.word	0x21E0E081
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC64440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x1C04FCC1
	.word	0xA8046965
	.word	0xF72E1C31
	.word	0xA804FA99
	.word	0xFAB2F72E
	.word	0x04091C01
	.word	0x6C6B0C09
	.word	0x22001C20
	.word	0xFCB2F7F3
	.word	0x21E0E05B
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC44440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x6942FC9B
	.word	0x0C090421
	.word	0x22016C53
	.word	0xFC96F7F3
	.word	0x21E0E03F
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC74440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x1C05FC7F
	.word	0xAC09696E
	.word	0x1C391C20
	.word	0xFBAAF72E
	.word	0xF72E1C20
	.word	0x1C01FBC1
	.word	0x0C090409
	.word	0x1C286C73
	.word	0xF7F32200
	.word	0xE018FC6F
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x6941FC63
	.word	0xE00A6CC9
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x6941FC57
	.word	0xF7F36C89
	.word	0x21D9FC51
	.word	0x44410089
	.word	0x6008200B
	.word	0xE0002001
.L080DF834:
	movs	r0, #0
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size sub_080DF63C, .-sub_080DF63C

@ ============================================================
@ func_080DF84C   stan 0x080E0094   ours 0x080DF848 (rom 0x0DF848)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080DF84C
	.type func_080DF84C, %function
func_080DF84C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xac
	str	r0, [sp, #0x7c]
	adds	r7, r1, #0
	adds	r6, r7, #4
	adds	r0, r6, #0
	bl	func_0800872C
	adds	r0, r6, #0
	bl	sub_08008920
	add	r2, sp, #0xc
	movs	r3, #0x82
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	adds	r0, r6, #0
	bl	sub_08008920
	add	r1, sp, #0xc
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r4, #0xe2
	lsls	r4, r4, #2
	adds	r5, r7, r4
	movs	r0, #0xde
	lsls	r0, r0, #2
	adds	r1, r7, r0
	str	r1, [sp, #0x38]
	mov	r2, sp
	adds	r2, #0x38
	str	r2, [sp, #0x80]
	ldr	r4, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r4, r0
	beq	.L080DF8D0
	cmp	r4, #0
	beq	.L080DF8A4
	str	r1, [r4]
.L080DF8A4:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	mov	sl, r6
	add	r3, sp, #0x44
	mov	r8, r3
	mov	r4, sp
	adds	r4, #0x50
	str	r4, [sp, #0x9c]
	mov	r5, sp
	adds	r5, #0x5c
	str	r5, [sp, #0xa0]
	adds	r0, r7, #0
	adds	r0, #0xc
	str	r0, [sp, #0x98]
	mov	r1, sp
	adds	r1, #0x10
	str	r1, [sp, #0x94]
	mov	r2, sp
	adds	r2, #0x68
	str	r2, [sp, #0xa4]
	b	.L080DF970
.L080DF8D0:
	mov	r8, r4
	movs	r0, #1
	str	r0, [sp, #0x40]
	ldr	r0, [r5]
	subs	r0, r4, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x3c]
	add	r1, sp, #0x40
	add	r0, sp, #0x3c
	cmp	r4, #1
	bhs	.L080DF8E8
	adds	r0, r1, #0
.L080DF8E8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DF906
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DF90A
	mov	r0, sb
	bl	func_080D3378
	b	.L080DF90A
.L080DF906:
	movs	r0, #0
	mov	sb, r0
.L080DF90A:
	adds	r6, r0, #0
	ldr	r1, [r5]
	cmp	r8, r1
	beq	.L080DF920
	mov	r3, r8
	subs	r4, r3, r1
	adds	r2, r4, #0
	bl	memmove
	adds	r0, r0, r4
	b	.L080DF922
.L080DF920:
	adds	r0, r6, #0
.L080DF922:
	adds	r4, r0, #0
	ldr	r1, [sp, #0x40]
	adds	r0, r7, #4
	mov	sl, r0
	ldr	r2, [r5]
	add	r3, sp, #0x44
	mov	r8, r3
	mov	r0, sp
	adds	r0, #0x50
	str	r0, [sp, #0x9c]
	mov	r3, sp
	adds	r3, #0x5c
	str	r3, [sp, #0xa0]
	adds	r0, r7, #0
	adds	r0, #0xc
	str	r0, [sp, #0x98]
	subs	r3, #0x4c
	str	r3, [sp, #0x94]
	mov	r0, sp
	adds	r0, #0x68
	str	r0, [sp, #0xa4]
	cmp	r1, #0
	beq	.L080DF95C
.L080DF950:
	ldr	r3, [sp, #0x80]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080DF950
.L080DF95C:
	cmp	r2, #0
	beq	.L080DF966
	adds	r0, r2, #0
	bl	free
.L080DF966:
	mov	r1, sb
	adds	r0, r1, r6
	str	r6, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080DF970:
	movs	r2, #0xe2
	lsls	r2, r2, #2
	adds	r5, r7, r2
	movs	r3, #0xdf
	lsls	r3, r3, #2
	adds	r1, r7, r3
	str	r1, [sp, #0x44]
	mov	r4, r8
	str	r4, [sp, #0x84]
	ldr	r4, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r4, r0
	beq	.L080DF998
	cmp	r4, #0
	beq	.L080DF990
	str	r1, [r4]
.L080DF990:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	b	.L080DFA16
.L080DF998:
	mov	r8, r4
	movs	r0, #1
	str	r0, [sp, #0x4c]
	ldr	r0, [r5]
	subs	r0, r4, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x48]
	add	r1, sp, #0x4c
	add	r0, sp, #0x48
	cmp	r4, #1
	bhs	.L080DF9B0
	adds	r0, r1, #0
.L080DF9B0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DF9CE
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DF9D2
	mov	r0, sb
	bl	func_080D3378
	b	.L080DF9D2
.L080DF9CE:
	movs	r0, #0
	mov	sb, r0
.L080DF9D2:
	adds	r6, r0, #0
	ldr	r1, [r5]
	cmp	r8, r1
	beq	.L080DF9EA
	mov	r0, r8
	subs	r4, r0, r1
	adds	r0, r6, #0
	adds	r2, r4, #0
	bl	memmove
	adds	r0, r0, r4
	b	.L080DF9EC
.L080DF9EA:
	adds	r0, r6, #0
.L080DF9EC:
	adds	r4, r0, #0
	ldr	r1, [sp, #0x4c]
	ldr	r2, [r5]
	cmp	r1, #0
	beq	.L080DFA02
.L080DF9F6:
	ldr	r3, [sp, #0x84]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080DF9F6
.L080DFA02:
	cmp	r2, #0
	beq	.L080DFA0C
	adds	r0, r2, #0
	bl	free
.L080DFA0C:
	mov	r1, sb
	adds	r0, r1, r6
	str	r6, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080DFA16:
	movs	r2, #0xe2
	lsls	r2, r2, #2
	adds	r5, r7, r2
	movs	r3, #0xe0
	lsls	r3, r3, #2
	adds	r1, r7, r3
	str	r1, [sp, #0x50]
	ldr	r4, [sp, #0x9c]
	str	r4, [sp, #0x88]
	ldr	r4, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r4, r0
	beq	.L080DFA3E
	cmp	r4, #0
	beq	.L080DFA36
	str	r1, [r4]
.L080DFA36:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	b	.L080DFABC
.L080DFA3E:
	mov	r8, r4
	movs	r0, #1
	str	r0, [sp, #0x58]
	ldr	r0, [r5]
	subs	r0, r4, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x54]
	add	r1, sp, #0x58
	add	r0, sp, #0x54
	cmp	r4, #1
	bhs	.L080DFA56
	adds	r0, r1, #0
.L080DFA56:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DFA74
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DFA78
	mov	r0, sb
	bl	func_080D3378
	b	.L080DFA78
.L080DFA74:
	movs	r0, #0
	mov	sb, r0
.L080DFA78:
	adds	r6, r0, #0
	ldr	r1, [r5]
	cmp	r8, r1
	beq	.L080DFA90
	mov	r0, r8
	subs	r4, r0, r1
	adds	r0, r6, #0
	adds	r2, r4, #0
	bl	memmove
	adds	r0, r0, r4
	b	.L080DFA92
.L080DFA90:
	adds	r0, r6, #0
.L080DFA92:
	adds	r4, r0, #0
	ldr	r1, [sp, #0x58]
	ldr	r2, [r5]
	cmp	r1, #0
	beq	.L080DFAA8
.L080DFA9C:
	ldr	r3, [sp, #0x88]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080DFA9C
.L080DFAA8:
	cmp	r2, #0
	beq	.L080DFAB2
	adds	r0, r2, #0
	bl	free
.L080DFAB2:
	mov	r1, sb
	adds	r0, r1, r6
	str	r6, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080DFABC:
	movs	r2, #0xe2
	lsls	r2, r2, #2
	adds	r5, r7, r2
	movs	r3, #0xe1
	lsls	r3, r3, #2
	adds	r1, r7, r3
	str	r1, [sp, #0x5c]
	ldr	r4, [sp, #0xa0]
	str	r4, [sp, #0x8c]
	ldr	r4, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r4, r0
	beq	.L080DFAE4
	cmp	r4, #0
	beq	.L080DFADC
	str	r1, [r4]
.L080DFADC:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	b	.L080DFB62
.L080DFAE4:
	mov	r8, r4
	movs	r0, #1
	str	r0, [sp, #0x64]
	ldr	r0, [r5]
	subs	r0, r4, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x60]
	add	r1, sp, #0x64
	add	r0, sp, #0x60
	cmp	r4, #1
	bhs	.L080DFAFC
	adds	r0, r1, #0
.L080DFAFC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DFB1A
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DFB1E
	mov	r0, sb
	bl	func_080D3378
	b	.L080DFB1E
.L080DFB1A:
	movs	r0, #0
	mov	sb, r0
.L080DFB1E:
	adds	r6, r0, #0
	ldr	r1, [r5]
	cmp	r8, r1
	beq	.L080DFB36
	mov	r0, r8
	subs	r4, r0, r1
	adds	r0, r6, #0
	adds	r2, r4, #0
	bl	memmove
	adds	r0, r0, r4
	b	.L080DFB38
.L080DFB36:
	adds	r0, r6, #0
.L080DFB38:
	adds	r4, r0, #0
	ldr	r1, [sp, #0x64]
	ldr	r2, [r5]
	cmp	r1, #0
	beq	.L080DFB4E
.L080DFB42:
	ldr	r3, [sp, #0x8c]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080DFB42
.L080DFB4E:
	cmp	r2, #0
	beq	.L080DFB58
	adds	r0, r2, #0
	bl	free
.L080DFB58:
	mov	r1, sb
	adds	r0, r1, r6
	str	r6, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080DFB62:
	ldr	r2, [pc, #0x17c]
	ldr	r1, [pc, #0x17c]
	movs	r3, #0xd8
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	lsls	r0, r0, #1
	adds	r0, r0, r1
	ldrh	r0, [r0]
	lsls	r0, r0, #2
	adds	r0, r0, r2
	ldr	r1, [r0]
	ldr	r0, [sp, #0x98]
	bl	sub_0803EB60
	movs	r4, #0xd9
	lsls	r4, r4, #2
	adds	r0, r7, r4
	movs	r4, #0
	str	r4, [r0]
	movs	r0, #0xda
	lsls	r0, r0, #2
	adds	r5, r7, r0
	ldr	r0, [sp, #0x94]
	bl	func_080AD15C
	ldr	r0, [sp, #0x10]
	ldr	r1, [sp, #0x94]
	str	r1, [sp, #0x68]
	ldr	r2, [sp, #0xa4]
	str	r0, [r2, #4]
	str	r4, [r1]
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080DFBBA
	cmp	r1, #0
	beq	.L080DFBBA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DFBBA:
	str	r4, [r5]
	ldr	r1, [sp, #0x10]
	cmp	r1, #0
	beq	.L080DFBCE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080DFBCE:
	movs	r0, #4
	bl	sub_080005D4
	adds	r4, r0, #0
	mov	r0, sl
	bl	sub_08008920
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_08009308
	movs	r3, #0xdc
	lsls	r3, r3, #2
	adds	r5, r7, r3
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080DFBFC
	cmp	r0, #0
	beq	.L080DFBFC
	movs	r1, #3
	bl	func_0800932C
.L080DFBFC:
	str	r4, [r5]
.L080DFBFE:
	mov	r0, sl
	bl	func_080088C0
	mov	r0, sl
	bl	sub_080088E4
	ldrh	r0, [r0, #8]
	movs	r1, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DFC60
	movs	r4, #0xdc
	lsls	r4, r4, #2
	adds	r5, r7, r4
	ldr	r0, [r5]
	bl	func_080094AC
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	blt	.L080DFC60
	movs	r0, #0xdb
	lsls	r0, r0, #2
	adds	r4, r7, r0
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080DFC4A
	bl	sub_08050AC0
	cmp	r0, #1
	beq	.L080DFC60
	ldr	r0, [r4]
	bl	sub_08050AC0
	cmp	r0, #2
	beq	.L080DFC60
.L080DFC4A:
	ldr	r0, [r5]
	ldr	r1, [pc, #0x98]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	movs	r2, #0xd9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	movs	r0, #1
	str	r0, [r1]
.L080DFC60:
	movs	r3, #0xdb
	lsls	r3, r3, #2
	adds	r4, r7, r3
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080DFCC6
	mov	r0, sl
	bl	sub_080088E4
	ldrh	r2, [r0, #8]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r2
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r1, [pc, #0x6c]
	ands	r1, r2
	orrs	r1, r0
	ldr	r4, [r4]
	mov	sb, r4
	add	r5, sp, #0x14
	adds	r0, r5, #0
	bl	func_080091F0
	mov	r0, sl
	bl	sub_08008928
	mov	r8, r0
	mov	r0, sl
	bl	sub_08008920
	adds	r6, r0, #0
	mov	r0, sl
	bl	sub_08008948
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_08008954
	movs	r2, #0xe0
	lsls	r2, r2, #2
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	adds	r1, r5, #0
	mov	r2, r8
	adds	r3, r6, #0
	bl	func_08050AC8
.L080DFCC6:
	movs	r6, #0
	movs	r3, #0xd9
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r0, #0xb
	bls	.L080DFCD6
	b	.L080DFEFE
.L080DFCD6:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080F8230
	.word	0x080F120A
	.word	0x00000889
	.word	0xFFFFFF00
	.word	0x080DFCF4
	.word	0x080DFD24
	.word	0x080DFD4E
	.word	0x080DFD7C
	.word	0x080DFD92
	.word	0x080DFDC2
	.word	0x080DFE02
	.word	0x080DFE60
	.word	0x080DFDDE
	.word	0x080DFE82
	.word	0x080DFE94
	.word	0x080DFEB2
	.word	0x080DFED4
	.word	0x24D62601
	.word	0x193800A4
	.word	0x68C16800
	.word	0xF7F39826
	.word	0x1C02F9C9
	.word	0xD0002A00
	.word	0x25D7E0DF
	.word	0x197800AD
	.word	0x60026801
	.word	0x6001981F
	.word	0x2601E1A2
	.word	0x008921DC
	.word	0x68001878
	.word	0xFBA8F729
	.word	0x14000400
	.word	0x43014241
	.word	0x2A000FCA
	.word	0xE0C8D000
	.word	0x009B23D7
	.word	0x680118F8
	.word	0x9C1F6002
	.word	0xE18B6021
	.word	0x25DB2601
	.word	0x197800AD
	.word	0xF7706800
	.word	0x2803FE9B
	.word	0xE0B6D000
	.word	0x2601E09A
	.word	0x008921DB
	.word	0x6820187C
	.word	0xFE90F770
	.word	0xD0002800
	.word	0x2500E0AB
	.word	0x42856820
	.word	0x2800D004
	.word	0x2103D002
	.word	0xFE70F770
	.word	0x22D96025
	.word	0x18B90092
	.word	0x2601E085
	.word	0x009B23DB
	.word	0x680018F8
	.word	0xFE78F770
	.word	0xD0002803
	.word	0x24D9E093
	.word	0x193900A4
	.word	0x2601E077
	.word	0x00AD25DB
	.word	0x6820197C
	.word	0xFE6AF770
	.word	0xD1002806
	.word	0x6820E085
	.word	0xFEC2F770
	.word	0x1C381C01
	.word	0xF9C2F000
	.word	0x21DCE062
	.word	0x18780089
	.word	0xF7296800
	.word	0x0400FB4F
	.word	0x42411400
	.word	0x0FCC4301
	.word	0xD1702C00
	.word	0x009222E8
	.word	0x200118B9
	.word	0x46507008
	.word	0xFD7AF728
	.word	0x490A8802
	.word	0x80014011
	.word	0xF7284650
	.word	0x3050FD73
	.word	0x49078802
	.word	0x80014011
	.word	0xF7284650
	.word	0x304CFD6B
	.word	0x23D98004
	.word	0x18F8009B
	.word	0xE0526004
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x00A424DC
	.word	0x68001938
	.word	0xFB20F729
	.word	0x14000400
	.word	0x43014241
	.word	0x29000FC9
	.word	0x25D9D141
	.word	0x197800AD
	.word	0x20E6E03C
	.word	0x18390080
	.word	0x38018808
	.word	0x04008008
	.word	0xE02E0C01
	.word	0x009B23E7
	.word	0x682018FC
	.word	0xF932F752
	.word	0x28000600
	.word	0x2100D02B
	.word	0x24D96021
	.word	0x193800A4
	.word	0x25DAE024
	.word	0x197800AD
	.word	0x68016800
	.word	0xF7F36A89
	.word	0x0600F903
	.word	0xD01A2800
	.word	0x008020D9
	.word	0x20001839
	.word	0xE0146008
	.word	0x008921DA
	.word	0x68001878
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x6941F8F3
	.word	0xF7F36BC9
	.word	0x0600F8ED
	.word	0x29000E01
	.word	0x22D9D103
	.word	0x18B80092
	.byte	0x01
	.byte	0x60
.L080DFEFE:
	cmp	r6, #0
	bne	.L080DFF1C
	mov	r0, sl
	bl	sub_080088E4
	add	r1, sp, #0x70
	str	r0, [sp, #0x70]
	movs	r3, #0xda
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0xc]
	bl	sub_080D30CC
.L080DFF1C:
	movs	r4, #0xe8
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080DFF2A
	b	.L080E0048
.L080DFF2A:
	mov	r0, sl
	bl	sub_08008918
	adds	r2, r0, #0
	ldr	r5, [pc, #0x40]
	adds	r0, r7, r5
	ldrb	r0, [r0]
	ldr	r1, [pc, #0x3c]
	cmp	r0, #0
	beq	.L080DFF40
	movs	r1, #0
.L080DFF40:
	adds	r6, r2, #0
	add	r0, sp, #0xc
	movs	r2, #0xa0
	lsls	r2, r2, #0x13
	movs	r3, #2
	bl	func_08008F68
	mov	r0, sp
	adds	r0, #0xc
	str	r0, [sp, #0x90]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080DFF7C
	cmp	r1, #0
	beq	.L080DFF6C
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DFF6C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080E0080
	.word	0x000003A1
	.word	0x0000FFFF
.L080DFF7C:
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
	bhs	.L080DFF94
	adds	r0, r1, #0
.L080DFF94:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DFFB2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DFFB6
	mov	r0, sb
	bl	func_080D3378
	b	.L080DFFB6
.L080DFFB2:
	movs	r0, #0
	mov	sb, r0
.L080DFFB6:
	adds	r5, r0, #0
	str	r5, [sp, #0xa8]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L080DFFDE
.L080DFFC2:
	mov	r5, ip
	cmp	r5, #0
	beq	.L080DFFD4
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DFFD4:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080DFFC2
.L080DFFDE:
	mov	r5, ip
	ldr	r0, [sp, #0x78]
	cmp	r0, #1
	bne	.L080DFFFA
	cmp	r5, #0
	beq	.L080DFFF6
	adds	r0, r5, #0
	ldr	r1, [sp, #0x90]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DFFF6:
	adds	r5, #0x10
	b	.L080E0022
.L080DFFFA:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080E0020
.L080E0002:
	cmp	r2, #0
	beq	.L080E0012
	adds	r0, r2, #0
	ldr	r1, [sp, #0x90]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080E0012:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080E0002
.L080E0020:
	adds	r5, r2, #0
.L080E0022:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080E0032
.L080E002C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080E002C
.L080E0032:
	cmp	r0, #0
	beq	.L080E003A
	bl	free
.L080E003A:
	ldr	r0, [sp, #0xa8]
	add	r0, sb
	ldr	r1, [sp, #0xa8]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
	b	.L080E0080
.L080E0048:
	mov	r0, sl
	bl	sub_08008918
	adds	r6, r0, #0
	mov	r0, sl
	bl	sub_08008920
	adds	r5, r0, #0
	mov	r0, sl
	bl	sub_08008928
	adds	r4, r0, #0
	mov	r0, sl
	bl	sub_08008948
	str	r6, [sp, #0xc]
	str	r5, [sp, #0x10]
	str	r4, [sp, #0x14]
	str	r0, [sp, #0x18]
	movs	r2, #0xda
	lsls	r2, r2, #2
	adds	r0, r7, r2
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x10]
	add	r1, sp, #0xc
	bl	sub_080D30CC
.L080E0080:
	movs	r3, #0xdc
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	bl	func_080093B4
	mov	r0, sl
	bl	func_080087D0
	b	.L080DFBFE
	.word	0xB02B981F
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC02BCF0
	.word	0x00004708
	.size func_080DF84C, .-func_080DF84C

@ ============================================================
@ func_080E00C0   stan 0x080E0908   ours 0x080E00A8 (rom 0x0E00A8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E00C0
	.type func_080E00C0, %function
func_080E00C0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x94]
	str	r0, [r4, #8]
	movs	r0, #0xd6
	lsls	r0, r0, #2
	adds	r1, r4, r0
	ldr	r0, [pc, #0x8c]
	str	r0, [r1]
	ldr	r0, [pc, #0x8c]
	str	r0, [r4]
	movs	r1, #0xe2
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E00D0
	bl	free
.L080E00D0:
	movs	r1, #0xdc
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E00E2
	movs	r1, #3
	bl	func_0800932C
.L080E00E2:
	movs	r1, #0xdb
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E00F4
	movs	r1, #3
	bl	func_08050A98
.L080E00F4:
	movs	r1, #0xda
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E010C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E010C:
	movs	r1, #0xd7
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E0124
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E0124:
	adds	r0, r4, #0
	adds	r0, #0xc
	movs	r1, #0
	bl	sub_0803EB3C
	adds	r0, r4, #4
	movs	r1, #0
	bl	func_080086C4
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6B48
	.word	0x080E6B54
	.word	0x080E6B68
	.word	0xF720B500
	.word	0xBC01FB4B
	.word	0x00004700
	.size func_080E00C0, .-func_080E00C0

@ ============================================================
@ func_080E0174   stan 0x080E09BC   ours 0x080E015C (rom 0x0E015C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0174
	.type func_080E0174, %function
func_080E0174:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080E0174
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E0174:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080E0174, .-func_080E0174

@ ============================================================
@ func_080E019C   stan 0x080E09E4   ours 0x080E0184 (rom 0x0E0184)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E019C
	.type func_080E019C, %function
func_080E019C:
	push	{r4, lr}
	adds	r4, r1, #0
	adds	r1, r0, #0
	adds	r1, #0x30
	movs	r2, #0xe0
	lsls	r2, r2, #1
	adds	r3, r0, r2
	ldr	r2, [r3]
	cmp	r2, #0x63
	bhi	.L080E01A2
	lsls	r0, r2, #2
	adds	r0, r1, r0
	str	r4, [r0]
	adds	r0, r2, #1
	str	r0, [r3]
.L080E01A2:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080E019C, .-func_080E019C

@ ============================================================
@ func_080E01C0   stan 0x080E0A08   ours 0x080E01A8 (rom 0x0E01A8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E01C0
	.type func_080E01C0, %function
func_080E01C0:
	push	{r4, r5, lr}
	adds	r2, r0, #0
	ldr	r4, [r2, #0xc]
	ldr	r3, [r2, #0x10]
	ldrb	r0, [r2, #0x15]
	cmp	r0, #0
	beq	.L080E0208
	ldrb	r0, [r2, #0x14]
	lsls	r0, r0, #5
	adds	r5, r3, r0
	ldrb	r0, [r2, #0x16]
	movs	r1, #1
	eors	r0, r1
	strb	r0, [r2, #0x16]
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x3c]
	lsls	r2, r0
	mvns	r1, r2
.L080E01CC:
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
	cmp	r3, r5
	bne	.L080E01CC
	movs	r0, #1
	b	.L080E0216
	.word	0x0F0F0F0F
.L080E0208:
	ldrb	r2, [r2, #0x14]
	lsls	r2, r2, #3
	adds	r0, r4, #0
	adds	r1, r3, #0
	bl	sub_080D2F04
	movs	r0, #0
.L080E0216:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xF729B500
	.word	0xBC01FB49
	.word	0x00004700
	.size func_080E01C0, .-func_080E01C0

@ ============================================================
@ sub_080E0228   no stan match   ours 0x080E0228 (rom 0x0E0228)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E0228
	.type sub_080E0228, %function
sub_080E0228:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size sub_080E0228, .-sub_080E0228

@ ============================================================
@ func_080E024C   stan 0x080E0A94   ours 0x080E0234 (rom 0x0E0234)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E024C
	.type func_080E024C, %function
func_080E024C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r7, r0, #0
	ldr	r1, [pc, #0x18c]
	bl	func_0805E410
	adds	r4, r7, #0
	adds	r4, #0x30
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	adds	r0, r7, #0
	adds	r0, #0x38
	movs	r4, #0
	str	r4, [r7, #0x38]
	str	r4, [r0, #4]
	ldr	r6, [pc, #0x16c]
	str	r6, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	movs	r0, #0x34
	bl	sub_080005D4
	adds	r5, r0, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r5, #4]
	adds	r0, r5, #0
	adds	r0, #8
	str	r4, [r5, #8]
	str	r4, [r0, #4]
	str	r6, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	adds	r0, #0x18
	adds	r1, r7, #0
	movs	r2, #7
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r5, [r7, #0x50]
	adds	r1, r7, #0
	adds	r1, #0x54
	movs	r0, #6
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080E02AC:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080E02AC
	movs	r0, #0x70
	adds	r0, r0, r7
	mov	r8, r0
	movs	r2, #0xdd
	lsls	r2, r2, #2
	adds	r4, r7, r2
	movs	r5, #2
	movs	r0, #0
	mov	sb, r0
	movs	r6, #1
	rsbs	r6, r6, #0
.L080E02CA:
	adds	r0, r4, #0
	bl	func_0800787C
	mov	r2, sb
	str	r2, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	cmp	r5, r6
	bne	.L080E02CA
	movs	r0, #0xc7
	lsls	r0, r0, #2
	add	r0, r8
	movs	r2, #5
	movs	r1, #0
	ldr	r4, [pc, #0xe8]
	movs	r3, #1
	rsbs	r3, r3, #0
.L080E02EC:
	str	r1, [r0]
	str	r1, [r0, #4]
	str	r4, [r0, #8]
	str	r1, [r0, #0xc]
	str	r1, [r0, #0x10]
	str	r1, [r0, #0x14]
	adds	r0, #0x18
	subs	r2, #1
	cmp	r2, r3
	bne	.L080E02EC
	movs	r6, #0
	movs	r5, #0xc2
	lsls	r5, r5, #2
	add	r5, r8
.L080E0308:
	lsls	r4, r6, #3
	add	r4, r8
	movs	r0, #0xc1
	lsls	r0, r0, #2
	adds	r4, r4, r0
	ldr	r1, [r5]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r5]
	adds	r5, #8
	adds	r6, #1
	cmp	r6, #2
	bls	.L080E0308
	movs	r2, #0
	mov	r8, r2
	movs	r6, #0
	movs	r0, #0x54
	adds	r0, r0, r7
	mov	sb, r0
.L080E0338:
	movs	r0, #0x34
	bl	sub_080005D4
	adds	r4, r0, #0
	ldr	r1, [pc, #0x90]
	mov	r2, r8
	lsls	r0, r2, #2
	adds	r0, r0, r1
	ldr	r5, [r0]
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	adds	r1, r4, #0
	adds	r1, #8
	str	r6, [r4, #8]
	str	r6, [r1, #4]
	ldr	r0, [pc, #0x6c]
	str	r0, [r1, #8]
	str	r6, [r1, #0xc]
	str	r6, [r1, #0x10]
	str	r6, [r1, #0x14]
	adds	r0, r4, #0
	adds	r0, #0x20
	adds	r1, r7, #0
	adds	r2, r5, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	mov	r0, sb
	ldr	r5, [r0]
	cmp	r4, r5
	beq	.L080E03A8
	cmp	r5, #0
	beq	.L080E03A8
	adds	r0, r5, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080098B4
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r0, r5, #0
	bl	sub_08000608
.L080E03A8:
	mov	r2, sb
	adds	r2, #4
	mov	sb, r2
	subs	r2, #4
	stm	r2!, {r4}
	movs	r0, #1
	add	r8, r0
	mov	r2, r8
	cmp	r2, #6
	bls	.L080E0338
	adds	r0, r7, #0
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x084A4910
	.word	0x080E6C10
	.word	0x080F1228
	.size func_080E024C, .-func_080E024C

@ ============================================================
@ func_080E03F0   stan 0x080E0C38   ours 0x080E03D8 (rom 0x0E03D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E03F0
	.type func_080E03F0, %function
func_080E03F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r6, r0, #0
	str	r1, [sp]
	movs	r0, #0x70
	adds	r0, r0, r6
	mov	r8, r0
	movs	r1, #0xe3
	lsls	r1, r1, #2
	adds	r0, r6, r1
	cmp	r0, #0
	beq	.L080E0418
	adds	r1, #0x90
	adds	r4, r6, r1
	cmp	r0, r4
	beq	.L080E0418
	movs	r0, #0xe3
	lsls	r0, r0, #2
	adds	r5, r6, r0
.L080E0406:
	subs	r4, #0x18
	ldr	r0, [r4, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r4, #0
	movs	r1, #0
	bl	sub_080D30CC
	cmp	r5, r4
	bne	.L080E0406
.L080E0418:
	movs	r5, #0xc1
	lsls	r5, r5, #2
	add	r5, r8
	adds	r7, r6, #0
	adds	r7, #0x54
	movs	r1, #0x38
	adds	r1, r1, r6
	mov	sl, r1
	movs	r0, #0x30
	adds	r0, r0, r6
	mov	sb, r0
	cmp	r5, #0
	beq	.L080E0452
	movs	r4, #0xc7
	lsls	r4, r4, #2
	add	r4, r8
	cmp	r5, r4
	beq	.L080E0452
.L080E043C:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	cmp	r5, r4
	bne	.L080E043C
.L080E0452:
	cmp	r7, #0
	beq	.L080E0488
	adds	r5, r6, #0
	adds	r5, #0x70
.L080E045A:
	cmp	r7, r5
	beq	.L080E0488
	subs	r5, #4
	ldr	r4, [r5]
	cmp	r4, #0
	beq	.L080E045A
	adds	r0, r4, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080098B4
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r0, r4, #0
	bl	sub_08000608
	b	.L080E045A
.L080E0488:
	ldr	r4, [r6, #0x50]
	cmp	r4, #0
	beq	.L080E04AE
	adds	r0, r4, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080098B4
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r0, r4, #0
	bl	sub_08000608
.L080E04AE:
	mov	r0, sl
	movs	r1, #2
	bl	func_080098B4
	mov	r0, sb
	ldr	r1, [r0, #4]
	bl	func_080073E8
	mov	r0, sb
	movs	r1, #2
	bl	sub_0800718C
	ldr	r0, [pc, #0x24]
	str	r0, [r6]
	movs	r0, #1
	ldr	r1, [sp]
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E04DA
	adds	r0, r6, #0
	bl	sub_08000608
.L080E04DA:
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080E03F0, .-func_080E03F0

@ ============================================================
@ func_080E0508   stan 0x080E0D50   ours 0x080E04F0 (rom 0x0E04F0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0508
	.type func_080E0508, %function
func_080E0508:
	push	{lr}
	ldr	r3, [r0, #0xc]
	ldr	r1, [r0, #0x10]
	ldr	r2, [r0, #0x14]
	adds	r0, r3, #0
	bl	func_08008E6C
	movs	r0, #0
	pop	{r1}
	bx	r1
	.word	0xF729B500
	.word	0xBC01F9D5
	.word	0x00004700
	.size func_080E0508, .-func_080E0508

@ ============================================================
@ func_080E0528   stan 0x080E0D70   ours 0x080E0510 (rom 0x0E0510)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0528
	.type func_080E0528, %function
func_080E0528:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r5, r1, #0
	movs	r1, #0xd0
	lsls	r1, r1, #2
	adds	r0, r6, r1
	movs	r1, #2
	bl	func_080098B4
	movs	r0, #0xce
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xc7
	lsls	r1, r1, #2
	adds	r0, r6, r1
	movs	r1, #2
	bl	func_080098B4
	movs	r0, #0xc5
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xbf
	lsls	r1, r1, #2
	adds	r0, r6, r1
	movs	r1, #2
	bl	func_080098B4
	movs	r0, #0xbd
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r1, #0xb6
	lsls	r1, r1, #2
	adds	r0, r6, r1
	movs	r1, #2
	bl	func_080098B4
	movs	r0, #0xb4
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xad
	lsls	r1, r1, #2
	adds	r0, r6, r1
	movs	r1, #2
	bl	func_080098B4
	movs	r0, #0xaa
	lsls	r0, r0, #2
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
	movs	r1, #2
	bl	func_080098B4
	movs	r0, #0xc2
	lsls	r0, r0, #1
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r0, r6, #0
	adds	r0, #0x68
	movs	r1, #2
	bl	func_080098B4
	adds	r4, r6, #0
	adds	r4, #0x60
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r0, [pc, #0x18]
	str	r0, [r6, #0x30]
	str	r0, [r6]
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080E0614
	adds	r0, r6, #0
	bl	sub_08000608
.L080E0614:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080E0528, .-func_080E0528

@ ============================================================
@ func_080E0638   stan 0x080E0E80   ours 0x080E0620 (rom 0x0E0620)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0638
	.type func_080E0638, %function
func_080E0638:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r7, r2, #0
	subs	r3, r1, r6
.L080E0628:
	cmp	r3, #0
	ble	.L080E064C
	asrs	r2, r3, #1
	adds	r5, r6, r2
	ldrb	r1, [r5]
	movs	r4, #0
	ldr	r0, [r7]
	cmp	r1, r0
	bhs	.L080E063C
	movs	r4, #1
.L080E063C:
	cmp	r4, #0
	beq	.L080E0648
	adds	r6, r5, #1
	subs	r0, r3, r2
	subs	r3, r0, #1
	b	.L080E0628
.L080E0648:
	adds	r3, r2, #0
	b	.L080E0628
.L080E064C:
	adds	r0, r6, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x1C05B570
	.word	0x10C91B49
	.word	0xDD122900
	.word	0x104B6816
	.word	0x182A00D8
	.word	0x68102400
	.word	0xDA0042B0
	.word	0x2C002401
	.word	0x1C15D004
	.word	0x1AC83508
	.word	0xE0001E41
	.word	0x29001C19
	.word	0x1C28DCED
	.word	0xBC02BC70
	.word	0x00004708
	.size func_080E0638, .-func_080E0638

@ ============================================================
@ sub_080E0690   no stan match   ours 0x080E0690 (rom 0x0E0690)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E0690
	.type sub_080E0690, %function
sub_080E0690:
	push	{lr}
	bl	sub_0803EB3C
	pop	{r0}
	bx	r0
	.size sub_080E0690, .-sub_080E0690

@ ============================================================
@ func_080E06B4   stan 0x080E0EFC   ours 0x080E069C (rom 0x0E069C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E06B4
	.type func_080E06B4, %function
func_080E06B4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #1
	ldr	r2, [pc, #0x40]
	movs	r1, #0xa
	cmp	r5, #0xa
	blo	.L080E06BC
	adds	r4, #1
.L080E06AC:
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r1, r0, #1
	cmp	r5, r1
	blo	.L080E06BC
	adds	r4, #1
	cmp	r1, r2
	bls	.L080E06AC
.L080E06BC:
	movs	r0, #0
	strb	r0, [r4]
.L080E06C0:
	subs	r4, #1
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	__udivsi3
	lsls	r1, r0, #2
	adds	r1, r1, r0
	lsls	r1, r1, #1
	subs	r1, r5, r1
	adds	r1, #0x30
	strb	r1, [r4]
	adds	r5, r0, #0
	cmp	r5, #0
	bne	.L080E06C0
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x19999999
	.size func_080E06B4, .-func_080E06B4

@ ============================================================
@ func_080E0700   stan 0x080E0F48   ours 0x080E06E8 (rom 0x0E06E8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0700
	.type func_080E0700, %function
func_080E0700:
	push	{r4, r5, lr}
	ldr	r5, [r0, #0xc]
	movs	r0, #0
	ldr	r1, [r5]
	cmp	r1, #0
	bne	.L080E06F6
	movs	r0, #1
.L080E06F6:
	cmp	r0, #0
	bne	.L080E0726
	adds	r4, r5, #4
	lsls	r1, r1, #4
	adds	r1, r4, r1
	adds	r0, r4, #0
	bl	func_0800909C
	ldr	r0, [r5]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r5, r0
	adds	r2, r0, #0
	adds	r1, r4, #0
	ldr	r3, [r5]
	cmp	r1, r2
	beq	.L080E071E
.L080E0718:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080E0718
.L080E071E:
	subs	r0, r0, r4
	asrs	r0, r0, #4
	subs	r0, r3, r0
	str	r0, [r5]
.L080E0726:
	movs	r0, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080E0700, .-func_080E0700

@ ============================================================
@ func_080E0748   stan 0x080E0F90   ours 0x080E0730 (rom 0x0E0730)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0748
	.type func_080E0748, %function
func_080E0748:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	ldr	r0, [r0, #0xc]
	mov	r8, r0
	movs	r1, #0
.L080E073E:
	movs	r7, #0
	lsls	r0, r1, #2
	adds	r1, #1
	mov	sb, r1
	mov	r1, r8
	adds	r6, r0, r1
	adds	r6, #8
.L080E074C:
	ldr	r0, [r6]
	lsls	r1, r7, #4
	adds	r5, r0, r1
	ldrb	r0, [r5, #0xc]
	cmp	r0, #0
	beq	.L080E0782
	adds	r2, r5, #4
	ldr	r1, [r2, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080E077E
	ldr	r4, [r5]
	adds	r4, #4
	adds	r0, r2, #0
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0x40]
	adds	r1, r1, r0
	adds	r0, r4, #0
	movs	r2, #0x40
	bl	sub_080D2F04
.L080E077E:
	movs	r0, #0
	strb	r0, [r5, #0xc]
.L080E0782:
	adds	r7, #1
	cmp	r7, #6
	ble	.L080E074C
	mov	r1, sb
	cmp	r1, #2
	ble	.L080E073E
	mov	r1, r8
	ldrb	r0, [r1, #0x19]
	cmp	r0, #0
	beq	.L080E079A
	movs	r0, #0
	strb	r0, [r1, #0x19]
.L080E079A:
	mov	r1, r8
	ldrb	r0, [r1, #0x1a]
	cmp	r0, #0
	beq	.L080E07A6
	movs	r0, #0
	strb	r0, [r1, #0x1a]
.L080E07A6:
	movs	r0, #0
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x06010000
	.word	0xF729B500
	.word	0xBC01F87B
	.word	0x00004700
	.size func_080E0748, .-func_080E0748

@ ============================================================
@ sub_080E07C4   no stan match   ours 0x080E07C4 (rom 0x0E07C4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E07C4
	.type sub_080E07C4, %function
sub_080E07C4:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size sub_080E07C4, .-sub_080E07C4

@ ============================================================
@ sub_080E07D0   no stan match   ours 0x080E07D0 (rom 0x0E07D0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E07D0
	.type sub_080E07D0, %function
sub_080E07D0:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size sub_080E07D0, .-sub_080E07D0

@ ============================================================
@ func_080E07F4   stan 0x080E103C   ours 0x080E07DC (rom 0x0E07DC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E07F4
	.type func_080E07F4, %function
func_080E07F4:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E07F2
	adds	r0, r2, #0
	bl	sub_08000608
.L080E07F2:
	pop	{r0}
	bx	r0
	.word	0x080E6D20
	.size func_080E07F4, .-func_080E07F4

@ ============================================================
@ func_080E0814   stan 0x080E105C   ours 0x080E07FC (rom 0x0E07FC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0814
	.type func_080E0814, %function
func_080E0814:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	mov	r8, r0
	mov	sl, r1
	adds	r0, #8
	cmp	r0, #0
	beq	.L080E0858
	mov	r7, r8
	adds	r7, #0x14
	cmp	r0, r7
	beq	.L080E0858
.L080E0818:
	subs	r7, #4
	ldr	r0, [r7]
	movs	r1, #8
	add	r1, r8
	mov	sb, r1
	cmp	r0, #0
	beq	.L080E0854
	adds	r6, r0, #0
	adds	r5, r6, #0
	adds	r5, #0x70
	cmp	r6, r5
	beq	.L080E084E
.L080E0830:
	subs	r5, #0x10
	adds	r4, r5, #4
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [r5]
	bl	sub_08000608
	cmp	r6, r5
	bne	.L080E0830
.L080E084E:
	adds	r0, r6, #0
	bl	sub_08000608
.L080E0854:
	cmp	sb, r7
	bne	.L080E0818
.L080E0858:
	ldr	r0, [pc, #0x20]
	mov	r1, r8
	str	r0, [r1]
	movs	r0, #1
	mov	r1, sl
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E086E
	mov	r0, r8
	bl	sub_08000608
.L080E086E:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E6D38
	.word	0xF729B500
	.word	0xBC01F817
	.word	0x00004700
	.word	0x47702001
	.word	0x47702000
	.word	0x47702000
	.size func_080E0814, .-func_080E0814

@ ============================================================
@ func_080E08B0   stan 0x080E10F8   ours 0x080E0898 (rom 0x0E0898)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E08B0
	.type func_080E08B0, %function
func_080E08B0:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E08AE
	adds	r0, r2, #0
	bl	sub_08000608
.L080E08AE:
	pop	{r0}
	bx	r0
	.word	0x080E6D20
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x00004770
	.size func_080E08B0, .-func_080E08B0

@ ============================================================
@ func_080E08E0   stan 0x080E1128   ours 0x080E08C8 (rom 0x0E08C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E08E0
	.type func_080E08E0, %function
func_080E08E0:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E08DE
	adds	r0, r2, #0
	bl	sub_08000608
.L080E08DE:
	pop	{r0}
	bx	r0
	.word	0x080E6D38
	.size func_080E08E0, .-func_080E08E0

@ ============================================================
@ func_080E0900   stan 0x080E1148   ours 0x080E08E8 (rom 0x0E08E8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0900
	.type func_080E0900, %function
func_080E0900:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r4, r5, #0
	adds	r4, #0xb0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0x10]
	str	r0, [r5, #0x10]
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080086C4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080E0900, .-func_080E0900

@ ============================================================
@ func_080E0944   stan 0x080E118C   ours 0x080E092C (rom 0x0E092C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0944
	.type func_080E0944, %function
func_080E0944:
	push	{r4, r5, r6, lr}
	sub	sp, #0x24
	adds	r6, r0, #0
	cmp	r2, #0xff
	bne	.L080E0974
	add	r4, sp, #0x20
	ldrh	r1, [r1, #4]
	adds	r0, r4, #0
	bl	sub_0800DF30
	adds	r0, r4, #0
	bl	sub_0800DF38
	adds	r5, r0, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E0954
	movs	r4, #0x1f
.L080E0954:
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r6]
	adds	r0, r6, #4
	mov	r1, sp
	bl	strcpy
	b	.L080E0982
.L080E0974:
	mov	r1, sp
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r6]
	adds	r0, r6, #4
	bl	strcpy
.L080E0982:
	adds	r0, r6, #0
	add	sp, #0x24
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E0944, .-func_080E0944

@ ============================================================
@ func_080E09A4   stan 0x080E11EC   ours 0x080E098C (rom 0x0E098C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E09A4
	.type func_080E09A4, %function
func_080E09A4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r6, r0, #0
	mov	sl, r1
	ldr	r0, [pc, #0x290]
	adds	r1, r6, r0
	ldr	r0, [pc, #0x290]
	str	r0, [r1]
	movs	r1, #0xa8
	lsls	r1, r1, #3
	adds	r5, r6, r1
	movs	r2, #0xa9
	lsls	r2, r2, #3
	adds	r0, r6, r2
	cmp	r0, #0
	beq	.L080E09D2
	adds	r1, #0x18
	adds	r4, r6, r1
	cmp	r0, r4
	beq	.L080E09D2
	adds	r7, r0, #0
.L080E09BC:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	cmp	r7, r4
	bne	.L080E09BC
.L080E09D2:
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xa0
	lsls	r2, r2, #3
	adds	r0, r6, r2
	movs	r1, #0xe0
	adds	r1, r1, r6
	mov	r8, r1
	adds	r7, r6, #0
	adds	r7, #0xb0
	movs	r2, #0x80
	adds	r2, r2, r6
	mov	sb, r2
	cmp	r0, #0
	beq	.L080E0A36
	movs	r1, #0xa8
	lsls	r1, r1, #3
	adds	r5, r6, r1
	cmp	r0, r5
	beq	.L080E0A36
.L080E0A06:
	subs	r5, #0x10
	adds	r4, r5, #0
	adds	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xa0
	lsls	r2, r2, #3
	adds	r0, r6, r2
	cmp	r0, r5
	bne	.L080E0A06
.L080E0A36:
	movs	r0, #0x9f
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r1, #0x9e
	lsls	r1, r1, #3
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0x9d
	lsls	r2, r2, #3
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0x9c
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r2, #0x9a
	lsls	r2, r2, #3
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0x99
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0x98
	lsls	r1, r1, #3
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r2, #0x97
	lsls	r2, r2, #3
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0x96
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r1, #0x95
	lsls	r1, r1, #3
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0x94
	lsls	r2, r2, #3
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0x93
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0x92
	lsls	r1, r1, #3
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r2, #0x91
	lsls	r2, r2, #3
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0x90
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r1, #0x8f
	lsls	r1, r1, #3
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0x8e
	lsls	r2, r2, #3
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0x8d
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xe8
	lsls	r2, r2, #1
	adds	r1, r6, r2
	ldr	r0, [pc, #0x54]
	str	r0, [r1]
	subs	r2, #0x30
	adds	r1, r6, r2
	str	r0, [r1]
	subs	r2, #0x30
	adds	r1, r6, r2
	str	r0, [r1]
	subs	r2, #0x30
	adds	r1, r6, r2
	str	r0, [r1]
	subs	r2, #0x30
	adds	r1, r6, r2
	str	r0, [r1]
	mov	r1, r8
	str	r0, [r1]
	str	r0, [r7]
	mov	r2, sb
	str	r0, [r2]
	str	r0, [r6, #0x50]
	str	r0, [r6, #0x20]
	ldr	r0, [r6, #0x10]
	cmp	r0, #0
	beq	.L080E0C14
	movs	r1, #3
	bl	func_08050A98
.L080E0C14:
	adds	r0, r6, #0
	mov	r1, sl
	bl	func_080086C4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000023A0
	.word	0x080E6B38
	.word	0x080E4E68
	.size func_080E09A4, .-func_080E09A4

@ ============================================================
@ func_080E0C50   stan 0x080E1498   ours 0x080E0C38 (rom 0x0E0C38)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0C50
	.type func_080E0C50, %function
func_080E0C50:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E0C4E
	adds	r0, r2, #0
	bl	sub_08000608
.L080E0C4E:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E0C50, .-func_080E0C50

@ ============================================================
@ func_080E0C70   stan 0x080E14B8   ours 0x080E0C58 (rom 0x0E0C58)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0C70
	.type func_080E0C70, %function
func_080E0C70:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x28
	adds	r7, r0, #0
	adds	r3, r1, #0
	adds	r0, r2, #0
	subs	r0, #0xfa
	cmp	r0, #5
	bhi	.L080E0D18
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080E0C78
	.word	0x080E0C90
	.word	0x080E0D28
	.word	0x080E0CC8
	.word	0x080E0CCC
	.word	0x080E0CD0
	.word	0x080E0CD4
	.word	0x46696958
	.word	0xF76D2200
	.word	0xAD02FE79
	.word	0xF7F24668
	.word	0x1C04FB47
	.word	0xD9002C1F
	.word	0x1C28241F
	.word	0x1C224669
	.word	0xFA4CF7F2
	.word	0x20001929
	.word	0x20017008
	.word	0x1D387038
	.word	0xF7F21C29
	.word	0xE046FB0D
	.word	0xE0046859
	.word	0xE0026899
	.word	0xE00068D9
	.word	0x29806919
	.word	0xAE02D026
	.word	0x1C0D200D
	.word	0x480C4345
	.word	0x1C28182D
	.word	0xFB22F7F2
	.word	0x2C1F1C04
	.word	0x241FD900
	.word	0x1C291C30
	.word	0xF7F21C22
	.word	0x1931FA27
	.word	0x70082000
	.word	0x70382001
	.word	0x1C311D38
	.word	0xFAE8F7F2
	.word	0x0000E021
	.word	0x080F9FD6
.L080E0D18:
	add	r1, sp, #8
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r7]
	adds	r0, r7, #4
	bl	strcpy
	b	.L080E0D56
	.word	0x1C28699D
	.word	0xFB00F7F2
	.word	0x2C1F1C04
	.word	0x241FD900
	.word	0x1C294668
	.word	0xF7F21C22
	.word	0x4668FA05
	.word	0x20001901
	.word	0x20017008
	.word	0x1D387038
	.word	0xF7F24669
	.byte	0xC5
	.byte	0xFA
.L080E0D56:
	adds	r0, r7, #0
	add	sp, #0x28
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E0C70, .-func_080E0C70

@ ============================================================
@ func_080E0D78   stan 0x080E15C0   ours 0x080E0D60 (rom 0x0E0D60)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0D78
	.type func_080E0D78, %function
func_080E0D78:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r7, r0, #0
	mov	r8, r1
	movs	r0, #0x8e
	lsls	r0, r0, #5
	adds	r1, r7, r0
	ldr	r0, [pc, #0x248]
	str	r0, [r1]
	movs	r1, #0xcb
	lsls	r1, r1, #3
	adds	r0, r7, r1
	cmp	r0, #0
	beq	.L080E0DCC
	movs	r2, #0xd7
	lsls	r2, r2, #3
	adds	r5, r7, r2
	cmp	r0, r5
	beq	.L080E0DCC
.L080E0D88:
	subs	r5, #0x18
	adds	r0, r5, #0
	adds	r0, #8
	cmp	r0, #0
	beq	.L080E0DB2
	adds	r4, r5, #0
	adds	r4, #0x18
	cmp	r0, r4
	beq	.L080E0DB2
	adds	r6, r0, #0
.L080E0D9C:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	cmp	r6, r4
	bne	.L080E0D9C
.L080E0DB2:
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xcb
	lsls	r1, r1, #3
	adds	r0, r7, r1
	cmp	r0, r5
	bne	.L080E0D88
.L080E0DCC:
	movs	r2, #0xca
	lsls	r2, r2, #3
	adds	r4, r7, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0xc9
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r1, #0xc8
	lsls	r1, r1, #3
	adds	r4, r7, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xc7
	lsls	r2, r2, #3
	adds	r4, r7, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xc6
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xc5
	lsls	r1, r1, #3
	adds	r4, r7, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xc4
	lsls	r2, r2, #3
	adds	r4, r7, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xc3
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r1, #0xc2
	lsls	r1, r1, #3
	adds	r4, r7, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xc1
	lsls	r2, r2, #3
	adds	r4, r7, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xc0
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xbf
	lsls	r1, r1, #3
	adds	r4, r7, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r2, #0xbe
	lsls	r2, r2, #3
	adds	r4, r7, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0xbd
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r1, #0xbc
	lsls	r1, r1, #3
	adds	r4, r7, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xbb
	lsls	r2, r2, #3
	adds	r4, r7, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xba
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xb9
	lsls	r1, r1, #3
	adds	r4, r7, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r2, #0xb8
	lsls	r2, r2, #3
	adds	r4, r7, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0xd0
	lsls	r0, r0, #1
	adds	r1, r7, r0
	ldr	r0, [pc, #0x48]
	str	r0, [r1]
	movs	r2, #0xb8
	lsls	r2, r2, #1
	adds	r1, r7, r2
	str	r0, [r1]
	subs	r2, #0x30
	adds	r1, r7, r2
	str	r0, [r1]
	subs	r2, #0x30
	adds	r1, r7, r2
	str	r0, [r1]
	adds	r1, r7, #0
	adds	r1, #0xe0
	str	r0, [r1]
	subs	r1, #0x30
	str	r0, [r1]
	subs	r1, #0x30
	str	r0, [r1]
	str	r0, [r7, #0x50]
	str	r0, [r7, #0x20]
	ldr	r0, [r7, #0x10]
	cmp	r0, #0
	beq	.L080E0FAA
	movs	r1, #3
	bl	func_08050A98
.L080E0FAA:
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_080086C4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.word	0x080E4E68
	.size func_080E0D78, .-func_080E0D78

@ ============================================================
@ func_080E0FDC   stan 0x080E1824   ours 0x080E0FC4 (rom 0x0E0FC4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0FDC
	.type func_080E0FDC, %function
func_080E0FDC:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E0FDA
	adds	r0, r2, #0
	bl	sub_08000608
.L080E0FDA:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E0FDC, .-func_080E0FDC

@ ============================================================
@ func_080E0FFC   stan 0x080E1844   ours 0x080E0FE4 (rom 0x0E0FE4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E0FFC
	.type func_080E0FFC, %function
func_080E0FFC:
	push	{r4, r5, r6, lr}
	sub	sp, #0x20
	adds	r6, r0, #0
	cmp	r2, #0xff
	bne	.L080E102C
	ldr	r0, [r1, #4]
	lsls	r1, r0, #2
	adds	r1, r1, r0
	lsls	r1, r1, #2
	ldr	r0, [pc, #0x30]
	adds	r5, r1, r0
	adds	r0, r5, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E1008
	movs	r4, #0x1f
.L080E1008:
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r6]
	adds	r0, r6, #4
	mov	r1, sp
	bl	strcpy
	b	.L080E103A
	.word	0x080FA898
.L080E102C:
	mov	r1, sp
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r6]
	adds	r0, r6, #4
	bl	strcpy
.L080E103A:
	adds	r0, r6, #0
	add	sp, #0x20
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E0FFC, .-func_080E0FFC

@ ============================================================
@ func_080E105C   stan 0x080E18A4   ours 0x080E1044 (rom 0x0E1044)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E105C
	.type func_080E105C, %function
func_080E105C:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0xac]
	adds	r1, r5, r0
	ldr	r0, [pc, #0xac]
	str	r0, [r1]
	movs	r0, #0xa2
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0x9e
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0x9a
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0x96
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0x8e
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0x28]
	str	r0, [r5, #0x50]
	str	r0, [r5, #0x20]
	ldr	r0, [r5, #0x10]
	cmp	r0, #0
	beq	.L080E10E8
	movs	r1, #3
	bl	func_08050A98
.L080E10E8:
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080086C4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00000AEC
	.word	0x080E6B38
	.word	0x080E4E68
	.size func_080E105C, .-func_080E105C

@ ============================================================
@ func_080E111C   stan 0x080E1964   ours 0x080E1104 (rom 0x0E1104)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E111C
	.type func_080E111C, %function
func_080E111C:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E111A
	adds	r0, r2, #0
	bl	sub_08000608
.L080E111A:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E111C, .-func_080E111C

@ ============================================================
@ func_080E113C   stan 0x080E1984   ours 0x080E1124 (rom 0x0E1124)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E113C
	.type func_080E113C, %function
func_080E113C:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E113A
	adds	r0, r2, #0
	bl	sub_08000608
.L080E113A:
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080E113C, .-func_080E113C

@ ============================================================
@ func_080E115C   stan 0x080E19A4   ours 0x080E1144 (rom 0x0E1144)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E115C
	.type func_080E115C, %function
func_080E115C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x20
	adds	r5, r0, #0
	cmp	r2, #0xff
	bne	.L080E117E
	ldr	r6, [r1, #4]
	adds	r0, r6, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E115E
	movs	r4, #0x1f
.L080E115E:
	mov	r0, sp
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r5]
	adds	r0, r5, #4
	mov	r1, sp
	bl	strcpy
	b	.L080E118C
.L080E117E:
	mov	r1, sp
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r5]
	adds	r0, r5, #4
	bl	strcpy
.L080E118C:
	adds	r0, r5, #0
	add	sp, #0x20
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E115C, .-func_080E115C

@ ============================================================
@ func_080E11B0   stan 0x080E19F8   ours 0x080E1198 (rom 0x0E1198)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E11B0
	.type func_080E11B0, %function
func_080E11B0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x20]
	adds	r1, r4, r0
	ldr	r0, [pc, #0x20]
	str	r0, [r1]
	ldr	r0, [r4, #0x10]
	cmp	r0, #0
	beq	.L080E11B2
	movs	r1, #3
	bl	func_08050A98
.L080E11B2:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080086C4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00006428
	.word	0x080E6B38
	.size func_080E11B0, .-func_080E11B0

@ ============================================================
@ func_080E11E0   stan 0x080E1A28   ours 0x080E11C8 (rom 0x0E11C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E11E0
	.type func_080E11E0, %function
func_080E11E0:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E11DE
	adds	r0, r2, #0
	bl	sub_08000608
.L080E11DE:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E11E0, .-func_080E11E0

@ ============================================================
@ func_080E1200   stan 0x080E1A48   ours 0x080E11E8 (rom 0x0E11E8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1200
	.type func_080E1200, %function
func_080E1200:
	push	{lr}
	bl	func_08076AE0
	movs	r0, #1
	pop	{r1}
	bx	r1
	.size func_080E1200, .-func_080E1200

@ ============================================================
@ func_080E120C   stan 0x080E1A54   ours 0x080E11F4 (rom 0x0E11F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E120C
	.type func_080E120C, %function
func_080E120C:
	push	{lr}
	ldr	r2, [pc, #0x10]
	adds	r3, r0, r2
	ldr	r2, [pc, #0x10]
	str	r2, [r3]
	bl	func_08076A44
	pop	{r0}
	bx	r0
	.word	0x000009C4
	.word	0x080E4E68
	.size func_080E120C, .-func_080E120C

@ ============================================================
@ func_080E1228   stan 0x080E1A70   ours 0x080E1210 (rom 0x0E1210)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1228
	.type func_080E1228, %function
func_080E1228:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x24
	adds	r7, r0, #0
	bl	func_08076AE0
	movs	r0, #0
	mov	r8, r0
	ldr	r1, [pc, #0x184]
	adds	r0, r7, r1
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	adds	r0, #0x30
	movs	r3, #0xb2
	lsls	r3, r3, #3
	adds	r1, r7, r3
	movs	r2, #0
	ldrsh	r1, [r1, r2]
	cmp	r0, r1
	bge	.L080E1254
	adds	r2, r1, #0
	ldr	r3, [pc, #0x168]
	adds	r1, r7, r3
.L080E1244:
	adds	r1, #0x10
	movs	r0, #1
	add	r8, r0
	movs	r3, #0
	ldrsh	r0, [r1, r3]
	adds	r0, #0x30
	cmp	r0, r2
	blt	.L080E1244
.L080E1254:
	ldr	r1, [pc, #0x158]
	adds	r0, r7, r1
	ldr	r0, [r0]
	movs	r2, #0x8e
	lsls	r2, r2, #5
	adds	r2, r7, r2
	str	r2, [sp, #0x20]
	cmp	r8, r0
	bhs	.L080E12E2
	adds	r3, r1, #0
	adds	r3, r3, r7
	mov	sl, r3
	movs	r0, #0xb2
	lsls	r0, r0, #3
	adds	r0, r0, r7
	mov	sb, r0
	mov	r1, r8
	lsls	r0, r1, #4
	ldr	r2, [pc, #0x130]
	adds	r0, r0, r2
	adds	r5, r0, r7
.L080E127E:
	movs	r3, #0
	ldrsh	r1, [r5, r3]
	mov	r2, sb
	movs	r3, #0
	ldrsh	r0, [r2, r3]
	adds	r0, #0xa0
	cmp	r1, r0
	bgt	.L080E12D4
	ldr	r0, [r7]
	bl	sub_08008928
	adds	r4, r0, #0
	movs	r0, #0
	ldrsh	r2, [r5, r0]
	mov	r1, sb
	movs	r3, #0
	ldrsh	r0, [r1, r3]
	subs	r2, r2, r0
	ldr	r1, [r5, #4]
	movs	r0, #2
	str	r0, [sp]
	movs	r0, #1
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	movs	r0, #0
	str	r0, [sp, #0xc]
	add	r6, sp, #0x10
	adds	r0, r6, #0
	movs	r3, #0x10
	bl	func_0804E8BC
	ldrb	r2, [r4]
	cmp	r2, #0x7f
	bhi	.L080E12D4
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r4, r1
	ldr	r0, [sp, #0x10]
	str	r0, [r1]
	ldrh	r0, [r6, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r4]
.L080E12D4:
	adds	r5, #0x10
	movs	r0, #1
	add	r8, r0
	mov	r1, sl
	ldr	r0, [r1]
	cmp	r8, r0
	blo	.L080E127E
.L080E12E2:
	movs	r2, #0
	mov	r8, r2
	ldr	r3, [sp, #0x20]
	movs	r1, #0
	ldrsh	r0, [r3, r1]
	adds	r0, #0x30
	movs	r2, #0xb2
	lsls	r2, r2, #3
	adds	r1, r7, r2
	movs	r3, #0
	ldrsh	r1, [r1, r3]
	cmp	r0, r1
	bge	.L080E1314
	adds	r2, r1, #0
	movs	r0, #0x8e
	lsls	r0, r0, #5
	adds	r1, r7, r0
.L080E1304:
	adds	r1, #0x10
	movs	r3, #1
	add	r8, r3
	movs	r3, #0
	ldrsh	r0, [r1, r3]
	adds	r0, #0x30
	cmp	r0, r2
	blt	.L080E1304
.L080E1314:
	ldr	r1, [pc, #0x9c]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r8, r0
	bhs	.L080E139A
	adds	r2, r1, #0
	adds	r2, r2, r7
	mov	sl, r2
	movs	r3, #0xb2
	lsls	r3, r3, #3
	adds	r3, r3, r7
	mov	sb, r3
	mov	r1, r8
	lsls	r0, r1, #4
	movs	r2, #0x8e
	lsls	r2, r2, #5
	adds	r0, r0, r2
	adds	r6, r0, r7
.L080E1338:
	movs	r3, #0
	ldrsh	r1, [r6, r3]
	mov	r2, sb
	movs	r3, #0
	ldrsh	r0, [r2, r3]
	adds	r0, #0xa0
	cmp	r1, r0
	bgt	.L080E138C
	ldr	r0, [r7]
	bl	sub_08008928
	adds	r4, r0, #0
	movs	r0, #0
	ldrsh	r2, [r6, r0]
	mov	r1, sb
	movs	r3, #0
	ldrsh	r0, [r1, r3]
	subs	r2, r2, r0
	ldr	r1, [r6, #4]
	movs	r0, #1
	str	r0, [sp]
	str	r0, [sp, #4]
	movs	r0, #0
	str	r0, [sp, #8]
	str	r0, [sp, #0xc]
	add	r5, sp, #0x18
	adds	r0, r5, #0
	movs	r3, #5
	bl	func_0804E8BC
	ldrb	r2, [r4]
	cmp	r2, #0x7f
	bhi	.L080E138C
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r4, r1
	ldr	r0, [sp, #0x18]
	str	r0, [r1]
	ldrh	r0, [r5, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r4]
.L080E138C:
	adds	r6, #0x10
	movs	r0, #1
	add	r8, r0
	mov	r1, sl
	ldr	r0, [r1]
	cmp	r8, r0
	blo	.L080E1338
.L080E139A:
	movs	r0, #1
	add	sp, #0x24
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000DEC
	.word	0x00000DE8
	.word	0x000011BC
	.size func_080E1228, .-func_080E1228

@ ============================================================
@ sub_080E13B8   no stan match   ours 0x080E13B8 (rom 0x0E13B8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E13B8
	.type sub_080E13B8, %function
sub_080E13B8:
	push	{r4, lr}
	adds	r2, r0, #0
	adds	r3, r1, #0
	ldr	r0, [pc, #0x44]
	adds	r1, r2, r0
	ldr	r0, [r1]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r1, r1, r0
	movs	r4, #0x8e
	lsls	r4, r4, #5
	adds	r0, r2, r4
	cmp	r0, r1
	beq	.L080E13DA
.L080E13D4:
	adds	r0, #0x10
	cmp	r0, r1
	bne	.L080E13D4
.L080E13DA:
	ldr	r0, [pc, #0x2c]
	adds	r1, r2, r0
	ldr	r0, [r1]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r1, r1, r0
	ldr	r4, [pc, #0x24]
	adds	r0, r2, r4
	cmp	r0, r1
	beq	.L080E13F4
.L080E13EE:
	adds	r0, #0x10
	cmp	r0, r1
	bne	.L080E13EE
.L080E13F4:
	adds	r0, r2, #0
	adds	r1, r3, #0
	bl	func_08076A44
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x000011BC
	.word	0x00000DE8
	.word	0x00000DEC
	.size sub_080E13B8, .-sub_080E13B8

@ ============================================================
@ func_080E1428   stan 0x080E1C70   ours 0x080E1410 (rom 0x0E1410)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1428
	.type func_080E1428, %function
func_080E1428:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	bl	func_08076AE0
	movs	r0, #0
	mov	r8, r0
	ldr	r1, [pc, #0xc4]
	adds	r0, r7, r1
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	adds	r0, #0x30
	movs	r3, #0xb2
	lsls	r3, r3, #3
	adds	r1, r7, r3
	movs	r2, #0
	ldrsh	r1, [r1, r2]
	cmp	r0, r1
	bge	.L080E1454
	adds	r2, r1, #0
	ldr	r3, [pc, #0xa8]
	adds	r1, r7, r3
.L080E1444:
	adds	r1, #0x10
	movs	r0, #1
	add	r8, r0
	movs	r3, #0
	ldrsh	r0, [r1, r3]
	adds	r0, #0x30
	cmp	r0, r2
	blt	.L080E1444
.L080E1454:
	ldr	r1, [pc, #0x98]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r8, r0
	bhs	.L080E14D8
	adds	r2, r1, #0
	adds	r2, r2, r7
	mov	sl, r2
	movs	r3, #0xb2
	lsls	r3, r3, #3
	adds	r3, r3, r7
	mov	sb, r3
	mov	r1, r8
	lsls	r0, r1, #4
	ldr	r2, [pc, #0x78]
	adds	r0, r0, r2
	adds	r5, r0, r7
.L080E1476:
	movs	r3, #0
	ldrsh	r1, [r5, r3]
	mov	r2, sb
	movs	r3, #0
	ldrsh	r0, [r2, r3]
	adds	r0, #0xa0
	cmp	r1, r0
	bgt	.L080E14CA
	ldr	r0, [r7]
	bl	sub_08008928
	adds	r4, r0, #0
	movs	r0, #0
	ldrsh	r2, [r5, r0]
	mov	r1, sb
	movs	r3, #0
	ldrsh	r0, [r1, r3]
	subs	r2, r2, r0
	ldr	r1, [r5, #4]
	movs	r0, #1
	str	r0, [sp]
	str	r0, [sp, #4]
	movs	r0, #0
	str	r0, [sp, #8]
	str	r0, [sp, #0xc]
	add	r6, sp, #0x10
	adds	r0, r6, #0
	movs	r3, #5
	bl	func_0804E8BC
	ldrb	r2, [r4]
	cmp	r2, #0x7f
	bhi	.L080E14CA
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r4, r1
	ldr	r0, [sp, #0x10]
	str	r0, [r1]
	ldrh	r0, [r6, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r4]
.L080E14CA:
	adds	r5, #0x10
	movs	r0, #1
	add	r8, r0
	mov	r1, sl
	ldr	r0, [r1]
	cmp	r8, r0
	blo	.L080E1476
.L080E14D8:
	movs	r0, #1
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00002168
	.word	0x00002164
	.size func_080E1428, .-func_080E1428

@ ============================================================
@ func_080E150C   stan 0x080E1D54   ours 0x080E14F4 (rom 0x0E14F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E150C
	.type func_080E150C, %function
func_080E150C:
	push	{r4, lr}
	adds	r2, r0, #0
	adds	r3, r1, #0
	ldr	r0, [pc, #0x28]
	adds	r1, r2, r0
	ldr	r0, [r1]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r1, r1, r0
	ldr	r4, [pc, #0x20]
	adds	r0, r2, r4
	cmp	r0, r1
	beq	.L080E1514
.L080E150E:
	adds	r0, #0x10
	cmp	r0, r1
	bne	.L080E150E
.L080E1514:
	adds	r0, r2, #0
	adds	r1, r3, #0
	bl	func_08076A44
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x00002164
	.word	0x00002168
	.size func_080E150C, .-func_080E150C

@ ============================================================
@ sub_080E152C   no stan match   ours 0x080E152C (rom 0x0E152C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E152C
	.type sub_080E152C, %function
sub_080E152C:
	push	{lr}
	bl	func_08076A44
	pop	{r0}
	bx	r0
	.size sub_080E152C, .-sub_080E152C

@ ============================================================
@ sub_080E1538   no stan match   ours 0x080E1538 (rom 0x0E1538)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E1538
	.type sub_080E1538, %function
sub_080E1538:
	push	{lr}
	bl	func_08076A44
	pop	{r0}
	bx	r0
	.size sub_080E1538, .-sub_080E1538

@ ============================================================
@ sub_080E1544   no stan match   ours 0x080E1544 (rom 0x0E1544)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E1544
	.type sub_080E1544, %function
sub_080E1544:
	push	{lr}
	bl	func_08076A44
	pop	{r0}
	bx	r0
	.size sub_080E1544, .-sub_080E1544

@ ============================================================
@ sub_080E1550   no stan match   ours 0x080E1550 (rom 0x0E1550)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E1550
	.type sub_080E1550, %function
sub_080E1550:
	push	{lr}
	bl	func_08076A44
	pop	{r0}
	bx	r0
	.size sub_080E1550, .-sub_080E1550

@ ============================================================
@ func_080E1574   stan 0x080E1DBC   ours 0x080E155C (rom 0x0E155C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1574
	.type func_080E1574, %function
func_080E1574:
	push	{lr}
	bl	func_08076AE0
	movs	r0, #1
	pop	{r1}
	bx	r1
	.word	0xF795B500
	.word	0xBC01FA6B
	.word	0x00004700
	.size func_080E1574, .-func_080E1574

@ ============================================================
@ func_080E158C   stan 0x080E1DD4   ours 0x080E1574 (rom 0x0E1574)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E158C
	.type func_080E158C, %function
func_080E158C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r1, r4, r0
	ldr	r0, [r1]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	movs	r2, #0x94
	lsls	r2, r2, #1
	adds	r0, r4, r2
	ldr	r2, [pc, #0x30]
	cmp	r0, r1
	beq	.L080E159A
.L080E1594:
	adds	r0, #8
	cmp	r0, r1
	bne	.L080E1594
.L080E159A:
	str	r2, [r4, #0xc]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080E15B2
	ldr	r2, [pc, #0x20]
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E15B2:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080086C4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.word	0x000005B4
	.size func_080E158C, .-func_080E158C

@ ============================================================
@ func_080E15E0   stan 0x080E1E28   ours 0x080E15C8 (rom 0x0E15C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E15E0
	.type func_080E15E0, %function
func_080E15E0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r5, r0, #0
	mov	sb, r1
	ldr	r1, [pc, #0x14c]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E15FE
	adds	r1, #0x50
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E15FE
	ldr	r0, [pc, #0x13c]
	adds	r6, r5, r0
.L080E15E8:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	cmp	r6, r4
	bne	.L080E15E8
.L080E15FE:
	ldr	r1, [pc, #0x128]
	adds	r0, r5, r1
	ldr	r1, [pc, #0x128]
	adds	r7, r5, r1
	ldr	r1, [pc, #0x128]
	adds	r1, r1, r5
	mov	r8, r1
	cmp	r0, #0
	beq	.L080E1632
	ldr	r1, [pc, #0x110]
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E1632
	ldr	r0, [pc, #0x10c]
	adds	r6, r5, r0
.L080E161C:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	cmp	r6, r4
	bne	.L080E161C
.L080E1632:
	ldr	r1, [pc, #0x100]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xed
	lsls	r0, r0, #6
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0xd8]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r0, [pc, #0xc8]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0xb8]
	adds	r2, r5, r1
	ldr	r1, [r2]
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r2, r0
	adds	r0, r7, #0
	cmp	r0, r2
	beq	.L080E16A0
.L080E169A:
	adds	r0, #0xc
	cmp	r0, r2
	bne	.L080E169A
.L080E16A0:
	ldr	r0, [pc, #0xa0]
	adds	r1, r5, r0
	ldr	r0, [r1]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r1, r1, r0
	mov	r0, r8
	cmp	r0, r1
	beq	.L080E16B8
.L080E16B2:
	adds	r0, #0x10
	cmp	r0, r1
	bne	.L080E16B2
.L080E16B8:
	movs	r1, #0x9a
	lsls	r1, r1, #1
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_08050A98
	ldr	r0, [pc, #0x80]
	str	r0, [r5, #0x54]
	str	r0, [r5, #0x24]
	ldr	r0, [r5, #0x1c]
	cmp	r0, #0
	beq	.L080E16FC
	adds	r4, r0, #0
	adds	r0, #0x28
	movs	r1, #2
	bl	func_08075A48
	adds	r0, r4, #0
	adds	r0, #0x18
	ldr	r2, [r0, #4]
	ldr	r1, [r4, #0x18]
	cmp	r1, r2
	beq	.L080E16EC
.L080E16E6:
	adds	r1, #0x40
	cmp	r1, r2
	bne	.L080E16E6
.L080E16EC:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E16F6
	bl	free
.L080E16F6:
	adds	r0, r4, #0
	bl	sub_08000608
.L080E16FC:
	ldr	r1, [r5, #8]
	cmp	r1, #0
	beq	.L080E170E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E170E:
	adds	r0, r5, #0
	mov	r1, sb
	bl	func_080086C4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00003BA0
	.word	0x00003B50
	.word	0x00003A28
	.word	0x00003924
	.word	0x00003B48
	.word	0x00003B38
	.word	0x00003B30
	.word	0x00003A24
	.word	0x00003920
	.word	0x080E4E68
	.size func_080E15E0, .-func_080E15E0

@ ============================================================
@ func_080E1764   stan 0x080E1FAC   ours 0x080E174C (rom 0x0E174C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1764
	.type func_080E1764, %function
func_080E1764:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r4, r5, #0
	adds	r4, #0x30
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	subs	r4, #8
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
	bl	sub_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [r5, #0xc]
	cmp	r0, #0
	beq	.L080E17A8
	movs	r1, #3
	bl	func_08050A98
.L080E17A8:
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080086C4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E1764, .-func_080E1764

@ ============================================================
@ func_080E17D0   stan 0x080E2018   ours 0x080E17B8 (rom 0x0E17B8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E17D0
	.type func_080E17D0, %function
func_080E17D0:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r7, r1, #0
	adds	r0, #0xe0
	cmp	r0, #0
	beq	.L080E17DE
	movs	r1, #0xd0
	lsls	r1, r1, #1
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E17DE
	adds	r6, r0, #0
.L080E17D0:
	subs	r4, #0x30
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_080E1878
	cmp	r6, r4
	bne	.L080E17D0
.L080E17DE:
	adds	r0, r5, #0
	adds	r0, #0xd0
	ldr	r2, [r0, #4]
	ldr	r1, [r0]
	adds	r4, r5, #0
	adds	r4, #0xa0
	adds	r6, r5, #0
	adds	r6, #0x18
	cmp	r1, r2
	beq	.L080E17F8
.L080E17F2:
	adds	r1, #0x1c
	cmp	r1, r2
	bne	.L080E17F2
.L080E17F8:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E1802
	bl	free
.L080E1802:
	ldr	r0, [pc, #0x2c]
	str	r0, [r4]
	str	r0, [r5, #0x20]
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_0807532C
	ldr	r1, [r5, #0xc]
	cmp	r1, #0
	beq	.L080E1822
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E1822:
	adds	r0, r5, #0
	adds	r1, r7, #0
	bl	func_080086C4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080E17D0, .-func_080E17D0

@ ============================================================
@ func_080E184C   stan 0x080E2094   ours 0x080E1834 (rom 0x0E1834)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E184C
	.type func_080E184C, %function
func_080E184C:
	sub	sp, #0xc
	adds	r2, r0, #0
	movs	r0, #0
	str	r0, [r2]
	str	r0, [r2, #4]
	adds	r1, r2, #0
	adds	r1, #8
	str	r0, [r1, #4]
	adds	r1, #8
	str	r0, [r2, #0x10]
	str	r0, [r1, #4]
	adds	r1, #8
	str	r0, [r1, #4]
	adds	r1, #8
	str	r0, [r2, #0x20]
	str	r0, [r1, #4]
	adds	r1, #8
	str	r0, [r1, #4]
	adds	r0, r2, #0
	add	sp, #0xc
	bx	lr
	movs	r0, r0
	.size func_080E184C, .-func_080E184C

@ ============================================================
@ func_080E1878   stan 0x080E20C0   ours 0x080E1860 (rom 0x0E1860)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1878
	.type func_080E1878, %function
func_080E1878:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r4, #0x20]
	cmp	r0, #0
	beq	.L080E1870
	bl	free
.L080E1870:
	ldr	r0, [r4, #0x10]
	cmp	r0, #0
	beq	.L080E187A
	bl	free
.L080E187A:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080E1884
	bl	free
.L080E1884:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080E1892
	adds	r0, r4, #0
	bl	sub_08000608
.L080E1892:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xF78FB500
	.word	0xBC01F823
	.word	0x00004700
	.size func_080E1878, .-func_080E1878

@ ============================================================
@ sub_080E18A4   no stan match   ours 0x080E18A4 (rom 0x0E18A4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E18A4
	.type sub_080E18A4, %function
sub_080E18A4:
	push	{lr}
	bl	func_080708E4
	pop	{r0}
	bx	r0
	.size sub_080E18A4, .-sub_080E18A4

@ ============================================================
@ sub_080E18B0   no stan match   ours 0x080E18B0 (rom 0x0E18B0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E18B0
	.type sub_080E18B0, %function
sub_080E18B0:
	push	{lr}
	bl	func_080708E4
	pop	{r0}
	bx	r0
	.size sub_080E18B0, .-sub_080E18B0

@ ============================================================
@ func_080E18D4   stan 0x080E211C   ours 0x080E18BC (rom 0x0E18BC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E18D4
	.type func_080E18D4, %function
func_080E18D4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r1, r4, r0
	ldr	r0, [r1]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	movs	r2, #0x94
	lsls	r2, r2, #1
	adds	r0, r4, r2
	ldr	r2, [pc, #0x30]
	cmp	r0, r1
	beq	.L080E18E2
.L080E18DC:
	adds	r0, #8
	cmp	r0, r1
	bne	.L080E18DC
.L080E18E2:
	str	r2, [r4, #0xc]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080E18FA
	ldr	r2, [pc, #0x20]
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E18FA:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080086C4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.word	0x000005B4
	.size func_080E18D4, .-func_080E18D4

@ ============================================================
@ func_080E1928   stan 0x080E2170   ours 0x080E1910 (rom 0x0E1910)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1928
	.type func_080E1928, %function
func_080E1928:
	push	{lr}
	adds	r2, r0, #0
	ldr	r3, [r2, #0xc]
	ldr	r0, [r3, #8]
	str	r0, [r2, #0xc]
	ldr	r0, [r3, #8]
	cmp	r0, #0
	beq	.L080E1922
	str	r2, [r0, #4]
.L080E1922:
	ldr	r0, [r2, #4]
	str	r0, [r3, #4]
	ldr	r0, [r1]
	cmp	r2, r0
	bne	.L080E1930
	str	r3, [r1]
	b	.L080E193E
.L080E1930:
	ldr	r1, [r2, #4]
	ldr	r0, [r1, #8]
	cmp	r2, r0
	bne	.L080E193C
	str	r3, [r1, #8]
	b	.L080E193E
.L080E193C:
	str	r3, [r1, #0xc]
.L080E193E:
	str	r2, [r3, #8]
	str	r3, [r2, #4]
	pop	{r0}
	bx	r0
	.size func_080E1928, .-func_080E1928

@ ============================================================
@ func_080E1960   stan 0x080E21A8   ours 0x080E1948 (rom 0x0E1948)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1960
	.type func_080E1960, %function
func_080E1960:
	push	{lr}
	adds	r2, r0, #0
	ldr	r3, [r2, #8]
	ldr	r0, [r3, #0xc]
	str	r0, [r2, #8]
	ldr	r0, [r3, #0xc]
	cmp	r0, #0
	beq	.L080E195A
	str	r2, [r0, #4]
.L080E195A:
	ldr	r0, [r2, #4]
	str	r0, [r3, #4]
	ldr	r0, [r1]
	cmp	r2, r0
	bne	.L080E1968
	str	r3, [r1]
	b	.L080E1976
.L080E1968:
	ldr	r1, [r2, #4]
	ldr	r0, [r1, #0xc]
	cmp	r2, r0
	bne	.L080E1974
	str	r3, [r1, #0xc]
	b	.L080E1976
.L080E1974:
	str	r3, [r1, #8]
.L080E1976:
	str	r2, [r3, #0xc]
	str	r3, [r2, #4]
	pop	{r0}
	bx	r0
	.size func_080E1960, .-func_080E1960

@ ============================================================
@ func_080E1998   stan 0x080E21E0   ours 0x080E1980 (rom 0x0E1980)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1998
	.type func_080E1998, %function
func_080E1998:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r0, #0
	strb	r0, [r4]
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080E1A26
	ldr	r2, [r4, #4]
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L080E1A26
	movs	r6, #1
	movs	r7, #0
.L080E199C:
	ldr	r1, [r2, #4]
	ldr	r0, [r1, #8]
	cmp	r2, r0
	bne	.L080E19D8
	ldr	r0, [r1, #0xc]
	cmp	r0, #0
	beq	.L080E19B0
	ldrb	r1, [r0]
	cmp	r1, #0
	beq	.L080E19E2
.L080E19B0:
	ldr	r1, [r4, #4]
	ldr	r0, [r1, #0xc]
	cmp	r4, r0
	bne	.L080E19C2
	adds	r4, r1, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080E1928
.L080E19C2:
	ldr	r0, [r4, #4]
	strb	r6, [r0]
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #4]
	strb	r7, [r0]
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #4]
	adds	r1, r5, #0
	bl	func_080E1960
	b	.L080E1A18
.L080E19D8:
	cmp	r0, #0
	beq	.L080E19F2
	ldrb	r1, [r0]
	cmp	r1, #0
	bne	.L080E19F2
.L080E19E2:
	strb	r6, [r2]
	strb	r6, [r0]
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #4]
	strb	r1, [r0]
	ldr	r0, [r4, #4]
	ldr	r4, [r0, #4]
	b	.L080E1A18
.L080E19F2:
	ldr	r1, [r4, #4]
	ldr	r0, [r1, #8]
	cmp	r4, r0
	bne	.L080E1A04
	adds	r4, r1, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080E1960
.L080E1A04:
	ldr	r0, [r4, #4]
	strb	r6, [r0]
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #4]
	strb	r7, [r0]
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #4]
	adds	r1, r5, #0
	bl	func_080E1928
.L080E1A18:
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080E1A26
	ldr	r2, [r4, #4]
	ldrb	r0, [r2]
	cmp	r0, #0
	beq	.L080E199C
.L080E1A26:
	ldr	r1, [r5]
	movs	r0, #1
	strb	r0, [r1]
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080E1998, .-func_080E1998

@ ============================================================
@ func_080E1A4C   stan 0x080E2294   ours 0x080E1A34 (rom 0x0E1A34)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1A4C
	.type func_080E1A4C, %function
func_080E1A4C:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r6, r1, #0
	ldr	r4, [sp, #0x14]
	adds	r5, r3, #0
	ldr	r0, [r6, #4]
	cmp	r5, r0
	beq	.L080E1A5E
	ldr	r0, [sp, #0x18]
	cmp	r0, #0
	bne	.L080E1A9E
	cmp	r2, #0
	bne	.L080E1A5E
	movs	r2, #0
	ldr	r1, [r4]
	ldr	r0, [r5, #0x10]
	cmp	r1, r0
	bhs	.L080E1A5A
	movs	r2, #1
.L080E1A5A:
	cmp	r2, #0
	beq	.L080E1A9E
.L080E1A5E:
	movs	r0, #0x18
	bl	malloc
	adds	r2, r0, #0
	cmp	r2, #0
	bne	.L080E1A72
	movs	r0, #0x18
	bl	func_080D3378
	adds	r2, r0, #0
.L080E1A72:
	adds	r1, r2, #0
	adds	r1, #0x10
	cmp	r1, #0
	beq	.L080E1A82
	ldr	r0, [r4]
	str	r0, [r2, #0x10]
	ldr	r0, [r4, #4]
	str	r0, [r1, #4]
.L080E1A82:
	adds	r4, r2, #0
	str	r4, [r5, #8]
	ldr	r1, [r6, #4]
	cmp	r5, r1
	bne	.L080E1A94
	str	r4, [r5, #4]
	ldr	r0, [r6, #4]
	str	r4, [r0, #0xc]
	b	.L080E1AD0
.L080E1A94:
	ldr	r0, [r1, #8]
	cmp	r5, r0
	bne	.L080E1AD0
	str	r4, [r1, #8]
	b	.L080E1AD0
.L080E1A9E:
	movs	r0, #0x18
	bl	malloc
	adds	r2, r0, #0
	cmp	r2, #0
	bne	.L080E1AB2
	movs	r0, #0x18
	bl	func_080D3378
	adds	r2, r0, #0
.L080E1AB2:
	adds	r1, r2, #0
	adds	r1, #0x10
	cmp	r1, #0
	beq	.L080E1AC2
	ldr	r0, [r4]
	str	r0, [r2, #0x10]
	ldr	r0, [r4, #4]
	str	r0, [r1, #4]
.L080E1AC2:
	adds	r4, r2, #0
	str	r4, [r5, #0xc]
	ldr	r1, [r6, #4]
	ldr	r0, [r1, #0xc]
	cmp	r5, r0
	bne	.L080E1AD0
	str	r4, [r1, #0xc]
.L080E1AD0:
	str	r5, [r4, #4]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r0, [r4, #0xc]
	ldr	r1, [r6, #4]
	adds	r1, #4
	adds	r0, r4, #0
	bl	func_080E1998
	ldr	r0, [r6, #8]
	adds	r0, #1
	str	r0, [r6, #8]
	str	r4, [r7]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E1A4C, .-func_080E1A4C

@ ============================================================
@ func_080E1B0C   stan 0x080E2354   ours 0x080E1AF4 (rom 0x0E1AF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1B0C
	.type func_080E1B0C, %function
func_080E1B0C:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L080E1B0A
	ldr	r0, [r2, #4]
	ldr	r0, [r0, #4]
	cmp	r0, r2
	bne	.L080E1B0A
	ldr	r2, [r2, #0xc]
	b	.L080E1B2A
.L080E1B0A:
	ldr	r0, [r2, #8]
	cmp	r0, #0
	beq	.L080E1B20
	adds	r1, r0, #0
	b	.L080E1B16
.L080E1B14:
	ldr	r1, [r1, #0xc]
.L080E1B16:
	ldr	r0, [r1, #0xc]
	cmp	r0, #0
	bne	.L080E1B14
	b	.L080E1B28
.L080E1B1E:
	adds	r2, r1, #0
.L080E1B20:
	ldr	r1, [r2, #4]
	ldr	r0, [r1, #8]
	cmp	r2, r0
	beq	.L080E1B1E
.L080E1B28:
	adds	r2, r1, #0
.L080E1B2A:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_080E1B0C, .-func_080E1B0C

@ ============================================================
@ func_080E1B48   stan 0x080E2390   ours 0x080E1B30 (rom 0x0E1B30)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1B48
	.type func_080E1B48, %function
func_080E1B48:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x14
	adds	r6, r0, #0
	mov	r8, r1
	adds	r7, r2, #0
	ldr	r4, [r1, #4]
	ldr	r5, [r4, #4]
	movs	r0, #1
	cmp	r5, #0
	beq	.L080E1B66
	ldr	r2, [r7]
.L080E1B4A:
	adds	r4, r5, #0
	movs	r1, #0
	ldr	r0, [r4, #0x10]
	cmp	r2, r0
	bhs	.L080E1B56
	movs	r1, #1
.L080E1B56:
	adds	r0, r1, #0
	cmp	r0, #0
	beq	.L080E1B60
	ldr	r5, [r4, #8]
	b	.L080E1B62
.L080E1B60:
	ldr	r5, [r4, #0xc]
.L080E1B62:
	cmp	r5, #0
	bne	.L080E1B4A
.L080E1B66:
	str	r4, [sp, #8]
	cmp	r0, #0
	beq	.L080E1BA0
	mov	r1, r8
	ldr	r0, [r1, #4]
	ldr	r0, [r0, #8]
	str	r0, [sp, #0xc]
	movs	r1, #0
	cmp	r4, r0
	bne	.L080E1B7C
	movs	r1, #1
.L080E1B7C:
	cmp	r1, #0
	beq	.L080E1B98
	str	r7, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	add	r0, sp, #0x10
	mov	r1, r8
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_080E1A4C
	movs	r1, #1
	ldr	r0, [sp, #0x10]
	b	.L080E1BCA
.L080E1B98:
	adds	r0, r4, #0
	bl	func_080E1B0C
	str	r0, [sp, #8]
.L080E1BA0:
	ldr	r2, [sp, #8]
	movs	r3, #0
	ldr	r1, [r2, #0x10]
	ldr	r0, [r7]
	cmp	r1, r0
	bhs	.L080E1BAE
	movs	r3, #1
.L080E1BAE:
	adds	r0, r3, #0
	cmp	r0, #0
	beq	.L080E1BD0
	str	r7, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	add	r0, sp, #0xc
	mov	r1, r8
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_080E1A4C
	movs	r1, #1
	ldr	r0, [sp, #0xc]
.L080E1BCA:
	str	r0, [r6]
	strb	r1, [r6, #4]
	b	.L080E1BD4
.L080E1BD0:
	str	r2, [r6]
	strb	r0, [r6, #4]
.L080E1BD4:
	adds	r0, r6, #0
	add	sp, #0x14
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E1B48, .-func_080E1B48

@ ============================================================
@ func_080E1BFC   stan 0x080E2444   ours 0x080E1BE4 (rom 0x0E1BE4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1BFC
	.type func_080E1BFC, %function
func_080E1BFC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	adds	r6, r1, #0
	mov	r8, r2
	adds	r4, r3, #0
	ldr	r1, [r6, #4]
	ldr	r2, [r2]
	ldr	r0, [r1, #8]
	cmp	r2, r0
	bne	.L080E1C74
	ldr	r0, [r6, #8]
	cmp	r0, #0
	bne	.L080E1C14
	add	r0, sp, #8
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080E1B48
	ldr	r0, [sp, #8]
	b	.L080E1D88
.L080E1C14:
	movs	r0, #0
	ldr	r1, [r2, #0x10]
	adds	r3, r2, #0
	ldr	r2, [r4]
	cmp	r2, r1
	bhs	.L080E1C22
	movs	r0, #1
.L080E1C22:
	mov	sb, r0
	cmp	r0, #0
	bne	.L080E1CE8
	movs	r0, #0
	cmp	r1, r2
	bhs	.L080E1C30
	movs	r0, #1
.L080E1C30:
	cmp	r0, #0
	bne	.L080E1C38
	str	r3, [r7]
	b	.L080E1D8A
.L080E1C38:
	str	r3, [sp, #8]
	adds	r0, r3, #0
	bl	func_080E22E0
	adds	r2, r0, #0
	str	r2, [sp, #8]
	ldr	r0, [r6, #4]
	cmp	r2, r0
	bne	.L080E1C50
	mov	r0, r8
	ldr	r3, [r0]
	b	.L080E1D4E
.L080E1C50:
	movs	r3, #0
	ldr	r1, [r4]
	ldr	r0, [r2, #0x10]
	adds	r5, r2, #0
	cmp	r1, r0
	bhs	.L080E1C5E
	movs	r3, #1
.L080E1C5E:
	cmp	r3, #0
	bne	.L080E1C64
	b	.L080E1D7C
.L080E1C64:
	mov	r1, r8
	ldr	r3, [r1]
	ldr	r0, [r3, #0xc]
	cmp	r0, #0
	beq	.L080E1D4E
	str	r4, [sp]
	mov	r0, sb
	b	.L080E1D62
.L080E1C74:
	cmp	r2, r1
	bne	.L080E1C9E
	ldr	r3, [r2, #0xc]
	movs	r5, #0
	ldr	r1, [r3, #0x10]
	ldr	r0, [r4]
	cmp	r1, r0
	bhs	.L080E1C86
	movs	r5, #1
.L080E1C86:
	cmp	r5, #0
	beq	.L080E1C90
	str	r4, [sp]
	str	r2, [sp, #4]
	b	.L080E1D52
.L080E1C90:
	add	r0, sp, #8
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080E1B48
	ldr	r0, [sp, #8]
	b	.L080E1D88
.L080E1C9E:
	str	r2, [sp, #8]
	adds	r0, r2, #0
	bl	func_080E1B0C
	adds	r2, r0, #0
	str	r2, [sp, #8]
	mov	r1, r8
	ldr	r3, [r1]
	movs	r5, #0
	ldr	r1, [r4]
	ldr	r0, [r3, #0x10]
	cmp	r1, r0
	bhs	.L080E1CBA
	movs	r5, #1
.L080E1CBA:
	mov	sb, r5
	cmp	r5, #0
	beq	.L080E1CFA
	movs	r0, #0
	mov	ip, r0
	ldr	r0, [r2, #0x10]
	adds	r5, r2, #0
	cmp	r0, r1
	bhs	.L080E1CD0
	movs	r1, #1
	mov	ip, r1
.L080E1CD0:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080E1CFA
	ldr	r0, [r5, #0xc]
	cmp	r0, #0
	bne	.L080E1CE8
	str	r4, [sp]
	str	r5, [sp, #4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	movs	r2, #0
	b	.L080E1D6A
.L080E1CE8:
	str	r4, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	adds	r2, r3, #0
	bl	func_080E1A4C
	b	.L080E1D8A
.L080E1CFA:
	mov	r1, r8
	ldr	r0, [r1]
	str	r0, [sp, #0xc]
	bl	func_080E22E0
	mov	ip, r0
	str	r0, [sp, #0xc]
	movs	r0, #1
	mov	r1, sb
	eors	r1, r0
	mov	r0, sb
	cmp	r0, #0
	bne	.L080E1D72
	mov	r1, r8
	ldr	r0, [r1]
	movs	r5, #0
	ldr	r1, [r0, #0x10]
	adds	r3, r0, #0
	ldr	r2, [r4]
	cmp	r1, r2
	bhs	.L080E1D26
	movs	r5, #1
.L080E1D26:
	adds	r1, r5, #0
	cmp	r1, #0
	beq	.L080E1D72
	ldr	r0, [r6, #4]
	mov	r5, ip
	cmp	r5, r0
	beq	.L080E1D48
	movs	r0, #0
	mov	ip, r0
	ldr	r0, [r5, #0x10]
	cmp	r2, r0
	bhs	.L080E1D42
	movs	r0, #1
	mov	ip, r0
.L080E1D42:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080E1D72
.L080E1D48:
	ldr	r0, [r3, #0xc]
	cmp	r0, #0
	bne	.L080E1D5E
.L080E1D4E:
	str	r4, [sp]
	str	r3, [sp, #4]
.L080E1D52:
	adds	r0, r7, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080E1A4C
	b	.L080E1D8A
.L080E1D5E:
	str	r4, [sp]
	movs	r0, #0
.L080E1D62:
	str	r0, [sp, #4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	adds	r2, r5, #0
.L080E1D6A:
	adds	r3, r5, #0
	bl	func_080E1A4C
	b	.L080E1D8A
.L080E1D72:
	cmp	sb, r1
	bne	.L080E1D7C
	mov	r1, r8
	ldr	r0, [r1]
	b	.L080E1D88
.L080E1D7C:
	add	r0, sp, #0x10
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080E1B48
	ldr	r0, [sp, #0x10]
.L080E1D88:
	str	r0, [r7]
.L080E1D8A:
	adds	r0, r7, #0
	add	sp, #0x18
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E1BFC, .-func_080E1BFC

@ ============================================================
@ func_080E1DB4   stan 0x080E25FC   ours 0x080E1D9C (rom 0x0E1D9C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1DB4
	.type func_080E1DB4, %function
func_080E1DB4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r0, #0
	mov	r8, r1
	adds	r7, r5, #0
	ldr	r1, [r7, #8]
	cmp	r1, #0
	beq	.L080E1DC4
	ldr	r0, [r7, #0xc]
	cmp	r0, #0
	bne	.L080E1DB8
	adds	r6, r1, #0
	b	.L080E1DC6
.L080E1DB8:
	adds	r7, r0, #0
	b	.L080E1DBE
.L080E1DBC:
	ldr	r7, [r7, #8]
.L080E1DBE:
	ldr	r0, [r7, #8]
	cmp	r0, #0
	bne	.L080E1DBC
.L080E1DC4:
	ldr	r6, [r7, #0xc]
.L080E1DC6:
	cmp	r7, r5
	beq	.L080E1E1A
	ldr	r0, [r5, #8]
	str	r7, [r0, #4]
	ldr	r0, [r5, #8]
	str	r0, [r7, #8]
	ldr	r0, [r5, #0xc]
	cmp	r7, r0
	beq	.L080E1DEE
	ldr	r4, [r7, #4]
	cmp	r6, #0
	beq	.L080E1DE0
	str	r4, [r6, #4]
.L080E1DE0:
	ldr	r0, [r7, #4]
	str	r6, [r0, #8]
	ldr	r0, [r5, #0xc]
	str	r0, [r7, #0xc]
	ldr	r0, [r5, #0xc]
	str	r7, [r0, #4]
	b	.L080E1DF0
.L080E1DEE:
	adds	r4, r7, #0
.L080E1DF0:
	mov	r1, r8
	ldr	r0, [r1]
	cmp	r0, r5
	bne	.L080E1DFC
	str	r7, [r1]
	b	.L080E1E0A
.L080E1DFC:
	ldr	r1, [r5, #4]
	ldr	r0, [r1, #8]
	cmp	r0, r5
	bne	.L080E1E08
	str	r7, [r1, #8]
	b	.L080E1E0A
.L080E1E08:
	str	r7, [r1, #0xc]
.L080E1E0A:
	ldr	r0, [r5, #4]
	str	r0, [r7, #4]
	ldrb	r1, [r7]
	ldrb	r0, [r5]
	strb	r0, [r7]
	strb	r1, [r5]
	adds	r7, r5, #0
	b	.L080E1E84
.L080E1E1A:
	ldr	r4, [r7, #4]
	cmp	r6, #0
	beq	.L080E1E22
	str	r4, [r6, #4]
.L080E1E22:
	mov	r1, r8
	ldr	r0, [r1]
	cmp	r0, r7
	bne	.L080E1E2E
	str	r6, [r1]
	b	.L080E1E3C
.L080E1E2E:
	ldr	r1, [r7, #4]
	ldr	r0, [r1, #8]
	cmp	r0, r7
	bne	.L080E1E3A
	str	r6, [r1, #8]
	b	.L080E1E3C
.L080E1E3A:
	str	r6, [r1, #0xc]
.L080E1E3C:
	ldr	r0, [r2]
	cmp	r0, r5
	bne	.L080E1E60
	ldr	r0, [r5, #0xc]
	cmp	r0, #0
	bne	.L080E1E4E
	ldr	r0, [r5, #4]
	str	r0, [r2]
	b	.L080E1E60
.L080E1E4E:
	adds	r1, r6, #0
	ldr	r0, [r6, #8]
	cmp	r0, #0
	beq	.L080E1E5E
.L080E1E56:
	ldr	r1, [r1, #8]
	ldr	r0, [r1, #8]
	cmp	r0, #0
	bne	.L080E1E56
.L080E1E5E:
	str	r1, [r2]
.L080E1E60:
	ldr	r0, [r3]
	cmp	r0, r5
	bne	.L080E1E84
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L080E1E72
	ldr	r0, [r5, #4]
	str	r0, [r3]
	b	.L080E1E84
.L080E1E72:
	adds	r1, r6, #0
	ldr	r0, [r6, #0xc]
	cmp	r0, #0
	beq	.L080E1E82
.L080E1E7A:
	ldr	r1, [r1, #0xc]
	ldr	r0, [r1, #0xc]
	cmp	r0, #0
	bne	.L080E1E7A
.L080E1E82:
	str	r1, [r3]
.L080E1E84:
	ldrb	r0, [r7]
	cmp	r0, #0
	bne	.L080E1E8C
	b	.L080E1F90
.L080E1E8C:
	b	.L080E1F76
.L080E1E8E:
	ldr	r0, [r4, #8]
	cmp	r6, r0
	bne	.L080E1F00
	ldr	r2, [r4, #0xc]
	ldrb	r1, [r2]
	cmp	r1, #0
	bne	.L080E1EAC
	movs	r0, #1
	strb	r0, [r2]
	strb	r1, [r4]
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_080E1928
	ldr	r2, [r4, #0xc]
.L080E1EAC:
	ldr	r3, [r2, #8]
	cmp	r3, #0
	beq	.L080E1EBA
	ldrb	r0, [r3]
	ldr	r1, [r2, #0xc]
	cmp	r0, #1
	bne	.L080E1EC6
.L080E1EBA:
	ldr	r1, [r2, #0xc]
	cmp	r1, #0
	beq	.L080E1F32
	ldrb	r0, [r1]
	cmp	r0, #1
	beq	.L080E1F32
.L080E1EC6:
	cmp	r1, #0
	beq	.L080E1ED0
	ldrb	r0, [r1]
	cmp	r0, #1
	bne	.L080E1EE6
.L080E1ED0:
	cmp	r3, #0
	beq	.L080E1ED8
	movs	r0, #1
	strb	r0, [r3]
.L080E1ED8:
	movs	r0, #0
	strb	r0, [r2]
	adds	r0, r2, #0
	mov	r1, r8
	bl	func_080E1960
	ldr	r2, [r4, #0xc]
.L080E1EE6:
	ldrb	r0, [r4]
	strb	r0, [r2]
	movs	r1, #1
	strb	r1, [r4]
	ldr	r0, [r2, #0xc]
	cmp	r0, #0
	beq	.L080E1EF6
	strb	r1, [r0]
.L080E1EF6:
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_080E1928
	b	.L080E1F88
.L080E1F00:
	adds	r2, r0, #0
	ldrb	r1, [r2]
	cmp	r1, #0
	bne	.L080E1F18
	movs	r0, #1
	strb	r0, [r2]
	strb	r1, [r4]
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_080E1960
	ldr	r2, [r4, #8]
.L080E1F18:
	ldr	r3, [r2, #0xc]
	cmp	r3, #0
	beq	.L080E1F26
	ldrb	r0, [r3]
	ldr	r1, [r2, #8]
	cmp	r0, #1
	bne	.L080E1F3C
.L080E1F26:
	ldr	r1, [r2, #8]
	cmp	r1, #0
	beq	.L080E1F32
	ldrb	r0, [r1]
	cmp	r0, #1
	bne	.L080E1F3C
.L080E1F32:
	movs	r0, #0
	strb	r0, [r2]
	adds	r6, r4, #0
	ldr	r4, [r6, #4]
	b	.L080E1F76
.L080E1F3C:
	cmp	r1, #0
	beq	.L080E1F46
	ldrb	r0, [r1]
	cmp	r0, #1
	bne	.L080E1F5C
.L080E1F46:
	cmp	r3, #0
	beq	.L080E1F4E
	movs	r0, #1
	strb	r0, [r3]
.L080E1F4E:
	movs	r0, #0
	strb	r0, [r2]
	adds	r0, r2, #0
	mov	r1, r8
	bl	func_080E1928
	ldr	r2, [r4, #8]
.L080E1F5C:
	ldrb	r0, [r4]
	strb	r0, [r2]
	movs	r1, #1
	strb	r1, [r4]
	ldr	r0, [r2, #8]
	cmp	r0, #0
	beq	.L080E1F6C
	strb	r1, [r0]
.L080E1F6C:
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_080E1960
	b	.L080E1F88
.L080E1F76:
	mov	r1, r8
	ldr	r0, [r1]
	cmp	r6, r0
	beq	.L080E1F88
	cmp	r6, #0
	beq	.L080E1E8E
	ldrb	r0, [r6]
	cmp	r0, #1
	beq	.L080E1E8E
.L080E1F88:
	cmp	r6, #0
	beq	.L080E1F90
	movs	r0, #1
	strb	r0, [r6]
.L080E1F90:
	adds	r0, r7, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E1DB4, .-func_080E1DB4

@ ============================================================
@ func_080E1FB4   stan 0x080E27FC   ours 0x080E1F9C (rom 0x0E1F9C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E1FB4
	.type func_080E1FB4, %function
func_080E1FB4:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r6, r1, #0
	ldr	r4, [sp, #0x14]
	adds	r5, r3, #0
	ldr	r0, [r6, #4]
	cmp	r5, r0
	beq	.L080E1FC6
	ldr	r0, [sp, #0x18]
	cmp	r0, #0
	bne	.L080E2006
	cmp	r2, #0
	bne	.L080E1FC6
	movs	r2, #0
	ldr	r1, [r4]
	ldr	r0, [r5, #0x10]
	cmp	r1, r0
	bhs	.L080E1FC2
	movs	r2, #1
.L080E1FC2:
	cmp	r2, #0
	beq	.L080E2006
.L080E1FC6:
	movs	r0, #0x18
	bl	malloc
	adds	r2, r0, #0
	cmp	r2, #0
	bne	.L080E1FDA
	movs	r0, #0x18
	bl	func_080D3378
	adds	r2, r0, #0
.L080E1FDA:
	adds	r1, r2, #0
	adds	r1, #0x10
	cmp	r1, #0
	beq	.L080E1FEA
	ldr	r0, [r4]
	str	r0, [r2, #0x10]
	ldr	r0, [r4, #4]
	str	r0, [r1, #4]
.L080E1FEA:
	adds	r4, r2, #0
	str	r4, [r5, #8]
	ldr	r1, [r6, #4]
	cmp	r5, r1
	bne	.L080E1FFC
	str	r4, [r5, #4]
	ldr	r0, [r6, #4]
	str	r4, [r0, #0xc]
	b	.L080E2038
.L080E1FFC:
	ldr	r0, [r1, #8]
	cmp	r5, r0
	bne	.L080E2038
	str	r4, [r1, #8]
	b	.L080E2038
.L080E2006:
	movs	r0, #0x18
	bl	malloc
	adds	r2, r0, #0
	cmp	r2, #0
	bne	.L080E201A
	movs	r0, #0x18
	bl	func_080D3378
	adds	r2, r0, #0
.L080E201A:
	adds	r1, r2, #0
	adds	r1, #0x10
	cmp	r1, #0
	beq	.L080E202A
	ldr	r0, [r4]
	str	r0, [r2, #0x10]
	ldr	r0, [r4, #4]
	str	r0, [r1, #4]
.L080E202A:
	adds	r4, r2, #0
	str	r4, [r5, #0xc]
	ldr	r1, [r6, #4]
	ldr	r0, [r1, #0xc]
	cmp	r5, r0
	bne	.L080E2038
	str	r4, [r1, #0xc]
.L080E2038:
	str	r5, [r4, #4]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r0, [r4, #0xc]
	ldr	r1, [r6, #4]
	adds	r1, #4
	adds	r0, r4, #0
	bl	func_080E1998
	ldr	r0, [r6, #8]
	adds	r0, #1
	str	r0, [r6, #8]
	str	r4, [r7]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E1FB4, .-func_080E1FB4

@ ============================================================
@ func_080E2074   stan 0x080E28BC   ours 0x080E205C (rom 0x0E205C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2074
	.type func_080E2074, %function
func_080E2074:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x14
	adds	r6, r0, #0
	mov	r8, r1
	adds	r7, r2, #0
	ldr	r4, [r1, #4]
	ldr	r5, [r4, #4]
	movs	r0, #1
	cmp	r5, #0
	beq	.L080E2092
	ldr	r2, [r7]
.L080E2076:
	adds	r4, r5, #0
	movs	r1, #0
	ldr	r0, [r4, #0x10]
	cmp	r2, r0
	bhs	.L080E2082
	movs	r1, #1
.L080E2082:
	adds	r0, r1, #0
	cmp	r0, #0
	beq	.L080E208C
	ldr	r5, [r4, #8]
	b	.L080E208E
.L080E208C:
	ldr	r5, [r4, #0xc]
.L080E208E:
	cmp	r5, #0
	bne	.L080E2076
.L080E2092:
	str	r4, [sp, #8]
	cmp	r0, #0
	beq	.L080E20CC
	mov	r1, r8
	ldr	r0, [r1, #4]
	ldr	r0, [r0, #8]
	str	r0, [sp, #0xc]
	movs	r1, #0
	cmp	r4, r0
	bne	.L080E20A8
	movs	r1, #1
.L080E20A8:
	cmp	r1, #0
	beq	.L080E20C4
	str	r7, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	add	r0, sp, #0x10
	mov	r1, r8
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_080E1FB4
	movs	r1, #1
	ldr	r0, [sp, #0x10]
	b	.L080E20F6
.L080E20C4:
	adds	r0, r4, #0
	bl	func_080E1B0C
	str	r0, [sp, #8]
.L080E20CC:
	ldr	r2, [sp, #8]
	movs	r3, #0
	ldr	r1, [r2, #0x10]
	ldr	r0, [r7]
	cmp	r1, r0
	bhs	.L080E20DA
	movs	r3, #1
.L080E20DA:
	adds	r0, r3, #0
	cmp	r0, #0
	beq	.L080E20FC
	str	r7, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	add	r0, sp, #0xc
	mov	r1, r8
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_080E1FB4
	movs	r1, #1
	ldr	r0, [sp, #0xc]
.L080E20F6:
	str	r0, [r6]
	strb	r1, [r6, #4]
	b	.L080E2100
.L080E20FC:
	str	r2, [r6]
	strb	r0, [r6, #4]
.L080E2100:
	adds	r0, r6, #0
	add	sp, #0x14
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E2074, .-func_080E2074

@ ============================================================
@ func_080E2128   stan 0x080E2970   ours 0x080E2110 (rom 0x0E2110)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2128
	.type func_080E2128, %function
func_080E2128:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	adds	r6, r1, #0
	mov	r8, r2
	adds	r4, r3, #0
	ldr	r1, [r6, #4]
	ldr	r2, [r2]
	ldr	r0, [r1, #8]
	cmp	r2, r0
	bne	.L080E21A0
	ldr	r0, [r6, #8]
	cmp	r0, #0
	bne	.L080E2140
	add	r0, sp, #8
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080E2074
	ldr	r0, [sp, #8]
	b	.L080E22B4
.L080E2140:
	movs	r0, #0
	ldr	r1, [r2, #0x10]
	adds	r3, r2, #0
	ldr	r2, [r4]
	cmp	r2, r1
	bhs	.L080E214E
	movs	r0, #1
.L080E214E:
	mov	sb, r0
	cmp	r0, #0
	bne	.L080E2214
	movs	r0, #0
	cmp	r1, r2
	bhs	.L080E215C
	movs	r0, #1
.L080E215C:
	cmp	r0, #0
	bne	.L080E2164
	str	r3, [r7]
	b	.L080E22B6
.L080E2164:
	str	r3, [sp, #8]
	adds	r0, r3, #0
	bl	func_080E22E0
	adds	r2, r0, #0
	str	r2, [sp, #8]
	ldr	r0, [r6, #4]
	cmp	r2, r0
	bne	.L080E217C
	mov	r0, r8
	ldr	r3, [r0]
	b	.L080E227A
.L080E217C:
	movs	r3, #0
	ldr	r1, [r4]
	ldr	r0, [r2, #0x10]
	adds	r5, r2, #0
	cmp	r1, r0
	bhs	.L080E218A
	movs	r3, #1
.L080E218A:
	cmp	r3, #0
	bne	.L080E2190
	b	.L080E22A8
.L080E2190:
	mov	r1, r8
	ldr	r3, [r1]
	ldr	r0, [r3, #0xc]
	cmp	r0, #0
	beq	.L080E227A
	str	r4, [sp]
	mov	r0, sb
	b	.L080E228E
.L080E21A0:
	cmp	r2, r1
	bne	.L080E21CA
	ldr	r3, [r2, #0xc]
	movs	r5, #0
	ldr	r1, [r3, #0x10]
	ldr	r0, [r4]
	cmp	r1, r0
	bhs	.L080E21B2
	movs	r5, #1
.L080E21B2:
	cmp	r5, #0
	beq	.L080E21BC
	str	r4, [sp]
	str	r2, [sp, #4]
	b	.L080E227E
.L080E21BC:
	add	r0, sp, #8
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080E2074
	ldr	r0, [sp, #8]
	b	.L080E22B4
.L080E21CA:
	str	r2, [sp, #8]
	adds	r0, r2, #0
	bl	func_080E1B0C
	adds	r2, r0, #0
	str	r2, [sp, #8]
	mov	r1, r8
	ldr	r3, [r1]
	movs	r5, #0
	ldr	r1, [r4]
	ldr	r0, [r3, #0x10]
	cmp	r1, r0
	bhs	.L080E21E6
	movs	r5, #1
.L080E21E6:
	mov	sb, r5
	cmp	r5, #0
	beq	.L080E2226
	movs	r0, #0
	mov	ip, r0
	ldr	r0, [r2, #0x10]
	adds	r5, r2, #0
	cmp	r0, r1
	bhs	.L080E21FC
	movs	r1, #1
	mov	ip, r1
.L080E21FC:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080E2226
	ldr	r0, [r5, #0xc]
	cmp	r0, #0
	bne	.L080E2214
	str	r4, [sp]
	str	r5, [sp, #4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	movs	r2, #0
	b	.L080E2296
.L080E2214:
	str	r4, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	adds	r2, r3, #0
	bl	func_080E1FB4
	b	.L080E22B6
.L080E2226:
	mov	r1, r8
	ldr	r0, [r1]
	str	r0, [sp, #0xc]
	bl	func_080E22E0
	mov	ip, r0
	str	r0, [sp, #0xc]
	movs	r0, #1
	mov	r1, sb
	eors	r1, r0
	mov	r0, sb
	cmp	r0, #0
	bne	.L080E229E
	mov	r1, r8
	ldr	r0, [r1]
	movs	r5, #0
	ldr	r1, [r0, #0x10]
	adds	r3, r0, #0
	ldr	r2, [r4]
	cmp	r1, r2
	bhs	.L080E2252
	movs	r5, #1
.L080E2252:
	adds	r1, r5, #0
	cmp	r1, #0
	beq	.L080E229E
	ldr	r0, [r6, #4]
	mov	r5, ip
	cmp	r5, r0
	beq	.L080E2274
	movs	r0, #0
	mov	ip, r0
	ldr	r0, [r5, #0x10]
	cmp	r2, r0
	bhs	.L080E226E
	movs	r0, #1
	mov	ip, r0
.L080E226E:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080E229E
.L080E2274:
	ldr	r0, [r3, #0xc]
	cmp	r0, #0
	bne	.L080E228A
.L080E227A:
	str	r4, [sp]
	str	r3, [sp, #4]
.L080E227E:
	adds	r0, r7, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080E1FB4
	b	.L080E22B6
.L080E228A:
	str	r4, [sp]
	movs	r0, #0
.L080E228E:
	str	r0, [sp, #4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	adds	r2, r5, #0
.L080E2296:
	adds	r3, r5, #0
	bl	func_080E1FB4
	b	.L080E22B6
.L080E229E:
	cmp	sb, r1
	bne	.L080E22A8
	mov	r1, r8
	ldr	r0, [r1]
	b	.L080E22B4
.L080E22A8:
	add	r0, sp, #0x10
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080E2074
	ldr	r0, [sp, #0x10]
.L080E22B4:
	str	r0, [r7]
.L080E22B6:
	adds	r0, r7, #0
	add	sp, #0x18
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E2128, .-func_080E2128

@ ============================================================
@ func_080E22E0   stan 0x080E2B28   ours 0x080E22C8 (rom 0x0E22C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E22E0
	.type func_080E22E0, %function
func_080E22E0:
	push	{lr}
	adds	r1, r0, #0
	ldr	r0, [r1, #0xc]
	cmp	r0, #0
	beq	.L080E22E6
	adds	r1, r0, #0
	ldr	r0, [r1, #8]
	cmp	r0, #0
	beq	.L080E22F6
.L080E22DA:
	ldr	r1, [r1, #8]
	ldr	r0, [r1, #8]
	cmp	r0, #0
	bne	.L080E22DA
	b	.L080E22F6
.L080E22E4:
	adds	r1, r2, #0
.L080E22E6:
	ldr	r2, [r1, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L080E22E4
	ldr	r0, [r1, #0xc]
	cmp	r0, r2
	beq	.L080E22F6
	adds	r1, r2, #0
.L080E22F6:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_080E22E0, .-func_080E22E0

@ ============================================================
@ func_080E2314   stan 0x080E2B5C   ours 0x080E22FC (rom 0x0E22FC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2314
	.type func_080E2314, %function
func_080E2314:
.L080E22FC:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r1, #0
	cmp	r4, #0
	beq	.L080E2320
.L080E2306:
	ldr	r1, [r4, #0xc]
	adds	r0, r6, #0
	bl	.L080E22FC
	ldr	r5, [r4, #8]
	cmp	r4, #0
	beq	.L080E231A
	adds	r0, r4, #0
	bl	free
.L080E231A:
	adds	r4, r5, #0
	cmp	r4, #0
	bne	.L080E2306
.L080E2320:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E2314, .-func_080E2314

@ ============================================================
@ func_080E2340   stan 0x080E2B88   ours 0x080E2328 (rom 0x0E2328)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2340
	.type func_080E2340, %function
func_080E2340:
.L080E2328:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r1, #0
	cmp	r4, #0
	beq	.L080E234C
.L080E2332:
	ldr	r1, [r4, #0xc]
	adds	r0, r6, #0
	bl	.L080E2328
	ldr	r5, [r4, #8]
	cmp	r4, #0
	beq	.L080E2346
	adds	r0, r4, #0
	bl	free
.L080E2346:
	adds	r4, r5, #0
	cmp	r4, #0
	bne	.L080E2332
.L080E234C:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E2340, .-func_080E2340

@ ============================================================
@ func_080E236C   stan 0x080E2BB4   ours 0x080E2354 (rom 0x0E2354)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E236C
	.type func_080E236C, %function
func_080E236C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	mov	sl, r0
	str	r1, [sp, #0x10]
	str	r3, [sp, #0x14]
	ldr	r0, [r2, #8]
	str	r0, [sp, #0x18]
	ldr	r1, [r2, #0x10]
	str	r1, [sp, #0x1c]
	ldr	r3, [r2]
	movs	r0, #0
	cmp	r3, #0
	beq	.L080E2378
	ldrh	r0, [r2, #4]
.L080E2378:
	lsls	r0, r0, #3
	adds	r0, r3, r0
	str	r0, [sp, #0x20]
	cmp	r3, r0
	bne	.L080E2384
	b	.L080E2542
.L080E2384:
	ldm	r3!, {r0, r1}
	str	r0, [sp]
	str	r1, [sp, #4]
	ldr	r2, [sp]
	lsls	r0, r2, #7
	asrs	r6, r0, #0x17
	ldr	r0, [sp, #0x14]
	adds	r6, r6, r0
	str	r3, [sp, #0x24]
	cmp	r6, #0xef
	ble	.L080E239C
	b	.L080E2538
.L080E239C:
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	mov	r8, r0
	ldr	r1, [sp, #0x48]
	add	r8, r1
	mov	r0, r8
	cmp	r0, #0x9f
	ble	.L080E23B2
	b	.L080E2538
.L080E23B2:
	lsls	r1, r2, #0x10
	lsrs	r1, r1, #0x1e
	lsls	r1, r1, #2
	lsrs	r0, r2, #0x1e
	adds	r1, r1, r0
	ldr	r2, [pc, #0x64]
	lsrs	r0, r1, #1
	adds	r0, r0, r2
	ldrb	r2, [r0]
	movs	r0, #1
	ands	r1, r0
	lsls	r1, r1, #2
	asrs	r2, r1
	movs	r3, #3
	adds	r1, r2, #0
	ands	r1, r3
	movs	r4, #8
	adds	r0, r4, #0
	lsls	r0, r1
	adds	r0, r6, r0
	cmp	r0, #0
	bgt	.L080E23E0
	b	.L080E2538
.L080E23E0:
	lsrs	r1, r2, #2
	ands	r1, r3
	adds	r0, r4, #0
	lsls	r0, r1
	add	r0, r8
	cmp	r0, #0
	bgt	.L080E23F0
	b	.L080E2538
.L080E23F0:
	ldr	r0, [sp, #4]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x11
	ldr	r1, [sp, #0x18]
	adds	r0, r1, r0
	str	r0, [sp, #8]
	mov	r1, sl
	adds	r1, #4
	add	r7, sp, #8
	ldr	r4, [r1, #4]
	ldr	r2, [r4, #4]
	mov	ip, r1
	cmp	r2, #0
	beq	.L080E242E
	adds	r5, r0, #0
.L080E240E:
	movs	r3, #0
	ldr	r0, [r2, #0x10]
	cmp	r0, r5
	bhs	.L080E2418
	movs	r3, #1
.L080E2418:
	cmp	r3, #0
	bne	.L080E2428
	adds	r4, r2, #0
	ldr	r2, [r4, #8]
	b	.L080E242A
	.word	0xB8FA0000
	.byte	0x0F
	.byte	0x08
.L080E2428:
	ldr	r2, [r2, #0xc]
.L080E242A:
	cmp	r2, #0
	bne	.L080E240E
.L080E242E:
	ldr	r3, [r1, #4]
	cmp	r4, r3
	beq	.L080E2444
	movs	r2, #0
	ldr	r1, [r7]
	ldr	r0, [r4, #0x10]
	cmp	r1, r0
	bhs	.L080E2440
	movs	r2, #1
.L080E2440:
	cmp	r2, #0
	beq	.L080E2446
.L080E2444:
	adds	r4, r3, #0
.L080E2446:
	mov	r0, ip
	ldr	r1, [r0, #4]
	eors	r1, r4
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080E245E
	ldr	r1, [r4, #0x14]
	mov	r0, sl
	bl	func_08007D54
	b	.L080E2462
.L080E245E:
	movs	r0, #1
	rsbs	r0, r0, #0
.L080E2462:
	mov	sb, r0
	cmp	r0, #0
	blt	.L080E2538
	ldr	r0, [sp, #4]
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x1c
	lsls	r0, r0, #5
	ldr	r1, [sp, #0x1c]
	adds	r0, r1, r0
	str	r0, [sp, #0xc]
	mov	r1, sl
	adds	r1, #0x18
	add	r7, sp, #0xc
	ldr	r4, [r1, #4]
	ldr	r2, [r4, #4]
	mov	ip, r1
	cmp	r2, #0
	beq	.L080E24A2
	adds	r5, r0, #0
.L080E2488:
	movs	r3, #0
	ldr	r0, [r2, #0x10]
	cmp	r0, r5
	bhs	.L080E2492
	movs	r3, #1
.L080E2492:
	cmp	r3, #0
	bne	.L080E249C
	adds	r4, r2, #0
	ldr	r2, [r4, #8]
	b	.L080E249E
.L080E249C:
	ldr	r2, [r2, #0xc]
.L080E249E:
	cmp	r2, #0
	bne	.L080E2488
.L080E24A2:
	ldr	r3, [r1, #4]
	cmp	r4, r3
	beq	.L080E24B8
	movs	r2, #0
	ldr	r1, [r7]
	ldr	r0, [r4, #0x10]
	cmp	r1, r0
	bhs	.L080E24B4
	movs	r2, #1
.L080E24B4:
	cmp	r2, #0
	beq	.L080E24BA
.L080E24B8:
	adds	r4, r3, #0
.L080E24BA:
	mov	r0, ip
	ldr	r1, [r0, #4]
	eors	r1, r4
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080E24D6
	ldr	r1, [r4, #0x14]
	mov	r0, sl
	adds	r0, #0x14
	bl	func_080074C8
	adds	r4, r0, #0
	b	.L080E24DA
.L080E24D6:
	movs	r4, #1
	rsbs	r4, r4, #0
.L080E24DA:
	cmp	r4, #0
	blt	.L080E2538
	mov	r1, r8
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x18
	ldr	r1, [pc, #0x6c]
	ldr	r3, [sp]
	ands	r3, r1
	orrs	r3, r0
	ldr	r0, [pc, #0x68]
	ands	r6, r0
	lsls	r1, r6, #0x10
	ldr	r0, [pc, #0x68]
	ands	r3, r0
	orrs	r3, r1
	str	r3, [sp]
	mov	r1, sb
	lsls	r0, r1, #0x16
	lsrs	r0, r0, #0x16
	ldr	r1, [pc, #0x5c]
	mov	r5, sp
	ldr	r2, [sp, #4]
	ands	r2, r1
	orrs	r2, r0
	lsls	r0, r4, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r1, [pc, #0x4c]
	ands	r2, r1
	orrs	r2, r0
	str	r2, [sp, #4]
	ldr	r0, [sp, #0x10]
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L080E2538
	lsls	r0, r2, #3
	adds	r0, #4
	ldr	r1, [sp, #0x10]
	adds	r0, r1, r0
	str	r3, [r0]
	ldrh	r1, [r5, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	ldr	r1, [sp, #0x10]
	strb	r0, [r1]
.L080E2538:
	ldr	r3, [sp, #0x24]
	ldr	r0, [sp, #0x20]
	cmp	r3, r0
	beq	.L080E2542
	b	.L080E2384
.L080E2542:
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFF00
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFC00
	.word	0xFFFF0FFF
	.size func_080E236C, .-func_080E236C

@ ============================================================
@ func_080E2580   stan 0x080E2DC8   ours 0x080E2568 (rom 0x0E2568)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2580
	.type func_080E2580, %function
func_080E2580:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	bl	func_0800787C
	adds	r4, r6, #4
	movs	r5, #0
	str	r5, [r4, #4]
	movs	r0, #0x18
	bl	malloc
	cmp	r0, #0
	bne	.L080E2588
	movs	r0, #0x18
	bl	func_080D3378
.L080E2588:
	str	r0, [r4, #4]
	str	r5, [r4, #8]
	str	r5, [r4, #0xc]
	strb	r5, [r0]
	str	r5, [r0, #4]
	ldr	r0, [r4, #4]
	str	r0, [r0, #8]
	ldr	r0, [r4, #4]
	str	r0, [r0, #0xc]
	adds	r0, r6, #0
	adds	r0, #0x14
	bl	sub_08007130
	adds	r4, r6, #0
	adds	r4, #0x18
	str	r5, [r4, #4]
	movs	r0, #0x18
	bl	malloc
	cmp	r0, #0
	bne	.L080E25B8
	movs	r0, #0x18
	bl	func_080D3378
.L080E25B8:
	str	r0, [r4, #4]
	str	r5, [r4, #8]
	str	r5, [r4, #0xc]
	strb	r5, [r0]
	str	r5, [r0, #4]
	ldr	r0, [r4, #4]
	str	r0, [r0, #8]
	ldr	r0, [r4, #4]
	str	r0, [r0, #0xc]
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x1C04B530
	.word	0x480A1C0D
	.word	0x68A160E0
	.word	0xD0072900
	.word	0x18884A08
	.word	0x68826800
	.word	0x21031C08
	.word	0xFD6CF7F0
	.word	0x1C291C20
	.word	0xF864F726
	.word	0xBC01BC30
	.word	0x00004700
	.word	0x080E4E68
	.word	0x000005B4
	.size func_080E2580, .-func_080E2580

@ ============================================================
@ sub_080E260C   no stan match   ours 0x080E260C (rom 0x0E260C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E260C
	.type sub_080E260C, %function
sub_080E260C:
	push	{lr}
	bl	func_080086C4
	pop	{r0}
	bx	r0
	.size sub_080E260C, .-sub_080E260C

@ ============================================================
@ func_080E2630   stan 0x080E2E78   ours 0x080E2618 (rom 0x0E2618)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2630
	.type func_080E2630, %function
func_080E2630:
.L080E2618:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r1, #0
	cmp	r4, #0
	beq	.L080E263C
.L080E2622:
	ldr	r1, [r4, #0xc]
	adds	r0, r6, #0
	bl	.L080E2618
	ldr	r5, [r4, #8]
	cmp	r4, #0
	beq	.L080E2636
	adds	r0, r4, #0
	bl	free
.L080E2636:
	adds	r4, r5, #0
	cmp	r4, #0
	bne	.L080E2622
.L080E263C:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E2630, .-func_080E2630

@ ============================================================
@ func_080E265C   stan 0x080E2EA4   ours 0x080E2644 (rom 0x0E2644)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E265C
	.type func_080E265C, %function
func_080E265C:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r6, r1, #0
	ldr	r4, [sp, #0x14]
	adds	r5, r3, #0
	ldr	r0, [r6, #4]
	cmp	r5, r0
	beq	.L080E267E
	ldr	r0, [sp, #0x18]
	cmp	r0, #0
	bne	.L080E26BE
	cmp	r2, #0
	bne	.L080E267E
	adds	r2, r5, #0
	adds	r2, #0x10
	movs	r3, #0
	ldrb	r1, [r4]
	ldrb	r0, [r5, #0x10]
	cmp	r1, r0
	blo	.L080E2678
	cmp	r0, r1
	blo	.L080E267A
	ldrb	r0, [r4, #1]
	ldrb	r2, [r2, #1]
	cmp	r0, r2
	bhs	.L080E267A
.L080E2678:
	movs	r3, #1
.L080E267A:
	cmp	r3, #0
	beq	.L080E26BE
.L080E267E:
	movs	r0, #0x18
	bl	malloc
	adds	r1, r0, #0
	cmp	r1, #0
	bne	.L080E2692
	movs	r0, #0x18
	bl	func_080D3378
	adds	r1, r0, #0
.L080E2692:
	adds	r2, r1, #0
	adds	r2, #0x10
	cmp	r2, #0
	beq	.L080E26A2
	ldr	r0, [r4]
	str	r0, [r1, #0x10]
	ldrb	r0, [r4, #4]
	strb	r0, [r2, #4]
.L080E26A2:
	adds	r4, r1, #0
	str	r4, [r5, #8]
	ldr	r1, [r6, #4]
	cmp	r5, r1
	bne	.L080E26B4
	str	r4, [r5, #4]
	ldr	r0, [r6, #4]
	str	r4, [r0, #0xc]
	b	.L080E26F0
.L080E26B4:
	ldr	r0, [r1, #8]
	cmp	r5, r0
	bne	.L080E26F0
	str	r4, [r1, #8]
	b	.L080E26F0
.L080E26BE:
	movs	r0, #0x18
	bl	malloc
	adds	r1, r0, #0
	cmp	r1, #0
	bne	.L080E26D2
	movs	r0, #0x18
	bl	func_080D3378
	adds	r1, r0, #0
.L080E26D2:
	adds	r2, r1, #0
	adds	r2, #0x10
	cmp	r2, #0
	beq	.L080E26E2
	ldr	r0, [r4]
	str	r0, [r1, #0x10]
	ldrb	r0, [r4, #4]
	strb	r0, [r2, #4]
.L080E26E2:
	adds	r4, r1, #0
	str	r4, [r5, #0xc]
	ldr	r1, [r6, #4]
	ldr	r0, [r1, #0xc]
	cmp	r5, r0
	bne	.L080E26F0
	str	r4, [r1, #0xc]
.L080E26F0:
	str	r5, [r4, #4]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r0, [r4, #0xc]
	ldr	r1, [r6, #4]
	adds	r1, #4
	adds	r0, r4, #0
	bl	func_080E1998
	ldr	r0, [r6, #8]
	adds	r0, #1
	str	r0, [r6, #8]
	str	r4, [r7]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E265C, .-func_080E265C

@ ============================================================
@ func_080E272C   stan 0x080E2F74   ours 0x080E2714 (rom 0x0E2714)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E272C
	.type func_080E272C, %function
func_080E272C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	mov	r8, r1
	adds	r6, r2, #0
	ldr	r5, [r1, #4]
	ldr	r4, [r5, #4]
	movs	r0, #1
	cmp	r4, #0
	beq	.L080E275C
	ldrb	r2, [r6]
.L080E2730:
	adds	r5, r4, #0
	adds	r1, r5, #0
	adds	r1, #0x10
	movs	r3, #0
	ldrb	r0, [r5, #0x10]
	cmp	r2, r0
	blo	.L080E274A
	cmp	r0, r2
	blo	.L080E274C
	ldrb	r0, [r6, #1]
	ldrb	r1, [r1, #1]
	cmp	r0, r1
	bhs	.L080E274C
.L080E274A:
	movs	r3, #1
.L080E274C:
	adds	r0, r3, #0
	cmp	r0, #0
	beq	.L080E2756
	ldr	r4, [r4, #8]
	b	.L080E2758
.L080E2756:
	ldr	r4, [r4, #0xc]
.L080E2758:
	cmp	r4, #0
	bne	.L080E2730
.L080E275C:
	str	r5, [sp, #8]
	cmp	r0, #0
	beq	.L080E2796
	mov	r1, r8
	ldr	r0, [r1, #4]
	ldr	r0, [r0, #8]
	str	r0, [sp, #0xc]
	movs	r1, #0
	cmp	r5, r0
	bne	.L080E2772
	movs	r1, #1
.L080E2772:
	cmp	r1, #0
	beq	.L080E278E
	str	r6, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	add	r0, sp, #0x10
	mov	r1, r8
	adds	r2, r4, #0
	adds	r3, r5, #0
	bl	func_080E265C
	movs	r1, #1
	ldr	r0, [sp, #0x10]
	b	.L080E27D6
.L080E278E:
	adds	r0, r5, #0
	bl	func_080E1B0C
	str	r0, [sp, #8]
.L080E2796:
	ldr	r0, [sp, #8]
	adds	r3, r0, #0
	adds	r3, #0x10
	movs	r1, #0
	mov	sb, r1
	ldrb	r2, [r0, #0x10]
	ldrb	r1, [r6]
	mov	ip, r0
	cmp	r2, r1
	blo	.L080E27B6
	cmp	r1, r2
	blo	.L080E27BA
	ldrb	r0, [r3, #1]
	ldrb	r1, [r6, #1]
	cmp	r0, r1
	bhs	.L080E27BA
.L080E27B6:
	movs	r0, #1
	mov	sb, r0
.L080E27BA:
	mov	r0, sb
	cmp	r0, #0
	beq	.L080E27DC
	str	r6, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	add	r0, sp, #0xc
	mov	r1, r8
	adds	r2, r4, #0
	adds	r3, r5, #0
	bl	func_080E265C
	movs	r1, #1
	ldr	r0, [sp, #0xc]
.L080E27D6:
	str	r0, [r7]
	strb	r1, [r7, #4]
	b	.L080E27E2
.L080E27DC:
	mov	r1, ip
	str	r1, [r7]
	strb	r0, [r7, #4]
.L080E27E2:
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E272C, .-func_080E272C

@ ============================================================
@ func_080E280C   stan 0x080E3054   ours 0x080E27F4 (rom 0x0E27F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E280C
	.type func_080E280C, %function
func_080E280C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
	adds	r7, r0, #0
	adds	r6, r1, #0
	mov	sl, r2
	adds	r4, r3, #0
	ldr	r1, [r6, #4]
	ldr	r2, [r2]
	ldr	r0, [r1, #8]
	cmp	r2, r0
	bne	.L080E28EC
	ldr	r0, [r6, #8]
	cmp	r0, #0
	bne	.L080E2826
	add	r0, sp, #8
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080E272C
	ldr	r0, [sp, #8]
	b	.L080E2A72
.L080E2826:
	movs	r0, #0x10
	adds	r0, r0, r2
	mov	ip, r0
	movs	r1, #0
	mov	sb, r1
	ldrb	r0, [r4]
	adds	r3, r0, #0
	ldrb	r1, [r2, #0x10]
	adds	r5, r2, #0
	mov	r8, r0
	cmp	r3, r1
	blo	.L080E284C
	cmp	r1, r3
	blo	.L080E2850
	ldrb	r0, [r4, #1]
	mov	r2, ip
	ldrb	r2, [r2, #1]
	cmp	r0, r2
	bhs	.L080E2850
.L080E284C:
	movs	r0, #1
	mov	sb, r0
.L080E2850:
	mov	r1, sb
	cmp	r1, #0
	beq	.L080E2864
	str	r4, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	adds	r2, r5, #0
	b	.L080E2A42
.L080E2864:
	adds	r3, r5, #0
	adds	r3, #0x10
	movs	r1, #0
	ldrb	r2, [r5, #0x10]
	mov	r0, r8
	cmp	r2, r0
	blo	.L080E287E
	cmp	r0, r2
	blo	.L080E2880
	ldrb	r0, [r3, #1]
	ldrb	r2, [r4, #1]
	cmp	r0, r2
	bhs	.L080E2880
.L080E287E:
	movs	r1, #1
.L080E2880:
	cmp	r1, #0
	bne	.L080E2888
	str	r5, [r7]
	b	.L080E2A74
.L080E2888:
	str	r5, [sp, #8]
	adds	r0, r5, #0
	bl	func_080E22E0
	adds	r2, r0, #0
	str	r2, [sp, #8]
	ldr	r0, [r6, #4]
	cmp	r2, r0
	bne	.L080E28A4
	mov	r0, sl
	ldr	r3, [r0]
	str	r4, [sp]
	str	r3, [sp, #4]
	b	.L080E291E
.L080E28A4:
	adds	r3, r2, #0
	adds	r3, #0x10
	movs	r1, #0
	mov	r8, r1
	ldrb	r1, [r4]
	ldrb	r0, [r2, #0x10]
	adds	r5, r2, #0
	cmp	r1, r0
	blo	.L080E28C2
	cmp	r0, r1
	blo	.L080E28C6
	ldrb	r0, [r4, #1]
	ldrb	r3, [r3, #1]
	cmp	r0, r3
	bhs	.L080E28C6
.L080E28C2:
	movs	r2, #1
	mov	r8, r2
.L080E28C6:
	mov	r0, r8
	cmp	r0, #0
	bne	.L080E28CE
	b	.L080E2A66
.L080E28CE:
	mov	r1, sl
	ldr	r3, [r1]
	ldr	r0, [r3, #0xc]
	cmp	r0, #0
	bne	.L080E28DE
	str	r4, [sp]
	str	r3, [sp, #4]
	b	.L080E291E
.L080E28DE:
	str	r4, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	adds	r2, r5, #0
	b	.L080E2A42
.L080E28EC:
	cmp	r2, r1
	bne	.L080E2938
	ldr	r0, [r2, #0xc]
	adds	r2, r0, #0
	adds	r2, #0x10
	movs	r3, #0
	ldrb	r0, [r0, #0x10]
	ldrb	r1, [r4]
	cmp	r0, r1
	blo	.L080E290C
	cmp	r1, r0
	blo	.L080E290E
	ldrb	r0, [r2, #1]
	ldrb	r2, [r4, #1]
	cmp	r0, r2
	bhs	.L080E290E
.L080E290C:
	movs	r3, #1
.L080E290E:
	cmp	r3, #0
	beq	.L080E292A
	ldr	r0, [r6, #4]
	ldr	r3, [r0, #0xc]
	str	r4, [sp]
	mov	r1, sl
	ldr	r0, [r1]
	str	r0, [sp, #4]
.L080E291E:
	adds	r0, r7, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080E265C
	b	.L080E2A74
.L080E292A:
	add	r0, sp, #8
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080E272C
	ldr	r0, [sp, #8]
	b	.L080E2A72
.L080E2938:
	str	r2, [sp, #8]
	adds	r0, r2, #0
	bl	func_080E1B0C
	str	r0, [sp, #8]
	mov	r2, sl
	ldr	r0, [r2]
	adds	r2, r0, #0
	adds	r2, #0x10
	movs	r3, #0
	ldrb	r1, [r4]
	ldrb	r0, [r0, #0x10]
	cmp	r1, r0
	blo	.L080E2960
	cmp	r0, r1
	blo	.L080E2962
	ldrb	r0, [r4, #1]
	ldrb	r2, [r2, #1]
	cmp	r0, r2
	bhs	.L080E2962
.L080E2960:
	movs	r3, #1
.L080E2962:
	mov	sb, r3
	cmp	r3, #0
	beq	.L080E299E
	ldr	r0, [sp, #8]
	adds	r3, r0, #0
	adds	r3, #0x10
	movs	r1, #0
	mov	r8, r1
	ldrb	r2, [r0, #0x10]
	ldrb	r1, [r4]
	adds	r5, r0, #0
	cmp	r2, r1
	blo	.L080E2988
	cmp	r1, r2
	blo	.L080E298C
	ldrb	r0, [r3, #1]
	ldrb	r2, [r4, #1]
	cmp	r0, r2
	bhs	.L080E298C
.L080E2988:
	movs	r0, #1
	mov	r8, r0
.L080E298C:
	mov	r1, r8
	cmp	r1, #0
	beq	.L080E299E
	ldr	r0, [r5, #0xc]
	cmp	r0, #0
	beq	.L080E2A38
	mov	r2, sl
	ldr	r3, [r2]
	b	.L080E2A4A
.L080E299E:
	mov	r1, sl
	ldr	r0, [r1]
	str	r0, [sp, #0xc]
	bl	func_080E22E0
	str	r0, [sp, #0xc]
	movs	r0, #1
	mov	r1, sb
	eors	r1, r0
	mov	r2, sb
	cmp	r2, #0
	bne	.L080E2A5C
	mov	r1, sl
	ldr	r0, [r1]
	movs	r2, #0x10
	adds	r2, r2, r0
	mov	ip, r2
	movs	r2, #0
	mov	r1, sp
	strb	r2, [r1, #0x18]
	ldrb	r1, [r4]
	ldrb	r3, [r0, #0x10]
	adds	r2, r1, #0
	adds	r5, r0, #0
	mov	r8, r1
	cmp	r3, r2
	blo	.L080E29E2
	cmp	r2, r3
	blo	.L080E29E8
	mov	r1, ip
	ldrb	r0, [r1, #1]
	ldrb	r2, [r4, #1]
	cmp	r0, r2
	bhs	.L080E29E8
.L080E29E2:
	movs	r1, #1
	mov	r0, sp
	strb	r1, [r0, #0x18]
.L080E29E8:
	mov	r2, sp
	ldrb	r2, [r2, #0x18]
	adds	r1, r2, #0
	mov	r0, sb
	cmp	r0, #0
	bne	.L080E2A5C
	cmp	r1, #0
	beq	.L080E2A5C
	ldr	r0, [r6, #4]
	ldr	r3, [sp, #0xc]
	cmp	r3, r0
	beq	.L080E2A32
	movs	r2, #0x10
	adds	r2, r2, r3
	mov	ip, r2
	movs	r2, #0
	mov	r0, sp
	strb	r2, [r0, #0x1c]
	mov	r0, r8
	ldrb	r2, [r3, #0x10]
	cmp	r0, r2
	blo	.L080E2A24
	cmp	r2, r0
	blo	.L080E2A2A
	ldrb	r0, [r4, #1]
	mov	r8, r0
	mov	r2, ip
	ldrb	r2, [r2, #1]
	cmp	r8, r2
	bhs	.L080E2A2A
.L080E2A24:
	movs	r2, #1
	mov	r0, sp
	strb	r2, [r0, #0x1c]
.L080E2A2A:
	mov	r0, sp
	ldrb	r0, [r0, #0x1c]
	cmp	r0, #0
	beq	.L080E2A5C
.L080E2A32:
	ldr	r0, [r5, #0xc]
	cmp	r0, #0
	bne	.L080E2A4A
.L080E2A38:
	str	r4, [sp]
	str	r5, [sp, #4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	movs	r2, #0
.L080E2A42:
	adds	r3, r5, #0
	bl	func_080E265C
	b	.L080E2A74
.L080E2A4A:
	str	r4, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	adds	r2, r3, #0
	bl	func_080E265C
	b	.L080E2A74
.L080E2A5C:
	cmp	sb, r1
	bne	.L080E2A66
	mov	r1, sl
	ldr	r0, [r1]
	b	.L080E2A72
.L080E2A66:
	add	r0, sp, #0x10
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080E272C
	ldr	r0, [sp, #0x10]
.L080E2A72:
	str	r0, [r7]
.L080E2A74:
	adds	r0, r7, #0
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E280C, .-func_080E280C

@ ============================================================
@ sub_080E2A88   no stan match   ours 0x080E2A88 (rom 0x0E2A88)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E2A88
	.type sub_080E2A88, %function
sub_080E2A88:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r0, #0
	mov	r8, r1
	movs	r0, #0xee
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.L080E2AB8
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #4]
	adds	r0, r4, #0
	bl	func_080E2630
	ldr	r0, [r4, #4]
	str	r0, [r0, #8]
	ldr	r0, [r4, #4]
	movs	r1, #0
	str	r1, [r0, #4]
	ldr	r0, [r4, #4]
	str	r0, [r0, #0xc]
	str	r1, [r4, #8]
.L080E2AB8:
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.L080E2AC2
	bl	free
.L080E2AC2:
	movs	r1, #0xe6
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r2, [r0, #4]
	ldr	r1, [r0]
	adds	r4, r5, #0
	adds	r4, #0x20
	adds	r6, r5, #0
	adds	r6, #0x1c
	adds	r7, r5, #0
	adds	r7, #0x18
	cmp	r1, r2
	beq	.L080E2AE2
.L080E2ADC:
	adds	r1, #0x1c
	cmp	r1, r2
	bne	.L080E2ADC
.L080E2AE2:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E2AEC
	bl	free
.L080E2AEC:
	movs	r0, #0xce
	lsls	r0, r0, #1
	adds	r1, r5, r0
	ldr	r0, [pc, #0x40]
	str	r0, [r1]
	str	r0, [r5, #0x28]
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0807532C
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_0803C564
	adds	r0, r7, #0
	movs	r1, #2
	bl	func_08050A98
	ldr	r1, [r5, #0xc]
	cmp	r1, #0
	beq	.L080E2B22
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E2B22:
	adds	r0, r5, #0
	mov	r1, r8
	bl	func_080086C4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size sub_080E2A88, .-sub_080E2A88

@ ============================================================
@ func_080E2B50   stan 0x080E3398   ours 0x080E2B38 (rom 0x0E2B38)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2B50
	.type func_080E2B50, %function
func_080E2B50:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r7, r2, #0
	subs	r1, r1, r6
	asrs	r3, r1, #2
.L080E2B42:
	cmp	r3, #0
	ble	.L080E2B68
	asrs	r2, r3, #1
	lsls	r0, r2, #2
	adds	r4, r6, r0
	movs	r5, #0
	ldr	r1, [r4]
	ldr	r0, [r7]
	cmp	r1, r0
	bhs	.L080E2B58
	movs	r5, #1
.L080E2B58:
	cmp	r5, #0
	beq	.L080E2B64
	adds	r6, r4, #4
	subs	r0, r3, r2
	subs	r3, r0, #1
	b	.L080E2B42
.L080E2B64:
	adds	r3, r2, #0
	b	.L080E2B42
.L080E2B68:
	adds	r0, r6, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x1C05B570
	.word	0x21A61C0E
	.word	0x18680109
	.word	0x28006800
	.word	0xF7ECD001
	.word	0x4A26FFAF
	.word	0x686118AC
	.word	0xF7241C20
	.word	0x1C20FC2B
	.word	0xF7242102
	.word	0x2083FAF9
	.word	0x182C0100
	.word	0x1C206861
	.word	0xF844F725
	.word	0x21021C20
	.word	0xFF20F724
	.word	0x186C491C
	.word	0x1C206861
	.word	0xFC16F724
	.word	0x21021C20
	.word	0xFAE4F724
	.word	0x01122282
	.word	0x686118AC
	.word	0xF7251C20
	.word	0x1C20F82F
	.word	0xF7242102
	.word	0x4813FF0B
	.word	0x6861182C
	.word	0xF7241C20
	.word	0x1C20FC01
	.word	0xF7242102
	.word	0x2181FACF
	.word	0x186C0109
	.word	0x1C206861
	.word	0xF81AF725
	.word	0x21021C20
	.word	0xFEF6F724
	.word	0x18A84A09
	.word	0x60014909
	.word	0x18A83A30
	.word	0x1C286001
	.word	0xF7251C31
	.word	0xBC70FD55
	.word	0x4700BC01
	.word	0x00000838
	.word	0x00000828
	.word	0x00000818
	.word	0x00000744
	.word	0x080E4E68
	.size func_080E2B50, .-func_080E2B50

@ ============================================================
@ func_080E2C4C   stan 0x080E3494   ours 0x080E2C34 (rom 0x0E2C34)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2C4C
	.type func_080E2C4C, %function
func_080E2C4C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	sub_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldrb	r3, [r4, #0xc]
	bl	func_0809203C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080E2C72
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E2C72:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E2C4C, .-func_080E2C4C

@ ============================================================
@ func_080E2C94   stan 0x080E34DC   ours 0x080E2C7C (rom 0x0E2C7C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2C94
	.type func_080E2C94, %function
func_080E2C94:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080E2C94
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E2C94:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080E2C94, .-func_080E2C94

@ ============================================================
@ func_080E2CBC   stan 0x080E3504   ours 0x080E2CA4 (rom 0x0E2CA4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2CBC
	.type func_080E2CBC, %function
func_080E2CBC:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r7, r1, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E2CB8
	movs	r1, #3
	bl	func_080CDE14
.L080E2CB8:
	adds	r0, r6, #0
	adds	r0, #0x90
	ldr	r5, [r0]
	cmp	r5, #0
	beq	.L080E2CF2
	adds	r4, r5, #0
	adds	r4, #0x74
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0x8c]
	str	r0, [r5, #4]
	adds	r0, r5, #0
	bl	sub_08000608
.L080E2CF2:
	adds	r0, r6, #0
	adds	r0, #0x8c
	ldr	r5, [r0]
	cmp	r5, #0
	beq	.L080E2D2C
	ldr	r0, [pc, #0x78]
	str	r0, [r5, #0x24]
	adds	r4, r5, #0
	adds	r4, #0x1c
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r0, r5, #0
	bl	sub_08000608
.L080E2D2C:
	adds	r0, r6, #0
	adds	r0, #0x80
	movs	r1, #2
	bl	func_08050A98
	ldr	r1, [r6, #0x7c]
	cmp	r1, #0
	beq	.L080E2D4E
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E2D4E:
	ldr	r1, [r6, #0x78]
	cmp	r1, #0
	beq	.L080E2D66
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E2D66:
	ldr	r0, [pc, #0x10]
	str	r0, [r6, #0x10]
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080086C4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080E2CBC, .-func_080E2CBC

@ ============================================================
@ func_080E2D94   stan 0x080E35DC   ours 0x080E2D7C (rom 0x0E2D7C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2D94
	.type func_080E2D94, %function
func_080E2D94:
	push	{lr}
	subs	r0, #8
	bl	func_08092DD4
	pop	{r0}
	bx	r0
	.size func_080E2D94, .-func_080E2D94

@ ============================================================
@ func_080E2DA0   stan 0x080E35E8   ours 0x080E2D88 (rom 0x0E2D88)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2DA0
	.type func_080E2DA0, %function
func_080E2DA0:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0xe4
	lsls	r0, r0, #1
	adds	r4, r4, r0
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x39
	bl	func_08050E50
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFE70
	.size func_080E2DA0, .-func_080E2DA0

@ ============================================================
@ func_080E2DC8   stan 0x080E3610   ours 0x080E2DB0 (rom 0x0E2DB0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2DC8
	.type func_080E2DC8, %function
func_080E2DC8:
	push	{lr}
	subs	r0, #8
	bl	sub_080088D4
	movs	r1, #2
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r0, r0, #0
	lsrs	r0, r0, #0x1f
	pop	{r1}
	bx	r1
	.size func_080E2DC8, .-func_080E2DC8

@ ============================================================
@ func_080E2DE0   stan 0x080E3628   ours 0x080E2DC8 (rom 0x0E2DC8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2DE0
	.type func_080E2DE0, %function
func_080E2DE0:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0xe4
	lsls	r0, r0, #1
	adds	r4, r4, r0
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x38
	bl	func_08050E50
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFEBC
	.size func_080E2DE0, .-func_080E2DE0

@ ============================================================
@ func_080E2E08   stan 0x080E3650   ours 0x080E2DF0 (rom 0x0E2DF0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2E08
	.type func_080E2E08, %function
func_080E2E08:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0xe4
	lsls	r0, r0, #1
	adds	r4, r4, r0
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x38
	bl	func_08050E50
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFEDC
	.size func_080E2E08, .-func_080E2E08

@ ============================================================
@ func_080E2E30   stan 0x080E3678   ours 0x080E2E18 (rom 0x0E2E18)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2E30
	.type func_080E2E30, %function
func_080E2E30:
	push	{r4, lr}
	adds	r2, r0, #0
	movs	r1, #0xf6
	lsls	r1, r1, #2
	adds	r0, r2, r1
	movs	r1, #0
	str	r1, [r0]
	movs	r3, #0xf7
	lsls	r3, r3, #2
	adds	r0, r2, r3
	str	r1, [r0]
	movs	r0, #0xe4
	lsls	r0, r0, #1
	adds	r4, r2, r0
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x3a
	bl	func_08050E50
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFEF4
	.size func_080E2E30, .-func_080E2E30

@ ============================================================
@ func_080E2E6C   stan 0x080E36B4   ours 0x080E2E54 (rom 0x0E2E54)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2E6C
	.type func_080E2E6C, %function
func_080E2E6C:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	movs	r6, #0
	movs	r1, #0xf7
	lsls	r1, r1, #2
	adds	r4, r0, r1
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L080E2E6C
	cmp	r1, #1
	beq	.L080E2EA0
	b	.L080E2EC6
.L080E2E6C:
	movs	r1, #0xe4
	lsls	r1, r1, #1
	adds	r5, r0, r1
	adds	r0, r5, #0
	bl	sub_08050AC0
	cmp	r0, #3
	bne	.L080E2EC6
	movs	r0, #1
	str	r0, [r4]
	ldr	r1, [pc, #0x10]
	ldr	r2, [pc, #0x14]
	ldr	r3, [pc, #0x14]
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	adds	r0, r5, #0
	bl	func_08050BBC
	b	.L080E2EC6
	.word	0x080FFF24
	.word	0x080FFF2C
	.word	0x080FFF34
.L080E2EA0:
	movs	r1, #0xe4
	lsls	r1, r1, #1
	adds	r4, r0, r1
	adds	r0, r4, #0
	bl	sub_08050AC0
	cmp	r0, #3
	bne	.L080E2EC6
	adds	r0, r4, #0
	bl	func_08050B7C
	cmp	r0, #1
	beq	.L080E2EC0
	cmp	r0, #2
	beq	.L080E2EC4
	b	.L080E2EC6
.L080E2EC0:
	movs	r6, #2
	b	.L080E2EC6
.L080E2EC4:
	movs	r6, #3
.L080E2EC6:
	adds	r0, r6, #0
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x00004770
	.size func_080E2E6C, .-func_080E2E6C

@ ============================================================
@ func_080E2EEC   stan 0x080E3734   ours 0x080E2ED4 (rom 0x0E2ED4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2EEC
	.type func_080E2EEC, %function
func_080E2EEC:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0xe4
	lsls	r0, r0, #1
	adds	r4, r4, r0
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x38
	bl	func_08050E50
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFF3C
	.size func_080E2EEC, .-func_080E2EEC

@ ============================================================
@ func_080E2F14   stan 0x080E375C   ours 0x080E2EFC (rom 0x0E2EFC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2F14
	.type func_080E2F14, %function
func_080E2F14:
	push	{lr}
	subs	r0, #8
	bl	sub_080088D4
	movs	r1, #2
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r0, r0, #0
	lsrs	r0, r0, #0x1f
	pop	{r1}
	bx	r1
	.size func_080E2F14, .-func_080E2F14

@ ============================================================
@ func_080E2F2C   stan 0x080E3774   ours 0x080E2F14 (rom 0x0E2F14)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2F2C
	.type func_080E2F2C, %function
func_080E2F2C:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0xe4
	lsls	r0, r0, #1
	adds	r4, r4, r0
	ldr	r1, [pc, #0x14]
	adds	r0, r4, #0
	bl	func_08050B18
	adds	r0, r4, #0
	movs	r1, #0x38
	bl	func_08050E50
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFF74
	.word	0x00004770
	.size func_080E2F2C, .-func_080E2F2C

@ ============================================================
@ func_080E2F54   stan 0x080E379C   ours 0x080E2F3C (rom 0x0E2F3C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2F54
	.type func_080E2F54, %function
func_080E2F54:
	push	{r4, lr}
	adds	r2, r0, #0
	movs	r1, #0xf6
	lsls	r1, r1, #2
	adds	r0, r2, r1
	movs	r1, #0
	str	r1, [r0]
	movs	r3, #0xf7
	lsls	r3, r3, #2
	adds	r0, r2, r3
	str	r1, [r0]
	movs	r0, #0xe4
	lsls	r0, r0, #1
	adds	r4, r2, r0
	ldr	r1, [pc, #0x14]
	adds	r0, r4, #0
	bl	func_08050B18
	adds	r0, r4, #0
	movs	r1, #0x3a
	bl	func_08050E50
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFF8C
	.size func_080E2F54, .-func_080E2F54

@ ============================================================
@ func_080E2F94   stan 0x080E37DC   ours 0x080E2F74 (rom 0x0E2F74)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E2F94
	.type func_080E2F94, %function
func_080E2F94:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r1, r0, #0
	movs	r4, #0
	movs	r0, #0xf7
	lsls	r0, r0, #2
	adds	r2, r1, r0
	ldr	r0, [r2]
	cmp	r0, #0
	beq	.L080E2F8E
	cmp	r0, #1
	beq	.L080E2FC0
	b	.L080E2FE6
.L080E2F8E:
	movs	r3, #0xea
	lsls	r3, r3, #1
	adds	r0, r1, r3
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L080E2FE6
	movs	r0, #1
	str	r0, [r2]
	movs	r2, #0xe4
	lsls	r2, r2, #1
	adds	r0, r1, r2
	ldr	r1, [pc, #0x10]
	ldr	r2, [pc, #0x14]
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	str	r4, [sp, #0xc]
	movs	r3, #0
	bl	func_08050B98
	b	.L080E2FE6
	.word	0x080FFF2C
	.word	0x080FFF34
.L080E2FC0:
	movs	r3, #0xea
	lsls	r3, r3, #1
	adds	r0, r1, r3
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L080E2FE6
	movs	r2, #0xe4
	lsls	r2, r2, #1
	adds	r0, r1, r2
	bl	func_08050B7C
	cmp	r0, #1
	beq	.L080E2FE0
	cmp	r0, #2
	beq	.L080E2FE4
	b	.L080E2FE6
.L080E2FE0:
	movs	r4, #2
	b	.L080E2FE6
.L080E2FE4:
	movs	r4, #3
.L080E2FE6:
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x00004770
	.size func_080E2F94, .-func_080E2F94

@ ============================================================
@ func_080E3014   stan 0x080E385C   ours 0x080E2FF4 (rom 0x0E2FF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3014
	.type func_080E3014, %function
func_080E3014:
	push	{lr}
	subs	r0, #8
	bl	sub_080088CC
	pop	{r1}
	bx	r1
	.size func_080E3014, .-func_080E3014

@ ============================================================
@ func_080E3020   stan 0x080E3868   ours 0x080E3000 (rom 0x0E3000)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3020
	.type func_080E3020, %function
func_080E3020:
	push	{lr}
	subs	r0, #8
	bl	sub_080088D4
	pop	{r1}
	bx	r1
	.size func_080E3020, .-func_080E3020

@ ============================================================
@ func_080E302C   stan 0x080E3874   ours 0x080E300C (rom 0x0E300C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E302C
	.type func_080E302C, %function
func_080E302C:
	push	{lr}
	adds	r2, r0, #0
	movs	r1, #0xdc
	lsls	r1, r1, #1
	adds	r0, r2, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080E302E
	adds	r1, #3
	adds	r0, r2, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080E302A
	movs	r0, #0
	b	.L080E3042
.L080E302A:
	movs	r0, #1
	b	.L080E3042
.L080E302E:
	ldr	r0, [r2]
	ldr	r1, [r0, #0x4c]
	adds	r0, r2, #0
	bl	sub_080D30C8
	movs	r1, #0
	cmp	r0, #0
	bne	.L080E3040
	movs	r1, #1
.L080E3040:
	adds	r0, r1, #0
.L080E3042:
	pop	{r1}
	bx	r1
	.size func_080E302C, .-func_080E302C

@ ============================================================
@ func_080E3068   stan 0x080E38B0   ours 0x080E3048 (rom 0x0E3048)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3068
	.type func_080E3068, %function
func_080E3068:
	push	{lr}
	adds	r1, r0, #0
	movs	r2, #0xdc
	lsls	r2, r2, #1
	adds	r0, r1, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080E3060
	adds	r2, #2
	adds	r0, r1, r2
	ldrb	r0, [r0]
	b	.L080E3074
.L080E3060:
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #4]
	cmp	r2, #0
	beq	.L080E3072
	ldr	r0, [r1, #0x18]
	cmp	r2, r0
	beq	.L080E3072
	movs	r0, #1
	b	.L080E3074
.L080E3072:
	movs	r0, #0
.L080E3074:
	pop	{r1}
	bx	r1
	.size func_080E3068, .-func_080E3068

@ ============================================================
@ func_080E3098   stan 0x080E38E0   ours 0x080E3078 (rom 0x0E3078)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3098
	.type func_080E3098, %function
func_080E3098:
	push	{lr}
	adds	r2, r0, #0
	movs	r1, #0xdc
	lsls	r1, r1, #1
	adds	r0, r2, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080E3090
	adds	r1, #1
	adds	r0, r2, r1
	ldrb	r0, [r0]
	b	.L080E30A4
.L080E3090:
	ldr	r0, [r2]
	ldr	r1, [r0, #0x4c]
	adds	r0, r2, #0
	bl	sub_080D30C8
	cmp	r0, #0
	beq	.L080E30A2
	movs	r0, #0
	b	.L080E30A4
.L080E30A2:
	movs	r0, #1
.L080E30A4:
	pop	{r1}
	bx	r1
	.word	0x47702001
	.size func_080E3098, .-func_080E3098

@ ============================================================
@ sub_080E30AC   no stan match   ours 0x080E30AC (rom 0x0E30AC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E30AC
	.type sub_080E30AC, %function
sub_080E30AC:
	push	{lr}
	bl	func_080CFD78
	pop	{r0}
	bx	r0
	.size sub_080E30AC, .-sub_080E30AC

@ ============================================================
@ sub_080E30B8   no stan match   ours 0x080E30B8 (rom 0x0E30B8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E30B8
	.type sub_080E30B8, %function
sub_080E30B8:
	push	{lr}
	bl	func_080CFD28
	pop	{r0}
	bx	r0
	.size sub_080E30B8, .-sub_080E30B8

@ ============================================================
@ sub_080E30C4   no stan match   ours 0x080E30C4 (rom 0x0E30C4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E30C4
	.type sub_080E30C4, %function
sub_080E30C4:
	push	{lr}
	bl	func_080CFD94
	pop	{r0}
	bx	r0
	.size sub_080E30C4, .-sub_080E30C4

@ ============================================================
@ func_080E30F0   stan 0x080E3938   ours 0x080E30D0 (rom 0x0E30D0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E30F0
	.type func_080E30F0, %function
func_080E30F0:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r1, #0xdc
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080E3112
	ldr	r0, [r4]
	subs	r1, #0xb4
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsrs	r0, r0, #8
	movs	r1, #1
	ands	r1, r0
	cmp	r1, #0
	bne	.L080E311E
	ldr	r0, [r4]
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsrs	r0, r0, #8
	movs	r1, #2
	ands	r1, r0
	cmp	r1, #0
	bne	.L080E3122
.L080E3112:
	bl	sub_080CFF54
	cmp	r0, #0
	beq	.L080E311E
	cmp	r0, #0xb
	bne	.L080E3122
.L080E311E:
	movs	r0, #0
	b	.L080E3124
.L080E3122:
	movs	r0, #1
.L080E3124:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080E30F0, .-func_080E30F0

@ ============================================================
@ func_080E314C   stan 0x080E3994   ours 0x080E312C (rom 0x0E312C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E314C
	.type func_080E314C, %function
func_080E314C:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r1, #0xdc
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080E316E
	ldr	r0, [r4]
	subs	r1, #0xb0
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsrs	r0, r0, #8
	movs	r1, #1
	ands	r1, r0
	cmp	r1, #0
	bne	.L080E3176
	ldr	r0, [r4]
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsrs	r0, r0, #8
	movs	r1, #2
	ands	r1, r0
	cmp	r1, #0
	bne	.L080E3176
.L080E316E:
	bl	sub_080CFF54
	cmp	r0, #0xb
	beq	.L080E317A
.L080E3176:
	movs	r0, #0
	b	.L080E317C
.L080E317A:
	movs	r0, #1
.L080E317C:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080E314C, .-func_080E314C

@ ============================================================
@ func_080E31A4   stan 0x080E39EC   ours 0x080E3184 (rom 0x0E3184)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E31A4
	.type func_080E31A4, %function
func_080E31A4:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r1, #0xdc
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080E31CA
	ldr	r0, [r4]
	subs	r1, #0xb0
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsrs	r0, r0, #8
	movs	r1, #1
	ands	r1, r0
	cmp	r1, #0
	bne	.L080E31C6
	ldr	r0, [r4]
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsrs	r0, r0, #8
	movs	r1, #2
	ands	r1, r0
	cmp	r1, #0
	beq	.L080E31CA
.L080E31C6:
	movs	r0, #1
	b	.L080E31D6
.L080E31CA:
	bl	func_080D00EC
	adds	r1, r0, #0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L080E31D6:
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xF7ECB500
	.word	0xBC01FEA5
	.word	0x00004700
	.size func_080E31A4, .-func_080E31A4

@ ============================================================
@ sub_080E31E8   no stan match   ours 0x080E31E8 (rom 0x0E31E8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E31E8
	.type sub_080E31E8, %function
sub_080E31E8:
	push	{lr}
	bl	func_080D00B0
	pop	{r1}
	bx	r1
	.size sub_080E31E8, .-sub_080E31E8

@ ============================================================
@ func_080E3214   stan 0x080E3A5C   ours 0x080E31F4 (rom 0x0E31F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3214
	.type func_080E3214, %function
func_080E3214:
	push	{lr}
	adds	r0, r1, #0
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x18
	bl	func_080D007C
	pop	{r0}
	bx	r0
	.size func_080E3214, .-func_080E3214

@ ============================================================
@ func_080E3224   stan 0x080E3A6C   ours 0x080E3204 (rom 0x0E3204)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3224
	.type func_080E3224, %function
func_080E3224:
	push	{lr}
	adds	r0, r1, #0
	adds	r1, r2, #0
	adds	r2, r3, #0
	ldr	r3, [sp, #4]
	bl	func_080CFF90
	pop	{r0}
	bx	r0
	.size func_080E3224, .-func_080E3224

@ ============================================================
@ func_080E3238   stan 0x080E3A80   ours 0x080E3218 (rom 0x0E3218)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3238
	.type func_080E3238, %function
func_080E3238:
	push	{lr}
	movs	r0, #0
	bl	func_080CFE8C
	pop	{r0}
	bx	r0
	.size func_080E3238, .-func_080E3238

@ ============================================================
@ func_080E3244   stan 0x080E3A8C   ours 0x080E3224 (rom 0x0E3224)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3244
	.type func_080E3244, %function
func_080E3244:
	push	{lr}
	adds	r0, r1, #0
	adds	r1, r2, #0
	bl	func_080CFE7C
	pop	{r0}
	bx	r0
	.size func_080E3244, .-func_080E3244

@ ============================================================
@ func_080E3254   stan 0x080E3A9C   ours 0x080E3234 (rom 0x0E3234)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3254
	.type func_080E3254, %function
func_080E3254:
	push	{r4, lr}
	adds	r3, r0, #0
	cmp	r1, #4
	bhi	.L080E32F0
	lsls	r0, r1, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080E324C
	.word	0x080E3260
	.word	0x080E326C
	.word	0x080E3280
	.word	0x080E32A8
	.word	0x080E32D0
	.word	0x004020DC
	.word	0x20001819
	.word	0xE0417008
	.word	0x004921DC
	.word	0x22001858
	.word	0x70012101
	.word	0xE0374C00
	.word	0x000001B9
	.word	0x004921DC
	.word	0x22001858
	.word	0x70012101
	.word	0x19184C04
	.word	0x34017001
	.word	0x70011918
	.word	0x18584902
	.word	0x0000E027
	.word	0x000001B9
	.word	0x000001BB
	.word	0x005222DC
	.word	0x22001898
	.word	0x70012101
	.word	0x19184C04
	.word	0x34017001
	.word	0x70021918
	.word	0x18984A02
	.word	0xE0137001
	.word	0x000001B9
	.word	0x000001BB
	.word	0x006424DC
	.word	0x22001918
	.word	0x70012101
	.word	0x19183401
	.word	0x21DD7001
	.word	0x18580049
	.word	0x34027002
	.word	0x70021918
.L080E32F0:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080E3254, .-func_080E3254

@ ============================================================
@ func_080E3318   stan 0x080E3B60   ours 0x080E32F8 (rom 0x0E32F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3318
	.type func_080E3318, %function
func_080E3318:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r4]
	bl	sub_080CFB70
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08093D2C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E733C
	.size func_080E3318, .-func_080E3318

@ ============================================================
@ func_080E3338   stan 0x080E3B80   ours 0x080E3318 (rom 0x0E3318)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3338
	.type func_080E3338, %function
func_080E3338:
	push	{r4, r5, r6, lr}
	sub	sp, #0x28
	adds	r6, r0, #0
	cmp	r2, #0xf1
	beq	.L080E3348
	cmp	r2, #0xf1
	bgt	.L080E332C
	cmp	r2, #0xf0
	beq	.L080E3332
	b	.L080E33BA
.L080E332C:
	cmp	r2, #0xff
	beq	.L080E3360
	b	.L080E33BA
.L080E3332:
	ldrb	r0, [r1, #6]
	lsls	r1, r0, #3
	subs	r1, r1, r0
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r0, [pc, #4]
	adds	r5, r1, r0
	adds	r0, r5, #0
	b	.L080E338E
	.word	0x081005EA
.L080E3348:
	ldrb	r0, [r1, #7]
	lsls	r1, r0, #3
	subs	r1, r1, r0
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r0, [pc, #8]
	adds	r5, r1, r0
	adds	r0, r5, #0
	b	.L080E338E
	.word	0x06EF0000
	.byte	0x10
	.byte	0x08
.L080E3360:
	ldrh	r0, [r1, #4]
	cmp	r0, #0xab
	bhi	.L080E337A
	add	r4, sp, #0x20
	adds	r1, r0, #0
	subs	r1, #1
	adds	r0, r4, #0
	bl	sub_0800DC88
	adds	r0, r4, #0
	bl	sub_0800DC98
	b	.L080E338C
.L080E337A:
	add	r4, sp, #0x24
	ldrh	r1, [r1, #4]
	subs	r1, #0xac
	adds	r0, r4, #0
	bl	sub_0800DF30
	adds	r0, r4, #0
	bl	sub_0800DF38
.L080E338C:
	adds	r5, r0, #0
.L080E338E:
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E339A
	movs	r4, #0x1f
.L080E339A:
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r6]
	adds	r0, r6, #4
	mov	r1, sp
	bl	strcpy
	b	.L080E33C8
.L080E33BA:
	mov	r1, sp
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r6]
	adds	r0, r6, #4
	bl	strcpy
.L080E33C8:
	adds	r0, r6, #0
	add	sp, #0x28
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E3338, .-func_080E3338

@ ============================================================
@ func_080E33F4   stan 0x080E3C3C   ours 0x080E33D4 (rom 0x0E33D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E33F4
	.type func_080E33F4, %function
func_080E33F4:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x144]
	adds	r1, r5, r0
	ldr	r0, [pc, #0x144]
	str	r0, [r1]
	movs	r1, #0xca
	lsls	r1, r1, #2
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xc8
	lsls	r2, r2, #2
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xc6
	lsls	r0, r0, #2
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xc4
	lsls	r1, r1, #2
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xc2
	lsls	r2, r2, #2
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xc0
	lsls	r0, r0, #2
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xbe
	lsls	r1, r1, #2
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r2, #0xbc
	lsls	r2, r2, #2
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0xba
	lsls	r0, r0, #2
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r1, #0xb8
	lsls	r1, r1, #2
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0x94
	lsls	r2, r2, #1
	adds	r0, r5, r2
	ldr	r4, [pc, #0x60]
	str	r4, [r0]
	adds	r0, r5, #0
	adds	r0, #0xf8
	str	r4, [r0]
	subs	r0, #0x30
	str	r4, [r0]
	subs	r0, #0x30
	str	r4, [r0]
	subs	r0, #0x18
	movs	r1, #2
	bl	func_08050A98
	ldr	r1, [r5, #0x7c]
	cmp	r1, #0
	beq	.L080E34F6
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E34F6:
	ldr	r1, [r5, #0x78]
	cmp	r1, #0
	beq	.L080E350E
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E350E:
	str	r4, [r5, #0x10]
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080086C4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000033D8
	.word	0x080E6B38
	.word	0x080E4E68
	.size func_080E33F4, .-func_080E33F4

@ ============================================================
@ func_080E354C   stan 0x080E3D94   ours 0x080E352C (rom 0x0E352C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E354C
	.type func_080E354C, %function
func_080E354C:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E3542
	adds	r0, r2, #0
	bl	sub_08000608
.L080E3542:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E354C, .-func_080E354C

@ ============================================================
@ func_080E354C_alt2   stan 0x080E3DB4   ours 0x080E354C (rom 0x0E354C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E354C_alt2
	.type func_080E354C_alt2, %function
func_080E354C_alt2:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	adds	r4, r2, #0
	adds	r3, r0, #0
	subs	r0, r5, r3
	asrs	r2, r0, #3
	cmp	r2, #0
	ble	.L080E3584
	ldrh	r1, [r4]
.L080E355E:
	ldrh	r0, [r3]
	cmp	r0, r1
	beq	.L080E35B4
	adds	r3, #2
	ldrh	r0, [r3]
	cmp	r0, r1
	beq	.L080E35B4
	adds	r3, #2
	ldrh	r0, [r3]
	cmp	r0, r1
	beq	.L080E35B4
	adds	r3, #2
	ldrh	r0, [r3]
	cmp	r0, r1
	beq	.L080E35B4
	adds	r3, #2
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080E355E
.L080E3584:
	subs	r0, r5, r3
	asrs	r0, r0, #1
	cmp	r0, #1
	beq	.L080E35AC
	cmp	r0, #1
	ble	.L080E35B8
	cmp	r0, #2
	beq	.L080E35A2
	cmp	r0, #3
	bne	.L080E35B8
	ldrh	r0, [r3]
	ldrh	r1, [r4]
	cmp	r0, r1
	beq	.L080E35B4
	adds	r3, #2
.L080E35A2:
	ldrh	r0, [r3]
	ldrh	r1, [r4]
	cmp	r0, r1
	beq	.L080E35B4
	adds	r3, #2
.L080E35AC:
	ldrh	r0, [r3]
	ldrh	r4, [r4]
	cmp	r0, r4
	bne	.L080E35B8
.L080E35B4:
	adds	r0, r3, #0
	b	.L080E35BA
.L080E35B8:
	adds	r0, r5, #0
.L080E35BA:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080E354C_alt2, .-func_080E354C_alt2

@ ============================================================
@ func_080E35C0   stan 0x080E3E28   ours 0x080E35C0 (rom 0x0E35C0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E35C0
	.type func_080E35C0, %function
func_080E35C0:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	adds	r4, r2, #0
	adds	r3, r0, #0
	subs	r0, r5, r3
	asrs	r2, r0, #3
	cmp	r2, #0
	ble	.L080E35F8
	ldrh	r1, [r4]
.L080E35D2:
	ldrh	r0, [r3]
	cmp	r0, r1
	beq	.L080E3628
	adds	r3, #2
	ldrh	r0, [r3]
	cmp	r0, r1
	beq	.L080E3628
	adds	r3, #2
	ldrh	r0, [r3]
	cmp	r0, r1
	beq	.L080E3628
	adds	r3, #2
	ldrh	r0, [r3]
	cmp	r0, r1
	beq	.L080E3628
	adds	r3, #2
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080E35D2
.L080E35F8:
	subs	r0, r5, r3
	asrs	r0, r0, #1
	cmp	r0, #1
	beq	.L080E3620
	cmp	r0, #1
	ble	.L080E362C
	cmp	r0, #2
	beq	.L080E3616
	cmp	r0, #3
	bne	.L080E362C
	ldrh	r0, [r3]
	ldrh	r1, [r4]
	cmp	r0, r1
	beq	.L080E3628
	adds	r3, #2
.L080E3616:
	ldrh	r0, [r3]
	ldrh	r1, [r4]
	cmp	r0, r1
	beq	.L080E3628
	adds	r3, #2
.L080E3620:
	ldrh	r0, [r3]
	ldrh	r4, [r4]
	cmp	r0, r4
	bne	.L080E362C
.L080E3628:
	adds	r0, r3, #0
	b	.L080E362E
.L080E362C:
	adds	r0, r5, #0
.L080E362E:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080E35C0, .-func_080E35C0

@ ============================================================
@ func_080E3654   stan 0x080E3E9C   ours 0x080E3634 (rom 0x0E3634)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3654
	.type func_080E3654, %function
func_080E3654:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r1, #0
	adds	r6, r2, #0
	adds	r4, r0, #0
	subs	r0, r7, r4
	asrs	r5, r0, #5
	cmp	r5, #0
	ble	.L080E368A
.L080E3644:
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0809E31C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080E36CC
	adds	r4, #8
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0809E31C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080E36CC
	adds	r4, #8
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0809E31C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080E36CC
	adds	r4, #8
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0809E31C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080E36CC
	adds	r4, #8
	subs	r5, #1
	cmp	r5, #0
	bgt	.L080E3644
.L080E368A:
	subs	r0, r7, r4
	asrs	r0, r0, #3
	cmp	r0, #1
	beq	.L080E36BE
	cmp	r0, #1
	ble	.L080E36D0
	cmp	r0, #2
	beq	.L080E36AE
	cmp	r0, #3
	bne	.L080E36D0
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0809E31C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080E36CC
	adds	r4, #8
.L080E36AE:
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0809E31C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080E36CC
	adds	r4, #8
.L080E36BE:
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0809E31C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080E36D0
.L080E36CC:
	adds	r0, r4, #0
	b	.L080E36D2
.L080E36D0:
	adds	r0, r7, #0
.L080E36D2:
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E3654, .-func_080E3654

@ ============================================================
@ func_080E36F8   stan 0x080E3F40   ours 0x080E36D8 (rom 0x0E36D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E36F8
	.type func_080E36F8, %function
func_080E36F8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x40
	adds	r6, r0, #0
	adds	r3, r1, #0
	cmp	r2, #0xf1
	beq	.L080E37AC
	cmp	r2, #0xf1
	bgt	.L080E36EE
	cmp	r2, #0xf0
	beq	.L080E36F6
	b	.L080E381E
.L080E36EE:
	cmp	r2, #0xf2
	bne	.L080E36F4
	b	.L080E37EE
.L080E36F4:
	b	.L080E381E
.L080E36F6:
	movs	r5, #5
	ldrsb	r5, [r3, r5]
	cmp	r5, #1
	beq	.L080E3744
	cmp	r5, #1
	bgt	.L080E3708
	cmp	r5, #0
	beq	.L080E3712
	b	.L080E381E
.L080E3708:
	cmp	r5, #2
	beq	.L080E3770
	cmp	r5, #3
	beq	.L080E3778
	b	.L080E381E
.L080E3712:
	ldr	r7, [pc, #0x2c]
	adds	r0, r7, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E3722
	movs	r4, #0x1f
.L080E3722:
	mov	r0, sp
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r1, sp
	adds	r0, r1, r4
	strb	r5, [r0]
	movs	r0, #1
	strb	r0, [r6]
	adds	r0, r6, #4
	bl	strcpy
	b	.L080E382C
	.word	0x447C0000
	.byte	0x10
	.byte	0x08
.L080E3744:
	ldr	r7, [pc, #0x24]
	adds	r0, r7, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E3754
	movs	r4, #0x1f
.L080E3754:
	mov	r0, sp
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r1, sp
	adds	r0, r1, r4
	movs	r1, #0
	strb	r1, [r0]
	strb	r5, [r6]
	b	.L080E379E
	.word	0x44800000
	.byte	0x10
	.byte	0x08
.L080E3770:
	ldr	r5, [pc, #0]
	b	.L080E377A
	.word	0x08104484
.L080E3778:
	ldr	r5, [pc, #0x2c]
.L080E377A:
	adds	r0, r5, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E3788
	movs	r4, #0x1f
.L080E3788:
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r6]
.L080E379E:
	adds	r0, r6, #4
	mov	r1, sp
	bl	strcpy
	b	.L080E382C
	.word	0x08104488
.L080E37AC:
	movs	r0, #4
	ldrsb	r0, [r3, r0]
	cmp	r0, #9
	bgt	.L080E37CC
	mov	r1, sp
	movs	r0, #0x81
	strb	r0, [r1]
	movs	r0, #0x40
	strb	r0, [r1, #1]
	movs	r0, #4
	ldrsb	r0, [r3, r0]
	adds	r1, #2
	movs	r2, #0
	bl	sub_0804E98C
	b	.L080E37D8
.L080E37CC:
	movs	r0, #4
	ldrsb	r0, [r3, r0]
	mov	r1, sp
	movs	r2, #0
	bl	sub_0804E98C
.L080E37D8:
	add	r5, sp, #0x20
	mov	r0, sp
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E37E8
	movs	r4, #0x1f
.L080E37E8:
	adds	r0, r5, #0
	mov	r1, sp
	b	.L080E3804
.L080E37EE:
	add	r5, sp, #8
	ldr	r7, [r3, #8]
	adds	r0, r7, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E3800
	movs	r4, #0x1f
.L080E3800:
	adds	r0, r5, #0
	adds	r1, r7, #0
.L080E3804:
	adds	r2, r4, #0
	bl	memcpy
	adds	r1, r5, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r6]
	adds	r0, r6, #4
	adds	r1, r5, #0
	bl	strcpy
	b	.L080E382C
.L080E381E:
	mov	r1, sp
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r6]
	adds	r0, r6, #4
	bl	strcpy
.L080E382C:
	adds	r0, r6, #0
	add	sp, #0x40
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E36F8, .-func_080E36F8

@ ============================================================
@ func_080E3858   stan 0x080E40A0   ours 0x080E3838 (rom 0x0E3838)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3858
	.type func_080E3858, %function
func_080E3858:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r0, #0x87
	lsls	r0, r0, #2
	adds	r1, r5, r0
	ldr	r0, [pc, #0xd8]
	str	r0, [r1]
	movs	r0, #0xd6
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xd2
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0xce
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xca
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0xc6
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xc2
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xbe
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xba
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r1, r5, #0
	adds	r1, #0x80
	ldr	r0, [pc, #0x24]
	str	r0, [r1]
	str	r0, [r5, #0x50]
	str	r0, [r5, #0x20]
	ldr	r0, [r5, #0x10]
	cmp	r0, #0
	beq	.L080E3910
	movs	r1, #3
	bl	func_08050A98
.L080E3910:
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080086C4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.word	0x080E4E68
	.size func_080E3858, .-func_080E3858

@ ============================================================
@ func_080E3948   stan 0x080E4190   ours 0x080E3928 (rom 0x0E3928)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3948
	.type func_080E3948, %function
func_080E3948:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E393E
	adds	r0, r2, #0
	bl	sub_08000608
.L080E393E:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E3948, .-func_080E3948

@ ============================================================
@ func_080E3968   stan 0x080E41B0   ours 0x080E3948 (rom 0x0E3948)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3968
	.type func_080E3968, %function
func_080E3968:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080E3960
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3960:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080E3972
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3972:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080E3968, .-func_080E3968

@ ============================================================
@ func_080E39A0   stan 0x080E41E8   ours 0x080E3980 (rom 0x0E3980)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E39A0
	.type func_080E39A0, %function
func_080E39A0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080E3998
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3998:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080E39A0, .-func_080E39A0

@ ============================================================
@ func_080E39C8   stan 0x080E4210   ours 0x080E39A8 (rom 0x0E39A8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E39C8
	.type func_080E39C8, %function
func_080E39C8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080E39C0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E39C0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080E39C8, .-func_080E39C8

@ ============================================================
@ sub_080E39D0   no stan match   ours 0x080E39D0 (rom 0x0E39D0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E39D0
	.type sub_080E39D0, %function
sub_080E39D0:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size sub_080E39D0, .-sub_080E39D0

@ ============================================================
@ func_080E39FC   stan 0x080E4244   ours 0x080E39DC (rom 0x0E39DC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E39FC
	.type func_080E39FC, %function
func_080E39FC:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r6, r1, #0
	ldr	r4, [sp, #0x14]
	adds	r5, r3, #0
	ldr	r0, [r6, #4]
	cmp	r5, r0
	beq	.L080E3A06
	ldr	r0, [sp, #0x18]
	cmp	r0, #0
	bne	.L080E3A46
	cmp	r2, #0
	bne	.L080E3A06
	movs	r2, #0
	ldr	r1, [r4]
	ldr	r0, [r5, #0x10]
	cmp	r1, r0
	bge	.L080E3A02
	movs	r2, #1
.L080E3A02:
	cmp	r2, #0
	beq	.L080E3A46
.L080E3A06:
	movs	r0, #0x18
	bl	malloc
	adds	r2, r0, #0
	cmp	r2, #0
	bne	.L080E3A1A
	movs	r0, #0x18
	bl	func_080D3378
	adds	r2, r0, #0
.L080E3A1A:
	adds	r1, r2, #0
	adds	r1, #0x10
	cmp	r1, #0
	beq	.L080E3A2A
	ldr	r0, [r4]
	str	r0, [r2, #0x10]
	ldr	r0, [r4, #4]
	str	r0, [r1, #4]
.L080E3A2A:
	adds	r4, r2, #0
	str	r4, [r5, #8]
	ldr	r1, [r6, #4]
	cmp	r5, r1
	bne	.L080E3A3C
	str	r4, [r5, #4]
	ldr	r0, [r6, #4]
	str	r4, [r0, #0xc]
	b	.L080E3A78
.L080E3A3C:
	ldr	r0, [r1, #8]
	cmp	r5, r0
	bne	.L080E3A78
	str	r4, [r1, #8]
	b	.L080E3A78
.L080E3A46:
	movs	r0, #0x18
	bl	malloc
	adds	r2, r0, #0
	cmp	r2, #0
	bne	.L080E3A5A
	movs	r0, #0x18
	bl	func_080D3378
	adds	r2, r0, #0
.L080E3A5A:
	adds	r1, r2, #0
	adds	r1, #0x10
	cmp	r1, #0
	beq	.L080E3A6A
	ldr	r0, [r4]
	str	r0, [r2, #0x10]
	ldr	r0, [r4, #4]
	str	r0, [r1, #4]
.L080E3A6A:
	adds	r4, r2, #0
	str	r4, [r5, #0xc]
	ldr	r1, [r6, #4]
	ldr	r0, [r1, #0xc]
	cmp	r5, r0
	bne	.L080E3A78
	str	r4, [r1, #0xc]
.L080E3A78:
	str	r5, [r4, #4]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r0, [r4, #0xc]
	ldr	r1, [r6, #4]
	adds	r1, #4
	adds	r0, r4, #0
	bl	func_080E1998
	ldr	r0, [r6, #8]
	adds	r0, #1
	str	r0, [r6, #8]
	str	r4, [r7]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E39FC, .-func_080E39FC

@ ============================================================
@ func_080E3ABC   stan 0x080E4304   ours 0x080E3A9C (rom 0x0E3A9C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3ABC
	.type func_080E3ABC, %function
func_080E3ABC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x14
	adds	r6, r0, #0
	mov	r8, r1
	adds	r7, r2, #0
	ldr	r4, [r1, #4]
	ldr	r5, [r4, #4]
	movs	r0, #1
	cmp	r5, #0
	beq	.L080E3AD2
	ldr	r2, [r7]
.L080E3AB6:
	adds	r4, r5, #0
	movs	r1, #0
	ldr	r0, [r4, #0x10]
	cmp	r2, r0
	bge	.L080E3AC2
	movs	r1, #1
.L080E3AC2:
	adds	r0, r1, #0
	cmp	r0, #0
	beq	.L080E3ACC
	ldr	r5, [r4, #8]
	b	.L080E3ACE
.L080E3ACC:
	ldr	r5, [r4, #0xc]
.L080E3ACE:
	cmp	r5, #0
	bne	.L080E3AB6
.L080E3AD2:
	str	r4, [sp, #8]
	cmp	r0, #0
	beq	.L080E3B0C
	mov	r1, r8
	ldr	r0, [r1, #4]
	ldr	r0, [r0, #8]
	str	r0, [sp, #0xc]
	movs	r1, #0
	cmp	r4, r0
	bne	.L080E3AE8
	movs	r1, #1
.L080E3AE8:
	cmp	r1, #0
	beq	.L080E3B04
	str	r7, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	add	r0, sp, #0x10
	mov	r1, r8
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_080E39FC
	movs	r1, #1
	ldr	r0, [sp, #0x10]
	b	.L080E3B36
.L080E3B04:
	adds	r0, r4, #0
	bl	func_080E1B0C
	str	r0, [sp, #8]
.L080E3B0C:
	ldr	r2, [sp, #8]
	movs	r3, #0
	ldr	r1, [r2, #0x10]
	ldr	r0, [r7]
	cmp	r1, r0
	bge	.L080E3B1A
	movs	r3, #1
.L080E3B1A:
	adds	r0, r3, #0
	cmp	r0, #0
	beq	.L080E3B3C
	str	r7, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	add	r0, sp, #0xc
	mov	r1, r8
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_080E39FC
	movs	r1, #1
	ldr	r0, [sp, #0xc]
.L080E3B36:
	str	r0, [r6]
	strb	r1, [r6, #4]
	b	.L080E3B40
.L080E3B3C:
	str	r2, [r6]
	strb	r0, [r6, #4]
.L080E3B40:
	adds	r0, r6, #0
	add	sp, #0x14
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E3ABC, .-func_080E3ABC

@ ============================================================
@ func_080E3B70   stan 0x080E43B8   ours 0x080E3B50 (rom 0x0E3B50)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3B70
	.type func_080E3B70, %function
func_080E3B70:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r4, r5, #0
	adds	r4, #0xa4
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.L080E3B7A
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #4]
	adds	r0, r4, #0
	bl	func_080DBD34
	ldr	r0, [r4, #4]
	str	r0, [r0, #8]
	ldr	r0, [r4, #4]
	movs	r1, #0
	str	r1, [r0, #4]
	ldr	r0, [r4, #4]
	str	r0, [r0, #0xc]
	str	r1, [r4, #8]
.L080E3B7A:
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.L080E3B84
	bl	free
.L080E3B84:
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080A45A4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E3B70, .-func_080E3B70

@ ============================================================
@ func_080E3BB4   stan 0x080E43FC   ours 0x080E3B94 (rom 0x0E3B94)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3BB4
	.type func_080E3BB4, %function
func_080E3BB4:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r4, r6, #0
	adds	r4, #8
	movs	r5, #0
	str	r5, [r4, #4]
	movs	r0, #0x18
	bl	malloc
	cmp	r0, #0
	bne	.L080E3BB2
	movs	r0, #0x18
	bl	func_080D3378
.L080E3BB2:
	str	r0, [r4, #4]
	str	r5, [r4, #8]
	str	r5, [r4, #0xc]
	strb	r5, [r0]
	str	r5, [r0, #4]
	ldr	r0, [r4, #4]
	str	r0, [r0, #8]
	ldr	r0, [r4, #4]
	str	r0, [r0, #0xc]
	adds	r0, r6, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E3BB4, .-func_080E3BB4

@ ============================================================
@ func_080E3BF0   stan 0x080E4438   ours 0x080E3BD0 (rom 0x0E3BD0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3BF0
	.type func_080E3BF0, %function
func_080E3BF0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	mov	r8, r0
	mov	ip, r1
	ldrb	r0, [r1]
	mov	r1, r8
	strb	r0, [r1]
	mov	r5, ip
	ldrb	r0, [r5, #1]
	strb	r0, [r1, #1]
	mov	r3, r8
	adds	r3, #4
	movs	r4, #1
	mov	r2, ip
	adds	r2, #4
	movs	r6, #1
	rsbs	r6, r6, #0
	mov	sb, r6
.L080E3BF8:
	adds	r1, r3, #0
	adds	r0, r2, #0
	ldm	r0!, {r5, r6, r7}
	stm	r1!, {r5, r6, r7}
	ldm	r0!, {r5, r6, r7}
	stm	r1!, {r5, r6, r7}
	ldm	r0!, {r5, r7}
	stm	r1!, {r5, r7}
	adds	r3, #0x20
	adds	r2, #0x20
	subs	r4, #1
	cmp	r4, sb
	bne	.L080E3BF8
	mov	r4, r8
	adds	r4, #0x44
	movs	r6, #1
	mov	r5, ip
	adds	r5, #0x44
.L080E3C1C:
	cmp	r5, r4
	beq	.L080E3C32
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	ldr	r1, [r5, #4]
	adds	r0, r4, #0
	bl	func_08007CE0
	str	r0, [r4, #4]
.L080E3C32:
	adds	r4, #8
	adds	r5, #8
	subs	r6, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r6, r0
	bne	.L080E3C1C
	mov	r0, r8
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E3BF0, .-func_080E3BF0

@ ============================================================
@ func_080E3C70   stan 0x080E44B8   ours 0x080E3C50 (rom 0x0E3C50)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3C70
	.type func_080E3C70, %function
func_080E3C70:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r0, r5, #4
	movs	r1, #2
	bl	func_080AC294
	ldr	r0, [pc, #0x18]
	str	r0, [r5]
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L080E3C70
	adds	r0, r5, #0
	bl	sub_08000608
.L080E3C70:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E55E0
	.size func_080E3C70, .-func_080E3C70

@ ============================================================
@ func_080E3C9C   stan 0x080E44E4   ours 0x080E3C7C (rom 0x0E3C7C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3C9C
	.type func_080E3C9C, %function
func_080E3C9C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #5
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080E3C9C, .-func_080E3C9C

@ ============================================================
@ func_080E3CC8   stan 0x080E4510   ours 0x080E3CA8 (rom 0x0E3CA8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3CC8
	.type func_080E3CC8, %function
func_080E3CC8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0x14]
	ldr	r1, [r4, #0x10]
	cmp	r1, #0
	beq	.L080E3CC4
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3CC4:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080E3CD2
	adds	r0, r4, #0
	bl	sub_08000608
.L080E3CD2:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5690
	.size func_080E3CC8, .-func_080E3CC8

@ ============================================================
@ func_080E3CFC   stan 0x080E4544   ours 0x080E3CDC (rom 0x0E3CDC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3CFC
	.type func_080E3CFC, %function
func_080E3CFC:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E3CF2
	adds	r0, r2, #0
	bl	sub_08000608
.L080E3CF2:
	pop	{r0}
	bx	r0
	.word	0x080E55E0
	.size func_080E3CFC, .-func_080E3CFC

@ ============================================================
@ func_080E3D1C   stan 0x080E4564   ours 0x080E3CFC (rom 0x0E3CFC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E3D1C
	.type func_080E3D1C, %function
func_080E3D1C:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r7, r1, #0
	ldr	r1, [pc, #0x2ac]
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_080E4018
	ldr	r1, [pc, #0x2a4]
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_080098B4
	movs	r1, #0x82
	lsls	r1, r1, #4
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_080098B4
	movs	r1, #0xfd
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x288]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xf8
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x274]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xe1
	lsls	r1, r1, #3
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E3D72
	adds	r1, #0x14
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E3D72
	movs	r0, #0xe1
	lsls	r0, r0, #3
	adds	r6, r5, r0
.L080E3D66:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E3D66
.L080E3D72:
	ldr	r1, [pc, #0x24c]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E3D92
	adds	r1, #0x14
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E3D92
	ldr	r0, [pc, #0x23c]
	adds	r6, r5, r0
.L080E3D86:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E3D86
.L080E3D92:
	movs	r1, #0xdc
	lsls	r1, r1, #3
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E3DB6
	adds	r1, #0x14
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E3DB6
	movs	r0, #0xdc
	lsls	r0, r0, #3
	adds	r6, r5, r0
.L080E3DAA:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E3DAA
.L080E3DB6:
	ldr	r1, [pc, #0x20c]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E3DD6
	adds	r1, #0x14
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E3DD6
	ldr	r0, [pc, #0x1fc]
	adds	r6, r5, r0
.L080E3DCA:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E3DCA
.L080E3DD6:
	movs	r1, #0xc3
	lsls	r1, r1, #3
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E3DFA
	adds	r1, #0x14
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E3DFA
	movs	r0, #0xc3
	lsls	r0, r0, #3
	adds	r6, r5, r0
.L080E3DEE:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E3DEE
.L080E3DFA:
	ldr	r1, [pc, #0x1cc]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E3E1A
	adds	r1, #0x14
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E3E1A
	ldr	r0, [pc, #0x1bc]
	adds	r6, r5, r0
.L080E3E0E:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E3E0E
.L080E3E1A:
	movs	r1, #0xaa
	lsls	r1, r1, #3
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E3E3E
	adds	r1, #0x14
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E3E3E
	movs	r0, #0xaa
	lsls	r0, r0, #3
	adds	r6, r5, r0
.L080E3E32:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E3E32
.L080E3E3E:
	ldr	r1, [pc, #0x18c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xa5
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x178]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xa0
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x168]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x154]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0x96
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x144]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0x91
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x130]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0x8c
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x120]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E3ED8
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3ED8:
	movs	r1, #0x87
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E3EF0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3EF0:
	ldr	r1, [pc, #0xf4]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E3F06
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3F06:
	movs	r1, #0x86
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E3F1E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3F1E:
	ldr	r1, [pc, #0xcc]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E3F34
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3F34:
	movs	r1, #0x85
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E3F4C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3F4C:
	ldr	r1, [pc, #0xa0]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E3F62
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3F62:
	movs	r1, #0x84
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E3F7A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3F7A:
	ldr	r1, [pc, #0x78]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E3F90
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E3F90:
	movs	r1, #0x83
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E3FA2
	movs	r1, #3
	bl	func_08050A98
.L080E3FA2:
	adds	r0, r5, #0
	adds	r1, r7, #0
	bl	func_080086C4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000888
	.word	0x0000082C
	.word	0x000007E4
	.word	0x000007BC
	.word	0x000006F4
	.word	0x0000062C
	.word	0x00000564
	.word	0x0000052C
	.word	0x00000504
	.word	0x000004DC
	.word	0x000004B4
	.word	0x0000048C
	.word	0x00000464
	.word	0x0000043C
	.word	0x00000434
	.word	0x0000042C
	.word	0x00000424
	.word	0x0000041C
	.size func_080E3D1C, .-func_080E3D1C

@ ============================================================
@ func_080E4018   stan 0x080E4860   ours 0x080E3FF8 (rom 0x0E3FF8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E4018
	.type func_080E4018, %function
func_080E4018:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r5, r1, #0
	adds	r4, r6, #0
	adds	r4, #0x50
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007C30
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080E40D2
	adds	r0, r6, #0
	bl	sub_08000608
.L080E40D2:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E4018, .-func_080E4018

@ ============================================================
@ func_080E40F8   stan 0x080E4940   ours 0x080E40D8 (rom 0x0E40D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E40F8
	.type func_080E40F8, %function
func_080E40F8:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r7, r1, #0
	ldr	r1, [pc, #0x328]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E40FE
	adds	r1, #0x28
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E40FE
	ldr	r0, [pc, #0x318]
	adds	r6, r5, r0
.L080E40F2:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E40F2
.L080E40FE:
	ldr	r1, [pc, #0x30c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x304]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xa8
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x2f4]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x2ec]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E4148
	adds	r1, #8
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E4148
	ldr	r0, [pc, #0x2dc]
	adds	r6, r5, r0
.L080E413C:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E413C
.L080E4148:
	movs	r1, #0xa3
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x2c4]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E4174
	adds	r1, #8
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E4174
	ldr	r0, [pc, #0x2b4]
	adds	r6, r5, r0
.L080E4168:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E4168
.L080E4174:
	ldr	r1, [pc, #0x2a8]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0x9c
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x298]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x290]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x28c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0x97
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x278]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x274]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E41DE
	adds	r1, #8
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E41DE
	ldr	r0, [pc, #0x264]
	adds	r6, r5, r0
.L080E41D2:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E41D2
.L080E41DE:
	ldr	r1, [pc, #0x258]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E41FE
	adds	r1, #8
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E41FE
	ldr	r0, [pc, #0x248]
	adds	r6, r5, r0
.L080E41F2:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E41F2
.L080E41FE:
	ldr	r1, [pc, #0x23c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x234]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0x8d
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x224]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x21c]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E4248
	adds	r1, #8
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E4248
	ldr	r0, [pc, #0x20c]
	adds	r6, r5, r0
.L080E423C:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E423C
.L080E4248:
	ldr	r1, [pc, #0x200]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E4268
	adds	r1, #8
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E4268
	ldr	r0, [pc, #0x1f0]
	adds	r6, r5, r0
.L080E425C:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E425C
.L080E4268:
	movs	r1, #0xf9
	lsls	r1, r1, #3
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E428C
	adds	r1, #0x14
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E428C
	movs	r0, #0xf9
	lsls	r0, r0, #3
	adds	r6, r5, r0
.L080E4280:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E4280
.L080E428C:
	ldr	r1, [pc, #0x1c0]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E42AC
	adds	r1, #0x14
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E42AC
	ldr	r0, [pc, #0x1b0]
	adds	r6, r5, r0
.L080E42A0:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E42A0
.L080E42AC:
	ldr	r1, [pc, #0x1a4]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E42CC
	adds	r1, #8
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E42CC
	ldr	r0, [pc, #0x194]
	adds	r6, r5, r0
.L080E42C0:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E42C0
.L080E42CC:
	ldr	r1, [pc, #0x188]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E42EC
	adds	r1, #8
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E42EC
	ldr	r0, [pc, #0x178]
	adds	r6, r5, r0
.L080E42E0:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E42E0
.L080E42EC:
	movs	r1, #0xf4
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4304
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4304:
	ldr	r1, [pc, #0x154]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E431A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E431A:
	movs	r1, #0xf3
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4332
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4332:
	ldr	r1, [pc, #0x12c]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4348
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4348:
	movs	r1, #0xf2
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4360
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4360:
	ldr	r1, [pc, #0x100]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4376
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4376:
	movs	r1, #0xf1
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E438E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E438E:
	ldr	r1, [pc, #0xd8]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E43A4
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E43A4:
	movs	r1, #0xf0
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E43BC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E43BC:
	ldr	r0, [pc, #0xac]
	adds	r4, r5, r0
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L080E43D2
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E43D2:
	ldr	r1, [pc, #0x9c]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E43F6
	cmp	r0, r4
	beq	.L080E43F6
	adds	r6, r0, #0
.L080E43E0:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	cmp	r6, r4
	bne	.L080E43E0
.L080E43F6:
	ldr	r1, [pc, #0x7c]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E4494
	adds	r1, #0x10
	adds	r4, r5, r1
	cmp	r0, r4
	b	.L080E4478
	.word	0x0AEC0000
	.word	0x0AC80000
	.word	0x0AA40000
	.word	0x0A7C0000
	.word	0x0A340000
	.word	0x09E80000
	.word	0x09E40000
	.word	0x09BC0000
	.word	0x09980000
	.word	0x09940000
	.word	0x096C0000
	.word	0x09240000
	.word	0x091C0000
	.word	0x08F80000
	.word	0x08F40000
	.word	0x08CC0000
	.word	0x08840000
	.word	0x087C0000
	.word	0x07B40000
	.word	0x07AC0000
	.word	0x07A40000
	.word	0x079C0000
	.word	0x07940000
	.word	0x078C0000
	.word	0x07840000
	.word	0x077C0000
	.word	0x073C0000
	.word	0x072C0000
	.byte	0x00
	.byte	0x00
.L080E4478:
	beq	.L080E4494
	ldr	r0, [pc, #0x60]
	adds	r6, r5, r0
.L080E447E:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	cmp	r6, r4
	bne	.L080E447E
.L080E4494:
	ldr	r1, [pc, #0x48]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	ldr	r0, [pc, #0x38]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r1, #0xe3
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E44CE
	movs	r1, #3
	bl	func_08050A98
.L080E44CE:
	adds	r0, r5, #0
	adds	r1, r7, #0
	bl	func_080086C4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000072C
	.word	0x00000724
	.word	0x0000071C
	.size func_080E40F8, .-func_080E40F8

@ ============================================================
@ func_080E4508   stan 0x080E4D50   ours 0x080E44E8 (rom 0x0E44E8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E4508
	.type func_080E4508, %function
func_080E4508:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r1, #0xb6
	lsls	r1, r1, #3
	adds	r0, r4, r1
	movs	r1, #2
	bl	func_080E46EC
	ldr	r1, [pc, #0x19c]
	adds	r0, r4, r1
	movs	r1, #2
	bl	func_080098B4
	movs	r1, #0xb1
	lsls	r1, r1, #3
	adds	r0, r4, r1
	movs	r1, #2
	bl	func_080098B4
	ldr	r1, [pc, #0x188]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xaa
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x178]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xa5
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x164]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xa0
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x154]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x140]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0x96
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x130]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0x91
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x11c]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0x8c
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x10c]
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E45C0
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E45C0:
	movs	r1, #0x87
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E45D8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E45D8:
	ldr	r1, [pc, #0xe0]
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E45EE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E45EE:
	movs	r1, #0x86
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4606
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4606:
	ldr	r1, [pc, #0xb8]
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E461C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E461C:
	movs	r1, #0x85
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4634
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4634:
	ldr	r1, [pc, #0x8c]
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E464A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E464A:
	movs	r1, #0x84
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4662
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4662:
	ldr	r1, [pc, #0x64]
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4678
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4678:
	movs	r1, #0x83
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E468A
	movs	r1, #3
	bl	func_08050A98
.L080E468A:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080086C4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00000594
	.word	0x00000554
	.word	0x0000052C
	.word	0x00000504
	.word	0x000004DC
	.word	0x000004B4
	.word	0x0000048C
	.word	0x00000464
	.word	0x0000043C
	.word	0x00000434
	.word	0x0000042C
	.word	0x00000424
	.word	0x0000041C
	.size func_080E4508, .-func_080E4508

@ ============================================================
@ func_080E46EC   stan 0x080E4F34   ours 0x080E46CC (rom 0x0E46CC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E46EC
	.type func_080E46EC, %function
func_080E46EC:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r5, r1, #0
	adds	r4, r6, #0
	adds	r4, #0x40
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007C30
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080E4782
	adds	r0, r6, #0
	bl	sub_08000608
.L080E4782:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E46EC, .-func_080E46EC

@ ============================================================
@ func_080E47A8   stan 0x080E4FF0   ours 0x080E4788 (rom 0x0E4788)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E47A8
	.type func_080E47A8, %function
func_080E47A8:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r7, r1, #0
	ldr	r1, [pc, #0x258]
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_080E4ADC
	movs	r1, #0x83
	lsls	r1, r1, #4
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_080098B4
	ldr	r1, [pc, #0x244]
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_080098B4
	ldr	r1, [pc, #0x240]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xfd
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x22c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xf8
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x21c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xf3
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x208]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xea
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x1f8]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xe5
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x1e4]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E483C
	adds	r1, #0x64
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E483C
	ldr	r0, [pc, #0x1d4]
	adds	r6, r5, r0
.L080E4830:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E4830
.L080E483C:
	movs	r1, #0xd4
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x1bc]
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E4868
	adds	r1, #0x64
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E4868
	ldr	r0, [pc, #0x1ac]
	adds	r6, r5, r0
.L080E485C:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L080E485C
.L080E4868:
	movs	r1, #0xc3
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x194]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x184]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xb9
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x170]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xb4
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x160]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xaf
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x14c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	movs	r1, #0xaa
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	sub_08000608
	ldr	r1, [pc, #0x13c]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E48F8
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E48F8:
	movs	r1, #0xa8
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4910
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4910:
	ldr	r1, [pc, #0x110]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4926
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4926:
	movs	r1, #0xa7
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E493E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E493E:
	ldr	r1, [pc, #0xe8]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4954
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4954:
	movs	r1, #0xa6
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E496C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E496C:
	ldr	r1, [pc, #0xbc]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E4982
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E4982:
	movs	r1, #0xa5
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E499A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E499A:
	ldr	r1, [pc, #0x94]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E49B0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E49B0:
	movs	r1, #0xa4
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E49C8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080E49C8:
	ldr	r1, [pc, #0x68]
	adds	r0, r5, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E49D8
	movs	r1, #3
	bl	func_08050A98
.L080E49D8:
	adds	r0, r5, #0
	adds	r1, r7, #0
	bl	func_080086C4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000083C
	.word	0x00000824
	.word	0x000007EC
	.word	0x000007C4
	.word	0x0000079C
	.word	0x00000754
	.word	0x0000072C
	.word	0x000006A4
	.word	0x0000061C
	.word	0x000005F4
	.word	0x000005CC
	.word	0x000005A4
	.word	0x0000057C
	.word	0x00000554
	.word	0x00000544
	.word	0x0000053C
	.word	0x00000534
	.word	0x0000052C
	.word	0x00000524
	.word	0x0000051C
	.size func_080E47A8, .-func_080E47A8

@ ============================================================
@ func_080E4A58   stan 0x080E52A0   ours 0x080E4A38 (rom 0x0E4A38)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E4A58
	.type func_080E4A58, %function
func_080E4A58:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	bl	func_0800787C
	movs	r5, #0
	str	r5, [r6, #4]
	adds	r4, r6, #0
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_0800787C
	str	r5, [r4, #4]
	adds	r0, r6, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E4A58, .-func_080E4A58

@ ============================================================
@ func_080E4ADC   stan 0x080E5324   ours 0x080E4ABC (rom 0x0E4ABC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E4ADC
	.type func_080E4ADC, %function
func_080E4ADC:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r5, r1, #0
	adds	r4, r6, #0
	adds	r4, #0x58
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007C30
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080E4BA8
	adds	r0, r6, #0
	bl	sub_08000608
.L080E4BA8:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E4ADC, .-func_080E4ADC

@ ============================================================
@ func_080E4BD0   stan 0x080E5418   ours 0x080E4BB0 (rom 0x0E4BB0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E4BD0
	.type func_080E4BD0, %function
func_080E4BD0:
	push	{lr}
	ldr	r0, [pc, #0xc]
	ldr	r0, [r0]
	ldr	r0, [r0]
	bl	func_080CA12C
	pop	{r0}
	bx	r0
	.word	0x03000414
	.size func_080E4BD0, .-func_080E4BD0

@ ============================================================
@ func_080E4BE4   stan 0x080E542C   ours 0x080E4BC4 (rom 0x0E4BC4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E4BE4
	.type func_080E4BE4, %function
func_080E4BE4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r5, #0x14]
	ldr	r0, [r1]
	str	r0, [r5]
	movs	r4, #4
	movs	r0, #4
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5, #4]
	ldr	r0, [pc, #0x24]
	ldr	r1, [r0]
	str	r5, [r0]
	str	r1, [r5, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [r5, #0xc]
	ldr	r1, [pc, #0x20]
	movs	r0, #2
	bl	func_080D07C4
	str	r0, [r5, #0x10]
	movs	r0, #4
	bl	func_0800050C
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E79AC
	.word	0x03000414
	.word	0x080E79B8
	.word	0x080E4BB1
	.size func_080E4BE4, .-func_080E4BE4

@ ============================================================
@ func_080E4C30   stan 0x080E5478   ours 0x080E4C10 (rom 0x0E4C10)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080E4C30
	.type func_080E4C30, %function
func_080E4C30:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x38]
	str	r0, [r4, #0x14]
	movs	r0, #4
	bl	func_08000528
	ldr	r1, [r4, #0x10]
	movs	r0, #2
	bl	func_080D07C4
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0xc]
	ldr	r1, [pc, #0x28]
	ldr	r0, [r4, #8]
	str	r0, [r1]
	ldrh	r0, [r4, #4]
	cmp	r0, #0
	beq	.L080E4C3C
	bl	func_080004F4
.L080E4C3C:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080E4C4A
	adds	r0, r4, #0
	bl	sub_08000608
.L080E4C4A:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E79AC
	.word	0x080E79C4
	.word	0x03000414
	.word	0x1C03B500
	.word	0x60584806
	.word	0x68184A06
	.word	0x20016010
	.word	0x28004008
	.word	0x1C18D002
	.word	0xFCC8F71B
	.word	0x4700BC01
	.word	0x080E79C4
	.word	0x03000414
	.word	0x1C03B500
	.word	0x60584806
	.word	0x68184A06
	.word	0x20016010
	.word	0x28004008
	.word	0x1C18D002
	.word	0xFCB4F71B
	.word	0x4700BC01
	.word	0x080E79C4
	.word	0x03000414
	.word	0x1C05B530
	.word	0x68046868
	.word	0xD0084284
	.word	0x68241C20
	.word	0xD0012800
	.word	0xFF10F7EA
	.word	0x42846868
	.word	0x6868D1F6
	.word	0x60406000
	.word	0xBC01BC30
	.word	0x00004700
	.size func_080E4C30, .-func_080E4C30

@ ============================================================
@ sub_080E4CD8   no stan match   ours 0x080E4CD8 (rom 0x0E4CD8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E4CD8
	.type sub_080E4CD8, %function
sub_080E4CD8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r0, #0
	mov	r8, r1
	movs	r0, #0x84
	lsls	r0, r0, #2
	adds	r1, r5, r0
	ldr	r0, [pc, #0xbc]
	str	r0, [r1]
	movs	r1, #0xbb
	lsls	r1, r1, #2
	adds	r0, r5, r1
	cmp	r0, #0
	beq	.L080E4D1A
	adds	r1, #0x40
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E4D1A
	movs	r0, #0xbb
	lsls	r0, r0, #2
	adds	r6, r5, r0
.L080E4D04:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	cmp	r6, r4
	bne	.L080E4D04
.L080E4D1A:
	movs	r1, #0xab
	lsls	r1, r1, #2
	adds	r0, r5, r1
	subs	r1, #0x94
	adds	r7, r5, r1
	cmp	r0, #0
	beq	.L080E4D4C
	adds	r1, #0xd4
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080E4D4C
	movs	r0, #0xab
	lsls	r0, r0, #2
	adds	r6, r5, r0
.L080E4D36:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	cmp	r6, r4
	bne	.L080E4D36
.L080E4D4C:
	movs	r1, #0xa9
	lsls	r1, r1, #2
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_0800718C
	movs	r0, #0xa7
	lsls	r0, r0, #2
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0x85
	lsls	r1, r1, #2
	adds	r2, r5, r1
	ldr	r1, [r2]
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r2, r0
	adds	r0, r7, #0
	cmp	r0, r2
	beq	.L080E4D96
.L080E4D90:
	adds	r0, #0xc
	cmp	r0, r2
	bne	.L080E4D90
.L080E4D96:
	adds	r0, r5, #0
	mov	r1, r8
	bl	func_080CA828
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E79DC
	.word	0x1C04B530
	.word	0x30801C0D
	.word	0xF76B2102
	.word	0x6FE1FE6F
	.word	0xD0082900
	.word	0x00922284
	.word	0x68001888
	.word	0x1C086882
	.word	0xF7EE2103
	.word	0x6FA1F97D
	.word	0xD0082900
	.word	0x00922284
	.word	0x68001888
	.word	0x1C086882
	.word	0xF7EE2103
	.word	0x4804F971
	.word	0x1C206120
	.word	0xF7231C29
	.word	0xBC30FC67
	.word	0x4700BC01
	.word	0x080E4E68
	.word	0xF7BFB500
	.word	0xBC01FBCF
	.word	0x00004700
	.word	0x00000000
	.word	0x00000000
	.word	0x080007ED
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x0800080D
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080D3419
	.word	0x080D33DD
	.word	0x00000000
	.word	0x00000000
	.word	0x080D3425
	.word	0x080D33A1
	.word	0x00000000
	.word	0x00000000
	.word	0x080D3431
	.word	0x00000000
	.word	0x00000000
	.word	0x0800373D
	.word	0x0800376D
	.word	0x00000000
	.word	0x00000000
	.word	0x080D368D
	.word	0x08000639
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080D37F9
	.word	0x080D37BD
	.word	0x00000000
	.word	0x00000000
	.word	0x080D3805
	.word	0x080D36AD
	.word	0x00000000
	.word	0x00000000
	.word	0x080D3825
	.word	0x00000000
	.word	0x00000000
	.word	0x08004BF5
	.word	0x08004C25
	.word	0x00000000
	.word	0x00000000
	.word	0x080D6545
	.word	0x080D6411
	.word	0x00000000
	.word	0x00000000
	.word	0x08004C6D
	.word	0x08004C81
	.word	0x00000000
	.word	0x00000000
	.word	0x08005139
	.word	0x00000000
	.word	0x00000000
	.word	0x080058A5
	.word	0x080058D5
	.word	0x00000000
	.word	0x00000000
	.word	0x08005A0D
	.word	0x00000000
	.word	0x00000000
	.word	0x080070AD
	.word	0x080070DD
	.word	0x00000000
	.word	0x00000000
	.word	0x080D6FE5
	.word	0x080D7021
	.word	0x00000000
	.word	0x00000000
	.word	0x080D6FD5
	.word	0x080D702D
	.word	0x00000000
	.word	0x00000000
	.word	0x080D6FC5
	.word	0x080D7039
	.word	0x00000000
	.word	0x00000000
	.word	0x080086C5
	.word	0xFFFFFFE4
	.word	0x00000000
	.word	0x080D7185
	.word	0x00000000
	.word	0x00000000
	.word	0x08009911
	.word	0x080D728D
	.word	0x080095C9
	.word	0x08009605
	.word	0x08009575
	.word	0x08009641
	.word	0x0800967D
	.word	0x00000000
	.word	0x00000000
	.word	0x080D70FD
	.word	0x00000000
	.word	0x00000000
	.word	0x080D72BD
	.word	0x00000000
	.word	0x00000000
	.word	0x080D7265
	.word	0x00000000
	.word	0x00000000
	.word	0x08008B21
	.word	0x080D72E5
	.word	0x00000000
	.word	0x00000000
	.word	0x08008B15
	.word	0x080D72F1
	.word	0x00000000
	.word	0x00000000
	.word	0x080094B5
	.word	0x080094C1
	.word	0x00000000
	.word	0x00000000
	.word	0x08009911
	.word	0x080095A5
	.word	0x080095C9
	.word	0x08009605
	.word	0x08009575
	.word	0x08009641
	.word	0x0800967D
	.word	0x00000000
	.word	0x00000000
	.word	0x08009911
	.word	0x080098E5
	.word	0x08009949
	.word	0x08009971
	.word	0x0800998D
	.word	0x080099B9
	.word	0x080099DD
	.word	0x00000000
	.word	0x00000000
	.word	0x080098E1
	.word	0x080D72FD
	.word	0x00000000
	.word	0x00000000
	.word	0x08000639
	.word	0x080098B5
	.word	0x00000000
	.word	0x00000000
	.word	0x08010139
	.word	0x0801002D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DA8A1
	.word	0x00000000
	.word	0x00000000
	.word	0x080DAAA1
	.word	0x080DA999
	.word	0x00000000
	.word	0x00000000
	.word	0x080DAAC9
	.word	0x080DA9ED
	.word	0x00000000
	.word	0x00000000
	.word	0x080DAB21
	.word	0x080DAAD5
	.word	0x00000000
	.word	0x00000000
	.word	0x080DAB91
	.word	0x080DAB49
	.word	0x00000000
	.word	0x00000000
	.word	0x080DAC01
	.word	0x080DABB9
	.word	0x00000000
	.word	0x00000000
	.word	0x080DAC7D
	.word	0x080DAC29
	.word	0x00000000
	.word	0x00000000
	.word	0x080DACF5
	.word	0x080DACA5
	.word	0x00000000
	.word	0x00000000
	.word	0x080DAD6D
	.word	0x080DAD1D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DADE5
	.word	0x080DAD95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DAE59
	.word	0x080DAE0D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DAEC9
	.word	0x080DAE81
	.word	0x00000000
	.word	0x00000000
	.word	0x080DAF39
	.word	0x080DAEF1
	.word	0x00000000
	.word	0x00000000
	.word	0x080DAFA9
	.word	0x080DAF61
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB019
	.word	0x080DAFD1
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB089
	.word	0x080DB041
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB0F9
	.word	0x080DB0B1
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB169
	.word	0x080DB121
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB1D9
	.word	0x080DB191
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB249
	.word	0x080DB201
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB2B9
	.word	0x080DB271
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB329
	.word	0x080DB2E1
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB399
	.word	0x080DB351
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB405
	.word	0x080DB3C1
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB475
	.word	0x080DB42D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB4E5
	.word	0x080DB49D
	.word	0x00000000
	.word	0x00000000
	.size sub_080E4CD8, .-sub_080E4CD8

@ ============================================================
@ sub_080E51EC   no stan match   ours 0x080E51EC (rom 0x0E51EC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E51EC
	.type sub_080E51EC, %function
sub_080E51EC:
	push	{r0, r2, r4, r6, lr}
	lsrs	r5, r1, #0x20
	push	{r0, r2, r3, lr}
	lsrs	r5, r1, #0x20
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	.size sub_080E51EC, .-sub_080E51EC

@ ============================================================
@ sub_080E51FC   no stan match   ours 0x080E51FC (rom 0x0E51FC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E51FC
	.type sub_080E51FC, %function
sub_080E51FC:
	push	{r0, r2, r6, r7, lr}
	lsrs	r5, r1, #0x20
	push	{r0, r2, r3, r4, r5, r6, lr}
	lsrs	r5, r1, #0x20
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	.word	0x080DB635
	.word	0x080DB5ED
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB6A5
	.word	0x080DB65D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB715
	.word	0x080DB6CD
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB785
	.word	0x080DB73D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB7F5
	.word	0x080DB7AD
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB875
	.word	0x080DB81D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB8E5
	.word	0x080DB89D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB955
	.word	0x080DB90D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB97D
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080DB9D1
	.word	0x080DB989
	.word	0x00000000
	.word	0x00000000
	.word	0x08011EB9
	.word	0x08011EF9
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBA3D
	.word	0x080DB9F9
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBBB9
	.word	0x080DBB55
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBC29
	.word	0x080DBBE1
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBC99
	.word	0x080DBC51
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBD09
	.word	0x080DBCC1
	.word	0x00000000
	.word	0x00000000
	.word	0x08017761
	.word	0x080179C5
	.word	0x0801805D
	.word	0x0801FAED
	.word	0x0801FAE5
	.word	0x0801FADD
	.word	0x0801FB01
	.word	0x0801FAF5
	.word	0x0801FAD1
	.word	0x08019D11
	.word	0x08019D7D
	.word	0x08019DE9
	.word	0x0801A675
	.word	0x0801FAA1
	.word	0x0801FA95
	.word	0x0801FA89
	.word	0x0801B355
	.word	0x0801FA71
	.word	0x0801FA49
	.word	0x0801B77D
	.word	0x0801FAC5
	.word	0x0801F9E9
	.word	0x0801F9DD
	.word	0x0801F9F5
	.word	0x0801FA01
	.word	0x0801F9D1
	.word	0x0801F9A1
	.word	0x0801F995
	.word	0x0801F989
	.word	0x0801F97D
	.word	0x0801DB0D
	.word	0x0801DAAD
	.word	0x0801DAB9
	.word	0x0801DAC5
	.word	0x0801DAD1
	.word	0x0801DADD
	.word	0x0801DAE9
	.word	0x0801DAF5
	.word	0x0801DB01
	.word	0x0801DB19
	.word	0x0801DBE9
	.word	0x0801DBB9
	.word	0x08017995
	.word	0x08019981
	.word	0x08019925
	.word	0x0801E835
	.word	0x0801C031
	.word	0x0801C7B1
	.word	0x0801C231
	.word	0x0801C86D
	.word	0x0801CC91
	.word	0x0801CFD1
	.word	0x0801D191
	.word	0x0801D275
	.word	0x0801D351
	.word	0x0801D545
	.word	0x0801D621
	.word	0x0801C945
	.word	0x0801CD4D
	.word	0x0801C171
	.word	0x0801C175
	.word	0x0801DBC5
	.word	0x0801DBD1
	.word	0x0801DBDD
	.word	0x0801DC49
	.word	0x0801DB61
	.word	0x0801DB8D
	.word	0x0801DA69
	.word	0x0801D9B9
	.word	0x0801DA3D
	.word	0x08019CCD
	.word	0x0801D661
	.word	0x0801D6DD
	.word	0x0801F83D
	.word	0x0801F84D
	.word	0x0801B22D
	.word	0x0801DE19
	.word	0x0801BE75
	.word	0x0801D73D
	.word	0x0801FA39
	.word	0x0801D751
	.word	0x0801D8D9
	.word	0x0801F2AD
	.word	0x0801F385
	.word	0x0801EB95
	.word	0x0801F6B9
	.word	0x0801C2E5
	.word	0x0801C431
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBD5D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBD69
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBD89
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x0801FD79
	.word	0x0801FCB9
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x0801FCE9
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x0801FBF5
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x08023689
	.word	0x08020035
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x08023721
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08024281
	.word	0x0803224D
	.word	0x080328D5
	.word	0x08023E65
	.word	0x08023F41
	.word	0x08023F8D
	.word	0x08020065
	.word	0x08023F91
	.word	0x08023FB9
	.word	0x08020071
	.word	0x08023FC9
	.word	0x08023FD5
	.word	0x08023FE1
	.word	0x08024011
	.word	0x08020085
	.word	0x080240A1
	.word	0x080240AD
	.word	0x08020091
	.word	0x0802410D
	.word	0x0802414D
	.word	0x08024171
	.word	0x080241FD
	.word	0x080236DD
	.word	0x00000000
	.word	0x00000000
	.word	0x080229F5
	.word	0x08020035
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x08022A8D
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x080235B5
	.word	0x0803224D
	.word	0x080328D5
	.word	0x080231A9
	.word	0x0802328D
	.word	0x080232D9
	.word	0x080232DD
	.word	0x08020069
	.word	0x08023305
	.word	0x08023315
	.word	0x08020075
	.word	0x08023321
	.word	0x0802332D
	.word	0x0802335D
	.word	0x080233ED
	.word	0x08020089
	.word	0x080233F9
	.word	0x08023459
	.word	0x08020095
	.word	0x08023479
	.word	0x0802349D
	.word	0x08023529
	.word	0x08022A49
	.word	0x00000000
	.word	0x00000000
	.word	0x08022185
	.word	0x080228CD
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x0802221D
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x08022251
	.word	0x08022905
	.word	0x0803224D
	.word	0x080328D5
	.word	0x08020059
	.word	0x0802005D
	.word	0x0802274D
	.word	0x08020065
	.word	0x08020069
	.word	0x0802006D
	.word	0x08020071
	.word	0x08020075
	.word	0x08022751
	.word	0x0802275D
	.word	0x0802278D
	.word	0x08020085
	.word	0x08020089
	.word	0x0802008D
	.word	0x08020091
	.word	0x08020095
	.word	0x0802281D
	.word	0x08022841
	.word	0x080200A1
	.word	0x080221D9
	.word	0x00000000
	.word	0x00000000
	.word	0x080214D1
	.word	0x08020035
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x08021581
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x08021C3D
	.word	0x080220DD
	.word	0x0803224D
	.word	0x080328D5
	.word	0x08020059
	.word	0x08021E95
	.word	0x08020061
	.word	0x08020065
	.word	0x08020069
	.word	0x08021EE9
	.word	0x08020071
	.word	0x08020075
	.word	0x08020079
	.word	0x0802007D
	.word	0x08020081
	.word	0x08020085
	.word	0x08020089
	.word	0x08021EF9
	.word	0x08020091
	.word	0x08020095
	.word	0x08020099
	.word	0x0802009D
	.word	0x08021F31
	.word	0x0802153D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBDA9
	.word	0x080323A1
	.word	0x08022089
	.word	0x00000000
	.word	0x00000000
	.word	0x08020139
	.word	0x08021391
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x08020209
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x0802023D
	.word	0x080213C9
	.word	0x0803224D
	.word	0x080328D5
	.word	0x08020059
	.word	0x0802005D
	.word	0x08021139
	.word	0x08020065
	.word	0x08020069
	.word	0x0802006D
	.word	0x08020071
	.word	0x08020075
	.word	0x08020079
	.word	0x0802007D
	.word	0x08021145
	.word	0x08020085
	.word	0x08020089
	.word	0x0802008D
	.word	0x08020091
	.word	0x08020095
	.word	0x08020099
	.word	0x0802009D
	.word	0x080200A1
	.word	0x080201A5
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBDDD
	.word	0x08020035
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x08024331
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08000639
	.word	0x0803224D
	.word	0x080328D5
	.word	0x08020059
	.word	0x0802005D
	.word	0x08020061
	.word	0x08020065
	.word	0x08020069
	.word	0x0802006D
	.word	0x08020071
	.word	0x08020075
	.word	0x08020079
	.word	0x0802007D
	.word	0x08020081
	.word	0x08020085
	.word	0x08020089
	.word	0x0802008D
	.word	0x08020091
	.word	0x08020095
	.word	0x08020099
	.word	0x0802009D
	.word	0x080200A1
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBE11
	.word	0x08000639
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBEA5
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x080327C5
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x0802B7BD
	.word	0x0802B7A5
	.word	0x0803224D
	.word	0x080328D5
	.word	0x0802C069
	.word	0x0802BA39
	.word	0x0802BAE5
	.word	0x0802BBFD
	.word	0x0802BC91
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBED9
	.word	0x0802BD35
	.word	0x0802BD79
	.word	0x00000000
	.word	0x00000000
	.word	0x08024815
	.word	0x08024991
	.word	0x0802497D
	.word	0x0801FBB5
	.word	0x08024A65
	.word	0x0801FBDD
	.word	0x080249E9
	.word	0x080249F9
	.word	0x0801FD01
	.word	0x08024DAD
	.word	0x08024931
	.word	0x0803224D
	.word	0x080328D5
	.word	0x08031E09
	.word	0x08031DF1
	.word	0x08031DE9
	.word	0x08027991
	.word	0x080283D9
	.word	0x080288E5
	.word	0x08028E11
	.word	0x0802A195
	.word	0x08028E69
	.word	0x080292ED
	.word	0x08024DFD
	.word	0x08026AA9
	.word	0x08029765
	.word	0x08029781
	.word	0x08029CC5
	.word	0x08031DE1
	.word	0x080260E1
	.word	0x080265C5
	.word	0x08031DD9
	.word	0x08031DD1
	.word	0x08031DC9
	.word	0x08031DBD
	.word	0x08031DC1
	.word	0x08024A35
	.word	0x08031DB5
	.word	0x08031DAD
	.word	0x08024A09
	.word	0x08024A1D
	.word	0x08024A2D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBF19
	.word	0x0802B149
	.word	0x0802B2B1
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBF81
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x080327C5
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08000639
	.word	0x0803224D
	.word	0x080328D5
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBFB5
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x080327C5
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08000639
	.word	0x0803224D
	.word	0x080328D5
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080DBFE9
	.word	0x00000000
	.word	0x00000000
	.word	0x080326F1
	.word	0x08032771
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x080327C5
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08032749
	.word	0x08032761
	.word	0x08032769
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC045
	.word	0x080323A1
	.word	0x08032425
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC079
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x080327C5
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08000639
	.word	0x0803224D
	.word	0x080328D5
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC0AD
	.word	0x080323A1
	.word	0x08032425
	.word	0x00000000
	.word	0x00000000
	.word	0x080337C1
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x080338A5
	.word	0x08033929
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08033879
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08033815
	.word	0x08033891
	.word	0x080328D5
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC0E1
	.word	0x08034835
	.word	0x0803487D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC15D
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08036CFD
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036CA1
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08036C85
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC169
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036B95
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC175
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036B2D
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC181
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036AD1
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC18D
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036A71
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC199
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036A15
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC1A5
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08036945
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036915
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x0803698D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC1B1
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x080368B1
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08036895
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC1BD
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x080367E1
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC1C9
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036775
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08036759
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC1D5
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x0803662D
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC1E1
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x080365C9
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC1ED
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x0803655D
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08036541
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC1F9
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036499
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC205
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036431
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08036415
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC211
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x080362F9
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC21D
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036295
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08036279
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC229
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036161
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC235
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x080360F9
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC241
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036091
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC24D
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08036025
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC259
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035FBD
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC265
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035F55
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC271
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035EE9
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08035ECD
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC27D
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035DB1
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC289
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035D45
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC295
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035CDD
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC2A1
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035C79
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC2AD
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035C11
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC2B9
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035BA9
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC2C5
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035B41
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC2D1
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035AD5
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC2DD
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035A69
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08035A4D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC2E9
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08035931
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC2F5
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x080358CD
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x08034B45
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x08034C21
	.word	0x08034C49
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x08034C35
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08000639
	.word	0x08034C75
	.word	0x08034C8D
	.word	0x08034C95
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC301
	.word	0x08037205
	.word	0x080371C9
	.word	0x080371F1
	.word	0x08037001
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x0803776D
	.word	0x080371C5
	.word	0x080328D5
	.word	0x08037799
	.word	0x080376ED
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC30D
	.word	0x08037205
	.word	0x080371C9
	.word	0x080371F1
	.word	0x08037001
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08037621
	.word	0x080371C5
	.word	0x080328D5
	.word	0x0803764D
	.word	0x0803757D
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC319
	.word	0x08037205
	.word	0x080371C9
	.word	0x080371F1
	.word	0x08037001
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08037479
	.word	0x080371C5
	.word	0x080328D5
	.word	0x080374A9
	.word	0x080373D1
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC325
	.word	0x08037205
	.word	0x080371C9
	.word	0x080371F1
	.word	0x08037001
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x080372D1
	.word	0x080371C5
	.word	0x080328D5
	.word	0x080372FD
	.word	0x08037229
	.word	0x00000000
	.word	0x00000000
	.word	0x08036DDD
	.word	0x08037205
	.word	0x080371C9
	.word	0x080371F1
	.word	0x08037001
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x08000639
	.word	0x080371C5
	.word	0x080328D5
	.word	0x08000639
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC565
	.word	0x080386BD
	.word	0x08038805
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC615
	.word	0x0801FCB9
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x0801FCE9
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x0801FBF5
	.word	0x08038535
	.word	0x00000000
	.word	0x00000000
	.word	0x08037E2D
	.word	0x080380E1
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x08038095
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080380B5
	.word	0x080380C9
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC649
	.word	0x08038315
	.word	0x08038345
	.word	0x00000000
	.word	0x00000000
	.word	0x08037BDD
	.word	0x08037C65
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x0801FCE9
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x0801FBF5
	.word	0x08037C31
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC675
	.word	0x08037CF5
	.word	0x08037D11
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC6A1
	.word	0x08037A71
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x0801FCE9
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x0801FBF5
	.word	0x08037A85
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC6D5
	.word	0x08037B05
	.word	0x08037B09
	.word	0x00000000
	.word	0x00000000
	.word	0x0803949D
	.word	0x08039635
	.word	0x00000000
	.word	0x00000000
	.word	0x080392F1
	.word	0x08039489
	.word	0x00000000
	.word	0x00000000
	.word	0x080390A5
	.word	0x08039C1D
	.word	0x00000000
	.word	0x00000000
	.word	0x08038F99
	.word	0x080390A1
	.word	0x00000000
	.word	0x00000000
	.word	0x08038F91
	.word	0x08038F95
	.word	0x00000000
	.word	0x00000000
	.word	0x08039755
	.word	0x08020035
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x080397F5
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x080397C5
	.word	0x0803224D
	.word	0x080328D5
	.word	0x08020059
	.word	0x0802005D
	.word	0x08039B2D
	.word	0x08020065
	.word	0x08020069
	.word	0x0802006D
	.word	0x08020071
	.word	0x08020075
	.word	0x08020079
	.word	0x0802007D
	.word	0x08039B3D
	.word	0x08020085
	.word	0x08020089
	.word	0x0802008D
	.word	0x08020091
	.word	0x08020095
	.word	0x08020099
	.word	0x08039BAD
	.word	0x080200A1
	.word	0x080397F1
	.word	0x00000000
	.word	0x00000000
	.word	0x080DC701
	.word	0x0801FCB9
	.word	0x0801FB55
	.word	0x080DC781
	.word	0x0801FCE9
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x0801FBF5
	.word	0x080DC795
	.word	0x00000000
	.word	0x00000000
	.word	0x080DCBB9
	.word	0x080DCB89
	.word	0x080DCB5D
	.word	0x080DCB39
	.word	0x00000000
	.word	0x00000000
	.word	0x080DCC99
	.word	0x080DCC15
	.word	0x080DCBE9
	.word	0x080DCBC5
	.word	0x00000000
	.word	0x00000000
	.word	0x080DCD3D
	.word	0x080DCCF5
	.word	0x080DCCC9
	.word	0x080DCCA5
	.word	0x00000000
	.word	0x00000000
	.word	0x080DCF3D
	.word	0x080DCD99
	.word	0x080DCD6D
	.word	0x080DCD49
	.word	0x00000000
	.word	0x00000000
	.word	0x080DD015
	.word	0x080DCF99
	.word	0x080DCF6D
	.word	0x080DCF49
	.word	0x00000000
	.word	0x00000000
	.word	0x080DD0ED
	.word	0x080DD071
	.word	0x080DD045
	.word	0x080DD021
	.word	0x00000000
	.word	0x00000000
	.word	0x080DD3CD
	.word	0x080DD181
	.word	0x080DD149
	.word	0x080DD0F9
	.word	0x00000000
	.word	0x00000000
	.word	0x080DD61D
	.word	0x080DD42D
	.word	0x080DD3FD
	.word	0x080DD3D9
	.word	0x00000000
	.word	0x00000000
	.word	0x080DD6C1
	.word	0x080DD679
	.word	0x080DD64D
	.word	0x080DD629
	.word	0x00000000
	.word	0x00000000
	.word	0x080DD765
	.word	0x080DD71D
	.word	0x080DD6F1
	.word	0x080DD6CD
	.word	0x00000000
	.word	0x00000000
	.word	0x080DD805
	.word	0x080DD7C1
	.word	0x080DD795
	.word	0x080DD771
	.word	0x00000000
	.word	0x00000000
	.word	0x080DD8DD
	.word	0x080DD861
	.word	0x080DD835
	.word	0x080DD811
	.word	0x00000000
	.word	0x00000000
	.word	0x08039CE5
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080DD969
	.word	0x080DD939
	.word	0x080DD8E9
	.word	0x00000000
	.word	0x00000000
	.word	0x080DD9D5
	.word	0x0803B271
	.word	0x00000000
	.word	0x00000000
	.word	0x080DDA15
	.word	0x080DD9F5
	.word	0xFFFFFFFC
	.word	0x00000000
	.word	0x080DDA35
	.word	0xFFFFFFF4
	.word	0x00000000
	.word	0x080DDA41
	.word	0x0803EC4D
	.word	0x080DDA4D
	.word	0x00000000
	.word	0x00000000
	.word	0x080E00A9
	.word	0x080DF849
	.word	0x00000000
	.word	0x00000000
	.word	0x080E0151
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080E015D
	.word	0x0803B4AD
	.word	0x00000000
	.word	0x00000000
	.size sub_080E51FC, .-sub_080E51FC

@ ============================================================
@ sub_080E6BA0   no stan match   ours 0x080E6BA0 (rom 0x0E6BA0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080E6BA0
	.type sub_080E6BA0, %function
sub_080E6BA0:
	push	{r0, r2, r4, r6, r7, lr}
	lsrs	r3, r0, #0x20
	lsls	r5, r3, #8
	lsrs	r6, r1, #0x20
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	lsls	r1, r5, #6
	lsrs	r6, r1, #0x20
	lsls	r1, r5, #8
	lsrs	r6, r1, #0x20
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	cbnz	r5, #0x80e6c3c
	lsrs	r3, r0, #0x20
	pop	{r0, r4, r6}
	lsrs	r3, r0, #0x20
	pop	{r0, r2, r3, r4, r6}
	lsrs	r3, r0, #0x20
	pop	{r0, r3, r5, r6}
	lsrs	r3, r0, #0x20
	pop	{r0, r2, r4, r5, r6}
	lsrs	r3, r0, #0x20
	pop	{r0, r7}
	lsrs	r3, r0, #0x20
	pop	{r0, r3, r7}
	lsrs	r3, r0, #0x20
	pop	{r0, r4, r7}
	lsrs	r3, r0, #0x20
	pop	{r0, r2, r3, r4, r7}
	lsrs	r3, r0, #0x20
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	pop	{r0, r2, r3, r4, r6, pc}
	.word	0x0803C2AD
	.word	0x0803C2C1
	.word	0x0803BC69
	.word	0x0803BC75
	.word	0x0803BC81
	.word	0x0803BC89
	.word	0x0803BC91
	.word	0x0803BC9D
	.word	0x00000000
	.word	0x00000000
	.word	0x080E04F1
	.word	0x080E0505
	.word	0x00000000
	.word	0x00000000
	.word	0x0803C31D
	.word	0x0803BC51
	.word	0x0803BC5D
	.word	0x0803BC69
	.word	0x0803BC75
	.word	0x0803BC81
	.word	0x0803BC89
	.word	0x0803BC91
	.word	0x0803BC9D
	.word	0x0803D14D
	.word	0x00000000
	.word	0x00000000
	.word	0x0803EB3D
	.word	0x0803EC4D
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080E0691
	.word	0x0803EC4D
	.word	0x0803F551
	.word	0x00000000
	.word	0x00000000
	.word	0x0804EC49
	.word	0x0804EC35
	.word	0x00000000
	.word	0x00000000
	.word	0x0804EC69
	.word	0x0804EBC9
	.word	0x00000000
	.word	0x00000000
	.word	0x0804EC89
	.word	0x0804E8A9
	.word	0x00000000
	.word	0x00000000
	.word	0x0804EF29
	.word	0x080E07B9
	.word	0x00000000
	.word	0x00000000
	.word	0x080E0731
	.word	0x080E07C5
	.word	0x00000000
	.word	0x00000000
	.word	0x080E06E9
	.word	0x080E07D1
	.word	0x00000000
	.word	0x00000000
	.word	0x080E07DD
	.word	0x0804EEED
	.word	0x0804EF01
	.word	0x0804EF05
	.word	0x00000000
	.word	0x00000000
	.word	0x080E07FD
	.word	0x0804ED39
	.word	0x0804EDE5
	.word	0x0804EDED
	.word	0x0804EE6D
	.word	0x0804EEE9
	.word	0x00000000
	.word	0x00000000
	.word	0x0804ECAD
	.word	0x080E0881
	.word	0x00000000
	.word	0x00000000
	.word	0x080E0899
	.word	0x080E0895
	.word	0x080E0891
	.word	0x080E088D
	.word	0x00000000
	.word	0x00000000
	.word	0x080E08C9
	.word	0x08000639
	.word	0x080E08C5
	.word	0x080E08C1
	.word	0x080E08BD
	.word	0x080E08B9
	.word	0x00000000
	.word	0x00000000
	.word	0x080E08E9
	.word	0x00000000
	.word	0x00000000
	.word	0x08051F4D
	.word	0x08051F8D
	.word	0x00000000
	.word	0x00000000
	.word	0x080E098D
	.word	0x00000000
	.word	0x00000000
	.word	0x080E0C39
	.word	0x080E092D
	.word	0x00000000
	.word	0x00000000
	.word	0x08057BAD
	.word	0x08057BED
	.word	0x00000000
	.word	0x00000000
	.word	0x080E0D61
	.word	0x00000000
	.word	0x00000000
	.word	0x080E0FC5
	.word	0x080E0C59
	.word	0x00000000
	.word	0x00000000
	.word	0x0805CC45
	.word	0x0805CC85
	.word	0x00000000
	.word	0x00000000
	.word	0x080E1045
	.word	0x00000000
	.word	0x00000000
	.word	0x080E1105
	.word	0x080E0FE5
	.word	0x00000000
	.word	0x00000000
	.word	0x0805E39D
	.word	0x0805E3DD
	.word	0x00000000
	.word	0x00000000
	.word	0x080E1125
	.word	0x0805E4A5
	.word	0x0805E4D5
	.word	0x00000000
	.word	0x00000000
	.word	0x080E1199
	.word	0x00000000
	.word	0x00000000
	.word	0x080E11C9
	.word	0x080E1145
	.word	0x00000000
	.word	0x00000000
	.word	0x0805FA49
	.word	0x0805FA89
	.word	0x00000000
	.word	0x00000000
	.word	0x080E11F5
	.word	0x080E11E9
	.word	0x00000000
	.word	0x00000000
	.word	0x080E13B9
	.word	0x080E1211
	.word	0x00000000
	.word	0x00000000
	.word	0x080E14F5
	.word	0x080E1411
	.word	0x00000000
	.word	0x00000000
	.word	0x080E152D
	.word	0x08063B91
	.word	0x00000000
	.word	0x00000000
	.word	0x080E1539
	.word	0x08063B91
	.word	0x00000000
	.word	0x00000000
	.word	0x080E1545
	.word	0x08063B91
	.word	0x00000000
	.word	0x00000000
	.word	0x080E1551
	.word	0x08063B91
	.word	0x00000000
	.word	0x00000000
	.word	0x080E1569
	.word	0x080E155D
	.word	0x00000000
	.word	0x00000000
	.word	0x080E1575
	.word	0x08069C15
	.word	0x00000000
	.word	0x00000000
	.word	0x08069CE9
	.word	0x08069D29
	.word	0x00000000
	.word	0x00000000
	.word	0x080E15C9
	.word	0x00000000
	.word	0x00000000
	.word	0x0806D711
	.word	0x0806D741
	.word	0x00000000
	.word	0x00000000
	.word	0x080E174D
	.word	0x00000000
	.word	0x00000000
	.word	0x0806E65D
	.word	0x0806E68D
	.word	0x00000000
	.word	0x00000000
	.word	0x080E17B9
	.word	0x00000000
	.word	0x00000000
	.word	0x08070635
	.word	0x08070665
	.word	0x00000000
	.word	0x00000000
	.word	0x080E1899
	.word	0x08074F85
	.word	0x00000000
	.word	0x00000000
	.word	0x080E18A5
	.word	0x08071F29
	.word	0x00000000
	.word	0x00000000
	.word	0x080E18B1
	.word	0x08071009
	.word	0x00000000
	.word	0x00000000
	.word	0x080708E5
	.word	0x08070901
	.word	0x00000000
	.word	0x00000000
	.word	0x080E18BD
	.word	0x080751B9
	.word	0x00000000
	.word	0x00000000
	.word	0x08075279
	.word	0x080752B9
	.word	0x00000000
	.word	0x00000000
	.word	0x0807532D
	.word	0x00000000
	.word	0x00000000
	.word	0x08075A5D
	.word	0x08075A49
	.word	0x00000000
	.word	0x00000000
	.word	0x080E25D5
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x08076A45
	.word	0x08076AE1
	.word	0x00000000
	.word	0x00000000
	.word	0x080E260D
	.word	0x00000000
	.word	0x00000000
	.word	0x080777F5
	.word	0x08077835
	.word	0x00000000
	.word	0x00000000
	.word	0x080E2A89
	.word	0x00000000
	.word	0x00000000
	.word	0x08078671
	.word	0x080786A1
	.word	0x00000000
	.word	0x00000000
	.word	0x080E2B71
	.word	0x00000000
	.word	0x00000000
	.word	0x0807AC21
	.word	0x0807AC61
	.word	0x00000000
	.word	0x00000000
	.word	0x0807AD19
	.word	0x00000000
	.word	0x00000000
	.word	0x0807CC1D
	.word	0x0807CC5D
	.word	0x00000000
	.word	0x00000000
	.word	0x0807D961
	.word	0x00000000
	.word	0x00000000
	.word	0x0807CD31
	.word	0x00000000
	.word	0x00000000
	.word	0x0807DFE1
	.word	0x0807E021
	.word	0x00000000
	.word	0x00000000
	.word	0x0807D8D1
	.word	0x0807D911
	.word	0x00000000
	.word	0x00000000
	.word	0x0807E071
	.word	0x00000000
	.word	0x00000000
	.word	0x0807E9AD
	.word	0x0807E9ED
	.word	0x00000000
	.word	0x00000000
	.word	0x0807EA3D
	.word	0x00000000
	.word	0x00000000
	.word	0x0807F119
	.word	0x0807F159
	.word	0x00000000
	.word	0x00000000
	.word	0x0807F1D9
	.word	0x00000000
	.word	0x00000000
	.word	0x0807FFF5
	.word	0x08080035
	.word	0x00000000
	.word	0x00000000
	.word	0x08080095
	.word	0x00000000
	.word	0x00000000
	.word	0x0808093D
	.word	0x0808097D
	.word	0x00000000
	.word	0x00000000
	.word	0x080809CD
	.word	0x00000000
	.word	0x00000000
	.word	0x080815E9
	.word	0x08081629
	.word	0x00000000
	.word	0x00000000
	.word	0x08081679
	.word	0x00000000
	.word	0x00000000
	.word	0x08081CBD
	.word	0x08081CFD
	.word	0x00000000
	.word	0x00000000
	.word	0x08081DC9
	.word	0x00000000
	.word	0x00000000
	.word	0x080E2C7D
	.word	0x080E2C35
	.word	0x00000000
	.word	0x00000000
	.word	0x08083665
	.word	0x080836A5
	.word	0x00000000
	.word	0x00000000
	.word	0x080837C9
	.word	0x00000000
	.word	0x00000000
	.word	0x080850A1
	.word	0x080850E1
	.word	0x00000000
	.word	0x00000000
	.word	0x080851A5
	.word	0x00000000
	.word	0x00000000
	.word	0x08087CED
	.word	0x08087D2D
	.word	0x00000000
	.word	0x00000000
	.word	0x08087E45
	.word	0x00000000
	.word	0x00000000
	.word	0x0808A6A9
	.word	0x0808A6E9
	.word	0x00000000
	.word	0x00000000
	.word	0x0808A755
	.word	0x00000000
	.word	0x00000000
	.word	0x0808C0DD
	.word	0x0808C11D
	.word	0x00000000
	.word	0x00000000
	.word	0x0808C191
	.word	0x00000000
	.word	0x00000000
	.word	0x0808E849
	.word	0x0808E889
	.word	0x00000000
	.word	0x00000000
	.word	0x0808E8F9
	.word	0x00000000
	.word	0x00000000
	.word	0x080909C5
	.word	0x08090A05
	.word	0x00000000
	.word	0x00000000
	.word	0x08090A99
	.word	0x00000000
	.word	0x00000000
	.word	0x08092091
	.word	0x080920D1
	.word	0x00000000
	.word	0x00000000
	.word	0x0809215D
	.word	0x00000000
	.word	0x00000000
	.word	0x08092CAD
	.word	0x08092CED
	.word	0xFFFFFFF8
	.word	0x00000000
	.word	0x08093D4D
	.word	0x08093D81
	.word	0x08093E4D
	.word	0x08093E81
	.word	0x08093E85
	.word	0x08094211
	.word	0x080E3225
	.word	0x080E30C5
	.word	0x080E30B9
	.word	0x080E30AD
	.word	0x080E3219
	.word	0x080E3205
	.word	0x080E31F5
	.word	0x080E31DD
	.word	0x080E3185
	.word	0x080E312D
	.word	0x080E30D1
	.word	0x080E31E9
	.word	0x080E30A9
	.word	0x080E3079
	.word	0x080E3049
	.word	0x080E300D
	.word	0x080E2D7D
	.word	0x08093E89
	.word	0x08093EA9
	.word	0x080E2D89
	.word	0x080E2DB1
	.word	0x08094205
	.word	0x08093F11
	.word	0x08093F31
	.word	0x080E2DC9
	.word	0x080941FD
	.word	0x080941F9
	.word	0x08093F6D
	.word	0x08093FAD
	.word	0x080E2DF1
	.word	0x080941F1
	.word	0x080941ED
	.word	0x08094021
	.word	0x08094025
	.word	0x080E2E19
	.word	0x080E2E55
	.word	0x080E2ED1
	.word	0x08094049
	.word	0x08094075
	.word	0x080E2ED5
	.word	0x080E2EFD
	.word	0x080941D5
	.word	0x0809410D
	.word	0x0809412D
	.word	0x080E2F15
	.word	0x080941CD
	.word	0x080E2F39
	.word	0x0809416D
	.word	0x08094181
	.word	0x080941C5
	.word	0x080941C1
	.word	0x080941BD
	.word	0x08094185
	.word	0x08094189
	.word	0x080E2F3D
	.word	0x080E2F75
	.word	0x080E2FF1
	.word	0x080E2FF5
	.word	0x080E3001
	.word	0x00000000
	.word	0x00000000
	.word	0x08092DD5
	.word	0x00000000
	.word	0x00000000
	.word	0x08093D4D
	.word	0x08093D81
	.word	0x08093E4D
	.word	0x08093E81
	.word	0x08093E85
	.word	0x08094211
	.word	0x080E3225
	.word	0x080E30C5
	.word	0x080E30B9
	.word	0x080E30AD
	.word	0x080E3219
	.word	0x080E3205
	.word	0x080E31F5
	.word	0x080E31DD
	.word	0x080E3185
	.word	0x080E312D
	.word	0x080E30D1
	.word	0x080E31E9
	.word	0x080E30A9
	.word	0x080E3079
	.word	0x080E3049
	.word	0x080E300D
	.word	0x080E32F9
	.word	0x08093E89
	.word	0x08093EA9
	.word	0x0809420D
	.word	0x08094209
	.word	0x08094205
	.word	0x08093F11
	.word	0x08093F31
	.word	0x08094201
	.word	0x080941FD
	.word	0x080941F9
	.word	0x08093F6D
	.word	0x08093FAD
	.word	0x080941F5
	.word	0x080941F1
	.word	0x080941ED
	.word	0x08094021
	.word	0x08094025
	.word	0x080941E9
	.word	0x080941E5
	.word	0x080941E1
	.word	0x08094049
	.word	0x08094075
	.word	0x080941DD
	.word	0x080941D9
	.word	0x080941D5
	.word	0x0809410D
	.word	0x0809412D
	.word	0x080941D1
	.word	0x080941CD
	.word	0x080941C9
	.word	0x0809416D
	.word	0x08094181
	.word	0x080941C5
	.word	0x080941C1
	.word	0x080941BD
	.word	0x08094185
	.word	0x08094189
	.word	0x080941B9
	.word	0x080941B5
	.word	0x080941B1
	.word	0x08000639
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x08093555
	.word	0x080935A1
	.word	0x00000000
	.word	0x00000000
	.word	0x08093D4D
	.word	0x08093D81
	.word	0x08093E4D
	.word	0x08093E81
	.word	0x08093E85
	.word	0x08094211
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08093D2D
	.word	0x08093E89
	.word	0x08093EA9
	.word	0x0809420D
	.word	0x08094209
	.word	0x08094205
	.word	0x08093F11
	.word	0x08093F31
	.word	0x08094201
	.word	0x080941FD
	.word	0x080941F9
	.word	0x08093F6D
	.word	0x08093FAD
	.word	0x080941F5
	.word	0x080941F1
	.word	0x080941ED
	.word	0x08094021
	.word	0x08094025
	.word	0x080941E9
	.word	0x080941E5
	.word	0x080941E1
	.word	0x08094049
	.word	0x08094075
	.word	0x080941DD
	.word	0x080941D9
	.word	0x080941D5
	.word	0x0809410D
	.word	0x0809412D
	.word	0x080941D1
	.word	0x080941CD
	.word	0x080941C9
	.word	0x0809416D
	.word	0x08094181
	.word	0x080941C5
	.word	0x080941C1
	.word	0x080941BD
	.word	0x08094185
	.word	0x08094189
	.word	0x080941B9
	.word	0x080941B5
	.word	0x080941B1
	.word	0x00000000
	.word	0x00000000
	.word	0x080938B1
	.word	0x080938E5
	.word	0x080939B1
	.word	0x080939E5
	.word	0x080939E9
	.word	0x08094279
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08093891
	.word	0x080939ED
	.word	0x08093A0D
	.word	0x08094275
	.word	0x08094271
	.word	0x0809426D
	.word	0x08093A75
	.word	0x08093A89
	.word	0x08094269
	.word	0x08094265
	.word	0x08094261
	.word	0x08093AC5
	.word	0x08093B0D
	.word	0x0809425D
	.word	0x08094259
	.word	0x08094255
	.word	0x08093B81
	.word	0x08093B85
	.word	0x08094251
	.word	0x0809424D
	.word	0x08094249
	.word	0x08093BA9
	.word	0x08093BD5
	.word	0x08094245
	.word	0x08094241
	.word	0x0809423D
	.word	0x08093C6D
	.word	0x08093C8D
	.word	0x08094239
	.word	0x08094235
	.word	0x08094231
	.word	0x08093CCD
	.word	0x08093CE1
	.word	0x0809422D
	.word	0x08094229
	.word	0x08094225
	.word	0x08093CE5
	.word	0x08093CE9
	.word	0x08094221
	.word	0x0809421D
	.word	0x08094219
	.word	0x00000000
	.word	0x00000000
	.word	0x080E33D5
	.word	0x00000000
	.word	0x00000000
	.word	0x080E352D
	.word	0x080E3319
	.word	0x00000000
	.word	0x00000000
	.word	0x08099F51
	.word	0x08099F91
	.word	0x00000000
	.word	0x00000000
	.word	0x080E3839
	.word	0x00000000
	.word	0x00000000
	.word	0x080E3929
	.word	0x080E36D9
	.word	0x00000000
	.word	0x00000000
	.word	0x080E3949
	.word	0x080A31AD
	.word	0x00000000
	.word	0x00000000
	.word	0x080A362D
	.word	0x080A3531
	.word	0x00000000
	.word	0x00000000
	.word	0x080A3679
	.word	0x080A3435
	.word	0x00000000
	.word	0x00000000
	.word	0x080A36C5
	.word	0x080A3339
	.word	0x00000000
	.word	0x00000000
	.word	0x080E3981
	.word	0x080A31E1
	.word	0x00000000
	.word	0x00000000
	.word	0x080E39A9
	.word	0x080A372D
	.word	0x00000000
	.word	0x00000000
	.word	0x080A41ED
	.word	0x00000000
	.word	0x00000000
	.word	0x080A45A5
	.word	0x080A4625
	.word	0x080A4989
	.word	0x080A5199
	.word	0x080A5E59
	.word	0x080A58D9
	.word	0x080A56F9
	.word	0x080A57F1
	.word	0x00000000
	.word	0x00000000
	.word	0x080A50A9
	.word	0x080E39D1
	.word	0x00000000
	.word	0x00000000
	.word	0x080E3B51
	.word	0x080A5EF1
	.word	0x080A5F5D
	.word	0x080A6079
	.word	0x080AA975
	.word	0x080A6EC5
	.word	0x080A6099
	.word	0x080A8FDD
	.word	0x00000000
	.word	0x00000000
	.word	0x080E3C51
	.word	0x080AC529
	.word	0x080AC649
	.word	0x080AD5CD
	.word	0x080AD5C5
	.word	0x080AD5BD
	.word	0x080AD5E1
	.word	0x080AD5D5
	.word	0x080AD5B1
	.word	0x080AD4E1
	.word	0x080AD4BD
	.word	0x080AD0D5
	.word	0x080ACED5
	.word	0x080AD58D
	.word	0x080AD581
	.word	0x080AD575
	.word	0x080AD011
	.word	0x080AD55D
	.word	0x080AD535
	.word	0x080AD505
	.word	0x080AD4B1
	.word	0x080AD48D
	.word	0x080AD481
	.word	0x080AD499
	.word	0x080AD4A5
	.word	0x080AD475
	.word	0x080AD445
	.word	0x080AD439
	.word	0x080AD42D
	.word	0x080AD421
	.word	0x080AD409
	.word	0x080AD3FD
	.word	0x080AD3F1
	.word	0x080AD3E5
	.word	0x080AD3D9
	.word	0x080AD3CD
	.word	0x080AD3C1
	.word	0x080AD3B5
	.word	0x080AD3A9
	.word	0x080AD399
	.word	0x080AD389
	.word	0x080AD37D
	.word	0x080ACDE9
	.word	0x080AD371
	.word	0x080AD2FD
	.word	0x080AD1B5
	.word	0x00000000
	.word	0x00000000
	.word	0x080E3CA9
	.word	0x080321A1
	.word	0x0801FB55
	.word	0x0801FBB5
	.word	0x080327C5
	.word	0x0801FBDD
	.word	0x0801FD0D
	.word	0x0801FD05
	.word	0x0801FD01
	.word	0x080321C1
	.word	0x080E3C7D
	.word	0x0803224D
	.word	0x080328D5
	.word	0x00000000
	.word	0x00000000
	.word	0x080E3CDD
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x08000639
	.word	0x00000000
	.word	0x00000000
	.word	0x080E3CFD
	.word	0x00000000
	.word	0x00000000
	.word	0x080B3641
	.word	0x080B3671
	.word	0x00000000
	.word	0x00000000
	.word	0x080E40D9
	.word	0x00000000
	.word	0x00000000
	.word	0x080BC2F5
	.word	0x080BC331
	.word	0x00000000
	.word	0x00000000
	.word	0x080E44E9
	.word	0x00000000
	.word	0x00000000
	.word	0x080C0771
	.word	0x080C07BD
	.word	0x00000000
	.word	0x00000000
	.word	0x080E4789
	.word	0x00000000
	.word	0x00000000
	.word	0x080C78F5
	.word	0x080C7941
	.word	0x00000000
	.word	0x00000000
	.word	0x080C7D85
	.word	0x00000000
	.word	0x00000000
	.word	0x080E4C11
	.word	0x00000000
	.word	0x00000000
	.word	0x080E4C85
	.word	0x00000000
	.word	0x00000000
	.word	0x080E4C5D
	.word	0x00000000
	.word	0x00000000
	.word	0x080E4DAD
	.word	0x00000000
	.word	0x00000000
	.word	0x080E4CD9
	.word	0x080CA77D
	.word	0x00000000
	.word	0x00000000
	.word	0x080CD161
	.word	0x080CB961
	.word	0x00000000
	.word	0x00000000
	.word	0x080CA601
	.word	0x080CA77D
	.word	0x00000000
	.word	0x00000000
	.word	0x080E2CA5
	.word	0x00000000
	.word	0x00000000
	.word	0x080E4E01
	.word	0x080A4625
	.word	0x080A4989
	.word	0x080A5199
	.word	0x080A5E59
	.word	0x080CF501
	.word	0x080CF431
	.word	0x080CF3E1
	.size sub_080E6BA0, .-sub_080E6BA0
