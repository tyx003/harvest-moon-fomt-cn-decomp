@ reconstruction of intro_scene.s
@ functions: 12   rom range: 0x000914 - 0x0037A6
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_08000914   stan 0x08000914   ours 0x08000914 (rom 0x000914)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000914
	.type func_08000914, %function
func_08000914:
	push	{r4, r5, r6, lr}
	mov	r6, sl
	mov	r5, sb
	mov	r4, r8
	push	{r4, r5, r6}
	adds	r5, r0, #0
	bl	func_0800844C
	ldr	r0, [pc, #0x388]
	str	r0, [r5, #4]
	adds	r0, r5, #0
	adds	r0, #8
	movs	r1, #0
	bl	func_08008B5C
	adds	r0, r5, #0
	adds	r0, #0xc
	movs	r1, #1
	bl	func_08008B5C
	adds	r4, r5, #0
	adds	r4, #0x10
	ldr	r0, [pc, #0x370]
	adds	r1, r4, #0
	bl	Unpack
	ldr	r0, [pc, #0x36c]
	adds	r0, r0, r5
	mov	sb, r0
	adds	r1, r4, #0
	bl	func_0805E410
	ldr	r1, [pc, #0x364]
	adds	r1, r1, r5
	mov	sl, r1
	ldr	r1, [pc, #0x364]
	mov	r0, sl
	bl	func_0805E410
	ldr	r0, [pc, #0x360]
	adds	r0, r0, r5
	mov	r8, r0
	ldr	r1, [pc, #0x35c]
	bl	func_0805E410
	ldr	r1, [pc, #0x35c]
	adds	r4, r5, r1
	adds	r0, r4, #0
	mov	r1, r8
	movs	r2, #0xb0
	lsls	r2, r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r6, #0
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	ldr	r0, [pc, #0x344]
	adds	r4, r5, r0
	adds	r0, r4, #0
	mov	r1, r8
	ldr	r2, [pc, #0x340]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	ldr	r1, [pc, #0x338]
	adds	r4, r5, r1
	adds	r0, r4, #0
	mov	r1, r8
	movs	r2, #0xf1
	lsls	r2, r2, #3
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	movs	r0, #0xd6
	lsls	r0, r0, #7
	adds	r4, r5, r0
	adds	r0, r4, #0
	mov	r1, r8
	ldr	r2, [pc, #0x318]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	ldr	r1, [pc, #0x310]
	adds	r4, r5, r1
	adds	r0, r4, #0
	mov	r1, r8
	ldr	r2, [pc, #0x30c]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	ldr	r0, [pc, #0x300]
	adds	r4, r5, r0
	adds	r0, r4, #0
	mov	r1, r8
	movs	r2, #0xe6
	lsls	r2, r2, #3
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	ldr	r1, [pc, #0x2ec]
	adds	r4, r5, r1
	adds	r0, r4, #0
	mov	r1, r8
	movs	r2, #0xe6
	lsls	r2, r2, #3
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	movs	r0, #0xd7
	lsls	r0, r0, #7
	adds	r4, r5, r0
	adds	r0, r4, #0
	mov	r1, r8
	ldr	r2, [pc, #0x2d0]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	ldr	r1, [pc, #0x2c4]
	adds	r4, r5, r1
	adds	r0, r4, #0
	mov	r1, sb
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	ldr	r0, [pc, #0x2b4]
	adds	r4, r5, r0
	adds	r0, r4, #0
	mov	r1, sb
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	ldr	r1, [pc, #0x2a0]
	adds	r4, r5, r1
	adds	r0, r4, #0
	mov	r1, sb
	movs	r2, #2
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	movs	r0, #0xd8
	lsls	r0, r0, #7
	adds	r4, r5, r0
	adds	r0, r4, #0
	mov	r1, sb
	movs	r2, #5
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	ldr	r1, [pc, #0x278]
	adds	r4, r5, r1
	adds	r0, r4, #0
	mov	r1, sb
	movs	r2, #8
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	ldr	r0, [pc, #0x264]
	adds	r4, r5, r0
	adds	r0, r4, #0
	mov	r1, sl
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	str	r6, [r4, #0x18]
	str	r6, [r4, #0x1c]
	ldr	r1, [pc, #0x254]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0xc0
	lsls	r2, r2, #2
	bl	func_08007A30
	ldr	r0, [pc, #0x240]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	movs	r1, #9
	movs	r2, #7
	bl	sub_080071C4
	ldr	r1, [pc, #0x230]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xd9
	lsls	r0, r0, #7
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20c]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x1fc]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x1f0]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x1e0]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x1d0]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x1c0]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x1b0]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x1a4]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x194]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x184]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x174]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x164]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x154]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x148]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x138]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xda
	lsls	r0, r0, #7
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x114]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x104]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r1, [pc, #0xf4]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xe4]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r1, [pc, #0xd8]
	adds	r0, r5, r1
	str	r6, [r0]
	adds	r1, #4
	adds	r0, r5, r1
	str	r6, [r0]
	subs	r1, #0xbf
	adds	r0, r5, r1
	strb	r6, [r0]
	adds	r1, #1
	adds	r0, r5, r1
	strb	r6, [r0]
	adds	r0, r5, #0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E4E4C
	.word	0x084CDBDC
	.word	0x00006A10
	.word	0x00006A40
	.word	0x084D4CC4
	.word	0x00006A70
	.word	0x08311B84
	.word	0x00006AA0
	.word	0x00006AC0
	.word	0x00000342
	.word	0x00006AE0
	.word	0x000002B2
	.word	0x00006B20
	.word	0x00000924
	.word	0x00006B40
	.word	0x00006B60
	.word	0x0000091A
	.word	0x00006BA0
	.word	0x00006BC0
	.word	0x00006BE0
	.word	0x00006C20
	.word	0x00006C40
	.word	0x00006C70
	.word	0x00006C74
	.word	0x00006C78
	.word	0x00006C88
	.word	0x00006C90
	.word	0x00006C98
	.word	0x00006CA0
	.word	0x00006CA8
	.word	0x00006CB0
	.word	0x00006CB8
	.word	0x00006CC0
	.word	0x00006CC8
	.word	0x00006CD0
	.word	0x00006CD8
	.word	0x00006CE0
	.word	0x00006CE8
	.word	0x00006CF0
	.word	0x00006CF8
	.word	0x00006D08
	.word	0x00006D10
	.word	0x00006D18
	.word	0x00006D20
	.word	0x00006D28
	.size func_08000914, .-func_08000914

@ ============================================================
@ func_08000D64   stan 0x08000D64   ours 0x08000D64 (rom 0x000D64)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000D64
	.type func_08000D64, %function
func_08000D64:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	adds	r6, r0, #0
	adds	r5, r1, #0
	movs	r7, #0
	ldr	r0, [pc, #0x10]
	adds	r4, r5, r0
.L08000D72:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L08000D84
	cmp	r0, #1
	beq	.L08000D8E
	b	.L08000D9C
	.word	0x6D280000
	.byte	0x00
	.byte	0x00
.L08000D84:
	adds	r0, r5, #0
	bl	func_08000E1C
	movs	r0, #1
	b	.L08000D9A
.L08000D8E:
	adds	r0, r5, #0
	bl	func_08000FF8
	cmp	r0, #1
	beq	.L08000DA0
	movs	r0, #0
.L08000D9A:
	str	r0, [r4]
.L08000D9C:
	cmp	r7, #0
	beq	.L08000D72
.L08000DA0:
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	movs	r4, #0
	ldrsb	r4, [r0, r4]
	cmp	r4, #0
	bne	.L08000DE0
	movs	r0, #4
	bl	sub_080005D4
	ldr	r1, [pc, #0x28]
	str	r1, [r0]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #4]
	str	r0, [sp, #8]
	str	r4, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L08000E0C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
	b	.L08000E0C
	.word	0x6C6E0000
	.word	0x4E3C0000
	.byte	0x0E
	.byte	0x08
.L08000DE0:
	movs	r0, #4
	bl	sub_080005D4
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #0xc]
	str	r0, [sp, #0x10]
	adds	r2, r1, #0
	movs	r1, #0
	str	r1, [r2]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L08000E0C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08000E0C:
	adds	r0, r6, #0
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E4E2C
	.size func_08000D64, .-func_08000D64

@ ============================================================
@ func_08000E1C   stan 0x08000E1C   ours 0x08000E1C (rom 0x000E1C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000E1C
	.type func_08000E1C, %function
func_08000E1C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_08000F5C
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	sub_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	sub_08008920
	adds	r1, r0, #0
	movs	r6, #0
	str	r6, [r4]
	str	r6, [r4, #4]
	ldr	r0, [pc, #0x5c]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #4]
	ldr	r1, [pc, #0x50]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #0
	bl	func_08009354
	adds	r0, r7, #0
	bl	sub_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	sub_080D30CC
	ldr	r1, [pc, #0x38]
	adds	r0, r7, r1
	strh	r6, [r0]
	adds	r0, r7, #0
	adds	r0, #8
	movs	r1, #0
	bl	func_08008B74
	ldr	r0, [pc, #0x28]
	adds	r5, r7, r0
.L08000E92:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	movs	r1, #0
	ldrsh	r0, [r5, r1]
	cmp	r0, #1
	beq	.L08000EE0
	cmp	r0, #1
	bgt	.L08000EBC
	cmp	r0, #0
	beq	.L08000EC2
	b	.L08000F3E
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x00006D32
.L08000EBC:
	cmp	r0, #2
	beq	.L08000F30
	b	.L08000F3E
.L08000EC2:
	ldr	r0, [sp, #4]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08000F3E
	ldr	r1, [pc, #0xc]
	adds	r0, r7, r1
	movs	r1, #0x78
	str	r1, [r0]
	movs	r0, #1
	strh	r0, [r5]
	b	.L08000F3E
	.word	0x00006D2C
.L08000EE0:
	ldr	r0, [pc, #0x44]
	adds	r4, r7, r0
	ldr	r0, [r4]
	subs	r0, #1
	str	r0, [r4]
	adds	r0, r7, #0
	bl	sub_080088D4
	movs	r1, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L08000EFC
	movs	r0, #0
	str	r0, [r4]
.L08000EFC:
	ldr	r0, [r4]
	cmp	r0, #0
	bgt	.L08000F3E
	ldr	r0, [sp, #4]
	adds	r0, #0xc
	ldr	r1, [pc, #0x24]
	movs	r2, #1
	movs	r3, #0
	bl	func_08009380
	adds	r0, r7, #0
	bl	sub_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	sub_080D30CC
	movs	r0, #2
	strh	r0, [r5]
	b	.L08000F3E
	.word	0x6D2C0000
	.word	0x08890000
	.byte	0x00
	.byte	0x00
.L08000F30:
	ldr	r0, [sp, #4]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08000F3E
	movs	r6, #1
.L08000F3E:
	cmp	r6, #0
	beq	.L08000E92
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L08000F54
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08000F54:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08000E1C, .-func_08000E1C

@ ============================================================
@ func_08000F5C   stan 0x08000F5C   ours 0x08000F5C (rom 0x000F5C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000F5C
	.type func_08000F5C, %function
func_08000F5C:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x7c]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r0, #1
	rsbs	r0, r0, #0
	ldr	r4, [pc, #0x70]
	movs	r2, #0x80
	lsls	r2, r2, #4
	adds	r1, r4, #0
	bl	func_08008EC0
	ldr	r0, [pc, #0x68]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	Unpack
	ldr	r0, [pc, #0x64]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r0, [pc, #0x5c]
	adds	r1, r4, #0
	bl	Unpack
	adds	r0, r5, #0
	bl	sub_08008920
	mov	r1, sp
	movs	r3, #0x84
	lsls	r3, r3, #4
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r4, #0
	strh	r2, [r0]
	adds	r0, r5, #0
	bl	sub_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x3c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	adds	r0, r5, #0
	bl	sub_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1c]
	adds	r0, r5, #0
	bl	sub_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x06007FE0
	.word	0x0600F800
	.word	0x084D4DDC
	.word	0x084D529C
	.word	0x084D52BC
	.word	0x00001F43
	.size func_08000F5C, .-func_08000F5C

@ ============================================================
@ func_08000FF8   stan 0x08000FF8   ours 0x08000FF8 (rom 0x000FF8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000FF8
	.type func_08000FF8, %function
func_08000FF8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080019D8
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	sub_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	sub_08008920
	adds	r1, r0, #0
	movs	r6, #0
	str	r6, [r4]
	str	r6, [r4, #4]
	ldr	r0, [pc, #0xf4]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #4]
	ldr	r1, [pc, #0xe8]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #0
	bl	func_08009354
	adds	r0, r7, #0
	bl	sub_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	sub_080D30CC
	adds	r0, r7, #0
	adds	r0, #8
	movs	r1, #0x23
	bl	func_08008B74
	ldr	r1, [pc, #0xc4]
	adds	r0, r7, r1
	movs	r2, #0
	movs	r1, #0x80
	lsls	r1, r1, #3
	strh	r1, [r0]
	ldr	r3, [pc, #0xbc]
	adds	r0, r7, r3
	strh	r6, [r0]
	ldr	r4, [pc, #0xbc]
	adds	r0, r7, r4
	strh	r6, [r0]
	adds	r3, #4
	adds	r0, r7, r3
	strh	r1, [r0]
	adds	r4, #0xca
	adds	r1, r7, r4
	movs	r0, #3
	strh	r0, [r1]
	ldr	r0, [pc, #0xac]
	adds	r1, r7, r0
	movs	r0, #0xe0
	strh	r0, [r1]
	ldr	r1, [pc, #0xa8]
	adds	r0, r7, r1
	strb	r2, [r0]
	adds	r3, #2
	adds	r0, r7, r3
	strb	r2, [r0]
	movs	r4, #0
	mov	sb, r4
	mov	sl, r4
	mov	r8, r4
	movs	r0, #0
	str	r0, [sp, #0x10]
	movs	r1, #0
	str	r1, [sp, #0x14]
	movs	r2, #0
	str	r2, [sp, #0x18]
	movs	r3, #0
	str	r3, [sp, #0x1c]
	.size func_08000FF8, .-func_08000FF8

@ ============================================================
@ sub_080010BE   stan 0x080010BE   ours 0x080010BE (rom 0x0010BE)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080010BE
	.type sub_080010BE, %function
sub_080010BE:
.L080010BE:
	bl	sub_080D099C
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	ldr	r4, [sp, #0x10]
	cmp	r4, #0
	bne	.L0800110E
	movs	r4, #0
	adds	r0, r7, #0
	bl	sub_080088D4
	movs	r1, #1
	ands	r0, r1
	cmp	r0, #0
	bne	.L08001100
	adds	r0, r7, #0
	bl	sub_080088D4
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	bne	.L08001100
	adds	r0, r7, #0
	bl	sub_080088D4
	movs	r1, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L08001102
.L08001100:
	movs	r4, #1
.L08001102:
	cmp	r4, #0
	beq	.L0800110E
	ldr	r0, [pc, #0x40]
	adds	r1, r7, r0
	movs	r0, #0xb
	strh	r0, [r1]
.L0800110E:
	ldr	r1, [pc, #0x38]
	adds	r0, r7, r1
	ldrh	r0, [r0]
	subs	r0, #3
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0xd
	bls	.L08001120
	b	.L08001694
.L08001120:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x28]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	ldr	r7, [pc, #0x300]
	lsrs	r6, r1, #0x20
	lsrs	r1, r1, #2
	movs	r0, r0
	ldr	r4, [r4, #0x44]
	movs	r0, r0
	ldr	r6, [r4, #0x44]
	movs	r0, r0
	ldr	r0, [r5, #0x44]
	movs	r0, r0
	ldr	r0, [r6, #0x50]
	movs	r0, r0
	ldr	r5, [r5, #0x44]
	movs	r0, r0
	.word	0x00006D32
	.word	0x08001150
	.word	0x08001188
	.word	0x080011A4
	.word	0x08001220
	.word	0x08001290
	.word	0x080012C8
	.word	0x08001314
	.word	0x08001338
	.word	0x08001374
	.word	0x080013AC
	.word	0x08001434
	.word	0x080014EC
	.word	0x08001630
	.word	0x08001654
	.word	0x08001684
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0x4A02E27E
	.word	0x200418B9
	.word	0xE2798008
	.word	0x00006D32
	.word	0x193B4C17
	.word	0x38018818
	.word	0x80182100
	.word	0x28000400
	.word	0x8019DA00
	.word	0x183A4813
	.word	0x4C136811
	.word	0x60111909
	.word	0x42814812
	.word	0x3001DC01
	.word	0x21006010
	.word	0x28005E58
	.word	0xE25DD000
	.word	0x20E06811
	.word	0x428103C0
	.word	0xE257D000
	.word	0x18B84A0B
	.word	0x004921CA
	.word	0xF9DAF05D
	.word	0x18F94B09
	.word	0x6008205A
	.word	0x19394C08
	.word	0x80082005
	.word	0x0000E248
	.word	0x00006D30
	.word	0x00006AB8
	.word	0xFFFF5000
	.word	0x006FFFFF
	.word	0x00006AA0
	.word	0x00006D2C
	.word	0x00006D32
	.word	0x18394807
	.word	0x38016808
	.word	0x281E6008
	.word	0x283CD00C
	.word	0x4904D10F
	.word	0x21C91878
	.word	0xF05D0049
	.word	0xE008F9B3
	.word	0x00006D2C
	.word	0x00006AA0
	.word	0x18B84A0C
	.word	0xF05D490C
	.word	0x4B0CF9A9
	.word	0x680018F8
	.word	0xDD002800
	.word	0x4C07E21A
	.word	0x49091938
	.word	0xF99EF05D
	.word	0x300C1C38
	.word	0xF0072167
	.word	0x4806FC81
	.word	0x20061839
	.word	0xE20B8008
	.word	0x00006AA0
	.word	0x00000195
	.word	0x00006D2C
	.word	0x000001FD
	.word	0x00006D32
	.word	0x18784909
	.word	0x07407800
	.word	0xDB002800
	.word	0x4A07E1FA
	.word	0x490718B8
	.word	0xF97EF05D
	.word	0x469A2301
	.word	0x4C054698
	.word	0x20071939
	.word	0xE1ED8008
	.word	0x00006AB4
	.word	0x00006AA0
	.word	0x00000195
	.word	0x00006D32
	.word	0x183C480D
	.word	0x490D6820
	.word	0x60201840
	.word	0x042D2580
	.word	0xDD0042A8
	.word	0x4A0AE1DA
	.word	0x203C18B9
	.word	0x4B096008
	.word	0x21E118F8
	.word	0xF05D0049
	.word	0x2601F959
	.word	0x4C066025
	.word	0x20081939
	.word	0xE1C98008
	.word	0x00006AD8
	.word	0xFFFEC000
	.word	0x00006D2C
	.word	0x00006AA0
	.word	0x00006D32
	.word	0x18394806
	.word	0x38016808
	.word	0x28006008
	.word	0xE1B7DD00
	.word	0x18B94A03
	.word	0x80082009
	.word	0x0000E1B2
	.word	0x00006D2C
	.word	0x00006D32
	.word	0x18F94B0B
	.word	0x24C06808
	.word	0x19000264
	.word	0x28006008
	.word	0xE1A3DA00
	.word	0x60082000
	.word	0x18394806
	.word	0x70082001
	.word	0x91052101
	.word	0x4A042603
	.word	0x200A18B9
	.word	0xE1958008
	.word	0x00006BBC
	.word	0x00006C6C
	.word	0x00006D32
	.word	0x18FA4B0A
	.word	0x38108810
	.word	0x4C098010
	.word	0x88081939
	.word	0x80083810
	.word	0x5E112000
	.word	0x00402080
	.word	0xD0004281
	.word	0x2101E17E
	.word	0x4A039104
	.word	0xE03818B9
	.word	0x00006C64
	.word	0x00006C6A
	.word	0x00006D32
	.word	0x18F94B1A
	.word	0x80082000
	.word	0x19394C19
	.word	0x03C020E0
	.word	0x49186008
	.word	0x21C91878
	.word	0xF05D0049
	.word	0x4A16F8ED
	.word	0x21CE18B8
	.word	0xF05D0089
	.word	0x4B14F8E7
	.word	0x208018F9
	.word	0x60080400
	.word	0x94052400
	.word	0x20022600
	.word	0x46804682
	.word	0x18B94A0F
	.word	0x70082009
	.word	0x18F833E4
	.word	0x4C0D6006
	.word	0x21801938
	.word	0x80010049
	.word	0x18B83A02
	.word	0x23018001
	.word	0x34CE9304
	.word	0x200C1939
	.word	0xE13D8008
	.word	0x00006D30
	.word	0x00006AB8
	.word	0x00006AA0
	.word	0x00006AC0
	.word	0x00006AD8
	.word	0x00006C6C
	.word	0x00006C64
	.word	0x1C20AC02
	.word	0xF902F7FF
	.word	0xF7FE1C20
	.word	0x1C02FFAF
	.word	0xD11D2A00
	.word	0x18394809
	.word	0x70082001
	.word	0x18784908
	.word	0x4A087002
	.word	0x24A018B8
	.word	0x600403E4
	.word	0x18F84B06
	.word	0xF05D2103
	.word	0x4905F89D
	.word	0xE0221878
	.word	0x00006C6D
	.word	0x00006C6E
	.word	0x00006BF8
	.word	0x00006BE0
	.word	0x00006C58
	.word	0x18B94A11
	.word	0x70082002
	.word	0x18F94B10
	.word	0x70082001
	.word	0x19394C0F
	.word	0x034020C0
	.word	0x490E6008
	.word	0x24881878
	.word	0x60040424
	.word	0x18B83A6D
	.word	0xF05D2106
	.word	0x4B0AF879
	.word	0x600418F8
	.word	0x19394C09
	.word	0x60084809
	.word	0x18394809
	.word	0x8008200D
	.word	0x0000E0E4
	.word	0x00006C6D
	.word	0x00006C6E
	.word	0x00006BF8
	.word	0x00006C18
	.word	0x00006C58
	.word	0x00006D2C
	.word	0x00000924
	.word	0x00006D32
	.word	0x18784918
	.word	0x06007800
	.word	0x28021600
	.word	0x2400D14C
	.word	0xF0071C38
	.word	0x2120F9E9
	.word	0x28004008
	.word	0x1C38D106
	.word	0xF9E2F007
	.word	0x40082110
	.word	0xD0002800
	.word	0x2C002401
	.word	0x4B0DD03A
	.word	0x781118FA
	.word	0x40412001
	.word	0x29007011
	.word	0x4C0AD118
	.word	0x21031938
	.word	0xF836F05D
	.word	0x01C921D8
	.word	0x21051878
	.word	0xF830F05D
	.word	0x18B94A05
	.word	0x034020C0
	.word	0x0000E017
	.word	0x00006C6D
	.word	0x00006C6E
	.word	0x00006BE0
	.word	0x00006C58
	.word	0x18F84B1C
	.word	0xF05D2102
	.word	0x24D8F81D
	.word	0x193801E4
	.word	0xF05D2106
	.word	0x4818F817
	.word	0x20881839
	.word	0x60080400
	.word	0x18784916
	.word	0x00C921E1
	.word	0x1C386001
	.word	0x21CB300C
	.word	0xFAF0F007
	.word	0x1C382400
	.word	0xF99CF007
	.word	0x40082101
	.word	0xD1062800
	.word	0xF0071C38
	.word	0x2108F995
	.word	0x28004008
	.word	0x2401D000
	.word	0xD02D2C00
	.word	0x18B84A09
	.word	0x06007800
	.word	0x28001600
	.word	0x4B03D10E
	.word	0x210418F8
	.word	0xFFEAF05C
	.word	0x0000E00E
	.word	0x00006BE0
	.word	0x00006C58
	.word	0x00006D2C
	.word	0x00006C6E
	.word	0x01E424D8
	.word	0x21071938
	.word	0xFFDAF05C
	.word	0x18394806
	.word	0x6008203C
	.word	0x300C1C38
	.word	0xF00721C5
	.word	0x4A03FAB9
	.word	0x200E18B9
	.word	0xE0438008
	.word	0x00006D2C
	.word	0x00006D32
	.word	0x18F94B04
	.word	0x38016808
	.word	0x28006008
	.word	0x4C02DC38
	.word	0xE00E1939
	.word	0x00006D2C
	.word	0x00006D32
	.word	0x18394806
	.word	0x38016808
	.word	0x28006008
	.word	0x2101DC2A
	.word	0x4A039106
	.word	0x200F18B9
	.word	0xE0238008
	.word	0x00006D2C
	.word	0x00006D32
	.word	0x49099801
	.word	0x2201300C
	.word	0xF0072300
	.word	0x1C38FE8F
	.word	0xF970F007
	.word	0x99016882
	.word	0xF0D16912
	.word	0x4B03FD2D
	.word	0x201018F9
	.word	0xE00B8008
	.word	0x00000889
	.word	0x00006D32
	.word	0x68019801
	.word	0x43084248
	.word	0xDB012800
	.word	0x94072401
.L08001694:
	ldr	r0, [sp, #0x14]
	cmp	r0, #0
	beq	.L080016B6
	ldr	r1, [pc, #0x2c]
	adds	r0, r7, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L080016B6
	ldr	r2, [pc, #0x24]
	adds	r0, r7, r2
	movs	r1, #0xc9
	lsls	r1, r1, #1
	bl	func_0805E5A4
	movs	r3, #0
	str	r3, [sp, #0x14]
.L080016B6:
	adds	r0, r6, #0
	cmp	r0, #2
	beq	.L080016F4
	cmp	r0, #2
	bgt	.L080016D0
	cmp	r0, #1
	beq	.L080016D6
	b	.L0800172A
	.word	0x6AB40000
	.word	0x6AA00000
	.byte	0x00
	.byte	0x00
.L080016D0:
	cmp	r0, #3
	beq	.L08001710
	b	.L0800172A
.L080016D6:
	ldr	r4, [pc, #0x18]
	adds	r0, r7, r4
	movs	r1, #0xdc
	lsls	r1, r1, #2
	bl	func_0805E5A4
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #0xa9
	bl	func_08008B74
	movs	r6, #2
	b	.L0800172A
	.word	0x00006AC0
.L080016F4:
	ldr	r1, [pc, #0x14]
	adds	r0, r7, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0800172A
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #0xa9
	bl	func_08008B90
	b	.L0800172A
	.word	0x00006AD4
.L08001710:
	ldr	r2, [pc, #0x24]
	adds	r0, r7, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0800172A
	ldr	r3, [pc, #0x1c]
	adds	r0, r7, r3
	movs	r1, #0xce
	lsls	r1, r1, #2
	bl	func_0805E5A4
	movs	r6, #0
.L0800172A:
	mov	r0, sl
	cmp	r0, #1
	beq	.L08001740
	cmp	r0, #2
	beq	.L08001760
	b	.L0800177A
	.word	0x6AD40000
	.word	0x6AC00000
	.byte	0x00
	.byte	0x00
.L08001740:
	ldr	r4, [pc, #0x14]
	adds	r2, r7, r4
	ldr	r1, [r2]
	movs	r0, #0xbc
	lsls	r0, r0, #0x10
	cmp	r1, r0
	ble	.L08001760
	ldr	r3, [pc, #0xc]
	adds	r0, r1, r3
	str	r0, [r2]
	b	.L0800177A
	.word	0x6B180000
	.word	0xA0000000
	.byte	0xFF
	.byte	0xFF
.L08001760:
	movs	r4, #0xd6
	lsls	r4, r4, #7
	adds	r0, r7, r4
	ldr	r1, [pc, #0x20]
	bl	func_0805E5A4
	ldr	r0, [pc, #0x1c]
	adds	r1, r7, r0
	movs	r0, #0xbc
	lsls	r0, r0, #0x10
	str	r0, [r1]
	movs	r1, #0
	mov	sl, r1
.L0800177A:
	mov	r0, r8
	cmp	r0, #1
	beq	.L08001790
	cmp	r0, #2
	beq	.L080017B0
	b	.L080017C8
	.word	0x02B60000
	.word	0x6B180000
	.byte	0x00
	.byte	0x00
.L08001790:
	ldr	r3, [pc, #0x14]
	adds	r2, r7, r3
	ldr	r1, [r2]
	ldr	r0, [pc, #0x14]
	cmp	r1, r0
	bgt	.L080017B0
	movs	r4, #0x80
	lsls	r4, r4, #8
	adds	r0, r1, r4
	str	r0, [r2]
	b	.L080017C8
	.word	0x6B380000
	.word	0xFFFF0000
	.byte	0x3F
	.byte	0x00
.L080017B0:
	ldr	r1, [pc, #0x30]
	adds	r0, r7, r1
	ldr	r1, [pc, #0x30]
	bl	func_0805E5A4
	ldr	r2, [pc, #0x30]
	adds	r1, r7, r2
	movs	r0, #0x80
	lsls	r0, r0, #0xf
	str	r0, [r1]
	movs	r3, #0
	mov	r8, r3
.L080017C8:
	ldr	r4, [pc, #0x24]
	adds	r0, r7, r4
	ldrb	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #8
	bls	.L080017DA
	b	.L08001952
.L080017DA:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	ldr	r0, [r4, #0x30]
	movs	r0, r0
	lsrs	r0, r5, #4
	movs	r0, r0
	ldr	r0, [r7, #0x30]
	movs	r0, r0
	.word	0x00006C6C
	.word	0x080017F8
	.word	0x0800181C
	.word	0x08001874
	.word	0x080018AE
	.word	0x08001922
	.word	0x08001952
	.word	0x08001952
	.word	0x08001952
	.word	0x08001952
	.word	0x080018AE
	.word	0x183A480E
	.word	0x23806811
	.word	0x18C9025B
	.word	0x4C0C6011
	.word	0x60011938
	.word	0x1839480B
	.word	0x4C0B6808
	.word	0x60081900
	.word	0x1839480A
	.word	0x18C06808
	.word	0x68116008
	.word	0x42814808
	.word	0xE080DC00
	.word	0x18B94A07
	.word	0xE07B2002
	.word	0x00006B5C
	.word	0x00006B7C
	.word	0x00006B58
	.word	0xFFFF0000
	.word	0x00006B78
	.word	0x005FFFFF
	.word	0x00006C6C
	.word	0x193B4C1B
	.word	0x22806819
	.word	0x18890252
	.word	0x34206019
	.word	0x60011938
	.word	0x18394817
	.word	0x18806808
	.word	0x4A166008
	.word	0x680818B9
	.word	0x19004C15
	.word	0x68196008
	.word	0x42814814
	.word	0x4814DD55
	.word	0x20031839
	.word	0x4A0E7008
	.word	0x20E018B9
	.word	0x60080340
	.word	0x18F94B0C
	.word	0x040020D4
	.word	0x4C0E6008
	.word	0x4807193A
	.word	0x20941839
	.word	0x60080400
	.word	0x49096010
	.word	0x78001878
	.word	0x16000600
	.word	0xD10F2803
	.word	0xE019221E
	.word	0x00006B5C
	.word	0x00006B58
	.word	0x00006B78
	.word	0xFFFF0000
	.word	0x0093FFFF
	.word	0x00006C6C
	.word	0x00006B7C
	.word	0x18F84B30
	.word	0x1C214C30
	.word	0xFE4CF05C
	.word	0x1878492F
	.word	0xF05C1C21
	.word	0x2200FE47
	.word	0x4B2D4691
	.word	0x200418F9
	.word	0x464C7008
	.word	0x21FF0620
	.word	0x18400609
	.word	0x46910E02
	.word	0xDA0E2800
	.word	0x18F84B23
	.word	0x1C214C23
	.word	0xFE32F05C
	.word	0x18784922
	.word	0xF05C1C21
	.word	0x4A21FE2D
	.word	0x200518B9
	.byte	0x08
	.byte	0x70
.L08001952:
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x78]
	adds	r4, r7, r3
	ldrh	r1, [r4]
	strh	r1, [r2]
	strh	r1, [r0, #0x10]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r2, sp
	ldrh	r1, [r4]
	strh	r1, [r2]
	strh	r1, [r0, #0x14]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r2, sp
	ldrh	r1, [r4]
	strh	r1, [r2]
	strh	r1, [r0, #0x18]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r2, sp
	ldrh	r1, [r4]
	strh	r1, [r2]
	strh	r1, [r0, #0x1c]
	adds	r0, r7, #0
	bl	func_080024E0
	ldr	r4, [sp, #0x1c]
	cmp	r4, #0
	bne	.L0800199E
	bl	.L080010BE
.L0800199E:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080019B0
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080019B0:
	ldr	r0, [sp, #0x18]
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00006B40
	.word	0x0000071C
	.word	0x00006B60
	.word	0x00006C6C
	.word	0x00006D30
	.size sub_080010BE, .-sub_080010BE

@ ============================================================
@ func_080019D8   stan 0x080019D8   ours 0x080019D8 (rom 0x0019D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080019D8
	.type func_080019D8, %function
func_080019D8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x3c8]
	add	sp, r4
	adds	r7, r0, #0
	ldr	r1, [pc, #0x3c4]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r1, [pc, #0x3bc]
	movs	r5, #0x80
	lsls	r5, r5, #5
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x3b0]
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x3ac]
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x3a4]
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r0, [pc, #0x3a0]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	Unpack
	ldr	r0, [pc, #0x398]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x80
	lsls	r2, r2, #2
	bl	func_08008E6C
	movs	r4, #0
	add	r0, sp, #8
	mov	sb, r0
	add	r1, sp, #0x10
	mov	sl, r1
	mov	r2, sp
	adds	r2, #0x18
	ldr	r3, [pc, #0x380]
	add	r3, sp, r3
	str	r2, [r3]
	mov	r5, sp
	adds	r5, #0x20
	ldr	r0, [pc, #0x37c]
	add	r0, sp, r0
	str	r5, [r0]
	ldr	r1, [pc, #0x378]
	adds	r1, r7, r1
	ldr	r2, [pc, #0x378]
	add	r2, sp, r2
	str	r1, [r2]
	ldr	r3, [pc, #0x378]
	adds	r3, r7, r3
	movs	r5, #0x81
	lsls	r5, r5, #5
	add	r5, sp, r5
	str	r3, [r5]
	ldr	r0, [pc, #0x370]
	adds	r0, r7, r0
	movs	r1, #0x80
	lsls	r1, r1, #5
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r2, [pc, #0x368]
	adds	r2, r7, r2
	ldr	r3, [pc, #0x368]
	add	r3, sp, r3
	str	r2, [r3]
	ldr	r5, [pc, #0x364]
	adds	r5, r7, r5
	ldr	r0, [pc, #0x364]
	add	r0, sp, r0
	str	r5, [r0]
	ldr	r1, [pc, #0x364]
	adds	r1, r7, r1
	ldr	r2, [pc, #0x364]
	add	r2, sp, r2
	str	r1, [r2]
	ldr	r3, [pc, #0x360]
	adds	r3, r7, r3
	ldr	r5, [pc, #0x360]
	add	r5, sp, r5
	str	r3, [r5]
	ldr	r0, [pc, #0x360]
	adds	r0, r7, r0
	ldr	r1, [pc, #0x360]
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r2, [pc, #0x35c]
	adds	r2, r7, r2
	ldr	r3, [pc, #0x35c]
	add	r3, sp, r3
	str	r2, [r3]
	ldr	r5, [pc, #0x35c]
	adds	r5, r7, r5
	ldr	r0, [pc, #0x35c]
	add	r0, sp, r0
	str	r5, [r0]
.L08001AC0:
	ldr	r1, [pc, #0x358]
	lsls	r0, r4, #2
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	r1, sp
	bl	Unpack
	lsls	r0, r4, #0xc
	movs	r3, #0
	adds	r4, #1
	mov	r8, r4
	ldr	r1, [pc, #0x348]
	adds	r1, r7, r1
	ldr	r2, [pc, #0x348]
	add	r2, sp, r2
	str	r1, [r2]
	ldr	r4, [pc, #0x344]
	adds	r4, r7, r4
	ldr	r5, [pc, #0x344]
	add	r5, sp, r5
	str	r4, [r5]
	movs	r1, #0xc0
	lsls	r1, r1, #8
	adds	r1, r1, r0
	mov	ip, r1
.L08001AF2:
	lsls	r2, r3, #6
	lsls	r1, r3, #7
	adds	r6, r3, #1
	add	r0, sp, #0x40
	adds	r4, r1, r0
	mov	r5, sp
	adds	r3, r1, r5
	add	r2, ip
	movs	r5, #0x1f
.L08001B04:
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r1, r2, r0
	ldrh	r0, [r3]
	strh	r0, [r1]
	ldr	r0, [pc, #0x320]
	adds	r1, r2, r0
	ldrh	r0, [r4]
	strh	r0, [r1]
	adds	r4, #2
	adds	r3, #2
	adds	r2, #2
	subs	r5, #1
	cmp	r5, #0
	bge	.L08001B04
	adds	r3, r6, #0
	cmp	r3, #0x1f
	ble	.L08001AF2
	mov	r4, r8
	cmp	r4, #3
	ble	.L08001AC0
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r1, sp
	movs	r3, #0xfa
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r4, #0
	strh	r2, [r0]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r2, sp
	ldr	r5, [pc, #0x2e8]
	adds	r1, r5, #0
	strh	r1, [r2]
	strh	r1, [r0, #8]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x2dc]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r2, sp
	ldr	r5, [pc, #0x2d0]
	adds	r1, r5, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x2c4]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x10]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x12]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x14]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x16]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x18]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1a]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1c]
	adds	r0, r7, #0
	bl	sub_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	mov	r0, sp
	str	r4, [sp]
	strh	r4, [r0, #4]
	str	r4, [sp, #8]
	mov	r5, sb
	strh	r4, [r5, #4]
	str	r4, [sp, #0x10]
	mov	r0, sl
	strh	r4, [r0, #4]
	str	r4, [sp, #0x18]
	ldr	r1, [pc, #0x1d4]
	add	r1, sp, r1
	ldr	r1, [r1]
	strh	r4, [r1, #4]
	ldr	r2, [pc, #0x244]
	adds	r0, r7, r2
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [pc, #0x1cc]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	ldr	r5, [pc, #0x1b0]
	add	r5, sp, r5
	ldr	r6, [r5]
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r4, r5}
	stm	r1!, {r4, r5}
	ldr	r0, [sp, #0x10]
	movs	r1, #0x90
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r1, [pc, #0x200]
	movs	r2, #0xe0
	bl	func_08008E6C
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08001C5A
	mov	r3, sb
	ldrh	r2, [r3, #4]
.L08001C5A:
	ldr	r1, [pc, #0x1f0]
	bl	func_08008E6C
	ldr	r0, [sp, #8]
	movs	r1, #0
	cmp	r0, #0
	beq	.L08001C6C
	mov	r4, sb
	ldrh	r1, [r4, #4]
.L08001C6C:
	lsrs	r0, r1, #5
	ldr	r5, [pc, #0x1e0]
	adds	r4, r7, r5
	strh	r0, [r4]
	ldr	r1, [pc, #0x1dc]
	adds	r0, r7, r1
	movs	r2, #0xf0
	lsls	r2, r2, #0xf
	mov	r8, r2
	str	r2, [r0]
	ldr	r3, [pc, #0x1d4]
	adds	r1, r7, r3
	ldr	r0, [pc, #0x1d4]
	str	r0, [r1]
	subs	r5, #0xa0
	adds	r0, r7, r5
	ldr	r1, [r0]
	ldr	r2, [r1]
	mov	ip, r2
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	movs	r3, #0x81
	lsls	r3, r3, #5
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	mov	r5, ip
	ldr	r3, [r5, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r3, [sp, #8]
	movs	r5, #0
	ldrsh	r0, [r4, r5]
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x178]
	adds	r1, r0, r2
	movs	r2, #0
	cmp	r3, #0
	beq	.L08001CDE
	mov	r4, sb
	ldrh	r2, [r4, #4]
.L08001CDE:
	adds	r0, r3, #0
	bl	func_08008E6C
	ldr	r5, [pc, #0x178]
	adds	r0, r7, r5
	mov	r1, r8
	str	r1, [r0]
	ldr	r2, [pc, #0x174]
	adds	r1, r7, r2
	movs	r0, #0xb0
	lsls	r0, r0, #0xf
	str	r0, [r1]
	ldr	r3, [pc, #0x170]
	adds	r4, r7, r3
	movs	r1, #0xb0
	lsls	r1, r1, #1
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	movs	r4, #0x80
	lsls	r4, r4, #5
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r4, r5}
	stm	r1!, {r2, r4, r5}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x10]
	movs	r5, #0xd9
	lsls	r5, r5, #7
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x11c]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08001D5C
	mov	r3, sl
	ldrh	r2, [r3, #4]
.L08001D5C:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0x10c]
	adds	r0, r7, r4
	movs	r5, #0x84
	lsls	r5, r5, #0x11
	str	r5, [r0]
	ldr	r1, [pc, #0x104]
	adds	r0, r7, r1
	movs	r2, #0x94
	lsls	r2, r2, #0x10
	mov	r8, r2
	str	r2, [r0]
	ldr	r3, [pc, #0xfc]
	adds	r4, r7, r3
	ldr	r1, [pc, #0xfc]
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [pc, #0x58]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	b	.L08001E80
	.word	0xFFFFEFC8
	.word	0x06007FE0
	.word	0x0600C000
	.word	0x0600D000
	.word	0x0600E000
	.word	0x0600F000
	.word	0x084D1154
	.word	0x084D4AC4
	.word	0x00001030
	.word	0x00001034
	.word	0x00006BA4
	.word	0x0000101C
	.word	0x00006BC4
	.word	0x00006AA4
	.word	0x00006AC4
	.word	0x00001004
	.word	0x00006AE4
	.word	0x00001008
	.word	0x00006B04
	.word	0x0000100C
	.word	0x00006B24
	.word	0x00001010
	.word	0x00006B44
	.word	0x00001014
	.word	0x00006B84
	.word	0x00001018
	.word	0x00006BE4
	.word	0x00001024
	.word	0x080E7AA4
	.word	0x00006C04
	.word	0x00001028
	.word	0x00006C24
	.word	0x0000102C
	.word	0x06000800
	.word	0x00005843
	.word	0x00005A42
	.word	0x00005C41
	.word	0x00005E40
	.word	0x00006BA0
	.word	0x05000320
	.word	0x06010000
	.word	0x00006C60
	.word	0x00006BB8
	.word	0x00006BBC
	.word	0xFFC80000
	.word	0x00006BD8
	.word	0x00006BDC
	.word	0x00006AA0
	.word	0x05000200
	.word	0x00006AB8
	.word	0x00006ABC
	.word	0x00006AC0
	.word	0x00000342
.L08001E80:
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #0x10]
	ldr	r1, [pc, #0x3c4]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x3bc]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08001EAE
	mov	r3, sl
	ldrh	r2, [r3, #4]
.L08001EAE:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0x3a8]
	adds	r0, r7, r4
	str	r5, [r0]
	ldr	r5, [pc, #0x3a8]
	adds	r0, r7, r5
	mov	r1, r8
	str	r1, [r0]
	ldr	r2, [pc, #0x3a4]
	adds	r0, r7, r2
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [pc, #0x39c]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r4, r5}
	stm	r1!, {r2, r4, r5}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x10]
	ldr	r5, [pc, #0x370]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x350]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08001F1A
	mov	r3, sl
	ldrh	r2, [r3, #4]
.L08001F1A:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0x350]
	adds	r0, r7, r4
	movs	r5, #0xa0
	lsls	r5, r5, #0xe
	str	r5, [r0]
	ldr	r0, [pc, #0x34c]
	adds	r1, r7, r0
	movs	r0, #0xa8
	lsls	r0, r0, #0xf
	str	r0, [r1]
	movs	r1, #0xd6
	lsls	r1, r1, #7
	adds	r4, r7, r1
	ldr	r1, [pc, #0x340]
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [pc, #0x334]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r4, r5}
	stm	r1!, {r2, r4, r5}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x10]
	ldr	r5, [pc, #0x308]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x2d4]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08001F96
	mov	r3, sl
	ldrh	r2, [r3, #4]
.L08001F96:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0x2e8]
	adds	r1, r7, r4
	movs	r0, #0x88
	lsls	r0, r0, #0x11
	str	r0, [r1]
	ldr	r5, [pc, #0x2e4]
	adds	r0, r7, r5
	mov	r1, r8
	str	r1, [r0]
	ldr	r2, [pc, #0x2e0]
	adds	r4, r7, r2
	ldr	r1, [pc, #0x2e0]
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [pc, #0x2d4]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r4, r5}
	stm	r1!, {r2, r4, r5}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r5, [pc, #0x2a8]
	adds	r1, r7, r5
	ldr	r0, [pc, #0x2a8]
	str	r0, [r1]
	ldr	r1, [pc, #0x2a8]
	adds	r0, r7, r1
	mov	r2, r8
	str	r2, [r0]
	ldr	r3, [pc, #0x2a4]
	adds	r4, r7, r3
	movs	r5, #0xe6
	lsls	r5, r5, #3
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0805E5A4
	ldr	r1, [pc, #0x298]
	adds	r0, r7, r1
	adds	r1, r5, #0
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [pc, #0x28c]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r4, r5}
	stm	r1!, {r2, r4, r5}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x10]
	ldr	r5, [pc, #0x260]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x1fc]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0800206E
	mov	r3, sl
	ldrh	r2, [r3, #4]
.L0800206E:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0x240]
	adds	r0, r7, r4
	movs	r5, #0xa0
	lsls	r5, r5, #0xe
	str	r5, [r0]
	ldr	r1, [pc, #0x23c]
	adds	r0, r7, r1
	movs	r2, #0x80
	lsls	r2, r2, #0xe
	str	r2, [r0]
	ldr	r3, [pc, #0x234]
	adds	r1, r7, r3
	movs	r0, #0xc8
	lsls	r0, r0, #0x10
	str	r0, [r1]
	adds	r4, #0x24
	adds	r0, r7, r4
	str	r2, [r0]
	movs	r5, #0xd7
	lsls	r5, r5, #7
	adds	r4, r7, r5
	ldr	r1, [pc, #0x224]
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	ldr	r0, [pc, #0x218]
	add	r0, sp, r0
	ldr	r0, [r0]
	mov	r8, r0
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r5, [sp, #0x10]
	ldr	r1, [pc, #0x1e8]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x16c]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080020FC
	mov	r3, sl
	ldrh	r2, [r3, #4]
.L080020FC:
	adds	r0, r5, #0
	bl	func_08008E6C
	ldr	r5, [sp, #8]
	ldr	r1, [pc, #0x1c8]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x1c0]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08002120
	mov	r3, sb
	ldrh	r2, [r3, #4]
.L08002120:
	adds	r0, r5, #0
	bl	func_08008E6C
	ldr	r1, [pc, #0x1b0]
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	mov	r5, r8
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r5, [sp, #8]
	ldr	r1, [pc, #0x178]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x164]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0800217E
	mov	r3, sb
	ldrh	r2, [r3, #4]
.L0800217E:
	adds	r0, r5, #0
	bl	func_08008E6C
	ldr	r1, [pc, #0x158]
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [pc, #0x130]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r4, r5}
	stm	r1!, {r2, r4, r5}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #8]
	ldr	r5, [pc, #0x11c]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x100]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080021E0
	mov	r3, sb
	ldrh	r2, [r3, #4]
.L080021E0:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r5, [pc, #0x100]
	adds	r4, r7, r5
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [pc, #0xf0]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r4, r5}
	stm	r1!, {r2, r4, r5}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x10]
	movs	r5, #0xda
	lsls	r5, r5, #7
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x20]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08002248
	mov	r3, sl
	ldrh	r2, [r3, #4]
.L08002248:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [sp, #8]
	ldr	r5, [pc, #0x9c]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	b	.L080022F4
	.word	0x00006CB8
	.word	0x05000200
	.word	0x00006AD8
	.word	0x00006ADC
	.word	0x00006AE0
	.word	0x00001008
	.word	0x00006C90
	.word	0x00006AF8
	.word	0x00006AFC
	.word	0x000002B2
	.word	0x0000100C
	.word	0x00006CA0
	.word	0x00006B18
	.word	0x00006B1C
	.word	0x00006B20
	.word	0x00000924
	.word	0x00001010
	.word	0x00006B38
	.word	0xFFF00000
	.word	0x00006B3C
	.word	0x00006B40
	.word	0x00006B60
	.word	0x00001014
	.word	0x00006CC8
	.word	0x00006B58
	.word	0x00006B5C
	.word	0x00006B78
	.word	0x0000091A
	.word	0x00001018
	.word	0x00006CE8
	.word	0x00006CD0
	.word	0x06010000
	.word	0x0000091B
	.word	0x00006CD8
	.word	0x0000091C
	.word	0x00006CE0
	.word	0x00006BE0
	.word	0x00001024
	.word	0x00006CF0
.L080022F4:
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x1a0]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0800230A
	mov	r3, sb
	ldrh	r2, [r3, #4]
.L0800230A:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0x18c]
	adds	r0, r7, r4
	movs	r5, #0xe0
	lsls	r5, r5, #0xf
	str	r5, [r0]
	movs	r0, #0xd8
	lsls	r0, r0, #7
	adds	r4, r7, r0
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [pc, #0x170]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #8]
	ldr	r1, [pc, #0x144]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x12c]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0800237C
	mov	r3, sb
	ldrh	r2, [r3, #4]
.L0800237C:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0x128]
	adds	r0, r7, r4
	str	r5, [r0]
	ldr	r5, [pc, #0x124]
	adds	r0, r7, r5
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [pc, #0x11c]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r4, r5}
	stm	r1!, {r2, r4, r5}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x10]
	ldr	r5, [pc, #0xf0]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0xe8]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080023E0
	mov	r3, sl
	ldrh	r2, [r3, #4]
.L080023E0:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [sp, #8]
	ldr	r5, [pc, #0xd4]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0xa4]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08002404
	mov	r3, sb
	ldrh	r2, [r3, #4]
.L08002404:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0xb8]
	adds	r0, r7, r4
	movs	r5, #0xf0
	lsls	r5, r5, #0xf
	str	r5, [r0]
	ldr	r0, [pc, #0xb0]
	adds	r1, r7, r0
	movs	r0, #0x90
	lsls	r0, r0, #0x10
	str	r0, [r1]
	ldr	r2, [pc, #0xac]
	adds	r1, r7, r2
	adds	r0, r6, #0
	movs	r2, #0
	bl	func_0805E4D4
	mov	r1, sp
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x10]
	ldr	r1, [pc, #0x90]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x70]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08002458
	mov	r3, sl
	ldrh	r2, [r3, #4]
.L08002458:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [sp, #8]
	ldr	r1, [pc, #0x70]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x2c]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0800247C
	mov	r3, sb
	ldrh	r2, [r3, #4]
.L0800247C:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0x54]
	adds	r0, r7, r4
	str	r5, [r0]
	ldr	r3, [pc, #0x50]
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x06010000
	.word	0x00006BFC
	.word	0x00001028
	.word	0x00006CF8
	.word	0x00006C1C
	.word	0x00006C20
	.word	0x0000102C
	.word	0x00006D10
	.word	0x05000200
	.word	0x00006D08
	.word	0x00006C38
	.word	0x00006C3C
	.word	0x00006A40
	.word	0x00006D20
	.word	0x00006D18
	.word	0x00006C5C
	.word	0x00001038
	.size func_080019D8, .-func_080019D8

@ ============================================================
@ func_080024E0   stan 0x080024E0   ours 0x080024E0 (rom 0x0024E0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080024E0
	.type func_080024E0, %function
func_080024E0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xa4
	adds	r7, r0, #0
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0
	mov	r8, r2
	mov	r3, r8
	strh	r3, [r0]
	strh	r3, [r0, #2]
	strh	r3, [r0, #4]
	strh	r3, [r0, #6]
	strh	r3, [r0, #8]
	mov	r4, r8
	str	r4, [sp, #0xc]
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	str	r4, [sp, #0x14]
	strb	r1, [r0, #0x18]
	add	r6, sp, #0x1c
	str	r4, [sp, #0x1c]
	strh	r4, [r6, #4]
	add	r5, sp, #0x24
	str	r4, [sp, #0x24]
	mov	r0, r8
	strh	r0, [r5, #4]
	add	r0, sp, #0x2c
	mov	r1, r8
	str	r1, [sp, #0x2c]
	strh	r1, [r0, #4]
	add	r0, sp, #0x34
	str	r1, [sp, #0x34]
	mov	r2, r8
	strh	r2, [r0, #4]
	ldr	r3, [pc, #0x3b0]
	adds	r4, r7, r3
	ldr	r1, [pc, #0x3b0]
	adds	r0, r7, r1
	bl	func_0805E634
	str	r0, [r4]
	ldr	r2, [pc, #0x3ac]
	adds	r4, r7, r2
	ldr	r3, [pc, #0x3ac]
	adds	r0, r7, r3
	bl	func_0805E634
	str	r0, [r4]
	ldr	r0, [pc, #0x3a4]
	adds	r4, r7, r0
	ldr	r1, [pc, #0x3a4]
	adds	r0, r7, r1
	bl	func_0805E634
	str	r0, [r4]
	ldr	r2, [pc, #0x3a0]
	adds	r4, r7, r2
	movs	r3, #0xd6
	lsls	r3, r3, #7
	adds	r0, r7, r3
	bl	func_0805E634
	str	r0, [r4]
	ldr	r0, [pc, #0x394]
	adds	r4, r7, r0
	ldr	r1, [pc, #0x394]
	adds	r0, r7, r1
	bl	func_0805E634
	str	r0, [r4]
	ldr	r2, [pc, #0x38c]
	adds	r4, r7, r2
	ldr	r3, [pc, #0x38c]
	adds	r0, r7, r3
	bl	func_0805E634
	str	r0, [r4]
	ldr	r4, [pc, #0x388]
	adds	r4, r4, r7
	mov	sl, r4
	movs	r0, #0
	ldrsb	r0, [r4, r0]
	add	r5, sp, #0x3c
	mov	sb, r5
	cmp	r0, #0
	bne	.L08002596
	b	.L080027C4
.L08002596:
	ldr	r6, [pc, #0x378]
	adds	r4, r7, r6
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	ldr	r5, [pc, #0x370]
	adds	r0, r7, r5
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	memcpy
	add	r1, sp, #0x1c
	mov	r0, sb
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	movs	r6, #0x1a
	ldrsh	r1, [r4, r6]
	mov	r0, sp
	strh	r1, [r0]
	movs	r0, #0x1e
	ldrsh	r1, [r4, r0]
	mov	r0, sp
	strh	r1, [r0, #2]
	mov	r1, r8
	strh	r1, [r0, #8]
	ldr	r2, [pc, #0x334]
	adds	r0, r7, r2
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	ldr	r3, [pc, #0x328]
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r0, #1
	strb	r0, [r1, #0x18]
	adds	r0, r7, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08002618
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L08002618:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	ldr	r5, [pc, #0x2fc]
	adds	r4, r7, r5
	ldr	r6, [pc, #0x2fc]
	adds	r5, r7, r6
	adds	r0, r5, #0
	bl	func_0805E634
	str	r0, [r4]
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	ldr	r4, [pc, #0x2f0]
	adds	r0, r7, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	memcpy
	add	r1, sp, #0x1c
	mov	r0, sb
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r4, r6}
	stm	r1!, {r2, r4, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	movs	r6, #0x1a
	ldrsh	r1, [r5, r6]
	mov	r0, sp
	strh	r1, [r0]
	movs	r0, #0x1e
	ldrsh	r1, [r5, r0]
	mov	r0, sp
	strh	r1, [r0, #2]
	ldr	r1, [pc, #0x2b4]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	movs	r2, #0xda
	lsls	r2, r2, #7
	adds	r6, r7, r2
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	adds	r0, r7, #0
	bl	sub_08008928
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080026A6
	mov	r3, sp
	ldrh	r2, [r3, #0x20]
.L080026A6:
	mov	r3, sp
	bl	func_0805E6E0
	mov	r4, sl
	movs	r0, #0
	ldrsb	r0, [r4, r0]
	cmp	r0, #2
	bne	.L0800273E
	ldr	r5, [pc, #0x278]
	adds	r4, r7, r5
	movs	r0, #0xd8
	lsls	r0, r0, #7
	adds	r5, r7, r0
	adds	r0, r5, #0
	bl	func_0805E634
	str	r0, [r4]
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	ldr	r4, [pc, #0x264]
	adds	r0, r7, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	memcpy
	add	r1, sp, #0x1c
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r4, #0x1a
	ldrsh	r1, [r5, r4]
	mov	r0, sp
	strh	r1, [r0]
	movs	r0, #0x1e
	ldrsh	r1, [r5, r0]
	mov	r0, sp
	strh	r1, [r0, #2]
	ldr	r1, [pc, #0x228]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	adds	r0, r7, #0
	bl	sub_08008928
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	cmp	r1, #0
	beq	.L08002738
	mov	r3, sp
	ldrh	r2, [r3, #0x20]
.L08002738:
	mov	r3, sp
	bl	func_0805E6E0
.L0800273E:
	ldr	r5, [pc, #0x1fc]
	adds	r4, r7, r5
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	ldr	r6, [pc, #0x1f0]
	adds	r0, r7, r6
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	memcpy
	add	r1, sp, #0x1c
	mov	r0, sb
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r5, r6}
	stm	r1!, {r5, r6}
	movs	r0, #0x1a
	ldrsh	r1, [r4, r0]
	mov	r0, sp
	strh	r1, [r0]
	movs	r2, #0x1e
	ldrsh	r1, [r4, r2]
	strh	r1, [r0, #2]
	ldr	r3, [pc, #0x1b8]
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	ldr	r4, [pc, #0x1ac]
	adds	r0, r7, r4
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	adds	r0, r7, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080027BC
	mov	r5, sp
	ldrh	r2, [r5, #0x20]
.L080027BC:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L080027C4:
	ldr	r6, [pc, #0x184]
	adds	r4, r7, r6
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	ldr	r5, [pc, #0x180]
	adds	r0, r7, r5
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	memcpy
	add	r1, sp, #0x1c
	mov	r0, sb
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	movs	r6, #0x1a
	ldrsh	r1, [r4, r6]
	mov	r0, sp
	movs	r6, #0
	strh	r1, [r0]
	movs	r0, #0x1e
	ldrsh	r1, [r4, r0]
	mov	r0, sp
	strh	r1, [r0, #2]
	strh	r6, [r0, #8]
	strh	r6, [r0, #6]
	strh	r6, [r0, #4]
	mov	r1, sp
	movs	r0, #1
	strb	r0, [r1, #0x18]
	adds	r0, r7, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08002830
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L08002830:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	ldr	r5, [pc, #0x118]
	adds	r0, r7, r5
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	cmp	r0, #9
	bgt	.L08002846
	b	.L08002994
.L08002846:
	adds	r0, r7, #0
	bl	sub_08008928
	ldr	r2, [pc, #0x108]
	adds	r5, r7, r2
	adds	r0, #4
	ldrh	r1, [r5]
	strh	r1, [r0, #6]
	ldrh	r1, [r5, #2]
	strh	r1, [r0, #0xe]
	ldrh	r1, [r5, #4]
	strh	r1, [r0, #0x16]
	ldrh	r1, [r5, #6]
	strh	r1, [r0, #0x1e]
	ldr	r3, [pc, #0xf8]
	adds	r3, r3, r7
	mov	r8, r3
	ldr	r1, [r3]
	ldr	r4, [r1]
	ldrh	r2, [r3, #0xc]
	ldr	r3, [pc, #0xf0]
	adds	r0, r7, r3
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r4, #0x10]
	bl	sub_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	memcpy
	add	r1, sp, #0x1c
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r4}
	stm	r1!, {r2, r4}
	mov	r3, r8
	movs	r4, #0x1a
	ldrsh	r1, [r3, r4]
	mov	r0, sp
	strh	r1, [r0]
	movs	r0, #0x1e
	ldrsh	r1, [r3, r0]
	mov	r0, sp
	strh	r1, [r0, #2]
	strh	r6, [r0, #8]
	mov	r1, sp
	ldr	r2, [pc, #0xb0]
	adds	r0, r7, r2
	ldrh	r0, [r0]
	strh	r0, [r1, #6]
	mov	r0, sp
	strh	r6, [r0, #4]
	movs	r0, #0
	strb	r0, [r1, #0x11]
	movs	r3, #0
	ldrsh	r1, [r5, r3]
	movs	r0, #0x80
	lsls	r0, r0, #1
	cmp	r1, r0
	bne	.L0800296C
	ldr	r4, [pc, #0x98]
	adds	r0, r7, r4
	movs	r5, #0
	ldrsh	r0, [r0, r5]
	cmp	r0, r1
	bne	.L0800296C
	str	r6, [sp, #0x14]
	b	.L08002970
	.word	0x6AB40000
	.word	0x6AA00000
	.word	0x6AD40000
	.word	0x6AC00000
	.word	0x6AF40000
	.word	0x6AE00000
	.word	0x6B140000
	.word	0x6B340000
	.word	0x6B200000
	.word	0x6B540000
	.word	0x6B400000
	.word	0x6C6D0000
	.word	0x6C200000
	.word	0x6C240000
	.word	0x6D080000
	.word	0x6D100000
	.word	0x6BF40000
	.word	0x6BE00000
	.word	0x6BE40000
	.word	0x6CF00000
	.word	0x6C140000
	.word	0x6C040000
	.word	0x6CF80000
	.word	0x6C400000
	.word	0x6C440000
	.word	0x6D180000
	.word	0x6D200000
	.word	0x6BA00000
	.word	0x6BA40000
	.word	0x6D320000
	.word	0x6C640000
	.word	0x6BC00000
	.word	0x6BC40000
	.word	0x6C600000
	.word	0x6C6A0000
	.byte	0x00
	.byte	0x00
.L0800296C:
	movs	r0, #1
	str	r0, [sp, #0x14]
.L08002970:
	mov	r0, sp
	movs	r1, #1
	strb	r1, [r0, #0x18]
	adds	r0, r7, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0800298C
	mov	r6, sp
	ldrh	r2, [r6, #0x20]
.L0800298C:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L08002994:
	ldr	r0, [pc, #0xf0]
	adds	r4, r7, r0
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	ldr	r5, [pc, #0xec]
	adds	r0, r7, r5
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	memcpy
	add	r1, sp, #0x1c
	mov	r0, sb
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	movs	r6, #0x1a
	ldrsh	r1, [r4, r6]
	mov	r0, sp
	movs	r5, #0
	strh	r1, [r0]
	movs	r0, #0x1e
	ldrsh	r1, [r4, r0]
	mov	r0, sp
	strh	r1, [r0, #2]
	strh	r5, [r0, #8]
	ldr	r1, [pc, #0xac]
	adds	r4, r7, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	movs	r2, #0xd9
	lsls	r2, r2, #7
	adds	r0, r7, r2
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	str	r5, [sp, #0x14]
	mov	r0, sp
	movs	r3, #1
	mov	sl, r3
	mov	r5, sl
	strb	r5, [r0, #0x18]
	ldr	r6, [pc, #0x84]
	adds	r0, r7, r6
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	ldr	r1, [pc, #0x80]
	adds	r1, r7, r1
	str	r1, [sp, #0x8c]
	ldr	r2, [pc, #0x80]
	adds	r2, r7, r2
	str	r2, [sp, #0x90]
	ldr	r3, [pc, #0x7c]
	adds	r3, r7, r3
	str	r3, [sp, #0x94]
	ldr	r5, [pc, #0x7c]
	adds	r5, r7, r5
	str	r5, [sp, #0x98]
	cmp	r0, #0
	blt	.L08002A32
	b	.L08002BA4
.L08002A32:
	adds	r0, r7, #0
	bl	sub_08008918
	adds	r5, r0, #0
	ldr	r6, [sp, #0x24]
	mov	r8, r6
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08002A54
	mov	r0, sp
	ldrh	r3, [r0, #0x28]
.L08002A54:
	str	r5, [sp, #0x9c]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x4c]
	adds	r2, r2, r1
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08002AAC
	cmp	r1, #0
	beq	.L08002A7C
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002A7C:
	ldr	r5, [sp, #0x9c]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08002BA4
	.word	0x6AA00000
	.word	0x6AA40000
	.word	0x6C780000
	.word	0x6AB40000
	.word	0x6AC40000
	.word	0x6AE40000
	.word	0x6B040000
	.word	0x6B240000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L08002AAC:
	mov	r8, r1
	mov	r6, sl
	str	r6, [sp, #0x60]
	ldr	r1, [sp, #0x9c]
	ldr	r0, [r1]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x5c]
	add	r1, sp, #0x60
	add	r0, sp, #0x5c
	cmp	r4, #1
	bhs	.L08002AC8
	adds	r0, r1, #0
.L08002AC8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08002AE6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sl, r4
	cmp	r0, #0
	bne	.L08002AEA
	mov	r0, sl
	bl	func_080D3378
	b	.L08002AEA
.L08002AE6:
	movs	r0, #0
	mov	sl, r0
.L08002AEA:
	adds	r5, r0, #0
	str	r5, [sp, #0xa0]
	ldr	r3, [sp, #0x9c]
	ldr	r2, [r3]
	adds	r3, r5, #0
	ldr	r4, [pc, #0x4c]
	adds	r4, r7, r4
	str	r4, [sp, #0x8c]
	ldr	r5, [pc, #0x4c]
	adds	r5, r7, r5
	str	r5, [sp, #0x90]
	ldr	r6, [pc, #0x48]
	adds	r6, r7, r6
	str	r6, [sp, #0x94]
	ldr	r0, [pc, #0x48]
	adds	r0, r7, r0
	str	r0, [sp, #0x98]
	cmp	r2, r8
	beq	.L08002B28
.L08002B10:
	cmp	r3, #0
	beq	.L08002B20
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002B20:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08002B10
.L08002B28:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x60]
	cmp	r0, #1
	bne	.L08002B54
	cmp	r5, #0
	beq	.L08002B40
	adds	r0, r5, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002B40:
	adds	r5, #0x10
	b	.L08002B7C
	.word	0x00006AC4
	.word	0x00006AE4
	.word	0x00006B04
	.word	0x00006B24
.L08002B54:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L08002B7A
.L08002B5C:
	cmp	r2, #0
	beq	.L08002B6C
	adds	r0, r2, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002B6C:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L08002B5C
.L08002B7A:
	adds	r5, r2, #0
.L08002B7C:
	ldr	r6, [sp, #0x9c]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08002B8E
.L08002B88:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08002B88
.L08002B8E:
	cmp	r0, #0
	beq	.L08002B96
	bl	free
.L08002B96:
	ldr	r0, [sp, #0xa0]
	add	r0, sl
	ldr	r1, [sp, #0xa0]
	ldr	r2, [sp, #0x9c]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08002BA4:
	adds	r0, r7, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08002BBA
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L08002BBA:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	mov	r0, sp
	movs	r5, #0
	ldrsh	r1, [r0, r5]
	movs	r6, #2
	ldrsh	r2, [r0, r6]
	adds	r0, r7, #0
	movs	r3, #1
	bl	func_080035E0
	ldr	r0, [pc, #0xd0]
	adds	r4, r7, r0
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r5, [sp, #0x8c]
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	memcpy
	add	r1, sp, #0x1c
	mov	r0, sb
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	movs	r6, #0x1a
	ldrsh	r1, [r4, r6]
	mov	r0, sp
	movs	r2, #0
	strh	r1, [r0]
	movs	r0, #0x1e
	ldrsh	r1, [r4, r0]
	mov	r0, sp
	strh	r1, [r0, #2]
	strh	r2, [r0, #8]
	ldr	r1, [pc, #0x8c]
	adds	r4, r7, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	ldr	r2, [pc, #0x80]
	adds	r0, r7, r2
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	mov	r0, sp
	movs	r3, #1
	mov	sl, r3
	mov	r5, sl
	strb	r5, [r0, #0x18]
	ldr	r6, [pc, #0x6c]
	adds	r0, r7, r6
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08002C54
	b	.L08002D8A
.L08002C54:
	adds	r0, r7, #0
	bl	sub_08008918
	adds	r5, r0, #0
	ldr	r0, [sp, #0x24]
	mov	r8, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08002C76
	mov	r1, sp
	ldrh	r3, [r1, #0x28]
.L08002C76:
	str	r5, [sp, #0x9c]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x3c]
	adds	r2, r2, r4
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08002CBC
	cmp	r1, #0
	beq	.L08002C9E
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002C9E:
	ldr	r3, [sp, #0x9c]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L08002D8A
	.word	0x00006AC0
	.word	0x00006CB0
	.word	0x00006CB8
	.word	0x00006AD4
	.word	0x06010000
.L08002CBC:
	mov	r8, r1
	mov	r4, sl
	str	r4, [sp, #0x68]
	ldr	r5, [sp, #0x9c]
	ldr	r0, [r5]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x64]
	add	r1, sp, #0x68
	add	r0, sp, #0x64
	cmp	r4, #1
	bhs	.L08002CD6
	adds	r0, r1, #0
.L08002CD6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08002CF4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sl, r4
	cmp	r0, #0
	bne	.L08002CF8
	mov	r0, sl
	bl	func_080D3378
	b	.L08002CF8
.L08002CF4:
	movs	r0, #0
	mov	sl, r0
.L08002CF8:
	adds	r5, r0, #0
	str	r5, [sp, #0xa0]
	ldr	r6, [sp, #0x9c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08002D1E
.L08002D06:
	cmp	r3, #0
	beq	.L08002D16
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002D16:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08002D06
.L08002D1E:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x68]
	cmp	r0, #1
	bne	.L08002D3A
	cmp	r5, #0
	beq	.L08002D36
	adds	r0, r5, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002D36:
	adds	r5, #0x10
	b	.L08002D62
.L08002D3A:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L08002D60
.L08002D42:
	cmp	r2, #0
	beq	.L08002D52
	adds	r0, r2, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002D52:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L08002D42
.L08002D60:
	adds	r5, r2, #0
.L08002D62:
	ldr	r6, [sp, #0x9c]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08002D74
.L08002D6E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08002D6E
.L08002D74:
	cmp	r0, #0
	beq	.L08002D7C
	bl	free
.L08002D7C:
	ldr	r0, [sp, #0xa0]
	add	r0, sl
	ldr	r1, [sp, #0xa0]
	ldr	r2, [sp, #0x9c]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08002D8A:
	adds	r0, r7, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08002DA0
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L08002DA0:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	mov	r0, sp
	movs	r5, #0
	ldrsh	r1, [r0, r5]
	movs	r6, #2
	ldrsh	r2, [r0, r6]
	adds	r0, r7, #0
	movs	r3, #0
	bl	func_080035E0
	ldr	r1, [pc, #0xe4]
	adds	r0, r7, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08002DCA
	b	.L08003002
.L08002DCA:
	ldr	r2, [pc, #0xd8]
	adds	r4, r7, r2
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	ldr	r5, [pc, #0xd0]
	adds	r0, r7, r5
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	memcpy
	add	r1, sp, #0x1c
	mov	r0, sb
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	movs	r6, #0x1a
	ldrsh	r1, [r4, r6]
	mov	r0, sp
	movs	r2, #0
	strh	r1, [r0]
	movs	r0, #0x1e
	ldrsh	r1, [r4, r0]
	mov	r0, sp
	strh	r1, [r0, #2]
	strh	r2, [r0, #8]
	ldr	r1, [pc, #0x94]
	adds	r4, r7, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	ldr	r2, [pc, #0x88]
	adds	r0, r7, r2
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	mov	r0, sp
	movs	r3, #1
	mov	sl, r3
	mov	r5, sl
	strb	r5, [r0, #0x18]
	ldr	r6, [pc, #0x74]
	adds	r0, r7, r6
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08002E4C
	b	.L08002F8A
.L08002E4C:
	adds	r0, r7, #0
	bl	sub_08008918
	adds	r5, r0, #0
	ldr	r0, [sp, #0x24]
	mov	r8, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08002E6E
	mov	r1, sp
	ldrh	r3, [r1, #0x28]
.L08002E6E:
	str	r5, [sp, #0x9c]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x44]
	adds	r2, r2, r4
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08002EBC
	cmp	r1, #0
	beq	.L08002E96
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002E96:
	ldr	r3, [sp, #0x9c]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L08002F8A
	.word	0x00006C6C
	.word	0x00006B40
	.word	0x00006B44
	.word	0x00006CC0
	.word	0x00006CC8
	.word	0x00006B54
	.word	0x06010000
.L08002EBC:
	mov	r8, r1
	mov	r4, sl
	str	r4, [sp, #0x70]
	ldr	r5, [sp, #0x9c]
	ldr	r0, [r5]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x6c]
	add	r1, sp, #0x70
	add	r0, sp, #0x6c
	cmp	r4, #1
	bhs	.L08002ED6
	adds	r0, r1, #0
.L08002ED6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08002EF4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sl, r4
	cmp	r0, #0
	bne	.L08002EF8
	mov	r0, sl
	bl	func_080D3378
	b	.L08002EF8
.L08002EF4:
	movs	r0, #0
	mov	sl, r0
.L08002EF8:
	adds	r5, r0, #0
	str	r5, [sp, #0xa0]
	ldr	r6, [sp, #0x9c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08002F1E
.L08002F06:
	cmp	r3, #0
	beq	.L08002F16
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002F16:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08002F06
.L08002F1E:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x70]
	cmp	r0, #1
	bne	.L08002F3A
	cmp	r5, #0
	beq	.L08002F36
	adds	r0, r5, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002F36:
	adds	r5, #0x10
	b	.L08002F62
.L08002F3A:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L08002F60
.L08002F42:
	cmp	r2, #0
	beq	.L08002F52
	adds	r0, r2, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08002F52:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L08002F42
.L08002F60:
	adds	r5, r2, #0
.L08002F62:
	ldr	r6, [sp, #0x9c]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08002F74
.L08002F6E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08002F6E
.L08002F74:
	cmp	r0, #0
	beq	.L08002F7C
	bl	free
.L08002F7C:
	ldr	r0, [sp, #0xa0]
	add	r0, sl
	ldr	r1, [sp, #0xa0]
	ldr	r2, [sp, #0x9c]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08002F8A:
	adds	r0, r7, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08002FA0
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L08002FA0:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	mov	r0, sp
	ldrh	r0, [r0, #2]
	cmp	r0, #0x94
	bne	.L08002FC0
	mov	r0, sp
	movs	r5, #0
	ldrsh	r1, [r0, r5]
	adds	r0, r7, #0
	movs	r2, #0x94
	movs	r3, #0
	bl	func_080035E0
.L08002FC0:
	ldr	r6, [pc, #0x11c]
	adds	r2, r7, r6
	movs	r0, #0x1a
	ldrsh	r1, [r2, r0]
	mov	r0, sp
	strh	r1, [r0]
	movs	r3, #0x1e
	ldrsh	r1, [r2, r3]
	strh	r1, [r0, #2]
	adds	r0, r7, #0
	bl	sub_08008928
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	cmp	r1, #0
	beq	.L08002FE4
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L08002FE4:
	mov	r3, sp
	bl	func_0805E6E0
	mov	r0, sp
	ldrh	r0, [r0, #2]
	cmp	r0, #0x94
	bne	.L08003002
	mov	r0, sp
	movs	r5, #0
	ldrsh	r1, [r0, r5]
	adds	r0, r7, #0
	movs	r2, #0x94
	movs	r3, #0
	bl	func_080035E0
.L08003002:
	ldr	r6, [pc, #0xe0]
	adds	r4, r7, r6
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r5, [sp, #0x90]
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	memcpy
	add	r1, sp, #0x1c
	mov	r0, sb
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	movs	r6, #0x1a
	ldrsh	r1, [r4, r6]
	mov	r2, sp
	ldr	r3, [pc, #0xa8]
	adds	r0, r7, r3
	ldrh	r0, [r0]
	subs	r1, r1, r0
	movs	r3, #0
	strh	r1, [r2]
	movs	r5, #0x1e
	ldrsh	r1, [r4, r5]
	mov	r0, sp
	strh	r1, [r0, #2]
	strh	r3, [r0, #8]
	ldr	r6, [pc, #0x94]
	adds	r4, r7, r6
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	ldr	r1, [pc, #0x88]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	mov	r0, sp
	movs	r2, #1
	mov	sl, r2
	mov	r3, sl
	strb	r3, [r0, #0x18]
	ldr	r5, [pc, #0x74]
	adds	r0, r7, r5
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L0800308A
	b	.L080031CC
.L0800308A:
	adds	r0, r7, #0
	bl	sub_08008918
	adds	r5, r0, #0
	ldr	r6, [sp, #0x24]
	mov	r8, r6
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080030AC
	mov	r0, sp
	ldrh	r3, [r0, #0x28]
.L080030AC:
	str	r5, [sp, #0x9c]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x44]
	adds	r2, r2, r1
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080030FC
	cmp	r1, #0
	beq	.L080030D4
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080030D4:
	ldr	r5, [sp, #0x9c]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080031CC
	.word	0x6B600000
	.word	0x6AE00000
	.word	0x6D300000
	.word	0x6C880000
	.word	0x6C900000
	.word	0x6AF40000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080030FC:
	mov	r8, r1
	mov	r6, sl
	str	r6, [sp, #0x78]
	ldr	r1, [sp, #0x9c]
	ldr	r0, [r1]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x74]
	add	r1, sp, #0x78
	add	r0, sp, #0x74
	cmp	r4, #1
	bhs	.L08003118
	adds	r0, r1, #0
.L08003118:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08003136
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sl, r4
	cmp	r0, #0
	bne	.L0800313A
	mov	r0, sl
	bl	func_080D3378
	b	.L0800313A
.L08003136:
	movs	r0, #0
	mov	sl, r0
.L0800313A:
	adds	r5, r0, #0
	str	r5, [sp, #0xa0]
	ldr	r3, [sp, #0x9c]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08003160
.L08003148:
	cmp	r3, #0
	beq	.L08003158
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08003158:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08003148
.L08003160:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x78]
	cmp	r0, #1
	bne	.L0800317C
	cmp	r5, #0
	beq	.L08003178
	adds	r0, r5, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08003178:
	adds	r5, #0x10
	b	.L080031A4
.L0800317C:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080031A2
.L08003184:
	cmp	r2, #0
	beq	.L08003194
	adds	r0, r2, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08003194:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L08003184
.L080031A2:
	adds	r5, r2, #0
.L080031A4:
	ldr	r6, [sp, #0x9c]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080031B6
.L080031B0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080031B0
.L080031B6:
	cmp	r0, #0
	beq	.L080031BE
	bl	free
.L080031BE:
	ldr	r0, [sp, #0xa0]
	add	r0, sl
	ldr	r1, [sp, #0xa0]
	ldr	r2, [sp, #0x9c]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080031CC:
	adds	r0, r7, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080031E2
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L080031E2:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	mov	r0, sp
	movs	r5, #0
	ldrsh	r1, [r0, r5]
	movs	r6, #2
	ldrsh	r2, [r0, r6]
	adds	r0, r7, #0
	movs	r3, #2
	bl	func_080035E0
	movs	r0, #0xd6
	lsls	r0, r0, #7
	adds	r4, r7, r0
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r5, [sp, #0x94]
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	memcpy
	add	r1, sp, #0x1c
	mov	r0, sb
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	movs	r6, #0x1a
	ldrsh	r1, [r4, r6]
	mov	r0, sp
	movs	r2, #0
	strh	r1, [r0]
	movs	r0, #0x1e
	ldrsh	r1, [r4, r0]
	mov	r0, sp
	strh	r1, [r0, #2]
	strh	r2, [r0, #8]
	ldr	r1, [pc, #0x88]
	adds	r4, r7, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	ldr	r2, [pc, #0x7c]
	adds	r0, r7, r2
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	mov	r0, sp
	movs	r3, #1
	mov	sl, r3
	mov	r5, sl
	strb	r5, [r0, #0x18]
	ldr	r6, [pc, #0x68]
	adds	r0, r7, r6
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L0800327E
	b	.L080033B6
.L0800327E:
	adds	r0, r7, #0
	bl	sub_08008918
	adds	r5, r0, #0
	ldr	r0, [sp, #0x24]
	mov	r8, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080032A0
	mov	r1, sp
	ldrh	r3, [r1, #0x28]
.L080032A0:
	str	r5, [sp, #0x9c]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080032E4
	cmp	r1, #0
	beq	.L080032C8
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080032C8:
	ldr	r3, [sp, #0x9c]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L080033B6
	.word	0x6C980000
	.word	0x6CA00000
	.word	0x6B140000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080032E4:
	mov	r8, r1
	add	r0, sp, #0x80
	mov	r4, sl
	str	r4, [r0]
	ldr	r5, [sp, #0x9c]
	ldr	r1, [r5]
	mov	r6, r8
	subs	r1, r6, r1
	asrs	r4, r1, #4
	str	r4, [sp, #0x7c]
	ldr	r1, [r0]
	add	r2, sp, #0x7c
	cmp	r4, r1
	bhs	.L08003302
	adds	r2, r0, #0
.L08003302:
	ldr	r0, [r2]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08003320
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sl, r4
	cmp	r0, #0
	bne	.L08003324
	mov	r0, sl
	bl	func_080D3378
	b	.L08003324
.L08003320:
	movs	r0, #0
	mov	sl, r0
.L08003324:
	adds	r5, r0, #0
	str	r5, [sp, #0xa0]
	ldr	r0, [sp, #0x9c]
	ldr	r2, [r0]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0800334A
.L08003332:
	cmp	r3, #0
	beq	.L08003342
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08003342:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08003332
.L0800334A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x80]
	cmp	r0, #1
	bne	.L08003366
	cmp	r5, #0
	beq	.L08003362
	adds	r0, r5, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08003362:
	adds	r5, #0x10
	b	.L0800338E
.L08003366:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0800338C
.L0800336E:
	cmp	r2, #0
	beq	.L0800337E
	adds	r0, r2, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0800337E:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L0800336E
.L0800338C:
	adds	r5, r2, #0
.L0800338E:
	ldr	r6, [sp, #0x9c]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080033A0
.L0800339A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0800339A
.L080033A0:
	cmp	r0, #0
	beq	.L080033A8
	bl	free
.L080033A8:
	ldr	r0, [sp, #0xa0]
	add	r0, sl
	ldr	r1, [sp, #0xa0]
	ldr	r2, [sp, #0x9c]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080033B6:
	adds	r0, r7, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080033CC
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L080033CC:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	mov	r0, sp
	movs	r5, #0
	ldrsh	r1, [r0, r5]
	movs	r6, #2
	ldrsh	r2, [r0, r6]
	adds	r0, r7, #0
	movs	r3, #2
	bl	func_080035E0
	ldr	r0, [pc, #0xd0]
	adds	r5, r7, r0
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x98]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	mov	r4, sb
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	memcpy
	add	r0, sp, #0x1c
	ldm	r4!, {r1, r2, r6}
	stm	r0!, {r1, r2, r6}
	ldm	r4!, {r1, r3, r6}
	stm	r0!, {r1, r3, r6}
	ldm	r4!, {r2, r3}
	stm	r0!, {r2, r3}
	movs	r4, #0x1a
	ldrsh	r1, [r5, r4]
	mov	r0, sp
	movs	r2, #0
	strh	r1, [r0]
	movs	r6, #0x1e
	ldrsh	r1, [r5, r6]
	strh	r1, [r0, #2]
	strh	r2, [r0, #8]
	ldr	r0, [pc, #0x8c]
	adds	r4, r7, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	ldr	r1, [pc, #0x80]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	mov	r0, sp
	movs	r2, #1
	strb	r2, [r0, #0x18]
	ldr	r3, [pc, #0x70]
	adds	r0, r7, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08003460
	b	.L0800359E
.L08003460:
	adds	r0, r7, #0
	bl	sub_08008918
	adds	r5, r0, #0
	ldr	r6, [sp, #0x24]
	mov	r8, r6
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08003482
	mov	r0, sp
	ldrh	r3, [r0, #0x28]
.L08003482:
	str	r5, [sp, #0x9c]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x40]
	adds	r2, r2, r1
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	mov	sl, sb
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080034CC
	cmp	r1, #0
	beq	.L080034AC
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080034AC:
	ldr	r5, [sp, #0x9c]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0800359E
	.word	0x6B200000
	.word	0x6CA80000
	.word	0x6CC80000
	.word	0x6B340000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080034CC:
	mov	r8, r1
	add	r1, sp, #0x88
	movs	r6, #1
	str	r6, [r1]
	ldr	r2, [sp, #0x9c]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x84
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080034EA
	adds	r0, r1, #0
.L080034EA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08003508
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L0800350C
	mov	r0, sb
	bl	func_080D3378
	b	.L0800350C
.L08003508:
	movs	r0, #0
	mov	sb, r0
.L0800350C:
	adds	r5, r0, #0
	str	r5, [sp, #0xa0]
	ldr	r4, [sp, #0x9c]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08003532
.L0800351A:
	cmp	r3, #0
	beq	.L0800352A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0800352A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0800351A
.L08003532:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x88]
	cmp	r1, #1
	bne	.L0800354E
	cmp	r5, #0
	beq	.L0800354A
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0800354A:
	adds	r5, #0x10
	b	.L08003576
.L0800354E:
	mov	r8, r1
	adds	r2, r5, #0
	cmp	r1, #0
	beq	.L08003574
.L08003556:
	cmp	r2, #0
	beq	.L08003566
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08003566:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L08003556
.L08003574:
	adds	r5, r2, #0
.L08003576:
	ldr	r3, [sp, #0x9c]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08003588
.L08003582:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08003582
.L08003588:
	cmp	r0, #0
	beq	.L08003590
	bl	free
.L08003590:
	ldr	r0, [sp, #0xa0]
	add	r0, sb
	ldr	r4, [sp, #0xa0]
	ldr	r6, [sp, #0x9c]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0800359E:
	adds	r0, r7, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080035B4
	mov	r0, sp
	ldrh	r2, [r0, #0x20]
.L080035B4:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	mov	r0, sp
	movs	r2, #0
	ldrsh	r1, [r0, r2]
	movs	r3, #2
	ldrsh	r2, [r0, r3]
	adds	r0, r7, #0
	movs	r3, #2
	bl	func_080035E0
	add	sp, #0xa4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080024E0, .-func_080024E0

@ ============================================================
@ func_080035E0   stan 0x080035C0   ours 0x080035E0 (rom 0x0035E0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080035E0
	.type func_080035E0, %function
func_080035E0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x5c
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r7, r2, #0
	mov	r1, sp
	movs	r2, #0
	movs	r0, #0
	strh	r0, [r1]
	strh	r0, [r1, #2]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	str	r0, [sp, #0xc]
	strb	r2, [r1, #0x10]
	strb	r2, [r1, #0x11]
	str	r0, [sp, #0x14]
	strb	r2, [r1, #0x18]
	add	r2, sp, #0x1c
	str	r0, [sp, #0x1c]
	strh	r0, [r2, #4]
	add	r1, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r1, #4]
	add	r1, sp, #0x2c
	str	r0, [sp, #0x2c]
	strh	r0, [r1, #4]
	add	r1, sp, #0x34
	str	r0, [sp, #0x34]
	strh	r0, [r1, #4]
	mov	r8, r2
	cmp	r3, #1
	beq	.L08003650
	cmp	r3, #1
	bgt	.L08003630
	cmp	r3, #0
	beq	.L08003636
	b	.L08003686
.L08003630:
	cmp	r3, #2
	beq	.L0800366C
	b	.L08003686
.L08003636:
	movs	r1, #0xd7
	lsls	r1, r1, #7
	adds	r0, r5, r1
	ldr	r1, [pc, #8]
	bl	func_0805E5A4
	ldr	r2, [pc, #8]
	b	.L0800367A
	.word	0x091A0000
	.word	0x6CD00000
	.byte	0x00
	.byte	0x00
.L08003650:
	movs	r3, #0xd7
	lsls	r3, r3, #7
	adds	r0, r5, r3
	ldr	r1, [pc, #0xc]
	bl	func_0805E5A4
	ldr	r4, [pc, #8]
	adds	r0, r5, r4
	b	.L0800367C
	.word	0x091B0000
	.word	0x6CD80000
	.byte	0x00
	.byte	0x00
.L0800366C:
	movs	r1, #0xd7
	lsls	r1, r1, #7
	adds	r0, r5, r1
	ldr	r1, [pc, #0x94]
	bl	func_0805E5A4
	ldr	r2, [pc, #0x90]
.L0800367A:
	adds	r0, r5, r2
.L0800367C:
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
.L08003686:
	movs	r3, #0xd7
	lsls	r3, r3, #7
	adds	r0, r5, r3
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	ldr	r4, [pc, #0x7c]
	adds	r0, r5, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r4, sp, #0x3c
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r0, r8
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	mov	r0, sp
	movs	r1, #0
	strh	r6, [r0]
	strh	r7, [r0, #2]
	strh	r1, [r0, #8]
	ldr	r3, [pc, #0x48]
	adds	r0, r5, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r0, #1
	strb	r0, [r1, #0x18]
	adds	r0, r5, #0
	bl	sub_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080036F2
	mov	r4, r8
	ldrh	r2, [r4, #4]
.L080036F2:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	add	sp, #0x5c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000091C
	.word	0x00006CE0
	.word	0x00006B84
	.word	0x00006CE8
	.size func_080035E0, .-func_080035E0

@ ============================================================
@ func_08003718   stan 0x080036F8   ours 0x08003718 (rom 0x003718)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08003718
	.type func_08003718, %function
func_08003718:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r4]
	ldr	r0, [pc, #0x14]
	bl	sub_080005D4
	bl	func_08000914
	str	r0, [r4, #4]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E4E58
	.word	0x00006D34
	.size func_08003718, .-func_08003718

@ ============================================================
@ func_0800373C   stan 0x0800371C   ours 0x0800373C (rom 0x00373C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800373C
	.type func_0800373C, %function
func_0800373C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08003758
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08003758:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4E58
	.size func_0800373C, .-func_0800373C

@ ============================================================
@ func_0800376C   stan 0x0800374C   ours 0x0800376C (rom 0x00376C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800376C
	.type func_0800376C, %function
func_0800376C:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_08000D64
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
	beq	.L0800379C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L0800379C:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0800376C, .-func_0800376C
