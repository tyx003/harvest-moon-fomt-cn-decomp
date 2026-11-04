@ reconstruction of code_entities_080320DC.s
@ functions: 42   rom range: 0x0321C0 - 0x035114
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_080321C0   stan 0x0803242C   ours 0x080321C0 (rom 0x0321C0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080321C0
	.type func_080321C0, %function
func_080321C0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r3, r0, #0
	mov	r8, r1
	ldrh	r0, [r3, #0x24]
	cmp	r0, #0
	beq	.L080321D4
	subs	r0, #1
	b	.L080321D6
.L080321D4:
	ldrh	r0, [r3, #0x26]
.L080321D6:
	strh	r0, [r3, #0x24]
	ldr	r4, [r3, #0x28]
	cmp	r4, #0
	beq	.L0803223A
	movs	r2, #0
	adds	r0, r3, #0
	adds	r0, #0x2e
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080321EC
	movs	r2, #1
.L080321EC:
	mov	ip, r2
	cmp	r2, #0
	beq	.L080321F6
	ldr	r2, [r3, #8]
	b	.L080321F8
.L080321F6:
	ldr	r2, [r3, #0xc]
.L080321F8:
	asrs	r5, r2, #0x10
	movs	r0, #0x2c
	ldrsh	r6, [r3, r0]
	subs	r0, r6, r5
	adds	r7, r0, #0
	cmp	r0, #0
	bne	.L0803220A
	str	r0, [r3, #0x28]
	b	.L0803223A
.L0803220A:
	adds	r1, r2, r4
	cmp	r0, #0
	bgt	.L08032212
	subs	r1, r2, r4
.L08032212:
	adds	r2, r1, #0
	asrs	r0, r2, #0x10
	cmp	r0, r5
	beq	.L0803222E
	subs	r0, r6, r0
	cmp	r7, #0
	ble	.L08032226
	cmp	r0, #0
	ble	.L0803222A
	b	.L0803222E
.L08032226:
	cmp	r0, #0
	blt	.L0803222E
.L0803222A:
	movs	r0, #0
	str	r0, [r3, #0x28]
.L0803222E:
	mov	r0, ip
	cmp	r0, #0
	beq	.L08032238
	str	r2, [r3, #8]
	b	.L0803223A
.L08032238:
	str	r2, [r3, #0xc]
.L0803223A:
	adds	r0, r3, #0
	mov	r1, r8
	bl	sub_0801FBF4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x47702000
	.size func_080321C0, .-func_080321C0

@ ============================================================
@ func_08032250   stan 0x080324BC   ours 0x08032250 (rom 0x032250)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08032250
	.type func_08032250, %function
func_08032250:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	mov	sb, r3
	add	r0, sp, #0x34
	ldrb	r0, [r0]
	mov	r8, r0
	str	r4, [r7]
	ldr	r0, [pc, #0x84]
	str	r0, [r7, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	sub_080D30C8
	adds	r1, r0, #0
	ldrh	r2, [r4, #0x22]
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	adds	r2, r2, r0
	ldr	r3, [r4]
	adds	r0, r7, #0
	adds	r0, #8
	str	r5, [sp]
	mov	r5, sb
	str	r5, [sp, #4]
	add	r5, sp, #8
	mov	r6, r8
	strb	r6, [r5]
	bl	func_080A4438
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x6c]
	bl	sub_080D30C8
	adds	r1, r0, #0
	ldr	r3, [r4]
	adds	r0, r7, #0
	adds	r0, #0x48
	movs	r2, #2
	str	r2, [sp]
	movs	r2, #0xe
	str	r2, [sp, #4]
	movs	r2, #0
	strb	r2, [r5]
	movs	r2, #0
	bl	func_080A4438
	adds	r0, r7, #0
	adds	r0, #0x88
	movs	r1, #0
	add	r2, sp, #0x28
	ldrb	r2, [r2]
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	adds	r0, #1
	ldr	r3, [sp, #0x2c]
	lsls	r6, r3, #2
	strb	r6, [r0]
	adds	r0, #1
	add	r5, sp, #0x30
	ldrb	r5, [r5]
	strb	r5, [r0]
	adds	r0, r7, #0
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E5CF4
	.size func_08032250, .-func_08032250

@ ============================================================
@ func_080322F4   stan 0x08032560   ours 0x080322F4 (rom 0x0322F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080322F4
	.type func_080322F4, %function
func_080322F4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r5, r1, #0
	adds	r4, r2, #0
	mov	sb, r3
	ldr	r6, [sp, #0x30]
	add	r0, sp, #0x40
	ldrb	r0, [r0]
	mov	r8, r0
	str	r5, [r7]
	ldr	r0, [pc, #0x88]
	str	r0, [r7, #4]
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	sub_080D30C8
	adds	r1, r0, #0
	ldrh	r2, [r5, #0x22]
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	adds	r2, r2, r0
	ldr	r3, [r5]
	adds	r0, r7, #0
	adds	r0, #8
	str	r4, [sp]
	mov	r4, sb
	str	r4, [sp, #4]
	str	r6, [sp, #8]
	add	r4, sp, #0xc
	mov	r6, r8
	strb	r6, [r4]
	bl	func_080A43D8
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x6c]
	bl	sub_080D30C8
	adds	r1, r0, #0
	ldr	r3, [r5]
	adds	r0, r7, #0
	adds	r0, #0x48
	movs	r2, #2
	str	r2, [sp]
	movs	r2, #0xe
	str	r2, [sp, #4]
	add	r4, sp, #8
	movs	r2, #0
	strb	r2, [r4]
	movs	r2, #0
	bl	func_080A4438
	adds	r0, r7, #0
	adds	r0, #0x88
	movs	r1, #0
	add	r2, sp, #0x34
	ldrb	r2, [r2]
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	adds	r0, #1
	ldr	r3, [sp, #0x38]
	lsls	r3, r3, #2
	str	r3, [sp, #0x10]
	strb	r3, [r0]
	adds	r0, #1
	add	r6, sp, #0x3c
	ldrb	r6, [r6]
	strb	r6, [r0]
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E5CF4
	.size func_080322F4, .-func_080322F4

@ ============================================================
@ func_080323A0   stan 0x0803260C   ours 0x080323A0 (rom 0x0323A0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080323A0
	.type func_080323A0, %function
func_080323A0:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080323C4
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080323C8
	adds	r1, r4, #0
	adds	r1, #0x44
	movs	r0, #1
	b	.L080323C6
.L080323C4:
	movs	r0, #0
.L080323C6:
	strb	r0, [r1]
.L080323C8:
	adds	r1, r4, #0
	adds	r1, #0x8a
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r5, r0, #0x1e
	adds	r6, r1, #0
	cmp	r5, #0
	beq	.L0803241E
	movs	r7, #0
	subs	r1, #3
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080323FE
	adds	r0, r4, #0
	adds	r0, #0x70
	bl	func_0805E634
	adds	r2, r0, #0
	lsls	r0, r2, #0x1e
	cmp	r0, #0
	bge	.L080323FA
	adds	r1, r4, #0
	adds	r1, #0x84
	movs	r0, #1
	strb	r0, [r1]
.L080323FA:
	adds	r0, r2, #0
	b	.L08032404
.L080323FE:
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #2
.L08032404:
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L08032410
	cmp	r5, #2
	beq	.L08032410
	movs	r7, #1
.L08032410:
	cmp	r7, #0
	beq	.L0803241E
	ldrb	r1, [r6]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r6]
.L0803241E:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080323A0, .-func_080323A0

@ ============================================================
@ func_08032424   stan 0x08032690   ours 0x08032424 (rom 0x032424)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08032424
	.type func_08032424, %function
func_08032424:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	adds	r6, r0, #0
	mov	sl, r1
	ldr	r0, [r6]
	mov	r8, r0
	ldr	r1, [r0]
	str	r1, [sp, #0x3c]
	movs	r2, #0xa
	ldrsh	r1, [r0, r2]
	mov	r3, sl
	movs	r4, #0xc
	ldrsh	r0, [r3, r4]
	subs	r1, r1, r0
	str	r1, [sp, #0x40]
	mov	r0, r8
	movs	r2, #0xe
	ldrsh	r1, [r0, r2]
	movs	r4, #0xe
	ldrsh	r0, [r3, r4]
	subs	r0, r1, r0
	str	r0, [sp, #0x44]
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r1
	str	r0, [sp, #0x48]
	add	r2, sp, #0x34
	ldr	r0, [r3]
	ldr	r1, [r3, #8]
	str	r0, [sp, #0x34]
	str	r1, [r2, #4]
	adds	r0, r6, #0
	adds	r0, #0x8a
	ldrb	r1, [r0]
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #0
	beq	.L08032556
	cmp	r0, #0
	blt	.L08032556
	cmp	r0, #2
	bgt	.L08032556
	mov	r0, r8
	adds	r0, #0x20
	ldrb	r0, [r0]
	lsrs	r1, r1, #2
	lsls	r1, r1, #4
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x68]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	movs	r3, #2
	ldrsh	r1, [r1, r3]
	adds	r5, r6, #0
	adds	r5, #0x48
	ldr	r4, [sp, #0x40]
	adds	r0, r4, r0
	str	r0, [sp, #0x4c]
	ldr	r0, [sp, #0x44]
	adds	r0, r0, r1
	mov	sb, r0
	adds	r0, r6, #0
	adds	r0, #0x70
	ldr	r1, [r6, #0x70]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x74]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r7, sp, #0x14
	ldr	r3, [sp, #0x38]
	ldr	r2, [r6, #0x48]
	ldr	r1, [r6, #0x50]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08032500
	ldrh	r0, [r5, #0xc]
	adds	r1, r6, #0
	adds	r1, #0x58
	ldr	r4, [sp, #0x48]
	str	r4, [sp]
	adds	r4, r7, #0
	str	r4, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	ldr	r1, [sp, #0x4c]
	mov	r2, sb
	movs	r3, #0x55
	ldr	r4, [pc, #8]
	bl	sub_080D30D4
	b	.L08032502
	.word	0x080F0B88
	.word	0x030004DC
.L08032500:
	movs	r0, #0
.L08032502:
	cmp	r0, #0
	beq	.L08032556
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	mov	sb, r0
	cmp	r1, #0
	beq	.L08032556
	ldr	r1, [sp, #0x34]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08032536
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L08032550
.L08032536:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08032550
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L08032550:
	movs	r0, #0
	mov	r1, sb
	strb	r0, [r1]
.L08032556:
	adds	r0, r6, #0
	adds	r0, #0x8b
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L08032580
	cmp	r0, #1
	ble	.L08032568
	cmp	r0, #2
	beq	.L08032584
.L08032568:
	mov	r0, r8
	adds	r0, #0x21
	ldrb	r0, [r0]
	movs	r1, #3
	ands	r0, r1
	lsls	r4, r0, #2
	orrs	r4, r0
	lsls	r1, r0, #4
	orrs	r4, r1
	lsls	r0, r0, #6
	orrs	r4, r0
	b	.L08032586
.L08032580:
	movs	r4, #0x19
	b	.L08032586
.L08032584:
	movs	r4, #0x1a
.L08032586:
	adds	r5, r6, #0
	adds	r5, #8
	add	r2, sp, #0x34
	mov	r8, r2
	ldr	r1, [r6, #0x30]
	ldr	r3, [r1]
	ldrh	r2, [r6, #0x3c]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x34]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r7, sp, #0x14
	mov	r3, r8
	ldr	r3, [r3, #4]
	mov	sb, r3
	ldr	r2, [r6, #8]
	ldr	r1, [r6, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080325E0
	ldrh	r0, [r5, #0xc]
	adds	r1, r6, #0
	adds	r1, #0x18
	ldr	r3, [sp, #0x48]
	str	r3, [sp]
	adds	r3, r7, #0
	str	r3, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	mov	r0, sb
	ldr	r1, [sp, #0x40]
	ldr	r2, [sp, #0x44]
	adds	r3, r4, #0
	ldr	r4, [pc, #4]
	bl	sub_080D30D4
	b	.L080325E2
	.word	0x030004DC
.L080325E0:
	movs	r0, #0
.L080325E2:
	cmp	r0, #0
	beq	.L08032638
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	mov	sb, r0
	cmp	r1, #0
	beq	.L08032638
	mov	r4, r8
	ldr	r1, [r4]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08032618
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L08032632
.L08032618:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08032632
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L08032632:
	movs	r0, #0
	mov	r1, sb
	strb	r0, [r1]
.L08032638:
	adds	r0, r6, #0
	adds	r0, #0x88
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L0803265A
	cmp	r0, #1
	bgt	.L0803264C
	cmp	r0, #0
	beq	.L08032656
	b	.L0803265A
.L0803264C:
	cmp	r0, #2
	beq	.L0803265E
	cmp	r0, #3
	bne	.L0803265A
	b	.L08032684
.L08032656:
	movs	r4, #0
	b	.L08032660
.L0803265A:
	movs	r4, #1
	b	.L08032660
.L0803265E:
	movs	r4, #2
.L08032660:
	ldr	r2, [sp, #0x3c]
	ldr	r0, [r2]
	ldr	r1, [r0, #0x58]
	adds	r0, r2, #0
	bl	sub_080D30C8
	mov	r3, sl
	ldr	r1, [r3, #8]
	adds	r2, r6, #0
	adds	r2, #0x89
	movs	r3, #0
	ldrsb	r3, [r2, r3]
	ldr	r2, [sp, #0x44]
	adds	r3, r2, r3
	str	r4, [sp]
	ldr	r2, [sp, #0x40]
	bl	func_0803ABEC
.L08032684:
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08032424, .-func_08032424

@ ============================================================
@ func_08032694   stan 0x08032900   ours 0x08032694 (rom 0x032694)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08032694
	.type func_08032694, %function
func_08032694:
	push	{lr}
	cmp	r0, #2
	bne	.L080326C0
	ldr	r0, [pc, #0x18]
	adds	r1, r1, r0
	ldr	r0, [pc, #0x18]
	cmp	r1, r0
	bhi	.L080326BC
	cmp	r2, #0xaf
	ble	.L080326BC
	subs	r0, #0x60
	cmp	r2, r0
	bgt	.L080326BC
	movs	r0, #1
	b	.L080326C2
	.word	0xFEF00000
	.word	0x02AFFFFF
	.byte	0x00
	.byte	0x00
.L080326BC:
	movs	r0, #2
	b	.L080326C2
.L080326C0:
	movs	r0, #0
.L080326C2:
	pop	{r1}
	bx	r1
	.size func_08032694, .-func_08032694

@ ============================================================
@ func_080326C8   stan 0x08032934   ours 0x080326C8 (rom 0x0326C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080326C8
	.type func_080326C8, %function
func_080326C8:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r2, #0
	ldrh	r0, [r4, #8]
	str	r0, [sp]
	adds	r0, r5, #0
	movs	r3, #2
	bl	sub_08031E70
	ldr	r0, [pc, #0xc]
	str	r0, [r5, #0x14]
	str	r4, [r5, #0x30]
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E5C68
	.word	0xB082B570
	.word	0x1C0E1C05
	.word	0x61684811
	.word	0x46686B2C
	.word	0xF7FF1C29
	.word	0x4668FBFF
	.word	0xC406C806
	.word	0x6B288C69
	.word	0x480C8101
	.word	0x69296168
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFCD2F0A0
	.word	0x40302001
	.word	0xD0022800
	.word	0xF7CD1C28
	.word	0xB002FF69
	.word	0xBC01BC70
	.word	0x00004700
	.word	0x080E5C68
	.word	0x080E5690
	.word	0x1C04B510
	.word	0xF7CD208C
	.word	0x1C21FF41
	.word	0xF81EF000
	.word	0xBC02BC10
	.word	0x00004708
	.word	0x89406B00
	.word	0x00004770
	.word	0x81416B00
	.word	0x00004770
	.size func_080326C8, .-func_080326C8

@ ============================================================
@ sub_08032770   no stan match   ours 0x08032770 (rom 0x032770)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08032770
	.type sub_08032770, %function
sub_08032770:
	push	{r4, lr}
	movs	r3, #0xa
	ldrsh	r2, [r1, r3]
	movs	r4, #0xe
	ldrsh	r3, [r1, r4]
	subs	r1, r2, #7
	strh	r1, [r0]
	adds	r1, r3, #0
	subs	r1, #0xa
	strh	r1, [r0, #2]
	adds	r2, #7
	strh	r2, [r0, #4]
	adds	r3, #4
	strh	r3, [r0, #6]
	pop	{r4}
	pop	{r2}
	bx	r2
	.size sub_08032770, .-sub_08032770

@ ============================================================
@ func_08032794   stan 0x08032A00   ours 0x08032794 (rom 0x032794)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08032794
	.type func_08032794, %function
func_08032794:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #1
	str	r0, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	add	r2, sp, #0xc
	strb	r0, [r2]
	adds	r0, r4, #0
	movs	r2, #6
	movs	r3, #0x20
	bl	func_08032250
	ldr	r0, [pc, #0xc]
	str	r0, [r4, #4]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E5CA4
	.size func_08032794, .-func_08032794

@ ============================================================
@ func_080327C4   stan 0x08032A30   ours 0x080327C4 (rom 0x0327C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080327C4
	.type func_080327C4, %function
func_080327C4:
	push	{lr}
	adds	r1, r0, #0
	ldrh	r0, [r1, #0x24]
	cmp	r0, #0
	beq	.L080327D2
	subs	r0, #1
	b	.L080327D4
.L080327D2:
	ldrh	r0, [r1, #0x26]
.L080327D4:
	strh	r0, [r1, #0x24]
	ldr	r2, [r1, #0x10]
	cmp	r2, #0
	beq	.L080327E6
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	sub_080D30C8
.L080327E6:
	pop	{r0}
	bx	r0
	.size func_080327C4, .-func_080327C4

@ ============================================================
@ sub_080327EC   no stan match   ours 0x080327EC (rom 0x0327EC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080327EC
	.type sub_080327EC, %function
sub_080327EC:
	push	{lr}
	adds	r0, #0x30
	bl	func_0805E5D8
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
	.word	0x78003044
	.word	0x00004770
	.word	0x7001308B
	.word	0x00004770
	.word	0x70013089
	.word	0x00004770
	.word	0x70013088
	.word	0x00004770
	.word	0x7802308A
	.word	0x42492104
	.word	0x70014011
	.word	0x00004770
	.size sub_080327EC, .-sub_080327EC

@ ============================================================
@ sub_08032848   no stan match   ours 0x08032848 (rom 0x032848)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08032848
	.type sub_08032848, %function
sub_08032848:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	lsls	r4, r2, #0x18
	lsrs	r4, r4, #0x18
	adds	r0, #0x70
	bl	func_0805E5A4
	adds	r0, r5, #0
	adds	r0, #0x84
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	movs	r3, #1
	cmp	r4, #0
	beq	.L08032870
	movs	r3, #2
.L08032870:
	adds	r2, r5, #0
	adds	r2, #0x8a
	ldrb	r1, [r2]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r2]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0089308A
	.word	0x22037803
	.word	0x430A401A
	.word	0x47707002
	.size sub_08032848, .-sub_08032848

@ ============================================================
@ sub_08032898   no stan match   ours 0x08032898 (rom 0x032898)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08032898
	.type sub_08032898, %function
sub_08032898:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x30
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
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x47708C80
	.size sub_08032898, .-sub_08032898

@ ============================================================
@ sub_080328C0   no stan match   ours 0x080328C0 (rom 0x0328C0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080328C0
	.type sub_080328C0, %function
sub_080328C0:
	push	{lr}
	movs	r1, #0
	ldrh	r0, [r0, #0x24]
	cmp	r0, #0
	bne	.L080328CC
	movs	r1, #1
.L080328CC:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.word	0x00004770
	.size sub_080328C0, .-sub_080328C0

@ ============================================================
@ sub_080328D8   no stan match   ours 0x080328D8 (rom 0x0328D8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080328D8
	.type sub_080328D8, %function
sub_080328D8:
	push	{lr}
	adds	r2, r0, #0
	ldrh	r0, [r2, #0x22]
	cmp	r0, r1
	beq	.L080328E8
	adds	r0, r2, #0
	bl	sub_08031F44
.L080328E8:
	pop	{r0}
	bx	r0
	.word	0x47708C40
	.word	0x30208C41
	.word	0x18097800
	.word	0x47701C08
	.size sub_080328D8, .-sub_080328D8

@ ============================================================
@ sub_080328FC   no stan match   ours 0x080328FC (rom 0x0328FC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080328FC
	.type sub_080328FC, %function
sub_080328FC:
	push	{lr}
	adds	r2, r0, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r1
	beq	.L0803290E
	adds	r0, r2, #0
	bl	sub_08031F2C
.L0803290E:
	pop	{r0}
	bx	r0
	.word	0x78003020
	.word	0x00004770
	.word	0x5E81220E
	.word	0x02002080
	.word	0x47701A40
	.word	0x70013021
	.word	0x00004770
	.word	0x78003021
	.word	0x00004770
	.word	0x477061C1
	.word	0x477069C0
	.word	0x47706181
	.word	0x47706980
	.size sub_080328FC, .-sub_080328FC

@ ============================================================
@ func_08032948   stan 0x08032BB4   ours 0x08032948 (rom 0x032948)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08032948
	.type func_08032948, %function
func_08032948:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	str	r0, [sp, #0x28]
	str	r1, [sp, #0x2c]
	mov	sl, r2
	str	r3, [sp, #0x30]
	mov	r2, sp
	ldrb	r1, [r2]
	movs	r4, #0x10
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	ands	r0, r1
	strb	r0, [r2]
	movs	r0, #0
	str	r0, [sp, #0x34]
	ldr	r1, [sp, #0x30]
	cmp	r1, #0x25
	beq	.L08032976
	b	.L08032BB0
.L08032976:
	ldr	r2, [sp, #0x2c]
	ldr	r3, [pc, #0x48]
	adds	r7, r2, r3
	adds	r0, r7, #0
	bl	sub_0800CE4C
	cmp	r0, #0
	bne	.L08032988
	b	.L08032BB0
.L08032988:
	movs	r6, #0
	str	r6, [sp, #0x38]
	adds	r0, r7, #0
	bl	sub_0800CE7C
	mov	sb, r0
	ldr	r0, [sp, #0x34]
	cmp	r0, sb
	bhs	.L08032A3A
	add	r1, sp, #0x14
	mov	r8, r1
.L0803299E:
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	sub_0800D194
	mvns	r0, r0
	lsrs	r4, r0, #0x1f
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	sub_0800CEB4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080329C8
	cmp	r4, #0
	bne	.L08032A34
	ldr	r2, [sp, #0x38]
	adds	r2, #1
	str	r2, [sp, #0x38]
	b	.L08032A34
	.word	0x000005DC
.L080329C8:
	cmp	r4, #0
	beq	.L08032A34
	add	r0, sp, #0x10
	adds	r1, r7, #0
	adds	r2, r6, #0
	bl	sub_0800D0A0
	ldr	r0, [sp, #0x10]
	str	r0, [sp, #0x14]
	mov	r3, r8
	movs	r0, #0
	ldrsh	r1, [r3, r0]
	ldr	r2, [sp, #0x68]
	subs	r1, r1, r2
	movs	r2, #2
	ldrsh	r0, [r3, r2]
	ldr	r3, [sp, #0x6c]
	subs	r0, r0, r3
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r3, r0, #0
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r5, r1, r0
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032A0A
	ldr	r0, [sp, #0x34]
	cmp	r5, r0
	bhs	.L08032A34
.L08032A0A:
	add	r4, sp, #8
	ldrb	r1, [r4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #5
	orrs	r0, r1
	strb	r0, [r4]
	strb	r6, [r4, #1]
	ldr	r0, [sp, #0x70]
	adds	r1, r4, #0
	bl	func_0809E3A0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032A34
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	str	r5, [sp, #0x34]
.L08032A34:
	adds	r6, #1
	cmp	r6, sb
	blo	.L0803299E
.L08032A3A:
	movs	r6, #0
	mov	sb, r6
	ldr	r1, [sp, #0x2c]
	ldr	r2, [pc, #0x80]
	adds	r0, r1, r2
	bl	sub_0800CE54
	adds	r6, r0, #0
	movs	r5, #0
	cmp	sb, r6
	bhs	.L08032A9A
.L08032A50:
	adds	r0, r7, #0
	adds	r1, r5, #0
	bl	sub_0800CF40
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08032A94
	mov	r3, sl
	ldr	r0, [r3]
	adds	r1, r5, #0
	adds	r1, #0x36
	ldr	r2, [r0, #0x44]
	mov	r0, sl
	bl	sub_080D30CC
	cmp	r0, #0
	beq	.L08032A94
	ldrh	r0, [r0, #4]
	cmp	r0, #0x25
	bne	.L08032A94
	adds	r0, r4, #0
	bl	sub_0809AF34
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032A94
	adds	r0, r4, #0
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032A94
	movs	r0, #1
	add	sb, r0
.L08032A94:
	adds	r5, #1
	cmp	r5, r6
	blo	.L08032A50
.L08032A9A:
	mov	r1, sb
	cmp	r1, #0
	bne	.L08032AA2
	b	.L08032BB0
.L08032AA2:
	str	r6, [sp, #0x3c]
	movs	r2, #0
	mov	r8, r2
	movs	r4, #0
	cmp	r8, r6
	bhs	.L08032AE2
.L08032AAE:
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	sub_0800CE88
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08032AC8
	ldr	r3, [sp, #0x38]
	adds	r3, #1
	str	r3, [sp, #0x38]
	b	.L08032ADA
	.word	0x000005DC
.L08032AC8:
	cmp	r4, #0xf
	bhi	.L08032ADA
	movs	r1, #0x1f
	ands	r1, r4
	movs	r0, #1
	lsls	r0, r1
	mov	r6, r8
	orrs	r6, r0
	mov	r8, r6
.L08032ADA:
	adds	r4, #1
	ldr	r0, [sp, #0x3c]
	cmp	r4, r0
	blo	.L08032AAE
.L08032AE2:
	ldr	r1, [sp, #0x38]
	cmp	sb, r1
	bls	.L08032BB0
	movs	r3, #0
	movs	r4, #0x1f
	movs	r5, #1
	ldr	r2, [sp, #0x70]
.L08032AF0:
	ldrb	r0, [r2]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #4
	bne	.L08032B12
	ldr	r6, [sp, #0x38]
	adds	r6, #1
	str	r6, [sp, #0x38]
	ldrb	r1, [r2, #1]
	cmp	r1, #0xf
	bhi	.L08032B12
	ands	r1, r4
	adds	r0, r5, #0
	lsls	r0, r1
	mov	r1, r8
	bics	r1, r0
	mov	r8, r1
.L08032B12:
	adds	r2, #8
	adds	r3, #1
	cmp	r3, #6
	bls	.L08032AF0
	ldr	r2, [sp, #0x38]
	cmp	sb, r2
	bls	.L08032BB0
	movs	r4, #0
	ldr	r3, [sp, #0x3c]
	cmp	r4, r3
	bhs	.L08032BB0
	mov	r6, sp
	adds	r6, #0x1c
	str	r6, [sp, #0x44]
	add	r5, sp, #8
	movs	r0, #0x10
	rsbs	r0, r0, #0
	mov	sb, r0
.L08032B36:
	movs	r0, #0
	cmp	r4, #0xf
	bhi	.L08032B4E
	movs	r0, #0x1f
	ands	r0, r4
	movs	r1, #1
	lsls	r1, r0
	mov	r2, r8
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L08032B4E:
	cmp	r0, #0
	beq	.L08032BA8
	add	r0, sp, #0x18
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	sub_0800D054
	ldr	r0, [sp, #0x18]
	str	r0, [sp, #0x1c]
	ldr	r3, [sp, #0x44]
	movs	r6, #0
	ldrsh	r1, [r3, r6]
	ldr	r0, [sp, #0x68]
	subs	r1, r1, r0
	movs	r2, #2
	ldrsh	r0, [r3, r2]
	ldr	r3, [sp, #0x6c]
	subs	r0, r0, r3
	adds	r6, r1, #0
	muls	r6, r1, r6
	adds	r1, r6, #0
	adds	r2, r0, #0
	muls	r2, r0, r2
	adds	r0, r2, #0
	adds	r2, r1, r0
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032B90
	ldr	r3, [sp, #0x34]
	cmp	r2, r3
	bhs	.L08032BA8
.L08032B90:
	ldrb	r1, [r5]
	mov	r0, sb
	ands	r0, r1
	movs	r1, #4
	orrs	r0, r1
	strb	r0, [r5]
	strb	r4, [r5, #1]
	mov	r1, sp
	adds	r0, r5, #0
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	str	r2, [sp, #0x34]
.L08032BA8:
	adds	r4, #1
	ldr	r6, [sp, #0x3c]
	cmp	r4, r6
	blo	.L08032B36
.L08032BB0:
	ldr	r0, [sp, #0x30]
	cmp	r0, #0x11
	beq	.L08032BB8
	b	.L08032D20
.L08032BB8:
	ldr	r1, [sp, #0x2c]
	movs	r2, #0xff
	lsls	r2, r2, #2
	adds	r7, r1, r2
	adds	r0, r7, #0
	bl	sub_0800C548
	cmp	r0, #0
	bne	.L08032BCC
	b	.L08032D20
.L08032BCC:
	adds	r0, r7, #0
	bl	sub_0800C550
	adds	r6, r0, #0
	movs	r3, #0
	mov	sb, r3
	movs	r5, #0
	cmp	sb, r6
	bhs	.L08032C1C
.L08032BDE:
	adds	r0, r7, #0
	adds	r1, r5, #0
	bl	sub_0800C5AC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08032C16
	mov	r1, sl
	ldr	r0, [r1]
	adds	r1, r5, #0
	adds	r1, #0x2e
	ldr	r2, [r0, #0x44]
	mov	r0, sl
	bl	sub_080D30CC
	cmp	r0, #0
	beq	.L08032C16
	ldrh	r0, [r0, #4]
	cmp	r0, #0x11
	bne	.L08032C16
	adds	r0, r4, #0
	bl	sub_0809AF34
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032C16
	movs	r2, #1
	add	sb, r2
.L08032C16:
	adds	r5, #1
	cmp	r5, r6
	blo	.L08032BDE
.L08032C1C:
	mov	r3, sb
	cmp	r3, #0
	beq	.L08032D20
	str	r6, [sp, #0x40]
	movs	r5, #0
	mov	r8, r5
	movs	r4, #0
	cmp	r8, r6
	bhs	.L08032C5A
.L08032C2E:
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	sub_0800C578
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08032C40
	adds	r5, #1
	b	.L08032C52
.L08032C40:
	cmp	r4, #7
	bhi	.L08032C52
	movs	r1, #0x1f
	ands	r1, r4
	movs	r0, #1
	lsls	r0, r1
	mov	r6, r8
	orrs	r6, r0
	mov	r8, r6
.L08032C52:
	adds	r4, #1
	ldr	r0, [sp, #0x40]
	cmp	r4, r0
	blo	.L08032C2E
.L08032C5A:
	cmp	sb, r5
	bls	.L08032D20
	movs	r3, #0
	movs	r4, #0x1f
	movs	r6, #1
	ldr	r2, [sp, #0x70]
.L08032C66:
	ldrb	r0, [r2]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #3
	bne	.L08032C84
	adds	r5, #1
	ldrb	r1, [r2, #1]
	cmp	r1, #7
	bhi	.L08032C84
	ands	r1, r4
	adds	r0, r6, #0
	lsls	r0, r1
	mov	r1, r8
	bics	r1, r0
	mov	r8, r1
.L08032C84:
	adds	r2, #8
	adds	r3, #1
	cmp	r3, #6
	bls	.L08032C66
	cmp	sb, r5
	bls	.L08032D20
	movs	r4, #0
	ldr	r2, [sp, #0x40]
	cmp	r4, r2
	bhs	.L08032D20
	mov	r3, sp
	adds	r3, #0x24
	str	r3, [sp, #0x44]
	add	r5, sp, #8
	movs	r6, #0x10
	rsbs	r6, r6, #0
	mov	sb, r6
.L08032CA6:
	movs	r0, #0
	cmp	r4, #7
	bhi	.L08032CBE
	movs	r0, #0x1f
	ands	r0, r4
	movs	r1, #1
	lsls	r1, r0
	mov	r0, r8
	ands	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L08032CBE:
	cmp	r0, #0
	beq	.L08032D18
	add	r0, sp, #0x20
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	sub_0800C6D0
	ldr	r0, [sp, #0x20]
	str	r0, [sp, #0x24]
	ldr	r2, [sp, #0x44]
	movs	r3, #0
	ldrsh	r1, [r2, r3]
	ldr	r6, [sp, #0x68]
	subs	r1, r1, r6
	movs	r3, #2
	ldrsh	r0, [r2, r3]
	ldr	r6, [sp, #0x6c]
	subs	r0, r0, r6
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r3, r0, #0
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r2, r1, r0
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032D00
	ldr	r6, [sp, #0x34]
	cmp	r2, r6
	bhs	.L08032D18
.L08032D00:
	ldrb	r1, [r5]
	mov	r0, sb
	ands	r0, r1
	movs	r1, #3
	orrs	r0, r1
	strb	r0, [r5]
	strb	r4, [r5, #1]
	mov	r1, sp
	adds	r0, r5, #0
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	str	r2, [sp, #0x34]
.L08032D18:
	adds	r4, #1
	ldr	r0, [sp, #0x40]
	cmp	r4, r0
	blo	.L08032CA6
.L08032D20:
	movs	r6, #0x36
	movs	r7, #0x10
	rsbs	r7, r7, #0
.L08032D26:
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r2, [r0, #0x44]
	mov	r0, sl
	adds	r1, r6, #0
	bl	sub_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08032DCE
	ldrh	r0, [r4, #4]
	ldr	r2, [sp, #0x30]
	cmp	r0, r2
	bne	.L08032DCE
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x50]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032D72
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x54]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032D72
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x58]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08032DCE
.L08032D72:
	movs	r3, #0xa
	ldrsh	r1, [r4, r3]
	ldr	r0, [sp, #0x68]
	subs	r1, r1, r0
	movs	r2, #0xe
	ldrsh	r0, [r4, r2]
	ldr	r3, [sp, #0x6c]
	subs	r0, r0, r3
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r3, r0, #0
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r1, r1, r0
	adds	r5, r1, #0
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032DA2
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	bhs	.L08032DCE
.L08032DA2:
	add	r4, sp, #8
	ldrb	r1, [r4]
	adds	r0, r7, #0
	ands	r0, r1
	movs	r1, #6
	orrs	r0, r1
	strb	r0, [r4]
	adds	r0, r6, #0
	subs	r0, #0x36
	strb	r0, [r4, #1]
	ldr	r0, [sp, #0x70]
	adds	r1, r4, #0
	bl	func_0809E3A0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032DCE
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	str	r5, [sp, #0x34]
.L08032DCE:
	adds	r6, #1
	cmp	r6, #0x45
	bls	.L08032D26
	movs	r4, #0x2e
.L08032DD6:
	mov	r6, sl
	ldr	r0, [r6]
	ldr	r2, [r0, #0x44]
	mov	r0, sl
	adds	r1, r4, #0
	bl	sub_080D30CC
	adds	r4, #1
	cmp	r4, #0x35
	bls	.L08032DD6
	movs	r5, #0x4c
	movs	r7, #0x10
	rsbs	r7, r7, #0
.L08032DF0:
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r2, [r0, #0x44]
	mov	r0, sl
	adds	r1, r5, #0
	bl	sub_080D30CC
	adds	r2, r0, #0
	cmp	r2, #0
	beq	.L08032E68
	ldrh	r0, [r2, #4]
	ldr	r3, [sp, #0x30]
	cmp	r0, r3
	bne	.L08032E68
	movs	r6, #0xa
	ldrsh	r1, [r2, r6]
	ldr	r0, [sp, #0x68]
	subs	r1, r1, r0
	movs	r3, #0xe
	ldrsh	r0, [r2, r3]
	ldr	r6, [sp, #0x6c]
	subs	r0, r0, r6
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r3, r0, #0
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r1, r1, r0
	adds	r6, r1, #0
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032E3C
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	bhs	.L08032E68
.L08032E3C:
	add	r4, sp, #8
	ldrb	r1, [r4]
	adds	r0, r7, #0
	ands	r0, r1
	movs	r1, #8
	orrs	r0, r1
	strb	r0, [r4]
	adds	r0, r5, #0
	subs	r0, #0x4c
	strb	r0, [r4, #1]
	ldr	r0, [sp, #0x70]
	adds	r1, r4, #0
	bl	func_0809E3A0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032E68
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	str	r6, [sp, #0x34]
.L08032E68:
	adds	r5, #1
	cmp	r5, #0x53
	bls	.L08032DF0
	ldr	r1, [sp, #0x28]
	mov	r0, sp
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	ldr	r0, [sp, #0x28]
	add	sp, #0x48
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08032948, .-func_08032948

@ ============================================================
@ func_08032E88   stan 0x080330F4   ours 0x08032E88 (rom 0x032E88)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08032E88
	.type func_08032E88, %function
func_08032E88:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	str	r0, [sp, #0x44]
	adds	r5, r1, #0
	adds	r7, r2, #0
	adds	r4, r3, #0
	ldr	r3, [sp, #0x8c]
	add	r2, sp, #0xc
	ldrb	r1, [r2]
	movs	r6, #0x10
	rsbs	r6, r6, #0
	adds	r0, r6, #0
	ands	r0, r1
	strb	r0, [r2]
	ldrb	r1, [r4, #1]
	lsrs	r1, r1, #2
	ldrh	r0, [r4, #2]
	ldr	r2, [pc, #0x30]
	ands	r0, r2
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	str	r0, [sp, #0x48]
	ldrb	r1, [r4, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r4, #4]
	ands	r0, r2
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	mov	sl, r0
	cmp	r3, #1
	bne	.L08032ED8
	b	.L0803301A
.L08032ED8:
	cmp	r3, #1
	bgt	.L08032EE8
	cmp	r3, #0
	beq	.L08032EF0
	b	.L080332FE
	.word	0x03FF0000
	.byte	0x00
	.byte	0x00
.L08032EE8:
	cmp	r3, #2
	bne	.L08032EEE
	b	.L080330D0
.L08032EEE:
	b	.L080332FE
.L08032EF0:
	movs	r0, #0
	str	r0, [sp, #0x4c]
	mov	sb, r0
	ldr	r1, [pc, #0x90]
	adds	r1, r5, r1
	str	r1, [sp, #0x50]
	mov	r2, sp
	adds	r2, #0x20
	str	r2, [sp, #0x54]
.L08032F02:
	movs	r7, #0
	mov	r3, sb
	lsls	r3, r3, #1
	str	r3, [sp, #0x64]
	mov	r4, sb
	adds	r4, #1
	str	r4, [sp, #0x60]
	ldr	r6, [sp, #0x48]
	rsbs	r0, r6, #0
	movs	r1, #0x8c
	lsls	r1, r1, #1
	adds	r6, r0, r1
.L08032F1A:
	ldr	r0, [sp, #0x64]
	adds	r0, #0x17
	lsls	r0, r0, #3
	mov	r2, sl
	subs	r0, r0, r2
	adds	r1, r6, #0
	muls	r1, r6, r1
	adds	r3, r0, #0
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r1, r1, r0
	mov	r8, r1
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032F42
	ldr	r4, [sp, #0x4c]
	cmp	r8, r4
	bhs	.L08033006
.L08032F42:
	movs	r0, #0x2b
	mov	r1, sb
	muls	r1, r0, r1
	adds	r0, r1, #0
	adds	r0, r7, r0
	lsls	r0, r0, #2
	ldr	r2, [sp, #0x50]
	adds	r0, r2, r0
	ldr	r1, [r0]
	lsls	r0, r1, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #5
	bne	.L08032F82
	str	r1, [sp, #0x1c]
	add	r0, sp, #0x14
	add	r1, sp, #0x1c
	bl	sub_0800A4AC
	add	r5, sp, #0x14
	adds	r0, r5, #0
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032F82
	adds	r0, r5, #0
	bl	sub_0800F07C
	cmp	r0, #0
	beq	.L08032F8C
	cmp	r0, #1
	beq	.L08032FB4
.L08032F82:
	movs	r1, #0
	b	.L08032FD2
	.word	0x09C80000
	.byte	0x00
	.byte	0x00
.L08032F8C:
	add	r0, sp, #0x18
	adds	r1, r5, #0
	bl	sub_0800F084
	add	r0, sp, #0x18
	ldrb	r1, [r0]
	adds	r0, #1
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x1a
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	ldr	r0, [sp, #0x54]
	bl	sub_0800E0DC
	ldr	r0, [sp, #0x54]
	b	.L08032FC8
.L08032FB4:
	mov	r4, sp
	adds	r4, #0x21
	adds	r0, r5, #0
	bl	sub_0800F0C8
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E128
	adds	r0, r4, #0
.L08032FC8:
	bl	sub_0800E178
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r1, r1, #0x1f
.L08032FD2:
	cmp	r1, #0
	beq	.L08033006
	add	r4, sp, #0x14
	ldrb	r1, [r4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #2
	orrs	r0, r1
	strb	r0, [r4]
	strb	r7, [r4, #1]
	mov	r3, sb
	strb	r3, [r4, #2]
	ldr	r0, [sp, #0x90]
	adds	r1, r4, #0
	bl	func_0809E3A0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08033006
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r4}
	stm	r1!, {r2, r4}
	mov	r3, r8
	str	r3, [sp, #0x4c]
.L08033006:
	adds	r6, #0x10
	adds	r7, #1
	cmp	r7, #0x2a
	bls	.L08032F1A
	ldr	r4, [sp, #0x60]
	mov	sb, r4
	cmp	r4, #0x18
	bhi	.L08033018
	b	.L08032F02
.L08033018:
	b	.L080332FE
.L0803301A:
	movs	r0, #0
	str	r0, [sp, #0x58]
	movs	r7, #0
	ldr	r1, [pc, #0xa8]
	adds	r1, r1, r5
	mov	sb, r1
.L08033026:
	movs	r6, #0
	adds	r2, r7, #1
	mov	r8, r2
	ldr	r3, [sp, #0x48]
	rsbs	r0, r3, #0
	movs	r4, #0x8c
	lsls	r4, r4, #1
	adds	r5, r0, r4
.L08033036:
	movs	r0, #0x2b
	muls	r0, r7, r0
	adds	r0, r6, r0
	lsls	r0, r0, #2
	add	r0, sb
	ldr	r1, [r0]
	lsls	r0, r1, #0x14
	lsrs	r2, r0, #0x1c
	movs	r3, #0
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L08033062
	subs	r0, r2, #1
	cmp	r0, #3
	bhi	.L08033062
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x1a
	movs	r1, #0x14
	eors	r0, r1
	rsbs	r0, r0, #0
	lsrs	r3, r0, #0x1f
.L08033062:
	cmp	r3, #0
	beq	.L080330BC
	lsls	r0, r7, #4
	adds	r0, #0xb8
	mov	r1, sl
	subs	r0, r0, r1
	adds	r1, r5, #0
	muls	r1, r5, r1
	adds	r2, r0, #0
	muls	r2, r0, r2
	adds	r0, r2, #0
	adds	r1, r1, r0
	adds	r2, r1, #0
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L0803308C
	ldr	r3, [sp, #0x58]
	cmp	r1, r3
	bhs	.L080330BC
.L0803308C:
	add	r4, sp, #0x14
	ldrb	r1, [r4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r4]
	strb	r6, [r4, #1]
	strb	r7, [r4, #2]
	ldr	r0, [sp, #0x90]
	adds	r1, r4, #0
	str	r2, [sp, #0x68]
	bl	func_0809E3A0
	lsls	r0, r0, #0x18
	ldr	r2, [sp, #0x68]
	cmp	r0, #0
	bne	.L080330BC
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	str	r2, [sp, #0x58]
.L080330BC:
	adds	r5, #0x10
	adds	r6, #1
	cmp	r6, #0x2a
	bls	.L08033036
	mov	r7, r8
	cmp	r7, #0x18
	bls	.L08033026
	b	.L080332FE
	.word	0x000009C8
.L080330D0:
	add	r0, sp, #0x24
	bl	sub_08009AE4
	ldr	r0, [sp, #0x24]
	str	r0, [sp, #0x28]
	add	r6, sp, #0x28
	mov	r8, r6
	add	r0, sp, #0x2c
	bl	sub_08009AF0
	ldr	r0, [sp, #0x2c]
	str	r0, [sp, #0x30]
	add	r6, sp, #0x30
	add	r0, sp, #0x34
	bl	sub_0800CE38
	ldr	r0, [sp, #0x34]
	str	r0, [sp, #0x38]
	mov	r0, sp
	adds	r0, #0x38
	str	r0, [sp, #0x5c]
	add	r0, sp, #0x3c
	bl	sub_0800C534
	ldr	r0, [sp, #0x3c]
	str	r0, [sp, #0x40]
	add	r1, sp, #0x40
	mov	sb, r1
	ldrh	r0, [r4]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	cmp	r0, #0x11
	bne	.L08033114
	b	.L0803327E
.L08033114:
	cmp	r0, #0x11
	bgt	.L0803311E
	cmp	r0, #2
	beq	.L08033124
	b	.L080332FE
.L0803311E:
	cmp	r0, #0x25
	beq	.L080331FA
	b	.L080332FE
.L08033124:
	ldr	r2, [sp, #0x48]
	str	r2, [sp]
	mov	r3, sl
	str	r3, [sp, #4]
	ldr	r4, [sp, #0x90]
	str	r4, [sp, #8]
	add	r4, sp, #0x14
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #2
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08033152
	b	.L080332FE
.L08033152:
	mov	r1, r8
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	ldr	r1, [sp, #0x48]
	subs	r3, r0, r1
	mov	r2, r8
	movs	r1, #2
	ldrsh	r0, [r2, r1]
	mov	r2, sl
	subs	r1, r0, r2
	adds	r2, r3, #0
	muls	r2, r3, r2
	adds	r0, r1, #0
	muls	r0, r1, r0
	adds	r2, r2, r0
	movs	r3, #0
	ldrsh	r0, [r6, r3]
	ldr	r1, [sp, #0x48]
	subs	r3, r0, r1
	movs	r1, #2
	ldrsh	r0, [r6, r1]
	mov	r6, sl
	subs	r1, r0, r6
	adds	r0, r3, #0
	muls	r0, r3, r0
	adds	r3, r1, #0
	muls	r3, r1, r3
	adds	r1, r3, #0
	adds	r0, r0, r1
	cmp	r2, r0
	bhi	.L080331AC
	ldr	r6, [sp, #0x5c]
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	str	r0, [sp]
	movs	r2, #2
	ldrsh	r0, [r6, r2]
	str	r0, [sp, #4]
	ldr	r3, [sp, #0x90]
	str	r3, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x25
	b	.L08033240
.L080331AC:
	mov	r6, sb
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	str	r0, [sp]
	movs	r2, #2
	ldrsh	r0, [r6, r2]
	str	r0, [sp, #4]
	ldr	r3, [sp, #0x90]
	str	r3, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x11
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L080331DE
	b	.L080332FE
.L080331DE:
	ldr	r3, [sp, #0x5c]
	movs	r6, #0
	ldrsh	r0, [r3, r6]
	str	r0, [sp]
	movs	r1, #2
	ldrsh	r0, [r3, r1]
	str	r0, [sp, #4]
	ldr	r2, [sp, #0x90]
	str	r2, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x25
	b	.L08033270
.L080331FA:
	ldr	r6, [sp, #0x48]
	str	r6, [sp]
	mov	r0, sl
	str	r0, [sp, #4]
	ldr	r1, [sp, #0x90]
	str	r1, [sp, #8]
	add	r4, sp, #0x14
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x25
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L080332FE
	mov	r6, r8
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	str	r0, [sp]
	movs	r2, #2
	ldrsh	r0, [r6, r2]
	str	r0, [sp, #4]
	ldr	r3, [sp, #0x90]
	str	r3, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #2
.L08033240:
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L080332FE
	mov	r3, sb
	movs	r6, #0
	ldrsh	r0, [r3, r6]
	str	r0, [sp]
	movs	r1, #2
	ldrsh	r0, [r3, r1]
	str	r0, [sp, #4]
	ldr	r2, [sp, #0x90]
	str	r2, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x11
.L08033270:
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	b	.L080332FE
.L0803327E:
	ldr	r0, [sp, #0x48]
	str	r0, [sp]
	mov	r1, sl
	str	r1, [sp, #4]
	ldr	r2, [sp, #0x90]
	str	r2, [sp, #8]
	add	r4, sp, #0x14
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x11
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L080332FE
	movs	r3, #0
	ldrsh	r0, [r6, r3]
	str	r0, [sp]
	movs	r1, #2
	ldrsh	r0, [r6, r1]
	str	r0, [sp, #4]
	ldr	r2, [sp, #0x90]
	str	r2, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #2
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L080332FE
	ldr	r1, [sp, #0x5c]
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	str	r0, [sp]
	movs	r3, #2
	ldrsh	r0, [r1, r3]
	str	r0, [sp, #4]
	ldr	r6, [sp, #0x90]
	str	r6, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x25
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
.L080332FE:
	ldr	r1, [sp, #0x44]
	add	r0, sp, #0xc
	ldm	r0!, {r4, r6}
	stm	r1!, {r4, r6}
	ldr	r0, [sp, #0x44]
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08032E88, .-func_08032E88

@ ============================================================
@ func_08033318   stan 0x08033584   ours 0x08033318 (rom 0x033318)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08033318
	.type func_08033318, %function
func_08033318:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r3, r2, #0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #8
	bhi	.L080333DC
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0803333C
	.word	0x080333DC
	.word	0x08033360
	.word	0x0803339C
	.word	0x08033438
	.word	0x08033454
	.word	0x08033474
	.word	0x0803349C
	.word	0x080334E8
	.word	0x080334F8
	.word	0x480D78A2
	.word	0x202B1829
	.word	0x78644350
	.word	0x00801900
	.word	0x68091809
	.word	0x0F020508
	.word	0x07882300
	.word	0x28010F80
	.word	0x1E50D108
	.word	0xD8052803
	.word	0x0E800608
	.word	0x40482114
	.word	0x0FC34240
	.word	0xE0BA1C18
	.word	0x000009C8
	.word	0x481078A2
	.word	0x202B1829
	.word	0x78644350
	.word	0x00801900
	.word	0x68091809
	.word	0x0F000508
	.word	0xD1112805
	.word	0xA9029102
	.word	0xF7D74668
	.word	0x4668F875
	.word	0xFE42F7DB
	.word	0x28000600
	.word	0x4668D106
	.word	0xFE54F7DB
	.word	0xD0052800
	.word	0xD01D2801
.L080333DC:
	movs	r0, #0
	b	.L0803350E
	.word	0x000009C8
	.word	0xA801AC03
	.word	0xF7DB4669
	.word	0xA801FE4B
	.word	0x30017801
	.word	0x02007800
	.word	0x46694308
	.word	0x78093106
	.word	0x43010409
	.word	0xF7DA1C20
	.word	0x1C20FE69
	.word	0xFEB4F7DA
	.word	0x43014241
	.word	0xE07A0FC8
	.word	0x340D466C
	.word	0xF7DB4668
	.word	0x1C01FE53
	.word	0xF7DA1C20
	.word	0x1C20FE7F
	.word	0xFEA4F7DA
	.word	0x43014241
	.word	0xE06A0FC8
	.word	0x20FF2600
	.word	0x182D0080
	.word	0xF7D91C28
	.word	0x2800F881
	.word	0x7861D024
	.word	0xF7D91C28
	.word	0xE01BF893
	.word	0x48062600
	.word	0x1C28182D
	.word	0xFCF6F7D9
	.word	0xD0172800
	.word	0x1C287861
	.word	0xFD0EF7D9
	.word	0x0000E00E
	.word	0x000005DC
	.word	0x48082600
	.word	0x1C28182D
	.word	0xFCE6F7D9
	.word	0xD0072800
	.word	0x1C287861
	.word	0xFD14F7D9
	.word	0x28000600
	.word	0x2601D100
	.word	0xE03A1C30
	.word	0x000005DC
	.word	0x31367861
	.word	0x6C426818
	.word	0xF09F1C18
	.word	0x1C04FE11
	.word	0x2C002500
	.word	0x6960D018
	.word	0x1C206D01
	.word	0xFE06F09F
	.word	0x28000600
	.word	0x6960D10F
	.word	0x1C206D41
	.word	0xFDFEF09F
	.word	0x28000600
	.word	0x6960D107
	.word	0x1C206D81
	.word	0xFDF6F09F
	.word	0x28000600
	.word	0x2501D000
	.word	0xE0121C28
	.word	0x312E7861
	.word	0x6C426818
	.word	0xF09F1C18
	.word	0xE771FDEB
	.word	0x314C7861
	.word	0x6C426818
	.word	0xF09F1C18
	.word	0x1C01FDE3
	.word	0x43084248
	.byte	0xC0
	.byte	0x0F
.L0803350E:
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_08033318, .-func_08033318

@ ============================================================
@ func_08033518   stan 0x08033784   ours 0x08033518 (rom 0x033518)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08033518
	.type func_08033518, %function
func_08033518:
	push	{r4, lr}
	adds	r3, r0, #0
	adds	r4, r2, #0
	ldrb	r0, [r3]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #8
	bhi	.L08033586
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08033538
	.word	0x08033586
	.word	0x0803355C
	.word	0x0803355C
	.word	0x08033560
	.word	0x08033564
	.word	0x08033564
	.word	0x08033568
	.word	0x0803356E
	.word	0x08033574
	.word	0xE0162002
	.word	0xE0142011
	.word	0xE0122025
	.word	0x31367859
	.word	0x7859E004
	.word	0xE001312E
	.word	0x314C7859
	.word	0x6C426820
	.word	0xF09F1C20
	.word	0x2800FDA5
	.byte	0x02
	.byte	0xD1
.L08033586:
	movs	r0, #0x8d
	lsls	r0, r0, #2
	b	.L0803358E
	.byte	0x80
	.byte	0x88
.L0803358E:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08033518, .-func_08033518

@ ============================================================
@ func_08033594   stan 0x08033800   ours 0x08033594 (rom 0x033594)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08033594
	.type func_08033594, %function
func_08033594:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, r1, #0
	adds	r1, r2, #0
	ldr	r2, [r0]
	ldr	r2, [r2, #0x44]
	bl	sub_080D30CC
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L080335B6
	movs	r2, #0xa
	ldrsh	r0, [r1, r2]
	movs	r2, #0xe
	ldrsh	r1, [r1, r2]
	strh	r0, [r4]
	b	.L080335B8
.L080335B6:
	strh	r1, [r4]
.L080335B8:
	strh	r1, [r4, #2]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08033594, .-func_08033594

@ ============================================================
@ func_080335C4   stan 0x08033830   ours 0x080335C4 (rom 0x0335C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080335C4
	.type func_080335C4, %function
func_080335C4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #8
	bhi	.L08033608
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080335E4
	.word	0x08033608
	.word	0x08033610
	.word	0x08033610
	.word	0x08033626
	.word	0x08033636
	.word	0x08033648
	.word	0x0803365C
	.word	0x08033662
	.word	0x08033670
.L08033608:
	movs	r0, #0
	strh	r0, [r5]
	strh	r0, [r5, #2]
	b	.L0803367C
	.word	0x78A17860
	.word	0x228C0100
	.word	0x18800052
	.word	0x31B80109
	.word	0x80698028
	.word	0x20FFE02A
	.word	0x18110080
	.word	0x1C287862
	.word	0xF84EF7D9
	.word	0x4803E022
	.word	0x78621811
	.word	0xF7D91C28
	.word	0xE01BFD09
	.word	0x000005DC
	.word	0x18114803
	.word	0x1C287862
	.word	0xFD26F7D9
	.word	0x0000E012
	.word	0x000005DC
	.word	0x32367862
	.word	0x7862E001
	.word	0x1C28322E
	.word	0xF7FF1C19
	.word	0xE005FF93
	.word	0x324C7862
	.word	0x1C191C28
	.word	0xFF8CF7FF
.L0803367C:
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080335C4, .-func_080335C4

@ ============================================================
@ func_08033684   stan 0x080338F0   ours 0x08033684 (rom 0x033684)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08033684
	.type func_08033684, %function
func_08033684:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x80
	lsls	r0, r0, #2
	bl	func_080AB1C0
	movs	r1, #0
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r4, r4, r2
	cmp	r0, r4
	bhs	.L0803369E
	movs	r1, #1
.L0803369E:
	adds	r0, r1, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08033684, .-func_08033684

@ ============================================================
@ func_080336A8   stan 0x08033914   ours 0x080336A8 (rom 0x0336A8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080336A8
	.type func_080336A8, %function
func_080336A8:
	movs	r1, #0xc0
	lsls	r1, r1, #9
	adds	r0, #1
	muls	r0, r1, r0
	lsrs	r0, r0, #8
	movs	r1, #0x80
	lsls	r1, r1, #8
	adds	r0, r0, r1
	bx	lr
	movs	r0, r0
	.size func_080336A8, .-func_080336A8

@ ============================================================
@ func_080336BC   stan 0x08033928   ours 0x080336BC (rom 0x0336BC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080336BC
	.type func_080336BC, %function
func_080336BC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	adds	r4, r3, #0
	ldr	r1, [pc, #0x68]
	lsls	r0, r6, #2
	adds	r0, r0, r1
	ldr	r2, [r0]
	add	r0, sp, #4
	adds	r1, r4, #0
	bl	func_0809FDF0
	ldr	r1, [pc, #0x5c]
	lsls	r0, r6, #1
	adds	r0, r0, r1
	ldrh	r0, [r0]
	str	r0, [sp]
	adds	r0, r7, #0
	adds	r1, r5, #0
	add	r2, sp, #4
	movs	r3, #2
	bl	sub_08031E70
	ldr	r0, [pc, #0x4c]
	str	r0, [r7, #0x14]
	adds	r0, r7, #0
	adds	r0, #0x30
	movs	r5, #0
	strb	r6, [r0]
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_080A03D4
	str	r0, [r7, #0x34]
	movs	r0, #0x87
	lsls	r0, r0, #3
	adds	r4, r4, r0
	str	r4, [r7, #0x38]
	ldr	r0, [sp, #0x2c]
	str	r0, [r7, #0x3c]
	adds	r0, r7, #0
	adds	r0, #0x41
	strb	r5, [r0]
	adds	r0, #1
	strb	r5, [r0]
	movs	r0, #0x80
	lsls	r0, r0, #8
	mov	r8, r0
	ldr	r0, [r7, #0x34]
	ldr	r0, [r0, #0x1c]
	cmp	r0, #5
	bhi	.L0803379C
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080F0CFC
	.word	0x080F0D42
	.word	0x080E5D08
	.word	0x08033748
	.word	0x0803376C
	.word	0x0803379A
	.word	0x08033764
	.word	0x08033780
	.word	0x08033760
	.word	0x0803379A
	.word	0xE01B2504
	.word	0x30226B78
	.word	0xE0177805
	.word	0x1C20AC03
	.word	0xF06A1C31
	.word	0x1C38FD63
	.word	0xF7FE1C21
	.word	0xE00DFB99
	.word	0x6B7C2501
	.word	0xF06A1C20
	.word	0x1C01FC85
	.word	0xF06A1C20
	.word	0xF7FFFC89
	.word	0x4680FF89
	.word	0x2501E000
.L0803379C:
	mvns	r1, r5
	adds	r0, r7, #0
	adds	r0, #0x40
	strb	r1, [r0]
	subs	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r7, #0
	adds	r1, r5, #0
	mov	r3, r8
	bl	func_08033F14
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xB082B570
	.word	0x1C0E1C05
	.word	0x61684810
	.word	0x46686B6C
	.word	0xF7FE1C29
	.word	0x1C20FB97
	.word	0xF06A4669
	.word	0x480CFAE1
	.word	0x69296168
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFC6CF09F
	.word	0x40302001
	.word	0xD0022800
	.word	0xF7CC1C28
	.word	0xB002FF03
	.word	0xBC01BC70
	.word	0x00004700
	.word	0x080E5D08
	.word	0x080E5690
	.word	0x1C04B530
	.word	0xF7CC20D4
	.word	0x1C21FEDB
	.word	0xFFC2F000
	.word	0x21011C05
	.word	0x34404249
	.word	0x28027820
	.word	0x2803D002
	.word	0xE002D002
	.word	0xE0022108
	.word	0x29002105
	.word	0x1C28DB15
	.word	0xF02A3070
	.word	0x1C28FEAD
	.word	0x22003084
	.word	0x70012101
	.word	0x70023002
	.word	0x70013001
	.word	0x338A1C2B
	.word	0x78192202
	.word	0x42402004
	.word	0x43104008
	.word	0x1C287018
	.word	0xBC02BC30
	.word	0x00004708
	.size func_080336BC, .-func_080336BC

@ ============================================================
@ sub_08033878   no stan match   ours 0x08033878 (rom 0x033878)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08033878
	.type sub_08033878, %function
sub_08033878:
	push	{lr}
	movs	r1, #0
	strb	r1, [r0, #6]
	adds	r2, r0, #0
	adds	r2, #0x42
	movs	r1, #1
	strb	r1, [r2]
	bl	func_08033910
	pop	{r0}
	bx	r0
	.word	0x30304903
	.word	0x00407800
	.word	0x88001840
	.word	0x00004770
	.word	0x080F0D34
	.word	0x1C04B510
	.word	0xF984F7EC
	.word	0xF06A6B60
	.word	0xBC10FAB1
	.word	0x4700BC01
	.size sub_08033878, .-sub_08033878

@ ============================================================
@ func_080338B8   stan 0x08033B24   ours 0x080338B8 (rom 0x0338B8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080338B8
	.type func_080338B8, %function
func_080338B8:
	push	{r4, r5, r6, lr}
	sub	sp, #0x18
	adds	r6, r0, #0
	adds	r0, #0x30
	ldrb	r0, [r0]
	ldr	r1, [r6, #0x38]
	lsls	r0, r0, #3
	adds	r1, r1, r0
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L080338D4
	movs	r0, #0
	b	.L08033908
.L080338D4:
	ldr	r5, [r6]
	add	r4, sp, #0x10
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	sub_0801FC28
	ldr	r0, [r6, #0x34]
	bl	sub_0809E094
	ldr	r1, [r6, #0x3c]
	str	r0, [sp]
	ldr	r0, [r6, #0x38]
	str	r0, [sp, #4]
	add	r0, sp, #8
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_08032E88
	add	r0, sp, #8
	movs	r1, #0
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08033906
	movs	r1, #1
.L08033906:
	adds	r0, r1, #0
.L08033908:
	add	sp, #0x18
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080338B8, .-func_080338B8

@ ============================================================
@ func_08033910   stan 0x08033B7C   ours 0x08033910 (rom 0x033910)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08033910
	.type func_08033910, %function
func_08033910:
	adds	r0, #0x41
	movs	r1, #0
	strb	r1, [r0]
	bx	lr
	.size func_08033910, .-func_08033910

@ ============================================================
@ func_08033918   stan 0x08033B84   ours 0x08033918 (rom 0x033918)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08033918
	.type func_08033918, %function
func_08033918:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L08033924
	bl	func_08034990
.L08033924:
	pop	{r0}
	bx	r0
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB0ABB4E0
	.word	0x1C0A1C07
	.word	0x46806B78
	.word	0x468A6839
	.word	0x280569C0
	.word	0x0080D812
	.word	0x18404901
	.word	0x46876800
	.word	0x08033954
	.word	0x0803396C
	.word	0x080339F8
	.word	0x08033A28
	.word	0x08033B90
	.word	0x08033DE8
	.word	0x08033E0C
	.word	0x28007910
	.word	0xE297D100
	.word	0xF06A4640
	.word	0x2803FB8D
	.word	0xE291D100
	.word	0xF06A4640
	.word	0x2800FB8B
	.word	0xE28BD100
	.word	0x68104652
	.word	0x005B23A2
	.word	0x680118C0
	.word	0xF09F4650
	.word	0x1C02FB95
	.word	0x201F7A91
	.word	0x28064008
	.word	0xE27BD000
	.word	0x05408950
	.word	0x1C390E80
	.word	0x78093130
	.word	0x42883101
	.word	0xE271D000
	.word	0x38036810
	.word	0xD9132801
	.word	0x005222B4
	.word	0x425B2308
	.word	0x21021C38
	.word	0xF91AF7EC
	.word	0x4640A912
	.word	0xFC14F06A
	.word	0x021B2380
	.word	0x21011C38
	.word	0xF0002200
	.word	0xE259FA93
	.word	0xF06A4640
	.word	0xE255FBCF
	.word	0x280288B8
	.word	0x22B4D00E
	.word	0x23080052
	.word	0x1C38425B
	.word	0xF7EC2102
	.word	0x2380F8FF
	.word	0x1C38021B
	.word	0x22002101
	.word	0xFA7CF000
	.word	0x5F38240E
	.word	0xDC002877
	.word	0xE1E9E23E
	.word	0x35204645
	.word	0x46469525
	.word	0x28008C30
	.word	0xE0A7D000
	.word	0xF0001C38
	.word	0x0600FE4B
	.word	0xD0002800
	.word	0x78E8E22E
	.word	0xD0042800
	.word	0x70E83801
	.word	0x28000600
	.word	0x1C38D106
	.word	0xFACCF000
	.word	0x28000600
	.word	0xE21FD000
	.word	0x1C284D0F
	.word	0xF0772105
	.word	0x0084FBFB
	.word	0x26001964
	.word	0x70889925
	.word	0x78A0253C
	.word	0xF0774368
	.word	0x7861FB9F
	.word	0x18094369
	.word	0x80119A25
	.word	0xA81388BC
	.word	0x80468006
	.word	0x2C114681
	.word	0x2C11D025
	.word	0x2C02DC04
	.word	0xE02CD005
	.word	0x080F0C9C
	.word	0xD00F2C25
	.word	0x2048E027
	.word	0xFB86F077
	.word	0x464B3080
	.word	0x20488018
	.word	0xFB80F077
	.word	0x006D2594
	.word	0x464E1940
	.word	0xE0188070
	.word	0xF0772068
	.word	0x3048FB77
	.word	0x80084649
	.word	0xF0772030
	.word	0x3060FB71
	.word	0x8050464A
	.word	0x2040E00B
	.word	0xFB6AF077
	.word	0x464B3090
	.word	0x20308018
	.word	0xFB64F077
	.word	0x464D3070
	.word	0x1C388068
	.word	0x78003020
	.word	0x46564680
	.word	0xA8026831
	.word	0x46516B4B
	.word	0xF09F1C22
	.word	0x6979FADD
	.word	0x68CAA814
	.word	0xF09F1C39
	.word	0x9814FAD5
	.word	0x90299915
	.word	0xAC05912A
	.word	0x468A2120
	.word	0x21212500
	.word	0x20219105
	.word	0x60604240
	.word	0x60E160A0
	.word	0xA802A90A
	.word	0xC14CC84C
	.word	0x992A9829
	.word	0x910E900D
	.word	0x62A14651
	.word	0x632562E5
	.word	0x5EB8220A
	.word	0x5EF9230E
	.word	0x2600464D
	.word	0xAB135FAA
	.word	0x5F5B2502
	.word	0x46469400
	.word	0xF0779601
	.word	0x1C02FD81
	.word	0x78819825
	.word	0x021B2380
	.word	0xF0001C38
	.word	0xE18DF9C7
	.word	0x46413801
	.word	0xE1898408
	.word	0x32204642
	.word	0x1C3C9226
	.word	0x78203430
	.word	0x00C06BB9
	.word	0x46891809
	.word	0x46486BF9
	.word	0xF7FF4652
	.word	0x1C06FCB5
	.word	0x200A88BD
	.word	0x93275E3B
	.word	0x5EB9220E
	.word	0xA8169128
	.word	0x80418003
	.word	0xD10842AE
	.word	0xA8176BFA
	.word	0x46534649
	.word	0xFCF8F7FF
	.word	0x90169817
	.word	0x2D11E027
	.word	0x2D11D01D
	.word	0x2D02DC02
	.word	0xE01ED003
	.word	0xD0102D25
	.word	0x2E11E01B
	.word	0x2E25D007
	.word	0xA818D117
	.word	0xFF74F7D5
	.word	0x90169818
	.word	0xA819E013
	.word	0xFF74F7D5
	.word	0x90169819
	.word	0xA81AE00D
	.word	0xF912F7D9
	.word	0x9016981A
	.word	0xA81BE007
	.word	0xFC8AF7D8
	.word	0x9016981B
	.word	0x268DE001
	.word	0x208D00B6
	.word	0x42860080
	.word	0xAB16D077
	.word	0x5E982200
	.word	0x1A409927
	.word	0xDA002800
	.word	0x28074240
	.word	0x235ADC6D
	.word	0x2200446B
	.word	0x99285E98
	.word	0x28001A40
	.word	0x4240DA00
	.word	0xDC622807
	.word	0xF0001C38
	.word	0x0600FD39
	.word	0x29000E01
	.word	0xE11BD000
	.word	0xD11942AE
	.word	0xF0001C38
	.word	0x0600FA45
	.word	0xD1002800
	.word	0x4908E0BE
	.word	0x4008981C
	.word	0x4308213C
	.word	0xA91C901C
	.word	0xF06A4640
	.word	0x1C38FACB
	.word	0x78023020
	.word	0x21041C38
	.word	0x0000E0E3
	.word	0xFFFF0000
	.word	0xA81D2402
	.word	0x80418001
	.word	0x2D114680
	.word	0x2D11D01C
	.word	0x2D02DC02
	.word	0xE01CD003
	.word	0xD0102D25
	.word	0x2E11E019
	.word	0x2E25D007
	.word	0x2425D115
	.word	0xF7D9A81E
	.word	0x981EF8B3
	.word	0x2411E00E
	.word	0xF7D8A81F
	.word	0x981FFC2B
	.word	0xA820E008
	.word	0xFEFEF7D5
	.word	0xE0039820
	.word	0xF7D5A821
	.word	0x9821FEFF
	.word	0x4643901D
	.word	0x5F5A2500
	.word	0x2602A81D
	.word	0x1C385F83
	.word	0xF7EB1C21
	.word	0x1C38FF81
	.word	0x78023020
	.word	0x21001C38
	.word	0xF0002300
	.word	0x2000F8FD
	.word	0x80089926
	.word	0x9A26E0C0
	.word	0x28008810
	.word	0x1C38D15A
	.word	0xFCD2F000
	.word	0x28000600
	.word	0xE0B5D000
	.word	0x6BB87821
	.word	0x184000C9
	.word	0x46526BF9
	.word	0xFAE8F7FF
	.word	0x28000600
	.word	0x4640D056
	.word	0xF9A0F06A
	.word	0x46401C01
	.word	0xF9A4F06A
	.word	0xFCA4F7FF
	.word	0xAC161C06
	.word	0x5EE12300
	.word	0x22021C25
	.word	0x9B285EA8
	.word	0x9C271AC0
	.word	0x29001B09
	.word	0x4249DA00
	.word	0xDA002800
	.word	0x18084240
	.word	0x18400FC1
	.word	0x04001040
	.word	0xF09C1C31
	.word	0xAB23FC77
	.word	0x22B46018
	.word	0x6002A822
	.word	0x428A6819
	.word	0x1C18D900
	.word	0xF0776800
	.word	0x9926FA0B
	.word	0x1C388008
	.word	0x78043020
	.word	0xF077A802
	.word	0xA816FB5D
	.word	0x5EC22300
	.word	0x5E6B2102
	.word	0x9500AD02
	.word	0x98279401
	.word	0xF0779928
	.word	0x1C02FC53
	.word	0x21011C38
	.word	0xF0001C33
	.word	0xE061F89B
	.word	0x9E263801
	.word	0xE05D8030
	.word	0x8C084641
	.word	0xD1092800
	.word	0xF0001C38
	.word	0x0600FC6F
	.word	0xD1532800
	.word	0xF0001C38
	.word	0xE04FF935
	.word	0x46423801
	.word	0xE04B8410
	.word	0x5EF9230A
	.word	0x004020B4
	.word	0xD12A4281
	.word	0x280069F8
	.word	0x2380DB07
	.word	0x1C38021B
	.word	0x22012101
	.word	0xF874F000
	.word	0x240EE03A
	.word	0x20085F39
	.word	0x42814240
	.word	0x4640DC34
	.word	0xF9AAF06A
	.word	0x4640A924
	.word	0xF9DCF06A
	.word	0x30301C38
	.word	0xA8027801
	.word	0xF9F4F06A
	.word	0xA9021C38
	.word	0xF82AF7FE
	.word	0x30201C38
	.word	0x1C387802
	.word	0x23002100
	.word	0xF854F000
	.word	0x69BAE01A
	.word	0x48052300
	.word	0xDC004281
	.word	0x1C182301
	.word	0xD0052800
	.word	0xDD052A00
	.word	0x0000E00E
	.word	0x00000167
	.word	0xDB092A00
	.word	0x28002202
	.word	0x2203D000
	.word	0x021B2380
	.word	0x21011C38
	.word	0xF838F000
	.word	0x34421C3C
	.word	0x28007820
	.word	0x1C38D00E
	.word	0x78013040
	.word	0xF0001C38
	.word	0x1C01F891
	.word	0x42888C78
	.word	0x1C38D002
	.word	0xF83EF7FE
	.word	0x70202000
	.word	0x290069F9
	.word	0x68F8D002
	.word	0x60F81840
	.word	0x290069B9
	.word	0x68B8D002
	.word	0x60B81840
	.word	0x28008CB8
	.word	0x3801D001
	.word	0x8CF8E000
	.word	0x693C84B8
	.word	0xD0042C00
	.word	0x68C16860
	.word	0xF09F1C20
	.word	0xB02BF8E3
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC01BCF0
	.word	0x00004700
	.size func_08033918, .-func_08033918

@ ============================================================
@ func_08033F14   stan 0x08034180   ours 0x08033F14 (rom 0x033F14)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08033F14
	.type func_08033F14, %function
func_08033F14:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r7, r1, #0
	adds	r5, r2, #0
	adds	r6, r3, #0
	bl	func_08033FDC
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08033F30
	adds	r0, r4, #0
	bl	sub_08031F44
.L08033F30:
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r5
	beq	.L08033F42
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_08031F2C
.L08033F42:
	adds	r0, r4, #0
	adds	r0, #0x42
	movs	r1, #0
	strb	r1, [r0]
	cmp	r7, #1
	beq	.L08033F64
	cmp	r7, #1
	bgt	.L08033F58
	cmp	r7, #0
	beq	.L08033F5C
	b	.L08033F9E
.L08033F58:
	cmp	r7, #4
	bgt	.L08033F9E
.L08033F5C:
	movs	r0, #0
	str	r0, [r4, #0x18]
	str	r0, [r4, #0x1c]
	b	.L08033F9E
.L08033F64:
	adds	r0, r6, #0
	cmp	r6, #0
	bge	.L08033F6C
	rsbs	r0, r6, #0
.L08033F6C:
	adds	r6, r0, #0
	cmp	r5, #1
	beq	.L08033F8C
	cmp	r5, #1
	bgt	.L08033F7C
	cmp	r5, #0
	beq	.L08033F86
	b	.L08033F9E
.L08033F7C:
	cmp	r5, #2
	beq	.L08033F94
	cmp	r5, #3
	beq	.L08033F9A
	b	.L08033F9E
.L08033F86:
	str	r6, [r4, #0x1c]
	str	r1, [r4, #0x18]
	b	.L08033F9E
.L08033F8C:
	rsbs	r0, r6, #0
	str	r0, [r4, #0x1c]
	str	r1, [r4, #0x18]
	b	.L08033F9E
.L08033F94:
	rsbs	r0, r6, #0
	str	r0, [r4, #0x18]
	b	.L08033F9C
.L08033F9A:
	str	r6, [r4, #0x18]
.L08033F9C:
	str	r1, [r4, #0x1c]
.L08033F9E:
	adds	r0, r4, #0
	adds	r0, #0x40
	adds	r5, r0, #0
	ldrb	r0, [r5]
	cmp	r7, r0
	beq	.L08033FD2
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r7, #2
	beq	.L08033FB8
	cmp	r7, #3
	beq	.L08033FBC
	b	.L08033FBE
.L08033FB8:
	movs	r1, #8
	b	.L08033FC2
.L08033FBC:
	movs	r1, #5
.L08033FBE:
	cmp	r1, #0
	blt	.L08033FCC
.L08033FC2:
	adds	r0, r4, #0
	movs	r2, #1
	bl	sub_08032118
	b	.L08033FD2
.L08033FCC:
	adds	r0, r4, #0
	bl	sub_0803215C
.L08033FD2:
	strb	r7, [r5]
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08033F14, .-func_08033F14

@ ============================================================
@ func_08033FDC   stan 0x08034248   ours 0x08033FDC (rom 0x033FDC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08033FDC
	.type func_08033FDC, %function
func_08033FDC:
	ldr	r3, [pc, #0x10]
	adds	r0, #0x30
	ldrb	r2, [r0]
	lsls	r0, r2, #2
	adds	r0, r0, r2
	adds	r0, r0, r1
	lsls	r0, r0, #1
	adds	r0, r0, r3
	ldrh	r0, [r0]
	bx	lr
	.word	0x080F0CB0
	.size func_08033FDC, .-func_08033FDC

@ ============================================================
@ func_08033FF4   stan 0x08034260   ours 0x08033FF4 (rom 0x033FF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08033FF4
	.type func_08033FF4, %function
func_08033FF4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	adds	r6, r0, #0
	adds	r7, r6, #0
	adds	r7, #0x41
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.L08034008
	movs	r0, #0
	b	.L0803405E
.L08034008:
	ldr	r5, [r6]
	add	r4, sp, #0x10
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	sub_0801FC28
	ldr	r0, [r6, #0x34]
	bl	sub_0809E094
	ldr	r1, [r6, #0x3c]
	str	r0, [sp]
	ldr	r0, [r6, #0x38]
	str	r0, [sp, #4]
	add	r0, sp, #8
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_08032E88
	add	r0, sp, #8
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0803403E
	movs	r0, #1
	strb	r0, [r7]
	movs	r0, #0
	b	.L0803405E
.L0803403E:
	ldr	r0, [r6, #0x38]
	adds	r1, r6, #0
	adds	r1, #0x30
	ldrb	r1, [r1]
	add	r2, sp, #8
	bl	func_0809E3C0
	ldr	r1, [pc, #0x18]
	ldr	r0, [sp, #0x18]
	ands	r0, r1
	str	r0, [sp, #0x18]
	ldr	r0, [r6, #0x34]
	add	r1, sp, #0x18
	bl	sub_0809E21C
	movs	r0, #1
.L0803405E:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFF0000
	.size func_08033FF4, .-func_08033FF4

@ ============================================================
@ func_0803406C   stan 0x080342D8   ours 0x0803406C (rom 0x03406C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803406C
	.type func_0803406C, %function
func_0803406C:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r0, [r5, #0x34]
	bl	sub_0809DD74
	bl	func_08033684
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803408E
	adds	r0, r5, #0
	bl	func_08033FF4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080340EA
.L0803408E:
	movs	r0, #0xb4
	bl	func_080AB1C0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x58]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x54]
	ands	r1, r0
	str	r1, [sp]
	ldr	r4, [r5, #0x34]
	adds	r0, r4, #0
	bl	sub_0809E094
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0809E0A4
	adds	r1, r0, #0
	movs	r0, #0x80
	lsls	r0, r0, #1
	subs	r0, r0, r1
	bl	func_080AB1C0
	lsrs	r0, r0, #6
	adds	r0, #2
	lsls	r0, r0, #0x18
	ldr	r2, [pc, #0x30]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp]
	ldr	r0, [r5, #0x34]
	mov	r1, sp
	bl	sub_0809E210
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r5, #0
	movs	r1, #0
	movs	r3, #0
	bl	func_08033F14
.L080340EA:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
	.size func_0803406C, .-func_0803406C

@ ============================================================
@ func_08034100   stan 0x0803436C   ours 0x08034100 (rom 0x034100)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08034100
	.type func_08034100, %function
func_08034100:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	str	r0, [sp, #0x24]
	ldr	r0, [r0]
	str	r0, [sp, #0x28]
	ldr	r3, [sp, #0x24]
	adds	r3, #0x30
	ldrb	r1, [r3]
	ldr	r2, [sp, #0x24]
	ldr	r0, [r2, #0x38]
	lsls	r1, r1, #3
	mov	r2, sp
	adds	r1, r0, r1
	ldm	r1!, {r4, r5}
	stm	r2!, {r4, r5}
	ldrb	r1, [r3]
	bl	func_0809E3CC
	ldr	r0, [sp, #0x24]
	ldr	r1, [r0, #0x3c]
	mov	r0, sp
	ldr	r2, [sp, #0x28]
	bl	func_08033318
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08034140
	b	.L0803468E
.L08034140:
	ldr	r1, [sp, #0x24]
	ldr	r5, [r1, #0x10]
	cmp	r5, #0
	beq	.L080341AE
	ldr	r2, [r1, #0x3c]
	add	r4, sp, #0x18
	adds	r0, r4, #0
	mov	r1, sp
	ldr	r3, [sp, #0x28]
	bl	func_080335C4
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #4
	beq	.L08034178
	cmp	r0, #4
	bgt	.L0803416C
	cmp	r0, #3
	beq	.L08034172
	b	.L08034198
.L0803416C:
	cmp	r0, #5
	beq	.L08034192
	b	.L08034198
.L08034172:
	ldrh	r0, [r4, #2]
	subs	r0, #0x18
	b	.L08034196
.L08034178:
	movs	r0, #2
	ldrsh	r2, [r4, r0]
	mov	r0, sp
	ldrb	r0, [r0, #1]
	movs	r1, #7
	ands	r0, r1
	adds	r1, r2, #0
	adds	r1, #0x18
	cmp	r0, #3
	bhi	.L0803418E
	subs	r1, #0x38
.L0803418E:
	strh	r1, [r4, #2]
	b	.L08034198
.L08034192:
	ldrh	r0, [r4, #2]
	subs	r0, #0x28
.L08034196:
	strh	r0, [r4, #2]
.L08034198:
	ldr	r0, [sp, #0x24]
	adds	r0, #0x30
	ldrb	r1, [r0]
	movs	r0, #0
	ldrsh	r2, [r4, r0]
	add	r0, sp, #0x18
	movs	r4, #2
	ldrsh	r3, [r0, r4]
	adds	r0, r5, #0
	bl	func_08034990
.L080341AE:
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #8
	bls	.L080341BC
	b	.L0803468E
.L080341BC:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080341CC
	.word	0x0803468E
	.word	0x080341F0
	.word	0x08034278
	.word	0x0803437E
	.word	0x080343AA
	.word	0x080343D8
	.word	0x08034414
	.word	0x08034580
	.word	0x080345C8
	.word	0x682D9D0A
	.word	0x20D846A9
	.word	0x99094481
	.word	0x5E8E220A
	.word	0x5F4C250E
	.word	0xAC0246A0
	.word	0x88212202
	.word	0x1C184B19
	.word	0x43104008
	.word	0x04368020
	.word	0x203F0C31
	.word	0x40014682
	.word	0x78650089
	.word	0x1C102203
	.word	0x43084028
	.word	0x0DB67060
	.word	0x1C188861
	.word	0x43304008
	.word	0x46418060
	.word	0x46880409
	.word	0x46550C08
	.word	0x00804028
	.word	0x400A78E1
	.word	0x70E24302
	.word	0x0D804640
	.word	0x88A04680
	.word	0x46414003
	.word	0x80A3430B
	.word	0x682A464D
	.word	0x1C21980A
	.word	0xFF30F09E
	.word	0x46A02601
	.word	0x0000E20F
	.word	0xFFFFFC00
	.word	0x4681A802
	.word	0xFEA6F7DA
	.word	0x6809990A
	.word	0x22E04688
	.word	0x9C094490
	.word	0x5E25200A
	.word	0x5E66210E
	.word	0x2202AF04
	.word	0x4B1E8839
	.word	0x40081C18
	.word	0x80384310
	.word	0x0C29042D
	.word	0x4692223F
	.word	0x00894011
	.word	0x2203787C
	.word	0x40201C10
	.word	0x70784308
	.word	0x88790DAD
	.word	0x40081C18
	.word	0x80784328
	.word	0x0C300436
	.word	0x40204654
	.word	0x78F90080
	.word	0x4302400A
	.word	0x0DB670FA
	.word	0x400388B8
	.word	0x80BB4333
	.word	0x682B4645
	.word	0x1C39980A
	.word	0xF09E464A
	.word	0x4648FEEF
	.word	0xFEAAF7DA
	.word	0x46C80600
	.word	0xD0002800
	.word	0x4640E1C5
	.word	0xFEBAF7DA
	.word	0xD0052800
	.word	0xD0212801
	.word	0x0000E1BD
	.word	0xFFFFFC00
	.word	0x6804980A
	.word	0x004921AE
	.word	0xAD071864
	.word	0x46411C38
	.word	0xFEACF7DA
	.word	0x46687839
	.word	0x78003011
	.word	0x43080200
	.word	0x31124669
	.word	0x04097809
	.word	0x1C284301
	.word	0xFECAF7D9
	.word	0x980A6822
	.word	0xF09E1C29
	.word	0xE012FEBD
	.word	0x68149A0A
	.word	0x006D25AE
	.word	0x466D1964
	.word	0x4640351D
	.word	0xFEB0F7DA
	.word	0x1C281C01
	.word	0xFEDCF7D9
	.word	0x980A6822
	.word	0xF09E1C29
	.word	0x2600FEA9
	.word	0x9909E189
	.word	0x24FF6BC8
	.word	0x190000A4
	.word	0xF7D82101
	.word	0x9A09FA15
	.word	0x19006BD0
	.word	0x78494669
	.word	0xFA2CF7D8
	.word	0x68209C0A
	.word	0x466930A0
	.word	0x68027849
	.word	0x9909E02B
	.word	0x4C096BC8
	.word	0x21011900
	.word	0xFF54F7D8
	.word	0x6BD09A09
	.word	0x46691900
	.word	0xF7D87849
	.word	0x9C0AFF6B
	.word	0x309C6820
	.word	0x78494669
	.word	0xE0166802
	.word	0x000005DC
	.word	0x6BC89909
	.word	0x19004C0C
	.word	0xF7D82101
	.word	0x9A09FF3D
	.word	0x19006BD0
	.word	0x78494669
	.word	0xFF90F7D8
	.word	0x68229C0A
	.word	0x4668329C
	.word	0x31107841
	.word	0x1C206812
	.word	0xFE62F09E
	.word	0xAD022602
	.word	0xE14046A8
	.word	0x000005DC
	.word	0x78414668
	.word	0x9A0A3136
	.word	0x6C026810
	.word	0xF09E980A
	.word	0x1C07FE53
	.word	0xD1002F00
	.word	0x6978E12F
	.word	0x1C386D01
	.word	0xFE48F09E
	.word	0x28000600
	.word	0x6978D004
	.word	0x1C386F01
	.word	0xFE40F09E
	.word	0x6D416978
	.word	0xF09E1C38
	.word	0x0600FE3B
	.word	0x46A0AC02
	.word	0xD0452800
	.word	0x6F416978
	.word	0xF09E1C38
	.word	0x211CFE31
	.word	0xD81E2805
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x0803447C
	.word	0x08034494
	.word	0x08034498
	.word	0x0803449C
	.word	0x080344A0
	.word	0x080344A4
	.word	0x080344A8
	.word	0xE008211C
	.word	0xE006211D
	.word	0xE004211E
	.word	0xE002211F
	.word	0xE0002120
	.word	0x9D0A2121
	.word	0x20AE682C
	.word	0x18240040
	.word	0x361E466E
	.word	0x1C28AD02
	.word	0xFBE4F7D9
	.word	0x46687829
	.word	0x78003009
	.word	0x43080200
	.word	0x310A4669
	.word	0x04097809
	.word	0x1C304301
	.word	0xFE00F7D9
	.word	0x980A6822
	.word	0xF09E1C31
	.word	0x46A8FDF3
	.word	0x6D816978
	.word	0xF09E1C38
	.word	0x0600FDEB
	.word	0xD03A2800
	.word	0x6F816978
	.word	0xF09E1C38
	.word	0x2105FDE3
	.word	0xD81E2805
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x08034518
	.word	0x08034530
	.word	0x08034534
	.word	0x08034538
	.word	0x0803453C
	.word	0x08034540
	.word	0x08034544
	.word	0xE0082105
	.word	0xE0062106
	.word	0xE0042107
	.word	0xE0022108
	.word	0xE0002109
	.word	0x9A0A210A
	.word	0x24AE6815
	.word	0x192D0064
	.word	0x361F466E
	.word	0x1C20AC08
	.word	0xFCEAF7D9
	.word	0x1C307821
	.word	0xFDE2F7D9
	.word	0x980A682A
	.word	0xF09E1C31
	.word	0x6978FDAF
	.word	0x68023088
	.word	0x213C1C38
	.word	0xFDA8F09E
	.word	0xE0882602
	.word	0x78414668
	.word	0x9D0A312E
	.word	0x6C026828
	.word	0xF09E1C28
	.word	0x1C04FD9D
	.word	0xD07A2C00
	.word	0x6D016960
	.word	0xF09E1C20
	.word	0x0600FD93
	.word	0xD0042800
	.word	0x6F016960
	.word	0xF09E1C20
	.word	0x6960FD8B
	.word	0x68023088
	.word	0x213C1C20
	.word	0xFD86F09E
	.word	0xA8022602
	.word	0xE0644680
	.word	0x78414668
	.word	0x344C1C0C
	.word	0x6BD09A09
	.word	0x00AD25FF
	.word	0xF7D81940
	.word	0x2800F851
	.word	0x7980D055
	.word	0x0F400740
	.word	0x2805270F
	.word	0x0080D81D
	.word	0x18404901
	.word	0x46876800
	.word	0x080345FC
	.word	0x08034614
	.word	0x08034618
	.word	0x0803461C
	.word	0x08034620
	.word	0x08034624
	.word	0x08034628
	.word	0xE008270F
	.word	0xE0062710
	.word	0xE0042711
	.word	0xE0022712
	.word	0xE0002713
	.word	0x99092714
	.word	0x68016808
	.word	0x1C216BCA
	.word	0xFD4AF09E
	.word	0x6BD09A09
	.word	0x00A424FF
	.word	0x46691900
	.word	0xF7D87849
	.word	0x9D0AF9A7
	.word	0x20AE682C
	.word	0x18240040
	.word	0x3621466E
	.word	0x1C28AD02
	.word	0xF7D91C39
	.word	0x7829FB13
	.word	0x30094668
	.word	0x02007800
	.word	0x46694308
	.word	0x7809310A
	.word	0x43010409
	.word	0xF7D91C30
	.word	0x6822FD2F
	.word	0x1C31980A
	.word	0xFD22F09E
	.word	0x46A82602
	.byte	0x01
	.byte	0xE0
.L0803468E:
	movs	r0, #0
	b	.L080346BE
	.word	0x4640490F
	.word	0xF09E2203
	.word	0x2E03FD58
	.word	0x20C8D00D
	.word	0xFD8DF076
	.word	0x19914642
	.word	0x42887809
	.word	0x9C09D205
	.word	0x1C316B60
	.word	0xF0692201
	.word	0x2001FD0C
.L080346BE:
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0CF6
	.size func_08034100, .-func_08034100

@ ============================================================
@ func_080346D4   stan 0x08034940   ours 0x080346D4 (rom 0x0346D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080346D4
	.type func_080346D4, %function
func_080346D4:
	push	{r4, r5, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	ldr	r0, [r5]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldrh	r2, [r0, #0xa]
	lsls	r0, r2, #0x1b
	lsrs	r0, r0, #0x1b
	cmp	r0, #5
	bls	.L08034710
	subs	r0, #6
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #2
	lsls	r0, r2, #0x15
	lsrs	r0, r0, #0x1a
	adds	r1, r1, r0
	adds	r0, r5, #0
	adds	r0, #0x30
	ldrb	r0, [r0]
	ldr	r2, [pc, #0x30]
	adds	r0, r0, r2
	cmp	r1, r0
	blo	.L0803479C
.L08034710:
	ldrh	r0, [r5, #4]
	cmp	r0, #0x11
	beq	.L08034740
	cmp	r0, #0x11
	ble	.L08034758
	cmp	r0, #0x25
	bne	.L08034758
	mov	r4, sp
	mov	r0, sp
	bl	sub_08009AE4
	mov	r0, sp
	movs	r1, #0
	ldrsh	r2, [r0, r1]
	movs	r0, #2
	ldrsh	r3, [r4, r0]
	adds	r0, r5, #0
	movs	r1, #2
	bl	sub_0801FC0C
	b	.L08034758
	.word	0x03850000
	.byte	0x00
	.byte	0x00
.L08034740:
	add	r4, sp, #4
	adds	r0, r4, #0
	bl	sub_08009AF0
	movs	r1, #0
	ldrsh	r2, [r4, r1]
	movs	r0, #2
	ldrsh	r3, [r4, r0]
	adds	r0, r5, #0
	movs	r1, #2
	bl	sub_0801FC0C
.L08034758:
	ldr	r0, [r5, #0x38]
	adds	r1, r5, #0
	adds	r1, #0x30
	ldrb	r1, [r1]
	bl	func_0809E3CC
	ldr	r0, [r5, #0x34]
	add	r1, sp, #8
	bl	sub_0809E234
	movs	r2, #0xa
	ldrsh	r1, [r5, r2]
	movs	r0, #0xb4
	lsls	r0, r0, #1
	cmp	r1, r0
	bne	.L0803477C
	movs	r2, #1
	b	.L08034786
.L0803477C:
	ldr	r0, [pc, #0x18]
	movs	r2, #2
	cmp	r1, r0
	bgt	.L08034786
	movs	r2, #3
.L08034786:
	movs	r3, #0x80
	lsls	r3, r3, #8
	adds	r0, r5, #0
	movs	r1, #1
	bl	func_08033F14
	movs	r0, #1
	b	.L0803479E
	.word	0x01670000
	.byte	0x00
	.byte	0x00
.L0803479C:
	movs	r0, #0
.L0803479E:
	add	sp, #0xc
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080346D4, .-func_080346D4

@ ============================================================
@ func_080347A8   stan 0x08034A14   ours 0x080347A8 (rom 0x0347A8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080347A8
	.type func_080347A8, %function
func_080347A8:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #0x10
	mov	r8, r0
	adds	r4, r1, #0
	ldr	r0, [pc, #0x70]
	mov	sb, r0
	adds	r5, r4, #0
	adds	r5, #0x30
	ldrb	r0, [r5]
	lsls	r0, r0, #2
	add	r0, sb
	ldr	r3, [r0]
	movs	r6, #0
	str	r6, [sp]
	movs	r0, #4
	str	r0, [sp, #4]
	str	r6, [sp, #8]
	add	r0, sp, #0xc
	strb	r6, [r0]
	mov	r0, r8
	movs	r2, #3
	bl	func_08032250
	ldr	r0, [pc, #0x4c]
	mov	r1, r8
	str	r0, [r1, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	sub_080D30C8
	adds	r1, r0, #0
	ldr	r2, [pc, #0x40]
	ldrb	r5, [r5]
	lsls	r0, r5, #1
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r3, [r4]
	lsls	r5, r5, #2
	add	r5, sb
	mov	r0, r8
	adds	r0, #0x8c
	movs	r4, #2
	str	r4, [sp]
	ldr	r4, [r5]
	str	r4, [sp, #4]
	add	r4, sp, #8
	strb	r6, [r4]
	bl	func_080A4438
	mov	r0, r8
	adds	r0, #0xd0
	strh	r6, [r0]
	mov	r0, r8
	add	sp, #0x10
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080F0D18
	.word	0x080E5D44
	.word	0x080F0D50
	.word	0x1C04B510
	.word	0xFDB2F7FD
	.word	0x30D01C20
	.word	0x28008800
	.word	0x1C21D016
	.word	0x780831CB
	.word	0xD10A2800
	.word	0x30B41C20
	.word	0xFEEEF029
	.word	0x28000780
	.word	0x1C21DA05
	.word	0x200131C8
	.word	0x2000E000
	.word	0x1C217008
	.word	0x880831D0
	.word	0x80083801
	.word	0xBC01BC10
	.word	0x00004700
	.size func_080347A8, .-func_080347A8

@ ============================================================
@ sub_0803487C   no stan match   ours 0x0803487C (rom 0x03487C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803487C
	.type sub_0803487C, %function
sub_0803487C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_08032424
	adds	r0, r5, #0
	adds	r0, #0xd0
	ldrh	r0, [r0]
	cmp	r0, #0
	beq	.L0803497E
	add	r3, sp, #0x34
	ldr	r0, [r4]
	ldr	r1, [r4, #8]
	str	r0, [sp, #0x34]
	str	r1, [r3, #4]
	adds	r0, r5, #0
	adds	r0, #0xcc
	movs	r2, #0
	ldrsh	r1, [r0, r2]
	adds	r0, #2
	movs	r6, #0
	ldrsh	r2, [r0, r6]
	movs	r6, #0xc
	ldrsh	r0, [r4, r6]
	subs	r1, r1, r0
	mov	sb, r1
	movs	r1, #0xe
	ldrsh	r0, [r4, r1]
	subs	r0, r2, r0
	mov	r8, r0
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r4, r0, r2
	adds	r6, r5, #0
	adds	r6, #0x8c
	mov	sl, r3
	adds	r0, r5, #0
	adds	r0, #0xb4
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	adds	r0, #4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r7, sp, #0x14
	mov	r2, sl
	ldr	r3, [r2, #4]
	ldr	r2, [r6]
	adds	r0, r5, #0
	adds	r0, #0x90
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08034928
	ldrh	r0, [r6, #0xc]
	adds	r1, r5, #0
	adds	r1, #0x9c
	str	r4, [sp]
	adds	r4, r7, #0
	str	r4, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	mov	r1, sb
	mov	r2, r8
	movs	r3, #0x55
	ldr	r4, [pc, #8]
	bl	sub_080D30D4
	b	.L0803492A
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L08034928:
	movs	r0, #0
.L0803492A:
	cmp	r0, #0
	beq	.L0803497E
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r5, r0, #0
	cmp	r1, #0
	beq	.L0803497E
	mov	r0, sl
	ldr	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08034960
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L0803497A
.L08034960:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L0803497A
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L0803497A:
	movs	r0, #0
	strb	r0, [r5]
.L0803497E:
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size sub_0803487C, .-sub_0803487C

@ ============================================================
@ func_08034990   stan 0x08034BFC   ours 0x08034990 (rom 0x034990)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08034990
	.type func_08034990, %function
func_08034990:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r2, #0
	adds	r5, r3, #0
	ldr	r0, [pc, #0x34]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r1, [r1]
	adds	r0, r6, #0
	adds	r0, #0xb4
	bl	func_0805E5A4
	adds	r0, r6, #0
	adds	r0, #0xc8
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	adds	r0, #1
	strh	r4, [r0]
	adds	r0, #2
	strh	r5, [r0]
	adds	r1, r6, #0
	adds	r1, #0xd0
	movs	r0, #0x3c
	strh	r0, [r1]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080F0D50
	.word	0x78003030
	.word	0x00004770
	.word	0x47706900
	.size func_08034990, .-func_08034990

@ ============================================================
@ sub_080349E0   no stan match   ours 0x080349E0 (rom 0x0349E0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080349E0
	.type sub_080349E0, %function
sub_080349E0:
	push	{r4, lr}
	adds	r4, r1, #0
	adds	r3, r2, #0
	adds	r1, r0, #0
	adds	r1, #0x30
	ldrb	r1, [r1]
	adds	r2, r4, #0
	bl	func_08033918
	pop	{r4}
	pop	{r0}
	bx	r0
	.size sub_080349E0, .-sub_080349E0

@ ============================================================
@ func_080349F8   stan 0x08034C64   ours 0x080349F8 (rom 0x0349F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080349F8
	.type func_080349F8, %function
func_080349F8:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r1, #0
	ldr	r4, [pc, #0x70]
	ldr	r1, [r4]
	bl	sub_080D30C8
	ldr	r1, [r4, #8]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r5, [r0]
	cmp	r5, #0
	beq	.L08034A74
	ldrh	r1, [r6]
	lsls	r0, r1, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r2, r0, #6
	cmp	r2, #0
	bge	.L08034A20
	adds	r2, #0x18
.L08034A20:
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #2
	lsls	r1, r1, #0x15
	lsrs	r1, r1, #0x1a
	adds	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r4, [r5, #4]
	ldrh	r1, [r5]
	lsls	r1, r1, #3
	adds	r1, r4, r1
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r4, #0
	add	r2, sp, #4
	movs	r3, #0
	bl	func_080D7684
	subs	r0, r0, r4
	asrs	r0, r0, #3
	subs	r0, #1
	ldrh	r1, [r5]
	cmp	r0, r1
	bhs	.L08034A74
	ldr	r1, [r5, #4]
	lsls	r0, r0, #3
	adds	r0, r0, r1
	ldr	r0, [r0, #4]
	cmp	r0, #0
	beq	.L08034A74
	ldrh	r1, [r0, #0xa]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	movs	r0, #0x1d
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	b	.L08034A76
	.word	0x221C0000
	.byte	0x0F
	.byte	0x08
.L08034A74:
	movs	r0, #0
.L08034A76:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080349F8, .-func_080349F8

@ ============================================================
@ sub_08034A80   no stan match   ours 0x08034A80 (rom 0x034A80)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08034A80
	.type sub_08034A80, %function
sub_08034A80:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	adds	r7, r3, #0
	add	r0, sp, #4
	adds	r1, r5, #0
	bl	sub_0809DD64
	ldrh	r1, [r5, #0x12]
	ldr	r0, [pc, #8]
	cmp	r1, r0
	beq	.L08034AA4
	adds	r0, r1, #0
	b	.L08034AA6
	.word	0x0000FFFF
.L08034AA4:
	ldr	r0, [sp, #0x24]
.L08034AA6:
	str	r0, [sp]
	adds	r0, r4, #0
	adds	r1, r6, #0
	add	r2, sp, #4
	movs	r3, #2
	bl	sub_08031E70
	ldr	r0, [pc, #0x68]
	str	r0, [r4, #0x14]
	str	r5, [r4, #0x30]
	str	r7, [r4, #0x34]
	ldr	r0, [sp, #0x20]
	str	r0, [r4, #0x38]
	ldrb	r0, [r5, #0xc]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r2, #0
	strb	r0, [r1]
	ldrh	r0, [r5, #0xc]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x1b
	adds	r1, #1
	strb	r0, [r1]
	ldrb	r0, [r5, #0xd]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r1, #1
	strb	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0x3f
	strb	r2, [r0]
	ldr	r0, [r5, #0xc]
	lsls	r0, r0, #7
	lsrs	r0, r0, #0x16
	adds	r1, #2
	strh	r0, [r1]
	adds	r1, #2
	ldr	r0, [sp, #0x2c]
	strh	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0x44
	mov	r1, sp
	ldrh	r1, [r1, #0x24]
	strh	r1, [r0]
	adds	r1, r4, #0
	adds	r1, #0x46
	ldr	r0, [sp, #0x28]
	strh	r0, [r1]
	ldr	r0, [r4, #0x30]
	ldrh	r1, [r0, #0x12]
	ldr	r0, [pc, #0x14]
	cmp	r1, r0
	bne	.L08034B28
	adds	r0, r4, #0
	movs	r1, #1
	bl	sub_08034C94
	b	.L08034B3A
	.word	0x66180000
	.word	0xFFFF080E
	.byte	0x00
	.byte	0x00
.L08034B28:
	movs	r0, #1
	strb	r0, [r4, #6]
	ldrh	r1, [r5, #0x12]
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08034B3A
	adds	r0, r4, #0
	bl	sub_08031F44
.L08034B3A:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xB082B570
	.word	0x1C0E1C05
	.word	0x61684808
	.word	0x46686B2C
	.word	0xF7FD1C29
	.word	0x1C20F9D5
	.word	0xF0694669
	.word	0x79A8F91F
	.word	0xD0052800
	.word	0x6B288C69
	.word	0xE0048241
	.word	0x080E6618
	.word	0x48256B29
	.word	0x6BA88248
	.word	0xD02F2800
	.word	0x1C286B2B
	.word	0x7801303C
	.word	0x4021241F
	.word	0x20207B1A
	.word	0x40104240
	.word	0x73184308
	.word	0x1C286B2B
	.word	0x7801303D
	.word	0x4001201F
	.word	0x899A0149
	.word	0x40104819
	.word	0x81984308
	.word	0x1C286B2B
	.word	0x7801303E
	.word	0x00894021
	.word	0x207D7B5A
	.word	0x40104240
	.word	0x73584308
	.word	0x1C286B2B
	.word	0x88023040
	.word	0x40024810
	.word	0x68D803D2
	.word	0x4008490F
	.word	0x60D84310
	.word	0x6168480E
	.word	0x29006929
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF09E2103
	.word	0x2001FA6B
	.word	0x28004030
	.word	0x1C28D002
	.word	0xFD02F7CB
	.word	0xBC70B002
	.word	0x4700BC01
	.word	0x0000FFFF
	.word	0xFFFFFC1F
	.word	0x000003FF
	.word	0xFE007FFF
	.word	0x080E5690
	.word	0x1C04B510
	.word	0xFFC6F7EA
	.word	0xF0696B20
	.word	0xBC10F8F3
	.word	0x4700BC01
	.word	0x2100B500
	.word	0x69417181
	.word	0x21016BCA
	.word	0xFA44F09E
	.word	0x4700BC01
	.word	0x1C04B510
	.word	0xFA62F000
	.word	0x28008CA0
	.word	0x3801D001
	.word	0x8CE0E000
	.word	0x692284A0
	.word	0xD0042A00
	.word	0x68C16850
	.word	0xF09E1C10
	.word	0xBC10FA2D
	.word	0x4700BC01
	.word	0x1C02B500
	.word	0x8A086B11
	.word	0xD1022800
	.word	0x30421C10
	.word	0xBC028800
	.word	0x00004708
	.word	0x82016B00
	.word	0x00004770
	.size sub_08034A80, .-sub_08034A80

@ ============================================================
@ sub_08034C94   no stan match   ours 0x08034C94 (rom 0x034C94)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08034C94
	.type sub_08034C94, %function
sub_08034C94:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x34
	adds	r6, r0, #0
	str	r1, [sp, #0x14]
	cmp	r1, #0
	bgt	.L08034CAA
	b	.L08035104
.L08034CAA:
	ldr	r1, [r6, #0x38]
	movs	r0, #0x3c
	adds	r0, r0, r6
	mov	r8, r0
	adds	r2, r6, #0
	adds	r2, #0x3d
	str	r2, [sp, #0x30]
	cmp	r1, #0
	bne	.L08034CBE
	b	.L080350A6
.L08034CBE:
	ldr	r3, [sp, #0x14]
	cmp	r3, #2
	ble	.L08034CD0
	ldr	r0, [r6, #0x34]
	ldr	r1, [r1]
	bl	sub_080D30C8
	mov	r4, r8
	strb	r0, [r4]
.L08034CD0:
	ldr	r0, [r6, #0x38]
	mov	r2, r8
	ldrb	r1, [r2]
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r7, [r1]
	cmp	r7, #0
	bne	.L08034CE4
	b	.L080350A6
.L08034CE4:
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r3, #0xa2
	lsls	r3, r3, #1
	adds	r1, r1, r3
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldrh	r3, [r0, #0xa]
	lsls	r0, r3, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r2, r0, #6
	cmp	r2, #0
	bge	.L08034D02
	adds	r2, #0x18
.L08034D02:
	lsls	r1, r2, #4
	subs	r1, r1, r2
	lsls	r1, r1, #2
	lsls	r0, r3, #0x15
	lsrs	r0, r0, #0x1a
	adds	r1, r1, r0
	mov	sl, r1
	ldr	r4, [sp, #0x14]
	cmp	r4, #2
	ble	.L08034D3E
	str	r1, [sp, #0xc]
	ldr	r4, [r7, #4]
	ldrh	r1, [r7]
	lsls	r1, r1, #3
	adds	r1, r4, r1
	add	r2, sp, #0xc
	movs	r5, #0
	str	r5, [sp]
	adds	r0, r4, #0
	movs	r3, #0
	bl	func_080D7684
	subs	r0, r0, r4
	asrs	r0, r0, #3
	subs	r0, #1
	ldr	r1, [sp, #0x30]
	strb	r0, [r1]
	adds	r0, r6, #0
	adds	r0, #0x3e
	strb	r5, [r0]
.L08034D3E:
	ldr	r2, [sp, #0x30]
	ldrb	r1, [r2]
	ldrh	r3, [r7]
	cmp	r1, r3
	blo	.L08034D4A
	b	.L080350A6
.L08034D4A:
	lsls	r1, r1, #3
	ldr	r0, [r7, #4]
	adds	r3, r0, r1
	ldr	r4, [r3, #4]
	str	r4, [sp, #0x18]
	cmp	r4, #0
	bne	.L08034D5A
	b	.L080350A6
.L08034D5A:
	movs	r0, #0
	str	r0, [sp, #0x1c]
	ldr	r4, [r4]
	cmp	r4, #0
	bne	.L08034D66
	b	.L08035024
.L08034D66:
	ldr	r2, [sp, #0x18]
	ldrh	r1, [r2, #4]
	cmp	r1, #0
	bne	.L08034D70
	b	.L08035024
.L08034D70:
	adds	r0, r6, #0
	adds	r0, #0x3e
	ldrb	r2, [r0]
	mov	sb, r0
	cmp	r2, r1
	blo	.L08034D7E
	b	.L080350A6
.L08034D7E:
	ldr	r0, [sp, #0x18]
	movs	r1, #6
	ldrsh	r7, [r0, r1]
	movs	r1, #8
	ldrsh	r0, [r0, r1]
	mov	r8, r0
	ldr	r1, [sp, #0x18]
	ldrb	r0, [r1, #0xb]
	lsls	r1, r0, #0x1c
	lsrs	r5, r1, #0x1e
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L08034D9A
	b	.L08034F18
.L08034D9A:
	str	r4, [sp, #0x20]
	ldrh	r0, [r3]
	movs	r1, #0
	cmp	sl, r0
	blo	.L08034DA8
	mov	r2, sl
	subs	r1, r2, r0
.L08034DA8:
	str	r1, [sp, #0x10]
	ldr	r3, [sp, #0x14]
	cmp	r3, #2
	ble	.L08034DDC
	ldr	r0, [sp, #0x18]
	ldrh	r1, [r0, #4]
	lsls	r1, r1, #3
	adds	r1, r4, r1
	add	r2, sp, #0x10
	ldr	r3, [sp, #0x1c]
	str	r3, [sp]
	adds	r0, r4, #0
	movs	r3, #0
	bl	func_080DC120
	subs	r0, r0, r4
	asrs	r0, r0, #3
	mov	r4, sb
	strb	r0, [r4]
	ldr	r0, [sp, #0x18]
	ldrh	r1, [r0, #4]
	ldrb	r0, [r4]
	cmp	r0, r1
	blo	.L08034DDC
	subs	r0, r1, #1
	strb	r0, [r4]
.L08034DDC:
	mov	r1, sb
	ldrb	r0, [r1]
	lsls	r0, r0, #3
	ldr	r2, [sp, #0x20]
	adds	r4, r2, r0
	movs	r3, #0
	str	r3, [sp, #0x24]
	adds	r0, r6, #0
	adds	r0, #0x20
	str	r0, [sp, #0x2c]
	cmp	r2, r4
	beq	.L08034E28
.L08034DF4:
	ldrh	r1, [r2]
	str	r1, [sp, #0x24]
	movs	r3, #2
	ldrsh	r1, [r2, r3]
	ldrb	r0, [r2, #4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L08034E14
	cmp	r7, r1
	beq	.L08034E22
	movs	r5, #3
	cmp	r7, r1
	ble	.L08034E10
	movs	r5, #2
.L08034E10:
	adds	r7, r1, #0
	b	.L08034E22
.L08034E14:
	cmp	r8, r1
	beq	.L08034E22
	movs	r5, #0
	cmp	r8, r1
	ble	.L08034E20
	movs	r5, #1
.L08034E20:
	mov	r8, r1
.L08034E22:
	adds	r2, #8
	cmp	r2, r4
	bne	.L08034DF4
.L08034E28:
	movs	r1, #0
	ldrb	r0, [r4, #4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L08034E34
	movs	r1, #1
.L08034E34:
	mov	sb, r1
	movs	r1, #2
	ldrsh	r0, [r4, r1]
	mov	r3, r8
	subs	r2, r0, r3
	mov	r1, sb
	cmp	r1, #0
	beq	.L08034E46
	subs	r2, r0, r7
.L08034E46:
	str	r2, [sp, #0x28]
	cmp	r2, #0
	beq	.L08034EA2
	ldrh	r0, [r4]
	ldr	r3, [sp, #0x24]
	subs	r0, r0, r3
	movs	r1, #0x19
	adds	r3, r0, #0
	muls	r3, r1, r3
	adds	r0, r6, #0
	adds	r0, #0x3f
	ldrb	r1, [r0]
	mov	sl, r0
	cmp	r1, #0
	bne	.L08034E6E
	lsls	r0, r2, #0x10
	adds	r1, r3, #0
	bl	sub_080D0680
	b	.L08034E70
.L08034E6E:
	movs	r0, #0
.L08034E70:
	mov	r2, sb
	cmp	r2, #0
	beq	.L08034E86
	movs	r5, #3
	ldr	r3, [sp, #0x28]
	cmp	r3, #0
	bge	.L08034E80
	movs	r5, #2
.L08034E80:
	str	r0, [r6, #0x18]
	movs	r0, #0
	b	.L08034E8E
.L08034E86:
	ldr	r1, [sp, #0x28]
	lsrs	r5, r1, #0x1f
	mov	r2, sb
	str	r2, [r6, #0x18]
.L08034E8E:
	str	r0, [r6, #0x1c]
	movs	r3, #0
	str	r3, [sp, #0x1c]
	mov	r1, sl
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08034EA6
	movs	r2, #1
	str	r2, [sp, #0x1c]
	b	.L08034EA6
.L08034EA2:
	str	r2, [r6, #0x18]
	str	r2, [r6, #0x1c]
.L08034EA6:
	ldr	r3, [sp, #0x14]
	cmp	r3, #2
	ble	.L08034EFC
	adds	r1, r6, #0
	adds	r1, #0x40
	movs	r0, #0
	strh	r0, [r1]
	mov	r0, sb
	cmp	r0, #0
	beq	.L08034EDA
	ldr	r0, [sp, #0x10]
	ldrh	r1, [r4]
	cmp	r0, r1
	bhs	.L08034ED4
	ldr	r1, [r6, #0x18]
	ldr	r2, [sp, #0x24]
	subs	r0, r0, r2
	movs	r3, #0x19
	muls	r0, r3, r0
	muls	r0, r1, r0
	asrs	r0, r0, #0x10
	adds	r7, r7, r0
	b	.L08034FFA
.L08034ED4:
	movs	r0, #2
	ldrsh	r7, [r4, r0]
	b	.L08034FFA
.L08034EDA:
	ldr	r0, [sp, #0x10]
	ldrh	r1, [r4]
	cmp	r0, r1
	bhs	.L08034EF4
	ldr	r1, [r6, #0x1c]
	ldr	r2, [sp, #0x24]
	subs	r0, r0, r2
	movs	r3, #0x19
	muls	r0, r3, r0
	muls	r0, r1, r0
	asrs	r0, r0, #0x10
	add	r8, r0
	b	.L08034FFA
.L08034EF4:
	movs	r1, #2
	ldrsh	r0, [r4, r1]
	mov	r8, r0
	b	.L08034FFA
.L08034EFC:
	ldr	r2, [sp, #0x14]
	cmp	r2, #1
	bgt	.L08034F04
	b	.L08035012
.L08034F04:
	ldr	r0, [sp, #0x10]
	ldr	r3, [sp, #0x24]
	subs	r0, r0, r3
	movs	r4, #0x19
	adds	r1, r0, #0
	muls	r1, r4, r1
	adds	r0, r6, #0
	adds	r0, #0x40
	strh	r1, [r0]
	b	.L08034FFA
.L08034F18:
	lsls	r0, r2, #3
	adds	r3, r4, r0
	adds	r1, r4, #0
	movs	r0, #0x40
	adds	r0, r0, r6
	mov	sb, r0
	adds	r2, r6, #0
	adds	r2, #0x20
	str	r2, [sp, #0x2c]
	cmp	r1, r3
	beq	.L08034F50
.L08034F2E:
	movs	r4, #0
	ldrsh	r2, [r1, r4]
	ldrb	r0, [r1, #6]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	blt	.L08034F42
	cmp	r7, r2
	beq	.L08034F48
	adds	r7, r2, #0
	b	.L08034F48
.L08034F42:
	cmp	r8, r2
	beq	.L08034F48
	mov	r8, r2
.L08034F48:
	ldrh	r0, [r1, #4]
	adds	r1, #8
	cmp	r1, r3
	bne	.L08034F2E
.L08034F50:
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	ble	.L08034F5C
	movs	r0, #0
	mov	r1, sb
	strh	r0, [r1]
.L08034F5C:
	movs	r1, #0
	ldrb	r0, [r3, #6]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	blt	.L08034F68
	movs	r1, #1
.L08034F68:
	adds	r5, r1, #0
	movs	r2, #0
	ldrsh	r0, [r3, r2]
	mov	r1, r8
	subs	r4, r0, r1
	cmp	r5, #0
	beq	.L08034F78
	subs	r4, r0, r7
.L08034F78:
	mov	r2, sb
	ldrh	r0, [r2]
	cmp	r0, #0
	bne	.L08034FDE
	cmp	r4, #0
	beq	.L08034FDE
	adds	r0, r6, #0
	adds	r0, #0x3f
	ldrb	r1, [r0]
	movs	r2, #0
	mov	sl, r0
	cmp	r1, #0
	bne	.L08034F96
	movs	r2, #0x80
	lsls	r2, r2, #8
.L08034F96:
	ldrh	r0, [r3, #2]
	cmp	r0, #0
	beq	.L08034F9E
	muls	r2, r0, r2
.L08034F9E:
	cmp	r5, #0
	beq	.L08034FB8
	cmp	r4, #0
	bge	.L08034FAE
	movs	r5, #2
	rsbs	r0, r2, #0
	str	r0, [r6, #0x18]
	b	.L08034FB2
.L08034FAE:
	movs	r5, #3
	str	r2, [r6, #0x18]
.L08034FB2:
	movs	r0, #0
	str	r0, [r6, #0x1c]
	b	.L08034FCC
.L08034FB8:
	cmp	r4, #0
	bge	.L08034FC4
	movs	r5, #1
	rsbs	r0, r2, #0
	str	r0, [r6, #0x1c]
	b	.L08034FC8
.L08034FC4:
	movs	r5, #0
	str	r2, [r6, #0x1c]
.L08034FC8:
	movs	r0, #0
	str	r0, [r6, #0x18]
.L08034FCC:
	movs	r3, #0
	str	r3, [sp, #0x1c]
	mov	r4, sl
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08034FFA
	movs	r0, #1
	str	r0, [sp, #0x1c]
	b	.L08034FFA
.L08034FDE:
	cmp	r5, #0
	beq	.L08034FE8
	movs	r1, #0
	ldrsh	r7, [r3, r1]
	b	.L08034FEE
.L08034FE8:
	movs	r4, #0
	ldrsh	r2, [r3, r4]
	mov	r8, r2
.L08034FEE:
	movs	r0, #0
	str	r0, [r6, #0x18]
	str	r0, [r6, #0x1c]
	ldrb	r0, [r3, #6]
	lsls	r0, r0, #0x1e
	lsrs	r5, r0, #0x1e
.L08034FFA:
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	ble	.L08035012
	ldr	r2, [sp, #0x18]
	ldrh	r1, [r2, #0xa]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	adds	r0, r6, #0
	adds	r2, r7, #0
	mov	r3, r8
	bl	sub_0801FC0C
.L08035012:
	ldr	r3, [sp, #0x2c]
	ldrb	r0, [r3]
	cmp	r0, r5
	beq	.L0803505E
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	sub_08031F2C
	b	.L0803505E
.L08035024:
	ldr	r4, [sp, #0x14]
	cmp	r4, #1
	ble	.L08035040
	ldr	r0, [sp, #0x18]
	ldrh	r1, [r0, #0xa]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	movs	r3, #6
	ldrsh	r2, [r0, r3]
	movs	r4, #8
	ldrsh	r3, [r0, r4]
	adds	r0, r6, #0
	bl	sub_0801FC0C
.L08035040:
	ldr	r1, [sp, #0x18]
	ldrb	r0, [r1, #0xb]
	lsls	r0, r0, #0x1c
	lsrs	r1, r0, #0x1e
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r1
	beq	.L08035058
	adds	r0, r6, #0
	bl	sub_08031F2C
.L08035058:
	movs	r0, #0
	str	r0, [r6, #0x18]
	str	r0, [r6, #0x1c]
.L0803505E:
	ldr	r2, [sp, #0x14]
	cmp	r2, #1
	ble	.L08035076
	ldr	r4, [r6, #0x30]
	add	r0, sp, #4
	adds	r1, r6, #0
	bl	sub_08031F04
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	sub_0809DDA0
.L08035076:
	ldr	r3, [sp, #0x1c]
	cmp	r3, #0
	beq	.L0803508C
	ldr	r0, [r6, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r6, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08035092
.L0803508C:
	adds	r0, r6, #0
	adds	r0, #0x44
	b	.L08035096
.L08035092:
	adds	r0, r6, #0
	adds	r0, #0x46
.L08035096:
	ldrh	r1, [r0]
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L08035104
	adds	r0, r6, #0
	bl	sub_08031F44
	b	.L08035104
.L080350A6:
	ldr	r4, [sp, #0x14]
	cmp	r4, #1
	ble	.L080350C8
	adds	r0, r6, #0
	movs	r1, #0x8d
	lsls	r1, r1, #2
	bl	sub_0801FCCC
	ldr	r4, [r6, #0x30]
	add	r0, sp, #4
	adds	r1, r6, #0
	bl	sub_08031F04
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	sub_0809DDA0
.L080350C8:
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080350DA
	adds	r0, r6, #0
	movs	r1, #0
	bl	sub_08031F2C
.L080350DA:
	movs	r4, #0
	str	r4, [r6, #0x18]
	str	r4, [r6, #0x1c]
	adds	r0, r6, #0
	adds	r0, #0x44
	ldrh	r1, [r0]
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L080350F2
	adds	r0, r6, #0
	bl	sub_08031F44
.L080350F2:
	mov	r0, r8
	strb	r4, [r0]
	ldr	r1, [sp, #0x30]
	strb	r4, [r1]
	adds	r0, r6, #0
	adds	r0, #0x3e
	strb	r4, [r0]
	adds	r0, #2
	strh	r4, [r0]
.L08035104:
	add	sp, #0x34
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size sub_08034C94, .-sub_08034C94
