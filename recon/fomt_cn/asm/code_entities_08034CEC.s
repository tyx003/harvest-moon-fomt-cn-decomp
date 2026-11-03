@ reconstruction of code_entities_08034CEC.s
@ functions: 203   rom range: 0x035114 - 0x03A632
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_08035380   stan 0x08035380   ours 0x08035114 (rom 0x035114)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035380
	.type func_08035380, %function
func_08035380:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xbc
	adds	r6, r0, #0
	ldr	r5, [r6]
	ldr	r1, [r6, #0x38]
	cmp	r1, #0
	bne	.L0803512C
	b	.L0803568C
.L0803512C:
	adds	r0, #0x3c
	ldrb	r0, [r0]
	ldr	r1, [r1, #8]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r0, [r0]
	str	r0, [sp, #0x70]
	cmp	r0, #0
	bne	.L08035140
	b	.L0803568C
.L08035140:
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r1, [r0]
	str	r0, [sp, #0xb0]
	ldr	r0, [sp, #0x70]
	ldrh	r0, [r0]
	cmp	r1, r0
	blo	.L08035152
	b	.L0803568C
.L08035152:
	lsls	r1, r1, #3
	ldr	r2, [sp, #0x70]
	ldr	r0, [r2, #4]
	adds	r7, r0, r1
	ldr	r3, [r7, #4]
	str	r3, [sp, #0x74]
	cmp	r3, #0
	bne	.L08035164
	b	.L0803568C
.L08035164:
	ldr	r0, [r5]
	movs	r4, #0xa2
	lsls	r4, r4, #1
	adds	r0, r0, r4
	ldr	r1, [r0]
	adds	r0, r5, #0
	bl	sub_080D30C8
	ldrh	r3, [r0, #0xa]
	lsls	r0, r3, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r2, r0, #6
	cmp	r2, #0
	bge	.L08035182
	adds	r2, #0x18
.L08035182:
	lsls	r1, r2, #4
	subs	r1, r1, r2
	lsls	r1, r1, #2
	lsls	r0, r3, #0x15
	lsrs	r0, r0, #0x1a
	adds	r1, r1, r0
	movs	r0, #0
	str	r0, [sp, #0x78]
	ldr	r2, [sp, #0x74]
	ldr	r3, [r2]
	cmp	r3, #0
	bne	.L0803519C
	b	.L08035654
.L0803519C:
	ldrh	r4, [r2, #4]
	cmp	r4, #0
	bne	.L080351A4
	b	.L08035654
.L080351A4:
	adds	r0, r6, #0
	adds	r0, #0x3e
	ldrb	r2, [r0]
	str	r0, [sp, #0xb4]
	cmp	r2, r4
	blo	.L080351B2
	b	.L0803568C
.L080351B2:
	ldr	r4, [sp, #0x74]
	ldrb	r0, [r4, #0xb]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L080351BE
	b	.L080353CC
.L080351BE:
	lsls	r0, r2, #3
	adds	r3, r3, r0
	str	r3, [sp, #0x7c]
	movs	r1, #0
	ldrb	r0, [r3, #4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L080351D0
	movs	r1, #1
.L080351D0:
	mov	r8, r1
	ldr	r0, [r6, #8]
	str	r0, [sp]
	ldr	r0, [r6, #0xc]
	str	r0, [sp, #8]
	ldr	r0, [r6, #0x18]
	str	r0, [sp, #4]
	ldr	r0, [r6, #0x1c]
	str	r0, [sp, #0xc]
	cmp	r1, #0
	beq	.L080351F0
	mov	sl, sp
	mov	r7, sp
	adds	r7, #4
	str	r7, [sp, #0x80]
	b	.L080351FA
.L080351F0:
	add	r0, sp, #8
	mov	sl, r0
	mov	r1, sp
	adds	r1, #0xc
	str	r1, [sp, #0x80]
.L080351FA:
	mov	r2, sl
	ldr	r1, [r2]
	asrs	r3, r1, #0x10
	str	r3, [sp, #0x84]
	ldr	r4, [sp, #0x80]
	ldr	r0, [r4]
	adds	r1, r1, r0
	str	r1, [sp, #0x88]
	asrs	r7, r1, #0x10
	str	r7, [sp, #0x8c]
	subs	r7, r7, r3
	movs	r3, #0
	adds	r0, r6, #0
	adds	r0, #0x40
	ldrh	r2, [r0]
	ldr	r1, [pc, #0x24]
	str	r0, [sp, #0xb8]
	cmp	r2, r1
	blt	.L08035222
	movs	r3, #1
.L08035222:
	movs	r0, #1
	str	r0, [sp, #0x90]
	adds	r0, r6, #0
	adds	r0, #0x3f
	ldrb	r2, [r0]
	adds	r1, r0, #0
	cmp	r2, #0
	beq	.L08035252
	movs	r4, #0
	str	r4, [sp, #0x90]
	cmp	r3, #0
	beq	.L08035244
	strb	r4, [r1]
	b	.L08035248
	.word	0x02EE0000
	.byte	0x00
	.byte	0x00
.L08035244:
	subs	r0, r2, #1
	strb	r0, [r1]
.L08035248:
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08035252
	movs	r1, #1
	str	r1, [sp, #0x78]
.L08035252:
	cmp	r3, #0
	bne	.L08035334
	cmp	r7, #0
	beq	.L08035334
	ldr	r0, [r5]
	ldr	r2, [r0, #0x40]
	adds	r0, r5, #0
	movs	r1, #0
	bl	sub_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08035334
	ldrh	r0, [r4, #4]
	ldrh	r2, [r6, #4]
	cmp	r0, r2
	bne	.L08035334
	ldr	r1, [r6, #0x14]
	add	r0, sp, #0x10
	ldr	r2, [r1, #0xc]
	adds	r1, r6, #0
	bl	sub_080D30CC
	ldr	r0, [sp, #0x10]
	ldr	r1, [sp, #0x14]
	str	r0, [sp, #0x18]
	str	r1, [sp, #0x1c]
	add	r5, sp, #0x18
	ldr	r1, [r4, #0x14]
	add	r0, sp, #0x20
	ldr	r2, [r1, #0xc]
	adds	r1, r4, #0
	bl	sub_080D30CC
	ldr	r0, [sp, #0x20]
	ldr	r1, [sp, #0x24]
	str	r0, [sp, #0x28]
	str	r1, [sp, #0x2c]
	add	r4, sp, #0x28
	mov	r3, r8
	cmp	r3, #0
	beq	.L080352AC
	adds	r2, r7, #0
	movs	r7, #0
	b	.L080352AE
.L080352AC:
	movs	r2, #0
.L080352AE:
	mov	sb, r7
	movs	r1, #0
	ldrsh	r0, [r5, r1]
	mov	ip, r0
	movs	r3, #4
	ldrsh	r1, [r4, r3]
	subs	r1, r0, r1
	movs	r7, #0
	ldrsh	r0, [r4, r7]
	movs	r7, #4
	ldrsh	r3, [r5, r7]
	mov	r8, r3
	subs	r0, r0, r3
	ands	r1, r0
	movs	r0, #2
	ldrsh	r7, [r5, r0]
	movs	r3, #6
	ldrsh	r0, [r4, r3]
	subs	r0, r7, r0
	ands	r1, r0
	movs	r3, #2
	ldrsh	r0, [r4, r3]
	movs	r3, #6
	ldrsh	r5, [r5, r3]
	subs	r0, r0, r5
	ands	r1, r0
	cmp	r1, #0
	blt	.L08035334
	add	r3, sp, #0x30
	mov	r1, ip
	adds	r0, r2, r1
	strh	r0, [r3]
	mov	r1, sb
	adds	r0, r1, r7
	strh	r0, [r3, #2]
	mov	r7, r8
	adds	r0, r2, r7
	strh	r0, [r3, #4]
	adds	r0, r1, r5
	strh	r0, [r3, #6]
	movs	r0, #0
	ldrsh	r1, [r3, r0]
	movs	r2, #4
	ldrsh	r0, [r4, r2]
	subs	r1, r1, r0
	movs	r5, #0
	ldrsh	r0, [r4, r5]
	movs	r7, #4
	ldrsh	r2, [r3, r7]
	subs	r0, r0, r2
	ands	r1, r0
	movs	r2, #2
	ldrsh	r0, [r3, r2]
	movs	r5, #6
	ldrsh	r2, [r4, r5]
	subs	r0, r0, r2
	ands	r1, r0
	movs	r7, #2
	ldrsh	r0, [r4, r7]
	movs	r4, #6
	ldrsh	r2, [r3, r4]
	subs	r0, r0, r2
	ands	r1, r0
	cmp	r1, #0
	bge	.L08035334
	movs	r5, #0
	str	r5, [sp, #0x90]
.L08035334:
	ldr	r7, [sp, #0x90]
	cmp	r7, #0
	beq	.L080353C2
	ldr	r1, [sp, #0x7c]
	movs	r2, #2
	ldrsh	r0, [r1, r2]
	ldr	r3, [sp, #0x84]
	cmp	r3, r0
	beq	.L08035364
	ldr	r4, [sp, #0x8c]
	cmp	r4, r0
	beq	.L08035364
	movs	r1, #0
	cmp	r0, r3
	bge	.L08035354
	movs	r1, #1
.L08035354:
	ldr	r5, [sp, #0x8c]
	cmp	r0, r5
	bge	.L08035360
	cmp	r1, #0
	beq	.L08035364
	b	.L080353AA
.L08035360:
	cmp	r1, #0
	beq	.L080353AA
.L08035364:
	lsls	r0, r0, #0x10
	mov	r7, sl
	str	r0, [r7]
	movs	r1, #0
	ldr	r0, [sp, #0x80]
	str	r1, [r0]
	ldr	r2, [sp, #0xb4]
	ldrb	r0, [r2]
	adds	r0, #1
	strb	r0, [r2]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r3, [sp, #0x74]
	ldrh	r3, [r3, #4]
	cmp	r0, r3
	bhs	.L0803538A
	movs	r4, #1
	str	r4, [sp, #0x78]
	b	.L080353B0
.L0803538A:
	ldr	r5, [sp, #0xb0]
	ldrb	r0, [r5]
	adds	r0, #1
	ldr	r7, [sp, #0x70]
	ldrh	r7, [r7]
	cmp	r0, r7
	blt	.L0803539A
	b	.L0803568C
.L0803539A:
	ldr	r0, [sp, #0xb4]
	strb	r1, [r0]
	ldrb	r0, [r5]
	adds	r0, #1
	strb	r0, [r5]
	movs	r1, #2
	str	r1, [sp, #0x78]
	b	.L080353B0
.L080353AA:
	ldr	r2, [sp, #0x88]
	mov	r3, sl
	str	r2, [r3]
.L080353B0:
	ldr	r0, [sp]
	str	r0, [r6, #8]
	ldr	r0, [sp, #8]
	str	r0, [r6, #0xc]
	ldr	r0, [sp, #4]
	str	r0, [r6, #0x18]
	ldr	r0, [sp, #0xc]
	str	r0, [r6, #0x1c]
	b	.L0803567A
.L080353C2:
	ldr	r4, [sp, #0xb8]
	ldrh	r0, [r4]
	adds	r0, #1
	strh	r0, [r4]
	b	.L0803567A
.L080353CC:
	lsls	r0, r2, #3
	adds	r3, r3, r0
	str	r3, [sp, #0x94]
	movs	r2, #0
	ldrb	r0, [r3, #6]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	blt	.L080353DE
	movs	r2, #1
.L080353DE:
	mov	r8, r2
	movs	r2, #0
	ldr	r3, [sp, #0xb0]
	ldrb	r0, [r3]
	adds	r0, #1
	ldr	r4, [sp, #0x70]
	ldrh	r4, [r4]
	cmp	r0, r4
	bge	.L080353F8
	ldrh	r7, [r7, #8]
	cmp	r1, r7
	blo	.L080353F8
	movs	r2, #1
.L080353F8:
	mov	sl, r2
	cmp	r2, #0
	beq	.L08035416
	ldrh	r4, [r6, #4]
	ldr	r0, [r5]
	ldr	r1, [r0, #0x14]
	adds	r0, r5, #0
	bl	sub_080D30C8
	cmp	r4, r0
	beq	.L08035416
	movs	r0, #0
	ldr	r5, [sp, #0xb4]
	strb	r0, [r5]
	b	.L08035640
.L08035416:
	adds	r1, r6, #0
	adds	r1, #0x40
	ldrh	r0, [r1]
	str	r1, [sp, #0xb8]
	cmp	r0, #0
	beq	.L08035424
	b	.L08035608
.L08035424:
	ldr	r0, [r6, #8]
	str	r0, [sp, #0x38]
	ldr	r0, [r6, #0xc]
	str	r0, [sp, #0x40]
	ldr	r0, [r6, #0x18]
	str	r0, [sp, #0x3c]
	ldr	r0, [r6, #0x1c]
	str	r0, [sp, #0x44]
	mov	r1, r8
	cmp	r1, #0
	beq	.L08035448
	mov	r2, sp
	adds	r2, #0x38
	str	r2, [sp, #0x98]
	mov	r3, sp
	adds	r3, #0x3c
	str	r3, [sp, #0x9c]
	b	.L08035454
.L08035448:
	mov	r4, sp
	adds	r4, #0x40
	str	r4, [sp, #0x98]
	mov	r7, sp
	adds	r7, #0x44
	str	r7, [sp, #0x9c]
.L08035454:
	ldr	r1, [sp, #0x98]
	ldr	r0, [r1]
	asrs	r2, r0, #0x10
	str	r2, [sp, #0xa0]
	ldr	r3, [sp, #0x9c]
	ldr	r1, [r3]
	adds	r0, r0, r1
	str	r0, [sp, #0xa4]
	asrs	r4, r0, #0x10
	str	r4, [sp, #0xa8]
	subs	r7, r4, r2
	movs	r0, #1
	str	r0, [sp, #0xac]
	adds	r0, r6, #0
	adds	r0, #0x3f
	ldrb	r2, [r0]
	adds	r1, r0, #0
	cmp	r2, #0
	beq	.L08035496
	movs	r3, #0
	str	r3, [sp, #0xac]
	mov	r4, sl
	cmp	r4, #0
	beq	.L08035488
	strb	r3, [r1]
	b	.L0803548C
.L08035488:
	subs	r0, r2, #1
	strb	r0, [r1]
.L0803548C:
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08035496
	movs	r1, #1
	str	r1, [sp, #0x78]
.L08035496:
	mov	r2, sl
	cmp	r2, #0
	bne	.L0803557C
	cmp	r7, #0
	beq	.L0803557C
	ldr	r0, [r5]
	ldr	r2, [r0, #0x40]
	adds	r0, r5, #0
	movs	r1, #0
	bl	sub_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L0803557C
	ldrh	r0, [r4, #4]
	ldrh	r3, [r6, #4]
	cmp	r0, r3
	bne	.L0803557C
	ldr	r1, [r6, #0x14]
	add	r0, sp, #0x48
	ldr	r2, [r1, #0xc]
	adds	r1, r6, #0
	bl	sub_080D30CC
	ldr	r0, [sp, #0x48]
	ldr	r1, [sp, #0x4c]
	str	r0, [sp, #0x50]
	str	r1, [sp, #0x54]
	add	r5, sp, #0x50
	ldr	r1, [r4, #0x14]
	add	r0, sp, #0x58
	ldr	r2, [r1, #0xc]
	adds	r1, r4, #0
	bl	sub_080D30CC
	ldr	r0, [sp, #0x58]
	ldr	r1, [sp, #0x5c]
	str	r0, [sp, #0x60]
	str	r1, [sp, #0x64]
	add	r4, sp, #0x60
	mov	r0, r8
	cmp	r0, #0
	beq	.L080354F4
	adds	r2, r7, #0
	movs	r1, #0
	mov	sb, r1
	b	.L080354F8
.L080354F4:
	movs	r2, #0
	mov	sb, r7
.L080354F8:
	movs	r7, #0
	ldrsh	r3, [r5, r7]
	mov	r8, r3
	movs	r0, #4
	ldrsh	r1, [r4, r0]
	subs	r1, r3, r1
	movs	r3, #0
	ldrsh	r0, [r4, r3]
	movs	r3, #4
	ldrsh	r7, [r5, r3]
	mov	ip, r7
	subs	r0, r0, r7
	ands	r1, r0
	movs	r0, #2
	ldrsh	r7, [r5, r0]
	movs	r3, #6
	ldrsh	r0, [r4, r3]
	subs	r0, r7, r0
	ands	r1, r0
	movs	r3, #2
	ldrsh	r0, [r4, r3]
	movs	r3, #6
	ldrsh	r5, [r5, r3]
	subs	r0, r0, r5
	ands	r1, r0
	cmp	r1, #0
	blt	.L0803557C
	add	r3, sp, #0x68
	mov	r1, r8
	adds	r0, r2, r1
	strh	r0, [r3]
	mov	r1, sb
	adds	r0, r1, r7
	strh	r0, [r3, #2]
	mov	r7, ip
	adds	r0, r2, r7
	strh	r0, [r3, #4]
	adds	r0, r1, r5
	strh	r0, [r3, #6]
	movs	r0, #0
	ldrsh	r1, [r3, r0]
	movs	r2, #4
	ldrsh	r0, [r4, r2]
	subs	r1, r1, r0
	movs	r5, #0
	ldrsh	r0, [r4, r5]
	movs	r7, #4
	ldrsh	r2, [r3, r7]
	subs	r0, r0, r2
	ands	r1, r0
	movs	r2, #2
	ldrsh	r0, [r3, r2]
	movs	r5, #6
	ldrsh	r2, [r4, r5]
	subs	r0, r0, r2
	ands	r1, r0
	movs	r7, #2
	ldrsh	r0, [r4, r7]
	movs	r4, #6
	ldrsh	r2, [r3, r4]
	subs	r0, r0, r2
	ands	r1, r0
	cmp	r1, #0
	bge	.L0803557C
	movs	r5, #0
	str	r5, [sp, #0xac]
.L0803557C:
	ldr	r7, [sp, #0xac]
	cmp	r7, #0
	beq	.L0803567A
	ldr	r0, [sp, #0x94]
	movs	r1, #0
	ldrsh	r2, [r0, r1]
	ldr	r3, [sp, #0xa8]
	cmp	r3, r2
	beq	.L0803559A
	ldr	r4, [sp, #0xa0]
	subs	r0, r2, r4
	subs	r1, r2, r3
	eors	r0, r1
	cmp	r0, #0
	bge	.L080355F0
.L0803559A:
	lsls	r0, r2, #0x10
	ldr	r5, [sp, #0x98]
	str	r0, [r5]
	movs	r1, #0
	ldr	r7, [sp, #0x9c]
	str	r1, [r7]
	mov	r0, sl
	cmp	r0, #0
	bne	.L080355B4
	ldr	r2, [sp, #0x94]
	ldrh	r0, [r2, #4]
	cmp	r0, #0
	bne	.L080355E4
.L080355B4:
	ldr	r3, [sp, #0xb4]
	ldrb	r0, [r3]
	adds	r0, #1
	strb	r0, [r3]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r4, [sp, #0x74]
	ldrh	r4, [r4, #4]
	cmp	r0, r4
	blo	.L080355DE
	strb	r1, [r3]
	mov	r5, sl
	cmp	r5, #0
	beq	.L080355D8
	ldr	r7, [sp, #0xb0]
	ldrb	r0, [r7]
	adds	r0, #1
	strb	r0, [r7]
.L080355D8:
	movs	r0, #2
	str	r0, [sp, #0x78]
	b	.L080355F6
.L080355DE:
	movs	r1, #1
	str	r1, [sp, #0x78]
	b	.L080355F6
.L080355E4:
	movs	r0, #1
	ldr	r2, [sp, #0xb8]
	strh	r0, [r2]
	movs	r3, #1
	str	r3, [sp, #0x78]
	b	.L080355F6
.L080355F0:
	ldr	r4, [sp, #0xa4]
	ldr	r5, [sp, #0x98]
	str	r4, [r5]
.L080355F6:
	ldr	r0, [sp, #0x38]
	str	r0, [r6, #8]
	ldr	r0, [sp, #0x40]
	str	r0, [r6, #0xc]
	ldr	r0, [sp, #0x3c]
	str	r0, [r6, #0x18]
	ldr	r0, [sp, #0x44]
	str	r0, [r6, #0x1c]
	b	.L0803567A
.L08035608:
	mov	r7, sl
	cmp	r7, #0
	bne	.L0803561E
	adds	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [sp, #0x94]
	ldrh	r2, [r2, #4]
	cmp	r0, r2
	bls	.L0803567A
.L0803561E:
	movs	r0, #0
	strh	r0, [r1]
	ldr	r3, [sp, #0xb4]
	ldrb	r0, [r3]
	adds	r0, #1
	strb	r0, [r3]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r4, [sp, #0x74]
	ldrh	r4, [r4, #4]
	cmp	r0, r4
	blo	.L0803564E
	movs	r0, #0
	strb	r0, [r3]
	mov	r5, sl
	cmp	r5, #0
	beq	.L08035648
.L08035640:
	ldr	r7, [sp, #0xb0]
	ldrb	r0, [r7]
	adds	r0, #1
	strb	r0, [r7]
.L08035648:
	movs	r0, #2
	str	r0, [sp, #0x78]
	b	.L08035680
.L0803564E:
	movs	r1, #1
	str	r1, [sp, #0x78]
	b	.L08035680
.L08035654:
	ldr	r2, [sp, #0xb0]
	ldrb	r0, [r2]
	adds	r0, #1
	ldr	r3, [sp, #0x70]
	ldrh	r3, [r3]
	cmp	r0, r3
	bge	.L0803567A
	ldrh	r7, [r7, #8]
	cmp	r1, r7
	blo	.L0803567A
	adds	r1, r6, #0
	adds	r1, #0x3e
	movs	r0, #0
	strb	r0, [r1]
	ldrb	r0, [r2]
	adds	r0, #1
	strb	r0, [r2]
	movs	r4, #2
	str	r4, [sp, #0x78]
.L0803567A:
	ldr	r5, [sp, #0x78]
	cmp	r5, #0
	ble	.L0803568C
.L08035680:
	ldr	r0, [r6, #0x14]
	ldr	r2, [r0, #0x3c]
	adds	r0, r6, #0
	ldr	r1, [sp, #0x78]
	bl	sub_080D30CC
.L0803568C:
	add	sp, #0xbc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08035380, .-func_08035380

@ ============================================================
@ func_08035908   stan 0x08035908   ours 0x0803569C (rom 0x03569C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035908
	.type func_08035908, %function
func_08035908:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r0, #0x44
	ldrh	r6, [r0]
	cmp	r5, r6
	beq	.L080356CE
	strh	r5, [r0]
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080356CE
	ldrh	r0, [r4, #0x22]
	cmp	r0, r6
	bne	.L080356CE
	cmp	r0, r5
	beq	.L080356CE
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_08031F44
.L080356CE:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08035908, .-func_08035908

@ ============================================================
@ func_08035940   stan 0x08035940   ours 0x080356D4 (rom 0x0356D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035940
	.type func_08035940, %function
func_08035940:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r0, #0x46
	ldrh	r6, [r0]
	cmp	r5, r6
	beq	.L08035706
	strh	r5, [r0]
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08035706
	ldrh	r0, [r4, #0x22]
	cmp	r0, r6
	bne	.L08035706
	cmp	r0, r5
	beq	.L08035706
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_08031F44
.L08035706:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08035940, .-func_08035940

@ ============================================================
@ func_08035978   stan 0x08035978   ours 0x0803570C (rom 0x03570C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035978
	.type func_08035978, %function
func_08035978:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080357CE
	ldr	r1, [r4, #0x38]
	cmp	r1, #0
	beq	.L080357CE
	adds	r0, r4, #0
	adds	r0, #0x3c
	ldrb	r0, [r0]
	ldr	r1, [r1, #8]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r6, [r0]
	cmp	r6, #0
	beq	.L080357CE
	adds	r0, r4, #0
	adds	r0, #0x3d
	ldrb	r1, [r0]
	mov	r8, r0
	ldrh	r0, [r6]
	cmp	r1, r0
	bhs	.L080357CE
	lsls	r1, r1, #3
	ldr	r0, [r6, #4]
	adds	r7, r0, r1
	ldr	r5, [r7, #4]
	cmp	r5, #0
	beq	.L080357CE
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldrh	r1, [r0, #0xa]
	lsls	r0, r1, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r2, r0, #6
	cmp	r2, #0
	bge	.L08035774
	adds	r2, #0x18
.L08035774:
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #2
	lsls	r1, r1, #0x15
	lsrs	r1, r1, #0x1a
	adds	r1, r0, r1
	ldr	r0, [r5]
	cmp	r0, #0
	beq	.L080357B4
	ldrh	r2, [r5, #4]
	cmp	r2, #0
	beq	.L080357B4
	adds	r0, r4, #0
	adds	r0, #0x3e
	ldrb	r0, [r0]
	cmp	r0, r2
	bhs	.L080357CE
	ldrb	r0, [r5, #0xb]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	blt	.L080357B4
	movs	r2, #0
	adds	r0, r4, #0
	adds	r0, #0x40
	ldrh	r1, [r0]
	ldr	r0, [pc, #8]
	cmp	r1, r0
	blt	.L080357CA
	b	.L080357C8
	.word	0x02EE0000
	.byte	0x00
	.byte	0x00
.L080357B4:
	movs	r2, #0
	mov	r3, r8
	ldrb	r0, [r3]
	adds	r0, #1
	ldrh	r6, [r6]
	cmp	r0, r6
	bge	.L080357CA
	ldrh	r7, [r7, #8]
	cmp	r1, r7
	blo	.L080357CA
.L080357C8:
	movs	r2, #1
.L080357CA:
	adds	r0, r2, #0
	b	.L080357D0
.L080357CE:
	movs	r0, #0
.L080357D0:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08035978, .-func_08035978

@ ============================================================
@ func_08035A48   stan 0x08035A48   ours 0x080357DC (rom 0x0357DC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035A48
	.type func_08035A48, %function
func_08035A48:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r3, r1, #0
	ldrh	r1, [r4, #4]
	ldrh	r0, [r3]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	cmp	r1, r0
	bne	.L0803586A
	movs	r0, #0xa
	ldrsh	r2, [r4, r0]
	ldrb	r1, [r3, #1]
	lsrs	r1, r1, #2
	ldrh	r0, [r3, #2]
	ldr	r5, [pc, #0x74]
	ands	r0, r5
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	subs	r0, r0, r2
	cmp	r0, #0
	bge	.L0803580C
	rsbs	r0, r0, #0
.L0803580C:
	cmp	r0, #0x97
	bgt	.L0803586A
	movs	r0, #0xe
	ldrsh	r2, [r4, r0]
	ldrb	r1, [r3, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r3, #4]
	ands	r0, r5
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	subs	r0, r0, r2
	cmp	r0, #0
	bge	.L0803582C
	rsbs	r0, r0, #0
.L0803582C:
	cmp	r0, #0x6f
	bgt	.L0803586A
	adds	r0, r4, #0
	bl	func_08035978
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803586A
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803586A
	adds	r0, r4, #0
	movs	r1, #2
	movs	r2, #0
	bl	sub_08032118
	adds	r1, r4, #0
	adds	r1, #0x3f
	movs	r0, #0x78
	strb	r0, [r1]
	ldr	r0, [r4, #0x14]
	ldr	r2, [r0, #0x3c]
	adds	r0, r4, #0
	movs	r1, #1
	bl	sub_080D30CC
.L0803586A:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.size func_08035A48, .-func_08035A48

@ ============================================================
@ func_08035AE0   stan 0x08035AE0   ours 0x08035874 (rom 0x035874)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035AE0
	.type func_08035AE0, %function
func_08035AE0:
	push	{lr}
	adds	r1, r0, #0
	movs	r2, #0
	ldrh	r0, [r1, #4]
	cmp	r0, #0x1d
	bne	.L0803588A
	movs	r3, #0xe
	ldrsh	r0, [r1, r3]
	cmp	r0, #0x37
	bgt	.L0803588A
	movs	r2, #1
.L0803588A:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_08035AE0, .-func_08035AE0

@ ============================================================
@ func_08035AFC   stan 0x08035AFC   ours 0x08035890 (rom 0x035890)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035AFC
	.type func_08035AFC, %function
func_08035AFC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F2068
	.word	0x0000025F
	.word	0x000003E2
	.word	0x080E65D8
	.size func_08035AFC, .-func_08035AFC

@ ============================================================
@ func_08035B38   stan 0x08035B38   ours 0x080358CC (rom 0x0358CC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035B38
	.type func_08035B38, %function
func_08035B38:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035B38, .-func_08035B38

@ ============================================================
@ func_08035B64   stan 0x08035B64   ours 0x080358F8 (rom 0x0358F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035B64
	.type func_08035B64, %function
func_08035B64:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xf8
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F12DC
	.word	0x00000213
	.word	0x080E6598
	.size func_08035B64, .-func_08035B64

@ ============================================================
@ func_08035B9C   stan 0x08035B9C   ours 0x08035930 (rom 0x035930)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035B9C
	.type func_08035B9C, %function
func_08035B9C:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035B9C, .-func_08035B9C

@ ============================================================
@ func_08035BC8   stan 0x08035BC8   ours 0x0803595C (rom 0x03595C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035BC8
	.type func_08035BC8, %function
func_08035BC8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F181C
	.word	0x0000022F
	.word	0x000003E1
	.word	0x080E6558
	.size func_08035BC8, .-func_08035BC8

@ ============================================================
@ func_08035C04   stan 0x08035C04   ours 0x08035998 (rom 0x035998)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035C04
	.type func_08035C04, %function
func_08035C04:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r7, [pc, #0x38]
	ldr	r0, [pc, #0x3c]
	mov	r8, r0
	ldr	r5, [r4, #0x34]
	ldr	r1, [pc, #0x38]
	adds	r6, r5, r1
	adds	r0, r6, #0
	bl	func_080A0490
	cmp	r0, #3
	bne	.L08035A28
	ldrh	r0, [r4, #4]
	cmp	r0, #0x1d
	bne	.L08035A28
	adds	r0, r4, #0
	bl	func_08035AE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080359D6
	ldr	r2, [pc, #0x1c]
	adds	r0, r5, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080359F0
.L080359D6:
	ldr	r7, [pc, #0x14]
	b	.L08035A28
	.word	0x022F0000
	.word	0x02330000
	.word	0x1CD40000
	.word	0x216B0000
	.word	0x023F0000
	.byte	0x00
	.byte	0x00
.L080359F0:
	adds	r0, r6, #0
	bl	func_080A0384
	cmp	r0, #0
	beq	.L08035A28
	bl	sub_0809E510
	cmp	r0, #0x3b
	bhi	.L08035A28
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r1, #0xa
	adds	r0, r5, #0
	bl	func_08034C64
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08035A28
	ldr	r7, [pc, #0x20]
	ldr	r0, [pc, #0x20]
	mov	r8, r0
.L08035A28:
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_08035908
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_08035940
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000247
	.word	0x0000024B
	.size func_08035C04, .-func_08035C04

@ ============================================================
@ func_08035CB8   stan 0x08035CB8   ours 0x08035A4C (rom 0x035A4C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035CB8
	.type func_08035CB8, %function
func_08035CB8:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_08034C94
	cmp	r4, #1
	ble	.L08035A60
	adds	r0, r5, #0
	bl	func_08035C04
.L08035A60:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08035CB8, .-func_08035CB8

@ ============================================================
@ func_08035CD4   stan 0x08035CD4   ours 0x08035A68 (rom 0x035A68)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035CD4
	.type func_08035CD4, %function
func_08035CD4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08035C04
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
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035CD4, .-func_08035CD4

@ ============================================================
@ func_08035D04   stan 0x08035D04   ours 0x08035A98 (rom 0x035A98)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035D04
	.type func_08035D04, %function
func_08035D04:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F7ED4
	.word	0x000009EF
	.word	0x00000406
	.word	0x080E6518
	.size func_08035D04, .-func_08035D04

@ ============================================================
@ func_08035D40   stan 0x08035D40   ours 0x08035AD4 (rom 0x035AD4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035D40
	.type func_08035D40, %function
func_08035D40:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #3
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035D40, .-func_08035D40

@ ============================================================
@ func_08035D70   stan 0x08035D70   ours 0x08035B04 (rom 0x035B04)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035D70
	.type func_08035D70, %function
func_08035D70:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F7A18
	.word	0x000009E7
	.word	0x00000405
	.word	0x080E64D8
	.size func_08035D70, .-func_08035D70

@ ============================================================
@ func_08035DAC   stan 0x08035DAC   ours 0x08035B40 (rom 0x035B40)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035DAC
	.type func_08035DAC, %function
func_08035DAC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r1, #1
	str	r1, [sp]
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035DAC, .-func_08035DAC

@ ============================================================
@ func_08035DD8   stan 0x08035DD8   ours 0x08035B6C (rom 0x035B6C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035DD8
	.type func_08035DD8, %function
func_08035DD8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F7058
	.word	0x000009A1
	.word	0x00000403
	.word	0x080E6498
	.size func_08035DD8, .-func_08035DD8

@ ============================================================
@ func_08035E14   stan 0x08035E14   ours 0x08035BA8 (rom 0x035BA8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035E14
	.type func_08035E14, %function
func_08035E14:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035E14, .-func_08035E14

@ ============================================================
@ func_08035E40   stan 0x08035E40   ours 0x08035BD4 (rom 0x035BD4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035E40
	.type func_08035E40, %function
func_08035E40:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F6AF0
	.word	0x00000989
	.word	0x00000402
	.word	0x080E6458
	.size func_08035E40, .-func_08035E40

@ ============================================================
@ func_08035E7C   stan 0x08035E7C   ours 0x08035C10 (rom 0x035C10)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035E7C
	.type func_08035E7C, %function
func_08035E7C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035E7C, .-func_08035E7C

@ ============================================================
@ func_08035EAC   stan 0x08035EAC   ours 0x08035C40 (rom 0x035C40)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035EAC
	.type func_08035EAC, %function
func_08035EAC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x28]
	str	r0, [sp]
	movs	r0, #0x8c
	lsls	r0, r0, #4
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xff
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F5BCC
	.word	0x080E6418
	.size func_08035EAC, .-func_08035EAC

@ ============================================================
@ func_08035EE4   stan 0x08035EE4   ours 0x08035C78 (rom 0x035C78)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035EE4
	.type func_08035EE4, %function
func_08035EE4:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035EE4, .-func_08035EE4

@ ============================================================
@ func_08035F10   stan 0x08035F10   ours 0x08035CA4 (rom 0x035CA4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035F10
	.type func_08035F10, %function
func_08035F10:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	movs	r0, #0x8d
	lsls	r0, r0, #4
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x18]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F5F20
	.word	0x000003FD
	.word	0x080E63D8
	.size func_08035F10, .-func_08035F10

@ ============================================================
@ func_08035F48   stan 0x08035F48   ours 0x08035CDC (rom 0x035CDC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035F48
	.type func_08035F48, %function
func_08035F48:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035F48, .-func_08035F48

@ ============================================================
@ func_08035F74   stan 0x08035F74   ours 0x08035D08 (rom 0x035D08)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035F74
	.type func_08035F74, %function
func_08035F74:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F421C
	.word	0x0000080B
	.word	0x000003F5
	.word	0x080E6398
	.size func_08035F74, .-func_08035F74

@ ============================================================
@ func_08035FB0   stan 0x08035FB0   ours 0x08035D44 (rom 0x035D44)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035FB0
	.type func_08035FB0, %function
func_08035FB0:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035FB0, .-func_08035FB0

@ ============================================================
@ func_08035FE0   stan 0x08035FE0   ours 0x08035D74 (rom 0x035D74)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08035FE0
	.type func_08035FE0, %function
func_08035FE0:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F4D9C
	.word	0x0000084B
	.word	0x000003F7
	.word	0x080E6358
	.size func_08035FE0, .-func_08035FE0

@ ============================================================
@ func_0803601C   stan 0x0803601C   ours 0x08035DB0 (rom 0x035DB0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803601C
	.type func_0803601C, %function
func_0803601C:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803601C, .-func_0803601C

@ ============================================================
@ func_08036048   stan 0x08036048   ours 0x08035DDC (rom 0x035DDC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036048
	.type func_08036048, %function
func_08036048:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F45D0
	.word	0x00000813
	.word	0x000003F6
	.word	0x080E6318
	.size func_08036048, .-func_08036048

@ ============================================================
@ func_08036084   stan 0x08036084   ours 0x08035E18 (rom 0x035E18)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036084
	.type func_08036084, %function
func_08036084:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r7, [pc, #0x38]
	ldr	r0, [pc, #0x3c]
	mov	r8, r0
	ldr	r5, [r4, #0x34]
	ldr	r1, [pc, #0x38]
	adds	r6, r5, r1
	adds	r0, r6, #0
	bl	func_080A0490
	cmp	r0, #0xc
	bne	.L08035EA8
	ldrh	r0, [r4, #4]
	cmp	r0, #0x1d
	bne	.L08035EA8
	adds	r0, r4, #0
	bl	func_08035AE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08035E56
	ldr	r2, [pc, #0x1c]
	adds	r0, r5, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L08035E70
.L08035E56:
	ldr	r7, [pc, #0x14]
	b	.L08035EA8
	.word	0x08130000
	.word	0x08170000
	.word	0x1CD40000
	.word	0x216C0000
	.word	0x08270000
	.byte	0x00
	.byte	0x00
.L08035E70:
	adds	r0, r6, #0
	bl	func_080A0384
	cmp	r0, #0
	beq	.L08035EA8
	bl	sub_0809E510
	cmp	r0, #0x3b
	bhi	.L08035EA8
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r1, #0xa
	adds	r0, r5, #0
	bl	func_08034C64
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08035EA8
	ldr	r7, [pc, #0x20]
	ldr	r0, [pc, #0x20]
	mov	r8, r0
.L08035EA8:
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_08035908
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_08035940
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000082F
	.word	0x00000833
	.size func_08036084, .-func_08036084

@ ============================================================
@ func_08036138   stan 0x08036138   ours 0x08035ECC (rom 0x035ECC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036138
	.type func_08036138, %function
func_08036138:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_08034C94
	cmp	r4, #1
	ble	.L08035EE0
	adds	r0, r5, #0
	bl	func_08036084
.L08035EE0:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08036138, .-func_08036138

@ ============================================================
@ func_08036154   stan 0x08036154   ours 0x08035EE8 (rom 0x035EE8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036154
	.type func_08036154, %function
func_08036154:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08036084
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
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036154, .-func_08036154

@ ============================================================
@ func_08036184   stan 0x08036184   ours 0x08035F18 (rom 0x035F18)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036184
	.type func_08036184, %function
func_08036184:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F5228
	.word	0x0000085F
	.word	0x000003F9
	.word	0x080E62D8
	.size func_08036184, .-func_08036184

@ ============================================================
@ func_080361C0   stan 0x080361C0   ours 0x08035F54 (rom 0x035F54)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080361C0
	.type func_080361C0, %function
func_080361C0:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080361C0, .-func_080361C0

@ ============================================================
@ func_080361EC   stan 0x080361EC   ours 0x08035F80 (rom 0x035F80)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080361EC
	.type func_080361EC, %function
func_080361EC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F63A8
	.word	0x000008E4
	.word	0x000003FF
	.word	0x080E6298
	.size func_080361EC, .-func_080361EC

@ ============================================================
@ func_08036228   stan 0x08036228   ours 0x08035FBC (rom 0x035FBC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036228
	.type func_08036228, %function
func_08036228:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036228, .-func_08036228

@ ============================================================
@ func_08036258   stan 0x08036258   ours 0x08035FEC (rom 0x035FEC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036258
	.type func_08036258, %function
func_08036258:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x20]
	str	r0, [sp]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x1c]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F2C14
	.word	0x00000685
	.word	0x000003EE
	.word	0x080E6258
	.size func_08036258, .-func_08036258

@ ============================================================
@ func_08036290   stan 0x08036290   ours 0x08036024 (rom 0x036024)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036290
	.type func_08036290, %function
func_08036290:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036290, .-func_08036290

@ ============================================================
@ func_080362C0   stan 0x080362C0   ours 0x08036054 (rom 0x036054)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080362C0
	.type func_080362C0, %function
func_080362C0:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F5A58
	.word	0x000008B8
	.word	0x000003FB
	.word	0x080E6218
	.size func_080362C0, .-func_080362C0

@ ============================================================
@ func_080362FC   stan 0x080362FC   ours 0x08036090 (rom 0x036090)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080362FC
	.type func_080362FC, %function
func_080362FC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r1, #1
	str	r1, [sp]
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080362FC, .-func_080362FC

@ ============================================================
@ func_08036328   stan 0x08036328   ours 0x080360BC (rom 0x0360BC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036328
	.type func_08036328, %function
func_08036328:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F2C64
	.word	0x00000689
	.word	0x000003EF
	.word	0x080E61D8
	.size func_08036328, .-func_08036328

@ ============================================================
@ func_08036364   stan 0x08036364   ours 0x080360F8 (rom 0x0360F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036364
	.type func_08036364, %function
func_08036364:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036364, .-func_08036364

@ ============================================================
@ func_08036390   stan 0x08036390   ours 0x08036124 (rom 0x036124)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036390
	.type func_08036390, %function
func_08036390:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F3834
	.word	0x000006C5
	.word	0x000003F1
	.word	0x080E6198
	.size func_08036390, .-func_08036390

@ ============================================================
@ func_080363CC   stan 0x080363CC   ours 0x08036160 (rom 0x036160)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080363CC
	.type func_080363CC, %function
func_080363CC:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080363CC, .-func_080363CC

@ ============================================================
@ func_080363F8   stan 0x080363F8   ours 0x0803618C (rom 0x03618C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080363F8
	.type func_080363F8, %function
func_080363F8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xfc
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F2E40
	.word	0x00000691
	.word	0x080E6158
	.size func_080363F8, .-func_080363F8

@ ============================================================
@ func_08036430   stan 0x08036430   ours 0x080361C4 (rom 0x0361C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036430
	.type func_08036430, %function
func_08036430:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r7, [pc, #0x38]
	ldr	r0, [pc, #0x3c]
	mov	r8, r0
	ldr	r5, [r4, #0x34]
	ldr	r1, [pc, #0x38]
	adds	r6, r5, r1
	adds	r0, r6, #0
	bl	func_080A0490
	cmp	r0, #0x13
	bne	.L08036254
	ldrh	r0, [r4, #4]
	cmp	r0, #0x1d
	bne	.L08036254
	adds	r0, r4, #0
	bl	func_08035AE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08036202
	ldr	r2, [pc, #0x1c]
	adds	r0, r5, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803621C
.L08036202:
	ldr	r7, [pc, #0x14]
	b	.L08036254
	.word	0x06910000
	.word	0x06950000
	.word	0x1CD40000
	.word	0x216C0000
	.word	0x06A10000
	.byte	0x00
	.byte	0x00
.L0803621C:
	adds	r0, r6, #0
	bl	func_080A0384
	cmp	r0, #0
	beq	.L08036254
	bl	sub_0809E510
	cmp	r0, #0x3b
	bhi	.L08036254
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r1, #0xa
	adds	r0, r5, #0
	bl	func_08034C64
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036254
	ldr	r7, [pc, #0x20]
	ldr	r0, [pc, #0x20]
	mov	r8, r0
.L08036254:
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_08035908
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_08035940
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000006AD
	.word	0x000006B1
	.size func_08036430, .-func_08036430

@ ============================================================
@ func_080364E4   stan 0x080364E4   ours 0x08036278 (rom 0x036278)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080364E4
	.type func_080364E4, %function
func_080364E4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_08034C94
	cmp	r4, #1
	ble	.L0803628C
	adds	r0, r5, #0
	bl	func_08036430
.L0803628C:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080364E4, .-func_080364E4

@ ============================================================
@ func_08036500   stan 0x08036500   ours 0x08036294 (rom 0x036294)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036500
	.type func_08036500, %function
func_08036500:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08036430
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
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036500, .-func_08036500

@ ============================================================
@ func_08036530   stan 0x08036530   ours 0x080362C4 (rom 0x0362C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036530
	.type func_08036530, %function
func_08036530:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	movs	r0, #0xc8
	lsls	r0, r0, #2
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	adds	r0, #0xc2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F286C
	.word	0x080E6118
	.size func_08036530, .-func_08036530

@ ============================================================
@ func_08036564   stan 0x08036564   ours 0x080362F8 (rom 0x0362F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036564
	.type func_08036564, %function
func_08036564:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036564, .-func_08036564

@ ============================================================
@ func_08036590   stan 0x08036590   ours 0x08036324 (rom 0x036324)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036590
	.type func_08036590, %function
func_08036590:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F55F0
	.word	0x00000884
	.word	0x000003FA
	.word	0x080E60D8
	.size func_08036590, .-func_08036590

@ ============================================================
@ func_080365CC   stan 0x080365CC   ours 0x08036360 (rom 0x036360)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080365CC
	.type func_080365CC, %function
func_080365CC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r7, [pc, #0x38]
	ldr	r0, [pc, #0x3c]
	mov	r8, r0
	ldr	r5, [r4, #0x34]
	ldr	r1, [pc, #0x38]
	adds	r6, r5, r1
	adds	r0, r6, #0
	bl	func_080A0490
	cmp	r0, #0x15
	bne	.L080363F0
	ldrh	r0, [r4, #4]
	cmp	r0, #0x1d
	bne	.L080363F0
	adds	r0, r4, #0
	bl	func_08035AE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803639E
	ldr	r2, [pc, #0x1c]
	adds	r0, r5, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080363B8
.L0803639E:
	ldr	r7, [pc, #0x14]
	b	.L080363F0
	.word	0x08840000
	.word	0x08880000
	.word	0x1CD40000
	.word	0x216C0000
	.word	0x089C0000
	.byte	0x00
	.byte	0x00
.L080363B8:
	adds	r0, r6, #0
	bl	func_080A0384
	cmp	r0, #0
	beq	.L080363F0
	bl	sub_0809E510
	cmp	r0, #0x3b
	bhi	.L080363F0
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r1, #0xa
	adds	r0, r5, #0
	bl	func_08034C64
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080363F0
	ldr	r7, [pc, #0x20]
	ldr	r0, [pc, #0x20]
	mov	r8, r0
.L080363F0:
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_08035908
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_08035940
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000894
	.word	0x00000898
	.size func_080365CC, .-func_080365CC

@ ============================================================
@ func_08036680   stan 0x08036680   ours 0x08036414 (rom 0x036414)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036680
	.type func_08036680, %function
func_08036680:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_08034C94
	cmp	r4, #1
	ble	.L08036428
	adds	r0, r5, #0
	bl	func_080365CC
.L08036428:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08036680, .-func_08036680

@ ============================================================
@ func_0803669C   stan 0x0803669C   ours 0x08036430 (rom 0x036430)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803669C
	.type func_0803669C, %function
func_0803669C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_080365CC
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
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803669C, .-func_0803669C

@ ============================================================
@ func_080366CC   stan 0x080366CC   ours 0x08036460 (rom 0x036460)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080366CC
	.type func_080366CC, %function
func_080366CC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0x80
	lsls	r0, r0, #3
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F6644
	.word	0x000008EC
	.word	0x080E6098
	.size func_080366CC, .-func_080366CC

@ ============================================================
@ func_08036704   stan 0x08036704   ours 0x08036498 (rom 0x036498)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036704
	.type func_08036704, %function
func_08036704:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036704, .-func_08036704

@ ============================================================
@ func_08036730   stan 0x08036730   ours 0x080364C4 (rom 0x0364C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036730
	.type func_08036730, %function
func_08036730:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xf9
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F2354
	.word	0x0000027B
	.word	0x080E6058
	.size func_08036730, .-func_08036730

@ ============================================================
@ func_08036768   stan 0x08036768   ours 0x080364FC (rom 0x0364FC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036768
	.type func_08036768, %function
func_08036768:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x30]
	movs	r5, #2
	ldr	r0, [r4, #0x34]
	ldr	r2, [pc, #0x30]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L08036518
	adds	r1, #0x18
	movs	r5, #1
.L08036518:
	adds	r0, r4, #0
	bl	func_08035908
	adds	r0, r4, #0
	ldr	r1, [pc, #0x18]
	bl	func_08035940
	adds	r0, r4, #0
	adds	r0, #0x21
	strb	r5, [r0]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000027B
	.word	0x00002181
	.word	0x0000027F
	.size func_08036768, .-func_08036768

@ ============================================================
@ func_080367AC   stan 0x080367AC   ours 0x08036540 (rom 0x036540)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080367AC
	.type func_080367AC, %function
func_080367AC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_08034C94
	cmp	r4, #1
	ble	.L08036554
	adds	r0, r5, #0
	bl	func_08036768
.L08036554:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080367AC, .-func_080367AC

@ ============================================================
@ func_080367C8   stan 0x080367C8   ours 0x0803655C (rom 0x03655C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080367C8
	.type func_080367C8, %function
func_080367C8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08036768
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
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080367C8, .-func_080367C8

@ ============================================================
@ func_080367F8   stan 0x080367F8   ours 0x0803658C (rom 0x03658C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080367F8
	.type func_080367F8, %function
func_080367F8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F3B4C
	.word	0x000007B2
	.word	0x000003F2
	.word	0x080E6018
	.size func_080367F8, .-func_080367F8

@ ============================================================
@ func_08036834   stan 0x08036834   ours 0x080365C8 (rom 0x0365C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036834
	.type func_08036834, %function
func_08036834:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036834, .-func_08036834

@ ============================================================
@ func_08036860   stan 0x08036860   ours 0x080365F4 (rom 0x0365F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036860
	.type func_08036860, %function
func_08036860:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xfd
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F41D0
	.word	0x000007F2
	.word	0x080E5FD8
	.size func_08036860, .-func_08036860

@ ============================================================
@ func_08036898   stan 0x08036898   ours 0x0803662C (rom 0x03662C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036898
	.type func_08036898, %function
func_08036898:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036898, .-func_08036898

@ ============================================================
@ func_080368C4   stan 0x080368C4   ours 0x08036658 (rom 0x036658)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080368C4
	.type func_080368C4, %function
func_080368C4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F3C38
	.word	0x000007BE
	.word	0x000003F3
	.word	0x080E5F98
	.size func_080368C4, .-func_080368C4

@ ============================================================
@ func_08036900   stan 0x08036900   ours 0x08036694 (rom 0x036694)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036900
	.type func_08036900, %function
func_08036900:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r7, [pc, #0x44]
	ldr	r0, [pc, #0x48]
	mov	r8, r0
	ldr	r5, [r4, #0x34]
	ldr	r1, [pc, #0x44]
	adds	r6, r5, r1
	adds	r0, r6, #0
	bl	func_080A0490
	cmp	r0, #0x19
	bne	.L08036734
	ldrh	r0, [r4, #4]
	cmp	r0, #0x1d
	bne	.L08036734
	adds	r0, r4, #0
	bl	func_08035AE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080366DE
	ldr	r2, [pc, #0x28]
	adds	r0, r5, r2
	ldrb	r2, [r0]
	lsrs	r2, r2, #7
	ldr	r1, [pc, #0x24]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	movs	r1, #1
	ands	r0, r1
	lsls	r0, r0, #1
	orrs	r0, r2
	cmp	r0, #1
	bne	.L080366FC
.L080366DE:
	ldr	r7, [pc, #0x18]
	b	.L08036734
	.word	0x07BE0000
	.word	0x07C20000
	.word	0x1CD40000
	.word	0x216B0000
	.word	0x216C0000
	.word	0x07D20000
	.byte	0x00
	.byte	0x00
.L080366FC:
	adds	r0, r6, #0
	bl	func_080A0384
	cmp	r0, #0
	beq	.L08036734
	bl	sub_0809E510
	cmp	r0, #0x3b
	bhi	.L08036734
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r1, #0xa
	adds	r0, r5, #0
	bl	func_08034C64
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036734
	ldr	r7, [pc, #0x20]
	ldr	r0, [pc, #0x20]
	mov	r8, r0
.L08036734:
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_08035908
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_08035940
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000007CA
	.word	0x000007CE
	.size func_08036900, .-func_08036900

@ ============================================================
@ func_080369C4   stan 0x080369C4   ours 0x08036758 (rom 0x036758)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080369C4
	.type func_080369C4, %function
func_080369C4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_08034C94
	cmp	r4, #1
	ble	.L0803676C
	adds	r0, r5, #0
	bl	func_08036900
.L0803676C:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080369C4, .-func_080369C4

@ ============================================================
@ func_080369E0   stan 0x080369E0   ours 0x08036774 (rom 0x036774)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080369E0
	.type func_080369E0, %function
func_080369E0:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08036900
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
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080369E0, .-func_080369E0

@ ============================================================
@ func_08036A10   stan 0x08036A10   ours 0x080367A4 (rom 0x0367A4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036A10
	.type func_08036A10, %function
func_08036A10:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F6854
	.word	0x00000902
	.word	0x00000401
	.word	0x080E5F58
	.size func_08036A10, .-func_08036A10

@ ============================================================
@ func_08036A4C   stan 0x08036A4C   ours 0x080367E0 (rom 0x0367E0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036A4C
	.type func_08036A4C, %function
func_08036A4C:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036A4C, .-func_08036A4C

@ ============================================================
@ func_08036A78   stan 0x08036A78   ours 0x0803680C (rom 0x03680C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036A78
	.type func_08036A78, %function
func_08036A78:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F739C
	.word	0x000009D3
	.word	0x00000404
	.word	0x080E5F18
	.size func_08036A78, .-func_08036A78

@ ============================================================
@ func_08036AB4   stan 0x08036AB4   ours 0x08036848 (rom 0x036848)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036AB4
	.type func_08036AB4, %function
func_08036AB4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x14]
	ldr	r5, [pc, #0x18]
	ldrh	r0, [r4, #4]
	adds	r2, r0, #0
	cmp	r0, #0x11
	beq	.L08036874
	cmp	r0, #0x11
	bgt	.L0803686C
	cmp	r0, #7
	beq	.L08036874
	b	.L08036878
	.word	0x09D30000
	.word	0x09D70000
	.byte	0x00
	.byte	0x00
.L0803686C:
	cmp	r2, #0x1d
	beq	.L08036874
	cmp	r2, #0x25
	bne	.L08036878
.L08036874:
	ldr	r1, [pc, #0x14]
	ldr	r5, [pc, #0x18]
.L08036878:
	adds	r0, r4, #0
	bl	func_08035908
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08035940
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000009DF
	.word	0x000009E3
	.size func_08036AB4, .-func_08036AB4

@ ============================================================
@ func_08036B00   stan 0x08036B00   ours 0x08036894 (rom 0x036894)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036B00
	.type func_08036B00, %function
func_08036B00:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_08034C94
	cmp	r4, #1
	ble	.L080368A8
	adds	r0, r5, #0
	bl	func_08036AB4
.L080368A8:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08036B00, .-func_08036B00

@ ============================================================
@ func_08036B1C   stan 0x08036B1C   ours 0x080368B0 (rom 0x0368B0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036B1C
	.type func_08036B1C, %function
func_08036B1C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08036AB4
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
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036B1C, .-func_08036B1C

@ ============================================================
@ func_08036B4C   stan 0x08036B4C   ours 0x080368E0 (rom 0x0368E0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036B4C
	.type func_08036B4C, %function
func_08036B4C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	movs	r0, #0xc6
	lsls	r0, r0, #2
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	adds	r0, #0xc9
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F261C
	.word	0x080E5ED8
	.size func_08036B4C, .-func_08036B4C

@ ============================================================
@ func_08036B80   stan 0x08036B80   ours 0x08036914 (rom 0x036914)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036B80
	.type func_08036B80, %function
func_08036B80:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036B80, .-func_08036B80

@ ============================================================
@ func_08036BB0   stan 0x08036BB0   ours 0x08036944 (rom 0x036944)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036BB0
	.type func_08036BB0, %function
func_08036BB0:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	movs	r0, #0xa
	ldrsh	r5, [r4, r0]
	movs	r2, #0xe
	ldrsh	r6, [r4, r2]
	adds	r0, r4, #0
	bl	sub_08034C48
	ldrh	r0, [r4, #4]
	cmp	r0, #2
	bne	.L08036984
	cmp	r5, #0xf4
	bne	.L08036964
	cmp	r6, #0xab
	beq	.L08036984
.L08036964:
	movs	r1, #0xa
	ldrsh	r0, [r4, r1]
	movs	r2, #0xe
	ldrsh	r1, [r4, r2]
	cmp	r0, #0xf4
	bne	.L08036984
	cmp	r1, #0xab
	bne	.L08036984
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0x8a
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
.L08036984:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08036BB0, .-func_08036BB0

@ ============================================================
@ func_08036BF8   stan 0x08036BF8   ours 0x0803698C (rom 0x03698C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036BF8
	.type func_08036BF8, %function
func_08036BF8:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	movs	r0, #0xa
	ldrsh	r6, [r5, r0]
	movs	r1, #0xe
	ldrsh	r7, [r5, r1]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	sub_08034C94
	cmp	r4, #1
	ble	.L080369D4
	ldrh	r0, [r5, #4]
	cmp	r0, #2
	bne	.L080369D4
	cmp	r6, #0xf4
	bne	.L080369B4
	cmp	r7, #0xab
	beq	.L080369D4
.L080369B4:
	movs	r2, #0xa
	ldrsh	r0, [r5, r2]
	movs	r2, #0xe
	ldrsh	r1, [r5, r2]
	cmp	r0, #0xf4
	bne	.L080369D4
	cmp	r1, #0xab
	bne	.L080369D4
	ldr	r0, [r5]
	ldr	r1, [r0]
	movs	r2, #0x8a
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
.L080369D4:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08036BF8, .-func_08036BF8

@ ============================================================
@ func_08036C48   stan 0x08036C48   ours 0x080369DC (rom 0x0369DC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036C48
	.type func_08036C48, %function
func_08036C48:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xfe
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F51D8
	.word	0x00000857
	.word	0x080E5E98
	.size func_08036C48, .-func_08036C48

@ ============================================================
@ func_08036C80   stan 0x08036C80   ours 0x08036A14 (rom 0x036A14)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036C80
	.type func_08036C80, %function
func_08036C80:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036C80, .-func_08036C80

@ ============================================================
@ func_08036CAC   stan 0x08036CAC   ours 0x08036A40 (rom 0x036A40)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036CAC
	.type func_08036CAC, %function
func_08036CAC:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	movs	r4, #0
	str	r4, [sp]
	ldr	r0, [pc, #0x1c]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	str	r4, [sp, #0xc]
	adds	r0, r5, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r5, #0x14]
	adds	r0, r5, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x00000679
	.word	0x080E5E58
	.size func_08036CAC, .-func_08036CAC

@ ============================================================
@ func_08036CDC   stan 0x08036CDC   ours 0x08036A70 (rom 0x036A70)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036CDC
	.type func_08036CDC, %function
func_08036CDC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036CDC, .-func_08036CDC

@ ============================================================
@ func_08036D0C   stan 0x08036D0C   ours 0x08036AA0 (rom 0x036AA0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036D0C
	.type func_08036D0C, %function
func_08036D0C:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	movs	r4, #0
	str	r4, [sp]
	ldr	r0, [pc, #0x1c]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	str	r4, [sp, #0xc]
	adds	r0, r5, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r5, #0x14]
	adds	r0, r5, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x00000669
	.word	0x080E5E18
	.size func_08036D0C, .-func_08036D0C

@ ============================================================
@ func_08036D3C   stan 0x08036D3C   ours 0x08036AD0 (rom 0x036AD0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036D3C
	.type func_08036D3C, %function
func_08036D3C:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036D3C, .-func_08036D3C

@ ============================================================
@ func_08036D68   stan 0x08036D68   ours 0x08036AFC (rom 0x036AFC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036D68
	.type func_08036D68, %function
func_08036D68:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	movs	r4, #0
	str	r4, [sp]
	ldr	r0, [pc, #0x1c]
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	str	r4, [sp, #0xc]
	adds	r0, r5, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r5, #0x14]
	adds	r0, r5, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x000007FE
	.word	0x080E5DD8
	.size func_08036D68, .-func_08036D68

@ ============================================================
@ func_08036D98   stan 0x08036D98   ours 0x08036B2C (rom 0x036B2C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036D98
	.type func_08036D98, %function
func_08036D98:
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
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036D98, .-func_08036D98

@ ============================================================
@ func_08036DC4   stan 0x08036DC4   ours 0x08036B58 (rom 0x036B58)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036DC4
	.type func_08036DC4, %function
func_08036DC4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F636C
	.word	0x000008D8
	.word	0x000003FE
	.word	0x080E5D98
	.word	0xB084B510
	.word	0x208C1C04
	.word	0xFD1AF7C9
	.word	0x91002101
	.word	0x91012100
	.word	0xAA039102
	.word	0x1C217011
	.word	0x231B2204
	.word	0xFB4CF7FB
	.word	0xBC10B004
	.word	0x4708BC02
	.size func_08036DC4, .-func_08036DC4

@ ============================================================
@ func_08036E2C   stan 0x08036E2C   ours 0x08036BC0 (rom 0x036BC0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036E2C
	.type func_08036E2C, %function
func_08036E2C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x2c]
	str	r0, [sp]
	ldr	r0, [pc, #0x2c]
	str	r0, [sp, #4]
	adds	r0, #8
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x28]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	sub_08034A80
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #0x14]
	adds	r1, r4, #0
	adds	r1, #0x48
	movs	r0, #0
	strh	r0, [r1]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F221C
	.word	0x00000267
	.word	0x000003E3
	.word	0x080E5D58
	.size func_08036E2C, .-func_08036E2C

@ ============================================================
@ func_08036E70   stan 0x08036E70   ours 0x08036C04 (rom 0x036C04)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08036E70
	.type func_08036E70, %function
func_08036E70:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	ldr	r1, [pc, #0x28]
	adds	r0, r0, r1
	bl	func_080A0384
	adds	r6, r0, #0
	cmp	r0, #0
	beq	.L08036C74
	ldr	r5, [pc, #0x1c]
	ldr	r7, [pc, #0x20]
	bl	sub_0809E510
	cmp	r0, #0x3b
	bhi	.L08036C40
	adds	r0, r4, #0
	bl	func_08035AE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036C64
	movs	r5, #0xc
	b	.L08036C64
	.word	0x00001CD4
	.word	0x00000267
	.word	0x0000026F
.L08036C40:
	adds	r0, r4, #0
	bl	func_08035AE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036C54
	ldr	r5, [pc, #0]
	b	.L08036C64
	.word	0x00000277
.L08036C54:
	adds	r0, r6, #0
	bl	func_0809EAE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08036C64
	ldr	r5, [pc, #0x18]
	ldr	r7, [pc, #0x1c]
.L08036C64:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08035908
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_08035940
.L08036C74:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000026B
	.word	0x00000273
	.size func_08036E70, .-func_08036E70

@ ============================================================
@ sub_08036C84   no stan match   ours 0x08036C84 (rom 0x036C84)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08036C84
	.type sub_08036C84, %function
sub_08036C84:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_08034C94
	cmp	r4, #1
	ble	.L08036C98
	adds	r0, r5, #0
	bl	func_08036E70
.L08036C98:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size sub_08036C84, .-sub_08036C84

@ ============================================================
@ sub_08036CA0   no stan match   ours 0x08036CA0 (rom 0x036CA0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08036CA0
	.type sub_08036CA0, %function
sub_08036CA0:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0x40]
	adds	r0, r0, r1
	bl	func_080A0384
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08036CF0
	adds	r0, r5, #0
	bl	func_08036E70
	adds	r0, r4, #0
	bl	func_0809EAE0
	lsls	r0, r0, #0x18
	movs	r4, #1
	cmp	r0, #0
	beq	.L08036CCC
	movs	r4, #4
.L08036CCC:
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r2, #0
	str	r2, [sp]
	str	r4, [sp, #4]
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r5, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_080324BC
	b	.L08036CF2
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L08036CF0:
	movs	r0, #0
.L08036CF2:
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_08036CA0, .-sub_08036CA0

@ ============================================================
@ sub_08036CFC   no stan match   ours 0x08036CFC (rom 0x036CFC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08036CFC
	.type sub_08036CFC, %function
sub_08036CFC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r6, r1, #0
	ldr	r0, [r4, #0x10]
	cmp	r0, #0
	beq	.L08036D86
	ldr	r0, [r4, #0x34]
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	bl	func_080A0384
	cmp	r0, #0
	beq	.L08036D86
	bl	sub_0809E510
	cmp	r0, #0x3b
	bhi	.L08036D86
	adds	r0, r4, #0
	bl	func_08035AE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036D86
	adds	r0, r4, #0
	adds	r0, #0x48
	ldrh	r1, [r0]
	adds	r5, r0, #0
	cmp	r1, #0
	beq	.L08036D40
	subs	r0, r1, #1
	b	.L08036D84
	.word	0x00001CD4
.L08036D40:
	mov	r1, sp
	ldr	r0, [pc, #0x18]
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	bl	sub_080D099C
	movs	r1, #0x64
	bl	sub_080D0688
	movs	r3, #0
	mov	r2, sp
	b	.L08036D66
	.word	0x080F0D74
.L08036D60:
	subs	r0, r0, r1
	adds	r2, #4
	adds	r3, #1
.L08036D66:
	cmp	r3, #3
	bhi	.L08036D78
	ldrb	r1, [r2]
	cmp	r0, r1
	bhs	.L08036D60
	ldrh	r1, [r2, #2]
	adds	r0, r4, #0
	bl	func_08035908
.L08036D78:
	bl	sub_080D099C
	movs	r1, #0x78
	bl	sub_080D0688
	adds	r0, #0x78
.L08036D84:
	strh	r0, [r5]
.L08036D86:
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	sub_08034C48
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x47706B40
	.size sub_08036CFC, .-sub_08036CFC

@ ============================================================
@ func_08037008   stan 0x08037008   ours 0x08036D9C (rom 0x036D9C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037008
	.type func_08037008, %function
func_08037008:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r5, r2, #0
	ldr	r6, [sp, #0x14]
	str	r3, [sp]
	movs	r3, #2
	bl	sub_08031E70
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0x14]
	str	r5, [r4, #0x30]
	adds	r1, r4, #0
	adds	r1, #0x34
	movs	r0, #0
	strh	r0, [r4, #0x34]
	strh	r0, [r1, #2]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r6, [r4, #0x3c]
	strh	r0, [r4, #0x3e]
	adds	r1, #0xc
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6768
	.size func_08037008, .-func_08037008

@ ============================================================
@ func_08037048   stan 0x08037048   ours 0x08036DDC (rom 0x036DDC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037048
	.type func_08037048, %function
func_08037048:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x3c]
	str	r0, [r5, #0x14]
	ldr	r4, [r5, #0x30]
	mov	r0, sp
	adds	r1, r5, #0
	bl	sub_08031F04
	mov	r0, sp
	ldm	r0!, {r1, r2}
	stm	r4!, {r1, r2}
	ldr	r0, [pc, #0x2c]
	str	r0, [r5, #0x14]
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	beq	.L08036E0E
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08036E0E:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L08036E1C
	adds	r0, r5, #0
	bl	sub_08000608
.L08036E1C:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E6768
	.word	0x080E5690
	.size func_08037048, .-func_08037048

@ ============================================================
@ func_08037098   stan 0x08037098   ours 0x08036E2C (rom 0x036E2C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037098
	.type func_08037098, %function
func_08037098:
	push	{r4, r5, lr}
	adds	r3, r0, #0
	movs	r4, #0
	movs	r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	adds	r2, r0, #0
	cmp	r0, #1
	beq	.L08036E56
	cmp	r0, #1
	bgt	.L08036E48
	cmp	r0, #0
	beq	.L08036E52
	b	.L08036E60
.L08036E48:
	cmp	r2, #2
	beq	.L08036E5A
	cmp	r2, #3
	beq	.L08036E5E
	b	.L08036E60
.L08036E52:
	adds	r5, r1, #0
	b	.L08036E60
.L08036E56:
	rsbs	r5, r1, #0
	b	.L08036E60
.L08036E5A:
	rsbs	r4, r1, #0
	b	.L08036E60
.L08036E5E:
	adds	r4, r1, #0
.L08036E60:
	str	r4, [r3, #0x18]
	str	r5, [r3, #0x1c]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08037098, .-func_08037098

@ ============================================================
@ sub_08036E6C   no stan match   ours 0x08036E6C (rom 0x036E6C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08036E6C
	.type sub_08036E6C, %function
sub_08036E6C:
	push	{r4, lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L08036EA2
	movs	r4, #0
	adds	r2, r0, #0
	adds	r2, #0x30
	movs	r1, #0
	ldrh	r0, [r2, #0xe]
	cmp	r0, #0
	beq	.L08036E8C
	movs	r0, #0x10
	ldrsh	r1, [r2, r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r1, r0, #0x1f
.L08036E8C:
	cmp	r1, #0
	beq	.L08036E9C
	adds	r0, r2, #0
	bl	func_0805E894
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036E9E
.L08036E9C:
	movs	r4, #1
.L08036E9E:
	adds	r0, r4, #0
	b	.L08036EA4
.L08036EA2:
	movs	r0, #1
.L08036EA4:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size sub_08036E6C, .-sub_08036E6C

@ ============================================================
@ func_08037118   stan 0x08037118   ours 0x08036EAC (rom 0x036EAC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037118
	.type func_08037118, %function
func_08037118:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r7, r0, #0
	adds	r4, r1, #0
	ldr	r1, [r7, #8]
	ldr	r2, [r7, #0xc]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r1
	mov	sb, r0
	ldr	r0, [r7, #0x1c]
	adds	r0, r0, r2
	mov	r8, r0
	asrs	r1, r1, #0x10
	str	r1, [sp]
	asrs	r6, r2, #0x10
	asrs	r0, r0, #0x10
	subs	r5, r0, r6
	mov	r1, sb
	asrs	r0, r1, #0x10
	ldr	r1, [sp]
	subs	r1, r0, r1
	mov	sl, r1
	cmp	r5, #0
	ble	.L08036F16
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L08036EF6
	adds	r0, r4, #0
	bl	func_080AB85C
	ldr	r0, [r4]
	b	.L08036EF8
.L08036EF6:
	adds	r0, r1, #0
.L08036EF8:
	cmp	r5, r0
	ble	.L08036F16
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L08036F0E
	adds	r0, r4, #0
	bl	func_080AB85C
	ldr	r0, [r4]
	b	.L08036F10
.L08036F0E:
	adds	r0, r1, #0
.L08036F10:
	adds	r0, r6, r0
	lsls	r0, r0, #0x10
	mov	r8, r0
.L08036F16:
	cmp	r5, #0
	bge	.L08036F4C
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L08036F2C
	adds	r0, r4, #0
	bl	func_080AB8D0
	ldr	r0, [r4, #4]
	b	.L08036F2E
.L08036F2C:
	adds	r0, r1, #0
.L08036F2E:
	cmp	r5, r0
	bge	.L08036F4C
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L08036F44
	adds	r0, r4, #0
	bl	func_080AB8D0
	ldr	r0, [r4, #4]
	b	.L08036F46
.L08036F44:
	adds	r0, r1, #0
.L08036F46:
	adds	r0, r6, r0
	lsls	r0, r0, #0x10
	mov	r8, r0
.L08036F4C:
	mov	r0, sl
	cmp	r0, #0
	bge	.L08036F86
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L08036F64
	adds	r0, r4, #0
	bl	func_080AB948
	ldr	r0, [r4, #8]
	b	.L08036F66
.L08036F64:
	adds	r0, r1, #0
.L08036F66:
	cmp	sl, r0
	bge	.L08036F86
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L08036F7C
	adds	r0, r4, #0
	bl	func_080AB948
	ldr	r0, [r4, #8]
	b	.L08036F7E
.L08036F7C:
	adds	r0, r1, #0
.L08036F7E:
	ldr	r1, [sp]
	adds	r0, r1, r0
	lsls	r0, r0, #0x10
	mov	sb, r0
.L08036F86:
	mov	r0, sl
	cmp	r0, #0
	ble	.L08036FC0
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L08036F9E
	adds	r0, r4, #0
	bl	func_080AB9C4
	ldr	r0, [r4, #0xc]
	b	.L08036FA0
.L08036F9E:
	adds	r0, r1, #0
.L08036FA0:
	cmp	sl, r0
	ble	.L08036FC0
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L08036FB6
	adds	r0, r4, #0
	bl	func_080AB9C4
	ldr	r0, [r4, #0xc]
	b	.L08036FB8
.L08036FB6:
	adds	r0, r1, #0
.L08036FB8:
	ldr	r1, [sp]
	adds	r0, r1, r0
	lsls	r0, r0, #0x10
	mov	sb, r0
.L08036FC0:
	mov	r0, sb
	str	r0, [r7, #8]
	mov	r1, r8
	str	r1, [r7, #0xc]
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08037118, .-func_08037118

@ ============================================================
@ func_08037244   stan 0x08037244   ours 0x08036FD8 (rom 0x036FD8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037244
	.type func_08037244, %function
func_08037244:
	ldr	r2, [r1, #4]
	ldr	r1, [r1]
	str	r1, [r0, #0x34]
	str	r2, [r0, #0x38]
	bx	lr
	movs	r0, r0
	sub	sp, #8
	mov	r3, sp
	movs	r1, #0
	mov	r2, sp
	strh	r1, [r2]
	strh	r1, [r3, #2]
	strh	r1, [r3, #4]
	strh	r1, [r3, #6]
	ldr	r1, [sp]
	ldr	r2, [sp, #4]
	str	r1, [r0, #0x34]
	str	r2, [r0, #0x38]
	add	sp, #8
	bx	lr
	.size func_08037244, .-func_08037244

@ ============================================================
@ func_0803726C   stan 0x0803726C   ours 0x08037000 (rom 0x037000)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803726C
	.type func_0803726C, %function
func_0803726C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x60
	adds	r7, r0, #0
	ldr	r4, [r7]
	ldrh	r0, [r7, #4]
	mov	r8, r0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x14]
	adds	r0, r4, #0
	bl	sub_080D30C8
	cmp	r0, r8
	beq	.L08037022
	b	.L08037196
.L08037022:
	ldr	r1, [r4]
	mov	r0, sp
	ldr	r3, [r1, #0x34]
	adds	r1, r4, #0
	mov	r2, r8
	bl	sub_080D30D0
	ldr	r1, [r7, #0x14]
	add	r0, sp, #0x40
	ldr	r2, [r1, #0xc]
	adds	r1, r7, #0
	bl	sub_080D30CC
	ldr	r1, [sp, #0x40]
	ldr	r2, [sp, #0x44]
	str	r1, [sp, #0x58]
	str	r2, [sp, #0x5c]
	add	r4, sp, #0xc
	movs	r2, #0x20
	mov	sb, r2
	movs	r5, #0
	movs	r1, #0x21
	str	r1, [sp, #0xc]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	str	r0, [r4, #4]
	str	r0, [r4, #8]
	str	r1, [r4, #0xc]
	add	r1, sp, #0x20
	mov	r0, sp
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldr	r0, [sp, #0x58]
	ldr	r1, [sp, #0x5c]
	str	r0, [sp, #0x2c]
	str	r1, [sp, #0x30]
	mov	r1, sb
	str	r1, [r4, #0x28]
	str	r5, [r4, #0x2c]
	str	r5, [r4, #0x30]
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	sub_080D30CC
	adds	r3, r0, #0
	mov	sb, r4
	cmp	r3, #0
	beq	.L080370A4
	ldrh	r0, [r3, #4]
	cmp	r0, r8
	bne	.L080370A4
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x48
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	sub_080D30CC
	mov	r0, sb
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080ABA90
.L080370A4:
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4a
	bl	sub_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	beq	.L080370D4
	ldrh	r0, [r3, #4]
	cmp	r0, r8
	bne	.L080370D4
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x50
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	sub_080D30CC
	mov	r0, sb
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080ABA90
.L080370D4:
	adds	r2, r7, #0
	adds	r2, #0x34
	movs	r3, #4
	ldrsh	r0, [r2, r3]
	movs	r6, #0x34
	ldrsh	r1, [r7, r6]
	subs	r0, r0, r1
	cmp	r0, #0
	ble	.L080370FE
	movs	r1, #6
	ldrsh	r0, [r2, r1]
	movs	r3, #2
	ldrsh	r1, [r2, r3]
	subs	r0, r0, r1
	cmp	r0, #0
	ble	.L080370FE
	mov	r0, sb
	adds	r1, r2, #0
	movs	r2, #0
	bl	func_080ABA90
.L080370FE:
	ldrh	r4, [r7, #0x3e]
	cmp	r4, #0
	beq	.L08037180
	ldr	r5, [r7, #0x18]
	ldr	r6, [r7, #0x1c]
	cmp	r5, #0
	bge	.L08037124
	ldr	r1, [sp, #0x14]
	ldr	r0, [sp, #0x34]
	cmn	r1, r0
	bge	.L0803711E
	add	r0, sp, #0xc
	bl	func_080AB948
	ldr	r0, [sp, #0x14]
	b	.L08037120
.L0803711E:
	adds	r0, r1, #0
.L08037120:
	cmp	r0, #0
	bge	.L08037178
.L08037124:
	cmp	r5, #0
	ble	.L08037140
	ldr	r1, [sp, #0x18]
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	ble	.L0803713A
	add	r0, sp, #0xc
	bl	func_080AB9C4
	ldr	r0, [sp, #0x18]
	b	.L0803713C
.L0803713A:
	adds	r0, r1, #0
.L0803713C:
	cmp	r0, #0
	ble	.L08037178
.L08037140:
	cmp	r6, #0
	bge	.L0803715C
	ldr	r1, [sp, #0x10]
	ldr	r0, [sp, #0x34]
	cmn	r1, r0
	bge	.L08037156
	add	r0, sp, #0xc
	bl	func_080AB8D0
	ldr	r0, [sp, #0x10]
	b	.L08037158
.L08037156:
	adds	r0, r1, #0
.L08037158:
	cmp	r0, #0
	bge	.L08037178
.L0803715C:
	cmp	r6, #0
	ble	.L0803717C
	ldr	r1, [sp, #0xc]
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	ble	.L08037172
	add	r0, sp, #0xc
	bl	func_080AB85C
	ldr	r0, [sp, #0xc]
	b	.L08037174
.L08037172:
	adds	r0, r1, #0
.L08037174:
	cmp	r0, #0
	bgt	.L0803717C
.L08037178:
	movs	r4, #0
	b	.L0803718C
.L0803717C:
	subs	r4, #1
	b	.L0803718C
.L08037180:
	ldr	r0, [r7, #0x14]
	ldr	r1, [r0, #0x40]
	adds	r0, r7, #0
	bl	sub_080D30C8
	adds	r4, r0, #0
.L0803718C:
	strh	r4, [r7, #0x3e]
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_08037118
.L08037196:
	ldrh	r0, [r7, #0x24]
	cmp	r0, #0
	beq	.L080371A0
	subs	r0, #1
	b	.L080371A2
.L080371A0:
	ldrh	r0, [r7, #0x26]
.L080371A2:
	strh	r0, [r7, #0x24]
	ldr	r2, [r7, #0x10]
	cmp	r2, #0
	beq	.L080371B4
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	sub_080D30C8
.L080371B4:
	add	sp, #0x60
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x47708F80
	.size func_0803726C, .-func_0803726C

@ ============================================================
@ func_08037434   stan 0x08037434   ours 0x080371C8 (rom 0x0371C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037434
	.type func_08037434, %function
func_08037434:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x40
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080371DE
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x3c]
	adds	r0, r4, #0
	bl	sub_080D30C8
.L080371DE:
	movs	r0, #0
	strh	r0, [r4, #0x3e]
	adds	r0, r4, #0
	bl	sub_0801FB54
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08037434, .-func_08037434

@ ============================================================
@ func_0803745C   stan 0x0803745C   ours 0x080371F0 (rom 0x0371F0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803745C
	.type func_0803745C, %function
func_0803745C:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	sub_0801FBB4
	adds	r4, #0x40
	movs	r0, #0
	strb	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803745C, .-func_0803745C

@ ============================================================
@ func_08037470   stan 0x08037470   ours 0x08037204 (rom 0x037204)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037470
	.type func_08037470, %function
func_08037470:
	push	{r4, lr}
	movs	r3, #0xa
	ldrsh	r2, [r1, r3]
	movs	r4, #0xe
	ldrsh	r3, [r1, r4]
	subs	r1, r2, #7
	strh	r1, [r0]
	adds	r1, r3, #0
	subs	r1, #9
	strh	r1, [r0, #2]
	adds	r2, #7
	strh	r2, [r0, #4]
	adds	r3, #5
	strh	r3, [r0, #6]
	pop	{r4}
	pop	{r2}
	bx	r2
	.size func_08037470, .-func_08037470

@ ============================================================
@ func_08037494   stan 0x08037494   ours 0x08037228 (rom 0x037228)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037494
	.type func_08037494, %function
func_08037494:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldrb	r0, [r0, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	movs	r1, #0
	subs	r0, #6
	cmp	r0, #0xe
	bls	.L0803724C
	movs	r1, #1
.L0803724C:
	lsls	r4, r1, #2
	adds	r4, r4, r1
	lsls	r4, r4, #2
	ldr	r0, [pc, #0x78]
	adds	r4, r4, r0
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_080AB82C
	lsls	r1, r0, #2
	adds	r4, r4, r1
	adds	r7, r0, #0
	movs	r5, #0x3c
	ldrb	r0, [r4, #2]
	muls	r0, r5, r0
	bl	func_080AB788
	ldrb	r1, [r4, #1]
	muls	r1, r5, r1
	adds	r5, r1, r0
	movs	r0, #4
	bl	func_080AB788
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L0803729C
	cmp	r1, #3
	beq	.L0803729C
	adds	r4, r6, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	bl	func_080AB7A4
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L0803729C
	adds	r0, r6, #0
	bl	sub_08031F2C
.L0803729C:
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_08037628
	adds	r1, r0, #0
	adds	r0, r6, #0
	bl	func_08037098
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_08037618
	adds	r1, r0, #0
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L080372C2
	adds	r0, r6, #0
	bl	sub_08031F44
.L080372C2:
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0D98
	.size func_08037494, .-func_08037494

@ ============================================================
@ func_0803753C   stan 0x0803753C   ours 0x080372D0 (rom 0x0372D0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803753C
	.type func_0803753C, %function
func_0803753C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r2, #0
	str	r2, [sp]
	movs	r1, #7
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #9
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803753C, .-func_0803753C

@ ============================================================
@ func_08037568   stan 0x08037568   ours 0x080372FC (rom 0x0372FC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037568
	.type func_08037568, %function
func_08037568:
	push	{r4, r5, lr}
	mov	r5, r8
	push	{r5}
	sub	sp, #8
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r5, r1, #0
	ldrb	r0, [r1, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r0, #6
	cmp	r0, #9
	bhi	.L08037394
	ldrb	r2, [r1, #8]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	ldrb	r3, [r1, #9]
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
	adds	r3, r3, r1
	cmp	r3, #6
	bls	.L08037356
	adds	r0, r3, #0
	movs	r1, #7
	bl	__umodsi3
	adds	r3, r0, #0
.L08037356:
	movs	r0, #7
	ands	r3, r0
	cmp	r3, #0
	beq	.L08037394
	ldr	r0, [r5]
	cmp	r0, #0
	bne	.L08037394
	adds	r0, r4, #0
	adds	r0, #0x44
	ldrb	r1, [r0]
	lsls	r1, r1, #0x1e
	lsrs	r1, r1, #0x1e
	mov	r0, sp
	bl	func_080A17A0
	adds	r0, r4, #0
	mov	r1, sp
	bl	sub_08031EB0
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_08037618
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L0803739E
	adds	r0, r4, #0
	bl	sub_08031F44
	b	.L0803739E
.L08037394:
	adds	r0, r4, #0
	movs	r1, #0x8d
	lsls	r1, r1, #2
	bl	sub_0801FCCC
.L0803739E:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08037568, .-func_08037568

@ ============================================================
@ func_08037618   stan 0x08037618   ours 0x080373AC (rom 0x0373AC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037618
	.type func_08037618, %function
func_08037618:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x080F0DC0
	.size func_08037618, .-func_08037618

@ ============================================================
@ func_08037628   stan 0x08037628   ours 0x080373BC (rom 0x0373BC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037628
	.type func_08037628, %function
func_08037628:
	push	{lr}
	cmp	r1, #1
	beq	.L080373C6
	movs	r0, #0
	b	.L080373CA
.L080373C6:
	movs	r0, #0x80
	lsls	r0, r0, #8
.L080373CA:
	pop	{r1}
	bx	r1
	.size func_08037628, .-func_08037628

@ ============================================================
@ func_0803763C   stan 0x0803763C   ours 0x080373D0 (rom 0x0373D0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803763C
	.type func_0803763C, %function
func_0803763C:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldrb	r0, [r0, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	movs	r1, #0
	subs	r0, #6
	cmp	r0, #0xe
	bls	.L080373F4
	movs	r1, #1
.L080373F4:
	lsls	r4, r1, #3
	subs	r4, r4, r1
	lsls	r4, r4, #2
	ldr	r0, [pc, #0x78]
	adds	r4, r4, r0
	adds	r0, r4, #0
	movs	r1, #7
	bl	func_080AB82C
	lsls	r1, r0, #2
	adds	r4, r4, r1
	adds	r7, r0, #0
	movs	r5, #0x3c
	ldrb	r0, [r4, #2]
	muls	r0, r5, r0
	bl	func_080AB788
	ldrb	r1, [r4, #1]
	muls	r1, r5, r1
	adds	r5, r1, r0
	movs	r0, #4
	bl	func_080AB788
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L08037444
	cmp	r1, #3
	beq	.L08037444
	adds	r4, r6, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	bl	func_080AB7A4
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L08037444
	adds	r0, r6, #0
	bl	sub_08031F2C
.L08037444:
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080377D4
	adds	r1, r0, #0
	adds	r0, r6, #0
	bl	func_08037098
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080377C4
	adds	r1, r0, #0
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L0803746A
	adds	r0, r6, #0
	bl	sub_08031F44
.L0803746A:
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0DCC
	.size func_0803763C, .-func_0803763C

@ ============================================================
@ func_080376E4   stan 0x080376E4   ours 0x08037478 (rom 0x037478)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080376E4
	.type func_080376E4, %function
func_080376E4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #0xc
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0xc
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080376E4, .-func_080376E4

@ ============================================================
@ func_08037714   stan 0x08037714   ours 0x080374A8 (rom 0x0374A8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037714
	.type func_08037714, %function
func_08037714:
	push	{r4, r5, lr}
	mov	r5, r8
	push	{r5}
	sub	sp, #8
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r5, r1, #0
	ldrb	r0, [r1, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r0, #6
	cmp	r0, #9
	bhi	.L08037540
	ldrb	r2, [r1, #8]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	ldrb	r3, [r1, #9]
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
	adds	r3, r3, r1
	cmp	r3, #6
	bls	.L08037502
	adds	r0, r3, #0
	movs	r1, #7
	bl	__umodsi3
	adds	r3, r0, #0
.L08037502:
	movs	r0, #7
	ands	r3, r0
	cmp	r3, #1
	beq	.L08037540
	ldr	r0, [r5]
	cmp	r0, #0
	bne	.L08037540
	adds	r0, r4, #0
	adds	r0, #0x44
	ldrb	r1, [r0]
	lsls	r1, r1, #0x1e
	lsrs	r1, r1, #0x1e
	mov	r0, sp
	bl	func_080A1890
	adds	r0, r4, #0
	mov	r1, sp
	bl	sub_08031EB0
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_080377C4
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L0803754A
	adds	r0, r4, #0
	bl	sub_08031F44
	b	.L0803754A
.L08037540:
	adds	r0, r4, #0
	movs	r1, #0x8d
	lsls	r1, r1, #2
	bl	sub_0801FCCC
.L0803754A:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08037714, .-func_08037714

@ ============================================================
@ func_080377C4   stan 0x080377C4   ours 0x08037558 (rom 0x037558)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080377C4
	.type func_080377C4, %function
func_080377C4:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x080F0E04
	.size func_080377C4, .-func_080377C4

@ ============================================================
@ func_080377D4   stan 0x080377D4   ours 0x08037568 (rom 0x037568)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080377D4
	.type func_080377D4, %function
func_080377D4:
	push	{lr}
	cmp	r1, #1
	beq	.L08037572
	movs	r0, #0
	b	.L08037576
.L08037572:
	movs	r0, #0x80
	lsls	r0, r0, #8
.L08037576:
	pop	{r1}
	bx	r1
	.size func_080377D4, .-func_080377D4

@ ============================================================
@ func_080377E8   stan 0x080377E8   ours 0x0803757C (rom 0x03757C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080377E8
	.type func_080377E8, %function
func_080377E8:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldrb	r0, [r0, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	movs	r4, #0
	subs	r0, #6
	cmp	r0, #0xe
	bls	.L080375A0
	movs	r4, #1
.L080375A0:
	movs	r0, #0x34
	muls	r4, r0, r4
	ldr	r0, [pc, #0x74]
	adds	r4, r4, r0
	adds	r0, r4, #0
	movs	r1, #0xd
	bl	func_080AB82C
	lsls	r1, r0, #2
	adds	r4, r4, r1
	adds	r7, r0, #0
	movs	r5, #0x3c
	ldrb	r0, [r4, #2]
	muls	r0, r5, r0
	bl	func_080AB788
	ldrb	r1, [r4, #1]
	muls	r1, r5, r1
	adds	r5, r1, r0
	movs	r0, #4
	bl	func_080AB788
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L080375EE
	cmp	r1, #3
	beq	.L080375EE
	adds	r4, r6, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	bl	func_080AB7A4
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L080375EE
	adds	r0, r6, #0
	bl	sub_08031F2C
.L080375EE:
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080378FC
	adds	r1, r0, #0
	adds	r0, r6, #0
	bl	func_08037098
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080378EC
	adds	r1, r0, #0
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L08037614
	adds	r0, r6, #0
	bl	sub_08031F44
.L08037614:
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0E14
	.size func_080377E8, .-func_080377E8

@ ============================================================
@ func_0803788C   stan 0x0803788C   ours 0x08037620 (rom 0x037620)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803788C
	.type func_0803788C, %function
func_0803788C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r2, #0
	str	r2, [sp]
	movs	r1, #8
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803788C, .-func_0803788C

@ ============================================================
@ func_080378B8   stan 0x080378B8   ours 0x0803764C (rom 0x03764C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080378B8
	.type func_080378B8, %function
func_080378B8:
	push	{r4, lr}
	sub	sp, #8
	adds	r4, r0, #0
	mov	r0, sp
	bl	func_080A198C
	adds	r0, r4, #0
	mov	r1, sp
	bl	sub_08031EB0
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_080378EC
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08037676
	adds	r0, r4, #0
	bl	sub_08031F44
.L08037676:
	add	sp, #8
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080378B8, .-func_080378B8

@ ============================================================
@ func_080378EC   stan 0x080378EC   ours 0x08037680 (rom 0x037680)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080378EC
	.type func_080378EC, %function
func_080378EC:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x080F0E7C
	.size func_080378EC, .-func_080378EC

@ ============================================================
@ func_080378FC   stan 0x080378FC   ours 0x08037690 (rom 0x037690)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080378FC
	.type func_080378FC, %function
func_080378FC:
	push	{lr}
	cmp	r1, #0xc
	bhi	.L080376D8
	lsls	r0, r1, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080376A4
	.word	0x080376D8
	.word	0x080376DC
	.word	0x080376E2
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376E2
	.word	0x080376D8
.L080376D8:
	movs	r0, #0
	b	.L080376E6
	.word	0x02002080
	.word	0x2080E001
	.byte	0x40
	.byte	0x02
.L080376E6:
	pop	{r1}
	bx	r1
	.size func_080378FC, .-func_080378FC

@ ============================================================
@ func_08037958   stan 0x08037958   ours 0x080376EC (rom 0x0376EC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037958
	.type func_08037958, %function
func_08037958:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	ldr	r5, [pc, #0x74]
	adds	r0, r5, #0
	movs	r1, #3
	bl	func_080AB82C
	lsls	r4, r0, #2
	adds	r4, r4, r5
	adds	r7, r0, #0
	movs	r5, #0x3c
	ldrb	r0, [r4, #2]
	muls	r0, r5, r0
	bl	func_080AB788
	ldrb	r1, [r4, #1]
	muls	r1, r5, r1
	adds	r5, r1, r0
	movs	r0, #4
	bl	func_080AB788
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L08037738
	cmp	r1, #3
	beq	.L08037738
	adds	r4, r6, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	bl	func_080AB7A4
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L08037738
	adds	r0, r6, #0
	bl	sub_08031F2C
.L08037738:
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_08037A48
	adds	r1, r0, #0
	adds	r0, r6, #0
	bl	func_08037098
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_08037A38
	adds	r1, r0, #0
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L0803775E
	adds	r0, r6, #0
	bl	sub_08031F44
.L0803775E:
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0E98
	.size func_08037958, .-func_08037958

@ ============================================================
@ func_080379D8   stan 0x080379D8   ours 0x0803776C (rom 0x03776C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080379D8
	.type func_080379D8, %function
func_080379D8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r2, #0
	str	r2, [sp]
	movs	r1, #8
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080379D8, .-func_080379D8

@ ============================================================
@ func_08037A04   stan 0x08037A04   ours 0x08037798 (rom 0x037798)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037A04
	.type func_08037A04, %function
func_08037A04:
	push	{r4, lr}
	sub	sp, #8
	adds	r4, r0, #0
	mov	r0, sp
	bl	func_080A19EC
	adds	r0, r4, #0
	mov	r1, sp
	bl	sub_08031EB0
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_08037A38
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L080377C2
	adds	r0, r4, #0
	bl	sub_08031F44
.L080377C2:
	add	sp, #8
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08037A04, .-func_08037A04

@ ============================================================
@ func_08037A38   stan 0x08037A38   ours 0x080377CC (rom 0x0377CC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037A38
	.type func_08037A38, %function
func_08037A38:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x080F0EA4
	.size func_08037A38, .-func_08037A38

@ ============================================================
@ func_08037A48   stan 0x08037A48   ours 0x080377DC (rom 0x0377DC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037A48
	.type func_08037A48, %function
func_08037A48:
	push	{lr}
	cmp	r1, #1
	beq	.L080377E6
	movs	r0, #0
	b	.L080377EA
.L080377E6:
	movs	r0, #0x80
	lsls	r0, r0, #8
.L080377EA:
	pop	{r1}
	bx	r1
	.size func_08037A48, .-func_08037A48

@ ============================================================
@ func_08037A5C   stan 0x08037A5C   ours 0x080377F0 (rom 0x0377F0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037A5C
	.type func_08037A5C, %function
func_08037A5C:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0xc
	adds	r6, r0, #0
	mov	r8, r1
	adds	r4, r2, #0
	movs	r0, #0x48
	bl	sub_080005D4
	adds	r5, r0, #0
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r6, #0
	mov	r2, r8
	ldr	r3, [pc, #0x48]
	bl	func_08037008
	ldr	r0, [pc, #0x48]
	str	r0, [r5, #0x14]
	adds	r2, r5, #0
	adds	r2, #0x44
	movs	r0, #3
	ands	r4, r0
	ldrb	r1, [r2]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r4
	strb	r0, [r2]
	add	r2, sp, #4
	movs	r1, #0xb0
	lsls	r1, r1, #1
	movs	r3, #0xd8
	adds	r0, r2, #0
	strh	r1, [r0]
	strh	r3, [r2, #2]
	adds	r1, #0x38
	strh	r1, [r2, #4]
	movs	r0, #0xe8
	strh	r0, [r2, #6]
	adds	r0, r5, #0
	adds	r1, r2, #0
	bl	func_08037244
	adds	r0, r5, #0
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x0000071C
	.word	0x080E6724
	.size func_08037A5C, .-func_08037A5C

@ ============================================================
@ func_08037AD0   stan 0x08037AD0   ours 0x08037864 (rom 0x037864)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037AD0
	.type func_08037AD0, %function
func_08037AD0:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0xc
	adds	r6, r0, #0
	mov	r8, r1
	adds	r4, r2, #0
	movs	r0, #0x48
	bl	sub_080005D4
	adds	r5, r0, #0
	movs	r0, #0xb
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r6, #0
	mov	r2, r8
	movs	r3, #0xab
	lsls	r3, r3, #2
	bl	func_08037008
	ldr	r0, [pc, #0x48]
	str	r0, [r5, #0x14]
	adds	r2, r5, #0
	adds	r2, #0x44
	movs	r0, #3
	ands	r4, r0
	ldrb	r1, [r2]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r4
	strb	r0, [r2]
	add	r3, sp, #4
	movs	r1, #0xe6
	lsls	r1, r1, #2
	movs	r2, #0x90
	lsls	r2, r2, #1
	adds	r0, r3, #0
	strh	r1, [r0]
	strh	r2, [r3, #2]
	movs	r0, #0xa4
	lsls	r0, r0, #1
	adds	r1, r1, r0
	strh	r1, [r3, #4]
	adds	r2, #8
	strh	r2, [r3, #6]
	adds	r0, r5, #0
	adds	r1, r3, #0
	bl	func_08037244
	adds	r0, r5, #0
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E66E0
	.size func_08037AD0, .-func_08037AD0

@ ============================================================
@ func_08037B48   stan 0x08037B48   ours 0x080378DC (rom 0x0378DC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037B48
	.type func_08037B48, %function
func_08037B48:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r0, #0x44
	bl	sub_080005D4
	adds	r4, r0, #0
	movs	r0, #0xc
	str	r0, [sp]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	ldr	r3, [pc, #0x14]
	bl	func_08037008
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x00000379
	.word	0x080E669C
	.size func_08037B48, .-func_08037B48

@ ============================================================
@ func_08037B80   stan 0x08037B80   ours 0x08037914 (rom 0x037914)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037B80
	.type func_08037B80, %function
func_08037B80:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r0, #0x44
	bl	sub_080005D4
	adds	r4, r0, #0
	movs	r0, #0xa
	str	r0, [sp]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	ldr	r3, [pc, #0x14]
	bl	func_08037008
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x00000207
	.word	0x080E6658
	.word	0xB081B510
	.word	0x4B061C04
	.word	0x9000200A
	.word	0xF7FF1C20
	.word	0x4804FA1F
	.word	0x1C206160
	.word	0xBC10B001
	.word	0x4708BC02
	.word	0x00000207
	.word	0x080E6658
	.word	0xB081B510
	.word	0x4B061C04
	.word	0x9000200C
	.word	0xF7FF1C20
	.word	0x4804FA0B
	.word	0x1C206160
	.word	0xBC10B001
	.word	0x4708BC02
	.word	0x00000379
	.word	0x080E669C
	.word	0xB083B530
	.word	0x1C1C1C05
	.word	0x009B23AB
	.word	0x9000200B
	.word	0xF7FF1C28
	.word	0x4811F9F5
	.word	0x1C2A6168
	.word	0x20033244
	.word	0x78114004
	.word	0x42402004
	.word	0x43204008
	.word	0xAB017010
	.word	0x008921E6
	.word	0x00522290
	.word	0x80011C18
	.word	0x20A4805A
	.word	0x18090040
	.word	0x32088099
	.word	0x1C2880DA
	.word	0xF7FF1C19
	.word	0x1C28FAF5
	.word	0xBC30B003
	.word	0x4708BC02
	.word	0x080E66E0
	.word	0xB083B530
	.word	0x1C1C1C05
	.word	0x20004B12
	.word	0x1C289000
	.word	0xF9C6F7FF
	.word	0x61684810
	.word	0x32441C2A
	.word	0x40042003
	.word	0x20047811
	.word	0x40084240
	.word	0x70104320
	.word	0x21B0AA01
	.word	0x23D80049
	.word	0x80011C10
	.word	0x31388053
	.word	0x20E88091
	.word	0x1C2880D0
	.word	0xF7FF1C11
	.word	0x1C28FAC9
	.word	0xBC30B003
	.word	0x4708BC02
	.word	0x0000071C
	.word	0x080E6724
	.size func_08037B80, .-func_08037B80

@ ============================================================
@ func_08037CC4   stan 0x08037CC4   ours 0x08037A58 (rom 0x037A58)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037CC4
	.type func_08037CC4, %function
func_08037CC4:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	sub_0801FB0C
	ldr	r0, [pc, #8]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E6884
	.word	0x5ECA230A
	.word	0x5EC9230E
	.word	0x31018002
	.word	0x80828041
	.word	0x477080C1
	.size func_08037CC4, .-func_08037CC4

@ ============================================================
@ func_08037CF0   stan 0x08037CF0   ours 0x08037A84 (rom 0x037A84)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037CF0
	.type func_08037CF0, %function
func_08037CF0:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x54
	bl	sub_080005D4
	adds	r1, r4, #0
	bl	func_08037D08
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08037CF0, .-func_08037CF0

@ ============================================================
@ func_08037D08   stan 0x08037D08   ours 0x08037A9C (rom 0x037A9C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037D08
	.type func_08037D08, %function
func_08037D08:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r7, r0, #0
	adds	r4, r1, #0
	str	r4, [r7]
	ldr	r0, [pc, #0x54]
	str	r0, [r7, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r5, r0, #0
	ldr	r1, [r4]
	adds	r4, r7, #0
	adds	r4, #8
	adds	r0, r4, #0
	movs	r2, #2
	movs	r3, #0xa
	bl	func_080A4740
	ldr	r0, [pc, #0x38]
	str	r0, [r4, #0x24]
	adds	r6, r7, #0
	adds	r6, #0x30
	ldr	r4, [r5]
	mov	r0, sp
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	movs	r2, #0x7d
	bl	sub_080D30D0
	ldr	r0, [sp]
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	sub_080D30D0
	adds	r1, r7, #0
	adds	r1, #0x50
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r7, #0
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E68B8
	.word	0x080E546C
	.word	0x00004770
	.size func_08037D08, .-func_08037D08

@ ============================================================
@ func_08037D74   stan 0x08037D74   ours 0x08037B08 (rom 0x037B08)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037D74
	.type func_08037D74, %function
func_08037D74:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	adds	r4, r0, #0
	ldr	r3, [r4]
	movs	r0, #0xa
	ldrsh	r2, [r3, r0]
	movs	r5, #0xc
	ldrsh	r0, [r1, r5]
	subs	r2, r2, r0
	mov	r8, r2
	movs	r0, #0xe
	ldrsh	r2, [r3, r0]
	movs	r3, #0xe
	ldrsh	r0, [r1, r3]
	subs	r0, r2, r0
	mov	ip, r0
	ldr	r0, [r1]
	ldr	r3, [r1, #8]
	str	r0, [sp, #0x14]
	str	r3, [sp, #0x18]
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r7, r0, r2
	adds	r5, r4, #0
	adds	r5, #8
	adds	r6, r4, #0
	adds	r6, #0x30
	ldr	r2, [r4, #8]
	ldr	r1, [r4, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08037B74
	ldrh	r0, [r5, #0xc]
	adds	r1, r4, #0
	adds	r1, #0x18
	str	r7, [sp]
	str	r6, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	mov	r1, r8
	mov	r2, ip
	movs	r3, #0xaa
	ldr	r4, [pc, #8]
	bl	sub_080D30D4
	b	.L08037B76
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L08037B74:
	movs	r0, #0
.L08037B76:
	cmp	r0, #0
	beq	.L08037BA0
	adds	r4, r5, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L08037BA0
	ldr	r1, [sp, #0x14]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A480C
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A4944
	movs	r0, #0
	strb	r0, [r4]
.L08037BA0:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08037D74, .-func_08037D74

@ ============================================================
@ func_08037E18   stan 0x08037E18   ours 0x08037BAC (rom 0x037BAC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037E18
	.type func_08037E18, %function
func_08037E18:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	mov	r0, sp
	adds	r1, r6, #0
	bl	func_0800FFE0
	adds	r0, r4, #0
	adds	r1, r5, #0
	mov	r2, sp
	bl	sub_0801FB0C
	ldr	r0, [pc, #0xc]
	str	r0, [r4, #0x14]
	str	r6, [r4, #0x18]
	adds	r0, r4, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E683C
	.size func_08037E18, .-func_08037E18

@ ============================================================
@ func_08037E48   stan 0x08037E48   ours 0x08037BDC (rom 0x037BDC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037E48
	.type func_08037E48, %function
func_08037E48:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x40]
	str	r0, [r5, #0x14]
	ldr	r4, [r5, #0x18]
	mov	r0, sp
	adds	r1, r5, #0
	bl	sub_0801FC28
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_08010014
	ldr	r0, [pc, #0x30]
	str	r0, [r5, #0x14]
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	beq	.L08037C10
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08037C10:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L08037C1E
	adds	r0, r5, #0
	bl	sub_08000608
.L08037C1E:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E683C
	.word	0x080E5690
	.size func_08037E48, .-func_08037E48

@ ============================================================
@ func_08037E9C   stan 0x08037E9C   ours 0x08037C30 (rom 0x037C30)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037E9C
	.type func_08037E9C, %function
func_08037E9C:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x58
	bl	sub_080005D4
	adds	r1, r4, #0
	bl	func_08037EF0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08037E9C, .-func_08037E9C

@ ============================================================
@ func_08037EB4   stan 0x08037EB4   ours 0x08037C48 (rom 0x037C48)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037EB4
	.type func_08037EB4, %function
func_08037EB4:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #0x18]
	ldrb	r1, [r1]
	bl	func_0800FFF4
	ldr	r0, [r4, #0x10]
	cmp	r0, #0
	beq	.L08037C5E
	bl	func_08037F74
.L08037C5E:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08037EB4, .-func_08037EB4

@ ============================================================
@ func_08037ED0   stan 0x08037ED0   ours 0x08037C64 (rom 0x037C64)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037ED0
	.type func_08037ED0, %function
func_08037ED0:
	push	{r4, lr}
	movs	r3, #0xa
	ldrsh	r2, [r1, r3]
	movs	r4, #0xe
	ldrsh	r3, [r1, r4]
	subs	r1, r2, #7
	strh	r1, [r0]
	subs	r1, r3, #4
	strh	r1, [r0, #2]
	adds	r2, #7
	strh	r2, [r0, #4]
	adds	r3, #5
	strh	r3, [r0, #6]
	pop	{r4}
	pop	{r2}
	bx	r2
	.size func_08037ED0, .-func_08037ED0

@ ============================================================
@ func_08037EF0   stan 0x08037EF0   ours 0x08037C84 (rom 0x037C84)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037EF0
	.type func_08037EF0, %function
func_08037EF0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r7, r0, #0
	adds	r4, r1, #0
	str	r4, [r7]
	ldr	r0, [pc, #0x5c]
	str	r0, [r7, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r5, r0, #0
	ldr	r1, [r4]
	adds	r4, r7, #0
	adds	r4, #8
	adds	r0, r4, #0
	movs	r2, #2
	movs	r3, #8
	bl	func_080A4740
	ldr	r0, [pc, #0x40]
	str	r0, [r4, #0x24]
	adds	r6, r7, #0
	adds	r6, #0x30
	ldr	r4, [r5]
	mov	r0, sp
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	movs	r2, #0x35
	bl	sub_080D30D0
	ldr	r0, [sp]
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	sub_080D30D0
	adds	r1, r7, #0
	adds	r1, #0x50
	movs	r2, #0
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0x54
	strb	r2, [r0]
	adds	r0, r7, #0
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6870
	.word	0x080E546C
	.size func_08037EF0, .-func_08037EF0

@ ============================================================
@ func_08037F60   stan 0x08037F60   ours 0x08037CF4 (rom 0x037CF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037F60
	.type func_08037F60, %function
func_08037F60:
	push	{lr}
	adds	r1, r0, #0
	adds	r1, #0x54
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L08037D04
	subs	r0, #1
	strb	r0, [r1]
.L08037D04:
	pop	{r0}
	bx	r0
	.size func_08037F60, .-func_08037F60

@ ============================================================
@ func_08037F74   stan 0x08037F74   ours 0x08037D08 (rom 0x037D08)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037F74
	.type func_08037F74, %function
func_08037F74:
	adds	r0, #0x54
	movs	r1, #0xa
	strb	r1, [r0]
	bx	lr
	.size func_08037F74, .-func_08037F74

@ ============================================================
@ func_08037F7C   stan 0x08037F7C   ours 0x08037D10 (rom 0x037D10)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08037F7C
	.type func_08037F7C, %function
func_08037F7C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	adds	r4, r0, #0
	ldr	r3, [r4]
	movs	r0, #0xa
	ldrsh	r2, [r3, r0]
	movs	r5, #0xc
	ldrsh	r0, [r1, r5]
	subs	r2, r2, r0
	mov	r8, r2
	movs	r0, #0xe
	ldrsh	r3, [r3, r0]
	movs	r2, #0xe
	ldrsh	r0, [r1, r2]
	subs	r2, r3, r0
	ldr	r0, [r1]
	ldr	r1, [r1, #8]
	mov	ip, r1
	str	r0, [sp, #0x14]
	str	r1, [sp, #0x18]
	adds	r0, r4, #0
	adds	r0, #0x54
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08037D48
	subs	r2, #2
.L08037D48:
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r7, r0, r3
	adds	r5, r4, #0
	adds	r5, #8
	adds	r6, r4, #0
	adds	r6, #0x30
	ldr	r3, [r4, #8]
	ldr	r1, [r4, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08037D84
	ldrh	r0, [r5, #0xc]
	adds	r1, r4, #0
	adds	r1, #0x18
	str	r7, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	mov	r0, ip
	mov	r1, r8
	movs	r3, #0xaa
	ldr	r4, [pc, #4]
	bl	sub_080D30D4
	b	.L08037D86
	.word	0x030004DC
.L08037D84:
	movs	r0, #0
.L08037D86:
	cmp	r0, #0
	beq	.L08037DB0
	adds	r4, r5, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L08037DB0
	ldr	r1, [sp, #0x14]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A480C
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A4944
	movs	r0, #0
	strb	r0, [r4]
.L08037DB0:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08037F7C, .-func_08037F7C

@ ============================================================
@ func_08038028   stan 0x08038028   ours 0x08037DBC (rom 0x037DBC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038028
	.type func_08038028, %function
func_08038028:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r5, r1, #0
	adds	r4, r2, #0
	bl	sub_0801FB0C
	ldr	r0, [pc, #0x5c]
	str	r0, [r6, #0x14]
	str	r4, [r6, #0x18]
	movs	r0, #0
	str	r0, [r6, #0x1c]
	adds	r1, r6, #0
	adds	r1, #0x25
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	movs	r0, #0x31
	strh	r0, [r6, #0x28]
	ldr	r0, [r5]
	ldr	r2, [r0, #0x40]
	adds	r0, r5, #0
	movs	r1, #0x2b
	bl	sub_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08037E1C
	ldrh	r0, [r4, #4]
	ldrh	r1, [r6, #4]
	cmp	r0, r1
	bne	.L08037E1C
	adds	r0, r4, #0
	bl	func_08020460
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08037E1C
	ldr	r1, [r4, #8]
	ldr	r2, [r4, #0xc]
	ldrh	r3, [r4, #0x22]
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	str	r0, [sp]
	adds	r0, r6, #0
	bl	func_08038374
.L08037E1C:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E67F4
	.size func_08038028, .-func_08038028

@ ============================================================
@ func_08038098   stan 0x08038098   ours 0x08037E2C (rom 0x037E2C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038098
	.type func_08038098, %function
func_08038098:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x40]
	str	r0, [r5, #0x14]
	ldr	r4, [r5, #0x18]
	mov	r0, sp
	adds	r1, r5, #0
	bl	sub_0801FC28
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #6
	bl	memcpy
	ldr	r0, [pc, #0x2c]
	str	r0, [r5, #0x14]
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	beq	.L08037E62
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08037E62:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L08037E70
	adds	r0, r5, #0
	bl	sub_08000608
.L08037E70:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E67F4
	.word	0x080E5690
	.size func_08038098, .-func_08038098

@ ============================================================
@ func_080380EC   stan 0x080380EC   ours 0x08037E80 (rom 0x037E80)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080380EC
	.type func_080380EC, %function
func_080380EC:
	adds	r2, r0, #0
	adds	r2, #0x24
	strb	r1, [r2]
	movs	r1, #0xa8
	lsls	r1, r1, #0xd
	str	r1, [r0, #0x1c]
	movs	r1, #0xc0
	lsls	r1, r1, #0xa
	str	r1, [r0, #0x20]
	adds	r0, #0x25
	movs	r1, #1
	strb	r1, [r0]
	bx	lr
	movs	r0, r0
	adds	r0, #0x25
	ldrb	r0, [r0]
	bx	lr
	movs	r0, r0
	.size func_080380EC, .-func_080380EC

@ ============================================================
@ func_08038110   stan 0x08038110   ours 0x08037EA4 (rom 0x037EA4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038110
	.type func_08038110, %function
func_08038110:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x44
	adds	r6, r0, #0
	adds	r4, r6, #0
	adds	r4, #0x25
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08037EBA
	b	.L08038088
.L08037EBA:
	ldr	r7, [r6]
	ldrh	r2, [r6, #4]
	ldr	r1, [r7]
	mov	r0, sp
	ldr	r3, [r1, #0x34]
	adds	r1, r7, #0
	bl	sub_080D30D0
	mov	r8, sp
	ldr	r1, [r6, #0x20]
	ldr	r0, [pc, #0x64]
	adds	r1, r1, r0
	str	r1, [r6, #0x20]
	ldr	r0, [r6, #0x1c]
	adds	r0, r0, r1
	str	r0, [r6, #0x1c]
	cmp	r0, #0
	bgt	.L08037EE0
	b	.L08037FF0
.L08037EE0:
	ldr	r1, [r6, #0x14]
	add	r0, sp, #0x34
	ldr	r2, [r1, #0xc]
	adds	r1, r6, #0
	bl	sub_080D30CC
	ldr	r1, [sp, #0x34]
	ldr	r2, [sp, #0x38]
	str	r1, [sp, #0x3c]
	str	r2, [sp, #0x40]
	add	r5, sp, #0xc
	movs	r2, #0x20
	mov	r8, r2
	movs	r1, #0x21
	str	r1, [sp, #0xc]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	str	r0, [r5, #4]
	str	r0, [r5, #8]
	str	r1, [r5, #0xc]
	add	r1, sp, #0x1c
	mov	r0, sp
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r3, [sp, #0x3c]
	ldr	r4, [sp, #0x40]
	str	r3, [sp, #0x28]
	str	r4, [sp, #0x2c]
	mov	r4, r8
	str	r4, [r5, #0x24]
	ldr	r4, [r6, #8]
	ldr	r7, [r6, #0xc]
	adds	r0, r6, #0
	adds	r0, #0x24
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L08037F42
	cmp	r0, #1
	bgt	.L08037F38
	cmp	r0, #0
	beq	.L08037F68
	b	.L08037FE4
	.word	0xFFFFB85D
.L08037F38:
	cmp	r0, #2
	beq	.L08037FC4
	cmp	r0, #3
	beq	.L08037F98
	b	.L08037FE4
.L08037F42:
	ldr	r1, [sp, #0x10]
	ldr	r0, [sp, #0x30]
	cmn	r1, r0
	bge	.L08037F54
	adds	r0, r5, #0
	bl	func_080ABBC4
	ldr	r0, [sp, #0x10]
	b	.L08037F56
.L08037F54:
	adds	r0, r1, #0
.L08037F56:
	lsls	r1, r0, #0x10
	ldr	r0, [pc, #8]
	cmp	r1, r0
	bgt	.L08037F84
	ldr	r5, [pc, #4]
	adds	r7, r7, r5
	b	.L08037FE4
	.word	0xFFFE38E4
.L08037F68:
	ldr	r1, [sp, #0xc]
	ldr	r0, [sp, #0x30]
	cmp	r1, r0
	ble	.L08037F7A
	adds	r0, r5, #0
	bl	func_080ABBA0
	ldr	r0, [sp, #0xc]
	b	.L08037F7C
.L08037F7A:
	adds	r0, r1, #0
.L08037F7C:
	lsls	r1, r0, #0x10
	ldr	r0, [pc, #8]
	cmp	r1, r0
	bgt	.L08037F8C
.L08037F84:
	adds	r7, r7, r1
	b	.L08037FE4
	.word	0x0001C71B
.L08037F8C:
	ldr	r0, [pc, #4]
	adds	r7, r7, r0
	b	.L08037FE4
	.word	0xC71C0000
	.byte	0x01
	.byte	0x00
.L08037F98:
	ldr	r1, [sp, #0x18]
	ldr	r0, [sp, #0x30]
	cmp	r1, r0
	ble	.L08037FAA
	adds	r0, r5, #0
	bl	func_080ABC14
	ldr	r0, [sp, #0x18]
	b	.L08037FAC
.L08037FAA:
	adds	r0, r1, #0
.L08037FAC:
	lsls	r1, r0, #0x10
	ldr	r0, [pc, #0xc]
	cmp	r1, r0
	ble	.L08037FB6
	ldr	r1, [pc, #8]
.L08037FB6:
	adds	r4, r4, r1
	b	.L08037FE4
	.word	0xC71B0000
	.word	0xC71C0001
	.byte	0x01
	.byte	0x00
.L08037FC4:
	ldr	r1, [sp, #0x14]
	ldr	r0, [sp, #0x30]
	cmn	r1, r0
	bge	.L08037FD6
	adds	r0, r5, #0
	bl	func_080ABBEC
	ldr	r0, [sp, #0x14]
	b	.L08037FD8
.L08037FD6:
	adds	r0, r1, #0
.L08037FD8:
	lsls	r1, r0, #0x10
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	bgt	.L08037FB6
	ldr	r2, [pc, #8]
	adds	r4, r4, r2
.L08037FE4:
	str	r4, [r6, #8]
	str	r7, [r6, #0xc]
	b	.L08038088
	.word	0x38E40000
	.byte	0xFE
	.byte	0xFF
.L08037FF0:
	movs	r0, #0
	str	r0, [r6, #0x1c]
	strb	r0, [r4]
	add	r4, sp, #0xc
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	sub_0801FC28
	ldr	r0, [r6, #0x18]
	adds	r1, r4, #0
	movs	r2, #6
	bl	memcpy
	ldr	r0, [r6, #8]
	ldr	r1, [r6, #0xc]
	asrs	r0, r0, #0x13
	mov	ip, r0
	asrs	r3, r1, #0x13
	ldr	r1, [sp]
	mov	r5, r8
	ldrh	r0, [r5, #8]
	cmp	r1, #0
	beq	.L0803803C
	cmp	ip, r0
	bhi	.L0803803C
	ldrh	r2, [r5, #0xa]
	cmp	r3, r2
	bhi	.L0803803C
	ldr	r2, [sp, #4]
	muls	r0, r3, r0
	add	r0, ip
	cmp	r2, #0
	beq	.L08038036
	adds	r0, r2, r0
	ldrb	r0, [r0]
.L08038036:
	lsls	r0, r0, #2
	adds	r0, r1, r0
	b	.L0803803E
.L0803803C:
	movs	r0, #0
.L0803803E:
	cmp	r0, #0
	bne	.L08038056
	ldr	r0, [r7]
	movs	r3, #0x9e
	lsls	r3, r3, #1
	adds	r0, r0, r3
	ldr	r2, [r0]
	adds	r0, r7, #0
	movs	r1, #1
	bl	sub_080D30CC
	b	.L08038088
.L08038056:
	ldr	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L08038072
	ldr	r0, [r7]
	movs	r4, #0x9e
	lsls	r4, r4, #1
	adds	r0, r0, r4
	ldr	r2, [r0]
	adds	r0, r7, #0
	movs	r1, #0
	bl	sub_080D30CC
	b	.L08038088
.L08038072:
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x2b
	bl	sub_080D30CC
	cmp	r0, #0
	beq	.L08038088
	adds	r1, r4, #0
	bl	func_0802151C
.L08038088:
	add	sp, #0x44
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08038110, .-func_08038110

@ ============================================================
@ func_08038300   stan 0x08038300   ours 0x08038094 (rom 0x038094)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038300
	.type func_08038300, %function
func_08038300:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r2, [r4, #0x10]
	cmp	r2, #0
	beq	.L080380A8
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	sub_080D30C8
.L080380A8:
	adds	r0, r4, #0
	bl	func_08038110
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08038300, .-func_08038300

@ ============================================================
@ func_08038320   stan 0x08038320   ours 0x080380B4 (rom 0x0380B4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038320
	.type func_08038320, %function
func_08038320:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	sub_0801FBF4
	adds	r0, r4, #0
	bl	func_08038110
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08038320, .-func_08038320

@ ============================================================
@ func_08038334   stan 0x08038334   ours 0x080380C8 (rom 0x0380C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038334
	.type func_08038334, %function
func_08038334:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x48
	bl	sub_080005D4
	adds	r1, r4, #0
	bl	func_0803853C
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08038334, .-func_08038334

@ ============================================================
@ func_0803834C   stan 0x0803834C   ours 0x080380E0 (rom 0x0380E0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803834C
	.type func_0803834C, %function
func_0803834C:
	push	{r4, lr}
	movs	r3, #0xa
	ldrsh	r2, [r1, r3]
	movs	r4, #0xe
	ldrsh	r3, [r1, r4]
	subs	r1, r2, #4
	strh	r1, [r0]
	subs	r1, r3, #4
	strh	r1, [r0, #2]
	adds	r2, #4
	strh	r2, [r0, #4]
	adds	r3, #4
	strh	r3, [r0, #6]
	pop	{r4}
	pop	{r2}
	bx	r2
	.word	0x5E40211E
	.word	0x00004770
	.size func_0803834C, .-func_0803834C

@ ============================================================
@ func_08038374   stan 0x08038374   ours 0x08038108 (rom 0x038108)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038374
	.type func_08038374, %function
func_08038374:
	push	{r4, r5, r6, lr}
	ldr	r5, [sp, #0x10]
	movs	r4, #0x26
	adds	r4, r4, r0
	mov	ip, r4
	movs	r4, #1
	mov	r6, ip
	strb	r4, [r6]
	str	r1, [r0, #8]
	str	r2, [r0, #0xc]
	adds	r1, r3, #0
	adds	r2, r5, #0
	bl	func_08038398
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08038374, .-func_08038374

@ ============================================================
@ func_08038398   stan 0x08038398   ours 0x0803812C (rom 0x03812C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038398
	.type func_08038398, %function
func_08038398:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	movs	r3, #0x15
	ldr	r4, [pc, #0x14]
	adds	r0, r1, r4
	cmp	r0, #0x3d
	bls	.L0803813C
	b	.L0803825E
.L0803813C:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0xFFFFFCC8
	.word	0x08038150
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x08038248
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803824C
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x08038250
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x08038254
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x08038258
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825C
	.word	0xE0082319
	.word	0xE006231D
	.word	0xE0042321
	.word	0xE0022325
	.word	0xE0002329
	.byte	0x2D
	.byte	0x23
.L0803825E:
	adds	r1, r3, r2
	adds	r6, r1, #0
	ldrh	r0, [r5, #0x28]
	cmp	r1, r0
	beq	.L0803828A
	ldr	r4, [r5, #0x10]
	cmp	r4, #0
	beq	.L08038288
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E860
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
.L08038288:
	strh	r6, [r5, #0x28]
.L0803828A:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08038398, .-func_08038398

@ ============================================================
@ func_080384FC   stan 0x080384FC   ours 0x08038290 (rom 0x038290)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080384FC
	.type func_080384FC, %function
func_080384FC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	ldrh	r0, [r5, #0x28]
	cmp	r0, #0x31
	beq	.L080382C0
	ldr	r4, [r5, #0x10]
	cmp	r4, #0
	beq	.L080382BC
	adds	r0, r4, #0
	adds	r0, #0x30
	movs	r1, #0x31
	bl	func_0805E860
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
.L080382BC:
	movs	r0, #0x31
	strh	r0, [r5, #0x28]
.L080382C0:
	adds	r1, r5, #0
	adds	r1, #0x26
	movs	r0, #0
	strb	r0, [r1]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080384FC, .-func_080384FC

@ ============================================================
@ func_0803853C   stan 0x0803853C   ours 0x080382D0 (rom 0x0382D0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803853C
	.type func_0803853C, %function
func_0803853C:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r4, r1, #0
	str	r4, [r6]
	ldr	r0, [pc, #0x34]
	str	r0, [r6, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	ldr	r3, [r4]
	adds	r0, r6, #0
	adds	r0, #8
	ldrh	r2, [r4, #0x28]
	movs	r4, #2
	str	r4, [sp]
	movs	r4, #7
	str	r4, [sp, #4]
	add	r5, sp, #8
	movs	r4, #0
	strb	r4, [r5]
	bl	func_080A4A00
	adds	r0, r6, #0
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6828
	.size func_0803853C, .-func_0803853C

@ ============================================================
@ func_08038580   stan 0x08038580   ours 0x08038314 (rom 0x038314)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038580
	.type func_08038580, %function
func_08038580:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08038338
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E8F0
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L0803833C
	adds	r1, r4, #0
	adds	r1, #0x44
	movs	r0, #1
	b	.L0803833A
.L08038338:
	movs	r0, #0
.L0803833A:
	strb	r0, [r1]
.L0803833C:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08038580, .-func_08038580

@ ============================================================
@ func_080385B0   stan 0x080385B0   ours 0x08038344 (rom 0x038344)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080385B0
	.type func_080385B0, %function
func_080385B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	adds	r5, r0, #0
	mov	sl, r1
	ldr	r0, [r5]
	mov	sb, r0
	movs	r1, #0xa
	ldrsh	r6, [r0, r1]
	mov	r2, sl
	movs	r3, #0xc
	ldrsh	r0, [r2, r3]
	subs	r0, r6, r0
	str	r0, [sp, #0x3c]
	mov	r0, sb
	movs	r1, #0xe
	ldrsh	r4, [r0, r1]
	movs	r3, #0xe
	ldrsh	r0, [r2, r3]
	subs	r0, r4, r0
	str	r0, [sp, #0x40]
	mov	r0, sb
	adds	r0, #0x26
	ldrb	r0, [r0]
	str	r0, [sp, #0x44]
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r4
	mov	r8, r0
	ldr	r0, [sp, #0x44]
	cmp	r0, #0
	beq	.L08038390
	movs	r1, #1
	rsbs	r1, r1, #0
	add	r8, r1
.L08038390:
	add	r0, sp, #0x34
	mov	r2, sl
	ldr	r1, [r2]
	ldr	r2, [r2, #8]
	str	r1, [sp, #0x34]
	str	r2, [r0, #4]
	ldr	r3, [sp, #0x40]
	str	r3, [sp, #0x48]
	movs	r7, #2
	ldr	r0, [sp, #0x44]
	cmp	r0, #0
	bne	.L080383DA
	mov	r0, sb
	bl	sub_08038100
	ldr	r1, [sp, #0x40]
	subs	r1, r1, r0
	str	r1, [sp, #0x48]
	cmp	r0, #0xf
	ble	.L080383DA
	mov	r2, sb
	ldrh	r0, [r2, #4]
	cmp	r0, #8
	bgt	.L080383D8
	cmp	r0, #2
	bne	.L080383DA
	ldr	r3, [pc, #0x78]
	adds	r1, r6, r3
	ldr	r0, [pc, #0x78]
	cmp	r1, r0
	bhi	.L080383DA
	cmp	r4, #0xaf
	ble	.L080383DA
	subs	r0, #0x60
	cmp	r4, r0
	bgt	.L080383DA
.L080383D8:
	movs	r7, #1
.L080383DA:
	adds	r6, r5, #0
	adds	r6, #8
	mov	r0, sp
	adds	r0, #0x34
	str	r0, [sp, #0x4c]
	adds	r0, r7, #0
	lsls	r4, r0, #2
	orrs	r4, r0
	lsls	r1, r0, #4
	orrs	r4, r1
	lsls	r0, r0, #6
	orrs	r4, r0
	ldr	r1, [r5, #0x30]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0x3c]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0x34]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r7, sp, #0x14
	ldr	r1, [sp, #0x4c]
	ldr	r3, [r1, #4]
	ldr	r2, [r5, #8]
	ldr	r1, [r5, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803844C
	ldrh	r0, [r6, #0xc]
	adds	r1, r5, #0
	adds	r1, #0x18
	mov	r5, r8
	str	r5, [sp]
	adds	r5, r7, #0
	str	r5, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	ldr	r1, [sp, #0x3c]
	ldr	r2, [sp, #0x48]
	adds	r3, r4, #0
	ldr	r4, [pc, #0x10]
	bl	sub_080D30D4
	b	.L0803844E
	.word	0xFEF00000
	.word	0x02AFFFFF
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L0803844C:
	movs	r0, #0
.L0803844E:
	cmp	r0, #0
	beq	.L080384A2
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r5, r0, #0
	cmp	r1, #0
	beq	.L080384A2
	ldr	r0, [sp, #0x4c]
	ldr	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A480C
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08038484
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A4944
	b	.L0803849E
.L08038484:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L0803849E
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A4944
	movs	r0, #1
	strb	r0, [r4]
.L0803849E:
	movs	r0, #0
	strb	r0, [r5]
.L080384A2:
	ldr	r1, [sp, #0x44]
	cmp	r1, #0
	bne	.L080384C4
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x58]
	bl	sub_080D30C8
	mov	r3, sl
	ldr	r1, [r3, #8]
	ldr	r5, [sp, #0x44]
	str	r5, [sp]
	ldr	r2, [sp, #0x3c]
	ldr	r3, [sp, #0x40]
	bl	func_0803AE58
.L080384C4:
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080385B0, .-func_080385B0

@ ============================================================
@ func_08038740   stan 0x08038740   ours 0x080384D4 (rom 0x0384D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038740
	.type func_08038740, %function
func_08038740:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r8, r2
	mov	r2, sp
	movs	r5, #8
	ldrh	r3, [r2]
	ldr	r4, [pc, #0x44]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r5
	strh	r0, [r2]
	ldrb	r5, [r2, #1]
	movs	r3, #3
	adds	r0, r3, #0
	ands	r0, r5
	strb	r0, [r2, #1]
	ldrh	r5, [r2, #2]
	adds	r0, r4, #0
	ands	r0, r5
	strh	r0, [r2, #2]
	ldrb	r0, [r2, #3]
	ands	r3, r0
	strb	r3, [r2, #3]
	ldrh	r0, [r2, #4]
	ands	r4, r0
	strh	r4, [r2, #4]
	adds	r0, r6, #0
	bl	sub_0801FB0C
	ldr	r0, [pc, #0x18]
	str	r0, [r6, #0x14]
	mov	r0, r8
	str	r0, [r6, #0x18]
	adds	r0, r6, #0
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x080E67C0
	.size func_08038740, .-func_08038740

@ ============================================================
@ func_080387A0   stan 0x080387A0   ours 0x08038534 (rom 0x038534)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080387A0
	.type func_080387A0, %function
func_080387A0:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x18
	bl	sub_080005D4
	adds	r1, r4, #0
	bl	func_08038820
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080387A0, .-func_080387A0

@ ============================================================
@ func_080387B8   stan 0x080387B8   ours 0x0803854C (rom 0x03854C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080387B8
	.type func_080387B8, %function
func_080387B8:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L08038558
	bl	func_08038DF0
.L08038558:
	pop	{r0}
	bx	r0
	.size func_080387B8, .-func_080387B8

@ ============================================================
@ func_080387C8   stan 0x080387C8   ours 0x0803855C (rom 0x03855C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080387C8
	.type func_080387C8, %function
func_080387C8:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L08038568
	bl	func_08038E90
.L08038568:
	pop	{r0}
	bx	r0
	.size func_080387C8, .-func_080387C8

@ ============================================================
@ func_080387D8   stan 0x080387D8   ours 0x0803856C (rom 0x03856C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080387D8
	.type func_080387D8, %function
func_080387D8:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	bne	.L08038578
	movs	r0, #1
	b	.L0803857C
.L08038578:
	bl	func_08038EA0
.L0803857C:
	pop	{r1}
	bx	r1
	.size func_080387D8, .-func_080387D8

@ ============================================================
@ func_080387EC   stan 0x080387EC   ours 0x08038580 (rom 0x038580)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080387EC
	.type func_080387EC, %function
func_080387EC:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L0803858C
	bl	func_08038EB8
.L0803858C:
	pop	{r0}
	bx	r0
	.size func_080387EC, .-func_080387EC

@ ============================================================
@ func_080387FC   stan 0x080387FC   ours 0x08038590 (rom 0x038590)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080387FC
	.type func_080387FC, %function
func_080387FC:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L0803859C
	bl	func_08038EE0
.L0803859C:
	pop	{r0}
	bx	r0
	.size func_080387FC, .-func_080387FC

@ ============================================================
@ func_0803880C   stan 0x0803880C   ours 0x080385A0 (rom 0x0385A0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803880C
	.type func_0803880C, %function
func_0803880C:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	bne	.L080385AC
	movs	r0, #0
	b	.L080385B0
.L080385AC:
	bl	func_080390D0
.L080385B0:
	pop	{r1}
	bx	r1
	.size func_0803880C, .-func_0803880C

@ ============================================================
@ func_08038820   stan 0x08038820   ours 0x080385B4 (rom 0x0385B4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038820
	.type func_08038820, %function
func_08038820:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r7, r0, #0
	mov	sb, r1
	str	r1, [r7]
	ldr	r0, [pc, #0x68]
	str	r0, [r7, #4]
	ldr	r0, [r1, #0x18]
	adds	r0, #0x54
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	mov	sl, r0
	cmp	r0, #1
	bne	.L08038638
	movs	r0, #0x4c
	bl	sub_080005D4
	adds	r6, r0, #0
	mov	r0, sb
	ldr	r4, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x74]
	adds	r0, r4, #0
	bl	sub_080D30C8
	adds	r5, r0, #0
	adds	r0, r6, #0
	adds	r1, r4, #0
	movs	r2, #6
	movs	r3, #0x1b
	bl	func_080A4740
	ldr	r0, [pc, #0x34]
	str	r0, [r6, #0x24]
	movs	r1, #0x28
	adds	r1, r1, r6
	mov	r8, r1
	ldr	r4, [r5]
	mov	r0, sp
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	movs	r2, #0
	bl	sub_080D30D0
	ldr	r0, [sp]
	ldrh	r2, [r0]
	mov	r0, r8
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r0, #0x48
	mov	r5, sl
	strb	r5, [r0]
	b	.L0803863A
	.word	0x67AC0000
	.word	0x546C080E
	.byte	0x0E
	.byte	0x08
.L08038638:
	movs	r6, #0
.L0803863A:
	str	r6, [r7, #8]
	movs	r0, #0
	str	r0, [r7, #0xc]
	str	r0, [r7, #0x10]
	adds	r4, r7, #0
	adds	r4, #0x14
	str	r0, [r7, #0x14]
	movs	r0, #0xca
	lsls	r0, r0, #1
	bl	sub_080005D4
	adds	r3, r0, #0
	ldr	r0, [r7]
	ldr	r1, [r0]
	movs	r2, #0
	mov	r5, sb
	ldr	r0, [r5, #0x18]
	adds	r0, #0x5d
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803866A
	movs	r2, #1
.L0803866A:
	adds	r0, r3, #0
	bl	func_080DCB7C
	mov	sb, r4
	mov	r8, r0
	ldr	r6, [r7, #0x14]
	cmp	r8, r6
	beq	.L080386A4
	cmp	r6, #0
	beq	.L080386A4
	ldr	r1, [r6]
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r5, r6, r0
	adds	r4, r6, #4
	cmp	r4, r5
	beq	.L0803869E
.L08038690:
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A47B4
	adds	r4, #0x50
	cmp	r4, r5
	bne	.L08038690
.L0803869E:
	adds	r0, r6, #0
	bl	sub_08000608
.L080386A4:
	mov	r0, r8
	mov	r1, sb
	str	r0, [r1]
	adds	r0, r7, #0
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08038820, .-func_08038820

@ ============================================================
@ func_08038928   stan 0x08038928   ours 0x080386BC (rom 0x0386BC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038928
	.type func_08038928, %function
func_08038928:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	mov	r8, r0
	ldr	r0, [r0, #0x14]
	cmp	r0, #0
	beq	.L0803871E
	adds	r6, r0, #0
	movs	r7, #0
	ldr	r0, [r6]
	cmp	r7, r0
	bhs	.L0803871E
	adds	r4, r6, #0
	adds	r4, #0x40
	adds	r5, r6, #0
	adds	r5, #0x2c
.L080386E0:
	ldrb	r0, [r4, #3]
	cmp	r0, #0
	bne	.L080386F8
	adds	r0, r5, #0
	bl	func_0805E8F0
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080386FC
	movs	r0, #1
	strb	r0, [r4]
	b	.L080386FC
.L080386F8:
	movs	r0, #0
	strb	r0, [r4, #3]
.L080386FC:
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	subs	r1, r1, r0
	str	r1, [r4, #4]
	ldrb	r0, [r4, #0x10]
	lsls	r0, r0, #0x10
	cmn	r1, r0
	bge	.L08038712
	movs	r0, #0xf0
	lsls	r0, r0, #0x11
	str	r0, [r4, #4]
.L08038712:
	adds	r4, #0x50
	adds	r5, #0x50
	adds	r7, #1
	ldr	r0, [r6]
	cmp	r7, r0
	blo	.L080386E0
.L0803871E:
	mov	r0, r8
	ldr	r1, [r0, #0xc]
	cmp	r1, #0
	beq	.L08038746
	adds	r3, r1, #0
	adds	r3, #0x50
	ldrb	r0, [r3]
	cmp	r0, #0
	beq	.L08038746
	ldr	r0, [r1, #0x4c]
	ldr	r2, [pc, #0x54]
	adds	r0, r0, r2
	str	r0, [r1, #0x4c]
	movs	r2, #0xa8
	lsls	r2, r2, #0x10
	cmp	r0, r2
	bgt	.L08038746
	str	r2, [r1, #0x4c]
	movs	r0, #0
	strb	r0, [r3]
.L08038746:
	mov	r1, r8
	ldr	r0, [r1, #0x10]
	cmp	r0, #0
	beq	.L080387F4
	movs	r2, #0
	movs	r7, #0
	movs	r1, #0xa2
	lsls	r1, r1, #1
	adds	r5, r0, r1
	adds	r4, r0, #0
	adds	r4, #0x2c
	adds	r6, r0, #0
	adds	r6, #0x43
.L08038760:
	ldrb	r1, [r5]
	cmp	r1, #0
	bne	.L0803879C
	ldrb	r0, [r4, #0x17]
	cmp	r0, #0
	bne	.L0803878C
	adds	r0, r4, #0
	str	r2, [sp]
	bl	func_0805E8F0
	adds	r1, r0, #0
	lsls	r0, r1, #0x1e
	ldr	r2, [sp]
	cmp	r0, #0
	bge	.L08038782
	movs	r0, #1
	strb	r0, [r4, #0x14]
.L08038782:
	adds	r0, r1, #0
	b	.L08038790
	.word	0x80000000
	.byte	0xFF
	.byte	0xFF
.L0803878C:
	strb	r1, [r6]
	movs	r0, #2
.L08038790:
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0803879E
	movs	r0, #1
	strb	r0, [r5]
	b	.L0803879E
.L0803879C:
	adds	r2, #1
.L0803879E:
	adds	r5, #1
	adds	r4, #0x40
	adds	r6, #0x40
	adds	r7, #1
	cmp	r7, #4
	bls	.L08038760
	movs	r0, #0
	cmp	r2, #5
	bne	.L080387B2
	movs	r0, #1
.L080387B2:
	cmp	r0, #0
	beq	.L080387F4
	mov	r7, r8
	adds	r7, #0x10
	movs	r2, #0
	mov	sb, r2
	mov	r0, r8
	ldr	r6, [r0, #0x10]
	cmp	sb, r6
	beq	.L080387F0
	cmp	r6, #0
	beq	.L080387F0
	ldr	r0, [r6]
	lsls	r0, r0, #6
	adds	r0, #4
	adds	r5, r6, r0
	adds	r4, r6, #4
	cmp	r4, r5
	beq	.L080387EA
.L080387D8:
	ldr	r0, [r4, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_080D30CC
	adds	r4, #0x40
	cmp	r4, r5
	bne	.L080387D8
.L080387EA:
	adds	r0, r6, #0
	bl	sub_08000608
.L080387F0:
	mov	r1, sb
	str	r1, [r7]
.L080387F4:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08038928, .-func_08038928

@ ============================================================
@ func_08038A70   stan 0x08038A70   ours 0x08038804 (rom 0x038804)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038A70
	.type func_08038A70, %function
func_08038A70:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x8c
	str	r0, [sp, #0x5c]
	movs	r2, #0xc
	ldrsh	r0, [r1, r2]
	str	r0, [sp, #0x60]
	movs	r2, #0xe
	ldrsh	r0, [r1, r2]
	str	r0, [sp, #0x64]
	ldr	r0, [r1]
	ldr	r1, [r1, #8]
	str	r0, [sp, #0x34]
	str	r1, [sp, #0x38]
	ldr	r1, [sp, #0x5c]
	ldr	r0, [r1, #0x14]
	cmp	r0, #0
	bne	.L08038830
	b	.L08038936
.L08038830:
	str	r0, [sp, #0x68]
	ldr	r0, [sp, #0x34]
	ldr	r1, [sp, #0x38]
	str	r0, [sp, #0x6c]
	str	r1, [sp, #0x70]
	movs	r1, #0
	str	r1, [sp, #0x74]
	ldr	r2, [sp, #0x68]
	ldr	r0, [r2]
	cmp	r1, r0
	bhs	.L08038936
	adds	r5, r2, #0
	adds	r5, #0x40
	adds	r2, #0x14
	str	r2, [sp, #0x88]
	ldr	r6, [sp, #0x68]
	adds	r6, #4
.L08038852:
	ldr	r0, [sp, #0x6c]
	ldr	r1, [sp, #0x70]
	str	r0, [sp, #0x3c]
	str	r1, [sp, #0x40]
	ldrb	r0, [r5, #0x11]
	cmp	r0, #0
	beq	.L0803891A
	movs	r1, #6
	ldrsh	r0, [r5, r1]
	ldr	r2, [sp, #0x60]
	subs	r2, r0, r2
	mov	sb, r2
	movs	r1, #8
	ldrsh	r0, [r5, r1]
	ldr	r2, [sp, #0x64]
	subs	r4, r0, r2
	ldr	r0, [pc, #0x50]
	mov	sl, r0
	add	r1, sp, #0x3c
	mov	r8, r1
	ldr	r1, [r6, #0x28]
	ldr	r3, [r1]
	ldrh	r2, [r6, #0x34]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x2c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r7, sp, #0x14
	mov	r2, r8
	ldr	r3, [r2, #4]
	ldr	r2, [r6]
	ldr	r1, [r6, #8]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080388CC
	ldrh	r0, [r6, #0xc]
	mov	r1, sl
	str	r1, [sp]
	adds	r1, r7, #0
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	ldr	r2, [sp, #0x88]
	str	r2, [sp, #0x10]
	adds	r0, r3, #0
	mov	r1, sb
	adds	r2, r4, #0
	movs	r3, #0xff
	ldr	r4, [pc, #8]
	bl	sub_080D30D4
	b	.L080388CE
	.word	0x00007FFF
	.word	0x030004DC
.L080388CC:
	movs	r0, #0
.L080388CE:
	cmp	r0, #0
	beq	.L08038916
	ldrb	r0, [r5]
	adds	r4, r5, #0
	cmp	r0, #0
	beq	.L08038916
	mov	r0, r8
	ldr	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A480C
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	beq	.L080388FC
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A4944
	b	.L08038912
.L080388FC:
	ldrb	r0, [r5, #2]
	cmp	r0, #0
	bne	.L08038912
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A4944
	movs	r0, #1
	strb	r0, [r5, #2]
.L08038912:
	movs	r0, #0
	strb	r0, [r4]
.L08038916:
	movs	r0, #0
	b	.L0803891C
.L0803891A:
	movs	r0, #1
.L0803891C:
	strb	r0, [r5, #0x11]
	adds	r5, #0x50
	ldr	r1, [sp, #0x88]
	adds	r1, #0x50
	str	r1, [sp, #0x88]
	adds	r6, #0x50
	ldr	r2, [sp, #0x74]
	adds	r2, #1
	str	r2, [sp, #0x74]
	ldr	r1, [sp, #0x68]
	ldr	r0, [r1]
	cmp	r2, r0
	blo	.L08038852
.L08038936:
	ldr	r2, [sp, #0x5c]
	ldr	r0, [r2, #8]
	cmp	r0, #0
	beq	.L080389C4
	adds	r5, r0, #0
	ldr	r0, [sp, #0x34]
	ldr	r1, [sp, #0x38]
	str	r0, [sp, #0x44]
	str	r1, [sp, #0x48]
	movs	r0, #0x96
	lsls	r0, r0, #1
	ldr	r1, [sp, #0x60]
	subs	r1, r0, r1
	mov	sb, r1
	movs	r0, #0x64
	ldr	r2, [sp, #0x64]
	subs	r2, r0, r2
	mov	r8, r2
	add	r7, sp, #0x44
	adds	r6, r5, #0
	adds	r6, #0x28
	ldr	r4, [r7, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08038998
	ldrh	r1, [r5, #0xc]
	adds	r2, r5, #0
	adds	r2, #0x10
	movs	r0, #0x80
	lsls	r0, r0, #8
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r1, [sp, #0xc]
	str	r2, [sp, #0x10]
	adds	r0, r4, #0
	mov	r1, sb
	mov	r2, r8
	movs	r3, #0xff
	ldr	r4, [pc, #4]
	bl	sub_080D30D4
	b	.L0803899A
	.word	0x030004DC
.L08038998:
	movs	r0, #0
.L0803899A:
	cmp	r0, #0
	beq	.L080389C4
	adds	r4, r5, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L080389C4
	ldr	r1, [r7]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A480C
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A4944
	movs	r0, #0
	strb	r0, [r4]
.L080389C4:
	ldr	r1, [sp, #0x5c]
	ldr	r0, [r1, #0xc]
	cmp	r0, #0
	beq	.L08038A5C
	adds	r5, r0, #0
	ldr	r0, [sp, #0x34]
	ldr	r1, [sp, #0x38]
	str	r0, [sp, #0x4c]
	str	r1, [sp, #0x50]
	adds	r0, r5, #0
	adds	r0, #0x51
	ldrb	r0, [r0]
	lsls	r0, r0, #3
	ldr	r1, [sp, #0x60]
	subs	r1, #0xf0
	subs	r0, r0, r1
	mov	sb, r0
	ldr	r0, [r5, #0x4c]
	asrs	r0, r0, #0x10
	ldr	r2, [sp, #0x64]
	subs	r2, r0, r2
	mov	r8, r2
	add	r7, sp, #0x4c
	adds	r6, r5, #0
	adds	r6, #0x28
	ldr	r4, [r7, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08038A30
	ldrh	r1, [r5, #0xc]
	adds	r2, r5, #0
	adds	r2, #0x10
	movs	r0, #0x80
	lsls	r0, r0, #8
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r1, [sp, #0xc]
	str	r2, [sp, #0x10]
	adds	r0, r4, #0
	mov	r1, sb
	mov	r2, r8
	movs	r3, #0xff
	ldr	r4, [pc, #8]
	bl	sub_080D30D4
	b	.L08038A32
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L08038A30:
	movs	r0, #0
.L08038A32:
	cmp	r0, #0
	beq	.L08038A5C
	adds	r4, r5, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L08038A5C
	ldr	r1, [r7]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A480C
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #0
	bl	func_080A4944
	movs	r0, #0
	strb	r0, [r4]
.L08038A5C:
	ldr	r1, [sp, #0x5c]
	ldr	r0, [r1, #0x10]
	cmp	r0, #0
	bne	.L08038A66
	b	.L08038B74
.L08038A66:
	str	r0, [sp, #0x78]
	ldr	r0, [sp, #0x34]
	ldr	r1, [sp, #0x38]
	str	r0, [sp, #0x54]
	str	r1, [sp, #0x58]
	movs	r2, #0
	str	r2, [sp, #0x7c]
	ldr	r0, [sp, #0x78]
	adds	r0, #0x14
	str	r0, [sp, #0x80]
	ldr	r1, [pc, #0x80]
	str	r1, [sp, #0x84]
	ldr	r5, [sp, #0x78]
	adds	r5, #4
.L08038A82:
	ldr	r2, [sp, #0x78]
	movs	r1, #0xa2
	lsls	r1, r1, #1
	adds	r0, r2, r1
	ldr	r2, [sp, #0x7c]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08038B5C
	ldr	r1, [sp, #0x84]
	ldrh	r0, [r1]
	ldr	r2, [sp, #0x60]
	subs	r2, r0, r2
	mov	sb, r2
	ldrh	r0, [r1, #2]
	ldr	r1, [sp, #0x64]
	subs	r4, r0, r1
	adds	r6, r5, #0
	movs	r2, #0x80
	lsls	r2, r2, #8
	mov	sl, r2
	add	r0, sp, #0x54
	mov	r8, r0
	ldr	r1, [r5, #0x28]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0x34]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0x2c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r7, sp, #0x14
	mov	r1, r8
	ldr	r3, [r1, #4]
	ldr	r2, [r5]
	ldr	r1, [r5, #8]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08038B04
	ldrh	r0, [r5, #0xc]
	mov	r1, sl
	str	r1, [sp]
	adds	r1, r7, #0
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	ldr	r2, [sp, #0x80]
	str	r2, [sp, #0x10]
	adds	r0, r3, #0
	mov	r1, sb
	adds	r2, r4, #0
	movs	r3, #0xff
	ldr	r4, [pc, #0xc]
	bl	sub_080D30D4
	b	.L08038B06
	.word	0x0EBE0000
	.word	0x04DC080F
	.byte	0x00
	.byte	0x03
.L08038B04:
	movs	r0, #0
.L08038B06:
	cmp	r0, #0
	beq	.L08038B5C
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	mov	sb, r0
	cmp	r1, #0
	beq	.L08038B5C
	mov	r0, r8
	ldr	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A480C
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08038B3C
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A4944
	b	.L08038B56
.L08038B3C:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08038B56
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A4944
	movs	r0, #1
	strb	r0, [r4]
.L08038B56:
	movs	r0, #0
	mov	r1, sb
	strb	r0, [r1]
.L08038B5C:
	ldr	r2, [sp, #0x80]
	adds	r2, #0x40
	str	r2, [sp, #0x80]
	ldr	r0, [sp, #0x84]
	adds	r0, #4
	str	r0, [sp, #0x84]
	adds	r5, #0x40
	ldr	r1, [sp, #0x7c]
	adds	r1, #1
	str	r1, [sp, #0x7c]
	cmp	r1, #4
	bls	.L08038A82
.L08038B74:
	add	sp, #0x8c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08038A70, .-func_08038A70

@ ============================================================
@ func_08038DF0   stan 0x08038DF0   ours 0x08038B84 (rom 0x038B84)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038DF0
	.type func_08038DF0, %function
func_08038DF0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	mov	r8, r0
	movs	r0, #0x54
	bl	sub_080005D4
	adds	r7, r0, #0
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r4, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x70]
	adds	r0, r4, #0
	bl	sub_080D30C8
	adds	r5, r0, #0
	adds	r0, r7, #0
	adds	r1, r4, #0
	movs	r2, #6
	movs	r3, #0x1b
	bl	func_080A4740
	ldr	r0, [pc, #0x68]
	str	r0, [r7, #0x24]
	adds	r6, r7, #0
	adds	r6, #0x28
	ldr	r4, [r5]
	mov	r0, sp
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	movs	r2, #0
	bl	sub_080D30D0
	ldr	r0, [sp]
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	sub_080D30D0
	adds	r1, r7, #0
	adds	r1, #0x48
	movs	r2, #0
	movs	r0, #1
	strb	r0, [r1]
	movs	r0, #0x90
	lsls	r0, r0, #0x11
	str	r0, [r7, #0x4c]
	adds	r0, r7, #0
	adds	r0, #0x50
	strb	r2, [r0]
	adds	r0, #1
	strb	r2, [r0]
	mov	r5, r8
	adds	r5, #0xc
	adds	r6, r7, #0
	mov	r0, r8
	ldr	r4, [r0, #0xc]
	cmp	r6, r4
	beq	.L08038C12
	cmp	r4, #0
	beq	.L08038C12
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A47B4
	adds	r0, r4, #0
	bl	sub_08000608
.L08038C12:
	str	r6, [r5]
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E546C
	.size func_08038DF0, .-func_08038DF0

@ ============================================================
@ func_08038E90   stan 0x08038E90   ours 0x08038C24 (rom 0x038C24)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038E90
	.type func_08038E90, %function
func_08038E90:
	ldr	r0, [r0, #0xc]
	movs	r1, #0x90
	lsls	r1, r1, #0x11
	str	r1, [r0, #0x4c]
	adds	r0, #0x50
	movs	r1, #1
	strb	r1, [r0]
	bx	lr
	.size func_08038E90, .-func_08038E90

@ ============================================================
@ func_08038EA0   stan 0x08038EA0   ours 0x08038C34 (rom 0x038C34)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038EA0
	.type func_08038EA0, %function
func_08038EA0:
	push	{lr}
	ldr	r0, [r0, #0xc]
	movs	r1, #0
	adds	r0, #0x50
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08038C44
	movs	r1, #1
.L08038C44:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_08038EA0, .-func_08038EA0

@ ============================================================
@ func_08038EB8   stan 0x08038EB8   ours 0x08038C4C (rom 0x038C4C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038EB8
	.type func_08038EB8, %function
func_08038EB8:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r5, #0xc
	movs	r6, #0
	ldr	r4, [r0, #0xc]
	cmp	r6, r4
	beq	.L08038C6C
	cmp	r4, #0
	beq	.L08038C6C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A47B4
	adds	r0, r4, #0
	bl	sub_08000608
.L08038C6C:
	str	r6, [r5]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08038EB8, .-func_08038EB8

@ ============================================================
@ func_08038EE0   stan 0x08038EE0   ours 0x08038C74 (rom 0x038C74)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08038EE0
	.type func_08038EE0, %function
func_08038EE0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x4c
	mov	sb, r0
	movs	r0, #0xa6
	lsls	r0, r0, #1
	bl	sub_080005D4
	mov	r2, sb
	ldr	r1, [r2]
	adds	r5, r0, #0
	ldr	r6, [r1]
	movs	r0, #0
	str	r0, [r5]
	mov	sl, r0
	add	r3, sp, #8
	mov	r8, r3
	mov	r7, sl
	lsls	r0, r7, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08038CAC
	.word	0x08038CC0
	.word	0x08038CE0
	.word	0x08038CE0
	.word	0x08038D70
	.word	0x08038D70
	.word	0x6F816830
	.word	0xF09A1C30
	.word	0x1C01F9FF
	.word	0x90002004
	.word	0x9001201C
	.word	0x46422000
	.word	0xA8037010
	.word	0xE00E2202
	.word	0x6F816830
	.word	0xF09A1C30
	.word	0x1C01F9EF
	.word	0x90002004
	.word	0x9001201C
	.word	0x46422000
	.word	0xA8037010
	.word	0x1C332201
	.word	0xFB9AF06B
	.word	0x28046828
	.word	0x0180D82A
	.word	0x182C3004
	.word	0xD0222C00
	.word	0xA9031C20
	.word	0xF96CF0A3
	.word	0x62604813
	.word	0x31281C21
	.word	0xC88CA80D
	.word	0xC888C18C
	.word	0xA812C188
	.word	0x1C207801
	.word	0x7001303C
	.word	0x30494668
	.word	0x1C217800
	.word	0x7008313D
	.word	0x304A4668
	.word	0x31017800
	.word	0x46687008
	.word	0x7801304B
	.word	0x303F1C20
	.word	0x68287001
	.word	0x60283001
	.word	0x2102A803
	.word	0xFA42F06B
	.word	0x0000E046
	.word	0x080E5C5C
	.word	0x6F816830
	.word	0xF09A1C30
	.word	0x1C01F9A7
	.word	0x90002004
	.word	0x9001201C
	.word	0x46422000
	.word	0xA8037010
	.word	0x1C332200
	.word	0xFB52F06B
	.word	0x28046828
	.word	0x0180D82A
	.word	0x182C3004
	.word	0xD0222C00
	.word	0xA9031C20
	.word	0xF924F0A3
	.word	0x6260482C
	.word	0x31281C21
	.word	0xC88CA80D
	.word	0xC888C18C
	.word	0xA812C188
	.word	0x1C207801
	.word	0x7001303C
	.word	0x30494668
	.word	0x1C217800
	.word	0x7008313D
	.word	0x304A4668
	.word	0x31017800
	.word	0x46687008
	.word	0x7801304B
	.word	0x303F1C20
	.word	0x68287001
	.word	0x60283001
	.word	0x2102A803
	.word	0xF9FAF06B
	.word	0x004921A2
	.word	0x44501868
	.word	0x70012100
	.word	0x44922201
	.word	0x2B044653
	.word	0xE745D800
	.word	0x444F2710
	.word	0x1C2F46B8
	.word	0x69064648
	.word	0xD01442B7
	.word	0xD0122E00
	.word	0x01806830
	.word	0x18353004
	.word	0x42AC1D34
	.word	0x6A60D008
	.word	0x1C206882
	.word	0xF09A2102
	.word	0x3440F947
	.word	0xD1F642AC
	.word	0xF7C71C30
	.word	0x4641FBDF
	.word	0xB013600F
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC01BCF0
	.word	0x00004700
	.word	0x080E5C5C
	.size func_08038EE0, .-func_08038EE0

@ ============================================================
@ func_080390D0   stan 0x080390D0   ours 0x08038E64 (rom 0x038E64)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080390D0
	.type func_080390D0, %function
func_080390D0:
	ldr	r1, [r0, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	bx	lr
	movs	r0, r0
	.size func_080390D0, .-func_080390D0

@ ============================================================
@ sub_08038E70   no stan match   ours 0x08038E70 (rom 0x038E70)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08038E70
	.type sub_08038E70, %function
sub_08038E70:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x30
	bl	func_0805E860
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x78003026
	.word	0x00004770
	.word	0x80031FCB
	.word	0x80431F13
	.word	0x80813107
	.word	0x80C23205
	.word	0x00004770
	.size sub_08038E70, .-sub_08038E70

@ ============================================================
@ sub_08038EB0   no stan match   ours 0x08038EB0 (rom 0x038EB0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08038EB0
	.type sub_08038EB0, %function
sub_08038EB0:
	push	{lr}
	ldr	r0, [r0, #0x18]
	bl	sub_0800FFB0
	movs	r1, #0
	cmp	r0, #0x1e
	bne	.L08038EC0
	movs	r1, #1
.L08038EC0:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size sub_08038EB0, .-sub_08038EB0

@ ============================================================
@ func_08039134   stan 0x08039134   ours 0x08038EC8 (rom 0x038EC8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039134
	.type func_08039134, %function
func_08039134:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r6, r0, #0
	str	r1, [sp]
	mov	sl, r2
	mov	sb, r3
	movs	r7, #0x64
	movs	r0, #0
	mov	r8, r0
	movs	r5, #0x2e
.L08038EE4:
	ldr	r0, [r6]
	ldr	r2, [r0, #0x40]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	sub_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08038F3A
	ldrh	r0, [r4, #4]
	ldr	r1, [sp]
	cmp	r0, r1
	bne	.L08038F3A
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x60]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08038F3A
	movs	r2, #0xa
	ldrsh	r1, [r4, r2]
	mov	r0, sl
	subs	r1, r1, r0
	movs	r2, #0xe
	ldrsh	r0, [r4, r2]
	mov	r2, sb
	subs	r0, r0, r2
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r2, r0, #0
	muls	r2, r0, r2
	adds	r0, r2, #0
	adds	r0, r1, r0
	adds	r1, r0, #0
	cmp	r7, #0x64
	beq	.L08038F36
	cmp	r8, r0
	ble	.L08038F3A
.L08038F36:
	adds	r7, r5, #0
	mov	r8, r1
.L08038F3A:
	adds	r5, #1
	cmp	r5, #0x45
	ble	.L08038EE4
	adds	r0, r7, #0
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08039134, .-func_08039134

@ ============================================================
@ func_080391C0   stan 0x080391C0   ours 0x08038F54 (rom 0x038F54)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080391C0
	.type func_080391C0, %function
func_080391C0:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #0x38
	bgt	.L08038F68
	ldr	r0, [pc, #0x20]
	cmp	r2, r0
	ble	.L08038F68
	adds	r0, #0x21
	cmp	r2, r0
	ble	.L08038F7A
.L08038F68:
	ldr	r0, [pc, #0x18]
	cmp	r1, r0
	ble	.L08038F88
	cmp	r2, #0xf7
	ble	.L08038F88
	movs	r0, #0x8c
	lsls	r0, r0, #1
	cmp	r2, r0
	bgt	.L08038F88
.L08038F7A:
	movs	r0, #1
	b	.L08038F8A
	.word	0x01430000
	.word	0x027F0000
	.byte	0x00
	.byte	0x00
.L08038F88:
	movs	r0, #0
.L08038F8A:
	pop	{r1}
	bx	r1
	.word	0x00004770
	.word	0x47702000
	.size func_080391C0, .-func_080391C0

@ ============================================================
@ func_08039204   stan 0x08039204   ours 0x08038F98 (rom 0x038F98)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039204
	.type func_08039204, %function
func_08039204:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r5, r1, #0
	str	r2, [sp, #0x10]
	ldr	r0, [r5, #0x34]
	mov	r8, r0
	mov	r1, r8
	adds	r1, #0x10
	str	r1, [sp, #0x14]
	mov	r2, r8
	ldrh	r4, [r2, #0x10]
	cmp	r4, #0
	beq	.L08038FBC
	subs	r4, #1
.L08038FBC:
	ldrh	r3, [r5, #4]
	mov	ip, r3
	movs	r1, #0xa
	ldrsh	r0, [r5, r1]
	mov	sb, r0
	movs	r2, #0xe
	ldrsh	r7, [r5, r2]
	movs	r0, #0xb0
	lsls	r0, r0, #1
	cmp	r7, r0
	ble	.L08038FDE
	add	r3, sp, #8
	movs	r1, #0x84
	lsls	r1, r1, #1
	movs	r2, #0xb4
	lsls	r2, r2, #2
	b	.L08038FE8
.L08038FDE:
	add	r3, sp, #8
	movs	r1, #0xaa
	lsls	r1, r1, #1
	movs	r2, #0x10
	rsbs	r2, r2, #0
.L08038FE8:
	adds	r0, r3, #0
	strh	r1, [r0]
	strh	r2, [r3, #2]
	add	r1, sp, #8
	adds	r0, r1, #0
	movs	r2, #0
	ldrsh	r3, [r0, r2]
	mov	sl, r3
	movs	r3, #2
	ldrsh	r6, [r1, r3]
	mov	r0, ip
	cmp	r0, #2
	bne	.L0803907E
	mov	r1, sl
	mov	r2, sb
	subs	r0, r1, r2
	cmp	r0, #0
	bge	.L0803900E
	rsbs	r0, r0, #0
.L0803900E:
	cmp	r0, #0xf
	bgt	.L0803901E
	subs	r0, r6, r7
	cmp	r0, #0
	bge	.L0803901A
	rsbs	r0, r0, #0
.L0803901A:
	cmp	r0, #0xf
	ble	.L0803907E
.L0803901E:
	cmp	r4, #0
	bne	.L08039078
	mov	r0, sb
	adds	r1, r7, #0
	bl	func_080391C0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803904A
	movs	r1, #0
	cmp	r7, r6
	blt	.L08039038
	movs	r1, #1
.L08039038:
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r1
	beq	.L08039070
	adds	r0, r5, #0
	bl	sub_08031F2C
	b	.L08039070
.L0803904A:
	adds	r4, r5, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	ldr	r3, [sp, #0x10]
	str	r3, [sp]
	str	r0, [sp, #4]
	mov	r0, sb
	adds	r1, r7, #0
	mov	r2, sl
	adds	r3, r6, #0
	bl	func_080ABC40
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L08039070
	adds	r0, r5, #0
	bl	sub_08031F2C
.L08039070:
	movs	r0, #0x1e
	bl	func_080AB788
	adds	r4, r0, #1
.L08039078:
	ldr	r0, [sp, #0x14]
	strh	r4, [r0]
	b	.L08039090
.L0803907E:
	adds	r0, r5, #0
	movs	r1, #0x8d
	lsls	r1, r1, #2
	bl	sub_0801FCCC
	add	r1, sp, #0xc
	mov	r0, r8
	bl	sub_0809BAD0
.L08039090:
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x47702001
	.size func_08039204, .-func_08039204

@ ============================================================
@ func_08039310   stan 0x08039310   ours 0x080390A4 (rom 0x0390A4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039310
	.type func_08039310, %function
func_08039310:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	adds	r5, r1, #0
	str	r2, [sp, #0x1c]
	ldr	r0, [r5, #0x34]
	str	r0, [sp, #0x20]
	adds	r0, #0x10
	mov	r8, r0
	ldr	r3, [r5]
	ldrb	r1, [r0, #6]
	str	r1, [sp, #0x24]
	ldr	r2, [sp, #0x20]
	ldrh	r6, [r2, #0x10]
	cmp	r6, #0
	beq	.L080390D8
	subs	r6, #1
	cmp	r6, #0
	bne	.L080390D8
	cmp	r1, #0
	beq	.L080390D8
	subs	r1, #1
	str	r1, [sp, #0x24]
.L080390D8:
	ldr	r0, [r3]
	mov	r2, r8
	ldrb	r1, [r2, #7]
	ldr	r2, [r0, #0x40]
	adds	r0, r3, #0
	bl	sub_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	bne	.L080390EE
	b	.L0803921C
.L080390EE:
	ldrh	r0, [r4, #4]
	ldrh	r3, [r5, #4]
	cmp	r0, r3
	beq	.L080390F8
	b	.L0803921C
.L080390F8:
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x60]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803910A
	b	.L0803921C
.L0803910A:
	movs	r0, #0xa
	ldrsh	r2, [r5, r0]
	movs	r1, #0xe
	ldrsh	r7, [r5, r1]
	movs	r0, #0xa
	ldrsh	r3, [r4, r0]
	mov	sl, r3
	movs	r3, #0xe
	ldrsh	r1, [r4, r3]
	mov	sb, r1
	ldr	r0, [sp, #0x24]
	cmp	r0, #0
	beq	.L080391D8
	mov	r1, sl
	subs	r0, r1, r2
	cmp	r0, #0
	bge	.L0803912E
	rsbs	r0, r0, #0
.L0803912E:
	cmp	r0, #0xf
	bgt	.L08039140
	mov	r3, sb
	subs	r0, r3, r7
	cmp	r0, #0
	bge	.L0803913C
	rsbs	r0, r0, #0
.L0803913C:
	cmp	r0, #0xf
	ble	.L080391D8
.L08039140:
	cmp	r6, #0
	beq	.L08039168
	mov	r1, r8
	movs	r3, #2
	ldrsh	r0, [r1, r3]
	subs	r0, r0, r2
	cmp	r0, #0
	bge	.L08039152
	rsbs	r0, r0, #0
.L08039152:
	cmp	r0, #0xf
	bgt	.L080391CC
	mov	r1, r8
	movs	r3, #4
	ldrsh	r0, [r1, r3]
	subs	r0, r0, r7
	cmp	r0, #0
	bge	.L08039164
	rsbs	r0, r0, #0
.L08039164:
	cmp	r0, #0xf
	bgt	.L080391CC
.L08039168:
	adds	r0, r2, #0
	adds	r1, r7, #0
	str	r2, [sp, #0x28]
	bl	func_080391C0
	lsls	r0, r0, #0x18
	ldr	r2, [sp, #0x28]
	cmp	r0, #0
	beq	.L08039194
	movs	r1, #0
	cmp	r7, sb
	blt	.L08039182
	movs	r1, #1
.L08039182:
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r1
	beq	.L080391BA
	adds	r0, r5, #0
	bl	sub_08031F2C
	b	.L080391BA
.L08039194:
	adds	r4, r5, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	ldr	r6, [sp, #0x1c]
	str	r6, [sp]
	str	r0, [sp, #4]
	adds	r0, r2, #0
	adds	r1, r7, #0
	mov	r2, sl
	mov	r3, sb
	bl	func_080ABC40
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L080391BA
	adds	r0, r5, #0
	bl	sub_08031F2C
.L080391BA:
	movs	r0, #0x1e
	bl	func_080AB788
	adds	r6, r0, #1
	mov	r1, sl
	mov	r0, r8
	strh	r1, [r0, #2]
	mov	r2, sb
	strh	r2, [r0, #4]
.L080391CC:
	add	r3, sp, #0x24
	ldrb	r0, [r3]
	mov	r3, r8
	strb	r0, [r3, #6]
	strh	r6, [r3]
	b	.L080392DC
.L080391D8:
	ldr	r1, [pc, #0x34]
	ldr	r0, [sp, #8]
	ands	r0, r1
	movs	r1, #0x24
	orrs	r0, r1
	ldr	r1, [pc, #0x30]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #9
	orrs	r0, r1
	str	r0, [sp, #8]
	mov	r6, r8
	ldrb	r1, [r6, #7]
	lsls	r1, r1, #0x18
	ldr	r2, [pc, #0x20]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #8]
	ldr	r0, [sp, #0x20]
	add	r1, sp, #8
	bl	func_0809C0BC
	adds	r0, r5, #0
	movs	r1, #0xab
	bl	func_080200C4
	b	.L080392DC
	.word	0x00000000
	.word	0xFFFFFFFF
	.word	0xFFFFFF00
	.byte	0xFF
	.byte	0x00
.L0803921C:
	ldr	r4, [r5, #0x34]
	movs	r6, #0x64
	adds	r0, r4, #0
	bl	sub_0809BA98
	cmp	r0, #0
	beq	.L0803923E
	ldr	r0, [r5]
	ldrh	r1, [r5, #4]
	movs	r3, #0xa
	ldrsh	r2, [r5, r3]
	movs	r6, #0xe
	ldrsh	r3, [r5, r6]
	bl	func_08039134
	adds	r6, r0, #0
	b	.L08039246
.L0803923E:
	adds	r0, r5, #0
	movs	r1, #0xaa
	bl	func_080200C4
.L08039246:
	cmp	r6, #0x64
	beq	.L080392C8
	movs	r0, #0x64
	bl	func_080AB788
	cmp	r0, #0x45
	bhi	.L08039290
	ldr	r1, [pc, #0x2c]
	ldr	r0, [sp, #0xc]
	ands	r0, r1
	str	r0, [sp, #0xc]
	movs	r0, #8
	bl	func_080AB788
	adds	r0, #3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #8
	ldr	r3, [pc, #0x1c]
	add	r1, sp, #0xc
	ldr	r2, [r1, #4]
	ands	r2, r3
	orrs	r2, r0
	lsls	r3, r6, #0x18
	ldr	r0, [pc, #0x14]
	ands	r2, r0
	orrs	r2, r3
	str	r2, [r1, #4]
	adds	r0, r4, #0
	bl	func_0809C0AC
	b	.L080392DC
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L08039290:
	movs	r0, #0x3c
	bl	func_080AB788
	adds	r0, #0x78
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x1c]
	ldr	r1, [sp, #0x14]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	lsls	r2, r6, #0x18
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp, #0x14]
	add	r1, sp, #0x14
	adds	r0, r4, #0
	bl	func_0809C0BC
	b	.L080392DC
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L080392C8:
	ldr	r1, [pc, #0x20]
	ldr	r0, [sp, #0x18]
	ands	r0, r1
	movs	r1, #0xb4
	orrs	r0, r1
	str	r0, [sp, #0x18]
	add	r1, sp, #0x18
	adds	r0, r4, #0
	bl	func_0809C0A0
.L080392DC:
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.size func_08039310, .-func_08039310

@ ============================================================
@ func_0803955C   stan 0x0803955C   ours 0x080392F0 (rom 0x0392F0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803955C
	.type func_0803955C, %function
func_0803955C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	adds	r5, r1, #0
	ldr	r0, [r5, #0x34]
	mov	r8, r0
	mov	r6, r8
	adds	r6, #0x10
	mov	r1, r8
	ldrh	r4, [r1, #0x10]
	cmp	r4, #0
	beq	.L08039316
	subs	r4, #1
	cmp	r4, #0
	beq	.L08039316
	b	.L08039476
.L08039316:
	ldrb	r0, [r6, #2]
	cmp	r0, #0
	bne	.L0803931E
	b	.L08039468
.L0803931E:
	ldr	r4, [r5]
	ldrh	r7, [r5, #4]
	movs	r3, #0xa
	ldrsh	r2, [r5, r3]
	mov	sb, r2
	movs	r1, #0xe
	ldrsh	r0, [r5, r1]
	mov	sl, r0
	adds	r0, r4, #0
	adds	r1, r7, #0
	mov	r3, sl
	bl	func_08039134
	adds	r1, r0, #0
	cmp	r1, #0x64
	bne	.L08039340
	ldrb	r1, [r6, #3]
.L08039340:
	ldr	r0, [r4]
	ldr	r2, [r0, #0x40]
	adds	r0, r4, #0
	bl	sub_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08039396
	ldrh	r0, [r4, #4]
	cmp	r0, r7
	bne	.L08039396
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x60]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08039396
	movs	r2, #0xa
	ldrsh	r0, [r4, r2]
	movs	r3, #0xe
	ldrsh	r1, [r4, r3]
	mov	r6, sb
	subs	r0, r0, r6
	cmp	r0, #0
	bge	.L08039378
	rsbs	r0, r0, #0
.L08039378:
	cmp	r0, #0xf
	bgt	.L08039396
	mov	r0, sl
	subs	r3, r1, r0
	cmp	r3, #0
	bge	.L08039386
	rsbs	r3, r3, #0
.L08039386:
	cmp	r3, #0xf
	bgt	.L08039396
	ldr	r0, [r4, #0x14]
	adds	r0, #0x80
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	sub_080D30C8
.L08039396:
	mov	r0, r8
	movs	r1, #4
	bl	sub_0809BAA0
	ldr	r4, [r5, #0x34]
	movs	r6, #0x64
	adds	r0, r4, #0
	bl	sub_0809BA98
	cmp	r0, #0
	beq	.L080393C0
	ldr	r0, [r5]
	ldrh	r1, [r5, #4]
	movs	r3, #0xa
	ldrsh	r2, [r5, r3]
	movs	r6, #0xe
	ldrsh	r3, [r5, r6]
	bl	func_08039134
	adds	r6, r0, #0
	b	.L080393C8
.L080393C0:
	adds	r0, r5, #0
	movs	r1, #0xaa
	bl	func_080200C4
.L080393C8:
	cmp	r6, #0x64
	beq	.L0803944C
	movs	r0, #0x64
	bl	func_080AB788
	cmp	r0, #0x45
	bhi	.L08039414
	ldr	r1, [pc, #0x30]
	ldr	r0, [sp]
	ands	r0, r1
	str	r0, [sp]
	movs	r0, #8
	bl	func_080AB788
	adds	r0, #3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #8
	ldr	r2, [pc, #0x20]
	ldr	r1, [sp, #4]
	ands	r1, r2
	orrs	r1, r0
	lsls	r2, r6, #0x18
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp, #4]
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0809C0AC
	b	.L08039478
	.word	0x00000000
	.word	0xFFFFFFFF
	.word	0xFFFFFF00
	.byte	0xFF
	.byte	0x00
.L08039414:
	movs	r0, #0x3c
	bl	func_080AB788
	adds	r0, #0x78
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x1c]
	ldr	r1, [sp, #8]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	lsls	r2, r6, #0x18
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp, #8]
	add	r1, sp, #8
	adds	r0, r4, #0
	bl	func_0809C0BC
	b	.L08039478
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L0803944C:
	ldr	r1, [pc, #0x14]
	ldr	r0, [sp, #0xc]
	ands	r0, r1
	movs	r1, #0xb4
	orrs	r0, r1
	str	r0, [sp, #0xc]
	add	r1, sp, #0xc
	adds	r0, r4, #0
	bl	func_0809C0A0
	b	.L08039478
	.word	0x00000000
	.byte	0xFF
	.byte	0xFF
.L08039468:
	movs	r4, #0x24
	movs	r0, #1
	strb	r0, [r6, #2]
	adds	r0, r5, #0
	movs	r1, #0xab
	bl	func_080200C4
.L08039476:
	strh	r4, [r6]
.L08039478:
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803955C, .-func_0803955C

@ ============================================================
@ func_080396F4   stan 0x080396F4   ours 0x08039488 (rom 0x039488)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080396F4
	.type func_080396F4, %function
func_080396F4:
	push	{lr}
	ldr	r0, [r1, #0x34]
	ldrb	r0, [r0, #0x12]
	movs	r1, #0
	cmp	r0, #0
	beq	.L08039496
	movs	r1, #3
.L08039496:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_080396F4, .-func_080396F4

@ ============================================================
@ func_08039708   stan 0x08039708   ours 0x0803949C (rom 0x03949C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039708
	.type func_08039708, %function
func_08039708:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r6, r1, #0
	mov	sl, r2
	ldr	r0, [r6, #0x34]
	movs	r1, #0x10
	adds	r1, r1, r0
	mov	sb, r1
	ldr	r3, [r6]
	ldrh	r2, [r0, #0x10]
	mov	r8, r2
	cmp	r2, #0
	beq	.L080394C4
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
.L080394C4:
	ldr	r1, [r0, #0x10]
	lsls	r0, r1, #9
	lsrs	r7, r0, #0x19
	cmp	r7, #0
	beq	.L080394D0
	subs	r7, #1
.L080394D0:
	mov	r5, sb
	ldrb	r4, [r5, #3]
	cmp	r4, #0
	beq	.L080394DA
	subs	r4, #1
.L080394DA:
	mov	r0, r8
	cmp	r0, #0
	beq	.L0803955A
	ldr	r2, [r3]
	lsls	r0, r1, #8
	movs	r1, #0
	cmp	r0, #0
	bge	.L080394EC
	movs	r1, #0x2b
.L080394EC:
	ldr	r2, [r2, #0x40]
	adds	r0, r3, #0
	bl	sub_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	beq	.L0803955A
	ldrh	r0, [r3, #4]
	ldrh	r1, [r6, #4]
	cmp	r0, r1
	bne	.L0803955A
	cmp	r4, #0
	bne	.L08039540
	movs	r2, #0xa
	ldrsh	r0, [r6, r2]
	movs	r4, #0xe
	ldrsh	r1, [r6, r4]
	movs	r5, #0xa
	ldrsh	r2, [r3, r5]
	movs	r4, #0xe
	ldrsh	r3, [r3, r4]
	adds	r5, r6, #0
	adds	r5, #0x20
	ldrb	r4, [r5]
	mov	ip, r4
	mov	r4, sl
	str	r4, [sp]
	mov	r4, ip
	str	r4, [sp, #4]
	bl	func_080ABE58
	adds	r1, r0, #0
	ldrb	r0, [r5]
	cmp	r0, r1
	beq	.L08039538
	adds	r0, r6, #0
	bl	sub_08031F2C
.L08039538:
	movs	r0, #0x1e
	bl	func_080AB788
	adds	r4, r0, #1
.L08039540:
	mov	r0, r8
	mov	r5, sb
	strh	r0, [r5]
	movs	r0, #0x7f
	ands	r7, r0
	ldrb	r1, [r5, #2]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r7
	strb	r0, [r5, #2]
	strb	r4, [r5, #3]
	b	.L08039620
.L0803955A:
	adds	r0, r6, #0
	bl	sub_0803215C
	ldr	r4, [r6, #0x34]
	movs	r5, #0x64
	adds	r0, r4, #0
	bl	sub_0809BA98
	cmp	r0, #0
	beq	.L08039582
	ldr	r0, [r6]
	ldrh	r1, [r6, #4]
	movs	r3, #0xa
	ldrsh	r2, [r6, r3]
	movs	r5, #0xe
	ldrsh	r3, [r6, r5]
	bl	func_08039134
	adds	r5, r0, #0
	b	.L0803958A
.L08039582:
	adds	r0, r6, #0
	movs	r1, #0xaa
	bl	func_080200C4
.L0803958A:
	cmp	r5, #0x64
	beq	.L0803960C
	movs	r0, #0x64
	bl	func_080AB788
	cmp	r0, #0x45
	bhi	.L080395D4
	ldr	r1, [pc, #0x2c]
	ldr	r0, [sp, #8]
	ands	r0, r1
	str	r0, [sp, #8]
	movs	r0, #8
	bl	func_080AB788
	adds	r0, #3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #8
	ldr	r2, [pc, #0x1c]
	ldr	r1, [sp, #0xc]
	ands	r1, r2
	orrs	r1, r0
	lsls	r2, r5, #0x18
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp, #0xc]
	adds	r0, r4, #0
	add	r1, sp, #8
	bl	func_0809C0AC
	b	.L08039620
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L080395D4:
	movs	r0, #0x3c
	bl	func_080AB788
	adds	r0, #0x78
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x1c]
	ldr	r1, [sp, #0x10]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	lsls	r2, r5, #0x18
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp, #0x10]
	add	r1, sp, #0x10
	adds	r0, r4, #0
	bl	func_0809C0BC
	b	.L08039620
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L0803960C:
	ldr	r1, [pc, #0x20]
	ldr	r0, [sp, #0x14]
	ands	r0, r1
	movs	r1, #0xb4
	orrs	r0, r1
	str	r0, [sp, #0x14]
	add	r1, sp, #0x14
	adds	r0, r4, #0
	bl	func_0809C0A0
.L08039620:
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0x47702002
	.size func_08039708, .-func_08039708

@ ============================================================
@ func_080398A4   stan 0x080398A4   ours 0x08039638 (rom 0x039638)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080398A4
	.type func_080398A4, %function
func_080398A4:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	mov	r0, sp
	adds	r1, r5, #0
	bl	sub_0809AB4C
	ldr	r3, [pc, #0xec]
	adds	r0, r6, #0
	adds	r1, r4, #0
	mov	r2, sp
	bl	sub_0801FDCC
	ldr	r0, [pc, #0xe4]
	str	r0, [r6, #0x14]
	str	r5, [r6, #0x34]
	adds	r1, r6, #0
	adds	r1, #0x38
	movs	r0, #4
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L08039668:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L08039668
	movs	r0, #4
	bl	sub_080005D4
	adds	r4, r0, #0
	ldr	r0, [pc, #0xc4]
	str	r0, [r4]
	ldr	r0, [r6, #0x38]
	cmp	r4, r0
	beq	.L08039686
	bl	sub_08000608
.L08039686:
	str	r4, [r6, #0x38]
	movs	r0, #4
	bl	sub_080005D4
	adds	r4, r0, #0
	ldr	r0, [pc, #0xb0]
	str	r0, [r4]
	ldr	r0, [r6, #0x3c]
	cmp	r4, r0
	beq	.L0803969E
	bl	sub_08000608
.L0803969E:
	str	r4, [r6, #0x3c]
	movs	r0, #4
	bl	sub_080005D4
	adds	r4, r0, #0
	ldr	r0, [pc, #0x9c]
	str	r0, [r4]
	ldr	r0, [r6, #0x40]
	cmp	r4, r0
	beq	.L080396B6
	bl	sub_08000608
.L080396B6:
	str	r4, [r6, #0x40]
	movs	r0, #4
	bl	sub_080005D4
	adds	r4, r0, #0
	ldr	r0, [pc, #0x88]
	str	r0, [r4]
	ldr	r0, [r6, #0x44]
	cmp	r4, r0
	beq	.L080396CE
	bl	sub_08000608
.L080396CE:
	str	r4, [r6, #0x44]
	movs	r0, #4
	bl	sub_080005D4
	adds	r4, r0, #0
	ldr	r0, [pc, #0x74]
	str	r0, [r4]
	ldr	r0, [r6, #0x48]
	cmp	r4, r0
	beq	.L080396E6
	bl	sub_08000608
.L080396E6:
	str	r4, [r6, #0x48]
	ldr	r0, [r6, #0x34]
	ldr	r0, [r0, #0xc]
	lsls	r0, r0, #2
	adds	r0, r0, r6
	ldr	r0, [r0, #0x38]
	ldr	r1, [r0]
	ldr	r2, [r1, #0xc]
	adds	r1, r6, #0
	bl	sub_080D30CC
	adds	r4, r0, #0
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_08039D5C
	adds	r1, r0, #0
	adds	r0, r6, #0
	bl	func_08020080
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_08039D4C
	adds	r1, r0, #0
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L08039724
	adds	r0, r6, #0
	bl	sub_08031F44
.L08039724:
	str	r4, [r6, #0x4c]
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	str	r0, [r6, #0x50]
	adds	r0, r6, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x000009C7
	.word	0x080E691C
	.word	0x080E690C
	.word	0x080E68FC
	.word	0x080E68EC
	.word	0x080E68DC
	.word	0x080E68CC
	.size func_080398A4, .-func_080398A4

@ ============================================================
@ func_080399C0   stan 0x080399C0   ours 0x08039754 (rom 0x039754)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080399C0
	.type func_080399C0, %function
func_080399C0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r7, r1, #0
	ldr	r0, [pc, #0x5c]
	str	r0, [r5, #0x14]
	ldr	r4, [r5, #0x34]
	mov	r0, sp
	adds	r1, r5, #0
	bl	sub_08031F04
	adds	r0, r4, #0
	mov	r1, sp
	bl	sub_0809AB5C
	adds	r0, r5, #0
	adds	r0, #0x38
	cmp	r0, #0
	beq	.L08039790
	adds	r4, r5, #0
	adds	r4, #0x4c
	cmp	r0, r4
	beq	.L08039790
	adds	r6, r0, #0
.L08039784:
	subs	r4, #4
	ldr	r0, [r4]
	bl	sub_08000608
	cmp	r6, r4
	bne	.L08039784
.L08039790:
	ldr	r0, [pc, #0x2c]
	str	r0, [r5, #0x14]
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	beq	.L080397A6
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080397A6:
	movs	r0, #1
	ands	r0, r7
	cmp	r0, #0
	beq	.L080397B4
	adds	r0, r5, #0
	bl	sub_08000608
.L080397B4:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E691C
	.word	0x080E5690
	.size func_080399C0, .-func_080399C0

@ ============================================================
@ func_08039A30   stan 0x08039A30   ours 0x080397C4 (rom 0x0397C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039A30
	.type func_08039A30, %function
func_08039A30:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	sub_080005D4
	movs	r2, #0
	str	r2, [sp]
	movs	r1, #8
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #0x1b
	bl	func_080324BC
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x00004770
	.size func_08039A30, .-func_08039A30

@ ============================================================
@ func_08039A60   stan 0x08039A60   ours 0x080397F4 (rom 0x0397F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039A60
	.type func_08039A60, %function
func_08039A60:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x70
	adds	r7, r0, #0
	ldr	r0, [r7]
	mov	sl, r0
	ldrb	r0, [r1, #4]
	cmp	r0, #0
	bne	.L0803980E
	b	.L08039940
.L0803980E:
	ldrh	r0, [r7, #4]
	cmp	r0, #2
	bne	.L08039816
	b	.L08039940
.L08039816:
	mov	r1, sl
	ldr	r0, [r1]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r0, r0, r2
	ldr	r1, [r0]
	mov	r0, sl
	bl	sub_080D30C8
	adds	r2, r0, #0
	ldrh	r1, [r2, #0xa]
	ldr	r0, [pc, #0x24]
	ands	r0, r1
	cmp	r0, #0x14
	beq	.L08039836
	b	.L08039940
.L08039836:
	ldr	r0, [r2]
	cmp	r0, #0
	beq	.L0803983E
	b	.L08039940
.L0803983E:
	movs	r0, #2
	bl	func_080AB788
	cmp	r0, #0
	beq	.L08039858
	add	r0, sp, #0x44
	movs	r1, #0x84
	lsls	r1, r1, #1
	movs	r2, #0xb4
	lsls	r2, r2, #2
	b	.L08039862
	.word	0x000007FF
.L08039858:
	add	r0, sp, #0x44
	movs	r1, #0xaa
	lsls	r1, r1, #1
	movs	r2, #0x10
	rsbs	r2, r2, #0
.L08039862:
	strh	r1, [r0]
	strh	r2, [r0, #2]
	ldr	r0, [sp, #0x44]
	str	r0, [sp, #0x48]
	add	r4, sp, #0x48
	movs	r3, #0
	ldrsh	r2, [r4, r3]
	movs	r6, #2
	ldrsh	r3, [r4, r6]
	mov	r0, sl
	movs	r1, #2
	bl	func_08039134
	str	r0, [sp, #0x6c]
	cmp	r0, #0x64
	beq	.L08039940
	movs	r0, #0x64
	bl	func_080AB788
	cmp	r0, #0xe
	bhi	.L08039940
	movs	r0, #0
	ldrsh	r6, [r4, r0]
	movs	r2, #2
	ldrsh	r1, [r4, r2]
	mov	r8, r1
	mov	r3, sp
	movs	r2, #2
	ldrh	r1, [r3]
	ldr	r4, [pc, #0x20c]
	adds	r0, r4, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r3]
	lsls	r6, r6, #0x10
	lsrs	r1, r6, #0x10
	movs	r0, #0x3f
	mov	sb, r0
	ands	r1, r0
	lsls	r1, r1, #2
	ldrb	r5, [r3, #1]
	movs	r2, #3
	adds	r0, r2, #0
	ands	r0, r5
	orrs	r0, r1
	strb	r0, [r3, #1]
	lsrs	r6, r6, #0x16
	ldrh	r1, [r3, #2]
	adds	r0, r4, #0
	ands	r0, r1
	orrs	r0, r6
	strh	r0, [r3, #2]
	mov	r1, r8
	lsls	r1, r1, #0x10
	mov	r8, r1
	lsrs	r0, r1, #0x10
	mov	r6, sb
	ands	r0, r6
	lsls	r0, r0, #2
	ldrb	r1, [r3, #3]
	ands	r2, r1
	orrs	r2, r0
	strb	r2, [r3, #3]
	mov	r0, r8
	lsrs	r0, r0, #0x16
	mov	r8, r0
	ldrh	r0, [r3, #4]
	ands	r4, r0
	mov	r1, r8
	orrs	r4, r1
	strh	r4, [r3, #4]
	add	r4, sp, #8
	movs	r5, #1
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #6
	bl	memcpy
	strb	r5, [r4, #6]
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	sub_08031EB0
	ldr	r1, [pc, #0x1a4]
	ldr	r0, [sp, #0x4c]
	ands	r0, r1
	str	r0, [sp, #0x4c]
	movs	r0, #8
	bl	func_080AB788
	adds	r0, #3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #8
	ldr	r3, [pc, #0x194]
	add	r1, sp, #0x4c
	ldr	r2, [r1, #4]
	ands	r2, r3
	orrs	r2, r0
	ldr	r6, [sp, #0x6c]
	lsls	r3, r6, #0x18
	ldr	r0, [pc, #0x18c]
	ands	r2, r0
	orrs	r2, r3
	str	r2, [r1, #4]
	ldr	r0, [r7, #0x34]
	bl	func_0809C0AC
	adds	r0, r7, #0
	movs	r1, #0xab
	bl	func_080200C4
.L08039940:
	ldrh	r5, [r7, #4]
	movs	r0, #0x8d
	lsls	r0, r0, #2
	cmp	r5, r0
	bne	.L0803994C
	b	.L08039A9A
.L0803994C:
	mov	r0, sl
	ldr	r1, [r0]
	mov	r0, sp
	ldr	r3, [r1, #0x34]
	mov	r1, sl
	adds	r2, r5, #0
	bl	sub_080D30D0
	ldr	r1, [r7, #0x14]
	add	r0, sp, #0x54
	ldr	r2, [r1, #0xc]
	adds	r1, r7, #0
	bl	sub_080D30CC
	add	r4, sp, #0x10
	movs	r1, #0x20
	mov	r8, r1
	movs	r2, #0
	mov	sb, r2
	movs	r1, #0x21
	str	r1, [sp, #0x10]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	str	r0, [r4, #4]
	str	r0, [r4, #8]
	str	r1, [r4, #0xc]
	add	r1, sp, #0x24
	mov	r0, sp
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldr	r0, [sp, #0x54]
	ldr	r1, [sp, #0x58]
	str	r0, [sp, #0x30]
	str	r1, [sp, #0x34]
	mov	r3, r8
	str	r3, [r4, #0x28]
	mov	r6, sb
	str	r6, [r4, #0x2c]
	str	r6, [r4, #0x30]
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	sub_080D30CC
	adds	r3, r0, #0
	mov	r8, r4
	cmp	r3, #0
	beq	.L080399CC
	ldrh	r0, [r3, #4]
	cmp	r0, r5
	bne	.L080399CC
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x5c
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	sub_080D30CC
	mov	r0, r8
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080ABA90
.L080399CC:
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4a
	bl	sub_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	beq	.L080399FC
	ldrh	r0, [r3, #4]
	cmp	r0, r5
	bne	.L080399FC
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x64
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	sub_080D30CC
	mov	r0, r8
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080ABA90
.L080399FC:
	ldr	r0, [r7, #0x34]
	ldr	r0, [r0, #0xc]
	lsls	r0, r0, #2
	adds	r0, r0, r7
	ldr	r0, [r0, #0x38]
	ldr	r1, [r0]
	ldr	r3, [r1, #8]
	adds	r1, r7, #0
	mov	r2, r8
	bl	sub_080D30D0
	ldr	r0, [r7, #0x34]
	ldr	r0, [r0, #0xc]
	lsls	r0, r0, #2
	adds	r0, r0, r7
	ldr	r0, [r0, #0x38]
	ldr	r1, [r0]
	ldr	r2, [r1, #0xc]
	adds	r1, r7, #0
	bl	sub_080D30CC
	adds	r4, r0, #0
	adds	r0, r7, #0
	adds	r0, #0x20
	ldrb	r5, [r0]
	ldr	r1, [r7, #0x4c]
	adds	r6, r0, #0
	cmp	r4, r1
	bne	.L08039A3C
	ldr	r0, [r7, #0x50]
	cmp	r5, r0
	beq	.L08039A4C
.L08039A3C:
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_08039D5C
	adds	r1, r0, #0
	adds	r0, r7, #0
	bl	func_08020080
.L08039A4C:
	ldr	r0, [r7, #0x4c]
	cmp	r4, r0
	beq	.L08039A68
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_08039D4C
	adds	r1, r0, #0
	ldrh	r0, [r7, #0x22]
	cmp	r0, r1
	beq	.L08039A68
	adds	r0, r7, #0
	bl	sub_08031F44
.L08039A68:
	str	r4, [r7, #0x4c]
	str	r5, [r7, #0x50]
	mov	r4, r8
	ldr	r0, [r7, #0x34]
	ldr	r0, [r0, #0xc]
	ldrb	r1, [r6]
	subs	r0, #1
	cmp	r0, #1
	bhi	.L08039A92
	cmp	r1, #1
	bhi	.L08039A92
	movs	r1, #0xa
	ldrsh	r0, [r7, r1]
	movs	r2, #0xe
	ldrsh	r1, [r7, r2]
	bl	func_080391C0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08039A92
	movs	r4, #0
.L08039A92:
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_08020170
.L08039A9A:
	adds	r1, r7, #0
	adds	r1, #0x30
	movs	r0, #0
	strb	r0, [r1]
	ldrh	r0, [r7, #0x24]
	cmp	r0, #0
	beq	.L08039ABC
	subs	r0, #1
	b	.L08039ABE
	.word	0xFFFFFC00
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L08039ABC:
	ldrh	r0, [r7, #0x26]
.L08039ABE:
	strh	r0, [r7, #0x24]
	ldr	r2, [r7, #0x10]
	cmp	r2, #0
	beq	.L08039AD0
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	sub_080D30C8
.L08039AD0:
	add	sp, #0x70
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08039A60, .-func_08039A60

@ ============================================================
@ func_08039D4C   stan 0x08039D4C   ours 0x08039AE0 (rom 0x039AE0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039D4C
	.type func_08039D4C, %function
func_08039D4C:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x080F0F0E
	.size func_08039D4C, .-func_08039D4C

@ ============================================================
@ func_08039D5C   stan 0x08039D5C   ours 0x08039AF0 (rom 0x039AF0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039D5C
	.type func_08039D5C, %function
func_08039D5C:
	push	{lr}
	cmp	r1, #4
	bhi	.L08039B24
	lsls	r0, r1, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08039B04
	.word	0x08039B24
	.word	0x08039B18
	.word	0x08039B1E
	.word	0x08039B24
	.word	0x08039B24
	.word	0x02002080
	.word	0x2080E003
	.word	0xE0000240
.L08039B24:
	movs	r0, #0
	pop	{r1}
	bx	r1
	.size func_08039D5C, .-func_08039D5C

@ ============================================================
@ func_08039D98   stan 0x08039D98   ours 0x08039B2C (rom 0x039B2C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039D98
	.type func_08039D98, %function
func_08039D98:
	ldr	r0, [r0, #0x34]
	ldr	r1, [r0, #0xc]
	movs	r0, #4
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	bx	lr
	.size func_08039D98, .-func_08039D98

@ ============================================================
@ func_08039DA8   stan 0x08039DA8   ours 0x08039B3C (rom 0x039B3C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039DA8
	.type func_08039DA8, %function
func_08039DA8:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	ldr	r0, [r0, #0xc]
	cmp	r0, #1
	beq	.L08039B94
	movs	r0, #0x78
	bl	func_080AB788
	adds	r0, #0xf0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x44]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x40]
	ands	r1, r0
	movs	r0, #0xf0
	lsls	r0, r0, #0xe
	orrs	r1, r0
	ldr	r0, [pc, #0x38]
	ands	r1, r0
	ldr	r0, [pc, #0x38]
	ands	r1, r0
	str	r1, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	func_0809C0C8
	ldr	r0, [r4, #0x34]
	movs	r1, #0xf
	bl	sub_0809BAA0
	adds	r0, r4, #0
	movs	r1, #2
	movs	r2, #0
	bl	sub_08032118
	adds	r0, r4, #0
	movs	r1, #0xaa
	bl	func_080200C4
.L08039B94:
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF80FFFF
	.word	0xFF7FFFFF
	.word	0x00FFFFFF
	.size func_08039DA8, .-func_08039DA8

@ ============================================================
@ func_08039E18   stan 0x08039E18   ours 0x08039BAC (rom 0x039BAC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039E18
	.type func_08039E18, %function
func_08039E18:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	ldr	r0, [r0, #0xc]
	cmp	r0, #1
	beq	.L08039C06
	movs	r0, #0x78
	bl	func_080AB788
	adds	r0, #0xf0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x48]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x44]
	ands	r1, r0
	movs	r0, #0xf0
	lsls	r0, r0, #0xe
	orrs	r1, r0
	movs	r0, #0x80
	lsls	r0, r0, #0x10
	orrs	r1, r0
	ldr	r0, [pc, #0x38]
	ands	r1, r0
	str	r1, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	func_0809C0C8
	ldr	r0, [r4, #0x34]
	movs	r1, #4
	bl	sub_0809BAA0
	adds	r0, r4, #0
	movs	r1, #2
	movs	r2, #0
	bl	sub_08032118
	adds	r0, r4, #0
	movs	r1, #0xaa
	bl	func_080200C4
.L08039C06:
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF80FFFF
	.word	0x00FFFFFF
	.word	0x47702002
	.word	0x68C96B41
	.word	0x18090089
	.word	0x47706B88
	.size func_08039E18, .-func_08039E18

@ ============================================================
@ func_08039E98   stan 0x08039E98   ours 0x08039C2C (rom 0x039C2C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039E98
	.type func_08039E98, %function
func_08039E98:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	mov	sb, r3
	ldr	r0, [pc, #0x84]
	str	r0, [r7, #0x4c]
	str	r6, [r7]
	movs	r4, #0
	strh	r5, [r7, #4]
	ldr	r0, [r6]
	ldr	r1, [r0, #0x68]
	adds	r0, r6, #0
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r7, #0
	adds	r0, #8
	movs	r2, #3
	str	r2, [sp]
	movs	r2, #0x1b
	str	r2, [sp, #4]
	add	r2, sp, #8
	strb	r4, [r2]
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080A4A00
	mov	r0, sb
	cmp	r0, #1
	bne	.L08039CD0
	movs	r0, #0x4c
	bl	sub_080005D4
	adds	r5, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0, #0x68]
	adds	r0, r6, #0
	bl	sub_080D30C8
	adds	r4, r0, #0
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #2
	movs	r3, #0xf
	bl	func_080A4740
	ldr	r0, [pc, #0x34]
	str	r0, [r5, #0x24]
	movs	r1, #0x28
	adds	r1, r1, r5
	mov	r8, r1
	ldr	r6, [r4]
	add	r0, sp, #0xc
	ldr	r3, [r6, #0xc]
	adds	r1, r4, #0
	ldr	r2, [pc, #0x24]
	bl	sub_080D30D0
	ldr	r0, [sp, #0xc]
	ldrh	r2, [r0]
	mov	r0, r8
	ldr	r3, [r6, #0x10]
	adds	r1, r4, #0
	bl	sub_080D30D0
	adds	r0, r5, #0
	adds	r0, #0x48
	mov	r1, sb
	strb	r1, [r0]
	b	.L08039CD2
	.word	0x6AFC0000
	.word	0x546C080E
	.word	0x091A080E
	.byte	0x00
	.byte	0x00
.L08039CD0:
	movs	r5, #0
.L08039CD2:
	str	r5, [r7, #0x48]
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08039E98, .-func_08039E98

@ ============================================================
@ func_08039F50   stan 0x08039F50   ours 0x08039CE4 (rom 0x039CE4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039F50
	.type func_08039F50, %function
func_08039F50:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4, #0x4c]
	ldr	r1, [r4, #0x48]
	cmp	r1, #0
	beq	.L08039D00
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08039D00:
	adds	r0, r4, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A47B4
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L08039D18
	adds	r0, r4, #0
	bl	sub_08000608
.L08039D18:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6AFC
	.size func_08039F50, .-func_08039F50

@ ============================================================
@ func_08039F90   stan 0x08039F90   ours 0x08039D24 (rom 0x039D24)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08039F90
	.type func_08039F90, %function
func_08039F90:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	mov	sl, r0
	adds	r4, r1, #0
	mov	sb, r2
	mov	r8, r3
	ldr	r5, [sp, #0x68]
	ldr	r6, [sp, #0x6c]
	ldr	r7, [sp, #0x70]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x18]
	adds	r0, r4, #0
	bl	sub_080D30C8
	subs	r5, r5, r0
	str	r5, [sp, #0x3c]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x1c]
	adds	r0, r4, #0
	bl	sub_080D30C8
	subs	r0, r6, r0
	str	r0, [sp, #0x40]
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r6
	str	r0, [sp, #0x44]
	add	r0, sp, #0x34
	mov	r1, r8
	str	r1, [sp, #0x34]
	mov	r3, sb
	str	r3, [r0, #4]
	adds	r5, r7, #0
	mov	sb, r0
	cmp	r5, #0
	bge	.L08039D76
	rsbs	r7, r5, #0
.L08039D76:
	ldr	r4, [sp, #0x40]
	subs	r4, r4, r7
	mov	r8, r4
	mov	r6, sl
	adds	r6, #8
	movs	r0, #3
	ldr	r7, [sp, #0x74]
	ands	r0, r7
	lsls	r4, r0, #2
	orrs	r4, r0
	lsls	r1, r0, #4
	orrs	r4, r1
	lsls	r0, r0, #6
	orrs	r4, r0
	mov	r0, sl
	ldr	r1, [r0, #0x30]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0x3c]
	lsls	r2, r2, #2
	ldr	r0, [r0, #0x34]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r7, sp, #0x14
	mov	r1, sb
	ldr	r1, [r1, #4]
	mov	ip, r1
	mov	r3, sl
	ldr	r2, [r3, #8]
	ldr	r1, [r3, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08039DE8
	ldrh	r0, [r6, #0xc]
	mov	r1, sl
	adds	r1, #0x18
	ldr	r3, [sp, #0x44]
	str	r3, [sp]
	adds	r3, r7, #0
	str	r3, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	mov	r0, ip
	ldr	r1, [sp, #0x3c]
	mov	r2, r8
	adds	r3, r4, #0
	ldr	r4, [pc, #4]
	bl	sub_080D30D4
	b	.L08039DEA
	.word	0x030004DC
.L08039DE8:
	movs	r0, #0
.L08039DEA:
	cmp	r0, #0
	beq	.L08039E3E
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	mov	r8, r0
	cmp	r1, #0
	beq	.L08039E3E
	ldr	r1, [sp, #0x34]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A480C
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08039E1E
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A4944
	b	.L08039E38
.L08039E1E:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08039E38
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A4944
	movs	r0, #1
	strb	r0, [r4]
.L08039E38:
	movs	r0, #0
	mov	r4, r8
	strb	r0, [r4]
.L08039E3E:
	mov	r7, sl
	ldr	r0, [r7, #0x48]
	cmp	r0, #0
	beq	.L08039EC8
	cmp	r5, #0
	blt	.L08039EC8
	adds	r6, r0, #0
	mov	r5, sb
	movs	r0, #3
	ldr	r1, [sp, #0x74]
	ands	r0, r1
	lsls	r3, r0, #2
	orrs	r3, r0
	lsls	r1, r0, #4
	orrs	r3, r1
	lsls	r0, r0, #6
	orrs	r3, r0
	adds	r7, r6, #0
	adds	r7, #0x28
	ldr	r4, [r5, #4]
	mov	r8, r4
	adds	r0, r6, #0
	ldm	r0!, {r2}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08039E9C
	ldrh	r0, [r6, #0xc]
	adds	r1, r6, #0
	adds	r1, #0x10
	ldr	r4, [sp, #0x44]
	str	r4, [sp]
	str	r7, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	mov	r0, r8
	ldr	r1, [sp, #0x3c]
	ldr	r2, [sp, #0x40]
	ldr	r4, [pc, #8]
	bl	sub_080D30D4
	b	.L08039E9E
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L08039E9C:
	movs	r0, #0
.L08039E9E:
	cmp	r0, #0
	beq	.L08039EC8
	adds	r4, r6, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L08039EC8
	ldr	r1, [r5]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A480C
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A4944
	movs	r0, #0
	strb	r0, [r4]
.L08039EC8:
	add	sp, #0x48
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08039F90, .-func_08039F90

@ ============================================================
@ func_0803A144   stan 0x0803A144   ours 0x08039ED8 (rom 0x039ED8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803A144
	.type func_0803A144, %function
func_0803A144:
	push	{r4, lr}
	adds	r4, r1, #0
	lsls	r2, r2, #0x18
	lsrs	r0, r2, #0x18
	cmp	r2, #0
	bge	.L08039EEE
	movs	r0, #3
	bl	func_080AB788
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
.L08039EEE:
	ldr	r2, [pc, #0x20]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	lsls	r1, r0, #2
	adds	r1, r1, r2
	ldrh	r1, [r1]
	strh	r1, [r4, #4]
	lsls	r1, r0, #1
	adds	r1, #1
	lsls	r1, r1, #1
	adds	r1, r1, r2
	ldrh	r1, [r1]
	strh	r1, [r4, #6]
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F0F22
	.size func_0803A144, .-func_0803A144

@ ============================================================
@ func_0803A180   stan 0x0803A180   ours 0x08039F14 (rom 0x039F14)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803A180
	.type func_0803A180, %function
func_0803A180:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x48
	mov	r8, r0
	adds	r4, r1, #0
	adds	r5, r2, #0
	movs	r0, #0
	mov	sb, r0
	mov	r2, r8
	ldr	r1, [r2]
	ldr	r2, [r1]
	mov	r0, sp
	ldr	r3, [r2, #0x34]
	movs	r2, #0
	bl	sub_080D30D0
	movs	r6, #4
	ldrsh	r1, [r4, r6]
	movs	r7, #6
	ldrsh	r3, [r4, r7]
	add	r2, sp, #0x40
	adds	r0, r1, #0
	subs	r0, #8
	strh	r0, [r2]
	adds	r0, r3, #0
	subs	r0, #8
	strh	r0, [r2, #2]
	adds	r1, #8
	strh	r1, [r2, #4]
	adds	r3, #8
	strh	r3, [r2, #6]
	add	r3, sp, #0xc
	movs	r0, #0x20
	mov	ip, r0
	movs	r1, #0x21
	str	r1, [sp, #0xc]
	subs	r0, #0x41
	str	r0, [r3, #4]
	str	r0, [r3, #8]
	str	r1, [r3, #0xc]
	add	r1, sp, #0x20
	mov	r0, sp
	ldm	r0!, {r2, r6, r7}
	stm	r1!, {r2, r6, r7}
	ldr	r0, [sp, #0x40]
	ldr	r1, [sp, #0x44]
	str	r0, [sp, #0x2c]
	str	r1, [sp, #0x30]
	mov	r0, ip
	str	r0, [r3, #0x28]
	mov	r1, sb
	str	r1, [r3, #0x2c]
	str	r1, [r3, #0x30]
	movs	r0, #0x12
	ldrsb	r0, [r4, r0]
	cmp	r0, #0
	beq	.L0803A03A
	cmp	r0, #1
	bne	.L0803A03A
	ldr	r0, [r4]
	cmp	r0, #1
	beq	.L08039FC8
	cmp	r0, #1
	bgt	.L08039F9E
	cmp	r0, #0
	beq	.L08039FA8
	b	.L0803A036
.L08039F9E:
	cmp	r0, #2
	beq	.L08039FE8
	cmp	r0, #3
	beq	.L0803A008
	b	.L0803A036
.L08039FA8:
	ldr	r1, [sp, #0xc]
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	ble	.L08039FBA
	adds	r0, r3, #0
	bl	func_080AB85C
	ldr	r0, [sp, #0xc]
	b	.L08039FBC
.L08039FBA:
	adds	r0, r1, #0
.L08039FBC:
	cmp	r0, #1
	ble	.L0803A036
	ldr	r0, [r4, #0xc]
	adds	r0, r0, r5
	str	r0, [r4, #0xc]
	b	.L0803A03A
.L08039FC8:
	ldr	r1, [sp, #0x10]
	ldr	r0, [sp, #0x34]
	cmn	r1, r0
	bge	.L08039FD8
	adds	r0, r3, #0
	bl	func_080AB8D0
	ldr	r1, [sp, #0x10]
.L08039FD8:
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	bge	.L0803A036
	ldr	r0, [r4, #0xc]
	subs	r0, r0, r5
	str	r0, [r4, #0xc]
	b	.L0803A03A
.L08039FE8:
	ldr	r1, [sp, #0x14]
	ldr	r0, [sp, #0x34]
	cmn	r1, r0
	bge	.L08039FF8
	adds	r0, r3, #0
	bl	func_080AB948
	ldr	r1, [sp, #0x14]
.L08039FF8:
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	bge	.L0803A036
	ldr	r0, [r4, #8]
	subs	r0, r0, r5
	str	r0, [r4, #8]
	b	.L0803A03A
.L0803A008:
	ldr	r1, [sp, #0x18]
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	ble	.L0803A01A
	adds	r0, r3, #0
	bl	func_080AB9C4
	ldr	r0, [sp, #0x18]
	b	.L0803A01C
.L0803A01A:
	adds	r0, r1, #0
.L0803A01C:
	cmp	r0, #1
	ble	.L0803A036
	ldr	r0, [r4, #8]
	adds	r0, r0, r5
	str	r0, [r4, #8]
	asrs	r0, r0, #0x10
	movs	r1, #0x91
	lsls	r1, r1, #2
	cmp	r0, r1
	ble	.L0803A03A
	movs	r0, #0x91
	lsls	r0, r0, #0x12
	str	r0, [r4, #8]
.L0803A036:
	movs	r0, #0
	strh	r0, [r4, #0x10]
.L0803A03A:
	movs	r2, #0xa
	ldrsh	r0, [r4, r2]
	strh	r0, [r4, #4]
	movs	r6, #0xe
	ldrsh	r0, [r4, r6]
	strh	r0, [r4, #6]
	mov	r1, r8
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L0803A066
	mov	r0, r8
	adds	r0, #0x30
	bl	func_0805E8F0
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L0803A06A
	mov	r1, r8
	adds	r1, #0x44
	movs	r0, #1
	b	.L0803A068
.L0803A066:
	movs	r0, #0
.L0803A068:
	strb	r0, [r1]
.L0803A06A:
	ldrh	r0, [r4, #0x10]
	subs	r0, #1
	strh	r0, [r4, #0x10]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L0803A0A4
	movs	r0, #3
	bl	func_080AB788
	lsls	r0, r0, #0x10
	asrs	r1, r0, #0x10
	cmp	r1, #3
	bne	.L0803A08A
	movs	r0, #0
	strb	r0, [r4, #0x12]
	b	.L0803A096
.L0803A08A:
	movs	r0, #1
	strb	r0, [r4, #0x12]
	ldr	r0, [r4]
	bl	func_080AB7A4
	str	r0, [r4]
.L0803A096:
	movs	r0, #0x1f
	bl	func_080AB788
	adds	r0, #0x10
	strh	r0, [r4, #0x10]
	movs	r7, #1
	mov	sb, r7
.L0803A0A4:
	mov	r0, sb
	add	sp, #0x48
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803A180, .-func_0803A180

@ ============================================================
@ func_0803A320   stan 0x0803A320   ours 0x0803A0B4 (rom 0x03A0B4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803A320
	.type func_0803A320, %function
func_0803A320:
	ldr	r0, [pc, #0xc]
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0xf
	adds	r1, r1, r0
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	bx	lr
	movs	r0, r0
	.word	0x080F0F32
	.size func_0803A320, .-func_0803A320

@ ============================================================
@ func_0803A334   stan 0x0803A334   ours 0x0803A0C8 (rom 0x03A0C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803A334
	.type func_0803A334, %function
func_0803A334:
	ldr	r2, [pc, #0x14]
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	adds	r1, #0x40
	movs	r0, #0xff
	ands	r1, r0
	lsls	r1, r1, #1
	adds	r1, r1, r2
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	bx	lr
	movs	r0, r0
	.word	0x080F0F32
	.size func_0803A334, .-func_0803A334

@ ============================================================
@ func_0803A350   stan 0x0803A350   ours 0x0803A0E4 (rom 0x03A0E4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803A350
	.type func_0803A350, %function
func_0803A350:
	push	{r4, r5, r6, lr}
	adds	r6, r1, #0
	ldr	r0, [r0]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0803A116
.L0803A100:
	ldr	r0, [r4]
	bl	func_08008CD0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803A110
	ldr	r0, [r4]
	b	.L0803A11A
.L0803A110:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0803A100
.L0803A116:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0803A11A:
	lsls	r1, r6, #0x10
	lsrs	r1, r1, #0x10
	bl	func_08008B6C
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0803A350, .-func_0803A350

@ ============================================================
@ func_0803A394   stan 0x0803A394   ours 0x0803A128 (rom 0x03A128)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803A394
	.type func_0803A394, %function
func_0803A394:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r8, r1
	adds	r5, r2, #0
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	mov	sb, r3
	ldr	r7, [pc, #0x34]
	cmp	r3, #0
	bne	.L0803A148
	ldr	r7, [pc, #0x34]
.L0803A148:
	movs	r0, #4
	mov	sl, r0
	mov	r1, sb
	cmp	r1, #0
	bne	.L0803A156
	movs	r2, #0xa
	mov	sl, r2
.L0803A156:
	movs	r0, #0x63
	bl	func_080AB788
	lsls	r0, r0, #0x10
	lsrs	r4, r0, #0x10
	movs	r3, #0
	str	r3, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	mov	ip, r0
	cmp	r5, #1
	beq	.L0803A190
	cmp	r5, #1
	bgt	.L0803A180
	cmp	r5, #0
	beq	.L0803A18A
	b	.L0803A1A0
	.word	0x080F1164
	.word	0x080F1132
.L0803A180:
	cmp	r5, #2
	beq	.L0803A196
	cmp	r5, #3
	beq	.L0803A19C
	b	.L0803A1A0
.L0803A18A:
	movs	r1, #0
	mov	ip, r1
	b	.L0803A1A0
.L0803A190:
	movs	r2, #1
	mov	ip, r2
	b	.L0803A1A0
.L0803A196:
	movs	r3, #2
	mov	ip, r3
	b	.L0803A1A0
.L0803A19C:
	movs	r5, #3
	mov	ip, r5
.L0803A1A0:
	movs	r3, #0
	cmp	r3, sl
	bge	.L0803A1EC
	lsls	r0, r4, #0x10
	asrs	r0, r0, #0x10
	mov	r2, ip
	adds	r1, r7, r2
	ldrb	r1, [r1]
	cmp	r0, r1
	bge	.L0803A1BC
	str	r3, [sp]
	ldrb	r5, [r7, #4]
	str	r5, [sp, #4]
	b	.L0803A1EC
.L0803A1BC:
	lsls	r0, r3, #2
	adds	r0, r0, r3
	adds	r0, r0, r7
	add	r0, ip
	ldrb	r0, [r0]
	subs	r0, r4, r0
	lsls	r0, r0, #0x10
	lsrs	r4, r0, #0x10
	adds	r3, #1
	cmp	r3, sl
	bge	.L0803A1EC
	lsls	r0, r4, #0x10
	asrs	r0, r0, #0x10
	lsls	r1, r3, #2
	adds	r1, r1, r3
	adds	r2, r1, r7
	mov	r5, ip
	adds	r1, r2, r5
	ldrb	r1, [r1]
	cmp	r0, r1
	bge	.L0803A1BC
	str	r3, [sp]
	ldrb	r2, [r2, #4]
	str	r2, [sp, #4]
.L0803A1EC:
	ldr	r0, [sp]
	cmp	r0, #0
	beq	.L0803A1FC
	mov	r1, sb
	cmp	r1, #0
	beq	.L0803A1FC
	adds	r0, #9
	str	r0, [sp]
.L0803A1FC:
	ldr	r2, [sp, #4]
	cmp	r2, #1
	ble	.L0803A20E
	adds	r0, r2, #0
	subs	r0, #1
	bl	func_080AB788
	adds	r0, #1
	str	r0, [sp, #4]
.L0803A20E:
	ldr	r3, [sp, #4]
	cmp	r3, #0
	bgt	.L0803A216
	b	.L0803A516
.L0803A216:
	movs	r0, #0xc4
	lsls	r0, r0, #1
	bl	func_080AB788
	adds	r5, r0, #0
	adds	r5, #0xb8
	cmp	r5, #0xef
	bgt	.L0803A234
	movs	r0, #0x38
	bl	func_080AB788
	movs	r1, #0xf8
	lsls	r1, r1, #1
	adds	r7, r0, r1
	b	.L0803A240
.L0803A234:
	movs	r0, #0x30
	bl	func_080AB788
	movs	r2, #0x8a
	lsls	r2, r2, #2
	adds	r7, r0, r2
.L0803A240:
	ldr	r0, [sp]
	subs	r0, #1
	cmp	r0, #0xb
	bls	.L0803A24A
	b	.L0803A50A
.L0803A24A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0803A258
	.word	0x0803A288
	.word	0x0803A2F0
	.word	0x0803A30C
	.word	0x0803A32C
	.word	0x0803A34C
	.word	0x0803A39C
	.word	0x0803A404
	.word	0x0803A424
	.word	0x0803A444
	.word	0x0803A464
	.word	0x0803A484
	.word	0x0803A4A4
	.word	0xF7C62064
	.word	0x1C04F9A3
	.word	0x4A154641
	.word	0xF7FF2301
	.word	0x4814FCC9
	.word	0x210064E0
	.word	0x1C226521
	.word	0x23003254
	.word	0x1C258015
	.word	0x802F3556
	.word	0x30601C20
	.word	0x30028001
	.word	0x23007003
	.word	0x04005ED0
	.word	0x210065A0
	.word	0x04005E68
	.word	0x1C3165E0
	.word	0x68B03108
	.word	0xD9002802
	.word	0x0080E119
	.word	0x18083004
	.word	0xD1002800
	.word	0x6004E110
	.word	0x0000E10E
	.word	0x000009B6
	.word	0x080E6AE4
	.word	0xF7C62064
	.word	0x1C04F96F
	.word	0x22104641
	.word	0xF7FF2301
	.word	0x4801FC95
	.word	0x0000E7CA
	.word	0x080E6ACC
	.word	0xF7C62064
	.word	0x1C04F961
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FC87
	.word	0x0000E7BC
	.word	0x000003DB
	.word	0x080E6AB4
	.word	0xF7C62064
	.word	0x1C04F951
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FC77
	.word	0x0000E7AC
	.word	0x00000806
	.word	0x080E6A9C
	.word	0xF7C6206C
	.word	0x1C04F941
	.word	0x4A0F4641
	.word	0xF7FF2301
	.word	0x480EFC67
	.word	0x210064E0
	.word	0x1C226521
	.word	0x23003254
	.word	0x1C258015
	.word	0x802F3556
	.word	0x30601C20
	.word	0x30028001
	.word	0x23007003
	.word	0x04005ED0
	.word	0x220065A0
	.word	0x04005EA8
	.word	0x66A165E0
	.word	0x0000E79B
	.word	0x00000202
	.word	0x080E6A84
	.word	0xF7C62088
	.word	0x1C05F919
	.word	0x22A94641
	.word	0x23010092
	.word	0xFC3EF7FF
	.word	0x64E84813
	.word	0x652C2400
	.word	0x31501C29
	.word	0x22011C28
	.word	0xF7FF4252
	.word	0x1C29FD89
	.word	0x70083178
	.word	0x20FF3101
	.word	0x1C287008
	.word	0x21003060
	.word	0x30028004
	.word	0x380E7001
	.word	0x5EC02300
	.word	0x65A80400
	.word	0x30561C28
	.word	0x5E402100
	.word	0x65E80400
	.word	0x31841C29
	.word	0x700820F8
	.word	0x0000E077
	.word	0x080E6A6C
	.word	0xF7C62064
	.word	0x1C04F8E5
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FC0B
	.word	0x0000E740
	.word	0x0000087B
	.word	0x080E6A54
	.word	0xF7C62064
	.word	0x1C04F8D5
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FBFB
	.word	0x0000E730
	.word	0x0000065C
	.word	0x080E6A3C
	.word	0xF7C62064
	.word	0x1C04F8C5
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FBEB
	.word	0x0000E720
	.word	0x000008F9
	.word	0x080E6A24
	.word	0xF7C62064
	.word	0x1C04F8B5
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FBDB
	.word	0x0000E710
	.word	0x000009A9
	.word	0x080E6A0C
	.word	0xF7C62064
	.word	0x1C04F8A5
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FBCB
	.word	0x0000E700
	.word	0x000008FD
	.word	0x080E69F4
	.word	0xF7C62064
	.word	0x1C05F895
	.word	0x22154641
	.word	0xF7FF2300
	.word	0x481CFBBB
	.word	0x240064E8
	.word	0x1C29652C
	.word	0x1C283150
	.word	0x42522201
	.word	0xFD06F7FF
	.word	0x30601C28
	.word	0x80042100
	.word	0x70013002
	.word	0x2200380E
	.word	0x04005E80
	.word	0x1C2865A8
	.word	0x23003056
	.word	0x04005EC0
	.word	0x1C3165E8
	.word	0x68B03108
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6005D000
	.word	0x300168B0
	.byte	0xB0
	.byte	0x60
.L0803A50A:
	ldr	r5, [sp, #4]
	subs	r5, #1
	str	r5, [sp, #4]
	cmp	r5, #0
	ble	.L0803A516
	b	.L0803A216
.L0803A516:
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E69DC
	.size func_0803A394, .-func_0803A394

@ ============================================================
@ func_0803A798   stan 0x0803A798   ours 0x0803A52C (rom 0x03A52C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803A798
	.type func_0803A798, %function
func_0803A798:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r8, r1
	movs	r0, #0x20
	bl	sub_080005D4
	adds	r5, r0, #0
	mov	r1, sp
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x48]
	adds	r0, r3, #0
	ands	r0, r2
	strh	r0, [r1]
	ldrb	r4, [r1, #1]
	movs	r2, #3
	adds	r0, r2, #0
	ands	r0, r4
	strb	r0, [r1, #1]
	ldrh	r4, [r1, #2]
	adds	r0, r3, #0
	ands	r0, r4
	strh	r0, [r1, #2]
	ldrb	r0, [r1, #3]
	ands	r2, r0
	strb	r2, [r1, #3]
	ldrh	r0, [r1, #4]
	ands	r3, r0
	strh	r3, [r1, #4]
	adds	r0, r5, #0
	adds	r1, r6, #0
	mov	r2, sp
	bl	sub_0801FB0C
	ldr	r0, [pc, #0x1c]
	str	r0, [r5, #0x14]
	mov	r0, r8
	str	r0, [r5, #0x18]
	movs	r0, #1
	strb	r0, [r5, #0x1c]
	adds	r0, r5, #0
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x080E69A8
	.word	0x21103030
	.word	0x47705E40
	.word	0x82013030
	.word	0x00004770
	.size func_0803A798, .-func_0803A798

@ ============================================================
@ sub_0803A5A8   no stan match   ours 0x0803A5A8 (rom 0x03A5A8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803A5A8
	.type sub_0803A5A8, %function
sub_0803A5A8:
	push	{lr}
	adds	r0, #0x30
	bl	func_0805E894
	pop	{r1}
	bx	r1
	.word	0x1C01B500
	.word	0x22003130
	.word	0x280089C8
	.word	0x2010D004
	.word	0x42485E09
	.word	0x0FC24308
	.word	0xBC021C10
	.word	0x00004708
	.size sub_0803A5A8, .-sub_0803A5A8

@ ============================================================
@ sub_0803A5D4   no stan match   ours 0x0803A5D4 (rom 0x03A5D4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803A5D4
	.type sub_0803A5D4, %function
sub_0803A5D4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L0803A5F8
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E8F0
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L0803A5FC
	adds	r1, r4, #0
	adds	r1, #0x44
	movs	r0, #1
	b	.L0803A5FA
.L0803A5F8:
	movs	r0, #0
.L0803A5FA:
	strb	r0, [r1]
.L0803A5FC:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size sub_0803A5D4, .-sub_0803A5D4

@ ============================================================
@ sub_0803A604   no stan match   ours 0x0803A604 (rom 0x03A604)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803A604
	.type sub_0803A604, %function
sub_0803A604:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L0803A62C
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E860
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
.L0803A62C:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x47706800
	.size sub_0803A604, .-sub_0803A604
