@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x08050000 - 0x08060000
@  file offset: 0x050000 - 0x060000
@  functions : 131
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_080500CE  @ ROM 0x0500CE  (86 bytes, 42 ins)  [Stan: sub_08050342 @ 08050342]
@   refs: 0x080E6D20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080500CE
	.type func_080500CE, %function
func_080500CE:
	ldrb	r0, [r7]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r1, #0x80
	lsls	r1, r1, #1
	lsls	r1, r0
	movs	r3, #0xc0
	lsls	r3, r3, #7
	adds	r0, r3, #0
	orrs	r1, r0
	ldr	r4, [sp, #0x7c]
	ldrh	r0, [r4]
	bics	r0, r1
	strh	r0, [r4]
	ldr	r0, [r7, #4]
	cmp	r0, #1
	bne	.L0805010E
	movs	r5, #0x98
	lsls	r5, r5, #1
	adds	r3, r7, r5
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0805010E
	ldr	r6, [sp, #0xdc]
	ldr	r0, [r6, #8]
	ldr	r2, [r0, #0x14]
	adds	r0, r6, #0
	adds	r1, r3, #0
	bl	func_080D30CC
.L0805010E:
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0x10]
	str	r1, [sp]
	add	sp, #0xb8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6D20
	.size func_080500CE, .-func_080500CE

@ ------------------------------------------------------------
@ func_08050128  @ ROM 0x050128  (72 bytes, 33 ins)  [Stan: func_0805039C @ 0805039C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050128
	.type func_08050128, %function
func_08050128:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	ldr	r6, [r4, #8]
	cmp	r6, #0
	bne	.L0805015C
	adds	r0, #0xd0
	bl	func_0804EE6C
	ldr	r0, [r4, #4]
	adds	r5, r4, #0
	adds	r5, #0x20
	cmp	r0, #1
	beq	.L0805014E
	movs	r0, #0x98
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, #0
	bl	func_08009948
.L0805014E:
	movs	r0, #0xa4
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, #0
	bl	func_08009948
	strb	r6, [r4, #0xc]
.L0805015C:
	ldr	r0, [r4, #8]
	cmp	r0, #0
	blt	.L0805016A
	cmp	r0, #2
	bgt	.L0805016A
	movs	r0, #1
	str	r0, [r4, #8]
.L0805016A:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08050128, .-func_08050128

@ ------------------------------------------------------------
@ func_08050170  @ ROM 0x050170  (22 bytes, 10 ins)  [Stan: func_080503E4 @ 080503E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050170
	.type func_08050170, %function
func_08050170:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_08050128
	movs	r0, #3
	str	r0, [r4, #8]
	movs	r0, #9
	strb	r0, [r4, #0xc]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08050170, .-func_08050170

@ ------------------------------------------------------------
@ func_08050188  @ ROM 0x050188  (18 bytes, 9 ins)  [Stan: func_080503FC @ 080503FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050188
	.type func_08050188, %function
func_08050188:
	push	{lr}
	adds	r1, r0, #0
	ldr	r0, [r1, #8]
	cmp	r0, #0
	beq	.L08050196
	movs	r0, #2
	str	r0, [r1, #8]
.L08050196:
	pop	{r0}
	bx	r0
	.size func_08050188, .-func_08050188

@ ------------------------------------------------------------
@ func_0805019C  @ ROM 0x05019C  (18 bytes, 9 ins)  [Stan: func_08050410 @ 08050410]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805019C
	.type func_0805019C, %function
func_0805019C:
	push	{lr}
	adds	r1, r0, #0
	ldr	r0, [r1, #8]
	cmp	r0, #0
	beq	.L080501AA
	movs	r0, #0
	str	r0, [r1, #8]
.L080501AA:
	pop	{r0}
	bx	r0
	.size func_0805019C, .-func_0805019C

@ ------------------------------------------------------------
@ func_080501B0  @ ROM 0x0501B0  (84 bytes, 38 ins)  [Stan: func_08050424 @ 08050424]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080501B0
	.type func_080501B0, %function
func_080501B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r0, #0
	adds	r7, r1, #0
	adds	r6, r3, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	mov	r8, r2
	ldr	r0, [r5, #8]
	cmp	r0, #0
	blt	.L080501E0
	cmp	r0, #2
	bgt	.L080501D4
	adds	r0, r5, #0
	bl	func_08050170
	b	.L080501E0
.L080501D4:
	cmp	r0, #6
	bgt	.L080501E0
	adds	r0, r5, #0
	adds	r0, #0xd0
	bl	func_0804EE6C
.L080501E0:
	adds	r4, r5, #0
	adds	r4, #0xec
	adds	r0, r4, #0
	adds	r1, r7, #0
	adds	r2, r6, #0
	bl	func_080AD794
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_080AD7AC
	movs	r0, #4
	str	r0, [r5, #8]
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080501B0, .-func_080501B0

@ ------------------------------------------------------------
@ func_08050204  @ ROM 0x050204  (490 bytes, 139 ins)  [Stan: func_08050478 @ 08050478]
@   refs: 0x08050274, 0x08050314, 0x080F9798
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050204
	.type func_08050204, %function
func_08050204:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	adds	r4, r0, #0
	str	r1, [sp, #8]
	str	r2, [sp, #0xc]
	mov	sb, r3
	ldr	r0, [sp, #0x30]
	mov	sl, r0
	ldr	r1, [sp, #0x34]
	mov	r8, r1
	ldr	r7, [sp, #0x38]
	ldr	r0, [r4, #8]
	cmp	r0, #0
	blt	.L08050240
	cmp	r0, #2
	bgt	.L08050234
	adds	r0, r4, #0
	bl	func_08050170
	b	.L08050240
.L08050234:
	cmp	r0, #6
	bgt	.L08050240
	adds	r0, r4, #0
	adds	r0, #0xd0
	bl	func_0804EE6C
.L08050240:
	movs	r5, #4
	movs	r6, #0xc
	cmp	r7, #0
	bne	.L08050262
	movs	r5, #3
	mov	r2, r8
	cmp	r2, #0
	bne	.L08050262
	movs	r5, #2
	mov	r0, sl
	cmp	r0, #0
	bne	.L08050262
	movs	r6, #0x1a
	mov	r1, sb
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r5, r0, #0x1f
.L08050262:
	cmp	r5, #4
	bhi	.L08050288
	lsls	r0, r5, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08050274
	.word	0x080502D4
	.word	0x080502C2
	.word	0x080502AE
	.word	0x0805029A
	.word	0x0805028A
.L08050288:
	movs	r5, #0
	cmp	r7, #0
	beq	.L08050298
	adds	r0, r7, #0
	bl	func_080D3330
	cmp	r0, r6
	bls	.L0805029A
.L08050298:
	ldr	r7, [pc, #0x70]
.L0805029A:
	mov	r2, r8
	cmp	r2, #0
	beq	.L080502AA
	mov	r0, r8
	bl	func_080D3330
	cmp	r0, r6
	bls	.L080502AE
.L080502AA:
	ldr	r0, [pc, #0x60]
	mov	r8, r0
.L080502AE:
	mov	r1, sl
	cmp	r1, #0
	beq	.L080502BE
	mov	r0, sl
	bl	func_080D3330
	cmp	r0, r6
	bls	.L080502C2
.L080502BE:
	ldr	r2, [pc, #0x4c]
	mov	sl, r2
.L080502C2:
	mov	r0, sb
	cmp	r0, #0
	beq	.L080502D0
	bl	func_080D3330
	cmp	r0, r6
	bls	.L080502D4
.L080502D0:
	ldr	r1, [pc, #0x38]
	mov	sb, r1
.L080502D4:
	ldr	r2, [sp, #0xc]
	cmp	r2, #0
	beq	.L080502E4
	adds	r0, r2, #0
	bl	func_080D3330
	cmp	r0, r6
	bls	.L080502E8
.L080502E4:
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #0xc]
.L080502E8:
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L080502F8
	adds	r0, r1, #0
	bl	func_080D3330
	cmp	r0, r6
	bls	.L080502FC
.L080502F8:
	ldr	r2, [pc, #0x10]
	str	r2, [sp, #8]
.L080502FC:
	cmp	r5, #4
	bhi	.L080503B6
	lsls	r0, r5, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080F9798
	.word	0x08050314
	.word	0x08050386
	.word	0x0805036E
	.word	0x08050356
	.word	0x0805033E
	.word	0x08050328
	.word	0x21061C28
	.word	0xF916F000
	.word	0x70084669
	.word	0x1C3A1C20
	.word	0xF0009B0F
	.word	0x1C28F923
	.word	0xF0002105
	.word	0x4669F90B
	.word	0x70083101
	.word	0x46421C20
	.word	0xF0009B0F
	.word	0x1C28F917
	.word	0xF0002104
	.word	0x4669F8FF
	.word	0x70083102
	.word	0x46521C20
	.word	0xF0009B0F
	.word	0x1C28F90B
	.word	0xF0002103
	.word	0x4669F8F3
	.word	0x70083103
	.word	0x464A1C20
	.word	0xF0009B0F
	.word	0x1C28F8FF
	.word	0xF0002102
	.word	0xA901F8E7
	.word	0x1C207008
	.word	0x9B0F9A03
	.word	0xF8F4F000
	.word	0x21011C28
	.word	0xF8DCF000
	.word	0x31054669
	.word	0x1C207008
	.word	0x9B0F9A02
	.word	0xF8E8F000
	.byte	0x00
	.byte	0xE0
.L080503B6:
	movs	r5, #0
	movs	r1, #0xae
	lsls	r1, r1, #1
	adds	r0, r4, r1
	str	r5, [r0]
	movs	r2, #0xac
	lsls	r2, r2, #1
	adds	r1, r4, r2
	movs	r0, #1
	str	r0, [r1]
	movs	r0, #6
	str	r0, [r4, #8]
	movs	r1, #0xe0
	lsls	r1, r1, #1
	adds	r0, r4, r1
	adds	r2, #8
	adds	r1, r4, r2
	movs	r2, #0
	bl	func_0805E594
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08050204, .-func_08050204

@ ------------------------------------------------------------
@ func_080503F0  @ ROM 0x0503F0  (364 bytes, 162 ins)  [Stan: func_08050664 @ 08050664]
@   refs: 0x080F9798
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080503F0
	.type func_080503F0, %function
func_080503F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r5, r0, #0
	adds	r7, r1, #0
	str	r2, [sp, #8]
	mov	sl, r3
	ldr	r0, [sp, #0x2c]
	mov	sb, r0
	ldr	r6, [sp, #0x30]
	cmp	r7, #0
	beq	.L08050418
	adds	r0, r7, #0
	bl	func_080D3330
	cmp	r0, #0x1c
	bls	.L0805041A
.L08050418:
	ldr	r7, [pc, #0x24]
.L0805041A:
	movs	r4, #7
	movs	r1, #0xc
	mov	r8, r1
	cmp	r6, #0
	bne	.L08050432
	movs	r4, #6
	mov	r2, sb
	cmp	r2, #0
	bne	.L08050432
	movs	r0, #0x1a
	mov	r8, r0
	movs	r4, #5
.L08050432:
	cmp	r4, #6
	beq	.L0805045A
	cmp	r4, #6
	bgt	.L08050444
	cmp	r4, #5
	beq	.L0805046E
	b	.L08050448
	.word	0x080F9798
.L08050444:
	cmp	r4, #7
	beq	.L0805044A
.L08050448:
	movs	r4, #5
.L0805044A:
	cmp	r6, #0
	beq	.L08050458
	adds	r0, r6, #0
	bl	func_080D3330
	cmp	r0, r8
	bls	.L0805045A
.L08050458:
	ldr	r6, [pc, #0x60]
.L0805045A:
	mov	r1, sb
	cmp	r1, #0
	beq	.L0805046A
	mov	r0, sb
	bl	func_080D3330
	cmp	r0, r8
	bls	.L0805046E
.L0805046A:
	ldr	r2, [pc, #0x50]
	mov	sb, r2
.L0805046E:
	mov	r0, sl
	cmp	r0, #0
	beq	.L0805047C
	bl	func_080D3330
	cmp	r0, r8
	bls	.L08050480
.L0805047C:
	ldr	r1, [pc, #0x3c]
	mov	sl, r1
.L08050480:
	ldr	r2, [sp, #8]
	cmp	r2, #0
	beq	.L08050490
	adds	r0, r2, #0
	bl	func_080D3330
	cmp	r0, r8
	bls	.L08050494
.L08050490:
	ldr	r0, [pc, #0x28]
	str	r0, [sp, #8]
.L08050494:
	adds	r0, r5, #0
	adds	r0, #0xd0
	bl	func_0804EE6C
	movs	r1, #0
	mov	r0, sp
	strb	r1, [r0]
	adds	r0, r5, #0
	mov	r1, sp
	adds	r2, r7, #0
	ldr	r3, [sp, #0x34]
	bl	func_08050584
	cmp	r4, #6
	beq	.L080504DC
	cmp	r4, #6
	bgt	.L080504C0
	cmp	r4, #5
	beq	.L080504F4
	b	.L08050524
	.word	0x080F9798
.L080504C0:
	cmp	r4, #7
	bne	.L08050524
	movs	r0, #7
	movs	r1, #4
	bl	func_0805055C
	mov	r1, sp
	adds	r1, #1
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r2, r6, #0
	ldr	r3, [sp, #0x34]
	bl	func_08050584
.L080504DC:
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_0805055C
	mov	r1, sp
	adds	r1, #2
	strb	r0, [r1]
	adds	r0, r5, #0
	mov	r2, sb
	ldr	r3, [sp, #0x34]
	bl	func_08050584
.L080504F4:
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0805055C
	mov	r1, sp
	adds	r1, #3
	strb	r0, [r1]
	adds	r0, r5, #0
	mov	r2, sl
	ldr	r3, [sp, #0x34]
	bl	func_08050584
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_0805055C
	add	r1, sp, #4
	strb	r0, [r1]
	adds	r0, r5, #0
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #0x34]
	bl	func_08050584
	b	.L08050526
.L08050524:
	movs	r4, #5
.L08050526:
	movs	r1, #0xae
	lsls	r1, r1, #1
	adds	r0, r5, r1
	str	r4, [r0]
	movs	r2, #0xac
	lsls	r2, r2, #1
	adds	r1, r5, r2
	movs	r0, #1
	str	r0, [r1]
	movs	r0, #6
	str	r0, [r5, #8]
	movs	r1, #0xe0
	lsls	r1, r1, #1
	adds	r0, r5, r1
	adds	r2, #8
	adds	r1, r5, r2
	movs	r2, #0
	bl	func_0805E594
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080503F0, .-func_080503F0

@ ------------------------------------------------------------
@ func_0805055C  @ ROM 0x05055C  (36 bytes, 18 ins)  [Stan: func_080507D0 @ 080507D0]
@   refs: 0x080F9798
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805055C
	.type func_0805055C, %function
func_0805055C:
	push	{lr}
	adds	r2, r0, #0
	cmp	r2, #7
	bls	.L08050566
	movs	r2, #0
.L08050566:
	subs	r0, r1, #1
	cmp	r0, #5
	bls	.L0805056E
	movs	r1, #1
.L0805056E:
	lsls	r0, r2, #1
	adds	r0, r0, r2
	lsls	r0, r0, #1
	adds	r0, r0, r1
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	pop	{r1}
	bx	r1
	.word	0x080F9798
	.size func_0805055C, .-func_0805055C

@ ------------------------------------------------------------
@ func_08050584  @ ROM 0x050584  (106 bytes, 49 ins)  [Stan: func_080507F8 @ 080507F8]
@   refs: 0x080E6D20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050584
	.type func_08050584, %function
func_08050584:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r7, r2, #0
	mov	r8, r3
	ldrb	r0, [r1]
	lsls	r1, r0, #0x19
	lsrs	r6, r1, #0x1b
	lsls	r0, r0, #0x1e
	adds	r5, r4, #0
	adds	r5, #0xd0
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bls	.L080505AA
	movs	r1, #3
	bl	func_080D0706
.L080505AA:
	strh	r0, [r5, #0x16]
	adds	r0, r6, #0
	cmp	r0, #0x1b
	bls	.L080505B8
	movs	r1, #0x1c
	bl	func_080D0706
.L080505B8:
	strh	r0, [r5, #0x14]
	movs	r0, #0
	strb	r0, [r5, #0x19]
	adds	r4, #0xec
	adds	r0, r4, #0
	adds	r1, r7, #0
	mov	r2, r8
	bl	func_080AD794
	adds	r6, r5, #0
	adds	r5, r4, #0
	ldr	r4, [pc, #0x20]
.L080505D0:
	str	r4, [sp]
	adds	r0, r5, #0
	adds	r1, r6, #0
	mov	r2, sp
	bl	func_080AD7B0
	str	r4, [sp]
	cmp	r0, #1
	beq	.L080505D0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E6D20
	.size func_08050584, .-func_08050584

@ ------------------------------------------------------------
@ func_080505F4  @ ROM 0x0505F4  (622 bytes, 13 ins)  [Stan: func_08050868 @ 08050868]
@   refs: 0x0805060C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080505F4
	.type func_080505F4, %function
func_080505F4:
	push	{lr}
	adds	r3, r1, #0
	cmp	r0, #7
	bls	.L080505FE
	b	.L0805085C
.L080505FE:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0805060C
	.word	0x0805062C
	.word	0x0805063E
	.word	0x080506BC
	.word	0x0805070A
	.word	0x080507A4
	.word	0x0805062C
	.word	0x08050686
	.word	0x080506BC
	.word	0x1C1021C0
	.word	0x28004008
	.word	0x2B01D020
	.word	0xE10BD100
	.word	0x2180E10E
	.word	0x40081C10
	.word	0xD0052800
	.word	0xD1002B02
	.word	0x2B02E104
	.word	0xE103DDF1
	.word	0x1C102140
	.word	0x28004008
	.word	0x2B02D00C
	.word	0xE0FBD100
	.word	0xDC032B02
	.word	0xD1002B01
	.word	0xE0F5E0F4
	.word	0xD0002B03
	.word	0xE0EDE0F2
	.word	0x40022030
	.word	0xD1002A00
	.word	0x1C18E0EC
	.word	0x2180E0EB
	.word	0x40081C10
	.word	0xD0052800
	.word	0xD1002B02
	.word	0x2B02E0E2
	.word	0xE7E9DDCD
	.word	0x1C102140
	.word	0x28004008
	.word	0x2030D1F4
	.word	0x2A004002
	.word	0xE0D5D100
	.word	0xD1002B02
	.word	0x2B02E0D0
	.word	0xE0CFDDD6
	.word	0x1C102180
	.word	0x28004008
	.word	0x2B02D00B
	.word	0xE0C7D100
	.word	0xDDB22B02
	.word	0xD1002B03
	.word	0x2B04E0B8
	.word	0xE0BFD000
	.word	0x2140E0BC
	.word	0x40081C10
	.word	0xD1EE2800
	.word	0x40022030
	.word	0xD1002A00
	.word	0x2B02E0B4
	.word	0xE0A7D100
	.word	0xDDB52B02
	.word	0xD1002B03
	.word	0x2B04E0AC
	.word	0xE0A9D000
	.word	0x2180E0A4
	.word	0x40081C10
	.word	0xD0152800
	.word	0x28041E58
	.word	0xE09FD900
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x0805072C
	.word	0x08050854
	.word	0x08050858
	.word	0x0805085C
	.word	0x0805084C
	.word	0x08050848
	.word	0x1C102140
	.word	0x28004008
	.word	0x1E58D014
	.word	0xD9002804
	.word	0x0080E084
	.word	0x18404901
	.word	0x46876800
	.word	0x08050760
	.word	0x08050858
	.word	0x0805085C
	.word	0x08050854
	.word	0x0805084C
	.word	0x08050848
	.word	0x40022030
	.word	0xD06F2A00
	.word	0x28041E58
	.word	0x0080D86C
	.word	0x18404901
	.word	0x46876800
	.word	0x08050790
	.word	0x08050848
	.word	0x0805084C
	.word	0x0805084C
	.word	0x0805085C
	.word	0x08050854
	.word	0x1C102180
	.word	0x28004008
	.word	0x1E58D016
	.word	0xD8532805
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x080507C4
	.word	0x08050854
	.word	0x08050858
	.word	0x0805085C
	.word	0x0805084C
	.word	0x08050850
	.word	0x08050848
	.word	0x1C102140
	.word	0x28004008
	.word	0x1E58D016
	.word	0xD8372805
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x080507FC
	.word	0x08050858
	.word	0x0805085C
	.word	0x08050854
	.word	0x08050850
	.word	0x08050848
	.word	0x0805084C
	.word	0x40022030
	.word	0xD01F2A00
	.word	0x28051E58
	.word	0x0080D81C
	.word	0x18404901
	.word	0x46876800
	.word	0x08050830
	.word	0x08050848
	.word	0x0805084C
	.word	0x08050850
	.word	0x0805085C
	.word	0x08050854
	.word	0x08050858
	.word	0xE0082004
	.word	0xE0062005
	.word	0xE0042006
	.word	0xE0022002
	.word	0xE0002003
.L0805085C:
	movs	r0, #1
	pop	{r1}
	bx	r1
	.size func_080505F4, .-func_080505F4

@ ------------------------------------------------------------
@ func_08050864  @ ROM 0x050864  (100 bytes, 47 ins)  [Stan: func_08050AD8 @ 08050AD8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050864
	.type func_08050864, %function
func_08050864:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	cmp	r5, #0
	blo	.L08050876
	bl	func_080AD758
	cmp	r5, r0
	blo	.L0805087E
.L08050876:
	adds	r0, r4, #0
	bl	func_080508C8
	b	.L080508C2
.L0805087E:
	movs	r0, #0xee
	lsls	r0, r0, #1
	adds	r2, r4, r0
	ldrb	r1, [r2]
	lsls	r0, r1, #0x1f
	cmp	r0, #0
	beq	.L0805089A
	movs	r1, #0xf0
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, r5
	beq	.L080508C2
	b	.L080508A0
.L0805089A:
	movs	r0, #1
	orrs	r0, r1
	strb	r0, [r2]
.L080508A0:
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r0, r4, r1
	adds	r1, r5, #0
	bl	func_080AD6DC
	movs	r1, #0xf0
	lsls	r1, r1, #1
	adds	r0, r4, r1
	str	r5, [r0]
	movs	r0, #0xee
	lsls	r0, r0, #1
	adds	r2, r4, r0
	ldrb	r0, [r2]
	movs	r1, #2
	orrs	r0, r1
	strb	r0, [r2]
.L080508C2:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08050864, .-func_08050864

@ ------------------------------------------------------------
@ func_080508C8  @ ROM 0x0508C8  (20 bytes, 10 ins)  [Stan: func_08050B3C @ 08050B3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080508C8
	.type func_080508C8, %function
func_080508C8:
	movs	r1, #0xee
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldrb	r2, [r0]
	movs	r1, #2
	rsbs	r1, r1, #0
	ands	r1, r2
	strb	r1, [r0]
	bx	lr
	movs	r0, r0
	.size func_080508C8, .-func_080508C8

@ ------------------------------------------------------------
@ func_080508DC  @ ROM 0x0508DC  (198 bytes, 95 ins)  [Stan: func_08050B50 @ 08050B50]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080508DC
	.type func_080508DC, %function
func_080508DC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	mov	r8, r0
	adds	r4, r1, #0
	cmp	r4, #0
	beq	.L080508FA
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r6, r0, #0
	b	.L080508FC
.L080508FA:
	movs	r6, #0
.L080508FC:
	subs	r0, r6, #1
	cmp	r0, #0xb
	bls	.L0805090A
	mov	r0, r8
	bl	func_080509A4
	b	.L08050992
.L0805090A:
	adds	r7, r4, #0
	movs	r5, #0
	mov	r0, sp
	adds	r0, #0xc
	str	r0, [sp, #0x14]
	movs	r2, #4
	mov	sl, r2
	movs	r0, #2
	mov	sb, r0
.L0805091C:
	lsls	r1, r5, #6
	adds	r1, r1, r5
	lsls	r1, r1, #2
	add	r1, r8
	add	r0, sp, #0xc
	mov	r2, sl
	strh	r2, [r0]
	mov	r2, sb
	ldr	r0, [sp, #0x14]
	strh	r2, [r0, #2]
	ldr	r0, [sp, #0xc]
	movs	r2, #0xfc
	lsls	r2, r2, #1
	adds	r4, r1, r2
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	adds	r5, #1
	cmp	r6, #0
	beq	.L0805097C
	add	r2, sp, #4
	adds	r1, r4, #0
	add	r4, sp, #0x10
	add	r3, sp, #8
.L0805094E:
	ldrb	r0, [r7]
	strb	r0, [r2]
	adds	r7, #1
	adds	r2, #1
	subs	r6, #1
	cmp	r6, #0
	beq	.L08050960
	cmp	r2, r3
	bne	.L0805094E
.L08050960:
	movs	r0, #0
	strb	r0, [r2]
	add	r0, sp, #0x10
	mov	r2, sl
	strh	r2, [r0]
	mov	r0, sb
	strh	r0, [r4, #2]
	ldr	r0, [sp, #0x10]
	add	r2, sp, #4
	str	r2, [sp]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
.L0805097C:
	cmp	r5, #2
	bls	.L0805091C
	movs	r2, #0xf8
	lsls	r2, r2, #1
	add	r2, r8
	ldrb	r0, [r2]
	movs	r1, #1
	orrs	r0, r1
	movs	r1, #2
	orrs	r0, r1
	strb	r0, [r2]
.L08050992:
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080508DC, .-func_080508DC

@ ------------------------------------------------------------
@ func_080509A4  @ ROM 0x0509A4  (20 bytes, 10 ins)  [Stan: func_08050C18 @ 08050C18]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080509A4
	.type func_080509A4, %function
func_080509A4:
	movs	r1, #0xf8
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldrb	r2, [r0]
	movs	r1, #2
	rsbs	r1, r1, #0
	ands	r1, r2
	strb	r1, [r0]
	bx	lr
	movs	r0, r0
	.size func_080509A4, .-func_080509A4

@ ------------------------------------------------------------
@ func_080509B8  @ ROM 0x0509B8  (52 bytes, 22 ins)  [Stan: func_08050C2C @ 08050C2C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080509B8
	.type func_080509B8, %function
func_080509B8:
	push	{lr}
	adds	r2, r0, #0
	adds	r3, r1, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r2, r1
	ldrh	r0, [r0, #0x20]
	cmp	r3, r0
	blo	.L080509D4
	adds	r0, r2, #0
	bl	func_080509F0
	b	.L080509E8
	.word	0x00000504
.L080509D4:
	movs	r1, #0xa0
	lsls	r1, r1, #3
	adds	r0, r2, r1
	movs	r1, #1
	strb	r1, [r0]
	ldr	r1, [pc, #0xc]
	adds	r0, r2, r1
	adds	r1, r3, #0
	bl	func_0805E5A4
.L080509E8:
	pop	{r0}
	bx	r0
	.word	0x00000534
	.size func_080509B8, .-func_080509B8

@ ------------------------------------------------------------
@ func_080509F0  @ ROM 0x0509F0  (12 bytes, 6 ins)  [Stan: func_08050C64 @ 08050C64]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080509F0
	.type func_080509F0, %function
func_080509F0:
	movs	r1, #0xa0
	lsls	r1, r1, #3
	adds	r0, r0, r1
	movs	r1, #0
	strb	r1, [r0]
	bx	lr
	.size func_080509F0, .-func_080509F0

@ ------------------------------------------------------------
@ func_080509FC  @ ROM 0x0509FC  (62 bytes, 30 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080509FC
	.type func_080509FC, %function
func_080509FC:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	add	r2, sp, #8
	movs	r0, #0
	strb	r0, [r2]
	mov	r0, sp
	subs	r2, r2, r0
	movs	r1, #0
	bl	func_080D323C
	mov	r0, sp
	adds	r0, #2
	movs	r2, #1
	strb	r2, [r0]
	mov	r1, sp
	adds	r1, #3
	movs	r0, #0x15
	strb	r0, [r1]
	mov	r0, sp
	adds	r0, #7
	strb	r2, [r0]
	adds	r1, r4, #0
	mov	r0, sp
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x48022103
	.word	0x430A4002
	.word	0x47701C10
	.word	0xFFFFFF00
	.size func_080509FC, .-func_080509FC

@ ------------------------------------------------------------
@ func_08050A4C  @ ROM 0x050A4C  (70 bytes, 33 ins)  [Stan: func_08050CC0 @ 08050CC0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050A4C
	.type func_08050A4C, %function
func_08050A4C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	mov	r8, r0
	mov	sb, r1
	mov	sl, r2
	adds	r7, r3, #0
	ldr	r4, [sp, #0x2c]
	ldr	r5, [sp, #0x30]
	ldr	r6, [sp, #0x34]
	ldr	r0, [pc, #0x2c]
	bl	func_080005D4
	str	r4, [sp]
	str	r5, [sp, #4]
	str	r6, [sp, #8]
	mov	r1, sb
	mov	r2, sl
	adds	r3, r7, #0
	bl	func_0804F014
	mov	r1, r8
	str	r0, [r1]
	mov	r0, r8
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000554
	.size func_08050A4C, .-func_08050A4C

@ ------------------------------------------------------------
@ func_08050A98  @ ROM 0x050A98  (38 bytes, 17 ins)  [Stan: func_08050D0C @ 08050D0C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050A98
	.type func_08050A98, %function
func_08050A98:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L08050AAA
	movs	r1, #3
	bl	func_0804F428
.L08050AAA:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L08050AB8
	adds	r0, r4, #0
	bl	func_08000608
.L08050AB8:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x68806800
	.word	0x00004770
	.size func_08050A98, .-func_08050A98

@ ------------------------------------------------------------
@ func_08050AC8  @ ROM 0x050AC8  (30 bytes, 14 ins)  [Stan: func_08050D3C @ 08050D3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050AC8
	.type func_08050AC8, %function
func_08050AC8:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	ldr	r4, [sp, #0x1c]
	ldr	r5, [sp, #0x20]
	ldr	r6, [sp, #0x24]
	ldr	r0, [r0]
	str	r4, [sp]
	str	r5, [sp, #4]
	str	r6, [sp, #8]
	bl	func_0804F530
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_08050AC8, .-func_08050AC8

@ ------------------------------------------------------------
@ func_08050AE8  @ ROM 0x050AE8  (12 bytes, 5 ins)  [Stan: func_08050D5C @ 08050D5C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050AE8
	.type func_08050AE8, %function
func_08050AE8:
	push	{lr}
	ldr	r0, [r0]
	bl	func_08050128
	pop	{r0}
	bx	r0
	.size func_08050AE8, .-func_08050AE8

@ ------------------------------------------------------------
@ func_08050AF4  @ ROM 0x050AF4  (12 bytes, 5 ins)  [Stan: func_08050D68 @ 08050D68]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050AF4
	.type func_08050AF4, %function
func_08050AF4:
	push	{lr}
	ldr	r0, [r0]
	bl	func_08050170
	pop	{r0}
	bx	r0
	.size func_08050AF4, .-func_08050AF4

@ ------------------------------------------------------------
@ func_08050B00  @ ROM 0x050B00  (12 bytes, 5 ins)  [Stan: func_08050D74 @ 08050D74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050B00
	.type func_08050B00, %function
func_08050B00:
	push	{lr}
	ldr	r0, [r0]
	bl	func_08050188
	pop	{r0}
	bx	r0
	.size func_08050B00, .-func_08050B00

@ ------------------------------------------------------------
@ func_08050B0C  @ ROM 0x050B0C  (12 bytes, 5 ins)  [Stan: func_08050D80 @ 08050D80]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050B0C
	.type func_08050B0C, %function
func_08050B0C:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0805019C
	pop	{r0}
	bx	r0
	.size func_08050B0C, .-func_08050B0C

@ ------------------------------------------------------------
@ func_08050B18  @ ROM 0x050B18  (18 bytes, 8 ins)  [Stan: func_08050D8C @ 08050D8C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050B18
	.type func_08050B18, %function
func_08050B18:
	push	{lr}
	ldr	r0, [r0]
	movs	r2, #0x80
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_080501B0
	pop	{r0}
	bx	r0
	.size func_08050B18, .-func_08050B18

@ ------------------------------------------------------------
@ func_08050B2C  @ ROM 0x050B2C  (18 bytes, 8 ins)  [Stan: func_08050DA0 @ 08050DA0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050B2C
	.type func_08050B2C, %function
func_08050B2C:
	push	{lr}
	adds	r3, r2, #0
	ldr	r0, [r0]
	movs	r2, #0x80
	lsls	r2, r2, #1
	bl	func_080501B0
	pop	{r0}
	bx	r0
	.size func_08050B2C, .-func_08050B2C

@ ------------------------------------------------------------
@ func_08050B40  @ ROM 0x050B40  (18 bytes, 8 ins)  [Stan: func_08050DB4 @ 08050DB4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050B40
	.type func_08050B40, %function
func_08050B40:
	push	{lr}
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	ldr	r0, [r0]
	movs	r3, #0
	bl	func_080501B0
	pop	{r0}
	bx	r0
	.size func_08050B40, .-func_08050B40

@ ------------------------------------------------------------
@ func_08050B54  @ ROM 0x050B54  (16 bytes, 7 ins)  [Stan: func_08050DC8 @ 08050DC8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050B54
	.type func_08050B54, %function
func_08050B54:
	push	{lr}
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	ldr	r0, [r0]
	bl	func_080501B0
	pop	{r0}
	bx	r0
	.size func_08050B54, .-func_08050B54

@ ------------------------------------------------------------
@ func_08050B64  @ ROM 0x050B64  (12 bytes, 6 ins)  [Stan: func_08050DD8 @ 08050DD8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050B64
	.type func_08050B64, %function
func_08050B64:
	ldr	r2, [r0]
	ldrb	r0, [r2, #0xd]
	movs	r1, #0
	strb	r1, [r2, #0xd]
	bx	lr
	movs	r0, r0
	.size func_08050B64, .-func_08050B64

@ ------------------------------------------------------------
@ func_08050B70  @ ROM 0x050B70  (12 bytes, 6 ins)  [Stan: func_08050DE4 @ 08050DE4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050B70
	.type func_08050B70, %function
func_08050B70:
	ldr	r2, [r0]
	ldrb	r0, [r2, #0xd]
	movs	r1, #1
	strb	r1, [r2, #0xd]
	bx	lr
	movs	r0, r0
	.size func_08050B70, .-func_08050B70

@ ------------------------------------------------------------
@ func_08050B7C  @ ROM 0x050B7C  (26 bytes, 13 ins)  [Stan: func_08050DF0 @ 08050DF0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050B7C
	.type func_08050B7C, %function
func_08050B7C:
	push	{lr}
	ldr	r1, [r0]
	ldr	r0, [r1, #8]
	cmp	r0, #6
	beq	.L08050B90
	movs	r2, #0xac
	lsls	r2, r2, #1
	adds	r0, r1, r2
	ldr	r0, [r0]
	b	.L08050B92
.L08050B90:
	movs	r0, #0
.L08050B92:
	pop	{r1}
	bx	r1
	.size func_08050B7C, .-func_08050B7C

@ ------------------------------------------------------------
@ func_08050B98  @ ROM 0x050B98  (34 bytes, 16 ins)  [Stan: func_08050E0C @ 08050E0C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050B98
	.type func_08050B98, %function
func_08050B98:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	ldr	r4, [sp, #0x24]
	ldr	r5, [sp, #0x28]
	ldr	r6, [sp, #0x2c]
	ldr	r7, [sp, #0x30]
	ldr	r0, [r0]
	str	r4, [sp]
	str	r5, [sp, #4]
	str	r6, [sp, #8]
	str	r7, [sp, #0xc]
	bl	func_08050204
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08050B98, .-func_08050B98

@ ------------------------------------------------------------
@ func_08050BBC  @ ROM 0x050BBC  (30 bytes, 14 ins)  [Stan: func_08050E30 @ 08050E30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050BBC
	.type func_08050BBC, %function
func_08050BBC:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	ldr	r4, [sp, #0x1c]
	ldr	r5, [sp, #0x20]
	ldr	r6, [sp, #0x24]
	ldr	r0, [r0]
	str	r4, [sp]
	str	r5, [sp, #4]
	str	r6, [sp, #8]
	bl	func_080503F0
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08050BBC, .-func_08050BBC

@ ------------------------------------------------------------
@ func_08050BDC  @ ROM 0x050BDC  (12 bytes, 5 ins)  [Stan: func_08050E50 @ 08050E50]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050BDC
	.type func_08050BDC, %function
func_08050BDC:
	push	{lr}
	ldr	r0, [r0]
	bl	func_08050864
	pop	{r0}
	bx	r0
	.size func_08050BDC, .-func_08050BDC

@ ------------------------------------------------------------
@ func_08050BE8  @ ROM 0x050BE8  (12 bytes, 5 ins)  [Stan: func_08050E5C @ 08050E5C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050BE8
	.type func_08050BE8, %function
func_08050BE8:
	push	{lr}
	ldr	r0, [r0]
	bl	func_080508C8
	pop	{r0}
	bx	r0
	.size func_08050BE8, .-func_08050BE8

@ ------------------------------------------------------------
@ func_08050BF4  @ ROM 0x050BF4  (12 bytes, 5 ins)  [Stan: func_08050E68 @ 08050E68]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050BF4
	.type func_08050BF4, %function
func_08050BF4:
	push	{lr}
	ldr	r0, [r0]
	bl	func_080508DC
	pop	{r0}
	bx	r0
	.size func_08050BF4, .-func_08050BF4

@ ------------------------------------------------------------
@ func_08050C00  @ ROM 0x050C00  (12 bytes, 5 ins)  [Stan: func_08050E74 @ 08050E74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050C00
	.type func_08050C00, %function
func_08050C00:
	push	{lr}
	ldr	r0, [r0]
	bl	func_080509A4
	pop	{r0}
	bx	r0
	.size func_08050C00, .-func_08050C00

@ ------------------------------------------------------------
@ func_08050C0C  @ ROM 0x050C0C  (12 bytes, 5 ins)  [Stan: func_08050E80 @ 08050E80]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050C0C
	.type func_08050C0C, %function
func_08050C0C:
	push	{lr}
	ldr	r0, [r0]
	bl	func_080509B8
	pop	{r0}
	bx	r0
	.size func_08050C0C, .-func_08050C0C

@ ------------------------------------------------------------
@ func_08050C18  @ ROM 0x050C18  (12 bytes, 5 ins)  [Stan: func_08050E8C @ 08050E8C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050C18
	.type func_08050C18, %function
func_08050C18:
	push	{lr}
	ldr	r0, [r0]
	bl	func_080509F0
	pop	{r0}
	bx	r0
	.size func_08050C18, .-func_08050C18

@ ------------------------------------------------------------
@ func_08050C24  @ ROM 0x050C24  (36 bytes, 18 ins)  [Stan: func_08050E98 @ 08050E98]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050C24
	.type func_08050C24, %function
func_08050C24:
	push	{r4, lr}
	ldr	r3, [r0]
	movs	r0, #0xaa
	lsls	r0, r0, #3
	adds	r3, r3, r0
	ldrb	r4, [r3]
	lsls	r0, r4, #0x1a
	lsrs	r0, r0, #0x1a
	adds	r2, r0, #0
	bics	r2, r1
	movs	r1, #0x40
	rsbs	r1, r1, #0
	ands	r1, r4
	orrs	r1, r2
	strb	r1, [r3]
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08050C24, .-func_08050C24

@ ------------------------------------------------------------
@ func_08050C48  @ ROM 0x050C48  (38 bytes, 19 ins)  [Stan: func_08050EBC @ 08050EBC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050C48
	.type func_08050C48, %function
func_08050C48:
	push	{r4, lr}
	ldr	r3, [r0]
	movs	r0, #0xaa
	lsls	r0, r0, #3
	adds	r3, r3, r0
	ldrb	r4, [r3]
	lsls	r0, r4, #0x1a
	lsrs	r0, r0, #0x1a
	orrs	r1, r0
	movs	r2, #0x3f
	ands	r1, r2
	movs	r2, #0x40
	rsbs	r2, r2, #0
	ands	r2, r4
	orrs	r2, r1
	strb	r2, [r3]
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08050C48, .-func_08050C48

@ ------------------------------------------------------------
@ func_08050C70  @ ROM 0x050C70  (88 bytes, 44 ins)
@   refs: 0x080E6CA8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050C70
	.type func_08050C70, %function
func_08050C70:
	push	{r4, r5, r6, lr}
	ldr	r6, [sp, #0x10]
	movs	r4, #0
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r4, [pc, #0x4c]
	str	r4, [r0, #8]
	movs	r4, #0x1f
	ands	r1, r4
	ldrb	r5, [r0, #0xc]
	movs	r4, #0x20
	rsbs	r4, r4, #0
	ands	r4, r5
	orrs	r4, r1
	strb	r4, [r0, #0xc]
	ldr	r4, [pc, #0x3c]
	adds	r1, r4, #0
	ands	r2, r1
	lsls	r2, r2, #5
	ldrh	r4, [r0, #0xc]
	ldr	r1, [pc, #0x34]
	ands	r1, r4
	orrs	r1, r2
	strh	r1, [r0, #0xc]
	movs	r2, #0xf
	ands	r2, r3
	lsls	r2, r2, #0xf
	ldr	r1, [r0, #0xc]
	ldr	r3, [pc, #0x28]
	ands	r1, r3
	orrs	r1, r2
	str	r1, [r0, #0xc]
	movs	r1, #0xf
	ands	r6, r1
	lsls	r6, r6, #3
	ldrb	r2, [r0, #0xe]
	movs	r1, #0x79
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r6
	strb	r1, [r0, #0xe]
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6CA8
	.word	0x000003FF
	.word	0xFFFF801F
	.word	0xFFF87FFF
	.word	0x7900B500
	.word	0x28001C01
	.word	0x2101D000
	.word	0xBC021C08
	.word	0x00004708
	.word	0x60034B02
	.word	0x60416809
	.word	0x47707202
	.word	0x080E6CD8
	.word	0x47707E80
	.size func_08050C70, .-func_08050C70

@ ------------------------------------------------------------
@ func_08050D00  @ ROM 0x050D00  (44 bytes, 20 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08050D00
	.type func_08050D00, %function
func_08050D00:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r0, r2, #0
	cmp	r0, #2
	bls	.L08050D12
	movs	r1, #3
	bl	func_080D0706
.L08050D12:
	strh	r0, [r4, #0x16]
	adds	r0, r5, #0
	cmp	r0, #0x1b
	bls	.L08050D20
	movs	r1, #0x1c
	bl	func_080D0706
.L08050D20:
	strh	r0, [r4, #0x14]
	movs	r0, #0
	strb	r0, [r4, #0x19]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB08AB4E0
	.word	0x91099004
	.word	0x68416840
	.word	0xFBC2F7B6
	.word	0xDA002800
	.word	0x2100E084
	.word	0x4691226B
	.word	0x46BAAF02
	.word	0x90060100
	.word	0x7E109A04
	.word	0x28021808
	.word	0x3803DD00
	.word	0x9F040080
	.word	0x688019C0
	.word	0x46902208
	.word	0x91053101
	.word	0x3711464F
	.word	0x46549707
	.word	0x1C051D06
	.word	0x20002306
	.word	0x90002100
	.word	0x20809101
	.word	0x9A000140
	.word	0x480E4302
	.word	0x20804002
	.word	0x430201C0
	.word	0x4002480C
	.word	0x06002080
	.word	0x92004302
	.word	0x424868A9
	.word	0x28004308
	.word	0x1C30DA12
	.word	0xF7B69308
	.word	0x0580FFCD
	.word	0x4A050D80
	.word	0x40119901
	.word	0x91014301
	.word	0xE00B9B08
	.word	0xFFFF3FFF
	.word	0x3FFFFFFF
	.word	0xFFFFFC00
	.word	0x40104822
	.word	0x00892180
	.word	0x90004308
	.word	0x99019800
	.word	0x91039002
	.word	0x06014648
	.word	0x4A1D0E09
	.word	0x40109802
	.word	0x90024308
	.word	0x1C08491B
	.word	0x40024642
	.word	0x4F1A8860
	.word	0x40081C39
	.word	0x80604310
	.word	0x200F7961
	.word	0x99064008
	.word	0x71604308
	.word	0x783A9F09
	.word	0xD80A2A7F
	.word	0x300400D0
	.word	0x99021838
	.word	0x46576001
	.word	0x808188B9
	.word	0x99091C50
	.word	0x36107008
	.word	0x3B013510
	.word	0x44902220
	.word	0xDA9C2B00
	.word	0x9F079905
	.word	0x290246B9
	.word	0xE781DC00
	.word	0xBC38B00A
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.word	0xFFFFFCFF
	.word	0xFFFFFF00
	.word	0x000001FF
	.word	0xFFFFFE00
	.word	0x464FB5F0
	.word	0xB4C04646
	.word	0x21004680
	.word	0x00882700
	.word	0x46893101
	.word	0x18464641
	.word	0x68303608
	.word	0x18450139
	.word	0x28007B28
	.word	0x1D2AD014
	.word	0x42486851
	.word	0x28004308
	.word	0x682CDA0C
	.word	0x1C103404
	.word	0xFF52F7B6
	.word	0x01491C01
	.word	0x1809480F
	.word	0x22401C20
	.word	0xF822F082
	.word	0x73282000
	.word	0x2F063701
	.word	0x4649DDE1
	.word	0xDDD72902
	.word	0x7E484641
	.word	0xD0012800
	.word	0x76482000
	.word	0x7E884641
	.word	0xD0012800
	.word	0x76882000
	.word	0x4698BC18
	.word	0xBCF046A1
	.word	0x4700BC01
	.word	0x06010000
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB085B4E0
	.word	0x92034681
	.word	0x464A484D
	.word	0x60516010
	.word	0x31084649
	.word	0x23002002
	.word	0x42522201
	.word	0x3801C108
	.word	0xD1FB4290
	.word	0x20002100
	.word	0x8290464A
	.word	0x761182D0
	.word	0x76917651
	.word	0x240076D1
	.word	0xF7AF2070
	.word	0x4680FB4B
	.word	0x26064645
	.word	0x468200A0
	.word	0x94043401
	.word	0x00402082
	.word	0xFB40F7AF
	.word	0xC4011C2C
	.word	0xF7B61C20
	.word	0x2100FC8F
	.word	0x73296061
	.word	0x3E013510
	.word	0x42402001
	.word	0xD1ED4286
	.word	0x444F4657
	.word	0x683E3708
	.word	0xD01745B0
	.word	0xD0152E00
	.word	0x35701C35
	.word	0xD00E42AE
	.word	0x1D2C3D10
	.word	0x1C206861
	.word	0xFE4EF7B6
	.word	0x21021C20
	.word	0xFD2AF7B6
	.word	0xF7AF6828
	.word	0x42AEFB33
	.word	0x1C30D1F0
	.word	0xFB2EF7AF
	.word	0x603A4642
	.word	0x46802000
	.word	0x444E4656
	.word	0xAF023608
	.word	0x46426831
	.word	0x180D0110
	.word	0x99034668
	.word	0xF7B72203
	.word	0x1D2CFA05
	.word	0xD00845A5
	.word	0x1C206861
	.word	0xFE2AF7B6
	.word	0x1C209901
	.word	0xFE7EF7B6
	.word	0x99016060
	.word	0xF7B64668
	.word	0x4668FE21
	.word	0xF7B62102
	.word	0x6861FCFD
	.word	0x43084248
	.word	0x28000FC0
	.word	0x6829D00A
	.word	0x22022004
	.word	0x807A8038
	.word	0x31049802
	.word	0xF7FD2200
	.word	0x2001FAD9
	.word	0x20017328
	.word	0x46414480
	.word	0xDDCB2906
	.word	0x2C029C04
	.word	0x464ADD86
	.word	0x46487690
	.word	0xBC38B005
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4708BC02
	.word	0x080E6CF0
	.word	0x7E00B500
	.word	0x28021808
	.word	0x3803DD00
	.word	0x4708BC02
	.word	0x18090089
	.word	0x47706888
	.word	0x18090089
	.word	0x47706888
	.size func_08050D00, .-func_08050D00

@ ------------------------------------------------------------
@ func_08051064  @ ROM 0x051064  (60 bytes, 30 ins)
@   refs: 0x080E6D10
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08051064
	.type func_08051064, %function
func_08051064:
	push	{r4, r5, lr}
	add	r4, sp, #0xc
	ldrb	r5, [r4]
	movs	r4, #0
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r4, [pc, #0x2c]
	str	r4, [r0, #8]
	str	r1, [r0, #0xc]
	str	r2, [r0, #0x10]
	ldr	r2, [pc, #0x28]
	adds	r1, r2, #0
	ands	r3, r1
	ldrh	r2, [r0, #0x14]
	ldr	r1, [pc, #0x24]
	ands	r1, r2
	orrs	r1, r3
	strh	r1, [r0, #0x14]
	ldrb	r2, [r0, #0x15]
	movs	r1, #0x41
	rsbs	r1, r1, #0
	ands	r1, r2
	lsls	r5, r5, #7
	movs	r2, #0x7f
	ands	r1, r2
	orrs	r1, r5
	strb	r1, [r0, #0x15]
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E6D10
	.word	0x00003FFF
	.word	0xFFFFC000
	.size func_08051064, .-func_08051064

@ ------------------------------------------------------------
@ func_080510AC  @ ROM 0x0510AC  (280 bytes, 140 ins)  [Stan: func_08051320 @ 08051320]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080510AC
	.type func_080510AC, %function
func_080510AC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	mov	sl, r0
	adds	r6, r1, #0
	adds	r7, r2, #0
	mov	ip, r3
	movs	r1, #0x1f
	ands	r6, r1
	adds	r0, r6, r3
	cmp	r0, #0x20
	bls	.L080510D0
	movs	r0, #0x20
	subs	r0, r0, r6
	mov	ip, r0
.L080510D0:
	ands	r7, r1
	ldr	r1, [sp, #0x2c]
	adds	r0, r7, r1
	cmp	r0, #0x20
	bls	.L080510E0
	movs	r0, #0x20
	subs	r0, r0, r7
	str	r0, [sp, #0x2c]
.L080510E0:
	ldr	r2, [pc, #0xe0]
	adds	r1, r2, #0
	ldr	r0, [sp, #0x30]
	adds	r4, r0, #0
	ands	r4, r1
	ldr	r0, [sp, #0x34]
	lsls	r0, r0, #0xc
	movs	r2, #0xf0
	lsls	r2, r2, #8
	adds	r1, r2, #0
	ands	r0, r1
	orrs	r4, r0
	lsls	r0, r7, #6
	mov	r1, sl
	adds	r5, r1, r0
	adds	r0, r4, #1
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	mov	r8, r0
	adds	r0, r4, #4
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	mov	sb, r0
	lsls	r2, r6, #1
	adds	r3, r5, r2
	strh	r4, [r3]
	adds	r3, #2
	mov	r0, ip
	adds	r1, r6, r0
	lsls	r0, r1, #1
	subs	r0, #2
	adds	r0, r5, r0
	str	r1, [sp, #8]
	ldr	r1, [sp, #0x2c]
	adds	r7, r7, r1
	str	r2, [sp]
.L08051128:
	mov	r2, r8
	strh	r2, [r3]
	adds	r3, #2
	cmp	r3, r0
	bne	.L08051128
	mov	r0, sb
	strh	r0, [r3]
	adds	r5, #0x40
	adds	r0, r4, #2
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	mov	sb, r0
	adds	r0, r4, #3
	lsls	r0, r0, #0x10
	lsrs	r6, r0, #0x10
	adds	r0, r4, #0
	adds	r0, #8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	mov	r8, r0
	lsls	r0, r7, #6
	subs	r0, #0x40
	mov	r1, sl
	adds	r2, r1, r0
	adds	r0, r4, #5
	mov	ip, r0
	adds	r1, r4, #7
	mov	sl, r1
	adds	r4, #6
	str	r4, [sp, #4]
	ldr	r7, [sp]
	ldr	r1, [sp, #8]
	lsls	r0, r1, #1
	subs	r4, r0, #2
.L0805116C:
	adds	r0, r5, r7
	mov	r1, sb
	strh	r1, [r0]
	adds	r0, #2
	adds	r1, r5, r4
	adds	r3, r5, #0
	adds	r3, #0x40
.L0805117A:
	strh	r6, [r0]
	adds	r0, #2
	cmp	r0, r1
	bne	.L0805117A
	mov	r1, r8
	strh	r1, [r0]
	adds	r5, r3, #0
	cmp	r3, r2
	bne	.L0805116C
	mov	r2, sl
	lsls	r0, r2, #0x10
	lsrs	r4, r0, #0x10
	ldr	r1, [sp, #4]
	lsls	r0, r1, #0x10
	lsrs	r5, r0, #0x10
	ldr	r0, [sp]
	adds	r2, r3, r0
	mov	r1, ip
	strh	r1, [r2]
	adds	r2, #2
	ldr	r1, [sp, #8]
	lsls	r0, r1, #1
	subs	r0, #2
	adds	r0, r3, r0
.L080511AA:
	strh	r4, [r2]
	adds	r2, #2
	cmp	r2, r0
	bne	.L080511AA
	strh	r5, [r2]
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.size func_080510AC, .-func_080510AC

@ ------------------------------------------------------------
@ func_080511C8  @ ROM 0x0511C8  (188 bytes, 85 ins)  [Stan: func_0805143C @ 0805143C]
@   refs: 0x080E6D58, 0x082AD1F0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080511C8
	.type func_080511C8, %function
func_080511C8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r7, r0, #0
	adds	r4, r1, #0
	mov	r3, sp
	movs	r1, #0x1e
	movs	r2, #1
	movs	r6, #0
	movs	r5, #0
	mov	r0, sp
	strh	r1, [r0]
	strh	r2, [r3, #2]
	adds	r0, r7, #0
	mov	r1, sp
	bl	func_080084E4
	ldr	r0, [pc, #0x98]
	str	r0, [r7, #4]
	str	r4, [r7, #8]
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #2
	bl	func_08008B5C
	adds	r4, r7, #0
	adds	r4, #0x10
	ldr	r1, [pc, #0x88]
	adds	r0, r4, #0
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0x40
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x54
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r6, [r0, #0x10]
	strb	r6, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r6, [r0, #0x18]
	adds	r0, #0x20
	adds	r1, r4, #0
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x88
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r6, [r0, #0x10]
	strb	r6, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r6, [r0, #0x18]
	adds	r4, #0x98
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x14]
	adds	r0, r7, r1
	strh	r5, [r0]
	adds	r0, r7, #0
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6D58
	.word	0x082AD1F0
	.word	0x000008B8
	.size func_080511C8, .-func_080511C8

@ ------------------------------------------------------------
@ func_08051290  @ ROM 0x051290  (490 bytes, 208 ins)  [Stan: func_08051504 @ 08051504]
@   refs: 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08051290
	.type func_08051290, %function
func_08051290:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	mov	sb, r0
	adds	r6, r1, #0
	adds	r0, r6, #0
	bl	func_0800872C
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r5, #0
	str	r5, [r4]
	str	r5, [r4, #4]
	ldr	r0, [pc, #0x5c]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xc
	bl	func_08009308
	str	r4, [sp, #4]
	adds	r0, r6, #0
	bl	func_0805147C
	ldr	r0, [sp, #4]
	ldr	r1, [pc, #0x4c]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	ldr	r1, [pc, #0x34]
	adds	r0, r6, r1
	str	r5, [r0]
	movs	r7, #0
	add	r3, sp, #8
	mov	r8, r3
	add	r0, sp, #0xc
	mov	sl, r0
	adds	r5, r6, r1
.L08051310:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	ldr	r0, [r5]
	cmp	r0, #1
	beq	.L08051354
	cmp	r0, #1
	bgt	.L08051338
	cmp	r0, #0
	beq	.L08051342
	b	.L08051426
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x000008BC
.L08051338:
	cmp	r0, #2
	beq	.L080513F0
	cmp	r0, #3
	beq	.L08051418
	b	.L08051426
.L08051342:
	ldr	r0, [sp, #4]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08051426
	movs	r0, #1
	str	r0, [r5]
	b	.L08051426
.L08051354:
	adds	r0, r6, #0
	bl	func_080088CC
	movs	r1, #0x80
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r4, r0, #0x18
	cmp	r4, #0
	beq	.L08051384
	ldr	r3, [pc, #0x18]
	adds	r1, r6, r3
	ldrh	r0, [r1]
	adds	r0, #4
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0x20
	ble	.L080513A4
	movs	r0, #0x20
	strh	r0, [r1]
	b	.L080513A4
	.word	0x08B80000
	.byte	0x00
	.byte	0x00
.L08051384:
	adds	r0, r6, #0
	bl	func_080088CC
	movs	r1, #0x40
	ands	r0, r1
	cmp	r0, #0
	beq	.L080513A4
	ldr	r0, [pc, #0x58]
	adds	r1, r6, r0
	ldrh	r0, [r1]
	subs	r0, #4
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080513A4
	strh	r4, [r1]
.L080513A4:
	movs	r4, #0
	adds	r0, r6, #0
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	bne	.L080513C2
	adds	r0, r6, #0
	bl	func_080088D4
	movs	r1, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L080513C4
.L080513C2:
	movs	r4, #1
.L080513C4:
	cmp	r4, #0
	beq	.L080513D6
	adds	r0, r6, #0
	adds	r0, #0xc
	movs	r1, #0xc6
	bl	func_08008B74
	movs	r0, #2
	str	r0, [r5]
.L080513D6:
	adds	r0, r6, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0xc]
	adds	r1, r6, r3
	ldrh	r1, [r1]
	strh	r1, [r2]
	strh	r1, [r0, #0x16]
	b	.L08051426
	.word	0x08B80000
	.byte	0x00
	.byte	0x00
.L080513F0:
	ldr	r0, [sp, #4]
	adds	r0, #0xc
	ldr	r1, [pc, #0x1c]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r0, #3
	str	r0, [r5]
	b	.L08051426
	.word	0x00000889
.L08051418:
	ldr	r0, [sp, #4]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08051426
	movs	r7, #1
.L08051426:
	adds	r0, r6, #0
	bl	func_08051B00
	cmp	r7, #0
	bne	.L08051432
	b	.L08051310
.L08051432:
	movs	r0, #0
	str	r0, [sp, #8]
	mov	r1, r8
	str	r1, [sp, #0xc]
	mov	r3, sl
	str	r0, [r3, #4]
	str	r0, [r1]
	mov	r1, sb
	str	r0, [r1]
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L08051456
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08051456:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L08051468
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08051468:
	mov	r0, sb
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08051290, .-func_08051290

@ ------------------------------------------------------------
@ func_0805147C  @ ROM 0x05147C  (1520 bytes, 637 ins)  [Stan: func_080516F0 @ 080516F0]
@   refs: 0x080F97CC, 0x080F97D0, 0x080F97D4, 0x080F97D9, 0x080F996C, 0x080F9994
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805147C
	.type func_0805147C, %function
func_0805147C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x2b8]
	add	sp, r4
	mov	sl, r0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r4, #0
	strh	r4, [r1]
	strh	r4, [r0, #0x10]
	mov	r0, sl
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r1, #4
	strh	r1, [r2]
	strh	r1, [r0, #0x12]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x14]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x16]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x18]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1a]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1c]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	ldr	r1, [pc, #0x254]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r0, [pc, #0x248]
	mov	r8, r0
	movs	r5, #0x80
	lsls	r5, r5, #4
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x23c]
	mov	sb, r1
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x234]
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x22c]
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r2, #0xfa
	lsls	r2, r2, #5
	adds	r4, r2, #0
	strh	r4, [r1]
	movs	r6, #0
	strh	r4, [r0]
	mov	r0, sl
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x20c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	mov	r0, sl
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x200]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	mov	r0, sl
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x1f4]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #8]
	ldr	r0, [pc, #0x1e4]
	ldr	r0, [r0]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	ldr	r2, [pc, #0x1e0]
	ldr	r2, [r2]
	bl	func_08008E6C
	ldr	r0, [pc, #0x1dc]
	mov	r1, r8
	adds	r2, r5, #0
	bl	func_08008EC0
	movs	r0, #3
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	mov	r0, sb
	movs	r1, #0
	movs	r2, #0
	movs	r3, #0x20
	bl	func_080510AC
	ldr	r0, [pc, #0x1c0]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r1, [pc, #0x1b8]
	movs	r4, #0xf8
	lsls	r4, r4, #2
	adds	r0, r4, #0
	strh	r0, [r1]
	ldr	r0, [pc, #0x1b0]
	strh	r6, [r0]
	adds	r1, #4
	ldr	r2, [pc, #0x1b0]
	adds	r0, r2, #0
	strh	r0, [r1]
	movs	r3, #0
	mov	sb, r3
	ldr	r7, [pc, #0x1a8]
	add	r7, sp, r7
	mov	r4, sp
	adds	r4, #0x14
	ldr	r0, [pc, #0x1a4]
	add	r0, sp, r0
	str	r4, [r0]
	movs	r1, #0x92
	lsls	r1, r1, #4
	add	r1, sp, r1
	ldr	r2, [pc, #0x19c]
	add	r2, sp, r2
	str	r1, [r2]
	ldr	r3, [pc, #0x19c]
	add	r3, sp, r3
	movs	r4, #0x94
	lsls	r4, r4, #4
	add	r4, sp, r4
	str	r3, [r4]
	mov	r0, sp
	adds	r0, #0x98
	movs	r1, #0x97
	lsls	r1, r1, #4
	add	r1, sp, r1
	str	r0, [r1]
	movs	r2, #0x93
	lsls	r2, r2, #4
	add	r2, sp, r2
	ldr	r3, [pc, #0x180]
	add	r3, sp, r3
	str	r2, [r3]
	ldr	r4, [pc, #0x180]
	add	r4, sp, r4
	ldr	r0, [pc, #0x180]
	add	r0, sp, r0
	str	r4, [r0]
	movs	r1, #0xe7
	lsls	r1, r1, #2
	add	r1, sp, r1
	ldr	r2, [pc, #0x178]
	add	r2, sp, r2
	str	r1, [r2]
	mov	r3, sp
	adds	r3, #0x1c
	ldr	r4, [pc, #0x170]
	add	r4, sp, r4
	str	r3, [r4]
	movs	r0, #2
	mov	r8, r0
	ldr	r5, [pc, #0x16c]
	adds	r6, r7, #0
	ldr	r4, [pc, #0x16c]
.L0805163C:
	ldrh	r1, [r4]
	mov	r2, r8
	strh	r2, [r6]
	strh	r2, [r7, #2]
	ldr	r0, [r6]
	str	r1, [sp]
	movs	r3, #0
	str	r3, [sp, #4]
	movs	r1, #1
	str	r1, [sp, #8]
	add	r1, sp, #0x14
	movs	r2, #0
	bl	func_0804E3D4
	ldr	r2, [pc, #0x128]
	add	r2, sp, r2
	ldr	r0, [r2]
	adds	r1, r5, #0
	movs	r2, #0x80
	bl	func_08008E6C
	adds	r5, #0x80
	adds	r4, #2
	movs	r3, #1
	add	sb, r3
	mov	r0, sb
	cmp	r0, #0xc
	ble	.L0805163C
	ldr	r0, [pc, #0x134]
	mov	r4, sl
	adds	r4, #0xb8
	movs	r2, #0x80
	lsls	r2, r2, #4
	adds	r1, r4, #0
	bl	func_08008EC0
	movs	r1, #0
	movs	r0, #0x92
	lsls	r0, r0, #4
	add	r0, sp, r0
	strb	r1, [r0]
	ldr	r2, [pc, #0xf8]
	add	r2, sp, r2
	ldr	r2, [r2]
	strh	r1, [r2, #2]
	ldr	r3, [pc, #0x118]
	add	r3, sp, r3
	str	r1, [r3]
	movs	r0, #0xfa
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x110]
	add	r1, sp, r1
	str	r0, [r1]
	movs	r2, #0
	mov	r8, r2
	movs	r3, #0x95
	lsls	r3, r3, #4
	add	r3, sp, r3
	str	r4, [r3]
	adds	r4, #0x40
	ldr	r0, [pc, #0x100]
	add	r0, sp, r0
	str	r4, [r0]
	mov	r1, sl
	adds	r1, #0x40
	ldr	r2, [pc, #0xfc]
	add	r2, sp, r2
	str	r1, [r2]
	mov	r3, sl
	adds	r3, #0xb0
	ldr	r4, [pc, #0xf4]
	add	r4, sp, r4
	str	r3, [r4]
	ldr	r0, [pc, #0xf4]
	add	r0, sp, r0
	mov	sb, r0
.L080516D4:
	mov	r1, sl
	ldr	r0, [r1, #8]
	ldr	r2, [pc, #0xec]
	adds	r0, r0, r2
	ldr	r3, [pc, #0xa8]
	add	r3, sp, r3
	ldr	r1, [r3]
	mov	r2, r8
	bl	func_08052068
	ldr	r0, [pc, #0xa0]
	add	r0, sp, r0
	movs	r4, #0xc
	strh	r4, [r0]
	movs	r2, #2
	movs	r1, #0x94
	lsls	r1, r1, #4
	add	r1, sp, r1
	ldr	r1, [r1]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	add	r1, sp, #0x98
	movs	r2, #0
	bl	func_0804E5C8
	movs	r0, #0x92
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldrb	r4, [r0]
	cmp	r4, #0
	bne	.L080517D0
	mov	r2, sl
	ldr	r0, [r2, #8]
	ldr	r3, [pc, #0xb4]
	adds	r0, r0, r3
	bl	func_0809AC2C
	movs	r2, #0xc
	mov	r1, sb
	strh	r2, [r1]
	movs	r3, #2
	strh	r3, [r1, #2]
	ldr	r1, [r1]
	str	r0, [sp]
	str	r4, [sp, #4]
	movs	r4, #1
	str	r4, [sp, #8]
	adds	r0, r1, #0
	add	r1, sp, #0x98
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	b	.L080517FC
	.word	0xFFFFF68C
	.word	0x06007FE0
	.word	0x0600E000
	.word	0x0600E800
	.word	0x0600F000
	.word	0x0600F800
	.word	0x00001C43
	.word	0x00001D41
	.word	0x00001E42
	.word	0x080F97CC
	.word	0x080F97D0
	.word	0x00030003
	.word	0x080F97D4
	.word	0x05000040
	.word	0x05000042
	.word	0x00004218
	.word	0x0000091C
	.word	0x00000958
	.word	0x0000096C
	.word	0x00000924
	.word	0x00000944
	.word	0x00000934
	.word	0x00000948
	.word	0x00000968
	.word	0x0000095C
	.word	0x06001800
	.word	0x080F996C
	.word	0x03FF03FF
	.word	0x00000938
	.word	0x0000093C
	.word	0x00000954
	.word	0x00000964
	.word	0x0000094C
	.word	0x00000928
	.word	0x00002C4C
	.word	0x00001C70
.L080517D0:
	ldrb	r1, [r0]
	movs	r0, #0xd
	muls	r1, r0, r1
	ldr	r0, [pc, #0x294]
	adds	r1, r1, r0
	ldr	r0, [pc, #0x294]
	add	r0, sp, r0
	movs	r2, #0xc
	strh	r2, [r0]
	movs	r3, #2
	strh	r3, [r0, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	movs	r4, #0
	str	r4, [sp, #4]
	movs	r1, #1
	str	r1, [sp, #8]
	add	r1, sp, #0x98
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
.L080517FC:
	mov	r2, r8
	lsls	r5, r2, #1
	adds	r4, r5, r2
	lsls	r1, r4, #8
	ldr	r3, [pc, #0x26c]
	adds	r1, r1, r3
	movs	r2, #0x97
	lsls	r2, r2, #4
	add	r2, sp, r2
	ldr	r0, [r2]
	movs	r2, #0xc0
	lsls	r2, r2, #2
	bl	func_08008E6C
	lsls	r4, r4, #0x13
	movs	r3, #0x85
	lsls	r3, r3, #0x16
	adds	r4, r4, r3
	lsrs	r7, r4, #0x10
	movs	r4, #0
	mov	r0, r8
	adds	r0, #1
	movs	r1, #0x96
	lsls	r1, r1, #4
	add	r1, sp, r1
	str	r0, [r1]
	adds	r2, r5, #4
	lsls	r2, r2, #6
	adds	r0, r5, #5
	lsls	r0, r0, #6
	adds	r6, r7, #0
	adds	r6, #0xc
	movs	r3, #0x95
	lsls	r3, r3, #4
	add	r3, sp, r3
	ldr	r1, [r3]
	adds	r1, #0xe
	adds	r3, r0, r1
	adds	r2, r2, r1
.L0805184A:
	adds	r0, r7, r4
	strh	r0, [r2]
	strh	r6, [r3]
	adds	r6, #1
	adds	r3, #2
	adds	r2, #2
	adds	r4, #1
	cmp	r4, #0xb
	ble	.L0805184A
	mov	r4, r8
	cmp	r4, #0
	beq	.L08051876
	ldr	r1, [pc, #0x214]
	add	r1, sp, r1
	ldr	r1, [r1]
	movs	r2, #2
	ldrsh	r0, [r1, r2]
	ldr	r2, [pc, #0x20c]
	add	r2, sp, r2
	ldr	r2, [r2]
	cmp	r0, r2
	beq	.L0805188E
.L08051876:
	mov	r3, r8
	ldr	r4, [pc, #0x204]
	add	r4, sp, r4
	str	r3, [r4]
	ldr	r0, [pc, #0x1f8]
	add	r0, sp, r0
	ldr	r0, [r0]
	movs	r1, #2
	ldrsh	r0, [r0, r1]
	ldr	r1, [pc, #0x1f0]
	add	r1, sp, r1
	str	r0, [r1]
.L0805188E:
	ldr	r1, [pc, #0x1f0]
	add	r1, sp, r1
	ldr	r1, [r1]
	cmp	r1, #9
	bne	.L080518A4
	adds	r2, r5, #4
	mov	r0, sl
	movs	r1, #0
	movs	r3, #1
	bl	func_08051AC0
.L080518A4:
	adds	r6, r5, #4
	ldr	r2, [pc, #0x1d8]
	add	r2, sp, r2
	ldr	r0, [r2]
	adds	r0, #1
	movs	r1, #0xa
	bl	func_080D0688
	adds	r3, r0, #0
	mov	r0, sl
	movs	r1, #2
	adds	r2, r6, #0
	bl	func_08051AC0
	mov	r0, sl
	movs	r1, #4
	adds	r2, r6, #0
	movs	r3, #0xc
	bl	func_08051AC0
	ldr	r3, [pc, #0x1a8]
	add	r3, sp, r3
	ldr	r3, [r3]
	ldrh	r0, [r3, #2]
	lsls	r0, r0, #0x10
	asrs	r7, r0, #0x10
	movs	r5, #0x64
	adds	r0, r7, #0
	movs	r1, #0x64
	bl	func_080D0680
	lsls	r4, r0, #0x10
	asrs	r3, r4, #0x10
	cmp	r3, #0
	beq	.L080518F4
	mov	r0, sl
	movs	r1, #0x14
	adds	r2, r6, #0
	bl	func_08051AC0
.L080518F4:
	asrs	r0, r4, #0x10
	muls	r5, r0, r5
	subs	r5, r7, r5
	lsls	r5, r5, #0x10
	asrs	r5, r5, #0x10
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	func_080D0680
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	asrs	r3, r4, #0x10
	mov	r0, sl
	movs	r1, #0x16
	adds	r2, r6, #0
	bl	func_08051AC0
	mov	r0, sl
	movs	r1, #0x18
	adds	r2, r6, #0
	movs	r3, #0xa
	bl	func_08051AC0
	asrs	r4, r4, #0x10
	lsls	r0, r4, #2
	adds	r0, r0, r4
	lsls	r0, r0, #1
	subs	r5, r5, r0
	lsls	r5, r5, #0x10
	asrs	r5, r5, #0x10
	mov	r0, sl
	movs	r1, #0x19
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08051AC0
	mov	r0, sl
	movs	r1, #0x1b
	adds	r2, r6, #0
	movs	r3, #0xb
	bl	func_08051AC0
	movs	r4, #0x96
	lsls	r4, r4, #4
	add	r4, sp, r4
	ldr	r4, [r4]
	mov	r8, r4
	cmp	r4, #9
	bgt	.L08051958
	b	.L080516D4
.L08051958:
	ldr	r1, [pc, #0x128]
	movs	r4, #0x80
	lsls	r4, r4, #4
	movs	r2, #0x95
	lsls	r2, r2, #4
	add	r2, sp, r2
	ldr	r0, [r2]
	adds	r2, r4, #0
	bl	func_08008E6C
	ldr	r0, [pc, #0x118]
	movs	r3, #0x95
	lsls	r3, r3, #4
	add	r3, sp, r3
	ldr	r1, [r3]
	adds	r2, r4, #0
	bl	func_08008EC0
	movs	r4, #0x16
	movs	r5, #2
	movs	r6, #0
	movs	r0, #0x93
	lsls	r0, r0, #4
	add	r0, sp, r0
	strh	r4, [r0]
	ldr	r1, [pc, #0x100]
	add	r1, sp, r1
	ldr	r1, [r1]
	strh	r5, [r1, #2]
	ldr	r0, [r0]
	add	r1, sp, #0x39c
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r1, [pc, #0xf0]
	movs	r2, #1
	ldr	r0, [pc, #0xf0]
	add	r0, sp, r0
	strh	r4, [r0]
	ldr	r3, [pc, #0xf0]
	add	r3, sp, r3
	ldr	r3, [r3]
	strh	r5, [r3, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	str	r6, [sp, #4]
	str	r2, [sp, #8]
	add	r1, sp, #0x39c
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	ldr	r1, [pc, #0xd8]
	movs	r2, #0xb0
	lsls	r2, r2, #3
	ldr	r4, [pc, #0xd8]
	add	r4, sp, r4
	ldr	r0, [r4]
	bl	func_08008E6C
	movs	r5, #0x84
	lsls	r5, r5, #6
	movs	r3, #0
	adds	r4, r5, #0
	adds	r4, #0x16
	movs	r2, #0xa0
	lsls	r2, r2, #1
	add	r2, sl
	ldr	r0, [pc, #0xc0]
	add	r0, sp, r0
	ldr	r1, [r0]
	adds	r1, #8
.L080519E8:
	adds	r0, r5, r3
	strh	r0, [r1]
	strh	r4, [r2]
	adds	r4, #1
	adds	r2, #2
	adds	r1, #2
	adds	r3, #1
	cmp	r3, #0x15
	ble	.L080519E8
	ldr	r1, [pc, #0xac]
	movs	r2, #0x80
	lsls	r2, r2, #4
	movs	r3, #0x95
	lsls	r3, r3, #4
	add	r3, sp, r3
	ldr	r0, [r3]
	bl	func_08008E6C
	mov	r4, sl
	ldr	r1, [r4, #0x40]
	ldr	r3, [r1]
	ldr	r0, [pc, #0x98]
	add	r0, sp, r0
	ldr	r0, [r0]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r4, #0x44]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xc
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r4, [sp, #0x1c]
	ldr	r2, [pc, #0x80]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r1, [r2, #4]
	ldr	r3, [pc, #0x78]
	add	r3, sp, r3
	ldr	r0, [r3]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x70]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x1c]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08051A54
	ldr	r3, [pc, #0x68]
	add	r3, sp, r3
	ldr	r3, [r3]
	ldrh	r2, [r3, #4]
.L08051A54:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r3, [pc, #0x60]
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080F97D9
	.word	0x0000092C
	.word	0x06002800
	.word	0x0000096C
	.word	0x0000093C
	.word	0x00000938
	.word	0x0600F000
	.word	0x03FF03FF
	.word	0x00000944
	.word	0x080F9994
	.word	0x00000934
	.word	0x00000948
	.word	0x06002000
	.word	0x00000968
	.word	0x00000954
	.word	0x0600F800
	.word	0x00000964
	.word	0x0000094C
	.word	0x05000200
	.word	0x0000095C
	.word	0x00000974
	.size func_0805147C, .-func_0805147C

@ ------------------------------------------------------------
@ func_08051AC0  @ ROM 0x051AC0  (58 bytes, 29 ins)  [Stan: func_08051D30 @ 08051D30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08051AC0
	.type func_08051AC0, %function
func_08051AC0:
	push	{r4, r5, r6, r7, lr}
	lsls	r3, r3, #2
	movs	r4, #0x83
	lsls	r4, r4, #6
	adds	r6, r3, r4
	movs	r5, #0
	lsls	r4, r2, #6
	ldr	r7, [pc, #0x2c]
	adds	r3, r3, r7
	lsls	r1, r1, #1
	adds	r4, #0xf8
	adds	r4, r1, r4
	adds	r4, r4, r0
	lsls	r2, r2, #6
	adds	r2, #0xb8
	adds	r1, r1, r2
	adds	r1, r1, r0
.L08051AE2:
	adds	r0, r6, r5
	strh	r0, [r1]
	strh	r3, [r4]
	adds	r3, #1
	adds	r4, #2
	adds	r1, #2
	adds	r5, #1
	cmp	r5, #1
	ble	.L08051AE2
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000020C2
	.size func_08051AC0, .-func_08051AC0

@ ------------------------------------------------------------
@ func_08051B00  @ ROM 0x051B00  (1050 bytes, 490 ins)  [Stan: func_08051D70 @ 08051D70]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08051B00
	.type func_08051B00, %function
func_08051B00:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x74
	adds	r7, r0, #0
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
	add	r3, sp, #0x1c
	str	r0, [sp, #0x1c]
	strh	r0, [r3, #4]
	add	r2, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r2, #4]
	add	r1, sp, #0x2c
	str	r0, [sp, #0x2c]
	strh	r0, [r1, #4]
	add	r1, sp, #0x34
	str	r0, [sp, #0x34]
	strh	r0, [r1, #4]
	ldr	r1, [pc, #0xe4]
	adds	r0, r7, r1
	movs	r4, #0
	ldrsh	r0, [r0, r4]
	cmp	r0, #0
	bgt	.L08051B4E
	b	.L08051D22
.L08051B4E:
	adds	r4, r7, #0
	adds	r4, #0x40
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r7, #0x40]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r7, #0x44]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r6, sp, #0x3c
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x1c
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r4, r5}
	stm	r1!, {r2, r4, r5}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	mov	r1, sp
	adds	r0, r7, #0
	adds	r0, #0x54
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r4, r5}
	stm	r1!, {r2, r4, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r0, #0xe8
	strh	r0, [r1]
	movs	r0, #0x1a
	strh	r0, [r1, #2]
	adds	r4, r7, #0
	adds	r4, #0xa8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	adds	r0, r7, #0
	adds	r0, #0xb0
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	mov	r0, sp
	movs	r1, #1
	movs	r3, #1
	mov	sb, r3
	mov	r5, sb
	strh	r5, [r0, #8]
	strb	r1, [r0, #0x18]
	adds	r0, r7, #0
	bl	func_08008918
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
	beq	.L08051BF4
	mov	r1, sp
	ldrh	r3, [r1, #0x28]
.L08051BF4:
	str	r5, [sp, #0x6c]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x30]
	adds	r2, r2, r4
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_08008F14
	mov	sl, r6
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08051C30
	cmp	r1, #0
	beq	.L08051C1E
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08051C1E:
	ldr	r3, [sp, #0x6c]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L08051D04
	.word	0x000008B8
	.word	0x06010000
.L08051C30:
	str	r1, [sp, #0x70]
	mov	r4, sb
	str	r4, [sp, #0x60]
	ldr	r5, [sp, #0x6c]
	ldr	r0, [r5]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x5c]
	add	r1, sp, #0x60
	add	r0, sp, #0x5c
	cmp	r4, #1
	bhs	.L08051C4C
	adds	r0, r1, #0
.L08051C4C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08051C6A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08051C6E
	mov	r0, sb
	bl	func_080D3378
	b	.L08051C6E
.L08051C6A:
	movs	r0, #0
	mov	sb, r0
.L08051C6E:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r0, [sp, #0x6c]
	ldr	r2, [r0]
	mov	r3, r8
	ldr	r1, [sp, #0x70]
	cmp	r2, r1
	beq	.L08051C98
.L08051C7E:
	cmp	r3, #0
	beq	.L08051C8E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08051C8E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x70]
	cmp	r2, r0
	bne	.L08051C7E
.L08051C98:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x60]
	cmp	r0, #1
	bne	.L08051CB4
	cmp	r4, #0
	beq	.L08051CB0
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08051CB0:
	adds	r4, #0x10
	b	.L08051CDC
.L08051CB4:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L08051CDA
.L08051CBC:
	cmp	r2, #0
	beq	.L08051CCC
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08051CCC:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	ip, r5
	adds	r2, #0x10
	mov	r6, ip
	cmp	r6, #0
	bne	.L08051CBC
.L08051CDA:
	adds	r4, r2, #0
.L08051CDC:
	ldr	r0, [sp, #0x6c]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08051CEE
.L08051CE8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08051CE8
.L08051CEE:
	cmp	r0, #0
	beq	.L08051CF6
	bl	func_080CFAE4
.L08051CF6:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x6c]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L08051D04:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08051D1A
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L08051D1A:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L08051D22:
	ldr	r5, [pc, #0xec]
	adds	r0, r7, r5
	movs	r6, #0
	ldrsh	r0, [r0, r6]
	cmp	r0, #0x1f
	ble	.L08051D30
	b	.L08051F0A
.L08051D30:
	adds	r4, r7, #0
	adds	r4, #0x74
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r7, #0x74]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r7, #0x78]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r6, sp, #0x3c
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x1c
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r4, r5}
	stm	r1!, {r4, r5}
	mov	r1, sp
	adds	r0, r7, #0
	adds	r0, #0x88
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r0, #0xe8
	strh	r0, [r1]
	movs	r0, #0x98
	strh	r0, [r1, #2]
	adds	r4, r7, #0
	adds	r4, #0xa8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	adds	r0, #4
	strh	r0, [r1, #6]
	adds	r0, r7, #0
	adds	r0, #0xb0
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	mov	r0, sp
	movs	r1, #1
	movs	r5, #1
	mov	sb, r5
	mov	r2, sb
	strh	r2, [r0, #8]
	strb	r1, [r0, #0x18]
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r3, [sp, #0x24]
	mov	r8, r3
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08051DD8
	mov	r4, sp
	ldrh	r3, [r4, #0x28]
.L08051DD8:
	str	r5, [sp, #0x6c]
	lsls	r2, r2, #5
	ldr	r5, [pc, #0x34]
	adds	r2, r2, r5
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_08008F14
	mov	sl, r6
	ldr	r6, [sp, #0x6c]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08051E18
	cmp	r1, #0
	beq	.L08051E04
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08051E04:
	ldr	r5, [sp, #0x6c]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08051EEC
	.word	0x08B80000
	.word	0x00800000
	.byte	0x01
	.byte	0x06
.L08051E18:
	str	r1, [sp, #0x70]
	mov	r6, sb
	str	r6, [sp, #0x68]
	ldr	r1, [sp, #0x6c]
	ldr	r0, [r1]
	ldr	r2, [sp, #0x70]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x64]
	add	r1, sp, #0x68
	add	r0, sp, #0x64
	cmp	r4, #1
	bhs	.L08051E34
	adds	r0, r1, #0
.L08051E34:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08051E52
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08051E56
	mov	r0, sb
	bl	func_080D3378
	b	.L08051E56
.L08051E52:
	movs	r0, #0
	mov	sb, r0
.L08051E56:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r3, [sp, #0x6c]
	ldr	r2, [r3]
	mov	r3, r8
	ldr	r4, [sp, #0x70]
	cmp	r2, r4
	beq	.L08051E80
.L08051E66:
	cmp	r3, #0
	beq	.L08051E76
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08051E76:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x70]
	cmp	r2, r5
	bne	.L08051E66
.L08051E80:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x68]
	cmp	r0, #1
	bne	.L08051E9C
	cmp	r4, #0
	beq	.L08051E98
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08051E98:
	adds	r4, #0x10
	b	.L08051EC4
.L08051E9C:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L08051EC2
.L08051EA4:
	cmp	r2, #0
	beq	.L08051EB4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08051EB4:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	ip, r0
	adds	r2, #0x10
	mov	r1, ip
	cmp	r1, #0
	bne	.L08051EA4
.L08051EC2:
	adds	r4, r2, #0
.L08051EC4:
	ldr	r3, [sp, #0x6c]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08051ED6
.L08051ED0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08051ED0
.L08051ED6:
	cmp	r0, #0
	beq	.L08051EDE
	bl	func_080CFAE4
.L08051EDE:
	mov	r0, sb
	add	r0, r8
	mov	r5, r8
	ldr	r6, [sp, #0x6c]
	str	r5, [r6]
	str	r4, [r6, #4]
	str	r0, [r6, #0xc]
.L08051EEC:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08051F02
	mov	r0, sp
	ldrh	r2, [r0, #0x20]
.L08051F02:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L08051F0A:
	add	sp, #0x74
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08051B00, .-func_08051B00

@ ------------------------------------------------------------
@ func_08051F1C  @ ROM 0x051F1C  (44 bytes, 20 ins)  [Stan: func_0805218C @ 0805218C]
@   refs: 0x080E6D64
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08051F1C
	.type func_08051F1C, %function
func_08051F1C:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0x8c
	lsls	r0, r0, #4
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_080511C8
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6D64
	.size func_08051F1C, .-func_08051F1C

@ ------------------------------------------------------------
@ func_08051F4C  @ ROM 0x051F4C  (60 bytes, 27 ins)  [Stan: func_080521BC @ 080521BC]
@   refs: 0x080E6D64
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08051F4C
	.type func_08051F4C, %function
func_08051F4C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08051F68
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08051F68:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08051F7A
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08051F7A:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6D64
	.size func_08051F4C, .-func_08051F4C

@ ------------------------------------------------------------
@ func_08051F8C  @ ROM 0x051F8C  (52 bytes, 24 ins)  [Stan: func_080521FC @ 080521FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08051F8C
	.type func_08051F8C, %function
func_08051F8C:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r1, [r4, #4]
	mov	r0, sp
	bl	func_08051290
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L08051FAE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08051FAE:
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08051F8C, .-func_08051F8C

@ ------------------------------------------------------------
@ func_08051FC0  @ ROM 0x051FC0  (162 bytes, 76 ins)  [Stan: func_08052230 @ 08052230]
@   refs: 0x080F99AC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08051FC0
	.type func_08051FC0, %function
func_08051FC0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	cmp	r1, #0
	beq	.L08051FDC
	subs	r0, r1, #1
	movs	r1, #0x19
	bl	func_080D0692
	b	.L08051FDE
.L08051FDC:
	movs	r0, #0
.L08051FDE:
	mov	sl, r0
	movs	r4, #0
	mov	r1, sl
	lsls	r1, r1, #2
	str	r1, [sp]
.L08051FE8:
	lsls	r6, r4, #2
	mov	r8, r6
	lsls	r0, r4, #1
	mov	sb, r0
	adds	r1, r4, #1
	str	r1, [sp, #4]
	adds	r5, r7, r6
	str	r5, [sp, #8]
.L08051FF8:
	bl	func_080D099C
	asrs	r0, r0, #8
	movs	r1, #0x1e
	bl	func_080D0688
	adds	r0, #1
	strb	r0, [r5]
	movs	r3, #1
	movs	r2, #0
	adds	r1, r7, #0
.L0805200E:
	cmp	r4, r2
	beq	.L0805201E
	ldr	r6, [sp, #8]
	ldrb	r0, [r6]
	ldrb	r6, [r1]
	cmp	r0, r6
	bne	.L0805201E
	movs	r3, #0
.L0805201E:
	adds	r1, #4
	adds	r2, #1
	cmp	r2, #9
	ble	.L0805200E
	cmp	r3, #0
	beq	.L08051FF8
	bl	func_080D099C
	mov	r1, r8
	adds	r5, r7, r1
	ldr	r4, [sp]
	add	r4, sl
	lsls	r4, r4, #2
	add	r4, sb
	ldr	r6, [pc, #0x28]
	adds	r4, r4, r6
	asrs	r0, r0, #8
	movs	r1, #0xa
	bl	func_080D0688
	ldrh	r1, [r4]
	adds	r1, r1, r0
	strh	r1, [r5, #2]
	ldr	r4, [sp, #4]
	cmp	r4, #9
	ble	.L08051FE8
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080F99AC
	.size func_08051FC0, .-func_08051FC0

@ ------------------------------------------------------------
@ func_08052068  @ ROM 0x052068  (16 bytes, 8 ins)  [Stan: func_080522D8 @ 080522D8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08052068
	.type func_08052068, %function
func_08052068:
	lsls	r2, r2, #2
	adds	r0, r0, r2
	ldrb	r2, [r0]
	strb	r2, [r1]
	ldrh	r0, [r0, #2]
	strh	r0, [r1, #2]
	bx	lr
	movs	r0, r0
	.size func_08052068, .-func_08052068

@ ------------------------------------------------------------
@ func_08052078  @ ROM 0x052078  (16 bytes, 8 ins)  [Stan: func_080522E8 @ 080522E8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08052078
	.type func_08052078, %function
func_08052078:
	lsls	r2, r2, #2
	adds	r0, r0, r2
	ldrb	r2, [r1]
	strb	r2, [r0]
	ldrh	r1, [r1, #2]
	strh	r1, [r0, #2]
	bx	lr
	movs	r0, r0
	.size func_08052078, .-func_08052078

@ ------------------------------------------------------------
@ func_08052088  @ ROM 0x052088  (1608 bytes, 691 ins)  [Stan: func_080522F8 @ 080522F8]
@   refs: 0x080E6D74, 0x080E6D80, 0x08311B84, 0x083ED9FC, 0x084A3678, 0x084B3FAC, 0x084C0850, 0x084C3840 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08052088
	.type func_08052088, %function
func_08052088:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x24
	adds	r7, r0, #0
	adds	r6, r1, #0
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	str	r2, [sp, #0x18]
	add	r1, sp, #0x14
	movs	r0, #0x1e
	movs	r2, #1
	movs	r4, #0
	movs	r5, #0
	strh	r0, [r1]
	strh	r2, [r1, #2]
	adds	r0, r7, #0
	bl	func_080084E4
	ldr	r0, [pc, #0x3ec]
	str	r0, [r7, #4]
	str	r6, [r7, #8]
	str	r5, [r7, #0xc]
	movs	r0, #4
	bl	func_080005D4
	mov	r8, r0
	add	r0, sp, #0xc
	bl	func_08008364
	add	r6, sp, #0x10
	adds	r0, r6, #0
	bl	func_08007714
	ldr	r0, [r7, #0xc]
	str	r0, [sp]
	add	r0, sp, #0xc
	str	r0, [sp, #4]
	str	r6, [sp, #8]
	mov	r0, r8
	movs	r1, #0
	movs	r2, #0x1f
	movs	r3, #0
	bl	func_08050A4C
	str	r0, [r7, #0x10]
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	adds	r0, r7, #0
	adds	r0, #0x14
	movs	r1, #1
	bl	func_08008B5C
	adds	r0, r7, #0
	adds	r0, #0x18
	movs	r1, #0
	bl	func_08008B5C
	adds	r0, r7, #0
	adds	r0, #0x1c
	movs	r1, #2
	bl	func_08008B5C
	adds	r6, r7, #0
	adds	r6, #0x20
	ldr	r1, [pc, #0x388]
	adds	r0, r6, #0
	bl	func_0805E410
	movs	r1, #0x50
	adds	r1, r1, r7
	mov	sl, r1
	ldr	r1, [pc, #0x37c]
	mov	r0, sl
	bl	func_0805E410
	adds	r2, r7, #0
	adds	r2, #0x80
	str	r2, [sp, #0x1c]
	ldr	r1, [pc, #0x374]
	adds	r0, r2, #0
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0xb0
	ldr	r1, [pc, #0x36c]
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0xe0
	ldr	r1, [pc, #0x364]
	bl	func_0805E410
	movs	r1, #0x88
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [pc, #0x35c]
	bl	func_0805E410
	movs	r2, #0xa0
	lsls	r2, r2, #1
	adds	r2, r2, r7
	mov	sb, r2
	ldr	r1, [pc, #0x354]
	mov	r0, sb
	bl	func_0805E410
	movs	r1, #0xb8
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [pc, #0x348]
	bl	func_0805E410
	movs	r2, #0xd0
	lsls	r2, r2, #1
	adds	r2, r2, r7
	mov	r8, r2
	ldr	r1, [pc, #0x340]
	mov	r0, r8
	bl	func_0805E410
	movs	r0, #0xe8
	lsls	r0, r0, #1
	adds	r0, r7, r0
	str	r0, [sp, #0x20]
	ldr	r1, [pc, #0x334]
	bl	func_0805E410
	movs	r1, #0x80
	lsls	r1, r1, #2
	adds	r0, r7, r1
	adds	r1, r6, #0
	movs	r2, #0x8e
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r2, #0x85
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	movs	r1, #0x8d
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strb	r4, [r0]
	adds	r2, #0x24
	adds	r0, r7, r2
	adds	r1, r6, #0
	ldr	r2, [pc, #0x2f8]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r1, #0x93
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	movs	r2, #0x9b
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strb	r4, [r0]
	adds	r1, #0x24
	adds	r0, r7, r1
	mov	r1, sl
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r2, #0xa1
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	movs	r1, #0xa9
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strb	r4, [r0]
	adds	r2, #0x24
	adds	r0, r7, r2
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r1, #0xaf
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	movs	r2, #0xb7
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strb	r4, [r0]
	adds	r1, #0x24
	adds	r0, r7, r1
	adds	r1, r6, #0
	ldr	r2, [pc, #0x264]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r2, #0xbd
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	movs	r1, #0xc5
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strb	r4, [r0]
	adds	r2, #0x24
	adds	r0, r7, r2
	mov	r1, sb
	movs	r2, #0xc9
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r1, #0xcb
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	movs	r2, #0xd3
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strb	r4, [r0]
	adds	r1, #0x24
	adds	r0, r7, r1
	mov	r1, r8
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r2, #0xd9
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	movs	r1, #0xe1
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strb	r4, [r0]
	adds	r2, #0x24
	adds	r0, r7, r2
	mov	r1, r8
	movs	r2, #2
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r1, #0xe7
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	movs	r2, #0xef
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strb	r4, [r0]
	adds	r1, #0x24
	adds	r0, r7, r1
	adds	r1, r6, #0
	ldr	r2, [pc, #0x1a0]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r2, #0xf5
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	movs	r1, #0xfd
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strb	r4, [r0]
	adds	r2, #0x24
	adds	r0, r7, r2
	ldr	r1, [sp, #0x20]
	movs	r2, #2
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r1, [pc, #0x168]
	adds	r0, r7, r1
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	ldr	r2, [pc, #0x154]
	adds	r0, r7, r2
	strb	r4, [r0]
	adds	r1, #0x24
	adds	r0, r7, r1
	mov	r1, sb
	movs	r2, #0xa7
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r2, [pc, #0x144]
	adds	r0, r7, r2
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	ldr	r1, [pc, #0x130]
	adds	r0, r7, r1
	strb	r4, [r0]
	adds	r2, #0x24
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0x8e
	lsls	r0, r0, #3
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r1, #0x8f
	lsls	r1, r1, #3
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #7
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r2, #0x90
	lsls	r2, r2, #3
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r0, #0x91
	lsls	r0, r0, #3
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r1, #0x92
	lsls	r1, r1, #3
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r2, #0x93
	lsls	r2, r2, #3
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0x94
	lsls	r0, r0, #3
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r1, #0x95
	lsls	r1, r1, #3
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r2, #0x96
	lsls	r2, r2, #3
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r0, #0x97
	lsls	r0, r0, #3
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	b	.L080524E8
	.word	0x6D740000
	.word	0x1B84080E
	.word	0x3FAC0831
	.word	0x65BC084B
	.word	0x4718084C
	.word	0x3FAC084C
	.word	0x3840084C
	.word	0xD9FC084C
	.word	0x0850083E
	.word	0x4E84084C
	.word	0x3678084C
	.word	0x033B084A
	.word	0x091A0000
	.word	0x06410000
	.word	0x040C0000
	.word	0x042C0000
	.word	0x04440000
	.word	0x04640000
	.byte	0x00
	.byte	0x00
.L080524E8:
	str	r0, [r4, #4]
	movs	r1, #0x98
	lsls	r1, r1, #3
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r2, #0x99
	lsls	r2, r2, #3
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0x9a
	lsls	r0, r0, #3
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r2, #0x9c
	lsls	r2, r2, #3
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0x9d
	lsls	r0, r0, #3
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_08007130
	str	r5, [r4, #4]
	movs	r1, #0x9e
	lsls	r1, r1, #3
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r2, #0x9f
	lsls	r2, r2, #3
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_08007130
	str	r5, [r4, #4]
	movs	r0, #0xa0
	lsls	r0, r0, #3
	adds	r5, r7, r0
	movs	r6, #3
.L0805258E:
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r5, #4]
	adds	r4, r5, #0
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_08007130
	movs	r0, #0
	str	r0, [r4, #4]
	adds	r5, #0x10
	subs	r6, #1
	subs	r0, #1
	cmp	r6, r0
	bne	.L0805258E
	movs	r1, #0xa8
	lsls	r1, r1, #3
	adds	r1, r1, r7
	mov	r8, r1
	mov	r0, r8
	bl	func_0800787C
	mov	r0, r8
	movs	r1, #4
	bl	func_08007B5C
	mov	r2, r8
	str	r0, [r2, #4]
	movs	r0, #0xa9
	lsls	r0, r0, #3
	adds	r4, r7, r0
	movs	r5, #1
	movs	r1, #0
	mov	sb, r1
.L080525DC:
	adds	r0, r4, #0
	bl	func_08007130
	mov	r2, sb
	str	r2, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	cmp	r5, r6
	bne	.L080525DC
	movs	r6, #0
	mov	r5, r8
	adds	r5, #0xc
.L080525F4:
	lsls	r4, r6, #3
	add	r4, r8
	adds	r4, #8
	ldr	r1, [r5]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r5]
	adds	r5, #8
	adds	r6, #1
	cmp	r6, #1
	bls	.L080525F4
	movs	r0, #2
	mov	r8, r0
	ldr	r1, [pc, #0xb8]
	adds	r0, r7, r1
	movs	r4, #0
	mov	r2, sp
	ldrb	r2, [r2, #0x18]
	strb	r2, [r0]
	ldr	r0, [pc, #0xb0]
	adds	r1, r7, r0
	ldr	r0, [pc, #0xb0]
	str	r0, [r1]
	movs	r5, #0
	strh	r4, [r1, #4]
	ldr	r0, [r7, #8]
	ldr	r6, [pc, #0xa8]
	adds	r0, r0, r6
	ldr	r0, [r0]
	lsls	r0, r0, #0xb
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0xa4]
	adds	r1, r7, r2
	strh	r0, [r1]
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0xa0]
	adds	r0, r0, r1
	bl	func_0809AC60
	ldr	r2, [pc, #0x9c]
	adds	r1, r7, r2
	strh	r0, [r1]
	ldr	r1, [pc, #0x98]
	adds	r0, r7, r1
	str	r4, [r0]
	subs	r2, #6
	adds	r0, r7, r2
	str	r4, [r0]
	ldr	r1, [pc, #0x90]
	adds	r0, r7, r1
	strb	r5, [r0]
	ldr	r2, [pc, #0x90]
	adds	r0, r7, r2
	strb	r5, [r0]
	ldr	r1, [pc, #0x8c]
	adds	r0, r7, r1
	strh	r4, [r0]
	ldr	r2, [pc, #0x8c]
	adds	r0, r7, r2
	strh	r4, [r0]
	ldr	r0, [r7, #8]
	adds	r0, r0, r6
	ldrh	r0, [r0]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	subs	r2, #4
	adds	r1, r7, r2
	strh	r0, [r1]
	ldr	r0, [pc, #0x78]
	adds	r1, r7, r0
	movs	r0, #7
	strb	r0, [r1]
	ldr	r1, [pc, #0x74]
	adds	r0, r7, r1
	strb	r5, [r0]
	adds	r2, #8
	adds	r0, r7, r2
	strb	r5, [r0]
	adds	r1, #0x58
	adds	r0, r7, r1
	strb	r5, [r0]
	ldr	r0, [r7, #8]
	ldr	r2, [pc, #0x64]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1d
	ldr	r2, [pc, #0x60]
	adds	r1, r7, r2
	strb	r0, [r1]
	ldr	r1, [pc, #0x5c]
	adds	r0, r7, r1
	strb	r5, [r0]
	adds	r2, #6
	adds	r0, r7, r2
	mov	r1, r8
	strh	r1, [r0]
	adds	r0, r7, #0
	add	sp, #0x24
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00002324
	.word	0x000023A0
	.word	0x080E6D80
	.word	0x00001C9C
	.word	0x00002264
	.word	0x00001C70
	.word	0x00002266
	.word	0x0000225C
	.word	0x00001D58
	.word	0x00001D59
	.word	0x000022C8
	.word	0x000022CA
	.word	0x000022CC
	.word	0x000022CD
	.word	0x00001C9D
	.word	0x00002326
	.word	0x00002321
	.size func_08052088, .-func_08052088

@ ------------------------------------------------------------
@ func_08052714  @ ROM 0x052714  (154 bytes, 68 ins)  [Stan: func_08052984 @ 08052984]
@   refs: 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08052714
	.type func_08052714, %function
func_08052714:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	str	r0, [sp, #0x2c]
	adds	r5, r1, #0
	movs	r0, #0
	str	r0, [sp, #0x30]
	adds	r0, r5, #0
	bl	func_0800872C
	adds	r0, r5, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0xbf
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	adds	r0, r5, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x10
	strh	r2, [r1]
	adds	r0, #0x54
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_08008920
	adds	r1, r0, #0
	ldr	r2, [sp, #0x30]
	str	r2, [r4]
	str	r2, [r4, #4]
	ldr	r0, [pc, #0x98]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xc
	bl	func_08009308
	str	r4, [sp, #4]
	adds	r0, r5, #0
	bl	func_08054CD0
	adds	r0, r5, #0
	bl	func_08054FF4
	ldr	r3, [pc, #0x84]
	adds	r1, r5, r3
	ldr	r0, [pc, #0x84]
	strh	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x18
	movs	r1, #0x21
	bl	func_08008B74
	ldr	r4, [pc, #0x78]
	adds	r0, r5, r4
	mov	r6, sp
	ldrh	r6, [r6, #0x30]
	strh	r6, [r0]
	movs	r7, #0
	str	r7, [sp, #0x34]
	movs	r0, #0
	str	r0, [sp, #0x38]
	mov	r1, sp
	adds	r1, #8
	str	r1, [sp, #0x3c]
	mov	r2, sp
	adds	r2, #0x24
	str	r2, [sp, #0x40]
	.size func_08052714, .-func_08052714

@ ------------------------------------------------------------
@ func_080527AE  @ ROM 0x0527AE  (130 bytes, 55 ins)  [Stan: sub_08052A1E @ 08052A1E]
@   refs: 0x08052838
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080527AE
	.type func_080527AE, %function
func_080527AE:
	adds	r0, r5, #0
	bl	func_080087D0
	adds	r0, r5, #0
	bl	func_080088C0
	bl	func_080D099C
	ldr	r3, [pc, #0x50]
	adds	r4, r5, r3
	ldrb	r1, [r4]
	movs	r0, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L08052814
	adds	r0, r5, #0
	bl	func_080088D4
	movs	r1, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L080527EC
	ldrb	r0, [r4]
	movs	r1, #1
	eors	r0, r1
	strb	r0, [r4]
	adds	r0, r5, #0
	adds	r0, #0x1c
	movs	r1, #0xb8
	bl	func_08008B74
.L080527EC:
	ldrb	r1, [r4]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L08052814
	adds	r0, r5, #0
	bl	func_08055654
	bl	func_08053370
	ldr	r7, [pc, #0x300]
	lsrs	r6, r1, #0x20
	movs	r2, #0x8a
	movs	r0, r0
	lsls	r3, r7, #0xc
	movs	r0, r0
	movs	r3, #0x28
	movs	r0, r0
	.word	0x00002321
.L08052814:
	ldr	r4, [pc, #0x18]
	adds	r0, r5, r4
	movs	r6, #0
	ldrsh	r0, [r0, r6]
	cmp	r0, #0x1c
	bls	.L08052824
	bl	func_080531F2
.L08052824:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00002328
	.word	0x08052838
	.word	0x080528AC
	.word	0x08052994
	.word	0x080529D4
	.word	0x08052A2C
	.word	0x08052A5C
	.word	0x08052AA4
	.word	0x08052AC8
	.word	0x08052B0C
	.word	0x08052B0C
	.word	0x08052B0C
	.word	0x080528AC
	.word	0x08052B58
	.word	0x08052B98
	.word	0x08052BE0
	.word	0x08052C18
	.word	0x080531F2
	.word	0x08052C44
	.word	0x08052DEC
	.word	0x08052EAC
	.word	0x08052EE8
	.word	0x08052F20
	.word	0x08052F4C
	.word	0x08052F70
	.word	0x08052FD0
	.word	0x08053004
	.word	0x08053024
	.word	0x08053024
	.word	0x08053048
	.word	0x0805307C
	.word	0x19E94F16
	.word	0x03C020C0
	.word	0x48156008
	.word	0x20A01829
	.word	0x600803C0
	.word	0x18684913
	.word	0x80022200
	.word	0x18E84B12
	.word	0x4C128002
	.word	0x48121929
	.word	0x4E128008
	.word	0x800219A8
	.word	0x19E93770
	.word	0x8008208F
	.word	0x1868490F
	.word	0x9A0E8002
	.word	0xD11B2A01
	.word	0x18E83B2A
	.word	0x5F012400
	.word	0xF0021C28
	.word	0x3E08FA9F
	.word	0x200B19A9
	.word	0x0000E017
	.word	0x00002268
	.word	0x0000226C
	.word	0x00002290
	.word	0x0000228E
	.word	0x00002288
	.word	0x0000033B
	.word	0x00002330
	.word	0x000022C4
	.word	0x21801C28
	.word	0xFA86F002
	.word	0x19E94F13
	.word	0x80082001
	.word	0x008921D3
	.word	0x21001868
	.word	0x4A107001
	.word	0x800118A8
	.word	0x18E84B0F
	.word	0x248B8001
	.word	0x192801A4
	.word	0x4E0D8001
	.word	0x800119A8
	.word	0x490C9801
	.word	0x2201300C
	.word	0xF7B62301
	.word	0x1C28FCF5
	.word	0xFFECF7B5
	.word	0x99016882
	.word	0xF0806912
	.word	0xF000FBA9
	.word	0x0000FC3A
	.word	0x00002328
	.word	0x000022C2
	.word	0x0000232A
	.word	0x00002292
	.word	0x00000889
	.word	0x68019801
	.word	0x43084248
	.word	0x29000FC1
	.word	0xF000D001
	.word	0x4F06FC26
	.word	0x800119E8
	.word	0x2800980E
	.word	0x4A04D10A
	.word	0x200218A9
	.word	0xF0008008
	.word	0x0000FC1A
	.word	0x0000232C
	.word	0x00002328
	.word	0x18E94B01
	.word	0x0000E026
	.word	0x00002328
	.word	0x19284C0B
	.word	0x5F802600
	.word	0xD0012802
	.word	0xFC07F000
	.word	0x19E84F08
	.word	0x5E402100
	.word	0xD10F2801
	.word	0x18A94A06
	.word	0x70082000
	.word	0x930E2301
	.word	0x19293C04
	.word	0x0000E31B
	.word	0x0000232C
	.word	0x0000232E
	.word	0x00002321
	.word	0x19A94E04
	.word	0x80082004
	.word	0x19E94F03
	.word	0x80082003
	.word	0xFBE7F000
	.word	0x0000232A
	.word	0x00002328
	.word	0x18684908
	.word	0x5E802200
	.word	0xD0012802
	.word	0xFBDBF000
	.word	0x18E84B05
	.word	0x80012104
	.word	0x19284C04
	.word	0xF0008001
	.word	0x0000FBD2
	.word	0x0000232C
	.word	0x0000232A
	.word	0x00002328
	.word	0x19A84E0D
	.word	0x5FC02700
	.word	0xDC002802
	.word	0x490BE3C3
	.word	0x22001868
	.word	0x286F5E80
	.word	0xE3BCDD00
	.word	0x18E94B08
	.word	0x20012200
	.word	0x4C077008
	.word	0x80021928
	.word	0x19A9364A
	.word	0x80082005
	.word	0x0000E3AF
	.word	0x000022DE
	.word	0x000022D8
	.word	0x00002321
	.word	0x0000232C
	.word	0x19E94F06
	.word	0x5E882200
	.word	0xD0002802
	.word	0x2000E39F
	.word	0x4B038008
	.word	0x200618E9
	.word	0xE3988008
	.word	0x0000232C
	.word	0x00002328
	.word	0x19294C09
	.word	0x5F882600
	.word	0xD0002802
	.word	0x2000E38D
	.word	0x4F068008
	.word	0x780019E8
	.word	0xD10B2800
	.word	0x18294804
	.word	0x80082007
	.word	0x0000E381
	.word	0x0000232C
	.word	0x00002324
	.word	0x00002328
	.word	0x18A94A02
	.word	0x80082008
	.word	0x0000E375
	.word	0x00002328
	.word	0x18E84B07
	.word	0x5F022400
	.word	0xD0002A02
	.word	0x4E05E36B
	.word	0x270019A8
	.word	0x28005FC0
	.word	0x2001D106
	.word	0xE00C900E
	.word	0x0000232C
	.word	0x0000232E
	.word	0x18684905
	.word	0x70012100
	.word	0x18E84B04
	.word	0x24028002
	.word	0x4E03940E
	.word	0xE27619A9
	.word	0x00002321
	.word	0x0000232A
	.word	0x00002328
	.word	0x68019801
	.word	0x43084248
	.word	0x29000FC1
	.word	0xE344D000
	.word	0x19E84F07
	.word	0x48077001
	.word	0x20021829
	.word	0x4A068008
	.word	0x203C18A9
	.word	0x4B058008
	.word	0x200C18E9
	.word	0xE3348008
	.word	0x00002321
	.word	0x0000232A
	.word	0x00002322
	.word	0x00002328
	.word	0x19AC4E0D
	.word	0x38018820
	.word	0x04008020
	.word	0xDB002800
	.word	0x1C28E323
	.word	0x21BB301C
	.word	0xFFE0F7B5
	.word	0x19E94F07
	.word	0x8008208F
	.word	0x8020203C
	.word	0x18294805
	.word	0x60082001
	.word	0x18A94A04
	.word	0x0000E24D
	.word	0x00002322
	.word	0x000022D8
	.word	0x0000225C
	.word	0x00002328
	.word	0x18E94B09
	.word	0x38018808
	.word	0x80082200
	.word	0x28000400
	.word	0xE2FEDB00
	.word	0x19284C05
	.word	0x4E056002
	.word	0x200419A9
	.word	0x4F048008
	.word	0xE23019E9
	.word	0x00002322
	.word	0x0000225C
	.word	0x0000232A
	.word	0x00002328
	.word	0xF7B51C28
	.word	0x2101FE5B
	.word	0x28004008
	.word	0xE2E4D100
	.word	0x18294804
	.word	0x80082010
	.word	0x18A94A03
	.word	0x70082002
	.word	0x0000E2DB
	.word	0x00002328
	.word	0x00002321
	.word	0x2B009B0C
	.word	0xE2D2D100
	.word	0x19294C08
	.word	0x70082000
	.word	0x19A84E07
	.word	0x38018800
	.word	0x14000400
	.word	0xD9002808
	.word	0x0080E2C5
	.word	0x18404903
	.word	0x46876800
	.word	0x00002321
	.word	0x00002290
	.word	0x08052C7C
	.word	0x08052CA0
	.word	0x08052CA0
	.word	0x08052D18
	.word	0x08052D18
	.word	0x08052D18
	.word	0x08052D88
	.word	0x08052D18
	.word	0x08052DA4
	.word	0x08052DC8
	.word	0x19E84F06
	.word	0x5E812200
	.word	0x18E84B05
	.word	0x42817800
	.word	0x4C04DA0A
	.word	0x88081929
	.word	0xE0093002
	.word	0x000022D8
	.word	0x000022DC
	.word	0x00002264
	.word	0x19A94E0F
	.word	0x30018808
	.word	0x4F0D8008
	.word	0x220019E9
	.word	0x28FA5E88
	.word	0x20FADD01
	.word	0x1C288008
	.word	0x21BC301C
	.word	0xFF44F7B5
	.word	0x18E94B07
	.word	0x8008203C
	.word	0x19294C06
	.word	0x60082003
	.word	0x19A94E05
	.word	0x80082011
	.word	0x0000E275
	.word	0x00002264
	.word	0x00002322
	.word	0x0000225C
	.word	0x00002328
	.word	0x19E84F09
	.word	0x5E812200
	.word	0x18E84B08
	.word	0x30107800
	.word	0xDA134281
	.word	0x19284C06
	.word	0x26008801
	.word	0x28005F80
	.word	0x3901DD08
	.word	0x0000E007
	.word	0x000022D8
	.word	0x000022DC
	.word	0x00002266
	.word	0x4F0A2100
	.word	0x800119E8
	.word	0x301C1C28
	.word	0xF7B521B7
	.word	0x4807FF0B
	.word	0x203C1829
	.word	0x4A068008
	.word	0x200218A9
	.word	0x4B056008
	.word	0x201318E9
	.word	0xE23C8008
	.word	0x00002266
	.word	0x00002322
	.word	0x0000225C
	.word	0x00002328
	.word	0x19294C04
	.word	0x80082000
	.word	0x19A94E03
	.word	0x8008201A
	.word	0x0000E22B
	.word	0x0000232C
	.word	0x00002328
	.word	0x301C1C28
	.word	0xF7B521BC
	.word	0x4F04FEE3
	.word	0x200019E9
	.word	0x48038008
	.word	0x20141829
	.word	0xE2188008
	.word	0x0000232C
	.word	0x00002328
	.word	0x301C1C28
	.word	0xF7B521B7
	.word	0x4A04FED1
	.word	0x200018A9
	.word	0x4B038008
	.word	0x201518E9
	.word	0xE2068008
	.word	0x0000232C
	.word	0x00002328
	.word	0x19294C12
	.word	0x38018808
	.word	0x80082200
	.word	0x28000400
	.word	0xE1F8DB00
	.word	0x19A84E0E
	.word	0x20806002
	.word	0x4F0D8008
	.word	0x480D19EC
	.word	0x8823182A
	.word	0x5FA12600
	.word	0x5FD02700
	.word	0xDD004281
	.word	0x49098013
	.word	0x78001868
	.word	0xD1112800
	.word	0x18A94A07
	.word	0x70082001
	.word	0x0000E028
	.word	0x00002322
	.word	0x0000225C
	.word	0x000022C4
	.word	0x000022C6
	.word	0x00002324
	.word	0x000022CD
	.word	0x18E84B06
	.word	0x28007800
	.word	0x4E05D10E
	.word	0x200219A9
	.word	0x88217008
	.word	0x19E84F03
	.word	0x0000E00D
	.word	0x00002325
	.word	0x000022CD
	.word	0x000022C8
	.word	0x18294808
	.word	0x70082004
	.word	0x4A078821
	.word	0x800118A8
	.word	0x18E94B06
	.word	0x70082000
	.word	0x19294C05
	.word	0x80082012
	.word	0x0000E1AB
	.word	0x000022CD
	.word	0x000022CA
	.word	0x000022CE
	.word	0x00002328
	.word	0x19A94E0A
	.word	0x38018808
	.word	0x23002200
	.word	0x04008008
	.word	0xDB002800
	.word	0x4F06E197
	.word	0x200719E9
	.word	0x49057008
	.word	0x70021868
	.word	0x18A84A04
	.word	0xE0428003
	.word	0x00002322
	.word	0x000022CC
	.word	0x000022CD
	.word	0x0000232C
	.word	0x19294C09
	.word	0x38018808
	.word	0x80082200
	.word	0x28000400
	.word	0xE17ADB00
	.word	0x19A84E05
	.word	0x4F056002
	.word	0x800219E8
	.word	0x18294804
	.word	0x0000E029
	.word	0x00002322
	.word	0x0000225C
	.word	0x0000232C
	.word	0x00002328
	.word	0x186A4907
	.word	0x5ED02300
	.word	0xD0002802
	.word	0x4C05E161
	.word	0x20001929
	.word	0x80107008
	.word	0x19A94E03
	.word	0x0000E011
	.word	0x0000232C
	.word	0x00000464
	.word	0x00002328
	.word	0x19E94F06
	.word	0x5E882200
	.word	0xD0002802
	.word	0x2000E14B
	.word	0x4B038008
	.word	0x201618E9
	.word	0xE1448008
	.word	0x0000232C
	.word	0x00002328
	.word	0x19294C09
	.word	0x30017808
	.word	0x4E087008
	.word	0x780819A9
	.word	0x700A1C42
	.word	0x19E84F06
	.word	0x28007800
	.word	0x4805D10C
	.word	0x20171829
	.word	0xE12C8008
	.word	0x00002326
	.word	0x00002325
	.word	0x00002324
	.word	0x00002328
	.word	0x0E000610
	.word	0xD1072801
	.word	0x18A94A02
	.word	0x80082018
	.word	0x0000E11B
	.word	0x00002328
	.word	0x18E94B02
	.word	0x80082019
	.word	0x0000E113
	.word	0x00002328
	.word	0x19284C09
	.word	0x5F802600
	.word	0xD0002802
	.word	0x4F07E109
	.word	0x210019E8
	.word	0x22005E40
	.word	0x2800920E
	.word	0x2301D101
	.word	0x4C03930E
	.word	0xE0201929
	.word	0x0000232C
	.word	0x0000232E
	.word	0x00002328
	.word	0x19A84E05
	.word	0x5FC02700
	.word	0xD0002802
	.word	0x2001E0EF
	.word	0x4A02900E
	.word	0xE00E18A9
	.word	0x0000232C
	.word	0x00002328
	.word	0x18E84B06
	.word	0x5F002400
	.word	0xD0002802
	.word	0x2600E0DF
	.word	0x4F03960E
	.word	0x201B19E9
	.word	0xE0D88008
	.word	0x0000232C
	.word	0x00002328
	.word	0x490A9801
	.word	0x2201300C
	.word	0xF7B62301
	.word	0x1C28F995
	.word	0xFC76F7B5
	.word	0x99016882
	.word	0xF0806912
	.word	0x4804F833
	.word	0x88081829
	.word	0x80083001
	.word	0x0000E0BF
	.word	0x00000889
	.word	0x00002328
	.word	0x68019801
	.word	0x43084248
	.word	0x29000FC1
	.word	0xE0B2D000
	.word	0x2A009A0E
	.word	0x4B02D006
	.word	0x800118E8
	.word	0x0000E0AB
	.word	0x00002328
	.word	0x4C2668AB
	.word	0x4C261928
	.word	0x7802191B
	.word	0x68180352
	.word	0x40084924
	.word	0x60184310
	.word	0x4E2368AB
	.word	0x780819A9
	.word	0x28062207
	.word	0x1C02D800
	.word	0x19DB4F20
	.word	0x40022007
	.word	0x78190092
	.word	0x4240201D
	.word	0x43104008
	.word	0x68AB7018
	.word	0x1868491B
	.word	0x5F822600
	.word	0x4F1A191B
	.word	0x40021C38
	.word	0x48198819
	.word	0x43104008
	.word	0x49188018
	.word	0x78001868
	.word	0xD1742801
	.word	0xAA0EA906
	.word	0x700A7812
	.word	0x8F1B466B
	.word	0x240A804B
	.word	0x4E1246A1
	.word	0x4F1219AB
	.word	0x240019E8
	.word	0x88045F1A
	.word	0x5F802600
	.word	0x4282468A
	.word	0x801CDA00
	.word	0x46562400
	.word	0x182F480A
	.word	0x0000E017
	.word	0x00002264
	.word	0x00001C9C
	.word	0xFFE01FFF
	.word	0x00002326
	.word	0x00001C9D
	.word	0x000022C6
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x00002324
	.word	0x000022C8
	.word	0x000022CA
	.word	0x2C093401
	.word	0x68A8DC0E
	.word	0x1840492B
	.word	0x1C221C31
	.word	0xFF76F7FE
	.word	0x04008870
	.word	0x22001400
	.word	0x42885EB9
	.word	0x46A1DCEE
	.word	0x2B09464B
	.word	0x2B08DC2D
	.word	0x2609DC15
	.word	0xDD12454E
	.word	0x46A04C20
	.word	0x68A84657
	.word	0x1E744440
	.word	0x1C221C39
	.word	0xFF5CF7FE
	.word	0x444068A8
	.word	0x1C321C39
	.word	0xFF5EF7FE
	.word	0x454E1C26
	.word	0x2000DCEF
	.word	0x70304656
	.word	0x19E84F16
	.word	0xA9068800
	.word	0x68A88048
	.word	0x18804A12
	.word	0xF7FE464A
	.word	0x464BFF4D
	.word	0xD1042B00
	.word	0x4C1068A8
	.word	0xF0471900
	.word	0x2601FD5B
	.word	0x1C28960D
	.word	0xFA7CF000
	.word	0x0C000400
	.word	0x1C28900C
	.word	0xFB8EF7B5
	.word	0x4F09466A
	.word	0x880919E9
	.word	0x83818011
	.word	0x18294807
	.word	0x28137808
	.word	0x3001D80C
	.word	0xE0A17008
	.word	0x00002C4C
	.word	0x000022C8
	.word	0x00001C70
	.word	0x00002330
	.word	0x00001D59
	.word	0x70082000
	.word	0x186C4915
	.word	0x30017820
	.word	0x40082103
	.word	0x1C287020
	.word	0xFB66F7B5
	.word	0x1C067822
	.word	0x18890051
	.word	0x19490249
	.word	0x00D222AB
	.word	0xA8021889
	.word	0x04D222C0
	.word	0x00DB23C0
	.word	0xFE54F7B5
	.word	0x469A9B0F
	.word	0x68F06871
	.word	0xD00D4281
	.word	0xD0052900
	.word	0x1C191C08
	.word	0xC094C994
	.word	0x60016809
	.word	0x30106870
	.word	0xE0696070
	.word	0x00001D58
	.word	0x20019111
	.word	0x68309008
	.word	0x1A181C0B
	.word	0x94071104
	.word	0xA807A908
	.word	0xD2002C01
	.word	0x68001C08
	.word	0x28001820
	.word	0x0104D00A
	.word	0xF07C1C20
	.word	0x46A1FBDF
	.word	0xD1052800
	.word	0xF0804648
	.word	0xE001F857
	.word	0x46812000
	.word	0x46A01C04
	.word	0x46C46832
	.word	0x42A29C11
	.word	0x4667D00E
	.word	0xD0052F00
	.word	0x1C114660
	.word	0xC098C998
	.word	0x60016809
	.word	0x20103210
	.word	0x99114484
	.word	0xD1F0428A
	.word	0x98084664
	.word	0xD1092801
	.word	0xD0052C00
	.word	0x46511C20
	.word	0xC08CC98C
	.word	0x60016809
	.word	0xE0133410
	.word	0x1C224684
	.word	0xD00E2800
	.word	0xD0052A00
	.word	0x46511C10
	.word	0xC098C998
	.word	0x60016809
	.word	0x42402001
	.word	0x32104484
	.word	0x29004661
	.word	0x1C14D1F0
	.word	0x68306872
	.word	0x42901C01
	.word	0x3110D002
	.word	0xD1FC4291
	.word	0xD0012800
	.word	0xFBC6F07C
	.word	0x44404648
	.word	0x60324642
	.word	0x60F06074
	.word	0xF0001C28
	.word	0x1C28F82D
	.word	0xF972F002
	.word	0x2B009B0D
	.word	0xF7FFD101
	.word	0x2000FA1A
	.word	0x9C0F9002
	.word	0x9E109409
	.word	0x60206070
	.word	0x60389F0B
	.word	0x29009902
	.word	0x6808D005
	.word	0x1C086882
	.word	0xF07F2103
	.word	0x9901FE97
	.word	0xD0052900
	.word	0x68C26888
	.word	0x21031C08
	.word	0xFE8EF07F
	.word	0xB012980B
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC02BCF0
	.word	0x00004708
	.size func_080527AE, .-func_080527AE

@ ------------------------------------------------------------
@ func_080533C4  @ ROM 0x0533C4  (806 bytes, 47 ins)  [Stan: func_08053634 @ 08053634]
@   refs: 0x08053424
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080533C4
	.type func_080533C4, %function
func_080533C4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	ldr	r0, [r7, #0x10]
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
	adds	r1, r7, #0
	adds	r1, #0x14
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bls	.L08053416
	b	.L080536DC
.L08053416:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08053424
	.word	0x08053440
	.word	0x080536DC
	.word	0x080536DC
	.word	0x08053462
	.word	0x080536DC
	.word	0x080536DC
	.word	0x080536DC
	.word	0x187C4905
	.word	0x5EE02300
	.word	0xD1072800
	.word	0xF7FD6938
	.word	0x2003FB4B
	.word	0xE1418020
	.word	0x0000232C
	.word	0x80202002
	.word	0x4E06E13C
	.word	0x210019BC
	.word	0x28055E60
	.word	0x6938D108
	.word	0xFB46F7FD
	.word	0x80202001
	.word	0x0000E130
	.word	0x0000232C
	.word	0xD1472804
	.word	0xF7FD6938
	.word	0x2300FB79
	.word	0x80252503
	.word	0x19BA4E05
	.word	0x5F912600
	.word	0xD01F2909
	.word	0xDC052909
	.word	0xD0062902
	.word	0x0000E11A
	.word	0x00002328
	.word	0xD0182917
	.word	0x2801E114
	.word	0x4902D106
	.word	0x80031878
	.word	0xE10D8015
	.word	0x0000232E
	.word	0xD0002802
	.word	0x4B03E108
	.word	0x210118F8
	.word	0x20058001
	.word	0xE1018020
	.word	0x0000232E
	.word	0xD0022801
	.word	0x2801E008
	.word	0x4E02D106
	.word	0x800319B8
	.word	0x0000E008
	.word	0x0000232E
	.word	0xD1032802
	.word	0x18394804
	.word	0x80082001
	.word	0x18F94B03
	.word	0x80082005
	.word	0x0000E0E8
	.word	0x0000232E
	.word	0x0000232C
	.word	0xD0002803
	.word	0x2005E0E0
	.word	0x4E078020
	.word	0x880019B8
	.word	0x04003802
	.word	0x28181400
	.word	0xE0D5D900
	.word	0x49030080
	.word	0x68001840
	.word	0x00004687
	.word	0x00002328
	.word	0x08053544
	.word	0x080535A8
	.word	0x080535B4
	.word	0x080536DC
	.word	0x080535C4
	.word	0x080535D4
	.word	0x080535E4
	.word	0x08053608
	.word	0x08053630
	.word	0x080536DC
	.word	0x080536DC
	.word	0x080536DC
	.word	0x080536DC
	.word	0x080536DC
	.word	0x080536DC
	.word	0x080536DC
	.word	0x080536DC
	.word	0x080536DC
	.word	0x080536DC
	.word	0x080536BC
	.word	0x080536D4
	.word	0x080536DC
	.word	0x0805367C
	.word	0x0805365C
	.word	0x0805366C
	.word	0x080536AC
	.word	0x49016938
	.word	0x0000E068
	.word	0x080F9BD4
	.word	0x49026938
	.word	0xFAAEF7FD
	.word	0x0000E08E
	.word	0x080F9C00
	.word	0x49026938
	.word	0xFAA6F7FD
	.word	0x0000E086
	.word	0x080F9C84
	.word	0x49026938
	.word	0xFA9EF7FD
	.word	0x0000E07E
	.word	0x080F9CCC
	.word	0x49056938
	.word	0xFA96F7FD
	.word	0x18F94B04
	.word	0x80082009
	.word	0x19B94E03
	.word	0x0000E010
	.word	0x080F9D48
	.word	0x00002328
	.word	0x0000232C
	.word	0x49066938
	.word	0xFA84F7FD
	.word	0x18394805
	.word	0x80082009
	.word	0x18F94B04
	.word	0x80082003
	.word	0x0000E05C
	.word	0x080F9E48
	.word	0x00002328
	.word	0x0000232C
	.word	0x49066938
	.word	0x4B074A06
	.word	0x94002400
	.word	0x94029401
	.word	0xFABCF7FD
	.word	0x19B94E04
	.word	0x0000E024
	.word	0x080F9E8C
	.word	0x080F9BF8
	.word	0x080F9BF0
	.word	0x0000232C
	.word	0x49026938
	.word	0xFA5AF7FD
	.word	0x0000E03A
	.word	0x080F9EA8
	.word	0x49026938
	.word	0xFA52F7FD
	.word	0x0000E032
	.word	0x080F9EC4
	.word	0x49076938
	.word	0x4B084A07
	.word	0x94002400
	.word	0x94029401
	.word	0xFA96F7FD
	.word	0x18394805
	.word	0x80082004
	.word	0x0000E020
	.word	0x080F9EDC
	.word	0x080F9BF0
	.word	0x080F9BF8
	.word	0x0000232C
	.word	0x49026938
	.word	0xFA32F7FD
	.word	0x0000E012
	.word	0x080F9EF4
	.word	0x49036938
	.word	0x18FA4B03
	.word	0xFA32F7FD
	.word	0x0000E008
	.word	0x080F9F24
	.word	0x000023A0
	.word	0x49056938
	.word	0xFA1EF7FD
.L080536DC:
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080F9F34
	.size func_080533C4, .-func_080533C4

@ ------------------------------------------------------------
@ func_080536F0  @ ROM 0x0536F0  (1880 bytes, 285 ins)  [Stan: func_08053960 @ 08053960]
@   refs: 0x0805373C, 0x08053C50, 0x08053E50
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080536F0
	.type func_080536F0, %function
func_080536F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x58
	adds	r6, r0, #0
	movs	r0, #0
	str	r0, [sp, #0x44]
	ldr	r1, [pc, #0x14]
	adds	r0, r6, r1
	ldrb	r1, [r0]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L0805371C
	movs	r0, #0
	bl	func_08054A9A
	movs	r0, r0
	.word	0x00002321
.L0805371C:
	ldr	r2, [pc, #0x14]
	adds	r0, r6, r2
	movs	r3, #0
	ldrsh	r0, [r0, r3]
	cmp	r0, #9
	bls	.L0805372A
	b	.L08053AD2
.L0805372A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000232A
	.word	0x0805373C
	.word	0x08053764
	.word	0x08053AD2
	.word	0x0805377C
	.word	0x08053AD2
	.word	0x0805378A
	.word	0x080537C8
	.word	0x08053AD2
	.word	0x08053888
	.word	0x080538BC
	.word	0x08053AD2
	.word	0x00A42480
	.word	0x218A1930
	.word	0xFF1AF00A
	.word	0x19714D01
	.word	0x0000E1AA
	.word	0x0000232A
	.word	0x00BF2780
	.word	0x218A19F0
	.word	0xFF0EF00A
	.word	0x480BE1A3
	.word	0x20801831
	.word	0x600801C0
	.word	0x18B14A09
	.word	0x01402080
	.word	0x4B086008
	.word	0x200018F1
	.word	0x24808008
	.word	0x193000A4
	.word	0xF00A2192
	.word	0x4D04FEF9
	.word	0xE1891971
	.word	0x000022D0
	.word	0x000022D4
	.word	0x000022DE
	.word	0x0000232A
	.word	0x19F34F29
	.word	0x49298818
	.word	0x80281875
	.word	0x19324C28
	.word	0x19F43F04
	.word	0x68216810
	.word	0x60101840
	.word	0x028921C0
	.word	0xDD004288
	.word	0x20026011
	.word	0x88185E11
	.word	0x80181A40
	.word	0x14000400
	.word	0xDC0C282F
	.word	0x8018208F
	.word	0x01C02080
	.word	0x20806010
	.word	0x60200140
	.word	0x18B14A1A
	.word	0x30018808
	.word	0x4C198008
	.word	0x27001930
	.word	0x28105FC0
	.word	0xE154D000
	.word	0x5E2A2000
	.word	0x24008819
	.word	0x42825F18
	.word	0x2130DA00
	.word	0x14050408
	.word	0x04001B50
	.word	0x2C011404
	.word	0xF07DDD0C
	.word	0x1200F8A9
	.word	0xF07C1C21
	.word	0x1828FF1B
	.word	0x0C010400
	.word	0x282F1400
	.word	0x2130DC00
	.word	0x19704D03
	.word	0x4F078001
	.word	0x200719F1
	.word	0x0000E130
	.word	0x000022D8
	.word	0x000022DA
	.word	0x000022D0
	.word	0x000022DE
	.word	0x00002328
	.word	0x0000232A
	.word	0x0089218C
	.word	0x78001870
	.word	0x28000740
	.word	0xE11CDB00
	.word	0x00922280
	.word	0x219618B0
	.word	0xFE80F00A
	.word	0x18F14B03
	.word	0x70082000
	.word	0x19314C02
	.word	0x0000E10C
	.word	0x00002320
	.word	0x0000232A
	.word	0x00AD258C
	.word	0x78001970
	.word	0x28000780
	.word	0xE0F0DB00
	.word	0x19F14F0F
	.word	0x30017808
	.word	0x06007008
	.word	0x28030E00
	.word	0xE0E6D000
	.word	0x1831480B
	.word	0x03C020A0
	.word	0x4A0A6008
	.word	0x208818B1
	.word	0x600803C0
	.word	0x18F44B08
	.word	0x5F602500
	.word	0xD10F2830
	.word	0x19F13FB0
	.word	0x60084805
	.word	0x0000E01B
	.word	0x00002320
	.word	0x00002294
	.word	0x00002298
	.word	0x000022D8
	.word	0x000003E7
	.word	0xF83CF07D
	.word	0x1875490E
	.word	0x5EE22300
	.word	0x1A89218F
	.word	0x1864008C
	.word	0x12000064
	.word	0xF07C210A
	.word	0x1824FEA5
	.word	0x1C30602C
	.word	0xF8BEF001
	.word	0x19314C06
	.word	0x4D048008
	.word	0x68011970
	.word	0xD1072900
	.word	0x4252220A
	.word	0x0000E00D
	.word	0x00002270
	.word	0x00002290
	.word	0xDC0129DB
	.word	0xE0042210
	.word	0x2230481E
	.word	0xDC004281
	.word	0x4F1D2220
	.word	0x481D19F4
	.word	0x32101831
	.word	0x18806808
	.word	0x68086020
	.word	0x60080400
	.word	0x04006820
	.word	0x4A186020
	.word	0x208018B1
	.word	0x60080080
	.word	0x12006820
	.word	0xF07F0080
	.word	0x4B14FAC1
	.word	0x040018F1
	.word	0x60080A00
	.word	0x19724D12
	.word	0x008110C0
	.word	0x60111809
	.word	0x42814810
	.word	0x3001DC01
	.word	0x4F0F6010
	.word	0x681019F1
	.word	0x480E6008
	.word	0x68201831
	.word	0x60081080
	.word	0x20966821
	.word	0x42810440
	.word	0x2710DD14
	.word	0x0000E018
	.word	0x000002BB
	.word	0x000022A0
	.word	0x00002270
	.word	0x000022A8
	.word	0x000022A4
	.word	0x00002274
	.word	0x0000FFFF
	.word	0x00002278
	.word	0x000022B4
	.word	0x040020C8
	.word	0x42812708
	.word	0x270CDD00
	.word	0x1874490E
	.word	0x18B54A0E
	.word	0x1C396828
	.word	0xFE2AF07C
	.word	0x4B0C6020
	.word	0x600818F1
	.word	0x19324C0B
	.word	0x00486829
	.word	0x60111841
	.word	0x18F03B20
	.word	0x5F002400
	.word	0xD00F2802
	.word	0x18344806
	.word	0x310C1C39
	.word	0xE0146828
	.word	0x000022AC
	.word	0x000022B4
	.word	0x000022B0
	.word	0x000022B8
	.word	0x000022BC
	.word	0x10406828
	.word	0x60101808
	.word	0x1874491D
	.word	0x10416828
	.word	0x1C391A40
	.word	0xF07C310C
	.word	0x6020FDFD
	.word	0x301C1C30
	.word	0xF7B52195
	.word	0x4A17F871
	.word	0x200018B1
	.word	0x238B6008
	.word	0x18F1019B
	.word	0x20012201
	.word	0x24D38008
	.word	0x193000A4
	.word	0x258C7002
	.word	0x197000AD
	.word	0x07407800
	.word	0xDA0A2800
	.word	0x00BF2780
	.word	0x490C19F0
	.word	0xFD6EF00A
	.word	0x1831480B
	.word	0x30018808
	.byte	0x08
	.byte	0x80
.L08053AD2:
	movs	r1, #0x8b
	lsls	r1, r1, #6
	adds	r0, r6, r1
	movs	r2, #0
	ldrsh	r4, [r0, r2]
	cmp	r4, #1
	beq	.L08053B04
	cmp	r4, #1
	bgt	.L08053AFC
	cmp	r4, #0
	bne	.L08053AEA
	b	.L08053BEC
.L08053AEA:
	b	.L08053D36
	.word	0x000022BC
	.word	0x0000229C
	.word	0x00000195
	.word	0x0000232A
.L08053AFC:
	cmp	r4, #2
	bne	.L08053B02
	b	.L08053BFA
.L08053B02:
	b	.L08053D36
.L08053B04:
	ldr	r3, [pc, #0x48]
	adds	r2, r6, r3
	ldr	r5, [pc, #0x48]
	adds	r1, r6, r5
	ldr	r0, [r2]
	ldr	r1, [r1]
	adds	r0, r0, r1
	str	r0, [r2]
	ldr	r7, [pc, #0x40]
	adds	r1, r6, r7
	movs	r5, #0xa0
	lsls	r5, r5, #0xf
	adds	r0, r0, r5
	str	r0, [r1]
	ldr	r1, [pc, #0x38]
	adds	r0, r6, r1
	ldr	r2, [r2]
	ldr	r0, [r0]
	cmp	r2, r0
	bge	.L08053B70
	ldr	r4, [pc, #0x30]
	adds	r3, r6, r4
	ldr	r0, [r3]
	cmp	r2, r0
	ble	.L08053BB4
	ldr	r5, [pc, #0x2c]
	adds	r1, r6, r5
	ldr	r0, [r1]
	ldr	r7, [pc, #0x28]
	adds	r0, r0, r7
	str	r0, [r1]
	ldr	r0, [pc, #0x28]
	adds	r1, r6, r0
	ldr	r0, [r3]
	ldr	r1, [r1]
	adds	r0, r0, r1
	str	r0, [r3]
	b	.L08053BB4
	.word	0x0000229C
	.word	0x000022A4
	.word	0x00002294
	.word	0x000022B4
	.word	0x000022B0
	.word	0x00002298
	.word	0xFFFF0000
	.word	0x000022AC
.L08053B70:
	ldr	r1, [pc, #0x64]
	adds	r3, r6, r1
	ldr	r0, [r3]
	cmp	r2, r0
	blt	.L08053BB4
	ldr	r7, [pc, #0x60]
	adds	r2, r6, r7
	ldr	r0, [r2]
	movs	r1, #0x80
	lsls	r1, r1, #9
	adds	r0, r0, r1
	str	r0, [r2]
	adds	r7, #0x24
	adds	r1, r6, r7
	ldr	r0, [r3]
	ldr	r1, [r1]
	adds	r0, r0, r1
	str	r0, [r3]
	movs	r1, #2
	ldrsh	r0, [r2, r1]
	cmp	r0, #0x50
	ble	.L08053BB4
	str	r5, [r2]
	ldr	r2, [pc, #0x40]
	adds	r1, r6, r2
	movs	r3, #0
	ldrsh	r0, [r1, r3]
	cmp	r0, #0
	bne	.L08053BB4
	movs	r5, #0xef
	lsls	r5, r5, #2
	adds	r0, r6, r5
	strb	r4, [r0]
	strh	r4, [r1]
.L08053BB4:
	ldr	r7, [pc, #0x2c]
	adds	r2, r6, r7
	ldr	r1, [pc, #0x2c]
	adds	r0, r6, r1
	ldr	r1, [r2]
	ldr	r0, [r0]
	subs	r1, r1, r0
	str	r1, [r2]
	cmp	r1, #0
	blt	.L08053BCA
	b	.L08053D36
.L08053BCA:
	movs	r1, #0
	str	r1, [r2]
	movs	r2, #0x8b
	lsls	r2, r2, #6
	adds	r0, r6, r2
	strh	r1, [r0]
	b	.L08053D36
	.word	0x000022B8
	.word	0x00002298
	.word	0x000022C2
	.word	0x000022A4
	.word	0x000022A8
.L08053BEC:
	movs	r3, #0xc6
	lsls	r3, r3, #2
	adds	r0, r6, r3
	movs	r1, #0xc9
	bl	func_0805E5A4
	b	.L08053D36
.L08053BFA:
	ldr	r4, [pc, #0x38]
	adds	r1, r6, r4
	ldr	r5, [pc, #0x38]
	adds	r0, r6, r5
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r7, [pc, #0x34]
	adds	r1, r6, r7
	ldr	r2, [pc, #0x34]
	adds	r0, r6, r2
	ldr	r0, [r0]
	str	r0, [r1]
	movs	r2, #0xb9
	ldr	r3, [pc, #0x2c]
	adds	r1, r6, r3
	ldr	r4, [pc, #0x2c]
	adds	r0, r4, #0
	ldrh	r1, [r1]
	adds	r0, r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0x30
	bls	.L08053C2A
	b	.L08053D2A
.L08053C2A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x1c]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x00002294
	.word	0x00002268
	.word	0x00002298
	.word	0x0000226C
	.word	0x00002288
	.word	0xFFFFFCC1
	.word	0x08053C50
	.word	0x08053D1C
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D14
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D18
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D20
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D24
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D2A
	.word	0x08053D28
	.word	0xE00822B9
	.word	0xE00622BC
	.word	0xE00422B0
	.word	0xE00222C0
	.word	0xE00022C4
	.byte	0xC8
	.byte	0x22
.L08053D2A:
	movs	r5, #0xc6
	lsls	r5, r5, #2
	adds	r0, r6, r5
	adds	r1, r2, #0
	bl	func_0805E5A4
.L08053D36:
	ldr	r7, [pc, #0x64]
	adds	r5, r6, r7
	ldr	r0, [pc, #0x64]
	adds	r4, r6, r0
	movs	r2, #0
	ldrsh	r1, [r5, r2]
	movs	r3, #0
	ldrsh	r0, [r4, r3]
	cmp	r1, r0
	beq	.L08053D5C
	movs	r7, #0x8e
	lsls	r7, r7, #2
	adds	r0, r6, r7
	movs	r2, #0
	ldrsh	r1, [r4, r2]
	bl	func_0805E5A4
	ldrh	r0, [r4]
	strh	r0, [r5]
.L08053D5C:
	ldr	r3, [pc, #0x44]
	adds	r0, r6, r3
	ldrh	r0, [r0]
	movs	r1, #1
	ands	r1, r0
	cmp	r1, #0
	beq	.L08053E24
	ldr	r4, [pc, #0x3c]
	adds	r1, r6, r4
	ldr	r5, [pc, #0x3c]
	adds	r0, r6, r5
	ldr	r0, [r0]
	ldr	r7, [pc, #0x38]
	adds	r0, r0, r7
	ldr	r1, [r1]
	cmp	r1, r0
	ble	.L08053DBC
	ldr	r0, [pc, #0x34]
	adds	r3, r6, r0
	ldr	r1, [pc, #0x34]
	adds	r2, r6, r1
	ldr	r0, [r2]
	asrs	r0, r0, #4
	ldr	r1, [r3]
	subs	r1, r1, r0
	str	r1, [r3]
	ldr	r0, [r2]
	asrs	r0, r0, #1
	cmp	r1, r0
	bge	.L08053DD6
	b	.L08053DD4
	.word	0x228A0000
	.word	0x22880000
	.word	0x228E0000
	.word	0x22680000
	.word	0x22940000
	.word	0x00000000
	.word	0x227CFFF0
	.word	0x22740000
	.byte	0x00
	.byte	0x00
.L08053DBC:
	ldr	r2, [pc, #0x50]
	adds	r3, r6, r2
	ldr	r4, [pc, #0x50]
	adds	r0, r6, r4
	ldr	r1, [r0]
	asrs	r1, r1, #4
	ldr	r2, [r3]
	adds	r2, r2, r1
	str	r2, [r3]
	ldr	r0, [r0]
	cmp	r2, r0
	ble	.L08053DD6
.L08053DD4:
	str	r0, [r3]
.L08053DD6:
	ldr	r5, [pc, #0x40]
	adds	r2, r6, r5
	ldr	r7, [pc, #0x34]
	adds	r1, r6, r7
	ldr	r0, [r2]
	ldr	r1, [r1]
	adds	r0, r0, r1
	str	r0, [r2]
	asrs	r0, r0, #0x10
	subs	r0, #0x60
	ldr	r1, [pc, #0x30]
	adds	r2, r6, r1
	strh	r0, [r2]
	movs	r3, #0
	ldrsh	r1, [r2, r3]
	ldr	r4, [pc, #0x28]
	adds	r0, r6, r4
	movs	r5, #2
	ldrsh	r0, [r0, r5]
	cmp	r1, r0
	ble	.L08053E02
	strh	r0, [r2]
.L08053E02:
	movs	r7, #0xe1
	lsls	r7, r7, #2
	adds	r1, r6, r7
	movs	r0, #1
	strb	r0, [r1]
	b	.L08053E2C
	.word	0x227C0000
	.word	0x22740000
	.word	0x22680000
	.word	0x22C40000
	.word	0x22700000
	.byte	0x00
	.byte	0x00
.L08053E24:
	movs	r2, #0xe1
	lsls	r2, r2, #2
	adds	r0, r6, r2
	strb	r1, [r0]
.L08053E2C:
	ldr	r3, [pc, #0x18]
	adds	r0, r6, r3
	movs	r4, #0
	ldrsh	r0, [r0, r4]
	cmp	r0, #0x11
	bls	.L08053E3C
	bl	func_080549DA
.L08053E3C:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00002292
	.word	0x08053E50
	.word	0x08053E98
	.word	0x08053F38
	.word	0x080540BC
	.word	0x08054138
	.word	0x08054188
	.word	0x08054190
	.word	0x080541EC
	.word	0x08054328
	.word	0x080543C8
	.word	0x08054444
	.word	0x08054460
	.word	0x08054504
	.word	0x08054554
	.word	0x08054588
	.word	0x080545B8
	.word	0x080545F8
	.word	0x0805462C
	.word	0x080549AC
	.word	0x19704D07
	.word	0x38018800
	.word	0x14000400
	.word	0xD9012807
	.word	0xFD97F000
	.word	0x49030080
	.word	0x68001840
	.word	0x00004687
	.word	0x00002290
	.word	0x08053EC0
	.word	0x08053EE0
	.word	0x08053EE0
	.word	0x08053EE0
	.word	0x08053EE0
	.word	0x08053EE0
	.word	0x08053EF0
	.word	0x08053F20
	.word	0x08053EE0
	.word	0x19F14F02
	.word	0x80082001
	.word	0xFD77F000
	.word	0x00002292
	.word	0x18314806
	.word	0x48062200
	.word	0x49068008
	.word	0x80021870
	.word	0x18B14A05
	.word	0x6008203C
	.word	0xE2264B04
	.word	0x00002288
	.word	0x0000033B
	.word	0x0000228E
	.word	0x00002284
	.word	0x00002292
	.word	0x19314C03
	.word	0x6008203C
	.word	0x19714D02
	.word	0x0000E323
	.word	0x00002284
	.word	0x00002292
	.word	0x19F04F13
	.word	0x49136800
	.word	0x4A131840
	.word	0x680918B1
	.word	0xDC014288
	.word	0xFD45F000
	.word	0x18F14B10
	.word	0x48102200
	.word	0x4C108008
	.word	0x60021930
	.word	0x19714D0F
	.word	0x80082003
	.word	0x19F03F04
	.word	0x38018800
	.word	0x14000400
	.word	0xD9012807
	.word	0xFD2FF000
	.word	0x49090080
	.word	0x68001840
	.word	0x00004687
	.word	0x00002294
	.word	0xFFF00000
	.word	0x00002268
	.word	0x00002288
	.word	0x00000343
	.word	0x0000227C
	.word	0x0000228E
	.word	0x08053FA8
	.word	0x08053FC8
	.word	0x08053FE4
	.word	0x08053FF4
	.word	0x08054078
	.word	0x080540AC
	.word	0x080549DA
	.word	0x080549DA
	.word	0x080540AC
	.word	0x18314804
	.word	0x60082000
	.word	0x18B14A03
	.word	0x80082002
	.word	0xFCFFF000
	.word	0x00002284
	.word	0x00002292
	.word	0x18F14B02
	.word	0x60082000
	.word	0x0000E056
	.word	0x00002284
	.word	0x19724D05
	.word	0x48056811
	.word	0xDC0F4281
	.word	0x42814804
	.word	0x4F04DD0A
	.word	0xE00819C8
	.word	0x00002270
	.word	0x00DBFFFF
	.word	0x0013FFFF
	.word	0xFFEC0000
	.word	0x60102000
	.word	0x18704906
	.word	0x48066801
	.word	0xDC0F4281
	.word	0x18F24B05
	.word	0x19304C05
	.word	0x10C96801
	.word	0x0000E00E
	.word	0x00002270
	.word	0x0013FFFF
	.word	0x00002274
	.word	0x000022A4
	.word	0x19724D07
	.word	0x19F04F07
	.word	0x11096801
	.word	0x1A406810
	.word	0x48056010
	.word	0x200A1831
	.word	0xF0008008
	.word	0x0000FCB8
	.word	0x00002274
	.word	0x000022A4
	.word	0x00002292
	.word	0x18724904
	.word	0x48046811
	.word	0xDD094281
	.word	0x18C84B03
	.word	0x0000E007
	.word	0x00002270
	.word	0x003BFFFF
	.word	0xFFE20000
	.word	0x60102000
	.word	0x19314C02
	.word	0x80082005
	.word	0xFC99F000
	.word	0x00002292
	.word	0x19714D02
	.word	0x80082007
	.word	0xFC91F000
	.word	0x00002292
	.word	0x19F24F14
	.word	0x49146810
	.word	0x4B141840
	.word	0x680918F1
	.word	0xDB2D4288
	.word	0x03E424C0
	.word	0x60101908
	.word	0x19714D10
	.word	0x19F0370C
	.word	0x10406800
	.word	0x480E6008
	.word	0x203C1831
	.word	0x4A0D6008
	.word	0x200018B1
	.word	0x33188008
	.word	0x480B18F1
	.word	0x248B8008
	.word	0x193101A4
	.word	0x80082002
	.word	0x19713516
	.word	0x0000E09E
	.word	0x00002268
	.word	0xFFA00000
	.word	0x00002270
	.word	0x0000227C
	.word	0x00002284
	.word	0x0000228E
	.word	0x0000033F
	.word	0x19F04F01
	.word	0x0000E1D0
	.word	0x00002284
	.word	0x1832480D
	.word	0x18F14B0D
	.word	0x68096810
	.word	0x60101840
	.word	0x19314C0B
	.word	0x38016808
	.word	0x28006008
	.word	0xF000DB01
	.word	0x4D08FC40
	.word	0x48081971
	.word	0x4F088008
	.word	0x200419F1
	.word	0xF0008008
	.word	0x0000FC36
	.word	0x00002268
	.word	0x0000227C
	.word	0x00002284
	.word	0x00002288
	.word	0x0000034F
	.word	0x00002292
	.word	0x90112001
	.word	0xFC25F000
	.word	0x1870490E
	.word	0x4A0E6801
	.word	0x4B0E1889
	.word	0x680018F0
	.word	0x19004C0D
	.word	0xDB1B4281
	.word	0x301C1C30
	.word	0xF7B421A9
	.word	0x258AFCE1
	.word	0x197101AD
	.word	0x02402080
	.word	0x4F076008
	.word	0x880819F1
	.word	0x80083001
	.word	0xFC07F000
	.word	0x00002268
	.word	0xFFA00000
	.word	0x00002270
	.word	0xFFF00000
	.word	0x00002292
	.word	0x18704901
	.word	0x0000E176
	.word	0x00002284
	.word	0x18B34A19
	.word	0x01AD258A
	.word	0x68181974
	.word	0x1A406821
	.word	0x68206018
	.word	0x19C24F15
	.word	0x68196022
	.word	0x42814814
	.word	0x4914DD50
	.word	0x22001870
	.word	0x28025E80
	.word	0x20A0D130
	.word	0x601803C0
	.word	0x60222200
	.word	0x18F14B0F
	.word	0x19304C0F
	.word	0x10406800
	.word	0x35046008
	.word	0x203C1971
	.word	0x4F0C6008
	.word	0x800219F0
	.word	0x1831480B
	.word	0x8008480B
	.word	0x18B14A0B
	.word	0x80082003
	.word	0x0000E3C3
	.word	0x0000226C
	.word	0xFFFFF000
	.word	0x004FFFFF
	.word	0x00002290
	.word	0x0000227C
	.word	0x00002274
	.word	0x0000228E
	.word	0x00002288
	.word	0x0000033F
	.word	0x00002292
	.word	0x18F14B07
	.word	0x48072200
	.word	0x4C078008
	.word	0x80021930
	.word	0x19714D06
	.word	0x6008203C
	.word	0x19F14F05
	.word	0x0000E14C
	.word	0x00002288
	.word	0x0000033B
	.word	0x0000228E
	.word	0x00002284
	.word	0x00002292
	.word	0x02002080
	.word	0xDD094282
	.word	0x18314802
	.word	0x80084802
	.word	0x0000E38B
	.word	0x00002288
	.word	0x00000367
	.word	0x42824803
	.word	0x4A03DA0A
	.word	0x480318B1
	.word	0xE37E8008
	.word	0xFFFF8000
	.word	0x00002288
	.word	0x0000036F
	.word	0x18F24B0A
	.word	0x480A8811
	.word	0x80104008
	.word	0x19314C09
	.word	0x80084809
	.word	0x19704D09
	.word	0x5FC12700
	.word	0xD0002902
	.word	0x228BE367
	.word	0x18B00192
	.word	0xE3628001
	.word	0x0000228E
	.word	0x0000FFFD
	.word	0x00002288
	.word	0x0000036B
	.word	0x00002290
	.word	0x18F04B0E
	.word	0x4C0E6800
	.word	0x490E1900
	.word	0xDD414288
	.word	0x19704D0D
	.word	0x2A006802
	.word	0x4F0CD120
	.word	0x480C19F1
	.word	0x490C8008
	.word	0x80021870
	.word	0x18B14A0B
	.word	0x6008203C
	.word	0x18F1332A
	.word	0x80082008
	.word	0x0000E33B
	.word	0x00002268
	.word	0xFFA00000
	.word	0x00C7FFFF
	.word	0x0000227C
	.word	0x00002288
	.word	0x0000033B
	.word	0x0000228E
	.word	0x00002284
	.word	0x19314C09
	.word	0x80084809
	.word	0x19724D09
	.word	0x19F04F09
	.word	0x11896801
	.word	0x1A406810
	.word	0x28006010
	.word	0xE31ADB00
	.word	0x60102000
	.word	0x0000E317
	.word	0x00002288
	.word	0x0000033F
	.word	0x00002274
	.word	0x00002278
	.word	0x18704901
	.word	0x0000E088
	.word	0x00002284
	.word	0x18B14A0C
	.word	0x38016808
	.word	0x28006008
	.word	0xE300DB00
	.word	0x18F04B09
	.word	0x5F002400
	.word	0xD0132808
	.word	0x6008203C
	.word	0x19714D06
	.word	0x008020CE
	.word	0x4F058008
	.word	0x200919F1
	.word	0xE2EE8008
	.word	0x00002284
	.word	0x00002290
	.word	0x00002288
	.word	0x00002292
	.word	0x6008201E
	.word	0x18314809
	.word	0x008020CE
	.word	0x4A088008
	.word	0x200E18B1
	.word	0x23FE8008
	.word	0x18F0009B
	.word	0xF00A2102
	.word	0x4C04F8BB
	.word	0x20011931
	.word	0xE2D07008
	.word	0x00002288
	.word	0x00002292
	.word	0x0000042C
	.word	0x19714D05
	.word	0x38016808
	.word	0x28006008
	.word	0xE2C2DB00
	.word	0x60082000
	.word	0x0000E2BD
	.word	0x00002284
	.word	0x18704912
	.word	0x4A126800
	.word	0x4B121880
	.word	0x681118F2
	.word	0xDB2D4288
	.word	0x19314C10
	.word	0x02002080
	.word	0x4D0F6008
	.word	0x201E1971
	.word	0x27026008
	.word	0x28135FD0
	.word	0x200FDC01
	.word	0x480B6008
	.word	0x20001831
	.word	0x4A0A8008
	.word	0x480A18B1
	.word	0x4B0A8008
	.word	0x200B18F1
	.word	0xE2968008
	.word	0x00002268
	.word	0xFFA00000
	.word	0x00002270
	.word	0x0000227C
	.word	0x00002284
	.word	0x0000228E
	.word	0x00002288
	.word	0x0000033F
	.word	0x00002292
	.word	0x19304C0B
	.word	0x31016801
	.word	0x203F6001
	.word	0x29004001
	.word	0xE27AD000
	.word	0xFA5AF07C
	.word	0x40012101
	.word	0xD1002900
	.word	0x1C30E273
	.word	0x21A9301C
	.word	0xFB3CF7B4
	.word	0x0000E26D
	.word	0x00002284
	.word	0x19724D0D
	.word	0x19F14F0D
	.word	0x68096810
	.word	0x60101840
	.word	0x1831480B
	.word	0x38016808
	.word	0x28006008
	.word	0xE25ADB00
	.word	0x6008203C
	.word	0x18B14A07
	.word	0x80084807
	.word	0x18F14B07
	.word	0x8008200C
	.word	0x0000E24F
	.word	0x00002268
	.word	0x0000227C
	.word	0x00002284
	.word	0x00002288
	.word	0x00000347
	.word	0x00002292
	.word	0x19314C09
	.word	0x38016808
	.word	0x28006008
	.word	0xE23ADB00
	.word	0x6008203C
	.word	0x19714D05
	.word	0x008020CE
	.word	0x4F048008
	.word	0x200D19F1
	.word	0xE22E8008
	.word	0x00002284
	.word	0x00002288
	.word	0x00002292
	.word	0x1831480A
	.word	0x38016808
	.word	0x28006008
	.word	0xE220DB00
	.word	0x60082000
	.word	0x0189218B
	.word	0x22001870
	.word	0x28005E80
	.word	0xE216D000
	.word	0x93112301
	.word	0x0000E213
	.word	0x00002284
	.word	0x19324C0B
	.word	0x38016810
	.word	0x28006010
	.word	0xE208DB00
	.word	0x19714D08
	.word	0x70082000
	.word	0x6010201E
	.word	0x19F14F06
	.word	0x008020CE
	.word	0x48058008
	.word	0x200F1831
	.word	0xE1F88008
	.word	0x00002284
	.word	0x0000042C
	.word	0x00002288
	.word	0x00002292
	.word	0x18B14A09
	.word	0x38016808
	.word	0x28006008
	.word	0xE1E8DB00
	.word	0x6008203C
	.word	0x18F14B05
	.word	0x008020D1
	.word	0x4C048008
	.word	0x20101931
	.word	0xE1DC8008
	.word	0x00002284
	.word	0x00002288
	.word	0x00002292
	.word	0x19714D15
	.word	0x38016808
	.word	0x28006008
	.word	0xE1CEDB00
	.word	0xF9AEF07C
	.word	0x21011100
	.word	0x28004008
	.word	0xE18FD100
	.word	0xF9A6F07C
	.word	0x21641100
	.word	0xF818F07C
	.word	0x24071C01
	.word	0x480A2200
	.word	0x4B0AAF0C
	.word	0x4699199B
	.word	0x46A8AD04
	.word	0x3320466B
	.word	0x466D9313
	.word	0x95123508
	.word	0x42817800
	.word	0x2400DA08
	.word	0x0000E012
	.word	0x00002284
	.word	0x080F9BAA
	.word	0x00000434
	.word	0x18D04B31
	.word	0x1A097800
	.word	0x2A073201
	.word	0x18D0DC04
	.word	0x42817800
	.word	0x1C14DAF4
	.word	0x00A0492C
	.word	0x68041840
	.word	0x1870492B
	.word	0x68B08004
	.word	0x18804A2A
	.word	0x22011C21
	.word	0xFB70F7BB
	.word	0x00DB2386
	.word	0x1C3818F5
	.word	0xF7B91C21
	.word	0x1C38FC2F
	.word	0xFC46F7B9
	.word	0x04091C01
	.word	0x1C280C09
	.word	0xFF60F009
	.word	0x680B6829
	.word	0x009289AA
	.word	0x6820464C
	.word	0x88021880
	.word	0x691B4668
	.word	0xFCEAF07E
	.word	0xF7B41C30
	.word	0x1C04F90B
	.word	0x279F9D04
	.word	0x19F000FF
	.word	0xF7B26841
	.word	0x1C02FEDB
	.word	0x23009804
	.word	0xD0012800
	.word	0x88834640
	.word	0x01529414
	.word	0x18524910
	.word	0x1C29A808
	.word	0xFBF2F7B4
	.word	0x46929A13
	.word	0x68E06861
	.word	0xD0174281
	.word	0xD0052900
	.word	0x1C111C08
	.word	0xC038C938
	.word	0x60016809
	.word	0x68789F14
	.word	0x60783010
	.word	0x0000E06F
	.word	0x080F9BAA
	.word	0x080F9BB4
	.word	0x000023A4
	.word	0x00001C38
	.word	0x05000200
	.word	0x20014688
	.word	0x9914900E
	.word	0x46426808
	.word	0x11041A10
	.word	0xA90E940D
	.word	0x2C01A80D
	.word	0x1C08D200
	.word	0x18206800
	.word	0xD00A2800
	.word	0x1C200104
	.word	0xF972F07B
	.word	0x280046A1
	.word	0x4648D105
	.word	0xFDEAF07E
	.word	0x2000E001
	.word	0x1C054681
	.word	0x9B149515
	.word	0x1C2B681A
	.word	0xD00B4542
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC0B0C9B0
	.word	0x60016809
	.word	0x33103210
	.word	0xD1F34542
	.word	0x980E1C1D
	.word	0xD1092801
	.word	0xD0052D00
	.word	0x46511C28
	.word	0xC01CC91C
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C03
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46511C10
	.word	0xC0B0C9B0
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x9F141C15
	.word	0x6838687A
	.word	0x42901C01
	.word	0x3110D002
	.word	0xD1FC4291
	.word	0xD0012800
	.word	0xF95EF07B
	.word	0x44489815
	.word	0x9A149915
	.word	0x60556011
	.word	0x1C3060D0
	.word	0xF86EF7B4
	.word	0x9D021C04
	.word	0x00DB239E
	.word	0x684118F0
	.word	0xFA84F7B3
	.word	0x98021C02
	.word	0x28002300
	.word	0x9F12D001
	.word	0x941488BB
	.word	0x480C0152
	.word	0xA8081812
	.word	0xF7B41C29
	.word	0x9913FB55
	.word	0x68614689
	.word	0x428168E0
	.word	0x2900D00E
	.word	0x1C08D005
	.word	0xC91C4649
	.word	0x6809C01C
	.word	0x9D146001
	.word	0x30106868
	.word	0xE0656068
	.word	0x06010000
	.word	0x20014688
	.word	0x9F149010
	.word	0x1A086838
	.word	0x940F1104
	.word	0xA80FA910
	.word	0xD2002C01
	.word	0x68001C08
	.word	0x28001820
	.word	0x0104D00A
	.word	0xF07B1C20
	.word	0x46A2F8DF
	.word	0xD1052800
	.word	0xF07E4650
	.word	0xE001FD57
	.word	0x46822000
	.word	0x95151C05
	.word	0x68029814
	.word	0x45421C2B
	.word	0x2B00D00B
	.word	0x1C18D005
	.word	0xC9B01C11
	.word	0x6809C0B0
	.word	0x32106001
	.word	0x45423310
	.word	0x1C1DD1F3
	.word	0x28019810
	.word	0x2D00D109
	.word	0x1C28D005
	.word	0xC91C4649
	.word	0x6809C01C
	.word	0x35106001
	.word	0x1C03E010
	.word	0x2B001C2A
	.word	0x2A00D00B
	.word	0x1C10D005
	.word	0xC9B04649
	.word	0x6809C0B0
	.word	0x3B016001
	.word	0x2B003210
	.word	0x1C15D1F3
	.word	0x687A9F14
	.word	0x1C016838
	.word	0xD0024290
	.word	0x42913110
	.word	0x2800D1FC
	.word	0xF07BD001
	.word	0x9815F8CB
	.word	0x99154450
	.word	0x60119A14
	.word	0x60D06055
	.word	0x18F14B02
	.word	0x70082001
	.word	0x0000E006
	.word	0x00000464
	.word	0x19314C0A
	.word	0x80082009
	.word	0x19714D09
	.word	0x80082000
	.word	0x19F14F08
	.word	0x6008201E
	.word	0x18314807
	.word	0x008020CE
	.word	0x4A068008
	.word	0x201118B1
	.word	0xE0208008
	.word	0x00002290
	.word	0x0000228C
	.word	0x00002284
	.word	0x00002288
	.word	0x00002292
	.word	0x18F24B3F
	.word	0x21016810
	.word	0x28004008
	.word	0x4C3DD004
	.word	0x88081931
	.word	0x80083001
	.word	0x38016810
	.word	0x28006010
	.word	0x4D39DA05
	.word	0x20041971
	.word	0x27018008
	.word	0x49379711
	.word	0x23021870
	.word	0x4C365EC2
	.word	0x88081931
	.word	0x287F1A10
	.word	0x1C10DD02
	.word	0x80083880
	.word	0x00AD258C
	.word	0x27801974
	.word	0x19F000BF
	.word	0xFE18F009
	.word	0x209A6020
	.word	0x18340080
	.word	0x0089218E
	.word	0xF0091870
	.word	0x6020FE0F
	.word	0x009222D3
	.word	0x780018B0
	.word	0xD1072801
	.word	0x009B23D2
	.word	0x35E818F4
	.word	0xF0091970
	.word	0x6020FE01
	.word	0x00BF27E1
	.word	0x780019F0
	.word	0xD1082801
	.word	0x008020E0
	.word	0x21D41834
	.word	0x18700089
	.word	0xFDF2F009
	.word	0x22EF6020
	.word	0x18B50092
	.word	0x28017828
	.word	0x23EED10E
	.word	0x18F4009B
	.word	0x00BF27E2
	.word	0xF00919F0
	.word	0x6020FDE3
	.word	0x07407820
	.word	0xDA012800
	.word	0x70282000
	.word	0x18704910
	.word	0x28017800
	.word	0x2285D108
	.word	0x18B400D2
	.word	0x009B23FE
	.word	0xF00918F0
	.word	0x6020FDCF
	.word	0xB0169811
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC02BCF0
	.word	0x00004708
	.word	0x00002284
	.word	0x0000228C
	.word	0x00002292
	.word	0x00002268
	.word	0x00002330
	.word	0x0000042C
	.size func_080536F0, .-func_080536F0

@ ------------------------------------------------------------
@ func_08054AC4  @ ROM 0x054AC4  (522 bytes, 212 ins)  [Stan: func_08054D34 @ 08054D34]
@   refs: 0x080F9A7E, 0x080F9A9C, 0x080F9B20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08054AC4
	.type func_08054AC4, %function
func_08054AC4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r6, r0, #0
	movs	r0, #0
	mov	r8, r0
	ldr	r1, [pc, #0x20]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08054B40
	ldr	r2, [pc, #0x1c]
	adds	r1, r6, r2
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	cmp	r0, #0
	beq	.L08054AFC
	subs	r0, #1
	movs	r1, #0x32
	bl	func_080D0680
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	b	.L08054AFE
	.word	0x00002324
	.word	0x00002266
.L08054AFC:
	movs	r0, #0
.L08054AFE:
	adds	r7, r0, #0
	ldr	r0, [pc, #0x34]
	adds	r5, r6, r0
	ldrb	r0, [r5]
	movs	r3, #5
	cmp	r0, #5
	bhi	.L08054B0E
	adds	r3, r0, #0
.L08054B0E:
	ldr	r2, [pc, #0x2c]
	lsls	r1, r7, #0x10
	asrs	r1, r1, #0x10
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #1
	adds	r0, r3, r0
	adds	r0, r0, r2
	ldrb	r4, [r0]
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	cmp	r4, r0
	ble	.L08054B40
	movs	r0, #5
	strb	r0, [r5]
	movs	r0, #6
	b	.L08054CC4
	.word	0x23260000
	.word	0x9A7E0000
	.byte	0x0F
	.byte	0x08
.L08054B40:
	ldr	r2, [pc, #0xc]
	adds	r1, r6, r2
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	cmp	r0, #0x8f
	bne	.L08054B54
	movs	r0, #7
	b	.L08054CC4
	.word	0x000022D8
.L08054B54:
	movs	r0, #0
	ldrsh	r2, [r1, r0]
	ldr	r1, [pc, #0xc]
	adds	r0, r6, r1
	ldrb	r1, [r0]
	cmp	r2, r1
	ble	.L08054B6C
	movs	r4, #0x64
	b	.L08054B84
	.word	0x22DC0000
	.byte	0x00
	.byte	0x00
.L08054B6C:
	adds	r0, r1, #0
	subs	r0, #8
	cmp	r2, r0
	ble	.L08054B78
	movs	r4, #0x46
	b	.L08054B84
.L08054B78:
	adds	r0, r1, #0
	subs	r0, #0x10
	movs	r4, #0
	cmp	r2, r0
	ble	.L08054B84
	movs	r4, #0x1e
.L08054B84:
	ldr	r2, [pc, #0x30]
	adds	r0, r6, r2
	movs	r2, #0
	ldrsh	r1, [r0, r2]
	adds	r0, r1, #0
	subs	r0, #0x30
	cmp	r0, #0
	bge	.L08054B96
	adds	r0, #7
.L08054B96:
	lsls	r0, r0, #0xd
	lsrs	r7, r0, #0x10
	ldr	r0, [pc, #0x20]
	adds	r1, r6, r0
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	cmp	r0, #0
	beq	.L08054BC0
	subs	r0, #1
	movs	r1, #0x19
	bl	func_080D0680
	adds	r0, #1
	lsls	r0, r0, #0x10
	lsrs	r5, r0, #0x10
	b	.L08054BC2
	.word	0x22D80000
	.word	0x22640000
	.byte	0x00
	.byte	0x00
.L08054BC0:
	movs	r5, #0
.L08054BC2:
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	cmp	r4, r0
	ble	.L08054C78
	ldr	r3, [pc, #0x20]
	lsls	r0, r5, #0x10
	asrs	r0, r0, #0x10
	lsls	r1, r7, #0x10
	asrs	r1, r1, #0x10
	movs	r2, #0xb
	muls	r1, r2, r1
	adds	r0, r0, r1
	adds	r0, r0, r3
	ldrb	r0, [r0]
	cmp	r0, #2
	beq	.L08054BFE
	cmp	r0, #2
	bgt	.L08054BF8
	cmp	r0, #1
	beq	.L08054C16
	b	.L08054C1A
	.word	0x9B200000
	.byte	0x0F
	.byte	0x08
.L08054BF8:
	cmp	r0, #3
	beq	.L08054C04
	b	.L08054C1A
.L08054BFE:
	movs	r1, #2
	mov	r8, r1
	b	.L08054C1A
.L08054C04:
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	movs	r2, #2
	mov	r8, r2
	cmp	r0, #0x45
	bgt	.L08054C1A
.L08054C16:
	movs	r0, #1
	mov	r8, r0
.L08054C1A:
	ldr	r1, [pc, #0x48]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08054CC2
	ldr	r0, [r6, #8]
	ldr	r2, [pc, #0x40]
	adds	r0, r0, r2
	bl	func_0800F614
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r0, r1
	beq	.L08054CC2
	ldr	r1, [pc, #0x34]
	adds	r0, r6, r1
	ldr	r1, [r0]
	ldr	r0, [pc, #0x30]
	cmp	r1, r0
	ble	.L08054CC2
	ldr	r2, [pc, #0x30]
	adds	r0, r6, r2
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	cmp	r0, #0x64
	ble	.L08054CC2
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	cmp	r0, #4
	bgt	.L08054CC2
	movs	r2, #8
	mov	r8, r2
	b	.L08054CC2
	.word	0x23240000
	.word	0x1C380000
	.word	0x22700000
	.word	0x012B0000
	.word	0x22640000
	.byte	0x00
	.byte	0x00
.L08054C78:
	ldr	r3, [pc, #0x20]
	lsls	r0, r5, #0x10
	asrs	r0, r0, #0x10
	lsls	r1, r7, #0x10
	asrs	r1, r1, #0x10
	movs	r2, #0xb
	muls	r1, r2, r1
	adds	r0, r0, r1
	adds	r0, r0, r3
	ldrb	r0, [r0]
	cmp	r0, #2
	beq	.L08054CA6
	cmp	r0, #2
	bgt	.L08054CA0
	cmp	r0, #1
	beq	.L08054CBE
	b	.L08054CC2
	.word	0x9A9C0000
	.byte	0x0F
	.byte	0x08
.L08054CA0:
	cmp	r0, #3
	beq	.L08054CAC
	b	.L08054CC2
.L08054CA6:
	movs	r1, #5
	mov	r8, r1
	b	.L08054CC2
.L08054CAC:
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	movs	r2, #4
	mov	r8, r2
	cmp	r0, #0x45
	bgt	.L08054CC2
.L08054CBE:
	movs	r0, #3
	mov	r8, r0
.L08054CC2:
	mov	r0, r8
.L08054CC4:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08054AC4, .-func_08054AC4

@ ------------------------------------------------------------
@ func_08054CD0  @ ROM 0x054CD0  (306 bytes, 131 ins)  [Stan: func_08054F40 @ 08054F40]
@   refs: 0x084BEC40, 0x084BEE30, 0x084BEE58, 0x084BEE84, 0x084BFB2C, 0x084BFBCC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08054CD0
	.type func_08054CD0, %function
func_08054CD0:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #4
	adds	r6, r0, #0
	ldr	r1, [pc, #0x124]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r0, [pc, #0x11c]
	mov	sb, r0
	movs	r5, #0x80
	lsls	r5, r5, #4
	adds	r0, r4, #0
	mov	r1, sb
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x10c]
	mov	r8, r1
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x104]
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r0, [pc, #0x100]
	ldr	r2, [pc, #0x100]
	adds	r4, r6, r2
	adds	r1, r4, #0
	bl	func_080D07E4
	movs	r2, #0xa0
	lsls	r2, r2, #3
	adds	r0, r4, #0
	mov	r1, sb
	bl	func_08008E6C
	adds	r0, r4, #0
	mov	r1, r8
	movs	r2, #0xc0
	bl	func_08008E6C
	ldr	r0, [pc, #0xe4]
	adds	r1, r4, #0
	bl	func_080D07E4
	ldr	r0, [pc, #0xe0]
	adds	r1, r4, #0
	bl	func_080D07E4
	ldr	r0, [pc, #0xdc]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	ldr	r0, [pc, #0xd8]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x80
	lsls	r2, r2, #2
	bl	func_08008E6C
	ldr	r0, [pc, #0xcc]
	movs	r3, #0xab
	lsls	r3, r3, #3
	adds	r1, r6, r3
	bl	func_080D07E4
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	movs	r3, #0xf2
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r4, #0
	strh	r2, [r0]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0xa8]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x9c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x90]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x14]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x16]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x18]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1a]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1c]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x06007FE0
	.word	0x0600E000
	.word	0x0600E800
	.word	0x0600F000
	.word	0x084BEC40
	.word	0x00001D5A
	.word	0x084BEE30
	.word	0x084BEE58
	.word	0x084BEE84
	.word	0x084BFB2C
	.word	0x084BFBCC
	.word	0x00001C43
	.word	0x00001D42
	.word	0x00001E41
	.size func_08054CD0, .-func_08054CD0

@ ------------------------------------------------------------
@ func_08054E3C  @ ROM 0x054E3C  (438 bytes, 191 ins)  [Stan: func_080550AC @ 080550AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08054E3C
	.type func_08054E3C, %function
func_08054E3C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	adds	r5, r0, #0
	movs	r4, #0x11
	cmp	r1, #0
	ble	.L08054E66
	ldr	r3, [pc, #0x9c]
	ldr	r2, [pc, #0xa0]
	ldr	r6, [pc, #0xa0]
	adds	r0, r5, r6
.L08054E58:
	strh	r3, [r0]
	strh	r2, [r0, #2]
	subs	r1, #0x19
	subs	r0, #0x40
	subs	r4, #1
	cmp	r1, #0
	bgt	.L08054E58
.L08054E66:
	lsls	r0, r4, #3
	adds	r0, #8
	ldr	r7, [pc, #0x90]
	adds	r1, r5, r7
	strb	r0, [r1]
	lsls	r1, r4, #6
	ldr	r6, [pc, #0x8c]
	adds	r3, r5, r6
	adds	r2, r3, r1
	ldr	r0, [pc, #0x88]
	strh	r0, [r2]
	movs	r0, #0xeb
	lsls	r0, r0, #5
	adds	r2, r5, r0
	adds	r1, r2, r1
	ldr	r0, [pc, #0x80]
	strh	r0, [r1]
	subs	r4, #1
	lsls	r1, r4, #6
	adds	r3, r3, r1
	subs	r0, #3
	strh	r0, [r3]
	adds	r2, r2, r1
	adds	r0, #1
	strh	r0, [r2]
	subs	r4, #1
	cmp	r4, #5
	ble	.L08054EB4
	ldr	r2, [pc, #0x6c]
	ldr	r1, [pc, #0x6c]
	lsls	r0, r4, #6
	adds	r0, r0, r6
	adds	r0, r0, r5
.L08054EA8:
	strh	r2, [r0]
	strh	r1, [r0, #2]
	subs	r0, #0x40
	subs	r4, #1
	cmp	r4, #5
	bgt	.L08054EA8
.L08054EB4:
	adds	r0, r5, #0
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r2, [pc, #0x54]
	adds	r1, r5, r2
	mov	r0, sp
	ldr	r2, [pc, #0x54]
	movs	r3, #0xa0
	lsls	r3, r3, #3
	bl	func_08008F14
	mov	sb, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08054F1C
	cmp	r1, #0
	beq	.L08054EE6
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08054EE6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08054FE2
	.word	0x30460000
	.word	0x30470000
	.word	0x219E0000
	.word	0x22DC0000
	.word	0x1D5E0000
	.word	0x304A0000
	.word	0x304B0000
	.word	0x30440000
	.word	0x30450000
	.word	0x1D5A0000
	.word	0xF0000000
	.byte	0x00
	.byte	0x06
.L08054F1C:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x14]
	ldr	r1, [r6]
	mov	r7, sl
	subs	r0, r7, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x10]
	add	r2, sp, #0x14
	add	r0, sp, #0x10
	cmp	r4, #1
	bhs	.L08054F36
	adds	r0, r2, #0
.L08054F36:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08054F56
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08054F52
	mov	r0, r8
	bl	func_080D3378
.L08054F52:
	ldr	r1, [r6]
	b	.L08054F5A
.L08054F56:
	movs	r0, #0
	mov	r8, r0
.L08054F5A:
	adds	r4, r0, #0
	str	r4, [sp, #0x18]
	adds	r2, r1, #0
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L08054F7E
.L08054F66:
	cmp	r3, #0
	beq	.L08054F76
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08054F76:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08054F66
.L08054F7E:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L08054F9A
	cmp	r4, #0
	beq	.L08054F96
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08054F96:
	adds	r4, #0x10
	b	.L08054FBC
.L08054F9A:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L08054FBA
.L08054FA2:
	cmp	r2, #0
	beq	.L08054FB2
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08054FB2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08054FA2
.L08054FBA:
	adds	r4, r2, #0
.L08054FBC:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08054FCC
.L08054FC6:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08054FC6
.L08054FCC:
	cmp	r1, #0
	beq	.L08054FD6
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08054FD6:
	ldr	r0, [sp, #0x18]
	add	r0, r8
	ldr	r7, [sp, #0x18]
	str	r7, [r6]
	str	r4, [r6, #4]
	str	r0, [r6, #0xc]
.L08054FE2:
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08054E3C, .-func_08054E3C

@ ------------------------------------------------------------
@ func_08054FF4  @ ROM 0x054FF4  (1614 bytes, 723 ins)  [Stan: func_08055264 @ 08055264]
@   refs: 0x080F9BA4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08054FF4
	.type func_08054FF4, %function
func_08054FF4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x64
	adds	r7, r0, #0
	mov	r1, sp
	movs	r0, #0
	str	r0, [sp]
	strh	r0, [r1, #4]
	add	r1, sp, #8
	str	r0, [sp, #8]
	strh	r0, [r1, #4]
	add	r5, sp, #0x10
	str	r0, [sp, #0x10]
	strh	r0, [r5, #4]
	add	r1, sp, #0x18
	str	r0, [sp, #0x18]
	strh	r0, [r1, #4]
	movs	r2, #0x8e
	lsls	r2, r2, #2
	adds	r0, r7, r2
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r4, #0x8f
	lsls	r4, r4, #2
	adds	r0, r7, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x20
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	ldr	r3, [sp, #0x10]
	mov	r8, r3
	movs	r6, #0x8e
	lsls	r6, r6, #3
	adds	r0, r7, r6
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r1, [pc, #0x3ac]
	mov	sb, r1
	adds	r1, r0, r1
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	mov	sl, r4
	cmp	r0, #0
	beq	.L08055080
	mov	r3, sp
	ldrh	r2, [r3, #0x14]
.L08055080:
	mov	r0, r8
	bl	func_08008E6C
	movs	r4, #0x9c
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r5, #0x9d
	lsls	r5, r5, #2
	adds	r4, r7, r5
	lsls	r2, r2, #2
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sl
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sl
	mov	r1, sl
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	mov	r0, sl
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	ldr	r5, [sp, #0x10]
	movs	r6, #0x90
	lsls	r6, r6, #3
	adds	r0, r7, r6
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	mov	r2, sb
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	str	r4, [sp, #0x60]
	cmp	r0, #0
	beq	.L080550E4
	mov	r3, sp
	ldrh	r2, [r3, #0x14]
.L080550E4:
	adds	r0, r5, #0
	bl	func_08008E6C
	movs	r6, #0
	movs	r5, #0
	movs	r4, #0xab
	lsls	r4, r4, #2
	adds	r4, r7, r4
	str	r4, [sp, #0x48]
	adds	r0, r7, #0
	adds	r0, #0x80
	str	r0, [sp, #0x54]
	movs	r1, #0xb9
	lsls	r1, r1, #2
	adds	r1, r7, r1
	str	r1, [sp, #0x4c]
	movs	r2, #0xc7
	lsls	r2, r2, #2
	adds	r2, r7, r2
	str	r2, [sp, #0x50]
	movs	r3, #0xd5
	lsls	r3, r3, #2
	adds	r3, r7, r3
	str	r3, [sp, #0x58]
	movs	r4, #0x9c
	lsls	r4, r4, #2
	adds	r4, r4, r7
	mov	r8, r4
	mov	sb, sl
.L0805511E:
	mov	r0, r8
	adds	r1, r5, #0
	bl	func_0805E5A4
	mov	r0, r8
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x60]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	lsls	r1, r5, #2
	ldr	r4, [pc, #0x2c0]
	adds	r0, r7, r4
	adds	r0, r0, r1
	str	r6, [r0]
	ldr	r4, [sp, #8]
	movs	r1, #0x8f
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, r0, r6
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x2ac]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08055186
	mov	r3, sp
	ldrh	r2, [r3, #0xc]
.L08055186:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r0, [sp, #8]
	movs	r1, #0
	cmp	r0, #0
	beq	.L08055198
	mov	r4, sp
	ldrh	r1, [r4, #0xc]
.L08055198:
	lsrs	r0, r1, #5
	adds	r6, r6, r0
	adds	r5, #1
	cmp	r5, #0x1a
	ble	.L0805511E
	movs	r5, #0xaa
	lsls	r5, r5, #2
	adds	r0, r7, r5
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r6, [sp, #0x48]
	ldr	r0, [r6]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sl
	mov	r1, sl
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	mov	r0, sl
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x10]
	movs	r5, #0x92
	lsls	r5, r5, #3
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r6, [pc, #0x230]
	adds	r1, r0, r6
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080551FA
	mov	r0, sp
	ldrh	r2, [r0, #0x14]
.L080551FA:
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r6, #0
	movs	r5, #0
	mov	sb, sl
	mov	r1, sp
	adds	r1, #8
	str	r1, [sp, #0x40]
	movs	r2, #0x91
	lsls	r2, r2, #3
	adds	r2, r2, r7
	mov	r8, r2
.L08055214:
	mov	r0, sb
	ldr	r1, [sp, #0x54]
	adds	r2, r5, #0
	bl	func_0805E4D4
	mov	r1, sp
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #8]
	mov	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, r0, r6
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x1e4]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805524C
	mov	r3, sp
	ldrh	r2, [r3, #0xc]
.L0805524C:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r0, [sp, #8]
	movs	r1, #0
	cmp	r0, #0
	beq	.L0805525E
	ldr	r4, [sp, #0x40]
	ldrh	r1, [r4, #4]
.L0805525E:
	lsrs	r0, r1, #5
	adds	r6, r6, r0
	adds	r5, #1
	cmp	r5, #2
	ble	.L08055214
	movs	r5, #0xb8
	lsls	r5, r5, #2
	adds	r6, r7, r5
	ldr	r1, [pc, #0x1b8]
	adds	r0, r6, #0
	bl	func_0805E5A4
	ldr	r1, [r6]
	ldr	r3, [r1]
	ldrh	r2, [r6, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x4c]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r4, sl
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r5}
	stm	r1!, {r2, r5}
	mov	r3, sp
	adds	r3, #0x10
	str	r3, [sp, #0x44]
	ldr	r5, [sp, #0x10]
	movs	r1, #0x96
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x158]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080552D0
	ldr	r3, [sp, #0x44]
	ldrh	r2, [r3, #4]
.L080552D0:
	adds	r0, r5, #0
	bl	func_08008E6C
	add	r5, sp, #8
	mov	sb, r5
	ldr	r0, [sp, #8]
	mov	r8, r0
	movs	r1, #0x95
	lsls	r1, r1, #3
	adds	r5, r7, r1
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x134]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080552FE
	mov	r3, sb
	ldrh	r2, [r3, #4]
.L080552FE:
	mov	r0, r8
	bl	func_08008E6C
	ldr	r1, [pc, #0x124]
	adds	r0, r6, #0
	bl	func_0805E5A4
	ldr	r1, [r6]
	ldr	r3, [r1]
	ldrh	r2, [r6, #0xc]
	lsls	r2, r2, #2
	ldr	r6, [sp, #0x4c]
	ldr	r0, [r6]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r6, [sp, #8]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r5, [pc, #0xe4]
	adds	r1, r0, r5
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805535A
	mov	r0, sb
	ldrh	r2, [r0, #4]
.L0805535A:
	adds	r0, r6, #0
	bl	func_08008E6C
	movs	r1, #0xc6
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r5, [sp, #0x50]
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	ldr	r5, [sp, #0x10]
	movs	r6, #0x98
	lsls	r6, r6, #3
	adds	r0, r7, r6
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x70]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080553B8
	ldr	r3, [sp, #0x44]
	ldrh	r2, [r3, #4]
.L080553B8:
	adds	r0, r5, #0
	bl	func_08008E6C
	movs	r5, #0xd3
	lsls	r5, r5, #2
	adds	r0, r7, r5
	movs	r6, #0
	strb	r6, [r0]
	movs	r1, #0xd4
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r5, [sp, #0x58]
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r4, r5}
	stm	r1!, {r4, r5}
	ldr	r4, [sp, #0x10]
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #8]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	b	.L08055434
	.word	0x05000200
	.word	0x00002334
	.word	0x06010000
	.word	0x0000091A
	.word	0x0000091B
	.word	0x06010040
.L08055434:
	beq	.L0805543A
	ldr	r3, [sp, #0x44]
	ldrh	r2, [r3, #4]
.L0805543A:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0xf0]
	adds	r0, r7, r4
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L0805544C
	b	.L08055578
.L0805544C:
	movs	r5, #0
	mov	sb, r5
	movs	r6, #0xf1
	lsls	r6, r6, #2
	adds	r6, r7, r6
	str	r6, [sp, #0x5c]
	movs	r0, #0xf0
	lsls	r0, r0, #2
	adds	r0, r0, r7
	mov	r8, r0
	movs	r1, #0xa0
	lsls	r1, r1, #3
	adds	r5, r7, r1
	movs	r2, #0xa1
	lsls	r2, r2, #3
	adds	r6, r7, r2
.L0805546C:
	ldr	r1, [r5, #0xc]
	adds	r0, r6, #0
	bl	func_080073E8
	adds	r0, r6, #0
	bl	func_08007374
	str	r0, [r5, #0xc]
	ldr	r1, [pc, #0xb8]
	mov	r3, sb
	lsls	r0, r3, #1
	adds	r0, r0, r1
	ldrh	r1, [r0]
	mov	r0, r8
	bl	func_0805E5A4
	mov	r4, r8
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x5c]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sl
	mov	r1, sl
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	mov	r0, sl
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #0x10]
	ldr	r1, [r5, #0xc]
	adds	r0, r6, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x6c]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080554DC
	mov	r3, sp
	ldrh	r2, [r3, #0x14]
.L080554DC:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [sp, #8]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x50]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080554FE
	mov	r3, sp
	ldrh	r2, [r3, #0xc]
.L080554FE:
	adds	r0, r4, #0
	bl	func_08008E6C
	adds	r5, #0x10
	adds	r6, #0x10
	movs	r4, #1
	add	sb, r4
	mov	r0, sb
	cmp	r0, #2
	ble	.L0805546C
	movs	r6, #0x28
	movs	r5, #0
	mov	r8, r4
	ldr	r1, [pc, #0x28]
	adds	r4, r7, r1
.L0805551C:
	adds	r0, r5, #0
	mov	r2, r8
	ands	r0, r2
	cmp	r0, #0
	beq	.L08055548
	bl	func_080D099C
	asrs	r0, r0, #8
	mov	r3, r8
	ands	r0, r3
	adds	r0, #1
	b	.L08055554
	.word	0x00002324
	.word	0x080F9BA4
	.word	0x05000200
	.word	0x06010000
	.word	0x000022E0
.L08055548:
	bl	func_080D099C
	asrs	r0, r0, #8
	movs	r1, #3
	ands	r0, r1
	adds	r0, #4
.L08055554:
	lsls	r1, r0, #1
	adds	r1, r1, r0
	lsls	r1, r1, #3
	lsls	r0, r6, #0x10
	asrs	r0, r0, #0x10
	adds	r0, r0, r1
	strh	r0, [r4]
	ldrh	r6, [r4]
	adds	r0, r5, #0
	movs	r1, #3
	bl	func_080D0688
	strh	r0, [r4, #2]
	adds	r4, #4
	adds	r5, #1
	cmp	r5, #0xf
	ble	.L0805551C
	b	.L08055632
.L08055578:
	movs	r5, #0x9d
	lsls	r5, r5, #3
	adds	r4, r7, r5
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r1, #0xfe
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	subs	r5, #0xec
	adds	r0, r7, r5
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sl
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sl
	mov	r1, sl
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	mov	r0, sl
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r5, [sp, #0x10]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r4, [pc, #0x6c]
	adds	r1, r0, r4
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080555E4
	mov	r0, sp
	ldrh	r2, [r0, #0x14]
.L080555E4:
	adds	r0, r5, #0
	bl	func_08008E6C
	ldr	r4, [sp, #8]
	movs	r1, #0x9c
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x4c]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805560A
	mov	r3, sp
	ldrh	r2, [r3, #0xc]
.L0805560A:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0x38]
	adds	r0, r7, r4
	strb	r6, [r0]
	movs	r5, #0x9f
	lsls	r5, r5, #3
	adds	r4, r7, r5
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20]
	adds	r0, r7, r1
	strb	r6, [r0]
.L08055632:
	add	sp, #0x64
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x05000200
	.word	0x06010000
	.word	0x0000042C
	.word	0x00000464
	.size func_08054FF4, .-func_08054FF4

@ ------------------------------------------------------------
@ func_08055654  @ ROM 0x055654  (2942 bytes, 1375 ins)  [Stan: func_080558C4 @ 080558C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08055654
	.type func_08055654, %function
func_08055654:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x128
	adds	r6, r0, #0
	add	r1, sp, #4
	movs	r2, #0
	movs	r0, #0
	strh	r0, [r1]
	strh	r0, [r1, #2]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	str	r0, [sp, #0x10]
	strb	r2, [r1, #0x10]
	strb	r2, [r1, #0x11]
	str	r0, [sp, #0x18]
	strb	r2, [r1, #0x18]
	add	r4, sp, #0x20
	str	r0, [sp, #0x20]
	strh	r0, [r4, #4]
	add	r3, sp, #0x28
	str	r0, [sp, #0x28]
	strh	r0, [r3, #4]
	add	r2, sp, #0x30
	str	r0, [sp, #0x30]
	strh	r0, [r2, #4]
	add	r1, sp, #0x38
	str	r0, [sp, #0x38]
	strh	r0, [r1, #4]
	ldr	r1, [pc, #0x84]
	adds	r0, r6, r1
	ldrb	r1, [r0]
	movs	r0, #3
	ands	r0, r1
	add	r2, sp, #0x40
	mov	sb, r2
	cmp	r0, #3
	beq	.L080556A8
	b	.L08055962
.L080556A8:
	adds	r1, r6, #0
	adds	r1, #0xe0
	mov	r0, sb
	movs	r2, #0
	bl	func_0805E4D4
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r4, r5}
	stm	r1!, {r4, r5}
	adds	r0, r6, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x28]
	movs	r7, #0x93
	lsls	r7, r7, #3
	adds	r0, r6, r7
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080556E8
	mov	r0, sp
	ldrh	r3, [r0, #0x2c]
.L080556E8:
	str	r4, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x30]
	adds	r2, r2, r1
	mov	r0, sb
	adds	r1, r5, #0
	bl	func_08008F14
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L08055724
	cmp	r1, #0
	beq	.L08055710
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055710:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080557EC
	.word	0x23210000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L08055724:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x64]
	ldr	r7, [sp, #0x120]
	ldr	r0, [r7]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x60]
	add	r1, sp, #0x64
	add	r0, sp, #0x60
	cmp	r4, #1
	bhs	.L0805573E
	adds	r0, r1, #0
.L0805573E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0805575C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08055760
	mov	r0, sl
	bl	func_080D3378
	b	.L08055760
.L0805575C:
	movs	r0, #0
	mov	sl, r0
.L08055760:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08055786
.L0805576E:
	cmp	r3, #0
	beq	.L0805577E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805577E:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0805576E
.L08055786:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x64]
	cmp	r0, #1
	bne	.L080557A2
	cmp	r5, #0
	beq	.L0805579E
	adds	r0, r5, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805579E:
	adds	r5, #0x10
	b	.L080557C4
.L080557A2:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080557C2
.L080557AA:
	cmp	r2, #0
	beq	.L080557BA
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080557BA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080557AA
.L080557C2:
	adds	r5, r2, #0
.L080557C4:
	ldr	r7, [sp, #0x120]
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080557D6
.L080557D0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080557D0
.L080557D6:
	cmp	r0, #0
	beq	.L080557DE
	bl	func_080CFAE4
.L080557DE:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080557EC:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x30]
	movs	r3, #0x94
	lsls	r3, r3, #3
	adds	r0, r6, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0x30]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08055810
	mov	r7, sp
	ldrh	r3, [r7, #0x34]
.L08055810:
	str	r4, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x30]
	adds	r2, r2, r0
	add	r0, sp, #0x40
	adds	r1, r5, #0
	bl	func_08008F14
	mov	r1, sb
	str	r1, [sp, #0xe8]
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L0805584C
	cmp	r1, #0
	beq	.L0805583C
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805583C:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08055914
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L0805584C:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x6c]
	ldr	r7, [sp, #0x120]
	ldr	r0, [r7]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x68]
	add	r1, sp, #0x6c
	add	r0, sp, #0x68
	cmp	r4, #1
	bhs	.L08055866
	adds	r0, r1, #0
.L08055866:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08055884
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08055888
	mov	r0, sl
	bl	func_080D3378
	b	.L08055888
.L08055884:
	movs	r0, #0
	mov	sl, r0
.L08055888:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L080558AE
.L08055896:
	cmp	r3, #0
	beq	.L080558A6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080558A6:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08055896
.L080558AE:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x6c]
	cmp	r0, #1
	bne	.L080558CA
	cmp	r5, #0
	beq	.L080558C6
	adds	r0, r5, #0
	ldr	r1, [sp, #0xe8]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080558C6:
	adds	r5, #0x10
	b	.L080558EC
.L080558CA:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080558EA
.L080558D2:
	cmp	r2, #0
	beq	.L080558E2
	adds	r0, r2, #0
	ldr	r1, [sp, #0xe8]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080558E2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080558D2
.L080558EA:
	adds	r5, r2, #0
.L080558EC:
	ldr	r7, [sp, #0x120]
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080558FE
.L080558F8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080558F8
.L080558FE:
	cmp	r0, #0
	beq	.L08055906
	bl	func_080CFAE4
.L08055906:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08055914:
	add	r0, sp, #4
	movs	r1, #0x40
	strh	r1, [r0]
	strh	r1, [r0, #2]
	movs	r3, #0x94
	lsls	r3, r3, #3
	adds	r0, r6, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	movs	r4, #0x93
	lsls	r4, r4, #3
	adds	r0, r6, r4
	ldr	r1, [r0, #4]
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r0, #1
	strb	r0, [r1, #0x18]
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805595A
	mov	r5, sp
	ldrh	r2, [r5, #0x24]
.L0805595A:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
.L08055962:
	ldr	r7, [pc, #0x38]
	adds	r0, r6, r7
	ldr	r4, [r0]
	movs	r0, #0xab
	lsls	r0, r0, #2
	adds	r0, r6, r0
	str	r0, [sp, #0x114]
	movs	r1, #0xb9
	lsls	r1, r1, #2
	adds	r1, r6, r1
	str	r1, [sp, #0x118]
	movs	r2, #0x8f
	lsls	r2, r2, #2
	adds	r2, r6, r2
	str	r2, [sp, #0x110]
	cmp	r4, #0
	bne	.L08055988
	bl	func_080561D2
.L08055988:
	cmp	r4, #2
	bne	.L0805598E
	b	.L08055C40
.L0805598E:
	cmp	r4, #2
	bgt	.L080559A0
	cmp	r4, #1
	beq	.L080559A8
	bl	.L08056184
	movs	r0, r0
	.word	0x0000225C
.L080559A0:
	cmp	r4, #3
	bne	.L080559A6
	b	.L08055EE4
.L080559A6:
	b	.L08056184
.L080559A8:
	adds	r1, r6, #0
	adds	r1, #0xb0
	mov	r0, sb
	movs	r2, #0
	bl	func_0805E4D4
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r3, r5, r7}
	stm	r1!, {r3, r5, r7}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	ldr	r3, [pc, #0x60]
	adds	r0, r6, r3
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080559D0
	b	.L08056184
.L080559D0:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x28]
	mov	r8, r7
	movs	r1, #0x93
	lsls	r1, r1, #3
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080559F6
	mov	r7, sp
	ldrh	r3, [r7, #0x2c]
.L080559F6:
	str	r5, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x30]
	adds	r2, r2, r0
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08055A30
	cmp	r1, #0
	beq	.L08055A1E
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055A1E:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08055B0E
	.word	0x00002260
	.word	0x06010000
.L08055A30:
	mov	r8, r1
	str	r4, [sp, #0x74]
	ldr	r7, [sp, #0x120]
	ldr	r0, [r7]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x70]
	add	r1, sp, #0x74
	add	r0, sp, #0x70
	cmp	r4, #1
	bhs	.L08055A48
	adds	r0, r1, #0
.L08055A48:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08055A66
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08055A6A
	mov	r0, sl
	bl	func_080D3378
	b	.L08055A6A
.L08055A66:
	movs	r0, #0
	mov	sl, r0
.L08055A6A:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0]
	adds	r3, r5, #0
	movs	r1, #0xab
	lsls	r1, r1, #2
	adds	r1, r6, r1
	str	r1, [sp, #0x114]
	movs	r4, #0xb9
	lsls	r4, r4, #2
	adds	r4, r6, r4
	str	r4, [sp, #0x118]
	movs	r5, #0x8f
	lsls	r5, r5, #2
	adds	r5, r6, r5
	str	r5, [sp, #0x110]
	cmp	r2, r8
	beq	.L08055AA8
.L08055A90:
	cmp	r3, #0
	beq	.L08055AA0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055AA0:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08055A90
.L08055AA8:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x74]
	cmp	r0, #1
	bne	.L08055AC4
	cmp	r5, #0
	beq	.L08055AC0
	adds	r0, r5, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055AC0:
	adds	r5, #0x10
	b	.L08055AE6
.L08055AC4:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08055AE4
.L08055ACC:
	cmp	r2, #0
	beq	.L08055ADC
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055ADC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08055ACC
.L08055AE4:
	adds	r5, r2, #0
.L08055AE6:
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08055AF8
.L08055AF2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08055AF2
.L08055AF8:
	cmp	r0, #0
	beq	.L08055B00
	bl	func_080CFAE4
.L08055B00:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08055B0E:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x30]
	movs	r3, #0x94
	lsls	r3, r3, #3
	adds	r0, r6, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0x30]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08055B32
	mov	r7, sp
	ldrh	r3, [r7, #0x34]
.L08055B32:
	str	r4, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x30]
	adds	r2, r2, r0
	add	r0, sp, #0x40
	adds	r1, r5, #0
	bl	func_08008F14
	mov	r1, sb
	str	r1, [sp, #0xec]
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L08055B6C
	cmp	r1, #0
	beq	.L08055B5E
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055B5E:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08055C34
	.word	0x05000200
.L08055B6C:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x7c]
	ldr	r7, [sp, #0x120]
	ldr	r0, [r7]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x78]
	add	r1, sp, #0x7c
	add	r0, sp, #0x78
	cmp	r4, #1
	bhs	.L08055B86
	adds	r0, r1, #0
.L08055B86:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08055BA4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08055BA8
	mov	r0, sl
	bl	func_080D3378
	b	.L08055BA8
.L08055BA4:
	movs	r0, #0
	mov	sl, r0
.L08055BA8:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08055BCE
.L08055BB6:
	cmp	r3, #0
	beq	.L08055BC6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055BC6:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08055BB6
.L08055BCE:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x7c]
	cmp	r0, #1
	bne	.L08055BEA
	cmp	r5, #0
	beq	.L08055BE6
	adds	r0, r5, #0
	ldr	r1, [sp, #0xec]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055BE6:
	adds	r5, #0x10
	b	.L08055C0C
.L08055BEA:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08055C0A
.L08055BF2:
	cmp	r2, #0
	beq	.L08055C02
	adds	r0, r2, #0
	ldr	r1, [sp, #0xec]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055C02:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08055BF2
.L08055C0A:
	adds	r5, r2, #0
.L08055C0C:
	ldr	r7, [sp, #0x120]
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08055C1E
.L08055C18:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08055C18
.L08055C1E:
	cmp	r0, #0
	beq	.L08055C26
	bl	func_080CFAE4
.L08055C26:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08055C34:
	ldr	r3, [pc, #4]
	adds	r1, r6, r3
	movs	r0, #1
	b	.L08056182
	.word	0x00002260
.L08055C40:
	movs	r4, #0x88
	lsls	r4, r4, #1
	adds	r1, r6, r4
	mov	r0, sb
	movs	r2, #0
	bl	func_0805E4D4
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	ldr	r3, [pc, #0x60]
	adds	r0, r6, r3
	ldr	r0, [r0]
	cmp	r0, #2
	bne	.L08055C6A
	b	.L08056184
.L08055C6A:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x28]
	movs	r7, #0x93
	lsls	r7, r7, #3
	adds	r0, r6, r7
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08055C8E
	mov	r0, sp
	ldrh	r3, [r0, #0x2c]
.L08055C8E:
	str	r4, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x30]
	adds	r2, r2, r1
	mov	r0, sb
	adds	r1, r5, #0
	bl	func_08008F14
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L08055CC8
	cmp	r1, #0
	beq	.L08055CB6
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055CB6:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08055DAC
	.word	0x00002260
	.word	0x06010000
.L08055CC8:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x84
	str	r0, [r1]
	ldr	r7, [sp, #0x120]
	ldr	r0, [r7]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x80]
	ldr	r0, [r1]
	add	r2, sp, #0x80
	cmp	r4, r0
	bhs	.L08055CE6
	adds	r2, r1, #0
.L08055CE6:
	ldr	r0, [r2]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08055D04
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08055D08
	mov	r0, sl
	bl	func_080D3378
	b	.L08055D08
.L08055D04:
	movs	r0, #0
	mov	sl, r0
.L08055D08:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r3, [sp, #0x120]
	ldr	r2, [r3]
	adds	r3, r5, #0
	movs	r4, #0xab
	lsls	r4, r4, #2
	adds	r4, r6, r4
	str	r4, [sp, #0x114]
	movs	r5, #0xb9
	lsls	r5, r5, #2
	adds	r5, r6, r5
	str	r5, [sp, #0x118]
	movs	r7, #0x8f
	lsls	r7, r7, #2
	adds	r7, r6, r7
	str	r7, [sp, #0x110]
	cmp	r2, r8
	beq	.L08055D46
.L08055D2E:
	cmp	r3, #0
	beq	.L08055D3E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055D3E:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08055D2E
.L08055D46:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x84]
	cmp	r1, #1
	bne	.L08055D62
	cmp	r5, #0
	beq	.L08055D5E
	adds	r0, r5, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055D5E:
	adds	r5, #0x10
	b	.L08055D84
.L08055D62:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08055D82
.L08055D6A:
	cmp	r2, #0
	beq	.L08055D7A
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055D7A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08055D6A
.L08055D82:
	adds	r5, r2, #0
.L08055D84:
	ldr	r7, [sp, #0x120]
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08055D96
.L08055D90:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08055D90
.L08055D96:
	cmp	r0, #0
	beq	.L08055D9E
	bl	func_080CFAE4
.L08055D9E:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08055DAC:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x30]
	movs	r3, #0x94
	lsls	r3, r3, #3
	adds	r0, r6, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0x30]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08055DD0
	mov	r7, sp
	ldrh	r3, [r7, #0x34]
.L08055DD0:
	str	r4, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x30]
	adds	r2, r2, r0
	add	r0, sp, #0x40
	adds	r1, r5, #0
	bl	func_08008F14
	mov	r1, sb
	str	r1, [sp, #0xf0]
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L08055E0C
	cmp	r1, #0
	beq	.L08055DFC
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055DFC:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08055ED8
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L08055E0C:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x8c
	str	r0, [r1]
	ldr	r7, [sp, #0x120]
	ldr	r0, [r7]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x88
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08055E2A
	adds	r0, r1, #0
.L08055E2A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08055E48
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08055E4C
	mov	r0, sl
	bl	func_080D3378
	b	.L08055E4C
.L08055E48:
	movs	r0, #0
	mov	sl, r0
.L08055E4C:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r3, [sp, #0x120]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08055E72
.L08055E5A:
	cmp	r3, #0
	beq	.L08055E6A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055E6A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08055E5A
.L08055E72:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x8c]
	cmp	r1, #1
	bne	.L08055E8E
	cmp	r5, #0
	beq	.L08055E8A
	adds	r0, r5, #0
	ldr	r1, [sp, #0xf0]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055E8A:
	adds	r5, #0x10
	b	.L08055EB0
.L08055E8E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08055EAE
.L08055E96:
	cmp	r2, #0
	beq	.L08055EA6
	adds	r0, r2, #0
	ldr	r1, [sp, #0xf0]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055EA6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08055E96
.L08055EAE:
	adds	r5, r2, #0
.L08055EB0:
	ldr	r7, [sp, #0x120]
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08055EC2
.L08055EBC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08055EBC
.L08055EC2:
	cmp	r0, #0
	beq	.L08055ECA
	bl	func_080CFAE4
.L08055ECA:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08055ED8:
	ldr	r3, [pc, #4]
	adds	r1, r6, r3
	movs	r0, #2
	b	.L08056182
	.word	0x00002260
.L08055EE4:
	movs	r4, #0xb8
	lsls	r4, r4, #1
	adds	r1, r6, r4
	mov	r0, sb
	movs	r2, #0
	bl	func_0805E4D4
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	ldr	r3, [pc, #0x60]
	adds	r0, r6, r3
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L08055F0E
	b	.L08056184
.L08055F0E:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x28]
	movs	r7, #0x93
	lsls	r7, r7, #3
	adds	r0, r6, r7
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08055F32
	mov	r0, sp
	ldrh	r3, [r0, #0x2c]
.L08055F32:
	str	r4, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x30]
	adds	r2, r2, r1
	mov	r0, sb
	adds	r1, r5, #0
	bl	func_08008F14
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L08055F6C
	cmp	r1, #0
	beq	.L08055F5A
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055F5A:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08056050
	.word	0x00002260
	.word	0x06010000
.L08055F6C:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x94
	str	r0, [r1]
	ldr	r7, [sp, #0x120]
	ldr	r0, [r7]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x90
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08055F8A
	adds	r0, r1, #0
.L08055F8A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08055FA8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08055FAC
	mov	r0, sl
	bl	func_080D3378
	b	.L08055FAC
.L08055FA8:
	movs	r0, #0
	mov	sl, r0
.L08055FAC:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r3, [sp, #0x120]
	ldr	r2, [r3]
	adds	r3, r5, #0
	movs	r4, #0xab
	lsls	r4, r4, #2
	adds	r4, r6, r4
	str	r4, [sp, #0x114]
	movs	r5, #0xb9
	lsls	r5, r5, #2
	adds	r5, r6, r5
	str	r5, [sp, #0x118]
	movs	r7, #0x8f
	lsls	r7, r7, #2
	adds	r7, r6, r7
	str	r7, [sp, #0x110]
	cmp	r2, r8
	beq	.L08055FEA
.L08055FD2:
	cmp	r3, #0
	beq	.L08055FE2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08055FE2:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08055FD2
.L08055FEA:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x94]
	cmp	r1, #1
	bne	.L08056006
	cmp	r5, #0
	beq	.L08056002
	adds	r0, r5, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056002:
	adds	r5, #0x10
	b	.L08056028
.L08056006:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08056026
.L0805600E:
	cmp	r2, #0
	beq	.L0805601E
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805601E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0805600E
.L08056026:
	adds	r5, r2, #0
.L08056028:
	ldr	r7, [sp, #0x120]
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0805603A
.L08056034:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08056034
.L0805603A:
	cmp	r0, #0
	beq	.L08056042
	bl	func_080CFAE4
.L08056042:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08056050:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x30]
	movs	r3, #0x94
	lsls	r3, r3, #3
	adds	r0, r6, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0x30]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08056074
	mov	r7, sp
	ldrh	r3, [r7, #0x34]
.L08056074:
	str	r4, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x30]
	adds	r2, r2, r0
	add	r0, sp, #0x40
	adds	r1, r5, #0
	bl	func_08008F14
	mov	r1, sb
	str	r1, [sp, #0xf4]
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L080560B0
	cmp	r1, #0
	beq	.L080560A0
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080560A0:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0805617C
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L080560B0:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0x9c
	str	r0, [r1]
	ldr	r7, [sp, #0x120]
	ldr	r0, [r7]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x98
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080560CE
	adds	r0, r1, #0
.L080560CE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080560EC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080560F0
	mov	r0, sl
	bl	func_080D3378
	b	.L080560F0
.L080560EC:
	movs	r0, #0
	mov	sl, r0
.L080560F0:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r3, [sp, #0x120]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08056116
.L080560FE:
	cmp	r3, #0
	beq	.L0805610E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805610E:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080560FE
.L08056116:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x9c]
	cmp	r1, #1
	bne	.L08056132
	cmp	r5, #0
	beq	.L0805612E
	adds	r0, r5, #0
	ldr	r1, [sp, #0xf4]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805612E:
	adds	r5, #0x10
	b	.L08056154
.L08056132:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08056152
.L0805613A:
	cmp	r2, #0
	beq	.L0805614A
	adds	r0, r2, #0
	ldr	r1, [sp, #0xf4]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805614A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0805613A
.L08056152:
	adds	r5, r2, #0
.L08056154:
	ldr	r7, [sp, #0x120]
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08056166
.L08056160:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08056160
.L08056166:
	cmp	r0, #0
	beq	.L0805616E
	bl	func_080CFAE4
.L0805616E:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L0805617C:
	ldr	r3, [pc, #0x3b8]
	adds	r1, r6, r3
	movs	r0, #3
.L08056182:
	str	r0, [r1]
.L08056184:
	add	r0, sp, #4
	movs	r1, #0x40
	strh	r1, [r0]
	strh	r1, [r0, #2]
	movs	r4, #0x94
	lsls	r4, r4, #3
	adds	r0, r6, r4
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	movs	r5, #0x93
	lsls	r5, r5, #3
	adds	r0, r6, r5
	ldr	r1, [r0, #4]
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r0, #1
	strb	r0, [r1, #0x18]
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080561CA
	mov	r7, sp
	ldrh	r2, [r7, #0x24]
.L080561CA:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
	.size func_08055654, .-func_08055654

@ ------------------------------------------------------------
@ func_080561D2  @ ROM 0x0561D2  (5470 bytes, 2510 ins)  [Stan: sub_08056442 @ 08056442]
@   refs: 0x080F9BA4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080561D2
	.type func_080561D2, %function
func_080561D2:
	adds	r0, r6, #0
	bl	func_08057914
	movs	r0, #0xb6
	lsls	r0, r0, #2
	adds	r4, r6, r0
	movs	r1, #0xaa
	lsls	r1, r1, #2
	adds	r5, r6, r1
	adds	r0, r5, #0
	bl	func_0805E634
	str	r0, [r4]
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x114]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r4, r7}
	stm	r1!, {r2, r4, r7}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	add	r1, sp, #4
	movs	r7, #0xaf
	lsls	r7, r7, #2
	adds	r0, r6, r7
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r1, sp, #4
	movs	r0, #0x18
	strh	r0, [r1]
	ldr	r4, [pc, #0x300]
	adds	r0, r6, r4
	ldrh	r0, [r0]
	strh	r0, [r1, #2]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r7, #0x92
	lsls	r7, r7, #3
	adds	r0, r6, r7
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	movs	r1, #0x91
	lsls	r1, r1, #3
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r3, [sp, #0x114]
	ldr	r1, [r3]
	adds	r1, r1, r2
	ldrh	r1, [r1]
	add	r2, sp, #4
	lsls	r1, r1, #1
	adds	r0, r0, r1
	strh	r0, [r2, #6]
	adds	r1, r2, #0
	movs	r0, #1
	strb	r0, [r1, #0x18]
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08056290
	mov	r4, sp
	ldrh	r2, [r4, #0x24]
.L08056290:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
	ldr	r5, [pc, #0x2a4]
	adds	r0, r6, r5
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L080562A4
	b	.L08056438
.L080562A4:
	movs	r7, #0xf1
	lsls	r7, r7, #2
	adds	r7, r6, r7
	str	r7, [sp, #0x11c]
	movs	r0, #0xf0
	lsls	r0, r0, #2
	adds	r0, r6, r0
	str	r0, [sp, #0xfc]
	mov	r8, sb
	add	r5, sp, #4
	ldr	r1, [pc, #0x288]
	adds	r7, r6, r1
	ldr	r2, [pc, #0x288]
	adds	r2, r6, r2
	str	r2, [sp, #0x100]
	movs	r3, #0xf
	str	r3, [sp, #0xf8]
.L080562C6:
	ldr	r1, [pc, #0x284]
	ldrh	r0, [r7, #2]
	lsls	r0, r0, #1
	adds	r0, r0, r1
	ldrh	r1, [r0]
	ldr	r0, [sp, #0xfc]
	bl	func_0805E5A4
	ldr	r4, [sp, #0xfc]
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x11c]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, r8
	mov	r1, r8
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, r8
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	r1, sp, #4
	movs	r4, #0xf5
	lsls	r4, r4, #2
	adds	r0, r6, r4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	ldrh	r0, [r7]
	ldr	r2, [sp, #0x100]
	ldrh	r1, [r2]
	subs	r0, r0, r1
	strh	r0, [r5]
	adds	r0, #0x18
	lsls	r0, r0, #0x10
	movs	r1, #0x88
	lsls	r1, r1, #0x11
	cmp	r0, r1
	bhi	.L0805642A
	movs	r3, #0x90
	strh	r3, [r5, #2]
	movs	r4, #2
	strh	r4, [r5, #8]
	ldrh	r0, [r7, #2]
	lsls	r0, r0, #4
	adds	r0, r0, r6
	movs	r1, #0xa0
	lsls	r1, r1, #3
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	strh	r0, [r5, #6]
	ldrh	r0, [r7, #2]
	lsls	r0, r0, #4
	adds	r0, r0, r6
	movs	r2, #0xa1
	lsls	r2, r2, #3
	adds	r0, r0, r2
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r5, #4]
	movs	r3, #1
	mov	sl, r3
	mov	r4, sl
	strb	r4, [r5, #0x18]
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08056382
	mov	r0, sp
	ldrh	r2, [r0, #0x24]
.L08056382:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
	movs	r1, #0xb8
	lsls	r1, r1, #2
	adds	r4, r6, r1
	adds	r0, r4, #0
	ldr	r1, [pc, #0x1bc]
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x118]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, r8
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, r8
	mov	r1, r8
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, r8
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	r1, sp, #4
	movs	r4, #0xbd
	lsls	r4, r4, #2
	adds	r0, r6, r4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	ldrh	r0, [r7]
	ldr	r2, [sp, #0x100]
	ldrh	r1, [r2]
	subs	r0, r0, r1
	strh	r0, [r5]
	movs	r3, #0x90
	strh	r3, [r5, #2]
	movs	r4, #2
	strh	r4, [r5, #8]
	movs	r1, #0x95
	lsls	r1, r1, #3
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, #2
	strh	r0, [r5, #6]
	movs	r2, #0x96
	lsls	r2, r2, #3
	adds	r0, r6, r2
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r5, #4]
	mov	r3, sl
	strb	r3, [r5, #0x18]
	adds	r0, r6, #0
	bl	func_08008928
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	cmp	r1, #0
	beq	.L08056424
	mov	r4, sp
	ldrh	r2, [r4, #0x24]
.L08056424:
	add	r3, sp, #4
	bl	func_0805E6E0
.L0805642A:
	adds	r7, #4
	ldr	r0, [sp, #0xf8]
	subs	r0, #1
	str	r0, [sp, #0xf8]
	cmp	r0, #0
	blt	.L08056438
	b	.L080562C6
.L08056438:
	ldr	r1, [pc, #0x10c]
	adds	r4, r6, r1
	ldrh	r0, [r4]
	cmp	r0, #0xff
	bls	.L08056444
	b	.L080568AA
.L08056444:
	movs	r2, #0x80
	lsls	r2, r2, #2
	adds	r0, r6, r2
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r5, #0x81
	lsls	r5, r5, #2
	adds	r0, r6, r5
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	add	r1, sp, #4
	movs	r7, #0x85
	lsls	r7, r7, #2
	adds	r0, r6, r7
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r2, sp, #4
	ldrh	r1, [r4]
	movs	r0, #0x40
	subs	r0, r0, r1
	strh	r0, [r2]
	adds	r1, r2, #0
	movs	r0, #0x50
	strh	r0, [r1, #2]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r5, #0xa8
	lsls	r5, r5, #3
	adds	r4, r6, r5
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	movs	r7, #0xa9
	lsls	r7, r7, #3
	adds	r0, r6, r7
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	adds	r0, r1, #0
	movs	r1, #1
	mov	sl, r1
	mov	r2, sl
	strb	r2, [r0, #0x18]
	movs	r3, #0x8c
	lsls	r3, r3, #2
	adds	r0, r6, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080564E4
	b	.L0805688C
.L080564E4:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x28]
	mov	r8, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08056506
	mov	r0, sp
	ldrh	r3, [r0, #0x2c]
.L08056506:
	str	r5, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x48]
	adds	r2, r2, r1
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08056558
	cmp	r1, #0
	beq	.L0805652E
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805652E:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08056624
	.word	0x00002260
	.word	0x000022D8
	.word	0x00002324
	.word	0x000022E0
	.word	0x00002330
	.word	0x080F9BA4
	.word	0x0000091B
	.word	0x06010000
.L08056558:
	mov	r8, r1
	add	r1, sp, #0xa4
	mov	r7, sl
	str	r7, [r1]
	ldr	r2, [sp, #0x120]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08056576
	adds	r0, r1, #0
.L08056576:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08056594
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08056598
	mov	r0, sl
	bl	func_080D3378
	b	.L08056598
.L08056594:
	movs	r0, #0
	mov	sl, r0
.L08056598:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r4, [sp, #0x120]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L080565BE
.L080565A6:
	cmp	r3, #0
	beq	.L080565B6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080565B6:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080565A6
.L080565BE:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xa4]
	cmp	r1, #1
	bne	.L080565DA
	cmp	r5, #0
	beq	.L080565D6
	adds	r0, r5, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080565D6:
	adds	r5, #0x10
	b	.L080565FC
.L080565DA:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080565FA
.L080565E2:
	cmp	r2, #0
	beq	.L080565F2
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080565F2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080565E2
.L080565FA:
	adds	r5, r2, #0
.L080565FC:
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0805660E
.L08056608:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08056608
.L0805660E:
	cmp	r0, #0
	beq	.L08056616
	bl	func_080CFAE4
.L08056616:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08056624:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x30]
	movs	r3, #0xa9
	lsls	r3, r3, #3
	adds	r0, r6, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0x30]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08056648
	mov	r7, sp
	ldrh	r3, [r7, #0x34]
.L08056648:
	lsrs	r3, r3, #1
	str	r4, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x30]
	adds	r2, r2, r0
	add	r0, sp, #0x40
	adds	r1, r5, #0
	bl	func_08008F14
	mov	r1, sb
	str	r1, [sp, #0x104]
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L08056684
	cmp	r1, #0
	beq	.L08056676
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056676:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08056750
	.word	0x05000200
.L08056684:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0xac
	str	r0, [r1]
	ldr	r7, [sp, #0x120]
	ldr	r0, [r7]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080566A2
	adds	r0, r1, #0
.L080566A2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080566C0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080566C4
	mov	r0, sl
	bl	func_080D3378
	b	.L080566C4
.L080566C0:
	movs	r0, #0
	mov	sl, r0
.L080566C4:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r3, [sp, #0x120]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L080566EA
.L080566D2:
	cmp	r3, #0
	beq	.L080566E2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080566E2:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080566D2
.L080566EA:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xac]
	cmp	r1, #1
	bne	.L08056706
	cmp	r5, #0
	beq	.L08056702
	adds	r0, r5, #0
	ldr	r1, [sp, #0x104]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056702:
	adds	r5, #0x10
	b	.L08056728
.L08056706:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08056726
.L0805670E:
	cmp	r2, #0
	beq	.L0805671E
	adds	r0, r2, #0
	ldr	r1, [sp, #0x104]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805671E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0805670E
.L08056726:
	adds	r5, r2, #0
.L08056728:
	ldr	r7, [sp, #0x120]
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0805673A
.L08056734:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08056734
.L0805673A:
	cmp	r0, #0
	beq	.L08056742
	bl	func_080CFAE4
.L08056742:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08056750:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r7, r0, #0
	ldr	r0, [sp, #0x30]
	adds	r4, r0, #0
	add	r0, sp, #0x30
	movs	r1, #0
	cmp	r4, #0
	beq	.L08056766
	ldrh	r1, [r0, #4]
.L08056766:
	lsrs	r5, r1, #1
	movs	r3, #0xaa
	lsls	r3, r3, #3
	adds	r0, r6, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0x30]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08056782
	mov	r0, sp
	ldrh	r3, [r0, #0x34]
.L08056782:
	lsrs	r3, r3, #1
	str	r7, [sp, #0x120]
	adds	r1, r4, r5
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x30]
	adds	r2, r2, r4
	add	r0, sp, #0x40
	bl	func_08008F14
	mov	r5, sb
	str	r5, [sp, #0x108]
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L080567C0
	cmp	r1, #0
	beq	.L080567B0
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080567B0:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0805688C
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L080567C0:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0xb4
	str	r0, [r1]
	ldr	r7, [sp, #0x120]
	ldr	r0, [r7]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080567DE
	adds	r0, r1, #0
.L080567DE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080567FC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08056800
	mov	r0, sl
	bl	func_080D3378
	b	.L08056800
.L080567FC:
	movs	r0, #0
	mov	sl, r0
.L08056800:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r3, [sp, #0x120]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08056826
.L0805680E:
	cmp	r3, #0
	beq	.L0805681E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805681E:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0805680E
.L08056826:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xb4]
	cmp	r1, #1
	bne	.L08056842
	cmp	r5, #0
	beq	.L0805683E
	adds	r0, r5, #0
	ldr	r1, [sp, #0x108]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805683E:
	adds	r5, #0x10
	b	.L08056864
.L08056842:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08056862
.L0805684A:
	cmp	r2, #0
	beq	.L0805685A
	adds	r0, r2, #0
	ldr	r1, [sp, #0x108]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805685A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0805684A
.L08056862:
	adds	r5, r2, #0
.L08056864:
	ldr	r7, [sp, #0x120]
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08056876
.L08056870:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08056870
.L08056876:
	cmp	r0, #0
	beq	.L0805687E
	bl	func_080CFAE4
.L0805687E:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L0805688C:
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805689A
	mov	r3, sp
	ldrh	r2, [r3, #0x24]
.L0805689A:
	movs	r4, #0xa8
	lsls	r4, r4, #3
	adds	r0, r6, r4
	str	r0, [sp]
	adds	r0, r6, #0
	add	r3, sp, #4
	bl	func_08057744
.L080568AA:
	movs	r5, #0xe1
	lsls	r5, r5, #2
	adds	r0, r6, r5
	ldrb	r0, [r0]
	mov	sl, r0
	cmp	r0, #1
	beq	.L080568BA
	b	.L08056AB6
.L080568BA:
	movs	r7, #0xd4
	lsls	r7, r7, #2
	adds	r0, r6, r7
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r4, #0xd5
	lsls	r4, r4, #2
	adds	r0, r6, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	add	r1, sp, #4
	movs	r3, #0xd9
	lsls	r3, r3, #2
	adds	r0, r6, r3
	ldm	r0!, {r4, r5, r7}
	stm	r1!, {r4, r5, r7}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r2, sp, #4
	ldr	r5, [pc, #0xac]
	adds	r0, r6, r5
	movs	r7, #2
	ldrsh	r0, [r0, r7]
	ldr	r3, [pc, #0xa8]
	adds	r1, r6, r3
	ldrh	r1, [r1]
	subs	r0, r0, r1
	strh	r0, [r2]
	adds	r1, r2, #0
	ldr	r4, [pc, #0xa0]
	adds	r0, r6, r4
	movs	r5, #2
	ldrsh	r0, [r0, r5]
	strh	r0, [r1, #2]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r7, #0x99
	lsls	r7, r7, #3
	adds	r4, r6, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	adds	r0, r1, #0
	mov	r2, sl
	strb	r2, [r0, #0x18]
	movs	r3, #0xe0
	lsls	r3, r3, #2
	adds	r0, r6, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08056966
	b	.L08056A98
.L08056966:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x28]
	mov	r8, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08056988
	mov	r0, sp
	ldrh	r3, [r0, #0x2c]
.L08056988:
	str	r5, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x38]
	adds	r2, r2, r1
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080569CC
	cmp	r1, #0
	beq	.L080569B0
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080569B0:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08056A98
	.word	0x22680000
	.word	0x23300000
	.word	0x226C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080569CC:
	mov	r8, r1
	add	r1, sp, #0xbc
	mov	r7, sl
	str	r7, [r1]
	ldr	r2, [sp, #0x120]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080569EA
	adds	r0, r1, #0
.L080569EA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08056A08
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08056A0C
	mov	r0, sl
	bl	func_080D3378
	b	.L08056A0C
.L08056A08:
	movs	r0, #0
	mov	sl, r0
.L08056A0C:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r4, [sp, #0x120]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08056A32
.L08056A1A:
	cmp	r3, #0
	beq	.L08056A2A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056A2A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08056A1A
.L08056A32:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xbc]
	cmp	r1, #1
	bne	.L08056A4E
	cmp	r5, #0
	beq	.L08056A4A
	adds	r0, r5, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056A4A:
	adds	r5, #0x10
	b	.L08056A70
.L08056A4E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08056A6E
.L08056A56:
	cmp	r2, #0
	beq	.L08056A66
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056A66:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08056A56
.L08056A6E:
	adds	r5, r2, #0
.L08056A70:
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08056A82
.L08056A7C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08056A7C
.L08056A82:
	cmp	r0, #0
	beq	.L08056A8A
	bl	func_080CFAE4
.L08056A8A:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08056A98:
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08056AAE
	mov	r4, sp
	ldrh	r2, [r4, #0x24]
.L08056AAE:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
.L08056AB6:
	movs	r5, #0x8e
	lsls	r5, r5, #2
	adds	r0, r6, r5
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r7, [sp, #0x110]
	ldr	r0, [r7]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	add	r1, sp, #4
	movs	r5, #0x93
	lsls	r5, r5, #2
	adds	r0, r6, r5
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r4, r5, r7}
	stm	r1!, {r4, r5, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r2, sp, #4
	ldr	r1, [pc, #0xb0]
	adds	r0, r6, r1
	movs	r3, #2
	ldrsh	r0, [r0, r3]
	ldr	r4, [pc, #0xac]
	adds	r1, r6, r4
	ldrh	r1, [r1]
	subs	r0, r0, r1
	strh	r0, [r2]
	adds	r1, r2, #0
	ldr	r5, [pc, #0xa4]
	adds	r0, r6, r5
	movs	r7, #2
	ldrsh	r0, [r0, r7]
	strh	r0, [r1, #2]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r0, #0x8d
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	movs	r1, #0x8e
	lsls	r1, r1, #3
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	adds	r0, r1, #0
	movs	r2, #1
	mov	sl, r2
	mov	r3, sl
	strb	r3, [r0, #0x18]
	movs	r5, #0x9a
	lsls	r5, r5, #2
	adds	r0, r6, r5
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08056B62
	b	.L08056C94
.L08056B62:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x28]
	mov	r8, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08056B84
	mov	r0, sp
	ldrh	r3, [r0, #0x2c]
.L08056B84:
	str	r5, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x38]
	adds	r2, r2, r1
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08056BC8
	cmp	r1, #0
	beq	.L08056BAC
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056BAC:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08056C94
	.word	0x22680000
	.word	0x23300000
	.word	0x226C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L08056BC8:
	mov	r8, r1
	add	r1, sp, #0xc4
	mov	r7, sl
	str	r7, [r1]
	ldr	r2, [sp, #0x120]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08056BE6
	adds	r0, r1, #0
.L08056BE6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08056C04
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08056C08
	mov	r0, sl
	bl	func_080D3378
	b	.L08056C08
.L08056C04:
	movs	r0, #0
	mov	sl, r0
.L08056C08:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r4, [sp, #0x120]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08056C2E
.L08056C16:
	cmp	r3, #0
	beq	.L08056C26
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056C26:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08056C16
.L08056C2E:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xc4]
	cmp	r1, #1
	bne	.L08056C4A
	cmp	r5, #0
	beq	.L08056C46
	adds	r0, r5, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056C46:
	adds	r5, #0x10
	b	.L08056C6C
.L08056C4A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08056C6A
.L08056C52:
	cmp	r2, #0
	beq	.L08056C62
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056C62:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08056C52
.L08056C6A:
	adds	r5, r2, #0
.L08056C6C:
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08056C7E
.L08056C78:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08056C78
.L08056C7E:
	cmp	r0, #0
	beq	.L08056C86
	bl	func_080CFAE4
.L08056C86:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08056C94:
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08056CAA
	mov	r4, sp
	ldrh	r2, [r4, #0x24]
.L08056CAA:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
	ldr	r5, [pc, #0x110]
	adds	r0, r6, r5
	ldrb	r0, [r0]
	mov	sl, r0
	cmp	r0, #1
	beq	.L08056CC0
	b	.L08056EC6
.L08056CC0:
	movs	r7, #0xfe
	lsls	r7, r7, #2
	adds	r0, r6, r7
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r4, #0xff
	lsls	r4, r4, #2
	adds	r0, r6, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	add	r1, sp, #4
	ldr	r3, [pc, #0xc8]
	adds	r0, r6, r3
	ldm	r0!, {r4, r5, r7}
	stm	r1!, {r4, r5, r7}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r2, sp, #4
	ldr	r5, [pc, #0xb8]
	adds	r0, r6, r5
	movs	r7, #2
	ldrsh	r0, [r0, r7]
	ldr	r3, [pc, #0xb4]
	adds	r1, r6, r3
	ldrh	r1, [r1]
	subs	r0, r0, r1
	subs	r0, #8
	strh	r0, [r2]
	adds	r1, r2, #0
	ldr	r4, [pc, #0xac]
	adds	r0, r6, r4
	movs	r5, #2
	ldrsh	r0, [r0, r5]
	subs	r0, #0x18
	strh	r0, [r1, #2]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r7, #0x9c
	lsls	r7, r7, #3
	adds	r4, r6, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	movs	r1, #0x9d
	lsls	r1, r1, #3
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	adds	r0, r1, #0
	mov	r2, sl
	strb	r2, [r0, #0x18]
	movs	r3, #0x85
	lsls	r3, r3, #3
	adds	r0, r6, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08056D6E
	b	.L08056EA8
.L08056D6E:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x28]
	mov	r8, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08056D90
	mov	r0, sp
	ldrh	r3, [r0, #0x2c]
.L08056D90:
	str	r5, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x40]
	adds	r2, r2, r1
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08056DDC
	cmp	r1, #0
	beq	.L08056DB8
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056DB8:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08056EA8
	.word	0x042C0000
	.word	0x040C0000
	.word	0x22680000
	.word	0x23300000
	.word	0x226C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L08056DDC:
	mov	r8, r1
	add	r1, sp, #0xcc
	mov	r7, sl
	str	r7, [r1]
	ldr	r2, [sp, #0x120]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08056DFA
	adds	r0, r1, #0
.L08056DFA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08056E18
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08056E1C
	mov	r0, sl
	bl	func_080D3378
	b	.L08056E1C
.L08056E18:
	movs	r0, #0
	mov	sl, r0
.L08056E1C:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r4, [sp, #0x120]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08056E42
.L08056E2A:
	cmp	r3, #0
	beq	.L08056E3A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056E3A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08056E2A
.L08056E42:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xcc]
	cmp	r1, #1
	bne	.L08056E5E
	cmp	r5, #0
	beq	.L08056E5A
	adds	r0, r5, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056E5A:
	adds	r5, #0x10
	b	.L08056E80
.L08056E5E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08056E7E
.L08056E66:
	cmp	r2, #0
	beq	.L08056E76
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056E76:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08056E66
.L08056E7E:
	adds	r5, r2, #0
.L08056E80:
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08056E92
.L08056E8C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08056E8C
.L08056E92:
	cmp	r0, #0
	beq	.L08056E9A
	bl	func_080CFAE4
.L08056E9A:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08056EA8:
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08056EBE
	mov	r4, sp
	ldrh	r2, [r4, #0x24]
.L08056EBE:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
.L08056EC6:
	ldr	r5, [pc, #0x114]
	adds	r0, r6, r5
	ldrb	r0, [r0]
	mov	sl, r0
	cmp	r0, #1
	beq	.L08056ED4
	b	.L080570E6
.L08056ED4:
	movs	r7, #0x86
	lsls	r7, r7, #3
	adds	r0, r6, r7
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	ldr	r4, [pc, #0xfc]
	adds	r0, r6, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	add	r1, sp, #4
	ldr	r3, [pc, #0xd0]
	adds	r0, r6, r3
	ldm	r0!, {r4, r5, r7}
	stm	r1!, {r4, r5, r7}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r2, sp, #4
	ldr	r5, [pc, #0xc4]
	adds	r0, r6, r5
	movs	r7, #2
	ldrsh	r0, [r0, r7]
	ldr	r3, [pc, #0xc0]
	adds	r1, r6, r3
	ldrh	r1, [r1]
	subs	r0, r0, r1
	strh	r0, [r2]
	ldr	r4, [pc, #0xb8]
	adds	r0, r6, r4
	movs	r5, #2
	ldrsh	r1, [r0, r5]
	ldr	r7, [pc, #0xb4]
	adds	r0, r6, r7
	ldrh	r0, [r0]
	adds	r0, #8
	subs	r1, r1, r0
	strh	r1, [r2, #2]
	adds	r1, r2, #0
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r0, #0x9e
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	movs	r1, #0x9f
	lsls	r1, r1, #3
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	adds	r0, r1, #0
	mov	r2, sl
	strb	r2, [r0, #0x18]
	movs	r3, #0x8c
	lsls	r3, r3, #3
	adds	r0, r6, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08056F86
	b	.L080570C8
.L08056F86:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x28]
	mov	r8, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08056FA8
	mov	r0, sp
	ldrh	r3, [r0, #0x2c]
.L08056FA8:
	str	r5, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x48]
	adds	r2, r2, r1
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08056FFC
	cmp	r1, #0
	beq	.L08056FD0
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08056FD0:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080570C8
	.word	0x04640000
	.word	0x04340000
	.word	0x04440000
	.word	0x22680000
	.word	0x23300000
	.word	0x226C0000
	.word	0x228C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L08056FFC:
	mov	r8, r1
	add	r1, sp, #0xd4
	mov	r7, sl
	str	r7, [r1]
	ldr	r2, [sp, #0x120]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xd0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L0805701A
	adds	r0, r1, #0
.L0805701A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08057038
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L0805703C
	mov	r0, sl
	bl	func_080D3378
	b	.L0805703C
.L08057038:
	movs	r0, #0
	mov	sl, r0
.L0805703C:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r4, [sp, #0x120]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08057062
.L0805704A:
	cmp	r3, #0
	beq	.L0805705A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805705A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0805704A
.L08057062:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xd4]
	cmp	r1, #1
	bne	.L0805707E
	cmp	r5, #0
	beq	.L0805707A
	adds	r0, r5, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805707A:
	adds	r5, #0x10
	b	.L080570A0
.L0805707E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0805709E
.L08057086:
	cmp	r2, #0
	beq	.L08057096
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08057096:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08057086
.L0805709E:
	adds	r5, r2, #0
.L080570A0:
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080570B2
.L080570AC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080570AC
.L080570B2:
	cmp	r0, #0
	beq	.L080570BA
	bl	func_080CFAE4
.L080570BA:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080570C8:
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080570DE
	mov	r4, sp
	ldrh	r2, [r4, #0x24]
.L080570DE:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
.L080570E6:
	movs	r5, #0xef
	lsls	r5, r5, #2
	adds	r0, r6, r5
	ldrb	r0, [r0]
	mov	sl, r0
	cmp	r0, #1
	beq	.L080570F6
	b	.L080572F2
.L080570F6:
	movs	r7, #0xe2
	lsls	r7, r7, #2
	adds	r0, r6, r7
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r4, #0xe3
	lsls	r4, r4, #2
	adds	r0, r6, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	add	r1, sp, #4
	movs	r3, #0xe7
	lsls	r3, r3, #2
	adds	r0, r6, r3
	ldm	r0!, {r4, r5, r7}
	stm	r1!, {r4, r5, r7}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r2, sp, #4
	ldr	r5, [pc, #0xac]
	adds	r0, r6, r5
	movs	r7, #2
	ldrsh	r0, [r0, r7]
	ldr	r3, [pc, #0xa8]
	adds	r1, r6, r3
	ldrh	r1, [r1]
	subs	r0, r0, r1
	strh	r0, [r2]
	adds	r1, r2, #0
	ldr	r4, [pc, #0xa0]
	adds	r0, r6, r4
	movs	r5, #2
	ldrsh	r0, [r0, r5]
	strh	r0, [r1, #2]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r7, #0x9a
	lsls	r7, r7, #3
	adds	r4, r6, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	adds	r0, r1, #0
	mov	r2, sl
	strb	r2, [r0, #0x18]
	movs	r3, #0xee
	lsls	r3, r3, #2
	adds	r0, r6, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080571A2
	b	.L080572D4
.L080571A2:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x28]
	mov	r8, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080571C4
	mov	r0, sp
	ldrh	r3, [r0, #0x2c]
.L080571C4:
	str	r5, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x38]
	adds	r2, r2, r1
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08057208
	cmp	r1, #0
	beq	.L080571EC
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080571EC:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080572D4
	.word	0x22940000
	.word	0x23300000
	.word	0x22980000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L08057208:
	mov	r8, r1
	add	r1, sp, #0xdc
	mov	r7, sl
	str	r7, [r1]
	ldr	r2, [sp, #0x120]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xd8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08057226
	adds	r0, r1, #0
.L08057226:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08057244
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08057248
	mov	r0, sl
	bl	func_080D3378
	b	.L08057248
.L08057244:
	movs	r0, #0
	mov	sl, r0
.L08057248:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r4, [sp, #0x120]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0805726E
.L08057256:
	cmp	r3, #0
	beq	.L08057266
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08057266:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08057256
.L0805726E:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xdc]
	cmp	r1, #1
	bne	.L0805728A
	cmp	r5, #0
	beq	.L08057286
	adds	r0, r5, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08057286:
	adds	r5, #0x10
	b	.L080572AC
.L0805728A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080572AA
.L08057292:
	cmp	r2, #0
	beq	.L080572A2
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080572A2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08057292
.L080572AA:
	adds	r5, r2, #0
.L080572AC:
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080572BE
.L080572B8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080572B8
.L080572BE:
	cmp	r0, #0
	beq	.L080572C6
	bl	func_080CFAE4
.L080572C6:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080572D4:
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080572EA
	mov	r4, sp
	ldrh	r2, [r4, #0x24]
.L080572EA:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
.L080572F2:
	movs	r5, #0xd3
	lsls	r5, r5, #2
	adds	r0, r6, r5
	ldrb	r0, [r0]
	mov	sl, r0
	cmp	r0, #1
	beq	.L08057302
	b	.L080574FE
.L08057302:
	movs	r7, #0xc6
	lsls	r7, r7, #2
	adds	r0, r6, r7
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r4, #0xc7
	lsls	r4, r4, #2
	adds	r0, r6, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	add	r1, sp, #4
	movs	r3, #0xcb
	lsls	r3, r3, #2
	adds	r0, r6, r3
	ldm	r0!, {r4, r5, r7}
	stm	r1!, {r4, r5, r7}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r2, sp, #4
	ldr	r5, [pc, #0xac]
	adds	r0, r6, r5
	movs	r7, #2
	ldrsh	r0, [r0, r7]
	ldr	r3, [pc, #0xa8]
	adds	r1, r6, r3
	ldrh	r1, [r1]
	subs	r0, r0, r1
	strh	r0, [r2]
	adds	r1, r2, #0
	ldr	r4, [pc, #0xa0]
	adds	r0, r6, r4
	movs	r5, #2
	ldrsh	r0, [r0, r5]
	strh	r0, [r1, #2]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r7, #0x97
	lsls	r7, r7, #3
	adds	r4, r6, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	movs	r1, #0x98
	lsls	r1, r1, #3
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	adds	r0, r1, #0
	mov	r2, sl
	strb	r2, [r0, #0x18]
	movs	r3, #0xd2
	lsls	r3, r3, #2
	adds	r0, r6, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080573AE
	b	.L080574E0
.L080573AE:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x28]
	mov	r8, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080573D0
	mov	r0, sp
	ldrh	r3, [r0, #0x2c]
.L080573D0:
	str	r5, [sp, #0x120]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x38]
	adds	r2, r2, r1
	mov	r0, sb
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08057414
	cmp	r1, #0
	beq	.L080573F8
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080573F8:
	ldr	r5, [sp, #0x120]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080574E0
	.word	0x22940000
	.word	0x23300000
	.word	0x22980000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L08057414:
	mov	r8, r1
	add	r1, sp, #0xe4
	mov	r7, sl
	str	r7, [r1]
	ldr	r2, [sp, #0x120]
	ldr	r0, [r2]
	mov	r3, r8
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xe0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08057432
	adds	r0, r1, #0
.L08057432:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08057450
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08057454
	mov	r0, sl
	bl	func_080D3378
	b	.L08057454
.L08057450:
	movs	r0, #0
	mov	sl, r0
.L08057454:
	adds	r5, r0, #0
	str	r5, [sp, #0x124]
	ldr	r4, [sp, #0x120]
	ldr	r2, [r4]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0805747A
.L08057462:
	cmp	r3, #0
	beq	.L08057472
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08057472:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08057462
.L0805747A:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xe4]
	cmp	r1, #1
	bne	.L08057496
	cmp	r5, #0
	beq	.L08057492
	adds	r0, r5, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08057492:
	adds	r5, #0x10
	b	.L080574B8
.L08057496:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080574B6
.L0805749E:
	cmp	r2, #0
	beq	.L080574AE
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080574AE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0805749E
.L080574B6:
	adds	r5, r2, #0
.L080574B8:
	ldr	r0, [sp, #0x120]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080574CA
.L080574C4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080574C4
.L080574CA:
	cmp	r0, #0
	beq	.L080574D2
	bl	func_080CFAE4
.L080574D2:
	ldr	r0, [sp, #0x124]
	add	r0, sl
	ldr	r1, [sp, #0x124]
	ldr	r2, [sp, #0x120]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080574E0:
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080574F6
	mov	r4, sp
	ldrh	r2, [r4, #0x24]
.L080574F6:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
.L080574FE:
	ldr	r7, [pc, #0x230]
	adds	r5, r6, r7
	ldrh	r0, [r5]
	cmp	r0, #0xff
	bhi	.L080575B4
	movs	r0, #0xb8
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [pc, #0x224]
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x118]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r4, r7}
	stm	r1!, {r2, r4, r7}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	add	r1, sp, #4
	movs	r7, #0xbd
	lsls	r7, r7, #2
	adds	r0, r6, r7
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r2, sp, #4
	ldrh	r1, [r5]
	movs	r0, #0x40
	subs	r0, r0, r1
	strh	r0, [r2]
	adds	r1, r2, #0
	movs	r0, #0x50
	strh	r0, [r1, #2]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r4, #0x95
	lsls	r4, r4, #3
	adds	r0, r6, r4
	ldr	r1, [r0, #4]
	bl	func_08007D54
	add	r1, sp, #4
	adds	r0, #2
	strh	r0, [r1, #6]
	movs	r5, #0x96
	lsls	r5, r5, #3
	adds	r0, r6, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	movs	r0, #1
	strb	r0, [r1, #0x18]
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080575AC
	mov	r7, sp
	ldrh	r2, [r7, #0x24]
.L080575AC:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
.L080575B4:
	movs	r0, #0xb8
	lsls	r0, r0, #2
	adds	r5, r6, r0
	adds	r0, r5, #0
	ldr	r1, [pc, #0x178]
	bl	func_0805E5A4
	add	r1, sp, #0x20
	mov	r8, r1
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x118]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r4, sb
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, r8
	ldm	r4!, {r1, r2, r7}
	stm	r0!, {r1, r2, r7}
	ldm	r4!, {r1, r3, r7}
	stm	r0!, {r1, r3, r7}
	ldm	r4!, {r2, r3}
	stm	r0!, {r2, r3}
	movs	r4, #0xbd
	lsls	r4, r4, #2
	adds	r4, r6, r4
	str	r4, [sp, #0x10c]
	add	r1, sp, #4
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r4, r7}
	stm	r1!, {r2, r4, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r2, sp, #4
	ldr	r3, [pc, #0x128]
	adds	r0, r6, r3
	movs	r4, #2
	ldrsh	r0, [r0, r4]
	ldr	r7, [pc, #0x114]
	adds	r7, r7, r6
	mov	sl, r7
	ldrh	r1, [r7]
	subs	r0, r0, r1
	strh	r0, [r2]
	adds	r0, r2, #0
	movs	r1, #0x50
	strh	r1, [r0, #2]
	movs	r2, #2
	strh	r2, [r0, #8]
	movs	r3, #0x95
	lsls	r3, r3, #3
	adds	r7, r6, r3
	ldr	r1, [r7, #4]
	adds	r0, r7, #0
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	movs	r0, #0x96
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	movs	r0, #1
	strb	r0, [r1, #0x18]
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805766E
	mov	r0, r8
	ldrh	r2, [r0, #4]
.L0805766E:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
	movs	r1, #0xd3
	lsls	r1, r1, #2
	adds	r0, r6, r1
	ldrb	r0, [r0]
	mov	r8, r0
	cmp	r0, #1
	bne	.L08057720
	adds	r0, r5, #0
	ldr	r1, [pc, #0xb0]
	bl	func_0805E5A4
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r5, [sp, #0x118]
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	mov	r0, sb
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	r1, sp, #4
	ldr	r0, [sp, #0x10c]
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r2, sp, #4
	ldr	r5, [pc, #0x6c]
	adds	r0, r6, r5
	movs	r1, #2
	ldrsh	r0, [r0, r1]
	mov	r3, sl
	ldrh	r1, [r3]
	subs	r0, r0, r1
	strh	r0, [r2]
	adds	r0, r2, #0
	movs	r5, #0x50
	strh	r5, [r0, #2]
	movs	r1, #2
	strh	r1, [r0, #8]
	ldr	r1, [r7, #4]
	adds	r0, r7, #0
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	adds	r0, r1, #0
	mov	r2, r8
	strb	r2, [r0, #0x18]
	adds	r0, r6, #0
	bl	func_08008928
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805771A
	mov	r3, sp
	ldrh	r2, [r3, #0x24]
.L0805771A:
	add	r3, sp, #4
	bl	func_0805E6E0
.L08057720:
	add	sp, #0x128
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00002330
	.word	0x0000091B
	.word	0x0000091A
	.word	0x00002268
	.word	0x00002294
	.size func_080561D2, .-func_080561D2

@ ------------------------------------------------------------
@ func_08057744  @ ROM 0x057744  (424 bytes, 210 ins)  [Stan: func_080579B4 @ 080579B4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057744
	.type func_08057744, %function
func_08057744:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	str	r0, [sp, #8]
	mov	r8, r3
	mov	sb, r1
	lsls	r2, r2, #3
	add	r2, sb
	str	r2, [sp, #0xc]
	cmp	sb, r2
	bne	.L08057762
	b	.L080578DC
.L08057762:
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	str	r0, [sp]
	str	r1, [sp, #4]
	ldr	r1, [sp]
	lsls	r0, r1, #7
	asrs	r3, r0, #0x17
	mov	r0, sp
	movs	r5, #0
	ldrsb	r5, [r0, r5]
	lsls	r0, r1, #0x10
	lsrs	r0, r0, #0x1e
	adds	r4, r0, #0
	lsrs	r1, r1, #0x1e
	cmp	r4, #0
	bne	.L0805778C
	movs	r6, #8
	lsls	r6, r1
	adds	r4, r6, #0
	b	.L080577AC
.L0805778C:
	adds	r0, r1, #1
	lsrs	r0, r0, #1
	adds	r0, #1
	movs	r2, #8
	lsls	r2, r0
	movs	r0, #8
	cmp	r1, #1
	beq	.L0805779E
	lsrs	r0, r2, #1
.L0805779E:
	cmp	r4, #1
	beq	.L080577A8
	adds	r6, r2, #0
	adds	r4, r0, #0
	b	.L080577AC
.L080577A8:
	adds	r6, r0, #0
	adds	r4, r2, #0
.L080577AC:
	mov	r0, r8
	ldrb	r7, [r0, #0x10]
	movs	r1, #1
	mov	sl, r1
	mov	r0, sl
	ands	r0, r7
	cmp	r0, #0
	beq	.L080577D6
	adds	r0, r3, r4
	rsbs	r3, r0, #0
	ldr	r2, [sp]
	lsls	r1, r2, #3
	lsrs	r1, r1, #0x1f
	mov	r0, sl
	eors	r1, r0
	ands	r1, r0
	lsls	r1, r1, #0x1c
	ldr	r0, [pc, #0x11c]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp]
.L080577D6:
	movs	r0, #2
	ands	r0, r7
	cmp	r0, #0
	beq	.L080577F8
	adds	r0, r5, r6
	rsbs	r5, r0, #0
	ldr	r2, [sp]
	lsls	r1, r2, #2
	lsrs	r1, r1, #0x1f
	mov	r0, sl
	eors	r1, r0
	ands	r1, r0
	lsls	r1, r1, #0x1d
	ldr	r0, [pc, #0xfc]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp]
.L080577F8:
	mov	r1, r8
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	adds	r3, r3, r0
	movs	r2, #2
	ldrsh	r0, [r1, r2]
	adds	r5, r5, r0
	adds	r0, r3, r4
	cmp	r0, #0
	ble	.L080578D0
	cmp	r3, #0xef
	bgt	.L080578D0
	adds	r0, r5, r6
	cmp	r0, #0
	ble	.L080578D0
	cmp	r5, #0x9f
	bgt	.L080578D0
	ldr	r0, [pc, #0xd8]
	ands	r3, r0
	lsls	r2, r3, #0x10
	ldr	r1, [pc, #0xd4]
	ldr	r0, [sp]
	ands	r0, r1
	orrs	r0, r2
	lsls	r2, r5, #0x18
	lsrs	r2, r2, #0x18
	ldr	r1, [pc, #0xcc]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [sp]
	mov	r4, sp
	ldr	r0, [sp, #4]
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x1c
	lsls	r0, r0, #3
	ldr	r3, [sp, #0x30]
	adds	r0, r0, r3
	adds	r0, #8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r1, [pc, #0xa8]
	ldr	r2, [sp, #4]
	ands	r2, r1
	orrs	r2, r0
	lsls	r0, r2, #0x16
	lsrs	r0, r0, #0x16
	mov	r1, r8
	ldrh	r1, [r1, #6]
	adds	r0, r0, r1
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r1, [pc, #0x98]
	ands	r1, r2
	orrs	r1, r0
	mov	r2, r8
	ldrh	r0, [r2, #8]
	movs	r3, #3
	ands	r0, r3
	lsls	r0, r0, #0xa
	ldr	r2, [pc, #0x8c]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #4]
	mov	r1, r8
	ldr	r0, [r1, #0xc]
	ands	r0, r3
	lsls	r0, r0, #0xa
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	mov	r3, r8
	ldr	r2, [r3, #0x14]
	movs	r0, #3
	ands	r2, r0
	lsls	r2, r2, #8
	ldr	r0, [pc, #0x70]
	ands	r1, r0
	orrs	r1, r2
	ldrb	r2, [r3, #0x18]
	mov	r3, sl
	ands	r2, r3
	lsls	r2, r2, #0xc
	ldr	r0, [pc, #0x64]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp]
	ldr	r0, [sp, #8]
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L080578D0
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [sp]
	str	r0, [r1]
	ldrh	r0, [r4, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L080578D0:
	movs	r0, #8
	add	sb, r0
	ldr	r1, [sp, #0xc]
	cmp	sb, r1
	beq	.L080578DC
	b	.L08057762
.L080578DC:
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xEFFFFFFF
	.word	0xDFFFFFFF
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFF00
	.word	0xFFFF0FFF
	.word	0xFFFFFC00
	.word	0xFFFFF3FF
	.word	0xFFFFFCFF
	.word	0xFFFFEFFF
	.size func_08057744, .-func_08057744

@ ------------------------------------------------------------
@ func_08057914  @ ROM 0x057914  (282 bytes, 124 ins)  [Stan: func_08057B84 @ 08057B84]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057914
	.type func_08057914, %function
func_08057914:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r1, [pc, #0x68]
	adds	r0, r4, r1
	movs	r1, #0
	ldrsh	r3, [r0, r1]
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r4, #0
	movs	r1, #8
	movs	r2, #0xc
	bl	func_08057A40
	adds	r0, r4, #0
	movs	r1, #0x40
	movs	r2, #0x14
	movs	r3, #0xb
	bl	func_08057AC4
	ldr	r1, [pc, #0x48]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08057990
	subs	r1, #0x58
	adds	r0, r4, r1
	ldrb	r1, [r0]
	movs	r5, #1
	adds	r0, r5, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L08057A04
	adds	r0, r4, #0
	movs	r1, #0xa0
	movs	r2, #0x10
	movs	r3, #0x1a
	bl	func_08057AC4
	ldr	r1, [pc, #0x28]
	adds	r0, r4, r1
	movs	r1, #0
	ldrsh	r3, [r0, r1]
	str	r5, [sp]
	adds	r0, r4, #0
	movs	r1, #0xc0
	movs	r2, #0x10
	bl	func_08057A40
	adds	r0, r4, #0
	movs	r1, #0xe0
	movs	r2, #0x10
	movs	r3, #0x17
	bl	func_08057AC4
	b	.L08057A04
	.word	0x000022C4
	.word	0x00002324
	.word	0x000022C6
.L08057990:
	ldr	r0, [pc, #0x9c]
	adds	r5, r4, r0
	ldrb	r1, [r5]
	movs	r0, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L080579CC
	adds	r0, r4, #0
	movs	r1, #0xa0
	movs	r2, #8
	movs	r3, #0x18
	bl	func_08057AC4
	ldr	r1, [pc, #0x88]
	adds	r0, r4, r1
	movs	r1, #0
	ldrsh	r3, [r0, r1]
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r4, #0
	movs	r1, #0xc0
	movs	r2, #8
	bl	func_08057A40
	adds	r0, r4, #0
	movs	r1, #0xe0
	movs	r2, #8
	movs	r3, #0x17
	bl	func_08057AC4
.L080579CC:
	ldrb	r1, [r5]
	movs	r0, #4
	ands	r0, r1
	cmp	r0, #0
	beq	.L08057A04
	adds	r0, r4, #0
	movs	r1, #0xa0
	movs	r2, #0x18
	movs	r3, #0x19
	bl	func_08057AC4
	ldr	r1, [pc, #0x54]
	adds	r0, r4, r1
	movs	r1, #0
	ldrsh	r3, [r0, r1]
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r4, #0
	movs	r1, #0xc0
	movs	r2, #0x16
	bl	func_08057A40
	adds	r0, r4, #0
	movs	r1, #0xe0
	movs	r2, #0x16
	movs	r3, #0x17
	bl	func_08057AC4
.L08057A04:
	ldr	r1, [pc, #0x34]
	adds	r0, r4, r1
	ldrb	r1, [r0]
	adds	r1, #1
	strb	r1, [r0]
	movs	r0, #0xf
	ands	r1, r0
	cmp	r1, #0
	bne	.L08057A26
	ldr	r0, [pc, #0x18]
	adds	r2, r4, r0
	adds	r0, #1
	adds	r1, r4, r0
	ldrb	r0, [r2]
	ldrb	r1, [r1]
	eors	r0, r1
	strb	r0, [r2]
.L08057A26:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000022CC
	.word	0x000022C8
	.word	0x000022CA
	.word	0x000022CE
	.size func_08057914, .-func_08057914

@ ------------------------------------------------------------
@ func_08057A40  @ ROM 0x057A40  (132 bytes, 62 ins)  [Stan: func_08057CB0 @ 08057CB0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057A40
	.type func_08057A40, %function
func_08057A40:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	str	r0, [sp]
	adds	r5, r1, #0
	mov	sl, r2
	mov	sb, r3
	ldr	r1, [sp, #0x24]
	movs	r6, #0x64
	movs	r3, #0
	cmp	r1, #0
	beq	.L08057A60
	movs	r3, #0xc
.L08057A60:
	movs	r0, #8
	cmp	r1, #0
	bne	.L08057A68
	movs	r0, #0x10
.L08057A68:
	mov	r8, r3
	adds	r7, r0, #0
.L08057A6C:
	mov	r0, sb
	adds	r1, r6, #0
	bl	func_080D0680
	adds	r4, r0, #0
	mov	r0, r8
	adds	r3, r4, r0
	ldr	r0, [sp]
	adds	r1, r5, #0
	mov	r2, sl
	bl	func_08057AC4
	adds	r5, r5, r7
	adds	r0, r4, #0
	muls	r0, r6, r0
	mov	r1, sb
	subs	r1, r1, r0
	mov	sb, r1
	adds	r0, r6, #0
	movs	r1, #0xa
	bl	func_080D0680
	adds	r6, r0, #0
	cmp	r6, #1
	bne	.L08057AB0
	ldr	r0, [sp]
	adds	r1, r5, #0
	mov	r3, sl
	adds	r2, r3, r7
	mov	r3, r8
	adds	r3, #0xa
	bl	func_08057AC4
	adds	r5, #8
.L08057AB0:
	cmp	r6, #0
	bgt	.L08057A6C
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08057A40, .-func_08057A40

@ ------------------------------------------------------------
@ func_08057AC4  @ ROM 0x057AC4  (160 bytes, 75 ins)  [Stan: func_08057D34 @ 08057D34]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057AC4
	.type func_08057AC4, %function
func_08057AC4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x3c
	adds	r5, r0, #0
	adds	r6, r1, #0
	mov	r8, r2
	adds	r4, r3, #0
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
	add	r7, sp, #0x1c
	adds	r1, r5, #0
	adds	r1, #0x50
	adds	r0, r7, #0
	adds	r2, r4, #0
	bl	func_0805E4D4
	mov	r0, sp
	strh	r6, [r0]
	mov	r1, r8
	strh	r1, [r0, #2]
	movs	r3, #0x90
	lsls	r3, r3, #3
	adds	r0, r5, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r1, #0x8f
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r2, sp
	lsls	r4, r4, #2
	ldr	r3, [pc, #0x3c]
	adds	r1, r5, r3
	adds	r1, r1, r4
	ldr	r1, [r1]
	adds	r1, r1, r0
	strh	r1, [r2, #6]
	mov	r1, sp
	movs	r2, #1
	movs	r0, #1
	strh	r0, [r1, #8]
	mov	r0, sp
	strb	r2, [r0, #0x18]
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08057B50
	ldrh	r2, [r7, #4]
.L08057B50:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	add	sp, #0x3c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00002334
	.size func_08057AC4, .-func_08057AC4

@ ------------------------------------------------------------
@ func_08057B68  @ ROM 0x057B68  (60 bytes, 28 ins)  [Stan: func_08057DD8 @ 08057DD8]
@   refs: 0x080E6D90
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057B68
	.type func_08057B68, %function
func_08057B68:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	adds	r5, r0, #0
	mov	r8, r1
	adds	r6, r2, #0
	lsls	r4, r3, #0x18
	lsrs	r4, r4, #0x18
	ldr	r0, [pc, #0x28]
	str	r0, [r5]
	ldr	r0, [pc, #0x28]
	bl	func_080005D4
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_08052088
	str	r0, [r5, #4]
	mov	r0, r8
	ldr	r1, [r0]
	movs	r0, #0
	mov	r2, r8
	str	r0, [r2]
	str	r1, [r5, #8]
	adds	r0, r5, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6D90
	.word	0x000023A8
	.size func_08057B68, .-func_08057B68

@ ------------------------------------------------------------
@ func_08057BAC  @ ROM 0x057BAC  (60 bytes, 27 ins)  [Stan: func_08057E1C @ 08057E1C]
@   refs: 0x080E6D90
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057BAC
	.type func_08057BAC, %function
func_08057BAC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08057BC8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08057BC8:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08057BDA
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08057BDA:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6D90
	.size func_08057BAC, .-func_08057BAC

@ ------------------------------------------------------------
@ func_08057BEC  @ ROM 0x057BEC  (52 bytes, 24 ins)  [Stan: func_08057E5C @ 08057E5C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057BEC
	.type func_08057BEC, %function
func_08057BEC:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r1, [r4, #4]
	mov	r0, sp
	bl	func_08052714
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L08057C0E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08057C0E:
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08057BEC, .-func_08057BEC

@ ------------------------------------------------------------
@ func_08057C20  @ ROM 0x057C20  (146 bytes, 70 ins)  [Stan: func_08057E90 @ 08057E90]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057C20
	.type func_08057C20, %function
func_08057C20:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r5, r0, #0
	mov	sb, r2
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	adds	r3, r5, #0
	adds	r3, #0x2c
	ldrb	r2, [r3]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r2
	strb	r0, [r3]
	adds	r3, #2
	movs	r0, #1
	ands	r1, r0
	lsls	r1, r1, #5
	ldrb	r2, [r3]
	subs	r0, #0x22
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	movs	r2, #0
	movs	r3, #0xff
.L08057C54:
	adds	r1, r5, r2
	ldrb	r0, [r1]
	orrs	r0, r3
	strb	r0, [r1]
	adds	r2, #1
	cmp	r2, #0xb
	ble	.L08057C54
	movs	r4, #0
.L08057C64:
	adds	r6, r5, r4
	adds	r0, r4, #1
	mov	r8, r0
	adds	r7, r6, #0
.L08057C6C:
	bl	func_080D099C
	asrs	r0, r0, #8
	movs	r1, #0x28
	bl	func_080D0688
	strb	r0, [r6]
	movs	r2, #0
	movs	r1, #0
.L08057C7E:
	cmp	r4, r1
	beq	.L08057C8E
	adds	r0, r5, r1
	ldrb	r0, [r0]
	ldrb	r3, [r7]
	cmp	r0, r3
	bne	.L08057C8E
	movs	r2, #1
.L08057C8E:
	adds	r1, #1
	cmp	r1, #0xb
	ble	.L08057C7E
	cmp	r2, #0
	bne	.L08057C6C
	mov	r4, r8
	cmp	r4, #0xb
	ble	.L08057C64
	adds	r0, r5, #0
	mov	r1, sb
	bl	func_08057CF4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08057C20, .-func_08057C20

@ ------------------------------------------------------------
@ func_08057CB4  @ ROM 0x057CB4  (38 bytes, 18 ins)  [Stan: func_08057F24 @ 08057F24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057CB4
	.type func_08057CB4, %function
func_08057CB4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r5, #0x2c
	ldrb	r4, [r5]
	lsls	r3, r4, #0x1e
	lsrs	r3, r3, #0x1e
	adds	r3, #1
	movs	r2, #3
	ands	r3, r2
	movs	r2, #4
	rsbs	r2, r2, #0
	ands	r2, r4
	orrs	r2, r3
	strb	r2, [r5]
	bl	func_08057CF4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08057CB4, .-func_08057CB4

@ ------------------------------------------------------------
@ func_08057CDC  @ ROM 0x057CDC  (24 bytes, 12 ins)  [Stan: func_08057F4C @ 08057F4C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057CDC
	.type func_08057CDC, %function
func_08057CDC:
	push	{lr}
	movs	r2, #0
	adds	r0, #0x2c
	ldrb	r1, [r0]
	movs	r0, #3
	ands	r0, r1
	cmp	r0, #3
	bne	.L08057CEE
	movs	r2, #1
.L08057CEE:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_08057CDC, .-func_08057CDC

@ ------------------------------------------------------------
@ func_08057CF4  @ ROM 0x057CF4  (258 bytes, 120 ins)  [Stan: func_08057F64 @ 08057F64]
@   refs: 0x080F9F5C, 0x080F9F68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057CF4
	.type func_08057CF4, %function
func_08057CF4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	str	r0, [sp]
	mov	r8, r1
	adds	r0, #0x2c
	ldrb	r1, [r0]
	movs	r0, #3
	ands	r0, r1
	cmp	r0, #2
	bne	.L08057D1E
	ldr	r0, [sp]
	adds	r0, #0x2e
	ldrb	r0, [r0]
	lsrs	r1, r0, #5
	movs	r0, #1
	ands	r1, r0
	b	.L08057D20
.L08057D1E:
	movs	r1, #0
.L08057D20:
	str	r1, [sp, #4]
	ldr	r7, [sp]
	adds	r7, #0xc
	movs	r0, #0
	mov	sb, r0
	ldr	r1, [sp]
	adds	r1, #0x2c
	str	r1, [sp, #8]
	ldr	r0, [pc, #0xc]
	mov	sl, r0
.L08057D34:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	bne	.L08057D44
.L08057D3A:
	mov	r4, sb
	b	.L08057D6A
	.word	0x9F5C0000
	.byte	0x0F
	.byte	0x08
.L08057D44:
	mov	r0, r8
	cmp	r0, #2
	beq	.L08057D60
	cmp	r0, #2
	bhi	.L08057D54
	cmp	r0, #1
	beq	.L08057D3A
	b	.L08057D68
.L08057D54:
	mov	r1, r8
	cmp	r1, #3
	beq	.L08057D3A
	cmp	r1, #4
	beq	.L08057D64
	b	.L08057D68
.L08057D60:
	movs	r4, #4
	b	.L08057D6A
.L08057D64:
	movs	r4, #5
	b	.L08057D6A
.L08057D68:
	movs	r4, #6
.L08057D6A:
	lsls	r4, r4, #4
	mov	r1, sl
	adds	r0, r4, r1
	ldr	r6, [r0]
	mov	r0, sl
	adds	r0, #4
	adds	r0, r4, r0
	ldr	r5, [r0]
	bl	func_080D099C
	subs	r1, r5, r6
	bl	func_080D0688
	adds	r0, r0, r6
	strb	r0, [r7]
	mov	r0, sl
	adds	r0, #8
	adds	r0, r4, r0
	ldr	r6, [r0]
	ldr	r0, [pc, #0x64]
	adds	r4, r4, r0
	ldr	r5, [r4]
	bl	func_080D099C
	subs	r1, r5, r6
	bl	func_080D0688
	adds	r0, r0, r6
	strb	r0, [r7, #1]
	ldr	r1, [sp, #8]
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1c
	add	r0, sb
	ldr	r1, [sp]
	adds	r0, r1, r0
	ldrb	r0, [r0]
	strb	r0, [r7, #2]
	ldrb	r1, [r7]
	movs	r0, #0xfa
	subs	r0, r0, r1
	adds	r1, r0, #0
	muls	r1, r0, r1
	adds	r0, r1, #0
	movs	r1, #0xfa
	lsls	r1, r1, #2
	bl	func_080D0680
	adds	r4, r0, #0
	bl	func_080D099C
	movs	r1, #3
	ands	r0, r1
	adds	r0, #1
	adds	r4, r4, r0
	strh	r4, [r7, #4]
	movs	r0, #1
	add	sb, r0
	adds	r7, #8
	mov	r1, sb
	cmp	r1, #3
	ble	.L08057D34
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080F9F68
	.size func_08057CF4, .-func_08057CF4

@ ------------------------------------------------------------
@ func_08057DFC  @ ROM 0x057DFC  (2086 bytes, 872 ins)  [Stan: func_0805806C @ 0805806C]
@   refs: 0x080E6DA0, 0x080E6DAC, 0x08311B84, 0x084AE370, 0x084B4FE0, 0x084C2E1C, 0x084C30F8, 0x084C339C ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08057DFC
	.type func_08057DFC, %function
func_08057DFC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	mov	sl, r0
	adds	r6, r1, #0
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	str	r2, [sp, #0x18]
	add	r1, sp, #0x14
	movs	r0, #0x1e
	movs	r2, #1
	movs	r5, #0
	movs	r4, #0
	strh	r0, [r1]
	strh	r2, [r1, #2]
	mov	r0, sl
	bl	func_080084E4
	ldr	r0, [pc, #0x3e8]
	mov	r1, sl
	str	r0, [r1, #4]
	str	r6, [r1, #8]
	str	r4, [r1, #0xc]
	movs	r0, #4
	bl	func_080005D4
	mov	r8, r0
	add	r0, sp, #0xc
	bl	func_08008364
	add	r6, sp, #0x10
	adds	r0, r6, #0
	bl	func_08007714
	mov	r2, sl
	ldr	r0, [r2, #0xc]
	str	r0, [sp]
	add	r0, sp, #0xc
	str	r0, [sp, #4]
	str	r6, [sp, #8]
	mov	r0, r8
	movs	r1, #0
	movs	r2, #0x1f
	movs	r3, #0
	bl	func_08050A4C
	mov	r1, sl
	str	r0, [r1, #0x10]
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	mov	r0, sl
	adds	r0, #0x14
	movs	r1, #1
	bl	func_08008B5C
	mov	r0, sl
	adds	r0, #0x18
	movs	r1, #0
	bl	func_08008B5C
	mov	r0, sl
	adds	r0, #0x1c
	movs	r1, #2
	bl	func_08008B5C
	movs	r2, #0x20
	add	r2, sl
	mov	r8, r2
	ldr	r1, [pc, #0x37c]
	mov	r0, r8
	bl	func_0805E410
	mov	r0, sl
	adds	r0, #0x50
	ldr	r1, [pc, #0x374]
	bl	func_0805E410
	mov	r0, sl
	adds	r0, #0x80
	str	r0, [sp, #0x1c]
	ldr	r1, [pc, #0x36c]
	bl	func_0805E410
	mov	r1, sl
	adds	r1, #0xb0
	str	r1, [sp, #0x20]
	ldr	r1, [pc, #0x364]
	ldr	r0, [sp, #0x20]
	bl	func_0805E410
	mov	r0, sl
	adds	r0, #0xe0
	ldr	r1, [pc, #0x35c]
	bl	func_0805E410
	movs	r2, #0x88
	lsls	r2, r2, #1
	add	r2, sl
	mov	sb, r2
	ldr	r1, [pc, #0x350]
	mov	r0, sb
	bl	func_0805E410
	movs	r7, #0xa0
	lsls	r7, r7, #1
	add	r7, sl
	ldr	r1, [pc, #0x348]
	adds	r0, r7, #0
	bl	func_0805E410
	movs	r0, #0xb8
	lsls	r0, r0, #1
	add	r0, sl
	str	r0, [sp, #0x24]
	ldr	r1, [pc, #0x33c]
	bl	func_0805E410
	movs	r6, #0xd0
	lsls	r6, r6, #1
	add	r6, sl
	ldr	r1, [pc, #0x334]
	adds	r0, r6, #0
	bl	func_0805E410
	movs	r0, #0xe8
	lsls	r0, r0, #1
	add	r0, sl
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r0, #0xf2
	lsls	r0, r0, #1
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r0, #0x81
	lsls	r0, r0, #2
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0x82
	lsls	r0, r0, #2
	add	r0, sl
	adds	r1, r6, #0
	ldr	r2, [pc, #0x2f4]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r0, #0x87
	lsls	r0, r0, #2
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r0, #0x8f
	lsls	r0, r0, #2
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0x90
	lsls	r0, r0, #2
	add	r0, sl
	adds	r1, r6, #0
	ldr	r2, [pc, #0x2c4]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r0, #0x95
	lsls	r0, r0, #2
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r0, #0x9d
	lsls	r0, r0, #2
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	adds	r1, r6, #0
	ldr	r2, [pc, #0x294]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r0, #0xa3
	lsls	r0, r0, #2
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r0, #0xab
	lsls	r0, r0, #2
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0xac
	lsls	r0, r0, #2
	add	r0, sl
	adds	r1, r6, #0
	ldr	r2, [pc, #0x264]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r0, #0xb1
	lsls	r0, r0, #2
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r0, #0xb9
	lsls	r0, r0, #2
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0xba
	lsls	r0, r0, #2
	add	r0, sl
	adds	r1, r6, #0
	ldr	r2, [pc, #0x234]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r0, #0xbf
	lsls	r0, r0, #2
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r0, #0xc7
	lsls	r0, r0, #2
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0xc8
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r0, #0xcd
	lsls	r0, r0, #2
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r0, #0xd5
	lsls	r0, r0, #2
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0xd6
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r0, #0xdb
	lsls	r0, r0, #2
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r0, #0xe3
	lsls	r0, r0, #2
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0xe4
	lsls	r0, r0, #2
	add	r0, sl
	mov	r1, sb
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r0, #0xe9
	lsls	r0, r0, #2
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r0, #0xf1
	lsls	r0, r0, #2
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0xf2
	lsls	r0, r0, #2
	add	r0, sl
	mov	r1, sb
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r0, #0xf7
	lsls	r0, r0, #2
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r0, #0xff
	lsls	r0, r0, #2
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0x80
	lsls	r0, r0, #3
	add	r0, sl
	mov	r1, sb
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r0, [pc, #0x128]
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	ldr	r0, [pc, #0x114]
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0x87
	lsls	r0, r0, #3
	add	r0, sl
	mov	r1, sb
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r0, [pc, #0x100]
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	ldr	r0, [pc, #0xec]
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0x8e
	lsls	r0, r0, #3
	add	r0, sl
	adds	r1, r7, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r0, [pc, #0xd8]
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	movs	r1, #0
	strb	r1, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	ldr	r0, [pc, #0xc4]
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0x95
	lsls	r0, r0, #3
	add	r0, sl
	adds	r1, r7, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r0, [pc, #0xb0]
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	ldr	r0, [pc, #0x9c]
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0x9c
	lsls	r0, r0, #3
	add	r0, sl
	adds	r1, r7, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r0, [pc, #0x88]
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	ldr	r0, [pc, #0x74]
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0xa3
	lsls	r0, r0, #3
	add	r0, sl
	adds	r1, r7, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	b	.L08058274
	.word	0x080E6DA0
	.word	0x084B4FE0
	.word	0x084C2E1C
	.word	0x084C339C
	.word	0x084C30F8
	.word	0x084C3FAC
	.word	0x084C4E84
	.word	0x084C630C
	.word	0x084AE370
	.word	0x08311B84
	.word	0x00000762
	.word	0x0000073E
	.word	0x0000074A
	.word	0x00000756
	.word	0x0000076E
	.word	0x00000414
	.word	0x00000434
	.word	0x0000044C
	.word	0x0000046C
	.word	0x00000484
	.word	0x000004A4
	.word	0x000004BC
	.word	0x000004DC
	.word	0x000004F4
	.word	0x00000514
.L08058274:
	bl	func_0805E568
	ldr	r0, [pc, #0x30c]
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	ldr	r0, [pc, #0x2f8]
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0xaa
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r1, [sp, #0x24]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r0, [pc, #0x2e4]
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	ldr	r0, [pc, #0x2d0]
	add	r0, sl
	strb	r5, [r0]
	movs	r0, #0xb1
	lsls	r0, r0, #3
	add	r0, sl
	adds	r1, r6, #0
	ldr	r2, [pc, #0x2c8]
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r0, [pc, #0x2c0]
	add	r0, sl
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	ldr	r0, [pc, #0x2ac]
	add	r0, sl
	strb	r5, [r0]
	movs	r5, #0xb8
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r5, #0xb9
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_08007130
	str	r4, [r5, #4]
	movs	r5, #0xba
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r5, #0xbb
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_08007130
	str	r4, [r5, #4]
	movs	r5, #0xbc
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r5, #0xbd
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_08007130
	str	r4, [r5, #4]
	movs	r5, #0xbe
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r5, #0xbf
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_08007130
	str	r4, [r5, #4]
	movs	r5, #0xc0
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r5, #0xc1
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_08007130
	adds	r0, r5, #0
	bl	func_08007374
	str	r0, [r5, #4]
	movs	r5, #0xc2
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #7
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r5, #0xc3
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_08007130
	adds	r0, r5, #0
	bl	func_08007374
	str	r0, [r5, #4]
	movs	r5, #0xc4
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_08007130
	adds	r0, r5, #0
	bl	func_08007374
	str	r0, [r5, #4]
	movs	r5, #0xc5
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r5, #0xc6
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r5, #0xc7
	lsls	r5, r5, #3
	add	r5, sl
	adds	r0, r5, #0
	bl	func_08007130
	str	r4, [r5, #4]
	movs	r4, #0xc8
	lsls	r4, r4, #3
	add	r4, sl
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r4, #0xc9
	lsls	r4, r4, #3
	add	r4, sl
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r4, #0xca
	lsls	r4, r4, #3
	add	r4, sl
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xcb
	lsls	r0, r0, #3
	add	r0, sl
	movs	r7, #3
.L08058470:
	adds	r6, r0, #0
	bl	func_0800787C
	adds	r0, r6, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r6, #4]
	adds	r4, r6, #0
	adds	r4, #8
	movs	r5, #1
	movs	r1, #0x18
	adds	r1, r1, r6
	mov	sb, r1
	subs	r7, #1
	mov	r8, r7
.L08058490:
	adds	r0, r4, #0
	bl	func_08007130
	movs	r2, #0
	str	r2, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r5, r0
	bne	.L08058490
	movs	r7, #0
	adds	r5, r6, #0
	adds	r5, #0xc
.L080584AC:
	lsls	r4, r7, #3
	adds	r4, r4, r6
	adds	r4, #8
	ldr	r1, [r5]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r5]
	adds	r5, #8
	adds	r7, #1
	cmp	r7, #1
	bls	.L080584AC
	mov	r0, sb
	mov	r7, r8
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r7, r1
	bne	.L08058470
	movs	r0, #0x8e
	lsls	r0, r0, #5
	add	r0, sl
	ldr	r1, [pc, #0xc4]
	str	r1, [r0]
	movs	r4, #0
	str	r4, [r0, #4]
	str	r4, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	str	r4, [r0, #0x18]
	mov	r2, sl
	ldr	r0, [r2, #8]
	ldr	r1, [pc, #0xb4]
	adds	r0, r0, r1
	bl	func_08057CDC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08058510
	mov	r2, sl
	ldr	r0, [r2, #8]
	ldr	r1, [pc, #0xa0]
	adds	r0, r0, r1
	movs	r1, #0
	movs	r2, #1
	bl	func_08057C20
.L08058510:
	ldr	r0, [pc, #0x98]
	add	r0, sl
	mov	r2, sp
	ldrb	r2, [r2, #0x18]
	strb	r2, [r0]
	mov	r0, sl
	ldr	r1, [r0, #8]
	ldr	r2, [pc, #0x90]
	adds	r0, r1, r2
	ldr	r2, [r0]
	ldr	r0, [pc, #0x8c]
	add	r0, sl
	str	r2, [r0]
	ldr	r0, [pc, #0x8c]
	add	r0, sl
	str	r2, [r0]
	ldr	r2, [pc, #0x88]
	add	r2, sl
	ldr	r3, [pc, #0x88]
	adds	r1, r1, r3
	ldr	r0, [r1]
	lsls	r0, r0, #0xd
	lsrs	r0, r0, #0xf
	str	r0, [r2]
	ldr	r1, [pc, #0x80]
	cmp	r0, r1
	ble	.L08058548
	str	r1, [r2]
.L08058548:
	ldr	r0, [pc, #0x7c]
	add	r0, sl
	strh	r4, [r0]
	ldr	r0, [pc, #0x7c]
	add	r0, sl
	strh	r4, [r0]
	movs	r0, #0x88
	lsls	r0, r0, #5
	add	r0, sl
	strh	r4, [r0]
	mov	r1, sl
	ldr	r0, [r1, #8]
	adds	r0, r0, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	ldr	r1, [pc, #0x64]
	add	r1, sl
	strh	r0, [r1]
	cmp	r0, #2
	bne	.L080585DC
	mov	r2, sl
	ldr	r0, [r2, #8]
	ldr	r1, [pc, #0x5c]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1f
	ldr	r1, [pc, #0x54]
	add	r1, sl
	b	.L080585E2
	.word	0x052C0000
	.word	0x054C0000
	.word	0x05640000
	.word	0x05840000
	.word	0x091C0000
	.word	0x059C0000
	.word	0x05BC0000
	.word	0x6DAC0000
	.word	0x2C1C080E
	.word	0x11080000
	.word	0x1AA80000
	.word	0x10F00000
	.word	0x10F40000
	.word	0x10F80000
	.word	0x2C480000
	.word	0x869F0000
	.word	0x10E80001
	.word	0x10FE0000
	.word	0x10FC0000
	.word	0x2C4A0000
	.word	0x10EE0000
	.byte	0x00
	.byte	0x00
.L080585DC:
	ldr	r1, [pc, #0x44]
	add	r1, sl
	movs	r0, #0
.L080585E2:
	strb	r0, [r1]
	ldr	r0, [pc, #0x40]
	add	r0, sl
	movs	r1, #0
	strb	r1, [r0]
	ldr	r0, [pc, #0x3c]
	add	r0, sl
	strb	r1, [r0]
	ldr	r0, [pc, #0x3c]
	add	r0, sl
	strh	r1, [r0]
	ldr	r1, [pc, #0x38]
	add	r1, sl
	movs	r0, #2
	strb	r0, [r1]
	mov	r2, sl
	ldr	r0, [r2, #8]
	adds	r0, #0x14
	bl	func_08009C44
	ldr	r1, [pc, #0x2c]
	add	r1, sl
	str	r0, [r1]
	mov	r0, sl
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000010EE
	.word	0x00001107
	.word	0x00001106
	.word	0x00001104
	.word	0x00001109
	.word	0x000011BC
	.size func_08057DFC, .-func_08057DFC

@ ------------------------------------------------------------
@ func_0805863C  @ ROM 0x05863C  (3786 bytes, 506 ins)  [Stan: func_080588AC @ 080588AC]
@   refs: 0x080587BC, 0x08058D74, 0x08059220, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805863C
	.type func_0805863C, %function
func_0805863C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x24
	str	r0, [sp, #0x1c]
	adds	r6, r1, #0
	adds	r0, r6, #0
	bl	func_0800872C
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xa8]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xc
	bl	func_08009308
	str	r4, [sp, #4]
	ldr	r0, [r6, #0x10]
	movs	r1, #0x75
	bl	func_08050BDC
	movs	r4, #0
	add	r0, sp, #8
	mov	sl, r0
	movs	r5, #0
.L08058696:
	movs	r0, #0x2c
	adds	r2, r4, #0
	muls	r2, r0, r2
	adds	r2, r6, r2
	ldr	r0, [r6, #8]
	lsls	r3, r4, #3
	adds	r0, r0, r3
	ldr	r1, [pc, #0x80]
	adds	r0, r0, r1
	ldrb	r1, [r0]
	ldr	r7, [pc, #0x80]
	adds	r0, r2, r7
	strh	r1, [r0]
	ldr	r0, [r6, #8]
	adds	r0, r0, r3
	ldr	r1, [pc, #0x78]
	adds	r0, r0, r1
	ldrb	r1, [r0]
	subs	r7, #3
	adds	r0, r2, r7
	strb	r1, [r0]
	ldr	r0, [r6, #8]
	adds	r0, r0, r3
	ldr	r1, [pc, #0x6c]
	adds	r0, r0, r1
	ldrb	r1, [r0]
	adds	r7, #1
	adds	r0, r2, r7
	strb	r1, [r0]
	ldr	r0, [r6, #8]
	adds	r0, r0, r3
	ldr	r1, [pc, #0x60]
	adds	r0, r0, r1
	ldrh	r1, [r0]
	ldr	r3, [pc, #0x60]
	adds	r0, r2, r3
	strh	r1, [r0]
	adds	r7, #0xc
	adds	r2, r2, r7
	strh	r5, [r2]
	adds	r4, #1
	cmp	r4, #3
	ble	.L08058696
	adds	r0, r6, #0
	bl	func_0805C554
	ldr	r1, [r6, #8]
	ldr	r3, [pc, #0x48]
	adds	r1, r1, r3
	ldrb	r2, [r1]
	movs	r0, #0x41
	rsbs	r0, r0, #0
	ands	r0, r2
	strb	r0, [r1]
	ldr	r1, [r6, #8]
	adds	r1, r1, r3
	ldrb	r2, [r1]
	movs	r0, #0x7f
	ands	r0, r2
	strb	r0, [r1]
	ldr	r1, [pc, #0x34]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0805874C
	ldr	r2, [pc, #0x2c]
	adds	r1, r6, r2
	movs	r0, #0xd
	strh	r0, [r1]
	b	.L0805877E
	.word	0x4FC00000
	.word	0x2C2A080E
	.word	0x112C0000
	.word	0x2C280000
	.word	0x2C290000
	.word	0x2C2C0000
	.word	0x11340000
	.word	0x2C4A0000
	.word	0x11080000
	.word	0x11040000
	.byte	0x00
	.byte	0x00
.L0805874C:
	adds	r0, r6, #0
	bl	func_08059A24
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_08059D6C
	adds	r0, r6, #0
	bl	func_0805A17C
	ldr	r0, [sp, #4]
	ldr	r1, [pc, #0x4c]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
.L0805877E:
	ldr	r3, [pc, #0x34]
	adds	r0, r6, r3
	movs	r4, #0
	ldrsh	r0, [r0, r4]
	cmp	r0, #0xd
	bne	.L0805878C
	b	.L08058BDC
.L0805878C:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	ldr	r7, [pc, #0x18]
	adds	r0, r6, r7
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	cmp	r0, #0xb
	bls	.L080587A6
	b	.L08058BC0
.L080587A6:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	lsrs	r1, r1, #2
	movs	r0, r0
	.word	0x00001104
	.word	0x080587BC
	.word	0x080587EC
	.word	0x08058810
	.word	0x08058A5C
	.word	0x08058A5C
	.word	0x08058A5C
	.word	0x08058AE4
	.word	0x08058B64
	.word	0x08058A9C
	.word	0x08058A9C
	.word	0x08058A9C
	.word	0x08058AE4
	.word	0x08058B18
	.word	0x68019801
	.word	0x43084248
	.word	0x29000FC1
	.word	0xE1E1D000
	.word	0x18B04A02
	.word	0x4B028001
	.word	0xE17E18F1
	.word	0x000010EA
	.word	0x00001104
	.word	0x19354C0F
	.word	0x28007828
	.word	0x1C30D11E
	.word	0xF856F7B0
	.word	0x40082104
	.word	0xD0372800
	.word	0xF7B01C30
	.word	0x466AF879
	.word	0x013F27C4
	.word	0x80111C39
	.word	0x1C308001
	.word	0xF870F7B0
	.word	0x4B04466A
	.word	0x80111C19
	.word	0x20018181
	.word	0xE1B77028
	.word	0x00001106
	.word	0x00001F49
	.word	0xF7B01C30
	.word	0x2104F837
	.word	0x06004008
	.word	0x2C000E04
	.word	0xE1A9D000
	.word	0xF7B01C30
	.word	0x466AF857
	.word	0x017F27F2
	.word	0x80111C39
	.word	0x1C308001
	.word	0xF84EF7B0
	.word	0x4B03466A
	.word	0x80111C19
	.word	0x702C8181
	.word	0x0000E196
	.word	0x00001D41
	.word	0xF7B01C30
	.word	0x2140F81B
	.word	0x28004008
	.word	0x4C04D016
	.word	0x88011930
	.word	0x5FC02700
	.word	0xDD032800
	.word	0xE0023901
	.word	0x000010EA
	.word	0x4A042104
	.word	0x800118B0
	.word	0x301C1C30
	.word	0xF7B021CB
	.word	0xE01CF953
	.word	0x000010EA
	.word	0xF7AF1C30
	.word	0x2180FFFD
	.word	0x28004008
	.word	0x4B04D013
	.word	0x880118F0
	.word	0x5F002400
	.word	0xDC032803
	.word	0xE0023101
	.word	0x000010EA
	.word	0x4F0C2100
	.word	0x800119F0
	.word	0x301C1C30
	.word	0xF7B021CB
	.word	0x4908F935
	.word	0x22001870
	.word	0x28045E80
	.word	0x2400D036
	.word	0xF7AF1C30
	.word	0x2110FFDF
	.word	0x28004008
	.word	0x2401D004
	.word	0x0000E022
	.word	0x000010EA
	.word	0xF7AF1C30
	.word	0x2120FFD3
	.word	0x28004008
	.word	0x2401D002
	.word	0xE0154264
	.word	0xF7AF1C30
	.word	0x0A00FFC9
	.word	0x40012101
	.word	0xD0012900
	.word	0xE00B240A
	.word	0xF7AF1C30
	.word	0x0A00FFBF
	.word	0x40012102
	.word	0xD0012900
	.word	0x4264240A
	.word	0xD0092C00
	.word	0x1C211C30
	.word	0xFDCCF000
	.word	0x301C1C30
	.word	0xF7B021CB
	.word	0xE11DF8F9
	.word	0xF7AF1C30
	.word	0x2102FFA5
	.word	0x28004008
	.word	0x1C30D010
	.word	0x21C6301C
	.word	0xF8ECF7B0
	.word	0x18F14B03
	.word	0x70082000
	.word	0x19314C02
	.word	0x0000E050
	.word	0x00001109
	.word	0x00001104
	.word	0x1C302400
	.word	0xFF8CF7AF
	.word	0x40082108
	.word	0xD10C2800
	.word	0xF7AF1C30
	.word	0x2101FF85
	.word	0x28004008
	.word	0x4F17D006
	.word	0x210019F0
	.word	0x28045E40
	.word	0x2401D100
	.word	0xD1002C00
	.word	0x1C30E0EC
	.word	0x21C5301C
	.word	0xF8C2F7B0
	.word	0x01522288
	.word	0x200018B1
	.word	0x4B0E8008
	.word	0x230318F2
	.word	0x880C8810
	.word	0x80081900
	.word	0x3B01322C
	.word	0xDAF72B00
	.word	0x017F2788
	.word	0x210019F0
	.word	0x28005E40
	.word	0x4A06DD10
	.word	0x200018B1
	.word	0x4B057008
	.word	0x200718F1
	.word	0xE0C78008
	.word	0x000010EA
	.word	0x00001136
	.word	0x00001109
	.word	0x00001104
	.word	0x19314C04
	.word	0x70082000
	.word	0x19F14F03
	.word	0x80082002
	.word	0x0000E0B6
	.word	0x00001109
	.word	0x00001104
	.word	0xF0001C30
	.word	0x4908FDD3
	.word	0x78001870
	.word	0xD0002802
	.word	0x4A06E0A8
	.word	0x780018B0
	.word	0xD10B2800
	.word	0x18F14B04
	.word	0x80082005
	.word	0x0000E09E
	.word	0x00001109
	.word	0x0000110A
	.word	0x00001104
	.word	0x19314C01
	.word	0x0000E01E
	.word	0x00001104
	.word	0xF0001C30
	.word	0x4F08FDB3
	.word	0x780019F0
	.word	0xD0002802
	.word	0x4906E088
	.word	0x78001870
	.word	0xD10B2800
	.word	0x18B14A04
	.word	0x8008200A
	.word	0x0000E07E
	.word	0x00001109
	.word	0x0000110A
	.word	0x00001104
	.word	0x18F14B03
	.word	0x80082001
	.word	0xF0011C30
	.word	0xE06FFB4F
	.word	0x00001104
	.word	0x490A9801
	.word	0x2201300C
	.word	0xF7B02301
	.word	0x1C30FC47
	.word	0xFF28F7AF
	.word	0x99016882
	.word	0xF07A6912
	.word	0x4C04FAE5
	.word	0x88081931
	.word	0x80083001
	.word	0x0000E058
	.word	0x00000889
	.word	0x00001104
	.word	0x68019801
	.word	0x43084248
	.word	0xDB4D2800
	.word	0x4F0C68B0
	.word	0x218819C0
	.word	0x18750149
	.word	0x5EA92200
	.word	0x43612432
	.word	0xFDDEF041
	.word	0x18F24B07
	.word	0x5FE82700
	.word	0x43611C01
	.word	0x1A406810
	.word	0x48046010
	.word	0x200D1831
	.word	0xE0338008
	.word	0x00001AA8
	.word	0x000010F0
	.word	0x00001104
	.word	0x68019801
	.word	0x43084248
	.word	0x2B000FC3
	.word	0x68B0D126
	.word	0x18404911
	.word	0x22407801
	.word	0x70014311
	.word	0x46529302
	.word	0x93049203
	.word	0x9C076013
	.word	0x99026023
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFA96F07A
	.word	0x29009901
	.word	0xF000D101
	.word	0x6888FCA5
	.word	0x1C0868C2
	.word	0xF07A2103
	.word	0xF000FA8B
	.word	0x0000FC9D
	.word	0x00002C4A
.L08058BC0:
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_0805A268
	adds	r0, r6, #0
	bl	func_0805A4B8
	ldr	r7, [pc, #0x174]
	adds	r0, r6, r7
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	cmp	r0, #0xd
	beq	.L08058BDC
	b	.L0805878C
.L08058BDC:
	adds	r0, r6, #0
	bl	func_0800872C
	movs	r2, #0xc1
	lsls	r2, r2, #3
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	movs	r5, #0
	str	r5, [r4, #4]
	movs	r3, #0xc3
	lsls	r3, r3, #3
	adds	r4, r6, r3
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	str	r5, [r4, #4]
	movs	r7, #0xc4
	lsls	r7, r7, #3
	adds	r4, r6, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	str	r5, [r4, #4]
	movs	r0, #0xc9
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	str	r5, [r4, #4]
	movs	r1, #0xb9
	lsls	r1, r1, #3
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r2, #0xbb
	lsls	r2, r2, #3
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r3, #0xbd
	lsls	r3, r3, #3
	adds	r4, r6, r3
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	subs	r7, #0x28
	adds	r4, r6, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r0, #0xc7
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	adds	r0, r6, #0
	bl	func_0805A850
	adds	r0, r6, #0
	bl	func_0805AA5C
	adds	r0, r6, #0
	bl	func_0805B0D4
	adds	r0, r6, #0
	adds	r0, #0x18
	movs	r1, #0x21
	bl	func_08008B74
	ldr	r0, [sp, #4]
	ldr	r1, [pc, #0x98]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	ldr	r1, [pc, #0x78]
	adds	r0, r6, r1
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	mov	r3, sp
	adds	r3, #0x14
	str	r3, [sp, #0x20]
	cmp	r0, #0x1d
	bne	.L08058CDE
	b	.L080590E2
.L08058CDE:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	movs	r4, #0
	adds	r0, r6, #0
	bl	func_080088D4
	movs	r1, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L08058D0C
	ldr	r4, [pc, #0x50]
	adds	r0, r6, r4
	ldrb	r1, [r0]
	movs	r0, #2
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r0, r0, #0
	lsrs	r4, r0, #0x1f
.L08058D0C:
	cmp	r4, #0
	beq	.L08058D2E
	ldr	r7, [pc, #0x38]
	adds	r2, r6, r7
	ldrb	r1, [r2]
	movs	r0, #1
	eors	r1, r0
	strb	r1, [r2]
	movs	r0, #1
	ands	r1, r0
	cmp	r1, #0
	beq	.L08058D50
	adds	r0, r6, #0
	adds	r0, #0x1c
	movs	r1, #0xb8
	bl	func_08008B74
.L08058D2E:
	ldr	r1, [pc, #0x1c]
	adds	r0, r6, r1
	ldrb	r1, [r0]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L08058D50
	adds	r0, r6, #0
	bl	func_0805B97C
	b	.L080590D4
	.word	0x00001104
	.word	0x00000889
	.word	0x00001107
.L08058D50:
	ldr	r2, [pc, #0x18]
	adds	r0, r6, r2
	ldrh	r0, [r0]
	subs	r0, #0xd
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0xf
	bls	.L08058D62
	b	.L080590CE
.L08058D62:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x00001104
	.word	0x08058D74
	.word	0x08058DB4
	.word	0x08058E04
	.word	0x08058E04
	.word	0x08058E04
	.word	0x08058E04
	.word	0x08058E04
	.word	0x08058E04
	.word	0x08058E04
	.word	0x08058E04
	.word	0x08058E30
	.word	0x08058EC4
	.word	0x08058F54
	.word	0x08058F80
	.word	0x08058FFC
	.word	0x0805908C
	.word	0x080590B8
	.word	0x68019801
	.word	0x43084248
	.word	0x29000FC1
	.word	0xE184D000
	.word	0x18F04B07
	.word	0x4C077001
	.word	0x78001930
	.word	0xD10D2800
	.word	0xF7F76930
	.word	0x4F04FF07
	.word	0x201619F1
	.word	0x0000E174
	.word	0x00001109
	.word	0x000010EE
	.word	0x00001104
	.word	0x21756930
	.word	0xFEF2F7F7
	.word	0x18314801
	.word	0x0000E164
	.word	0x00001104
	.word	0xF0001C30
	.word	0x4A07FBFF
	.word	0x780818B1
	.word	0xD0002802
	.word	0x2000E15B
	.word	0x69307008
	.word	0xFEE4F7F7
	.word	0x18F14B02
	.word	0x0000E150
	.word	0x00001109
	.word	0x00001104
	.word	0x19314C1C
	.word	0x19F04F1C
	.word	0x60088800
	.word	0x1831481B
	.word	0x18B04A1B
	.word	0x60088800
	.word	0x18F14B1A
	.word	0x19303C40
	.word	0x60088800
	.word	0x19F137A4
	.word	0x18B03258
	.word	0x60088800
	.word	0x18F03B10
	.word	0xF0416800
	.word	0x3454FEE1
	.word	0x60081931
	.word	0xF0001C30
	.word	0x3FC7FBC9
	.word	0x780019F0
	.word	0xD0002802
	.word	0x480DE125
	.word	0x88081831
	.word	0x80083001
	.word	0x18B14A0B
	.word	0x80082078
	.word	0x18F24B0A
	.word	0x20027811
	.word	0x70104308
	.word	0x0000E115
	.word	0x000011C4
	.word	0x0000112C
	.word	0x000011C8
	.word	0x00001158
	.word	0x000011CC
	.word	0x00001104
	.word	0x000010E6
	.word	0x00001107
	.word	0x19314C1B
	.word	0x38018808
	.word	0x80082400
	.word	0x28000400
	.word	0xE0FADD00
	.word	0x00BF2782
	.word	0x491619F0
	.word	0xFB60F005
	.word	0x00892190
	.word	0x49141870
	.word	0xFB5AF005
	.word	0x0092229E
	.word	0x491218B0
	.word	0xFB54F005
	.word	0x009B23AC
	.word	0x491018F0
	.word	0xFB4EF005
	.word	0x19F037E0
	.word	0xF005490E
	.word	0x490EFB49
	.word	0x80041870
	.word	0x301C1C30
	.word	0x4B0C2203
	.word	0x800A18F1
	.word	0x3A013902
	.word	0xDAFA2A00
	.word	0xF7AF21B9
	.word	0xE0C7FE21
	.word	0x000010E6
	.word	0x00000766
	.word	0x00000742
	.word	0x0000074E
	.word	0x0000075A
	.word	0x00000772
	.word	0x000010DC
	.word	0x000010E4
	.word	0xF0031C30
	.word	0x2803FBAD
	.word	0x4F06DD08
	.word	0x207819F1
	.word	0x48058008
	.word	0x88081831
	.word	0x80083001
	.word	0xF0011C30
	.word	0xE0AAFD73
	.word	0x000010E6
	.word	0x00001104
	.word	0x18B14A16
	.word	0x38018808
	.word	0x04008008
	.word	0xDD002800
	.word	0x4B13E09D
	.word	0x780018F0
	.word	0xD1112801
	.word	0x19304C11
	.word	0x5FC02700
	.word	0xD10B2802
	.word	0x480F68B2
	.word	0x78101812
	.word	0x43082180
	.word	0x490D7010
	.word	0x68001870
	.word	0xFE72F041
	.word	0x18F24B0B
	.word	0x20FD7811
	.word	0x21004008
	.word	0x4C097010
	.word	0x70011930
	.word	0x19F14F08
	.word	0x0000E076
	.word	0x000010E6
	.word	0x000010EE
	.word	0x000010DE
	.word	0x00002C4A
	.word	0x000011BC
	.word	0x00001107
	.word	0x00001109
	.word	0x00001104
	.word	0x1833481C
	.word	0x1870491C
	.word	0x5E802200
	.word	0x4350222C
	.word	0x314E1830
	.word	0x88001840
	.word	0x4C186018
	.word	0x27871933
	.word	0x19F0017F
	.word	0x5F002400
	.word	0x18304350
	.word	0x88001840
	.word	0x37EC6018
	.word	0x4C1219F3
	.word	0x27001930
	.word	0x43505FC0
	.word	0x18401830
	.word	0x60188800
	.word	0x1833480E
	.word	0x19303402
	.word	0x5FC02700
	.word	0x18304350
	.word	0x88001840
	.word	0x1C306018
	.word	0xFAD4F000
	.word	0x18704908
	.word	0x28027800
	.word	0x4A07D131
	.word	0xE02B18B1
	.word	0x000011C4
	.word	0x000010DE
	.word	0x000011C8
	.word	0x000010E2
	.word	0x000011D0
	.word	0x00001109
	.word	0x00001104
	.word	0x49089801
	.word	0x2201300C
	.word	0xF7B02301
	.word	0x1C30F973
	.word	0xFC54F7AF
	.word	0x99016882
	.word	0xF07A6912
	.word	0x4B02F811
	.word	0xE00B18F1
	.word	0x00000889
	.word	0x00001104
	.word	0x68019801
	.word	0x43084248
	.word	0xDB042800
	.word	0x19314C41
	.word	0x30018808
	.byte	0x08
	.byte	0x80
.L080590CE:
	adds	r0, r6, #0
	bl	func_0805B97C
.L080590D4:
	ldr	r7, [pc, #0xf4]
	adds	r0, r6, r7
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	cmp	r0, #0x1d
	beq	.L080590E2
	b	.L08058CDE
.L080590E2:
	adds	r0, r6, #0
	bl	func_0800872C
	movs	r2, #0
	mov	sb, r2
	movs	r3, #0xcd
	lsls	r3, r3, #3
	adds	r7, r6, r3
	ldr	r0, [pc, #0xdc]
	adds	r4, r6, r0
	movs	r1, #0xcc
	lsls	r1, r1, #3
	adds	r5, r6, r1
	movs	r2, #3
	mov	r8, r2
.L08059100:
	ldr	r1, [r4]
	adds	r0, r5, #0
	bl	func_080073E8
	mov	r3, sb
	str	r3, [r4]
	ldr	r1, [r4, #8]
	adds	r0, r7, #0
	bl	func_080073E8
	mov	r0, sb
	str	r0, [r4, #8]
	adds	r7, #0x18
	adds	r4, #0x18
	adds	r5, #0x18
	movs	r1, #1
	rsbs	r1, r1, #0
	add	r8, r1
	mov	r2, r8
	cmp	r2, #0
	bge	.L08059100
	movs	r3, #0xc1
	lsls	r3, r3, #3
	adds	r4, r6, r3
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r7, #0xc3
	lsls	r7, r7, #3
	adds	r4, r6, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r0, #0xc4
	lsls	r0, r0, #3
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r2, [pc, #0x64]
	adds	r1, r6, r2
	ldr	r0, [pc, #0x64]
	strh	r0, [r1]
	adds	r0, r6, #0
	bl	func_08059A24
	adds	r0, r6, #0
	movs	r1, #1
	bl	func_08059D6C
	ldr	r3, [pc, #0x58]
	adds	r0, r6, r3
	movs	r4, #0
	ldrsh	r1, [r0, r4]
	movs	r0, #0x2c
	muls	r0, r1, r0
	adds	r0, r6, r0
	ldr	r7, [pc, #0x4c]
	adds	r1, r0, r7
	ldr	r2, [pc, #0x4c]
	adds	r0, r0, r2
	ldrh	r1, [r1]
	ldrh	r0, [r0]
	adds	r3, r1, #0
	muls	r3, r0, r3
	adds	r1, r3, #0
	ldr	r4, [pc, #0x44]
	adds	r0, r6, r4
	strh	r1, [r0]
	ldr	r0, [sp, #4]
	ldr	r1, [pc, #0x40]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	subs	r7, #0x32
	b	.L080594B2
	.word	0x11040000
	.word	0x06640000
	.word	0x10EA0000
	.word	0xFFFF0000
	.word	0x10DE0000
	.word	0x11360000
	.word	0x11340000
	.word	0x10FE0000
	.word	0x08890000
	.byte	0x00
	.byte	0x00
.L080591F0:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	ldr	r2, [pc, #0x18]
	adds	r0, r6, r2
	ldrh	r0, [r0]
	subs	r0, #0x1d
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #7
	bls	.L0805920E
	b	.L080594A2
.L0805920E:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x00001104
	.word	0x08059220
	.word	0x08059240
	.word	0x0805926C
	.word	0x080592C4
	.word	0x080593EC
	.word	0x08059420
	.word	0x0805944C
	.word	0x08059480
	.word	0x080594A2
	.word	0x68019801
	.word	0x43084248
	.word	0x2C000FC4
	.word	0xE128D000
	.word	0xF7F76930
	.word	0x4B03FCC9
	.word	0x700418F0
	.word	0x19314C02
	.word	0x0000E105
	.word	0x00001109
	.word	0x00001104
	.word	0x19F14F10
	.word	0x18B04A10
	.word	0x5EC02300
	.word	0x60083001
	.word	0xF0001C30
	.word	0x4C0DF9C3
	.word	0x78001930
	.word	0xD0002802
	.word	0x3FD2E109
	.word	0x220019F1
	.word	0x80082008
	.word	0x01492188
	.word	0x80021870
	.word	0x18B14A06
	.word	0x8008203C
	.word	0x18F14B05
	.word	0x0000E0DF
	.word	0x000011D4
	.word	0x000010FC
	.word	0x00001109
	.word	0x000010E6
	.word	0x00001104
	.word	0xF7AF1C30
	.word	0x2101FB05
	.word	0x28004008
	.word	0x4C13D01C
	.word	0x21001930
	.word	0x4F128001
	.word	0x210019F0
	.word	0x2C005E44
	.word	0x4B10D112
	.word	0x371818F2
	.word	0x200019F3
	.word	0x68105E19
	.word	0x60101840
	.word	0x4288490C
	.word	0x6011DD00
	.word	0x1C30801C
	.word	0x21BA301C
	.word	0xFC34F7AF
	.word	0x18754905
	.word	0x22008829
	.word	0x28005EA8
	.word	0x1E48DD0A
	.word	0xE0C08028
	.word	0x00001102
	.word	0x000010E6
	.word	0x000010F8
	.word	0x0001869F
	.word	0x18F44B1A
	.word	0x5FE02700
	.word	0xDD392800
	.word	0x301C1C30
	.word	0xF7AF21BA
	.word	0x8820FC17
	.word	0x80203801
	.word	0x18314814
	.word	0x30016808
	.word	0x4A136008
	.word	0xDD004290
	.word	0x2288600A
	.word	0x18B10152
	.word	0x30018808
	.word	0x23008008
	.word	0x21055EC8
	.word	0xF98AF077
	.word	0x28000400
	.word	0x4C0BD108
	.word	0x880A1931
	.word	0x5FC82700
	.word	0xDD012800
	.word	0x80081E50
	.word	0x18704906
	.word	0x4A068801
	.word	0x800118B0
	.word	0x0000E083
	.word	0x000010FE
	.word	0x000010F8
	.word	0x0001869F
	.word	0x00001102
	.word	0x000010E6
	.word	0x4C0968B3
	.word	0x68021930
	.word	0x19DB4F08
	.word	0x40024808
	.word	0x68180092
	.word	0x40084907
	.word	0x60184310
	.word	0x8028201E
	.word	0x18314805
	.word	0x0000E04B
	.word	0x000010F8
	.word	0x00002C48
	.word	0x0001FFFF
	.word	0xFFF80003
	.word	0x00001104
	.word	0x18B14A09
	.word	0x38018808
	.word	0x80082400
	.word	0x28000400
	.word	0x6930DD51
	.word	0xF7F72175
	.word	0x4B04FBEB
	.word	0x700418F0
	.word	0x19314C03
	.word	0x0000E02D
	.word	0x000010E6
	.word	0x00001109
	.word	0x00001104
	.word	0xF0001C30
	.word	0x4F07F8F1
	.word	0x780019F0
	.word	0xD1382802
	.word	0xF7AF1C30
	.word	0x2101FA4F
	.word	0x28004008
	.word	0x4802D031
	.word	0xE0141831
	.word	0x00001109
	.word	0x00001104
	.word	0x490A9801
	.word	0x2201300C
	.word	0xF7AF2301
	.word	0x1C30FF93
	.word	0xFA74F7AF
	.word	0x99016882
	.word	0xF0796912
	.word	0x4A04FE31
	.word	0x880818B1
	.word	0x80083001
	.word	0x0000E015
	.word	0x00000889
	.word	0x00001104
	.word	0x68019801
	.word	0x43084248
	.word	0xDB0A2800
	.word	0x18F04B1E
	.word	0x31018801
	.word	0x68B08001
	.word	0x19004C1C
	.word	0xF7FE2101
	.byte	0x09
	.byte	0xFC
.L080594A2:
	adds	r0, r6, #0
	movs	r1, #1
	bl	func_0805A268
	adds	r0, r6, #0
	bl	func_0805A4B8
	ldr	r7, [pc, #0x54]
.L080594B2:
	adds	r0, r6, r7
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	cmp	r0, #0x24
	beq	.L080594BE
	b	.L080591F0
.L080594BE:
	movs	r0, #0
	str	r0, [sp, #8]
	mov	r2, sl
	str	r2, [sp, #0x14]
	ldr	r3, [sp, #0x20]
	str	r0, [r3, #4]
	str	r0, [r2]
	ldr	r4, [sp, #0x1c]
	str	r0, [r4]
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L080594E2
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080594E2:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080594F4
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080594F4:
	ldr	r0, [sp, #0x1c]
	add	sp, #0x24
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001104
	.word	0x00002C1C
	.size func_0805863C, .-func_0805863C

@ ------------------------------------------------------------
@ func_08059510  @ ROM 0x059510  (236 bytes, 111 ins)  [Stan: func_08059780 @ 08059780]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08059510
	.type func_08059510, %function
func_08059510:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r0, #0x88
	lsls	r0, r0, #5
	adds	r1, r5, r0
	movs	r0, #0
	strh	r0, [r1]
	movs	r3, #0
	ldr	r2, [pc, #0x70]
	adds	r4, r5, r2
	ldr	r7, [pc, #0x70]
	adds	r2, r5, r7
.L0805952A:
	movs	r7, #0
	ldrsh	r0, [r4, r7]
	cmp	r3, r0
	beq	.L0805953A
	ldrh	r0, [r2]
	ldrh	r7, [r1]
	adds	r0, r0, r7
	strh	r0, [r1]
.L0805953A:
	adds	r2, #0x2c
	adds	r3, #1
	cmp	r3, #3
	ble	.L0805952A
	ldr	r0, [pc, #0x58]
	adds	r2, r5, r0
	movs	r1, #0x88
	lsls	r1, r1, #5
	adds	r0, r5, r1
	movs	r3, #0
	ldrsh	r1, [r0, r3]
	movs	r0, #0x32
	muls	r1, r0, r1
	ldr	r0, [r2]
	subs	r0, r0, r1
	movs	r1, #0x32
	bl	func_080D0692
	adds	r2, r0, #0
	cmp	r2, #0x63
	ble	.L08059566
	movs	r2, #0x63
.L08059566:
	ldr	r7, [pc, #0x2c]
	adds	r0, r5, r7
	movs	r3, #0
	ldrsh	r1, [r0, r3]
	movs	r0, #0x2c
	muls	r0, r1, r0
	adds	r0, r5, r0
	adds	r7, #0x4c
	adds	r0, r0, r7
	ldrh	r3, [r0]
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	cmp	r0, r2
	bne	.L08059586
	cmp	r6, #0
	bgt	.L080595BA
.L08059586:
	cmp	r3, #0
	bne	.L080595A0
	cmp	r6, #0
	bge	.L080595A0
	lsls	r0, r2, #0x10
	lsrs	r3, r0, #0x10
	b	.L080595BC
	.word	0x000010EA
	.word	0x00001136
	.word	0x000010F0
.L080595A0:
	lsls	r0, r3, #0x10
	asrs	r0, r0, #0x10
	adds	r0, r0, r6
	lsls	r0, r0, #0x10
	lsrs	r3, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, r2
	ble	.L080595B4
	lsls	r0, r2, #0x10
	lsrs	r3, r0, #0x10
.L080595B4:
	lsls	r0, r3, #0x10
	cmp	r0, #0
	bge	.L080595BC
.L080595BA:
	movs	r3, #0
.L080595BC:
	ldr	r2, [pc, #0x3c]
	adds	r0, r5, r2
	movs	r7, #0
	ldrsh	r1, [r0, r7]
	movs	r0, #0x2c
	muls	r0, r1, r0
	adds	r0, r5, r0
	ldr	r1, [pc, #0x34]
	adds	r0, r0, r1
	strh	r3, [r0]
	movs	r7, #0x88
	lsls	r7, r7, #5
	adds	r2, r5, r7
	ldrh	r1, [r2]
	lsls	r0, r3, #0x10
	asrs	r0, r0, #0x10
	adds	r1, r0, r1
	strh	r1, [r2]
	ldr	r1, [pc, #0x20]
	adds	r4, r5, r1
	subs	r7, #0x10
	adds	r3, r5, r7
	movs	r1, #0
	ldrsh	r2, [r2, r1]
	movs	r1, #0x32
	muls	r2, r1, r2
	ldr	r1, [r3]
	subs	r1, r1, r2
	str	r1, [r4]
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000010EA
	.word	0x00001136
	.word	0x000010F4
	.size func_08059510, .-func_08059510

@ ------------------------------------------------------------
@ func_08059608  @ ROM 0x059608  (1048 bytes, 47 ins)  [Stan: func_08059878 @ 08059878]
@   refs: 0x08059668
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08059608
	.type func_08059608, %function
func_08059608:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	ldr	r0, [r7, #0x10]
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
	adds	r1, r7, #0
	adds	r1, #0x14
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bls	.L0805965A
	b	.L08059A12
.L0805965A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08059668
	.word	0x08059684
	.word	0x08059A12
	.word	0x08059A12
	.word	0x080596A6
	.word	0x08059A12
	.word	0x08059A12
	.word	0x08059A12
	.word	0x187C4905
	.word	0x28007820
	.word	0x6938D108
	.word	0xFA2AF7F7
	.word	0x70202003
	.word	0x0000E1BB
	.word	0x00001109
	.word	0x70202002
	.word	0x4B05E1B5
	.word	0x782518FC
	.word	0xD1072D05
	.word	0xF7F76938
	.word	0x2001FA25
	.word	0xE1AA7020
	.word	0x00001109
	.word	0xD1542D04
	.word	0xF7F76938
	.word	0x2600FA59
	.word	0x70232303
	.word	0x193A4C05
	.word	0x5F112400
	.word	0xD0212907
	.word	0xDC052907
	.word	0xD0082902
	.word	0x0000E195
	.word	0x00001104
	.word	0xD02D290E
	.word	0xD0312914
	.word	0x2801E18D
	.word	0x4902D106
	.word	0x70061878
	.word	0xE1868013
	.word	0x0000110A
	.word	0xD0002802
	.word	0x4B03E181
	.word	0x200118F9
	.word	0x80157008
	.word	0x0000E17B
	.word	0x0000110A
	.word	0xD1072801
	.word	0x19384C02
	.word	0x20087006
	.word	0xE1708010
	.word	0x0000110A
	.word	0xD0002802
	.word	0x4903E16B
	.word	0x21011878
	.word	0x20097001
	.word	0xE1648010
	.word	0x0000110A
	.word	0xD00B2801
	.word	0xD0002802
	.word	0xE001E15D
	.word	0xD1022801
	.word	0x80102015
	.word	0x2802E157
	.word	0xE154D000
	.word	0x8010200F
	.word	0x2D03E151
	.word	0xE14ED000
	.word	0x70202005
	.word	0x18F84B06
	.word	0x38028800
	.word	0x14000400
	.word	0xD900281F
	.word	0x0080E143
	.word	0x18404902
	.word	0x46876800
	.word	0x00001104
	.word	0x0805979C
	.word	0x0805981C
	.word	0x08059834
	.word	0x08059840
	.word	0x08059A12
	.word	0x08059A12
	.word	0x0805984C
	.word	0x08059864
	.word	0x08059888
	.word	0x08059A12
	.word	0x08059A12
	.word	0x08059A12
	.word	0x08059A12
	.word	0x08059894
	.word	0x080598AC
	.word	0x080598D4
	.word	0x080598FC
	.word	0x08059928
	.word	0x08059958
	.word	0x08059990
	.word	0x080599C4
	.word	0x080599D0
	.word	0x08059A12
	.word	0x08059A12
	.word	0x08059A12
	.word	0x080599DC
	.word	0x08059A12
	.word	0x08059A12
	.word	0x08059A12
	.word	0x080599F0
	.word	0x08059A12
	.word	0x08059A12
	.word	0x08059A04
	.word	0x49026938
	.word	0x4B034A02
	.word	0x0000E0B8
	.word	0x080FA280
	.word	0x080FA294
	.word	0x080FA29C
	.word	0x49016938
	.word	0x0000E0D2
	.word	0x080FA2A4
	.word	0x49016938
	.word	0x0000E0D6
	.word	0x080FA2B4
	.word	0x49026938
	.word	0x4B034A02
	.word	0x0000E0A0
	.word	0x080FA2D0
	.word	0x080FA294
	.word	0x080FA29C
	.word	0x18784903
	.word	0x28007800
	.word	0x6938D106
	.word	0xE0B54901
	.word	0x000010EE
	.word	0x080FA2E4
	.word	0x49016938
	.word	0x0000E0B8
	.word	0x080FA30C
	.word	0x49016938
	.word	0x0000E0A8
	.word	0x080FA330
	.word	0x49026938
	.word	0x4B034A02
	.word	0x0000E07C
	.word	0x080FA344
	.word	0x080FA294
	.word	0x080FA29C
	.word	0x49066938
	.word	0x015B238E
	.word	0xF7F718FA
	.word	0x4C04F939
	.word	0x20101939
	.word	0x48038008
	.word	0xE0581839
	.word	0x080FA360
	.word	0x00001104
	.word	0x00001109
	.word	0x49066938
	.word	0x015B238E
	.word	0xF7F718FA
	.word	0x4C04F925
	.word	0x20111939
	.word	0x48038008
	.word	0xE0441839
	.word	0x080FA418
	.word	0x00001104
	.word	0x00001109
	.word	0x49076938
	.word	0x015B238E
	.word	0xF7F718FA
	.word	0x4C05F911
	.word	0x20781939
	.word	0x48048008
	.word	0x20121839
	.word	0x0000E02C
	.word	0x080FA454
	.word	0x0000117E
	.word	0x00001104
	.word	0x49086938
	.word	0x0164248E
	.word	0xF7F7193A
	.word	0x4806F8FB
	.word	0x203C1839
	.word	0x4B058008
	.word	0x201318F9
	.word	0x3CB78008
	.word	0xE0161939
	.word	0x080FA490
	.word	0x0000117E
	.word	0x00001104
	.word	0x49096938
	.word	0x015B238E
	.word	0xF7F718FA
	.word	0x4C07F8E3
	.word	0x20FF1939
	.word	0x48068008
	.word	0x20141839
	.word	0x4B058008
	.word	0x200318F9
	.word	0xE0487008
	.word	0x080FA4FC
	.word	0x0000117E
	.word	0x00001104
	.word	0x00001109
	.word	0x49086938
	.word	0x4B094A08
	.word	0x0164248E
	.word	0x2400193D
	.word	0x94019400
	.word	0xF7F79502
	.word	0x4805F909
	.word	0x20041839
	.word	0xE02E7008
	.word	0x080FA578
	.word	0x080FA588
	.word	0x080FA594
	.word	0x00001109
	.word	0x49016938
	.word	0x0000E00A
	.word	0x080FA5A8
	.word	0x49016938
	.word	0x0000E00E
	.word	0x080FA5C0
	.word	0x49036938
	.word	0x015B238E
	.word	0xF7F718FA
	.word	0xE012F8A1
	.word	0x080FA608
	.word	0x49036938
	.word	0x0164248E
	.word	0xF7F7193A
	.word	0xE008F897
	.word	0x080FA658
	.word	0x49066938
	.word	0x015B238E
	.word	0xF7F718FA
	.byte	0x8D
	.byte	0xF8
.L08059A12:
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FA688
	.size func_08059608, .-func_08059608

@ ------------------------------------------------------------
@ func_08059A24  @ ROM 0x059A24  (768 bytes, 349 ins)  [Stan: func_08059C94 @ 08059C94]
@   refs: 0x080F97CC, 0x080F97D0, 0x080F97D4, 0x080FA712
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08059A24
	.type func_08059A24, %function
func_08059A24:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xe0
	adds	r7, r0, #0
	add	r1, sp, #0xc
	movs	r0, #0
	str	r0, [sp, #0xc]
	strh	r0, [r1, #4]
	add	r1, sp, #0x14
	str	r0, [sp, #0x14]
	strh	r0, [r1, #4]
	add	r2, sp, #0x1c
	mov	sb, r2
	str	r0, [sp, #0x1c]
	strh	r0, [r2, #4]
	add	r1, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r1, #4]
	movs	r3, #0xd6
	lsls	r3, r3, #2
	adds	r5, r7, r3
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	movs	r4, #0xd7
	lsls	r4, r4, #2
	adds	r4, r4, r7
	mov	r8, r4
	lsls	r2, r2, #2
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x2c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x2c
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	mov	r5, r8
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	ldr	r5, [sp, #0x1c]
	movs	r6, #0xc1
	lsls	r6, r6, #3
	adds	r0, r7, r6
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x250]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x1c]
	movs	r2, #0
	mov	sl, r4
	cmp	r0, #0
	beq	.L08059AE2
	mov	r3, sb
	ldrh	r2, [r3, #4]
.L08059AE2:
	adds	r0, r5, #0
	bl	func_08008E6C
	movs	r4, #0
	mov	sb, r4
	movs	r6, #0
	mov	r5, r8
	str	r5, [sp, #0xd8]
	mov	r0, sp
	adds	r0, #0xd0
	str	r0, [sp, #0xd4]
	mov	r1, sp
	adds	r1, #0x50
	str	r1, [sp, #0xdc]
	movs	r2, #0xd6
	lsls	r2, r2, #2
	adds	r5, r7, r2
	mov	r8, sl
.L08059B06:
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_0805E5A4
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0xd8]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x2c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, r8
	mov	r1, r8
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0xc
	mov	r0, r8
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #0x14]
	movs	r1, #0xc0
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	add	r0, sb
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x1d4]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x14]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08059B62
	mov	r3, sp
	ldrh	r2, [r3, #0x18]
.L08059B62:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r0, [sp, #0x14]
	movs	r1, #0
	cmp	r0, #0
	beq	.L08059B74
	mov	r4, sp
	ldrh	r1, [r4, #0x18]
.L08059B74:
	lsrs	r0, r1, #5
	add	sb, r0
	adds	r6, #1
	cmp	r6, #3
	ble	.L08059B06
	ldr	r1, [pc, #0x1ac]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r5, [pc, #0x1a0]
	mov	r8, r5
	movs	r6, #0x80
	lsls	r6, r6, #4
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r6, #0
	bl	func_08008EC0
	ldr	r0, [pc, #0x194]
	mov	sb, r0
	adds	r0, r4, #0
	mov	r1, sb
	adds	r2, r6, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x188]
	adds	r0, r4, #0
	adds	r2, r6, #0
	bl	func_08008EC0
	adds	r0, r7, #0
	bl	func_08008920
	movs	r2, #0xf2
	lsls	r2, r2, #5
	adds	r1, r2, #0
	mov	r3, sl
	strh	r1, [r3]
	movs	r5, #0
	strh	r1, [r0]
	adds	r0, r7, #0
	bl	func_08008920
	ldr	r4, [pc, #0x168]
	adds	r1, r4, #0
	mov	r2, sl
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	adds	r0, r7, #0
	bl	func_08008920
	ldr	r3, [pc, #0x15c]
	adds	r1, r3, #0
	mov	r4, sl
	strh	r1, [r4]
	strh	r1, [r0, #0xc]
	adds	r0, r7, #0
	bl	func_08008920
	ldr	r2, [pc, #0x150]
	adds	r1, r2, #0
	strh	r1, [r4]
	strh	r1, [r0, #0xa]
	ldr	r0, [pc, #0x14c]
	ldr	r0, [r0]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	ldr	r2, [pc, #0x148]
	ldr	r2, [r2]
	bl	func_08008E6C
	ldr	r0, [pc, #0x144]
	mov	r1, r8
	adds	r2, r6, #0
	bl	func_08008EC0
	adds	r0, r7, #0
	bl	func_08008920
	strh	r5, [r4]
	strh	r5, [r0, #0x1c]
	adds	r0, r7, #0
	bl	func_08008920
	strh	r5, [r4]
	strh	r5, [r0, #0x1e]
	movs	r0, #3
	str	r0, [sp]
	str	r5, [sp, #4]
	str	r5, [sp, #8]
	mov	r0, sb
	movs	r1, #0
	movs	r2, #0
	movs	r3, #0x20
	bl	func_080510AC
	adds	r0, r7, #0
	bl	func_08008920
	strh	r5, [r4]
	strh	r5, [r0, #0x18]
	adds	r0, r7, #0
	bl	func_08008920
	strh	r5, [r4]
	strh	r5, [r0, #0x1a]
	adds	r0, r7, #0
	bl	func_08008920
	strh	r5, [r4]
	strh	r5, [r0, #0x14]
	adds	r0, r7, #0
	bl	func_08008920
	strh	r5, [r4]
	strh	r5, [r0, #0x16]
	ldr	r0, [pc, #0xf0]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r0, [pc, #0xe4]
	movs	r3, #0xf8
	lsls	r3, r3, #2
	adds	r6, r3, #0
	strh	r6, [r0]
	adds	r0, #2
	strh	r5, [r0]
	adds	r0, #2
	ldr	r4, [pc, #0xd8]
	mov	r8, r4
	strh	r4, [r0]
	movs	r0, #0xc3
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r1, [pc, #0x8c]
	adds	r0, r0, r1
	strh	r6, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0xb8]
	adds	r0, r0, r2
	strh	r5, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r3, [pc, #0xac]
	adds	r0, r0, r3
	mov	r4, r8
	strh	r4, [r0]
	movs	r4, #0
	mov	sb, r4
	movs	r5, #1
	mov	r8, r5
	movs	r6, #2
	add	r5, sp, #0xd0
.L08059CCA:
	ldr	r1, [pc, #0x9c]
	lsls	r0, r4, #1
	adds	r0, r0, r1
	ldrh	r1, [r0]
	strh	r6, [r5]
	ldr	r0, [sp, #0xd4]
	strh	r6, [r0, #2]
	ldr	r0, [r5]
	str	r1, [sp]
	mov	r1, sb
	str	r1, [sp, #4]
	mov	r2, r8
	str	r2, [sp, #8]
	add	r1, sp, #0x50
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E3D4
	movs	r3, #0xc2
	lsls	r3, r3, #3
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r0, r4, #2
	adds	r1, r1, r0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0x24]
	adds	r1, r1, r0
	ldr	r0, [sp, #0xdc]
	movs	r2, #0x80
	bl	func_08008E6C
	adds	r4, #1
	cmp	r4, #0x13
	ble	.L08059CCA
	add	sp, #0xe0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x05000200
	.word	0x06010000
	.word	0x06007FE0
	.word	0x0600E000
	.word	0x0600E800
	.word	0x0600F000
	.word	0x00005C43
	.word	0x00001D41
	.word	0x00005E42
	.word	0x080F97CC
	.word	0x080F97D0
	.word	0x00030003
	.word	0x080F97D4
	.word	0x05000040
	.word	0x00004218
	.word	0x05000202
	.word	0x05000204
	.word	0x080FA712
	.size func_08059A24, .-func_08059A24

@ ------------------------------------------------------------
@ func_08059D6C  @ ROM 0x059D6C  (1014 bytes, 408 ins)  [Stan: func_08059FE0 @ 08059FE0]
@   refs: 0x080F9FD6, 0x080FA73C, 0x080FA758, 0x080FA764, 0x084D7918, 0x084D7998, 0x084D8F38, 0x084D8FB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08059D6C
	.type func_08059D6C, %function
func_08059D6C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0xa4]
	add	sp, r4
	mov	r8, r0
	ldr	r0, [pc, #0xa0]
	add	r0, sp, r0
	str	r1, [r0]
	cmp	r1, #0
	bne	.L08059E38
	movs	r1, #0xb8
	lsls	r1, r1, #1
	add	r1, r8
	add	r0, sp, #0xc
	movs	r2, #0
	bl	func_0805E4D4
	add	r5, sp, #0x1c
	ldr	r4, [sp, #0x1c]
	movs	r0, #0xc9
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r6, [pc, #0x7c]
	adds	r1, r0, r6
	ldr	r0, [sp, #0x1c]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08059DB4
	ldrh	r2, [r5, #4]
.L08059DB4:
	adds	r0, r4, #0
	bl	func_08008E6C
	add	r4, sp, #0x14
	ldr	r5, [sp, #0x14]
	movs	r0, #0xc8
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x58]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x14]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08059DDA
	ldrh	r2, [r4, #4]
.L08059DDA:
	adds	r0, r5, #0
	bl	func_08008E6C
	ldr	r4, [pc, #0x48]
	movs	r0, #0xc2
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r3, [pc, #0x3c]
	adds	r1, r1, r3
	adds	r0, r4, #0
	movs	r2, #0x80
	bl	func_08008E6C
	ldr	r4, [pc, #0x34]
	movs	r0, #0xc4
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r1, r0, #0
	lsls	r1, r1, #5
	adds	r1, r1, r6
	adds	r0, r4, #0
	movs	r2, #0x20
	bl	func_08008E6C
	b	.L08059E74
	.word	0xFFFFF490
	.word	0x00000B54
	.word	0x05000200
	.word	0x06010000
	.word	0x084D8F38
	.word	0x06010A00
	.word	0x084D8FB8
.L08059E38:
	ldr	r4, [pc, #0xdc]
	movs	r0, #0xc2
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r7, [pc, #0xd0]
	adds	r1, r1, r7
	adds	r0, r4, #0
	movs	r2, #0x80
	bl	func_08008E6C
	ldr	r4, [pc, #0xc8]
	movs	r0, #0xc4
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0xb8]
	adds	r1, r1, r0
	adds	r0, r4, #0
	movs	r2, #0x20
	bl	func_08008E6C
.L08059E74:
	ldr	r4, [pc, #0xb0]
	add	r4, r8
	ldr	r1, [pc, #0xb0]
	add	r1, sp, r1
	ldr	r2, [pc, #0xb0]
	add	r2, sp, r2
	str	r1, [r2]
	mov	r3, sp
	adds	r3, #0x30
	ldr	r7, [pc, #0xac]
	add	r7, sp, r7
	str	r3, [r7]
	movs	r0, #0xb4
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r1, [pc, #0xa4]
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r2, [pc, #0xa0]
	add	r2, sp, r2
	movs	r3, #0xb6
	lsls	r3, r3, #4
	add	r3, sp, r3
	str	r2, [r3]
	movs	r7, #0xcd
	lsls	r7, r7, #2
	add	r7, sp, r7
	ldr	r0, [pc, #0x94]
	add	r0, sp, r0
	str	r7, [r0]
	ldr	r1, [pc, #0x90]
	add	r1, sp, r1
	ldr	r2, [pc, #0x90]
	add	r2, sp, r2
	str	r1, [r2]
	movs	r3, #2
	mov	sl, r3
	ldr	r7, [pc, #0x8c]
	mov	sb, r7
	ldr	r6, [pc, #0x8c]
	add	r6, sp, r6
	ldr	r5, [pc, #0x8c]
	add	r5, sp, r5
	movs	r7, #3
.L08059ECC:
	ldr	r0, [pc, #0x5c]
	add	r0, sp, r0
	movs	r1, #0xc
	strh	r1, [r0]
	mov	r3, sl
	ldr	r2, [pc, #0x58]
	add	r2, sp, r2
	ldr	r2, [r2]
	strh	r3, [r2, #2]
	ldr	r0, [r0]
	add	r1, sp, #0x30
	movs	r2, #0
	bl	func_0804E5C8
	ldrh	r0, [r4, #0x20]
	cmp	r0, #0x27
	bhi	.L08059F5C
	adds	r1, r0, #0
	movs	r0, #0xd
	muls	r1, r0, r1
	ldr	r0, [pc, #0x60]
	adds	r1, r1, r0
	movs	r3, #0xc
	strh	r3, [r6]
	mov	r0, sl
	strh	r0, [r6, #2]
	ldr	r0, [r6]
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	add	r1, sp, #0x30
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	b	.L08059F84
	.word	0x084D7918
	.word	0x06010A00
	.word	0x084D7998
	.word	0x05000200
	.word	0x0000110C
	.word	0x00000B34
	.word	0x00000B6C
	.word	0x00000B68
	.word	0x00000B5C
	.word	0x00000B44
	.word	0x00000B58
	.word	0x00000B48
	.word	0x00000B64
	.word	0x06002800
	.word	0x00000B38
	.word	0x00000B3C
	.word	0x080F9FD6
.L08059F5C:
	ldr	r0, [pc, #0xe4]
	add	r0, r8
	ldr	r0, [r0]
	bl	func_0809AC2C
	movs	r3, #0xc
	strh	r3, [r5]
	mov	r1, sl
	strh	r1, [r5, #2]
	ldr	r1, [r5]
	str	r0, [sp]
	movs	r2, #0
	str	r2, [sp, #4]
	movs	r3, #1
	str	r3, [sp, #8]
	adds	r0, r1, #0
	add	r1, sp, #0x30
	movs	r3, #0
	bl	func_0804E780
.L08059F84:
	ldr	r1, [pc, #0xc0]
	add	r1, sp, r1
	ldr	r0, [r1]
	mov	r1, sb
	movs	r2, #0xc0
	lsls	r2, r2, #2
	bl	func_08008E6C
	movs	r2, #0xc0
	lsls	r2, r2, #2
	add	sb, r2
	subs	r7, #1
	adds	r4, #0x2c
	cmp	r7, #0
	bge	.L08059ECC
	movs	r4, #0x20
	movs	r5, #2
	movs	r7, #0
	movs	r0, #0xb4
	lsls	r0, r0, #4
	add	r0, sp, r0
	strh	r4, [r0]
	ldr	r3, [pc, #0x98]
	add	r3, sp, r3
	ldr	r3, [r3]
	strh	r5, [r3, #2]
	ldr	r0, [r0]
	add	r1, sp, #0x334
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r1, [pc, #0x8c]
	movs	r6, #1
	ldr	r0, [pc, #0x8c]
	add	r0, sp, r0
	strh	r4, [r0]
	movs	r2, #0xb6
	lsls	r2, r2, #4
	add	r2, sp, r2
	ldr	r2, [r2]
	strh	r5, [r2, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	str	r7, [sp, #4]
	str	r6, [sp, #8]
	add	r1, sp, #0x334
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	ldr	r1, [pc, #0x6c]
	movs	r2, #0x80
	lsls	r2, r2, #4
	ldr	r3, [pc, #0x6c]
	add	r3, sp, r3
	ldr	r0, [r3]
	bl	func_08008E6C
	ldr	r0, [pc, #0x64]
	add	r0, sp, r0
	strh	r4, [r0]
	ldr	r1, [pc, #0x64]
	add	r1, sp, r1
	ldr	r1, [r1]
	strh	r5, [r1, #2]
	ldr	r0, [r0]
	ldr	r2, [pc, #0x50]
	add	r2, sp, r2
	ldr	r1, [r2]
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r3, [pc, #0x50]
	add	r3, sp, r3
	ldr	r3, [r3]
	cmp	r3, #0
	bne	.L0805A074
	ldr	r2, [pc, #0x4c]
	ldr	r1, [pc, #0x4c]
	add	r1, sp, r1
	ldr	r0, [pc, #0x48]
	add	r0, sp, r0
	strh	r4, [r0]
	strh	r5, [r1, #2]
	ldr	r0, [r0]
	str	r2, [sp]
	str	r7, [sp, #4]
	str	r6, [sp, #8]
	ldr	r7, [pc, #0x24]
	add	r7, sp, r7
	ldr	r1, [r7]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	b	.L0805A09C
	.word	0x000011BC
	.word	0x00000B68
	.word	0x00000B5C
	.word	0x080FA73C
	.word	0x00000B44
	.word	0x06004000
	.word	0x00000B58
	.word	0x00000B48
	.word	0x00000B64
	.word	0x00000B54
	.word	0x080FA758
	.word	0x00000B4C
.L0805A074:
	ldr	r2, [pc, #0xec]
	movs	r1, #0xb5
	lsls	r1, r1, #4
	add	r1, sp, r1
	movs	r0, #0xb5
	lsls	r0, r0, #4
	add	r0, sp, r0
	strh	r4, [r0]
	strh	r5, [r1, #2]
	ldr	r0, [r0]
	str	r2, [sp]
	str	r7, [sp, #4]
	str	r6, [sp, #8]
	ldr	r2, [pc, #0xd8]
	add	r2, sp, r2
	ldr	r1, [r2]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
.L0805A09C:
	ldr	r1, [pc, #0xcc]
	movs	r4, #0x80
	lsls	r4, r4, #4
	ldr	r3, [pc, #0xc4]
	add	r3, sp, r3
	ldr	r0, [r3]
	adds	r2, r4, #0
	bl	func_08008E6C
	movs	r0, #1
	rsbs	r0, r0, #0
	ldr	r1, [pc, #0xbc]
	add	r1, r8
	adds	r2, r4, #0
	bl	func_08008EC0
	movs	r5, #0x85
	lsls	r5, r5, #6
	movs	r1, #0
	ldr	r7, [pc, #0xb0]
	add	r7, r8
	mov	ip, r7
.L0805A0C8:
	movs	r4, #0
	lsls	r0, r1, #1
	adds	r6, r5, #0
	adds	r6, #0x18
	adds	r1, #1
	mov	sb, r1
	adds	r1, r0, #6
	lsls	r1, r1, #6
	adds	r0, #7
	lsls	r0, r0, #6
	adds	r3, r5, #0
	adds	r3, #0xc
	mov	r7, ip
	adds	r2, r0, r7
	add	r1, ip
.L0805A0E6:
	adds	r0, r5, r4
	strh	r0, [r1]
	strh	r3, [r2]
	adds	r3, #1
	adds	r2, #2
	adds	r1, #2
	adds	r4, #1
	cmp	r4, #0xb
	ble	.L0805A0E6
	lsls	r0, r6, #0x10
	lsrs	r5, r0, #0x10
	mov	r1, sb
	cmp	r1, #3
	ble	.L0805A0C8
	movs	r4, #0
	ldr	r5, [pc, #0x68]
	add	r5, r8
	movs	r0, #0x88
	lsls	r0, r0, #6
	adds	r6, r0, #0
.L0805A10E:
	adds	r3, r4, #0
	cmp	r4, #0
	bge	.L0805A116
	adds	r3, #0x1f
.L0805A116:
	asrs	r3, r3, #5
	lsls	r2, r3, #5
	subs	r2, r4, r2
	lsls	r2, r2, #1
	adds	r0, r3, #4
	lsls	r0, r0, #6
	adds	r0, r2, r0
	adds	r0, r5, r0
	adds	r1, r4, r6
	strh	r1, [r0]
	adds	r3, #0xf
	lsls	r3, r3, #6
	adds	r2, r2, r3
	adds	r2, r5, r2
	movs	r1, #0x89
	lsls	r1, r1, #6
	adds	r0, r4, r1
	strh	r0, [r2]
	adds	r4, #1
	cmp	r4, #0x3f
	ble	.L0805A10E
	ldr	r0, [pc, #0x2c]
	add	r0, r8
	ldr	r1, [pc, #0x30]
	movs	r2, #0x80
	lsls	r2, r2, #4
	bl	func_08008E6C
	movs	r3, #0xb7
	lsls	r3, r3, #4
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FA764
	.word	0x00000B58
	.word	0x06004800
	.word	0x000008CA
	.word	0x000008D2
	.word	0x0600F000
	.size func_08059D6C, .-func_08059D6C

@ ------------------------------------------------------------
@ func_0805A17C  @ ROM 0x05A17C  (212 bytes, 101 ins)  [Stan: func_0805A3F0 @ 0805A3F0]
@   refs: 0x080FA860
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805A17C
	.type func_0805A17C, %function
func_0805A17C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0xc8]
	add	sp, r4
	ldr	r1, [pc, #0xc8]
	movs	r2, #0xb0
	lsls	r2, r2, #6
	movs	r0, #0
	bl	func_08008EC0
	ldr	r4, [pc, #0xc0]
	movs	r2, #0x80
	lsls	r2, r2, #4
	movs	r0, #0
	adds	r1, r4, #0
	bl	func_08008EC0
	movs	r2, #0
	ldr	r0, [pc, #0xb4]
	mov	r8, r0
	movs	r1, #0x80
	lsls	r1, r1, #6
	adds	r5, r1, #0
.L0805A1B0:
	movs	r3, #0
	lsls	r1, r2, #6
	lsls	r0, r2, #5
	adds	r2, #1
	adds	r0, r0, r5
	adds	r1, r1, r4
.L0805A1BC:
	strh	r0, [r1]
	adds	r0, #1
	adds	r1, #2
	adds	r3, #1
	cmp	r3, #0x1f
	bls	.L0805A1BC
	cmp	r2, #0x15
	bls	.L0805A1B0
	mov	r1, r8
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L0805A23E
	movs	r6, #0x81
	lsls	r6, r6, #4
	add	r6, sp, r6
	movs	r0, #0x20
	mov	sl, r0
	movs	r1, #2
	mov	sb, r1
	add	r5, sp, #0x10
	ldr	r7, [pc, #0x6c]
	ldr	r4, [pc, #0x78]
	add	r4, sp, r4
.L0805A1EA:
	mov	r0, sl
	strh	r0, [r6]
	mov	r1, sb
	strh	r1, [r6, #2]
	ldr	r0, [r6]
	adds	r1, r5, #0
	movs	r2, #0
	bl	func_0804E5C8
	mov	r0, r8
	adds	r0, #4
	mov	r8, r0
	subs	r0, #4
	ldm	r0!, {r1}
	mov	r0, sl
	strh	r0, [r4]
	mov	r0, sb
	strh	r0, [r4, #2]
	ldr	r0, [r4]
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	movs	r1, #1
	str	r1, [sp, #8]
	adds	r1, r5, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	adds	r0, r5, #0
	adds	r1, r7, #0
	movs	r2, #0x80
	lsls	r2, r2, #4
	bl	func_08008E6C
	movs	r0, #0x80
	lsls	r0, r0, #4
	adds	r7, r7, r0
	mov	r1, r8
	ldr	r0, [r1]
	cmp	r0, #0
	bne	.L0805A1EA
.L0805A23E:
	ldr	r3, [pc, #0x24]
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFF7E8
	.word	0x06008000
	.word	0x0600F800
	.word	0x080FA860
	.word	0x00000814
	.word	0x00000818
	.size func_0805A17C, .-func_0805A17C

@ ------------------------------------------------------------
@ func_0805A268  @ ROM 0x05A268  (306 bytes, 140 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805A268
	.type func_0805A268, %function
func_0805A268:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0xc
	adds	r5, r0, #0
	ldr	r0, [pc, #0x38]
	adds	r2, r5, r0
	movs	r0, #0
	strh	r0, [r2]
	cmp	r1, #0
	bne	.L0805A2B4
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r5, #0
	movs	r1, #0x10
	movs	r2, #4
	movs	r3, #0x14
	bl	func_0805A458
	ldr	r1, [pc, #0x20]
	adds	r0, r5, r1
	ldr	r0, [r0]
	str	r0, [sp]
	movs	r0, #0xa
	str	r0, [sp, #4]
	movs	r0, #0xc
	str	r0, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0x28
	movs	r2, #4
	movs	r3, #1
	bl	func_0805A3B0
	b	.L0805A324
	.word	0x000008B8
	.word	0x000010F4
.L0805A2B4:
	movs	r4, #0
	movs	r7, #1
	movs	r6, #8
.L0805A2BA:
	adds	r3, r4, #0
	adds	r3, #0xd
	str	r7, [sp]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #4
	bl	func_0805A458
	adds	r6, #0x10
	adds	r4, #1
	cmp	r4, #6
	ble	.L0805A2BA
	ldr	r1, [pc, #0xc8]
	adds	r0, r5, r1
	ldr	r0, [r0]
	str	r0, [sp]
	movs	r0, #5
	str	r0, [sp, #4]
	movs	r4, #0xa
	str	r4, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0x88
	movs	r2, #4
	movs	r3, #1
	bl	func_0805A3B0
	ldr	r1, [pc, #0xb0]
	adds	r0, r5, r1
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	str	r0, [sp]
	movs	r0, #4
	str	r0, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0xa0
	movs	r2, #0x78
	movs	r3, #2
	bl	func_0805A3B0
	ldr	r1, [pc, #0x98]
	adds	r0, r5, r1
	movs	r1, #0
	ldrsh	r2, [r0, r1]
	lsls	r2, r2, #4
	adds	r2, #0x30
	movs	r0, #2
	str	r0, [sp]
	adds	r0, r5, #0
	movs	r1, #0
	movs	r3, #0x14
	bl	func_0805A458
.L0805A324:
	ldr	r1, [pc, #0x80]
	adds	r0, r5, r1
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	adds	r0, #1
	str	r0, [sp]
	movs	r0, #1
	str	r0, [sp, #4]
	movs	r0, #0
	str	r0, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0x10
	movs	r2, #0x20
	movs	r3, #2
	bl	func_0805A3B0
	ldr	r0, [pc, #0x64]
	adds	r4, r5, r0
	movs	r1, #2
	mov	r8, r1
	movs	r6, #0x30
	movs	r7, #3
.L0805A350:
	movs	r1, #0x28
	ldrsh	r0, [r4, r1]
	str	r0, [sp]
	mov	r0, r8
	str	r0, [sp, #4]
	movs	r0, #0xb
	str	r0, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0x88
	adds	r2, r6, #0
	movs	r3, #2
	bl	func_0805A3B0
	movs	r1, #0x2a
	ldrsh	r0, [r4, r1]
	str	r0, [sp]
	mov	r0, r8
	str	r0, [sp, #4]
	movs	r0, #0xa
	str	r0, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0xc0
	adds	r2, r6, #0
	movs	r3, #2
	bl	func_0805A3B0
	adds	r6, #0x10
	subs	r7, #1
	adds	r4, #0x2c
	cmp	r7, #0
	bge	.L0805A350
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000010F8
	.word	0x000010FE
	.word	0x000010DE
	.word	0x000010FC
	.word	0x0000110C
	.size func_0805A268, .-func_0805A268

@ ------------------------------------------------------------
@ func_0805A3B0  @ ROM 0x05A3B0  (168 bytes, 80 ins)  [Stan: func_0805A63C @ 0805A63C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805A3B0
	.type func_0805A3B0, %function
func_0805A3B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	mov	sl, r0
	adds	r6, r1, #0
	str	r2, [sp, #4]
	mov	sb, r3
	ldr	r0, [sp, #0x28]
	mov	r8, r0
	ldr	r4, [sp, #0x2c]
	cmp	r4, #1
	ble	.L0805A3E6
	subs	r4, #1
	movs	r5, #0xa
	cmp	r4, #1
	ble	.L0805A3E2
.L0805A3D6:
	lsls	r0, r5, #2
	adds	r0, r0, r5
	lsls	r5, r0, #1
	subs	r4, #1
	cmp	r4, #1
	bgt	.L0805A3D6
.L0805A3E2:
	adds	r4, r5, #0
	b	.L0805A3E8
.L0805A3E6:
	movs	r4, #1
.L0805A3E8:
	movs	r7, #0
	cmp	r4, #0
	ble	.L0805A432
.L0805A3EE:
	cmp	r4, #1
	bne	.L0805A3F4
	movs	r7, #1
.L0805A3F4:
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_080D0680
	adds	r5, r0, #0
	cmp	r5, #0
	bne	.L0805A406
	cmp	r7, #0
	beq	.L0805A418
.L0805A406:
	mov	r1, sb
	str	r1, [sp]
	mov	r0, sl
	adds	r1, r6, #0
	ldr	r2, [sp, #4]
	adds	r3, r5, #0
	bl	func_0805A458
	movs	r7, #1
.L0805A418:
	adds	r6, #0x10
	adds	r0, r5, #0
	muls	r0, r4, r0
	mov	r1, r8
	subs	r1, r1, r0
	mov	r8, r1
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_080D0680
	adds	r4, r0, #0
	cmp	r4, #0
	bgt	.L0805A3EE
.L0805A432:
	ldr	r0, [sp, #0x30]
	cmp	r0, #0
	beq	.L0805A448
	mov	r1, sb
	str	r1, [sp]
	mov	r0, sl
	adds	r1, r6, #0
	ldr	r2, [sp, #4]
	ldr	r3, [sp, #0x30]
	bl	func_0805A458
.L0805A448:
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0805A3B0, .-func_0805A3B0

@ ------------------------------------------------------------
@ func_0805A458  @ ROM 0x05A458  (80 bytes, 40 ins)  [Stan: func_0805A6E4 @ 0805A6E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805A458
	.type func_0805A458, %function
func_0805A458:
	push	{r4, r5, r6, r7, lr}
	ldr	r4, [pc, #0x4c]
	adds	r6, r0, r4
	movs	r7, #0
	ldrsh	r5, [r6, r7]
	lsls	r5, r5, #3
	movs	r7, #0xe7
	lsls	r7, r7, #3
	adds	r4, r0, r7
	adds	r4, r4, r5
	strh	r1, [r4]
	movs	r1, #0
	ldrsh	r4, [r6, r1]
	lsls	r4, r4, #3
	ldr	r5, [pc, #0x34]
	adds	r1, r0, r5
	adds	r1, r1, r4
	strh	r2, [r1]
	movs	r7, #0
	ldrsh	r2, [r6, r7]
	lsls	r2, r2, #3
	ldr	r4, [pc, #0x2c]
	adds	r1, r0, r4
	adds	r1, r1, r2
	strh	r3, [r1]
	movs	r5, #0
	ldrsh	r1, [r6, r5]
	lsls	r1, r1, #3
	ldr	r7, [pc, #0x20]
	adds	r0, r0, r7
	adds	r0, r0, r1
	mov	r1, sp
	ldrh	r1, [r1, #0x14]
	strh	r1, [r0]
	ldrh	r0, [r6]
	adds	r0, #1
	strh	r0, [r6]
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000008B8
	.word	0x0000073A
	.word	0x0000073C
	.word	0x0000073E
	.size func_0805A458, .-func_0805A458

@ ------------------------------------------------------------
@ func_0805A4B8  @ ROM 0x05A4B8  (916 bytes, 397 ins)  [Stan: func_0805A744 @ 0805A744]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805A4B8
	.type func_0805A4B8, %function
func_0805A4B8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x68
	adds	r5, r0, #0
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
	ldr	r0, [pc, #0x7c]
	adds	r6, r5, r0
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	add	r7, sp, #0x3c
	cmp	r0, #0
	blt	.L0805A5CE
	movs	r2, #0xaa
	lsls	r2, r2, #3
	adds	r4, r5, r2
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	ldr	r4, [pc, #0x60]
	adds	r0, r5, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r7, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r0, r7, #0
	adds	r1, r7, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x1c
	adds	r0, r7, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r1, sp
	ldr	r4, [pc, #0x34]
	adds	r0, r5, r4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r2, sp
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	movs	r1, #0x1c
	cmp	r0, #3
	bgt	.L0805A566
	movs	r1, #0xc
.L0805A566:
	strh	r1, [r2]
	mov	r1, sp
	cmp	r0, #3
	bgt	.L0805A584
	movs	r2, #0
	ldrsh	r0, [r6, r2]
	lsls	r0, r0, #4
	adds	r0, #0x38
	b	.L0805A586
	.word	0x000010EA
	.word	0x00000554
	.word	0x00000564
.L0805A584:
	movs	r0, #0x80
.L0805A586:
	strh	r0, [r1, #2]
	movs	r3, #0xc8
	lsls	r3, r3, #3
	adds	r0, r5, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	movs	r4, #0xc9
	lsls	r4, r4, #3
	adds	r0, r5, r4
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r0, #1
	strb	r0, [r1, #0x18]
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805A5C6
	mov	r0, sp
	ldrh	r2, [r0, #0x20]
.L0805A5C6:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L0805A5CE:
	movs	r6, #0
	movs	r1, #0xd7
	lsls	r1, r1, #2
	adds	r1, r1, r5
	mov	sl, r1
	add	r2, sp, #0x5c
	mov	sb, r2
	movs	r3, #0xd6
	lsls	r3, r3, #2
	adds	r3, r3, r5
	mov	r8, r3
	mov	r4, sp
	str	r7, [sp, #0x64]
.L0805A5E8:
	mov	r0, r8
	adds	r1, r6, #0
	bl	func_0805E5A4
	mov	r7, r8
	ldr	r1, [r7]
	ldr	r3, [r1]
	ldrh	r2, [r7, #0xc]
	lsls	r2, r2, #2
	mov	r7, sl
	ldr	r0, [r7]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x64]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x1c
	ldr	r0, [sp, #0x64]
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r0, #0x10
	strh	r0, [r4]
	lsls	r0, r6, #4
	adds	r0, #0x30
	strh	r0, [r4, #2]
	movs	r7, #0xc1
	lsls	r7, r7, #3
	adds	r0, r5, r7
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	movs	r1, #0xc0
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r1, r6, #2
	adds	r0, r0, r1
	strh	r0, [r4, #6]
	movs	r0, #2
	strh	r0, [r4, #8]
	movs	r0, #1
	strb	r0, [r4, #0x18]
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805A66C
	mov	r7, sp
	ldrh	r2, [r7, #0x20]
.L0805A66C:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	adds	r6, #1
	cmp	r6, #3
	ble	.L0805A5E8
	ldr	r1, [pc, #0x120]
	ldr	r0, [sp, #0x5c]
	ands	r0, r1
	ldr	r1, [pc, #0x11c]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #5
	orrs	r0, r1
	ldr	r1, [pc, #0x118]
	ands	r0, r1
	ldr	r1, [pc, #0x118]
	ands	r0, r1
	ldr	r1, [pc, #0x118]
	ands	r0, r1
	ldr	r1, [pc, #0x118]
	ands	r0, r1
	ldr	r1, [pc, #0x118]
	ands	r0, r1
	ldr	r1, [pc, #0x118]
	ands	r0, r1
	adds	r1, #1
	orrs	r0, r1
	str	r0, [sp, #0x5c]
	movs	r1, #0xc3
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0xfc]
	mov	r3, sb
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0xf4]
	ands	r1, r0
	str	r1, [r3, #4]
	ldr	r2, [pc, #0xf4]
	adds	r1, r5, r2
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L0805A6E0
	b	.L0805A83C
.L0805A6E0:
	mov	r6, sb
	ldr	r4, [pc, #0xe4]
	adds	r7, r5, r4
	mov	r8, r2
.L0805A6E8:
	adds	r4, r5, r2
	movs	r0, #0
	ldrsh	r1, [r4, r0]
	lsls	r1, r1, #3
	ldr	r2, [pc, #0xd8]
	adds	r0, r5, r2
	adds	r0, r0, r1
	ldrh	r1, [r0]
	movs	r0, #3
	ands	r1, r0
	lsls	r1, r1, #0xa
	ldr	r2, [pc, #0xa0]
	ldr	r0, [r6, #4]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r6, #4]
	movs	r3, #0
	ldrsh	r1, [r4, r3]
	lsls	r1, r1, #3
	movs	r2, #0xe7
	lsls	r2, r2, #3
	adds	r0, r5, r2
	adds	r0, r0, r1
	movs	r3, #0
	ldrsh	r1, [r0, r3]
	ldr	r0, [pc, #0xb4]
	ands	r1, r0
	lsls	r1, r1, #0x10
	ldr	r0, [pc, #0xb0]
	ldr	r2, [sp, #0x5c]
	ands	r2, r0
	orrs	r2, r1
	movs	r0, #0
	ldrsh	r1, [r4, r0]
	lsls	r1, r1, #3
	ldr	r3, [pc, #0xa8]
	adds	r0, r5, r3
	adds	r0, r0, r1
	ldrb	r1, [r0]
	ldr	r0, [pc, #0xa4]
	ands	r2, r0
	orrs	r2, r1
	str	r2, [sp, #0x5c]
	movs	r1, #0xc2
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	movs	r2, #0
	ldrsh	r1, [r4, r2]
	lsls	r1, r1, #3
	adds	r1, r7, r1
	movs	r3, #0
	ldrsh	r1, [r1, r3]
	lsls	r1, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x80]
	ldr	r1, [r6, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r6, #4]
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	lsls	r0, r0, #3
	adds	r0, r7, r0
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	cmp	r0, #0x14
	beq	.L0805A7E4
	movs	r3, #0xc3
	lsls	r3, r3, #3
	adds	r0, r5, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x2c]
	mov	r4, sb
	ldr	r1, [r4, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r4, #4]
	b	.L0805A806
	.word	0xFFFFFCFF
	.word	0xFFFFF3FF
	.word	0xFFFFDFFF
	.word	0xFFFF3FFF
	.word	0xF1FFFFFF
	.word	0xEFFFFFFF
	.word	0xDFFFFFFF
	.word	0x3FFFFFFF
	.word	0xFFFF0FFF
	.word	0x0000FFFF
	.word	0x000008B8
	.word	0x0000073C
	.word	0x0000073E
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0x0000073A
	.word	0xFFFFFF00
	.word	0xFFFFFC00
.L0805A7E4:
	movs	r1, #0xc4
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x50]
	mov	r3, sb
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r3, #4]
.L0805A806:
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L0805A828
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [sp, #0x5c]
	str	r0, [r1]
	mov	r4, sb
	ldrh	r0, [r4, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L0805A828:
	mov	r0, r8
	adds	r1, r5, r0
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	mov	r2, r8
	lsls	r0, r0, #0x10
	cmp	r0, #0
	blt	.L0805A83C
	b	.L0805A6E8
.L0805A83C:
	add	sp, #0x68
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFF0FFF
	.size func_0805A4B8, .-func_0805A4B8

@ ------------------------------------------------------------
@ func_0805A850  @ ROM 0x05A850  (508 bytes, 199 ins)  [Stan: func_0805AB08 @ 0805AB08]
@   refs: 0x084B5284, 0x084B5324, 0x084B5354, 0x084B5384, 0x084B5C04, 0x084B5D64
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805A850
	.type func_0805A850, %function
func_0805A850:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	ldr	r1, [pc, #0x108]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r1, [pc, #0xfc]
	movs	r5, #0x80
	lsls	r5, r5, #5
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0xf4]
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0xec]
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r0, [pc, #0xe8]
	ldr	r2, [pc, #0xe8]
	adds	r1, r7, r2
	bl	func_080D07E4
	ldr	r0, [pc, #0xe4]
	ldr	r3, [pc, #0xe8]
	adds	r1, r7, r3
	bl	func_080D07E4
	ldr	r0, [pc, #0xe4]
	ldr	r2, [pc, #0xe4]
	adds	r1, r7, r2
	bl	func_080D07E4
	ldr	r0, [pc, #0xe0]
	ldr	r3, [pc, #0xe4]
	adds	r1, r7, r3
	bl	func_080D07E4
	ldr	r0, [pc, #0xe0]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	ldr	r0, [pc, #0xd8]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x80
	lsls	r2, r2, #2
	bl	func_08008E6C
	adds	r0, r7, #0
	bl	func_08008920
	mov	r2, sp
	movs	r3, #0xf2
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0xb4]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0xa8]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x9c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	movs	r1, #0
.L0805A912:
	movs	r0, #0
	mov	sb, r0
	lsls	r0, r1, #1
	lsls	r2, r1, #6
	mov	r8, r2
	adds	r3, r1, #1
	str	r3, [sp, #0x10]
	adds	r0, r0, r1
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x6c]
	adds	r1, r0, r1
	str	r1, [sp, #8]
	ldr	r2, [pc, #0x60]
	adds	r2, r0, r2
	str	r2, [sp, #0xc]
	ldr	r6, [pc, #0x40]
	add	r6, r8
	ldr	r5, [pc, #0x38]
	add	r5, r8
	ldr	r4, [pc, #0x30]
	add	r4, r8
	ldr	r3, [pc, #0x3c]
	adds	r3, r0, r3
	str	r3, [sp, #4]
	ldr	r1, [pc, #0x40]
	adds	r1, r1, r0
	mov	sl, r1
.L0805A948:
	ldr	r2, [sp, #4]
	adds	r0, r7, r2
	adds	r1, r4, #0
	movs	r2, #0xc
	bl	func_08008E6C
	mov	r3, sb
	cmp	r3, #0x12
	beq	.L0805A9AC
	mov	r1, sl
	adds	r0, r7, r1
	adds	r1, r5, #0
	movs	r2, #0xc
	bl	func_08008E6C
	b	.L0805A9BA
	.word	0x06007FE0
	.word	0x0600C800
	.word	0x0600D800
	.word	0x0600E800
	.word	0x084B5284
	.word	0x000008CA
	.word	0x084B5324
	.word	0x000009CA
	.word	0x084B5354
	.word	0x00000ACA
	.word	0x084B5D64
	.word	0x00000BCA
	.word	0x084B5384
	.word	0x084B5C04
	.word	0x00005943
	.word	0x00005B42
	.word	0x00005D41
.L0805A9AC:
	ldr	r2, [sp, #8]
	adds	r0, r7, r2
	ldr	r1, [pc, #0x98]
	add	r1, r8
	movs	r2, #0xc
	bl	func_08008E6C
.L0805A9BA:
	ldr	r3, [sp, #0xc]
	adds	r0, r7, r3
	adds	r1, r6, #0
	movs	r2, #0xc
	bl	func_08008E6C
	adds	r6, #0xc
	adds	r5, #0xc
	adds	r4, #0xc
	movs	r0, #6
	add	sb, r0
	mov	r1, sb
	cmp	r1, #0x1d
	ble	.L0805A948
	ldr	r1, [sp, #0x10]
	cmp	r1, #0x1f
	ble	.L0805A912
	movs	r4, #0
	ldr	r2, [pc, #0x70]
	adds	r0, r7, r2
	movs	r1, #0xc0
	lsls	r1, r1, #3
	strh	r1, [r0]
	ldr	r3, [pc, #0x68]
	adds	r0, r7, r3
	strh	r1, [r0]
	adds	r2, #4
	adds	r0, r7, r2
	strh	r1, [r0]
	adds	r3, #4
	adds	r0, r7, r3
	strh	r4, [r0]
	ldr	r1, [pc, #0x5c]
	adds	r0, r7, r1
	strh	r4, [r0]
	adds	r2, #6
	adds	r0, r7, r2
	strh	r4, [r0]
	adds	r3, #6
	adds	r0, r7, r3
	strh	r4, [r0]
	adds	r1, #6
	adds	r0, r7, r1
	strh	r4, [r0]
	adds	r2, #6
	adds	r0, r7, r2
	strh	r4, [r0]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x16]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1a]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0600D824
	.word	0x000010CA
	.word	0x000010CC
	.word	0x000010D2
	.size func_0805A850, .-func_0805A850

@ ------------------------------------------------------------
@ func_0805AA5C  @ ROM 0x05AA5C  (1656 bytes, 757 ins)  [Stan: func_0805AD14 @ 0805AD14]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805AA5C
	.type func_0805AA5C, %function
func_0805AA5C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x68
	mov	sl, r0
	bl	func_08008920
	mov	r2, sp
	ldr	r1, [pc, #0xcc]
	add	r1, sl
	ldrh	r1, [r1]
	strh	r1, [r2]
	strh	r1, [r0, #0x14]
	mov	r0, sl
	bl	func_08008920
	mov	r2, sp
	ldr	r1, [pc, #0xc0]
	add	r1, sl
	ldrh	r1, [r1]
	strh	r1, [r2]
	strh	r1, [r0, #0x18]
	mov	r0, sl
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0xb0]
	add	r3, sl
	ldrh	r1, [r3]
	strh	r1, [r2]
	strh	r1, [r0, #0x1c]
	ldr	r2, [pc, #0xac]
	add	r2, sl
	ldrh	r0, [r3]
	ldr	r1, [pc, #0xa8]
	ands	r1, r0
	ldrh	r0, [r2]
	cmp	r0, r1
	bne	.L0805AAB0
	b	.L0805AC38
.L0805AAB0:
	strh	r1, [r2]
	ldr	r1, [pc, #0xa0]
	add	r1, sl
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L0805AAC6
	movs	r0, #2
	strh	r0, [r1]
.L0805AAC6:
	ldrh	r0, [r2]
	subs	r0, #0x10
	movs	r1, #0xf8
	lsls	r1, r1, #1
	ands	r0, r1
	asrs	r2, r0, #3
	movs	r7, #0
	asrs	r0, r0, #8
	lsls	r0, r0, #0xb
	str	r0, [sp, #0x38]
	mov	r0, sp
	adds	r0, #4
	str	r0, [sp, #0x3c]
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #1
	str	r2, [sp, #0x34]
.L0805AAE8:
	mov	r0, sl
	bl	func_08008918
	ldr	r1, [pc, #0x64]
	add	r1, sl
	movs	r3, #0
	ldrsh	r2, [r1, r3]
	lsls	r1, r7, #1
	adds	r1, r1, r7
	adds	r1, r1, r2
	adds	r5, r0, #0
	lsls	r1, r1, #2
	add	r1, sl
	ldr	r4, [pc, #0x54]
	adds	r1, r1, r4
	lsls	r2, r7, #6
	ldr	r6, [sp, #0x38]
	adds	r2, r6, r2
	ldr	r0, [sp, #0x34]
	adds	r2, r0, r2
	ldr	r3, [pc, #0x48]
	adds	r2, r2, r3
	add	r0, sp, #4
	movs	r3, #4
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L0805AB60
	cmp	r1, #0
	beq	.L0805AB34
	adds	r0, r1, #0
	ldr	r1, [sp, #0x3c]
	ldm	r1!, {r2, r4, r6}
	stm	r0!, {r2, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805AB34:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	adds	r3, r7, #1
	str	r3, [sp, #0x64]
	b	.L0805AC30
	.word	0x000010CA
	.word	0x000010CC
	.word	0x000010CE
	.word	0x000010D4
	.word	0x0000FFF0
	.word	0x000010DA
	.word	0x000008CA
	.word	0x0600C800
.L0805AB60:
	str	r1, [sp, #0x60]
	movs	r0, #1
	str	r0, [sp, #0x18]
	ldr	r0, [r5]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x14]
	add	r1, sp, #0x18
	add	r0, sp, #0x14
	cmp	r4, #1
	bhs	.L0805AB7A
	adds	r0, r1, #0
.L0805AB7A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0805AB98
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0805AB9C
	mov	r0, sb
	bl	func_080D3378
	b	.L0805AB9C
.L0805AB98:
	movs	r0, #0
	mov	sb, r0
.L0805AB9C:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r2, [r5]
	mov	r3, r8
	adds	r6, r7, #1
	str	r6, [sp, #0x64]
	ldr	r7, [sp, #0x60]
	cmp	r2, r7
	beq	.L0805ABC8
.L0805ABAE:
	cmp	r3, #0
	beq	.L0805ABBE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805ABBE:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x60]
	cmp	r2, r0
	bne	.L0805ABAE
.L0805ABC8:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x18]
	cmp	r0, #1
	bne	.L0805ABE4
	cmp	r4, #0
	beq	.L0805ABE0
	adds	r0, r4, #0
	ldr	r1, [sp, #0x3c]
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805ABE0:
	adds	r4, #0x10
	b	.L0805AC0C
.L0805ABE4:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L0805AC0A
.L0805ABEC:
	cmp	r2, #0
	beq	.L0805ABFC
	adds	r0, r2, #0
	ldr	r1, [sp, #0x3c]
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805ABFC:
	movs	r6, #1
	rsbs	r6, r6, #0
	add	ip, r6
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L0805ABEC
.L0805AC0A:
	adds	r4, r2, #0
.L0805AC0C:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0805AC1C
.L0805AC16:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0805AC16
.L0805AC1C:
	cmp	r0, #0
	beq	.L0805AC24
	bl	func_080CFAE4
.L0805AC24:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0805AC30:
	ldr	r7, [sp, #0x64]
	cmp	r7, #0x13
	bgt	.L0805AC38
	b	.L0805AAE8
.L0805AC38:
	ldr	r2, [pc, #0xb0]
	add	r2, sl
	ldr	r0, [pc, #0xb0]
	add	r0, sl
	ldrh	r0, [r0]
	ldr	r1, [pc, #0xb0]
	ands	r1, r0
	ldrh	r0, [r2]
	cmp	r0, r1
	bne	.L0805AC4E
	b	.L0805AF30
.L0805AC4E:
	strh	r1, [r2]
	ldr	r1, [pc, #0xa4]
	add	r1, sl
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L0805AC64
	movs	r0, #2
	strh	r0, [r1]
.L0805AC64:
	ldrh	r0, [r2]
	adds	r3, r0, #0
	subs	r3, #0x10
	movs	r1, #0xf8
	lsls	r1, r1, #1
	ands	r3, r1
	asrs	r2, r3, #3
	subs	r0, #0x90
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #0x2f
	bls	.L0805AC7E
	b	.L0805ADDE
.L0805AC7E:
	movs	r7, #3
	asrs	r3, r3, #8
	str	r3, [sp, #0x5c]
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #1
	str	r2, [sp, #0x40]
	mov	r2, sp
	str	r2, [sp, #0x44]
.L0805AC90:
	mov	r0, sl
	bl	func_08008918
	ldr	r1, [pc, #0x60]
	add	r1, sl
	movs	r3, #0
	ldrsh	r2, [r1, r3]
	lsls	r1, r7, #1
	adds	r1, r1, r7
	adds	r1, r1, r2
	adds	r5, r0, #0
	lsls	r1, r1, #2
	add	r1, sl
	ldr	r4, [pc, #0x50]
	adds	r1, r1, r4
	ldr	r6, [sp, #0x5c]
	lsls	r2, r6, #0xb
	lsls	r0, r7, #6
	adds	r2, r2, r0
	ldr	r0, [sp, #0x40]
	adds	r2, r0, r2
	ldr	r3, [pc, #0x44]
	adds	r2, r2, r3
	mov	r0, sp
	movs	r3, #4
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L0805AD04
	cmp	r1, #0
	beq	.L0805ACDE
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r4, r6}
	stm	r0!, {r2, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805ACDE:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	adds	r3, r7, #1
	str	r3, [sp, #0x64]
	b	.L0805ADD4
	.word	0x10D20000
	.word	0x10CC0000
	.word	0xFFF00000
	.word	0x10D80000
	.word	0x0BCA0000
	.word	0xD8000000
	.byte	0x00
	.byte	0x06
.L0805AD04:
	str	r1, [sp, #0x60]
	movs	r0, #1
	str	r0, [sp, #0x20]
	ldr	r0, [r5]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x1c]
	add	r1, sp, #0x20
	add	r0, sp, #0x1c
	cmp	r4, #1
	bhs	.L0805AD1E
	adds	r0, r1, #0
.L0805AD1E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0805AD3C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0805AD40
	mov	r0, sb
	bl	func_080D3378
	b	.L0805AD40
.L0805AD3C:
	movs	r0, #0
	mov	sb, r0
.L0805AD40:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r2, [r5]
	mov	r3, r8
	adds	r6, r7, #1
	str	r6, [sp, #0x64]
	ldr	r7, [sp, #0x60]
	cmp	r2, r7
	beq	.L0805AD6C
.L0805AD52:
	cmp	r3, #0
	beq	.L0805AD62
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805AD62:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x60]
	cmp	r2, r0
	bne	.L0805AD52
.L0805AD6C:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L0805AD88
	cmp	r4, #0
	beq	.L0805AD84
	adds	r0, r4, #0
	ldr	r1, [sp, #0x44]
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805AD84:
	adds	r4, #0x10
	b	.L0805ADB0
.L0805AD88:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L0805ADAE
.L0805AD90:
	cmp	r2, #0
	beq	.L0805ADA0
	adds	r0, r2, #0
	ldr	r1, [sp, #0x44]
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805ADA0:
	movs	r6, #1
	rsbs	r6, r6, #0
	add	ip, r6
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L0805AD90
.L0805ADAE:
	adds	r4, r2, #0
.L0805ADB0:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0805ADC0
.L0805ADBA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0805ADBA
.L0805ADC0:
	cmp	r0, #0
	beq	.L0805ADC8
	bl	func_080CFAE4
.L0805ADC8:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0805ADD4:
	ldr	r7, [sp, #0x64]
	cmp	r7, #0x11
	bgt	.L0805ADDC
	b	.L0805AC90
.L0805ADDC:
	b	.L0805AF30
.L0805ADDE:
	movs	r7, #3
	asrs	r3, r3, #8
	str	r3, [sp, #0x5c]
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #1
	str	r2, [sp, #0x48]
	mov	r2, sp
	str	r2, [sp, #0x4c]
.L0805ADF0:
	mov	r0, sl
	bl	func_08008918
	ldr	r1, [pc, #0x54]
	add	r1, sl
	movs	r3, #0
	ldrsh	r2, [r1, r3]
	lsls	r1, r7, #1
	adds	r1, r1, r7
	adds	r1, r1, r2
	adds	r5, r0, #0
	lsls	r1, r1, #2
	add	r1, sl
	ldr	r4, [pc, #0x44]
	adds	r1, r1, r4
	ldr	r6, [sp, #0x5c]
	lsls	r2, r6, #0xb
	lsls	r0, r7, #6
	adds	r2, r2, r0
	ldr	r0, [sp, #0x48]
	adds	r2, r0, r2
	ldr	r3, [pc, #0x38]
	adds	r2, r2, r3
	mov	r0, sp
	movs	r3, #4
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L0805AE58
	cmp	r1, #0
	beq	.L0805AE3E
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r4, r6}
	stm	r0!, {r2, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805AE3E:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	adds	r3, r7, #1
	str	r3, [sp, #0x64]
	b	.L0805AF28
	.word	0x10D80000
	.word	0x09CA0000
	.word	0xD8000000
	.byte	0x00
	.byte	0x06
.L0805AE58:
	str	r1, [sp, #0x60]
	movs	r0, #1
	str	r0, [sp, #0x28]
	ldr	r0, [r5]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x24]
	add	r1, sp, #0x28
	add	r0, sp, #0x24
	cmp	r4, #1
	bhs	.L0805AE72
	adds	r0, r1, #0
.L0805AE72:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0805AE90
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0805AE94
	mov	r0, sb
	bl	func_080D3378
	b	.L0805AE94
.L0805AE90:
	movs	r0, #0
	mov	sb, r0
.L0805AE94:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r2, [r5]
	mov	r3, r8
	adds	r6, r7, #1
	str	r6, [sp, #0x64]
	ldr	r7, [sp, #0x60]
	cmp	r2, r7
	beq	.L0805AEC0
.L0805AEA6:
	cmp	r3, #0
	beq	.L0805AEB6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805AEB6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x60]
	cmp	r2, r0
	bne	.L0805AEA6
.L0805AEC0:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L0805AEDC
	cmp	r4, #0
	beq	.L0805AED8
	adds	r0, r4, #0
	ldr	r1, [sp, #0x4c]
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805AED8:
	adds	r4, #0x10
	b	.L0805AF04
.L0805AEDC:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L0805AF02
.L0805AEE4:
	cmp	r2, #0
	beq	.L0805AEF4
	adds	r0, r2, #0
	ldr	r1, [sp, #0x4c]
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805AEF4:
	movs	r6, #1
	rsbs	r6, r6, #0
	add	ip, r6
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L0805AEE4
.L0805AF02:
	adds	r4, r2, #0
.L0805AF04:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0805AF14
.L0805AF0E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0805AF0E
.L0805AF14:
	cmp	r0, #0
	beq	.L0805AF1C
	bl	func_080CFAE4
.L0805AF1C:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0805AF28:
	ldr	r7, [sp, #0x64]
	cmp	r7, #0x11
	bgt	.L0805AF30
	b	.L0805ADF0
.L0805AF30:
	ldr	r2, [pc, #0xa0]
	add	r2, sl
	ldr	r0, [pc, #0xa0]
	add	r0, sl
	ldrh	r0, [r0]
	ldr	r1, [pc, #0xa0]
	ands	r1, r0
	ldrh	r0, [r2]
	cmp	r0, r1
	bne	.L0805AF46
	b	.L0805B0C4
.L0805AF46:
	strh	r1, [r2]
	ldr	r1, [pc, #0x94]
	add	r1, sl
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L0805AF5C
	movs	r0, #2
	strh	r0, [r1]
.L0805AF5C:
	ldrh	r0, [r2]
	subs	r0, #0x10
	movs	r1, #0xf8
	lsls	r1, r1, #1
	ands	r0, r1
	asrs	r2, r0, #3
	movs	r7, #0x11
	asrs	r0, r0, #8
	lsls	r0, r0, #0xb
	str	r0, [sp, #0x54]
	mov	r3, sp
	str	r3, [sp, #0x58]
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #1
	str	r2, [sp, #0x50]
.L0805AF7C:
	mov	r0, sl
	bl	func_08008918
	ldr	r1, [pc, #0x5c]
	add	r1, sl
	movs	r4, #0
	ldrsh	r2, [r1, r4]
	lsls	r1, r7, #1
	adds	r1, r1, r7
	adds	r1, r1, r2
	adds	r5, r0, #0
	lsls	r1, r1, #2
	add	r1, sl
	ldr	r6, [pc, #0x4c]
	adds	r1, r1, r6
	lsls	r2, r7, #6
	ldr	r0, [sp, #0x54]
	adds	r2, r0, r2
	ldr	r3, [sp, #0x50]
	adds	r2, r3, r2
	ldr	r4, [pc, #0x40]
	adds	r2, r2, r4
	mov	r0, sp
	movs	r3, #4
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L0805AFEC
	cmp	r1, #0
	beq	.L0805AFC8
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805AFC8:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	adds	r4, r7, #1
	str	r4, [sp, #0x64]
	b	.L0805B0BC
	.word	0x000010D0
	.word	0x000010CA
	.word	0x0000FFF0
	.word	0x000010D6
	.word	0x00000ACA
	.word	0x0600E800
.L0805AFEC:
	str	r1, [sp, #0x60]
	movs	r0, #1
	str	r0, [sp, #0x30]
	ldr	r0, [r5]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x2c]
	add	r1, sp, #0x30
	add	r0, sp, #0x2c
	cmp	r4, #1
	bhs	.L0805B006
	adds	r0, r1, #0
.L0805B006:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0805B024
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0805B028
	mov	r0, sb
	bl	func_080D3378
	b	.L0805B028
.L0805B024:
	movs	r0, #0
	mov	sb, r0
.L0805B028:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r2, [r5]
	mov	r3, r8
	adds	r0, r7, #1
	str	r0, [sp, #0x64]
	ldr	r1, [sp, #0x60]
	cmp	r2, r1
	beq	.L0805B054
.L0805B03A:
	cmp	r3, #0
	beq	.L0805B04A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805B04A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x60]
	cmp	r2, r0
	bne	.L0805B03A
.L0805B054:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x30]
	cmp	r0, #1
	bne	.L0805B070
	cmp	r4, #0
	beq	.L0805B06C
	adds	r0, r4, #0
	ldr	r1, [sp, #0x58]
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805B06C:
	adds	r4, #0x10
	b	.L0805B098
.L0805B070:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L0805B096
.L0805B078:
	cmp	r2, #0
	beq	.L0805B088
	adds	r0, r2, #0
	ldr	r1, [sp, #0x58]
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805B088:
	movs	r6, #1
	rsbs	r6, r6, #0
	add	ip, r6
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L0805B078
.L0805B096:
	adds	r4, r2, #0
.L0805B098:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0805B0A8
.L0805B0A2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0805B0A2
.L0805B0A8:
	cmp	r0, #0
	beq	.L0805B0B0
	bl	func_080CFAE4
.L0805B0B0:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0805B0BC:
	ldr	r7, [sp, #0x64]
	cmp	r7, #0x13
	bgt	.L0805B0C4
	b	.L0805AF7C
.L0805B0C4:
	add	sp, #0x68
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0805AA5C, .-func_0805AA5C

@ ------------------------------------------------------------
@ func_0805B0D4  @ ROM 0x05B0D4  (2212 bytes, 1003 ins)  [Stan: func_0805B38C @ 0805B38C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805B0D4
	.type func_0805B0D4, %function
func_0805B0D4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x90
	mov	r8, r0
	mov	r1, sp
	movs	r0, #0
	str	r0, [sp]
	strh	r0, [r1, #4]
	add	r6, sp, #8
	str	r0, [sp, #8]
	strh	r0, [r6, #4]
	add	r5, sp, #0x10
	str	r0, [sp, #0x10]
	strh	r0, [r5, #4]
	add	r1, sp, #0x18
	str	r0, [sp, #0x18]
	strh	r0, [r1, #4]
	movs	r0, #0xe8
	lsls	r0, r0, #1
	add	r0, r8
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r0, #0xea
	lsls	r0, r0, #1
	add	r0, r8
	mov	sb, r0
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x20
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r7, [sp, #0x10]
	movs	r0, #0xb9
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x2b4]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B15C
	mov	r3, sp
	ldrh	r2, [r3, #0x14]
.L0805B15C:
	adds	r0, r7, #0
	bl	func_08008E6C
	movs	r7, #0
	movs	r6, #0
	mov	sl, sb
	movs	r4, #0x83
	lsls	r4, r4, #2
	add	r4, r8
	str	r4, [sp, #0x5c]
	movs	r5, #0x91
	lsls	r5, r5, #2
	add	r5, r8
	str	r5, [sp, #0x70]
	movs	r0, #0xad
	lsls	r0, r0, #2
	add	r0, r8
	str	r0, [sp, #0x80]
	mov	r2, r8
	adds	r2, #0x50
	str	r2, [sp, #0x6c]
	movs	r3, #0xc9
	lsls	r3, r3, #2
	add	r3, r8
	str	r3, [sp, #0x88]
	mov	r4, r8
	adds	r4, #0x80
	str	r4, [sp, #0x78]
	mov	r5, sp
	adds	r5, #0x40
	str	r5, [sp, #0x60]
	mov	r0, r8
	adds	r0, #0xe0
	str	r0, [sp, #0x84]
	mov	r2, sp
	adds	r2, #0x48
	str	r2, [sp, #0x64]
	ldr	r3, [pc, #0x260]
	add	r3, r8
	str	r3, [sp, #0x7c]
	mov	r4, sp
	adds	r4, #0x50
	str	r4, [sp, #0x68]
	ldr	r5, [pc, #0x258]
	add	r5, r8
	str	r5, [sp, #0x8c]
	movs	r5, #0xe8
	lsls	r5, r5, #1
	add	r5, r8
	add	r0, sp, #0x20
	mov	sb, r0
.L0805B1C2:
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_0805E5A4
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	mov	r4, sl
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #8]
	movs	r0, #0xb8
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, r0, r7
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x200]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B21E
	mov	r3, sp
	ldrh	r2, [r3, #0xc]
.L0805B21E:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r0, [sp, #8]
	movs	r1, #0
	cmp	r0, #0
	beq	.L0805B230
	mov	r4, sp
	ldrh	r1, [r4, #0xc]
.L0805B230:
	lsrs	r0, r1, #5
	adds	r7, r7, r0
	adds	r6, #1
	cmp	r6, #3
	ble	.L0805B1C2
	movs	r0, #0x82
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r5, [sp, #0x5c]
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x20
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	add	r0, sp, #0x20
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r4, r5, r7}
	stm	r1!, {r4, r5, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #0x10]
	movs	r0, #0xcc
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r5, [pc, #0x180]
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B292
	mov	r7, sp
	ldrh	r2, [r7, #0x14]
.L0805B292:
	lsrs	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r1, [sp, #0x10]
	movs	r0, #0
	cmp	r1, #0
	beq	.L0805B2A6
	mov	r2, sp
	ldrh	r0, [r2, #0x14]
.L0805B2A6:
	lsrs	r0, r0, #1
	adds	r4, r1, r0
	movs	r0, #0xcd
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B2C6
	mov	r3, sp
	ldrh	r2, [r3, #0x14]
.L0805B2C6:
	lsrs	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r0, #0x90
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x70]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x20
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	add	r0, sp, #0x20
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r4, r7}
	stm	r1!, {r2, r4, r7}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x10]
	movs	r0, #0xcf
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B324
	mov	r7, sp
	ldrh	r2, [r7, #0x14]
.L0805B324:
	lsrs	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r1, [sp, #0x10]
	movs	r0, #0
	cmp	r1, #0
	beq	.L0805B338
	mov	r2, sp
	ldrh	r0, [r2, #0x14]
.L0805B338:
	lsrs	r0, r0, #1
	adds	r4, r1, r0
	movs	r0, #0xd0
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B358
	mov	r3, sp
	ldrh	r2, [r3, #0x14]
.L0805B358:
	lsrs	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r0, [pc, #0xb0]
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0805B418
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r0, #0x9f
	lsls	r0, r0, #2
	add	r0, r8
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x20
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	add	r0, sp, #0x20
	ldm	r0!, {r2, r4, r7}
	stm	r1!, {r2, r4, r7}
	ldm	r0!, {r3, r4, r7}
	stm	r1!, {r3, r4, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #0x10]
	movs	r0, #0xd2
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B3C4
	mov	r7, sp
	ldrh	r2, [r7, #0x14]
.L0805B3C4:
	lsrs	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r1, [sp, #0x10]
	movs	r0, #0
	cmp	r1, #0
	beq	.L0805B3D8
	mov	r2, sp
	ldrh	r0, [r2, #0x14]
.L0805B3D8:
	lsrs	r0, r0, #1
	adds	r4, r1, r0
	movs	r0, #0xd3
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B3F8
	mov	r3, sp
	ldrh	r2, [r3, #0x14]
.L0805B3F8:
	lsrs	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
	b	.L0805B4AE
	.word	0x02000000
	.word	0x04740500
	.word	0x058C0000
	.word	0x00000000
	.word	0x10EE0601
	.byte	0x00
	.byte	0x00
.L0805B418:
	movs	r0, #0xba
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r0, #0xbb
	lsls	r0, r0, #2
	add	r0, r8
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x20
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	add	r0, sp, #0x20
	ldm	r0!, {r2, r4, r7}
	stm	r1!, {r2, r4, r7}
	ldm	r0!, {r3, r4, r7}
	stm	r1!, {r3, r4, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #0x10]
	movs	r0, #0xd2
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B472
	mov	r7, sp
	ldrh	r2, [r7, #0x14]
.L0805B472:
	lsrs	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r1, [sp, #0x10]
	movs	r0, #0
	cmp	r1, #0
	beq	.L0805B486
	mov	r2, sp
	ldrh	r0, [r2, #0x14]
.L0805B486:
	lsrs	r0, r0, #1
	adds	r4, r1, r0
	movs	r0, #0xd3
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B4A6
	mov	r3, sp
	ldrh	r2, [r3, #0x14]
.L0805B4A6:
	lsrs	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
.L0805B4AE:
	movs	r0, #0xac
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x80]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x20
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	add	r0, sp, #0x20
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	ldr	r4, [sp, #0x10]
	movs	r0, #0xd5
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r5, [pc, #0x398]
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B506
	mov	r3, sp
	ldrh	r2, [r3, #0x14]
.L0805B506:
	lsrs	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r1, [sp, #0x10]
	movs	r0, #0
	cmp	r1, #0
	beq	.L0805B51A
	mov	r4, sp
	ldrh	r0, [r4, #0x14]
.L0805B51A:
	lsrs	r0, r0, #1
	adds	r4, r1, r0
	movs	r0, #0xd6
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B53A
	mov	r7, sp
	ldrh	r2, [r7, #0x14]
.L0805B53A:
	lsrs	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r1, [sp, #0x6c]
	add	r0, sp, #0x20
	movs	r2, #0
	bl	func_0805E4D4
	mov	r1, sp
	add	r0, sp, #0x20
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r4, r7}
	stm	r1!, {r4, r7}
	ldr	r4, [sp, #0x10]
	movs	r0, #0xbb
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B57A
	mov	r0, sp
	ldrh	r2, [r0, #0x14]
.L0805B57A:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r5, [sp, #8]
	movs	r4, #0xba
	lsls	r4, r4, #3
	add	r4, r8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x300]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B5A2
	mov	r3, sp
	ldrh	r2, [r3, #0xc]
.L0805B5A2:
	adds	r0, r5, #0
	bl	func_08008E6C
	add	r0, sp, #0x20
	ldr	r1, [sp, #0x6c]
	movs	r2, #1
	bl	func_0805E4D4
	mov	r1, sp
	add	r0, sp, #0x20
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r5, r7}
	stm	r1!, {r3, r5, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r5, [sp, #8]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r4, [pc, #0x2c8]
	adds	r1, r0, r4
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B5DE
	mov	r7, sp
	ldrh	r2, [r7, #0xc]
.L0805B5DE:
	adds	r0, r5, #0
	bl	func_08008E6C
	movs	r3, #0
	ldr	r0, [pc, #0x2b4]
	adds	r4, r0, #0
	movs	r2, #0xd7
	lsls	r2, r2, #3
	add	r2, r8
.L0805B5F0:
	ldrh	r0, [r2]
	orrs	r0, r4
	strh	r0, [r2]
	asrs	r1, r3, #3
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #0x40
	strh	r0, [r2, #2]
	adds	r2, #4
	adds	r3, #1
	cmp	r3, #0x1f
	ble	.L0805B5F0
	movs	r0, #0xc8
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x88]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x20
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	add	r0, sp, #0x20
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	ldr	r4, [sp, #0x10]
	movs	r0, #0xbd
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r3, [pc, #0x23c]
	adds	r1, r0, r3
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B662
	mov	r5, sp
	ldrh	r2, [r5, #0x14]
.L0805B662:
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r7, #0
	movs	r0, #0
	mov	sl, r0
	ldr	r5, [sp, #0x78]
	add	r2, sp, #0x20
	mov	sb, r2
	mov	r3, sp
	adds	r3, #8
	str	r3, [sp, #0x58]
.L0805B67A:
	movs	r6, #0
	mov	r4, sl
	adds	r4, #1
	str	r4, [sp, #0x74]
.L0805B682:
	ldr	r4, [r5]
	ldr	r0, [sp, #0x60]
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	mov	r2, sl
	bl	func_080D30D0
	lsls	r1, r6, #2
	ldr	r0, [sp, #0x40]
	adds	r0, r0, r1
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #8]
	movs	r0, #0xbc
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, r0, r7
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x1c4]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B6DE
	mov	r3, sp
	ldrh	r2, [r3, #0xc]
.L0805B6DE:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r0, [sp, #8]
	movs	r1, #0
	cmp	r0, #0
	beq	.L0805B6F0
	ldr	r4, [sp, #0x58]
	ldrh	r1, [r4, #4]
.L0805B6F0:
	lsrs	r0, r1, #5
	adds	r7, r7, r0
	adds	r6, #1
	cmp	r6, #1
	ble	.L0805B682
	ldr	r0, [sp, #0x74]
	mov	sl, r0
	cmp	r0, #2
	ble	.L0805B67A
	add	r0, sp, #0x20
	ldr	r1, [sp, #0x84]
	movs	r2, #0
	bl	func_0805E4D4
	mov	r1, sp
	add	r0, sp, #0x20
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x10]
	movs	r0, #0xbf
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r5, [pc, #0x160]
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B73C
	mov	r7, sp
	ldrh	r2, [r7, #0x14]
.L0805B73C:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [sp, #8]
	movs	r0, #0xbe
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x140]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B762
	mov	r3, sp
	ldrh	r2, [r3, #0xc]
.L0805B762:
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r7, #0
	movs	r5, #0
	movs	r6, #0x88
	lsls	r6, r6, #1
	add	r6, r8
	add	r4, sp, #8
	mov	sl, r4
	add	r0, sp, #0x20
	mov	sb, r0
.L0805B77A:
	lsls	r1, r5, #1
	ldr	r0, [pc, #0x120]
	add	r0, r8
	adds	r0, r0, r1
	strh	r7, [r0]
	ldr	r4, [r6]
	ldr	r0, [sp, #0x64]
	ldr	r3, [r4, #0xc]
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080D30D0
	lsls	r1, r5, #2
	ldr	r0, [sp, #0x48]
	adds	r0, r0, r1
	ldrh	r2, [r0]
	add	r0, sp, #0x20
	ldr	r3, [r4, #0x10]
	adds	r1, r6, #0
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #8]
	movs	r0, #0xc5
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, r0, r7
	lsls	r0, r0, #5
	ldr	r2, [pc, #0xc0]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B7E0
	mov	r3, sp
	ldrh	r2, [r3, #0xc]
.L0805B7E0:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r0, [sp, #8]
	movs	r1, #0
	cmp	r0, #0
	beq	.L0805B7F2
	mov	r4, sl
	ldrh	r1, [r4, #4]
.L0805B7F2:
	lsrs	r0, r1, #5
	adds	r7, r7, r0
	adds	r5, #1
	cmp	r5, #3
	ble	.L0805B77A
	movs	r0, #0x8e
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r5, [sp, #0x7c]
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x20
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	add	r0, sp, #0x20
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r4, r5, r7}
	stm	r1!, {r4, r5, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #0x10]
	movs	r0, #0xc7
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r5, [pc, #0x48]
	adds	r1, r0, r5
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B854
	mov	r7, sp
	ldrh	r2, [r7, #0x14]
.L0805B854:
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r7, #0
	movs	r5, #0
	movs	r6, #0xa0
	lsls	r6, r6, #1
	add	r6, r8
	add	r0, sp, #8
	mov	sl, r0
	add	r2, sp, #0x20
	mov	sb, r2
.L0805B86C:
	lsls	r1, r5, #1
	ldr	r0, [pc, #0x34]
	add	r0, r8
	adds	r0, r0, r1
	strh	r7, [r0]
	ldr	r4, [r6]
	ldr	r0, [sp, #0x68]
	ldr	r3, [r4, #0xc]
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080D30D0
	lsls	r1, r5, #2
	ldr	r0, [sp, #0x50]
	adds	r0, r0, r1
	ldrh	r2, [r0]
	b	.L0805B8A8
	.word	0x02000000
	.word	0x00000500
	.word	0x01000601
	.word	0xFFFF0601
	.word	0x08BA0000
	.word	0x08C20000
	.byte	0x00
	.byte	0x00
.L0805B8A8:
	add	r0, sp, #0x20
	ldr	r3, [r4, #0x10]
	adds	r1, r6, #0
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #8]
	movs	r0, #0xc6
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, r0, r7
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x98]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B8EE
	mov	r3, sp
	ldrh	r2, [r3, #0xc]
.L0805B8EE:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r0, [sp, #8]
	movs	r1, #0
	cmp	r0, #0
	beq	.L0805B900
	mov	r4, sl
	ldrh	r1, [r4, #4]
.L0805B900:
	lsrs	r0, r1, #5
	adds	r7, r7, r0
	adds	r5, #1
	cmp	r5, #3
	ble	.L0805B86C
	movs	r0, #0xb1
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r5, [sp, #0x8c]
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #0x20
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sp
	add	r0, sp, #0x20
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r4, r5, r7}
	stm	r1!, {r4, r5, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #8]
	movs	r0, #0xca
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r5, [pc, #0x24]
	adds	r1, r0, r5
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805B962
	mov	r7, sp
	ldrh	r2, [r7, #0xc]
.L0805B962:
	adds	r0, r4, #0
	bl	func_08008E6C
	add	sp, #0x90
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x06010000
	.size func_0805B0D4, .-func_0805B0D4

@ ------------------------------------------------------------
@ func_0805B97C  @ ROM 0x05B97C  (2548 bytes, 1173 ins)  [Stan: func_0805BC34 @ 0805BC34]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805B97C
	.type func_0805B97C, %function
func_0805B97C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xa4
	adds	r5, r0, #0
	movs	r0, #0
	str	r0, [sp, #0x68]
	add	r0, sp, #4
	movs	r1, #0
	add	r2, sp, #0x68
	ldrh	r2, [r2]
	strh	r2, [r0]
	add	r3, sp, #0x68
	ldrh	r3, [r3]
	strh	r3, [r0, #2]
	add	r4, sp, #0x68
	ldrh	r4, [r4]
	strh	r4, [r0, #4]
	add	r6, sp, #0x68
	ldrh	r6, [r6]
	strh	r6, [r0, #6]
	add	r7, sp, #0x68
	ldrh	r7, [r7]
	strh	r7, [r0, #8]
	ldr	r2, [sp, #0x68]
	str	r2, [sp, #0x10]
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	str	r2, [sp, #0x18]
	strb	r1, [r0, #0x18]
	add	r3, sp, #0x20
	str	r2, [sp, #0x20]
	strh	r2, [r3, #4]
	add	r2, sp, #0x28
	ldr	r6, [sp, #0x68]
	str	r6, [sp, #0x28]
	strh	r6, [r2, #4]
	add	r0, sp, #0x30
	ldr	r1, [sp, #0x68]
	str	r1, [sp, #0x30]
	strh	r1, [r0, #4]
	add	r0, sp, #0x38
	ldr	r6, [sp, #0x68]
	str	r6, [sp, #0x38]
	strh	r6, [r0, #4]
	ldr	r1, [pc, #0x1f8]
	adds	r0, r5, r1
	ldrb	r1, [r0]
	movs	r4, #1
	adds	r0, r4, #0
	ands	r0, r1
	adds	r2, #0x18
	str	r2, [sp, #0x84]
	cmp	r0, #0
	beq	.L0805BA58
	adds	r1, r5, #0
	adds	r1, #0xe0
	adds	r0, r2, #0
	movs	r2, #0
	bl	func_0805E4D4
	add	r1, sp, #0x20
	ldr	r0, [sp, #0x84]
	ldm	r0!, {r3, r6, r7}
	stm	r1!, {r3, r6, r7}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	add	r0, sp, #4
	movs	r1, #0x40
	strh	r1, [r0]
	strh	r1, [r0, #2]
	movs	r3, #0xbf
	lsls	r3, r3, #3
	adds	r0, r5, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #4
	strh	r0, [r1, #4]
	movs	r6, #0xbe
	lsls	r6, r6, #3
	adds	r0, r5, r6
	ldr	r1, [r0, #4]
	bl	func_08007D54
	add	r1, sp, #4
	strh	r0, [r1, #6]
	movs	r0, #2
	strh	r0, [r1, #8]
	adds	r0, r1, #0
	strb	r4, [r0, #0x18]
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805BA50
	mov	r7, sp
	ldrh	r2, [r7, #0x24]
.L0805BA50:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
.L0805BA58:
	ldr	r1, [pc, #0x17c]
	adds	r0, r5, r1
	ldrh	r1, [r0]
	movs	r0, #0xb8
	lsls	r0, r0, #3
	ldr	r2, [pc, #0x178]
	adds	r2, r5, r2
	str	r2, [sp, #0x90]
	cmp	r1, r0
	bls	.L0805BB2E
	movs	r3, #0
	mov	sl, r3
	movs	r4, #0xea
	lsls	r4, r4, #1
	adds	r4, r4, r5
	mov	sb, r4
	movs	r6, #0xe8
	lsls	r6, r6, #1
	adds	r6, r5, r6
	str	r6, [sp, #0x98]
	add	r4, sp, #4
	movs	r7, #0x30
	mov	r8, r7
	ldr	r6, [sp, #0x84]
.L0805BA88:
	ldr	r0, [sp, #0x98]
	mov	r1, sl
	bl	func_0805E5A4
	ldr	r0, [sp, #0x98]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	mov	r7, sb
	ldr	r0, [r7]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r7, [pc, #0x110]
	adds	r0, r5, r7
	ldrh	r1, [r0]
	movs	r2, #0xdb
	lsls	r2, r2, #3
	adds	r0, r2, #0
	subs	r0, r0, r1
	strh	r0, [r4]
	mov	r3, r8
	strh	r3, [r4, #2]
	movs	r7, #0xb9
	lsls	r7, r7, #3
	adds	r0, r5, r7
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	movs	r1, #0xb8
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r2, sl
	lsls	r1, r2, #2
	adds	r0, r0, r1
	strh	r0, [r4, #6]
	movs	r0, #2
	strh	r0, [r4, #8]
	movs	r0, #1
	strb	r0, [r4, #0x18]
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805BB18
	mov	r7, sp
	ldrh	r2, [r7, #0x24]
.L0805BB18:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
	movs	r0, #0x18
	add	r8, r0
	movs	r1, #1
	add	sl, r1
	mov	r2, sl
	cmp	r2, #3
	ble	.L0805BA88
.L0805BB2E:
	ldr	r3, [pc, #0xa4]
	adds	r0, r5, r3
	ldrb	r1, [r0]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L0805BB3E
	b	.L0805BCA8
.L0805BB3E:
	movs	r6, #0x8e
	lsls	r6, r6, #2
	adds	r4, r5, r6
	movs	r7, #0x82
	lsls	r7, r7, #2
	adds	r0, r5, r7
	bl	func_0805E634
	str	r0, [r4]
	movs	r0, #0x9c
	lsls	r0, r0, #2
	adds	r4, r5, r0
	movs	r1, #0x90
	lsls	r1, r1, #2
	adds	r0, r5, r1
	bl	func_0805E634
	str	r0, [r4]
	movs	r2, #0xaa
	lsls	r2, r2, #2
	adds	r4, r5, r2
	movs	r3, #0x9e
	lsls	r3, r3, #2
	adds	r0, r5, r3
	bl	func_0805E634
	str	r0, [r4]
	adds	r6, #0xa8
	adds	r4, r5, r6
	adds	r7, #0xa8
	adds	r0, r5, r7
	bl	func_0805E634
	str	r0, [r4]
	movs	r0, #0xc6
	lsls	r0, r0, #2
	adds	r4, r5, r0
	movs	r1, #0xba
	lsls	r1, r1, #2
	adds	r0, r5, r1
	bl	func_0805E634
	str	r0, [r4]
	ldr	r2, [pc, #0x48]
	adds	r0, r5, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0805BBFE
	ldr	r3, [pc, #0x44]
	adds	r0, r5, r3
	movs	r4, #0
	ldrsh	r0, [r0, r4]
	movs	r2, #0
	cmp	r0, #0xab
	bgt	.L0805BBB4
	movs	r2, #2
	cmp	r0, #0x55
	ble	.L0805BBB4
	movs	r2, #1
.L0805BBB4:
	ldr	r6, [pc, #0x30]
	adds	r1, r5, r6
	movs	r7, #0
	ldrsh	r0, [r1, r7]
	cmp	r0, r2
	beq	.L0805BBEC
	strh	r2, [r1]
	movs	r2, #0xc8
	lsls	r2, r2, #2
	adds	r0, r5, r2
	movs	r3, #0
	ldrsh	r1, [r1, r3]
	bl	func_0805E5A4
	b	.L0805BBFE
	.word	0x11070000
	.word	0x10CC0000
	.word	0x058C0000
	.word	0x10EE0000
	.word	0x117E0000
	.word	0x10E80000
	.byte	0x00
	.byte	0x00
.L0805BBEC:
	movs	r6, #0xd4
	lsls	r6, r6, #2
	adds	r4, r5, r6
	movs	r7, #0xc8
	lsls	r7, r7, #2
	adds	r0, r5, r7
	bl	func_0805E634
	str	r0, [r4]
.L0805BBFE:
	ldr	r1, [pc, #0x5c]
	adds	r0, r5, r1
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	cmp	r0, #0x18
	bne	.L0805BC32
	movs	r3, #0xe4
	lsls	r3, r3, #2
	adds	r0, r5, r3
	bl	func_0805E634
	movs	r4, #0xf2
	lsls	r4, r4, #2
	adds	r0, r5, r4
	bl	func_0805E634
	movs	r6, #0x80
	lsls	r6, r6, #3
	adds	r0, r5, r6
	bl	func_0805E634
	movs	r7, #0x87
	lsls	r7, r7, #3
	adds	r0, r5, r7
	bl	func_0805E634
.L0805BC32:
	movs	r0, #0
	mov	sl, r0
.L0805BC36:
	movs	r0, #0x2c
	mov	r1, sl
	muls	r1, r0, r1
	adds	r0, r1, #0
	adds	r0, r5, r0
	ldr	r2, [pc, #0x1c]
	adds	r0, r0, r2
	ldrh	r0, [r0]
	cmp	r0, #1
	bls	.L0805BC9E
	mov	r3, sl
	cmp	r3, #1
	beq	.L0805BC7C
	cmp	r3, #1
	bgt	.L0805BC64
	cmp	r3, #0
	beq	.L0805BC70
	b	.L0805BC9E
	.word	0x11040000
	.word	0x112E0000
	.byte	0x00
	.byte	0x00
.L0805BC64:
	mov	r4, sl
	cmp	r4, #2
	beq	.L0805BC88
	cmp	r4, #3
	beq	.L0805BC94
	b	.L0805BC9E
.L0805BC70:
	movs	r6, #0x8e
	lsls	r6, r6, #3
	adds	r0, r5, r6
	bl	func_0805E634
	b	.L0805BC9E
.L0805BC7C:
	movs	r7, #0x95
	lsls	r7, r7, #3
	adds	r0, r5, r7
	bl	func_0805E634
	b	.L0805BC9E
.L0805BC88:
	movs	r1, #0x9c
	lsls	r1, r1, #3
	adds	r0, r5, r1
	bl	func_0805E634
	b	.L0805BC9E
.L0805BC94:
	movs	r2, #0xa3
	lsls	r2, r2, #3
	adds	r0, r5, r2
	bl	func_0805E634
.L0805BC9E:
	movs	r3, #1
	add	sl, r3
	mov	r4, sl
	cmp	r4, #3
	ble	.L0805BC36
.L0805BCA8:
	movs	r6, #3
	mov	sl, r6
	add	r7, sp, #4
	mov	r8, r7
	movs	r0, #0xc8
	lsls	r0, r0, #2
	adds	r0, r5, r0
	str	r0, [sp, #0x78]
	movs	r1, #0xc9
	lsls	r1, r1, #2
	adds	r1, r5, r1
	str	r1, [sp, #0x7c]
.L0805BCC0:
	ldr	r2, [pc, #0x24]
	adds	r0, r5, r2
	movs	r3, #0
	ldrsh	r0, [r0, r3]
	mov	r4, sl
	lsls	r4, r4, #1
	str	r4, [sp, #0x8c]
	cmp	r0, #0x18
	beq	.L0805BCD4
	b	.L0805BEC4
.L0805BCD4:
	movs	r7, #0
	mov	r6, sl
	cmp	r6, #1
	beq	.L0805BD06
	cmp	r6, #1
	bgt	.L0805BCEC
	cmp	r6, #0
	beq	.L0805BCF8
	b	.L0805BD34
	.word	0x11040000
	.byte	0x00
	.byte	0x00
.L0805BCEC:
	mov	r0, sl
	cmp	r0, #2
	beq	.L0805BD16
	cmp	r0, #3
	beq	.L0805BD26
	b	.L0805BD34
.L0805BCF8:
	movs	r1, #0xe4
	lsls	r1, r1, #2
	adds	r1, r5, r1
	str	r1, [sp, #0x68]
	movs	r2, #0x8e
	lsls	r2, r2, #3
	b	.L0805BD32
.L0805BD06:
	movs	r3, #0xf2
	lsls	r3, r3, #2
	adds	r3, r5, r3
	str	r3, [sp, #0x68]
	movs	r4, #0x95
	lsls	r4, r4, #3
	adds	r7, r5, r4
	b	.L0805BD34
.L0805BD16:
	movs	r6, #0x80
	lsls	r6, r6, #3
	adds	r6, r5, r6
	str	r6, [sp, #0x68]
	movs	r0, #0x9c
	lsls	r0, r0, #3
	adds	r7, r5, r0
	b	.L0805BD34
.L0805BD26:
	movs	r1, #0x87
	lsls	r1, r1, #3
	adds	r1, r5, r1
	str	r1, [sp, #0x68]
	movs	r2, #0xa3
	lsls	r2, r2, #3
.L0805BD32:
	adds	r7, r5, r2
.L0805BD34:
	ldr	r3, [sp, #0x68]
	ldr	r1, [r3]
	ldr	r3, [r1]
	ldr	r4, [sp, #0x68]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r4, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x84]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	ldr	r0, [sp, #0x84]
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r4, r6}
	stm	r1!, {r2, r4, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	add	r1, sp, #4
	ldr	r0, [sp, #0x68]
	adds	r0, #0x14
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r4, r6}
	stm	r1!, {r2, r4, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	movs	r0, #0x2c
	mov	r3, sl
	muls	r3, r0, r3
	mov	sb, r3
	movs	r4, #0x89
	lsls	r4, r4, #5
	adds	r0, r5, r4
	add	r0, sb
	str	r0, [sp, #0x6c]
	movs	r6, #2
	ldrsh	r1, [r0, r6]
	ldr	r0, [pc, #0x140]
	adds	r0, r5, r0
	str	r0, [sp, #0x70]
	ldrh	r0, [r0]
	subs	r1, r1, r0
	mov	r2, r8
	strh	r1, [r2]
	mov	r3, sl
	lsls	r4, r3, #1
	adds	r0, r4, r3
	lsls	r0, r0, #3
	adds	r0, #0x3c
	str	r0, [sp, #0x74]
	strh	r0, [r2, #2]
	movs	r0, #2
	strh	r0, [r2, #8]
	movs	r1, #0xc7
	lsls	r1, r1, #3
	adds	r6, r5, r1
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_080074C8
	mov	r2, r8
	strh	r0, [r2, #4]
	movs	r3, #0xc5
	lsls	r3, r3, #3
	adds	r0, r5, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	ldr	r1, [sp, #0x68]
	ldrh	r2, [r1, #0xc]
	lsls	r2, r2, #2
	ldr	r1, [r1, #4]
	adds	r1, r1, r2
	ldrh	r2, [r1]
	lsls	r2, r2, #1
	ldr	r3, [pc, #0xf8]
	adds	r1, r5, r3
	adds	r1, r1, r2
	ldrh	r1, [r1]
	adds	r1, r1, r0
	mov	r0, r8
	strh	r1, [r0, #6]
	movs	r1, #1
	strb	r1, [r0, #0x18]
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	str	r4, [sp, #0x8c]
	cmp	r1, #0
	beq	.L0805BE06
	mov	r4, sp
	ldrh	r2, [r4, #0x24]
.L0805BE06:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
	mov	r1, sb
	adds	r0, r5, r1
	ldr	r2, [pc, #0xc8]
	adds	r0, r0, r2
	ldrh	r0, [r0]
	cmp	r0, #1
	bls	.L0805BEC4
	ldr	r1, [r7]
	ldr	r3, [r1]
	ldrh	r2, [r7, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r7, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r0, [sp, #0x84]
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x84]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	ldr	r0, [sp, #0x84]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	add	r1, sp, #4
	adds	r0, r7, #0
	adds	r0, #0x14
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r1, [sp, #0x6c]
	movs	r2, #2
	ldrsh	r0, [r1, r2]
	ldr	r3, [sp, #0x70]
	ldrh	r1, [r3]
	subs	r0, r0, r1
	adds	r0, #0x10
	mov	r4, r8
	strh	r0, [r4]
	add	r0, sp, #0x74
	ldrh	r0, [r0]
	strh	r0, [r4, #2]
	movs	r1, #2
	strh	r1, [r4, #8]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_080074C8
	strh	r0, [r4, #4]
	movs	r2, #0xc6
	lsls	r2, r2, #3
	adds	r0, r5, r2
	ldr	r1, [r0, #4]
	bl	func_08007D54
	ldrh	r2, [r7, #0xc]
	lsls	r2, r2, #2
	ldr	r1, [r7, #4]
	adds	r1, r1, r2
	ldrh	r2, [r1]
	lsls	r2, r2, #1
	ldr	r3, [pc, #0x40]
	adds	r1, r5, r3
	adds	r1, r1, r2
	ldrh	r1, [r1]
	adds	r1, r1, r0
	strh	r1, [r4, #6]
	movs	r6, #1
	strb	r6, [r4, #0x18]
	adds	r0, r5, #0
	bl	func_08008928
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805BEBE
	mov	r7, sp
	ldrh	r2, [r7, #0x24]
.L0805BEBE:
	add	r3, sp, #4
	bl	func_0805E6E0
.L0805BEC4:
	mov	r0, sl
	cmp	r0, #1
	beq	.L0805BEFA
	cmp	r0, #1
	bgt	.L0805BEE4
	cmp	r0, #0
	beq	.L0805BEF0
	b	.L0805BF2C
	.word	0x000010CC
	.word	0x000008BA
	.word	0x0000112E
	.word	0x000008C2
.L0805BEE4:
	mov	r1, sl
	cmp	r1, #2
	beq	.L0805BF04
	cmp	r1, #3
	beq	.L0805BF24
	b	.L0805BF2C
.L0805BEF0:
	movs	r2, #0x82
	lsls	r2, r2, #2
	adds	r2, r5, r2
	str	r2, [sp, #0x68]
	b	.L0805BF2C
.L0805BEFA:
	movs	r3, #0x90
	lsls	r3, r3, #2
	adds	r3, r5, r3
	str	r3, [sp, #0x68]
	b	.L0805BF2C
.L0805BF04:
	ldr	r4, [pc, #0x18]
	adds	r0, r5, r4
	ldrb	r0, [r0]
	movs	r6, #0xba
	lsls	r6, r6, #2
	adds	r6, r5, r6
	str	r6, [sp, #0x68]
	cmp	r0, #0
	bne	.L0805BF2C
	movs	r7, #0x9e
	lsls	r7, r7, #2
	adds	r7, r5, r7
	str	r7, [sp, #0x68]
	b	.L0805BF2C
	.word	0x000010EE
.L0805BF24:
	movs	r0, #0xac
	lsls	r0, r0, #2
	adds	r0, r5, r0
	str	r0, [sp, #0x68]
.L0805BF2C:
	ldr	r2, [sp, #0x68]
	ldr	r1, [r2]
	ldr	r3, [r1]
	ldrh	r2, [r2, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x68]
	ldr	r0, [r4, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x84]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	ldr	r0, [sp, #0x84]
	ldm	r0!, {r2, r6, r7}
	stm	r1!, {r2, r6, r7}
	ldm	r0!, {r3, r4, r6}
	stm	r1!, {r3, r4, r6}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	add	r1, sp, #4
	ldr	r0, [sp, #0x68]
	adds	r0, #0x14
	ldm	r0!, {r3, r4, r6}
	stm	r1!, {r3, r4, r6}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	movs	r0, #0x2c
	mov	r1, sl
	muls	r1, r0, r1
	movs	r4, #0x89
	lsls	r4, r4, #5
	adds	r0, r5, r4
	adds	r0, r0, r1
	movs	r6, #2
	ldrsh	r1, [r0, r6]
	ldr	r7, [pc, #0x9c]
	adds	r0, r5, r7
	ldrh	r0, [r0]
	subs	r1, r1, r0
	mov	r0, r8
	strh	r1, [r0]
	ldr	r0, [sp, #0x8c]
	add	r0, sl
	lsls	r4, r0, #3
	adds	r0, r4, #0
	adds	r0, #0x3c
	mov	r1, r8
	strh	r0, [r1, #2]
	movs	r0, #2
	strh	r0, [r1, #8]
	adds	r0, r4, r5
	movs	r2, #0xcb
	lsls	r2, r2, #3
	adds	r0, r0, r2
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r3, r8
	strh	r0, [r3, #6]
	movs	r6, #1
	mov	sb, r6
	mov	r7, sb
	strb	r7, [r3, #0x18]
	ldr	r0, [sp, #0x68]
	adds	r0, #0x30
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	mov	r1, sl
	subs	r1, #1
	str	r1, [sp, #0x88]
	cmp	r0, #0
	blt	.L0805BFD0
	b	.L0805C102
.L0805BFD0:
	adds	r0, r5, #0
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r7, [sp, #0x28]
	adds	r0, r4, r5
	movs	r2, #0xcb
	lsls	r2, r2, #3
	adds	r0, r0, r2
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x28]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0805BFF6
	mov	r4, sp
	ldrh	r3, [r4, #0x2c]
.L0805BFF6:
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x2c]
	adds	r2, r2, r0
	ldr	r0, [sp, #0x84]
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0805C02C
	cmp	r1, #0
	beq	.L0805C01C
	adds	r0, r1, #0
	ldr	r1, [sp, #0x84]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805C01C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0805C102
	.word	0x000010CC
	.word	0x06010000
.L0805C02C:
	str	r1, [sp, #0x98]
	mov	r7, sb
	str	r7, [sp, #0x64]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x60]
	add	r1, sp, #0x64
	add	r0, sp, #0x60
	cmp	r4, #1
	bhs	.L0805C044
	adds	r0, r1, #0
.L0805C044:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0805C062
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	str	r4, [sp, #0x80]
	cmp	r0, #0
	bne	.L0805C068
	adds	r0, r4, #0
	bl	func_080D3378
	b	.L0805C068
.L0805C062:
	movs	r0, #0
	movs	r2, #0
	str	r2, [sp, #0x80]
.L0805C068:
	adds	r4, r0, #0
	mov	sb, r4
	ldr	r2, [r6]
	mov	ip, sb
	mov	r3, sl
	subs	r3, #1
	str	r3, [sp, #0x88]
	ldr	r4, [sp, #0x98]
	cmp	r2, r4
	beq	.L0805C09A
.L0805C07C:
	mov	r7, ip
	cmp	r7, #0
	beq	.L0805C08E
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805C08E:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	ldr	r1, [sp, #0x98]
	cmp	r2, r1
	bne	.L0805C07C
.L0805C09A:
	mov	r4, ip
	ldr	r0, [sp, #0x64]
	cmp	r0, #1
	bne	.L0805C0B6
	cmp	r4, #0
	beq	.L0805C0B2
	adds	r0, r4, #0
	add	r1, sp, #0x40
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805C0B2:
	adds	r4, #0x10
	b	.L0805C0DE
.L0805C0B6:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L0805C0DC
.L0805C0BE:
	cmp	r2, #0
	beq	.L0805C0CE
	adds	r0, r2, #0
	add	r1, sp, #0x40
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805C0CE:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	ip, r0
	adds	r2, #0x10
	mov	r1, ip
	cmp	r1, #0
	bne	.L0805C0BE
.L0805C0DC:
	adds	r4, r2, #0
.L0805C0DE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0805C0EE
.L0805C0E8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0805C0E8
.L0805C0EE:
	cmp	r0, #0
	beq	.L0805C0F6
	bl	func_080CFAE4
.L0805C0F6:
	ldr	r0, [sp, #0x80]
	add	r0, sb
	mov	r2, sb
	str	r2, [r6]
	str	r4, [r6, #4]
	str	r0, [r6, #0xc]
.L0805C102:
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805C110
	mov	r3, sp
	ldrh	r2, [r3, #0x24]
.L0805C110:
	ldr	r0, [sp, #0x8c]
	add	r0, sl
	lsls	r0, r0, #3
	movs	r4, #0xcb
	lsls	r4, r4, #3
	adds	r0, r0, r4
	adds	r0, r5, r0
	str	r0, [sp]
	adds	r0, r5, #0
	add	r3, sp, #4
	bl	func_0805C384
	ldr	r6, [pc, #0x244]
	adds	r0, r5, r6
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0805C1EA
	mov	r7, sl
	cmp	r7, #2
	bne	.L0805C1EA
	ldr	r0, [sp, #0x78]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x7c]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x84]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	ldr	r0, [sp, #0x84]
	ldm	r0!, {r2, r6, r7}
	stm	r1!, {r2, r6, r7}
	ldm	r0!, {r3, r4, r6}
	stm	r1!, {r3, r4, r6}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	add	r1, sp, #4
	movs	r3, #0xcd
	lsls	r3, r3, #2
	adds	r0, r5, r3
	ldm	r0!, {r4, r6, r7}
	stm	r1!, {r4, r6, r7}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r6, [pc, #0x1f0]
	adds	r0, r5, r6
	movs	r7, #2
	ldrsh	r1, [r0, r7]
	ldr	r2, [pc, #0x1ec]
	adds	r0, r5, r2
	ldrh	r0, [r0]
	subs	r1, r1, r0
	subs	r1, #0x27
	mov	r3, r8
	strh	r1, [r3]
	movs	r0, #0x4c
	strh	r0, [r3, #2]
	movs	r4, #0xbd
	lsls	r4, r4, #3
	adds	r0, r5, r4
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r6, r8
	strh	r0, [r6, #4]
	mov	r7, sl
	strh	r7, [r6, #8]
	movs	r0, #1
	strb	r0, [r6, #0x18]
	movs	r1, #0xbc
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	ldr	r3, [sp, #0x78]
	ldrh	r2, [r3, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x7c]
	ldr	r1, [r4]
	adds	r1, r1, r2
	ldrh	r1, [r1]
	lsls	r1, r1, #2
	adds	r0, r0, r1
	strh	r0, [r6, #6]
	adds	r0, r5, #0
	bl	func_08008928
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805C1E4
	mov	r6, sp
	ldrh	r2, [r6, #0x24]
.L0805C1E4:
	add	r3, sp, #4
	bl	func_0805E6E0
.L0805C1EA:
	movs	r7, #0xb1
	lsls	r7, r7, #3
	adds	r0, r5, r7
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x90]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x40
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x84]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x20
	ldr	r0, [sp, #0x84]
	ldm	r0!, {r2, r6, r7}
	stm	r1!, {r2, r6, r7}
	ldm	r0!, {r3, r4, r6}
	stm	r1!, {r3, r4, r6}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	add	r1, sp, #4
	ldr	r3, [pc, #0x154]
	adds	r0, r5, r3
	ldm	r0!, {r4, r6, r7}
	stm	r1!, {r4, r6, r7}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	movs	r0, #0x2c
	mov	r1, sl
	muls	r1, r0, r1
	movs	r6, #0x89
	lsls	r6, r6, #5
	adds	r0, r5, r6
	adds	r0, r0, r1
	movs	r7, #2
	ldrsh	r1, [r0, r7]
	ldr	r2, [pc, #0x130]
	adds	r0, r5, r2
	ldrh	r0, [r0]
	subs	r1, r1, r0
	mov	r3, r8
	strh	r1, [r3]
	ldr	r0, [sp, #0x8c]
	add	r0, sl
	lsls	r0, r0, #3
	adds	r0, #0x3c
	strh	r0, [r3, #2]
	movs	r0, #2
	strh	r0, [r3, #8]
	movs	r4, #0xbb
	lsls	r4, r4, #3
	adds	r0, r5, r4
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r6, r8
	strh	r0, [r6, #4]
	movs	r7, #0xca
	lsls	r7, r7, #3
	adds	r0, r5, r7
	ldr	r1, [r0, #4]
	bl	func_08007D54
	strh	r0, [r6, #6]
	movs	r0, #1
	strb	r0, [r6, #0x18]
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805C298
	mov	r0, sp
	ldrh	r2, [r0, #0x24]
.L0805C298:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
	ldr	r1, [sp, #0x88]
	mov	sl, r1
	cmp	r1, #0
	blt	.L0805C2AA
	b	.L0805BCC0
.L0805C2AA:
	movs	r2, #0
	mov	sl, r2
	movs	r3, #1
	mov	sb, r3
	add	r7, sp, #4
	ldr	r4, [sp, #0x84]
	mov	r8, r4
.L0805C2B8:
	mov	r6, sl
	lsls	r6, r6, #2
	str	r6, [sp, #0x9c]
	movs	r1, #0xd7
	lsls	r1, r1, #3
	adds	r0, r5, r1
	adds	r0, r0, r6
	str	r0, [sp, #0xa0]
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	movs	r3, #1
	rsbs	r3, r3, #0
	cmp	r0, r3
	beq	.L0805C356
	mov	r4, sl
	mov	r6, sb
	ands	r4, r6
	mov	r0, r8
	adds	r1, r5, #0
	adds	r1, #0x50
	adds	r2, r4, #0
	bl	func_0805E4D4
	add	r1, sp, #0x20
	mov	r0, r8
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r6, [pc, #0x80]
	adds	r1, r5, r6
	ldr	r2, [sp, #0xa0]
	ldrh	r0, [r2]
	ldrh	r1, [r1]
	subs	r0, r0, r1
	strh	r0, [r7]
	ldr	r3, [pc, #0x78]
	adds	r0, r5, r3
	ldr	r6, [sp, #0x9c]
	adds	r0, r0, r6
	ldrh	r0, [r0]
	strh	r0, [r7, #2]
	movs	r1, #0xbb
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r7, #4]
	movs	r2, #0xba
	lsls	r2, r2, #3
	adds	r0, r5, r2
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r4, r4, #3
	adds	r0, r0, r4
	strh	r0, [r7, #6]
	movs	r0, #2
	strh	r0, [r7, #8]
	mov	r3, sb
	strb	r3, [r7, #0x18]
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x20]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805C34E
	mov	r4, sp
	ldrh	r2, [r4, #0x24]
.L0805C34E:
	adds	r0, r3, #0
	add	r3, sp, #4
	bl	func_0805E6E0
.L0805C356:
	movs	r6, #1
	add	sl, r6
	mov	r0, sl
	cmp	r0, #0x1f
	ble	.L0805C2B8
	add	sp, #0xa4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000010EE
	.word	0x00001178
	.word	0x000010CC
	.word	0x0000059C
	.word	0x000006BA
	.size func_0805B97C, .-func_0805B97C

@ ------------------------------------------------------------
@ func_0805C384  @ ROM 0x05C384  (424 bytes, 210 ins)  [Stan: func_0805C63C @ 0805C63C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805C384
	.type func_0805C384, %function
func_0805C384:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	str	r0, [sp, #8]
	mov	r8, r3
	mov	sb, r1
	lsls	r2, r2, #3
	add	r2, sb
	str	r2, [sp, #0xc]
	cmp	sb, r2
	bne	.L0805C3A2
	b	.L0805C51C
.L0805C3A2:
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	str	r0, [sp]
	str	r1, [sp, #4]
	ldr	r1, [sp]
	lsls	r0, r1, #7
	asrs	r3, r0, #0x17
	mov	r0, sp
	movs	r5, #0
	ldrsb	r5, [r0, r5]
	lsls	r0, r1, #0x10
	lsrs	r0, r0, #0x1e
	adds	r4, r0, #0
	lsrs	r1, r1, #0x1e
	cmp	r4, #0
	bne	.L0805C3CC
	movs	r6, #8
	lsls	r6, r1
	adds	r4, r6, #0
	b	.L0805C3EC
.L0805C3CC:
	adds	r0, r1, #1
	lsrs	r0, r0, #1
	adds	r0, #1
	movs	r2, #8
	lsls	r2, r0
	movs	r0, #8
	cmp	r1, #1
	beq	.L0805C3DE
	lsrs	r0, r2, #1
.L0805C3DE:
	cmp	r4, #1
	beq	.L0805C3E8
	adds	r6, r2, #0
	adds	r4, r0, #0
	b	.L0805C3EC
.L0805C3E8:
	adds	r6, r0, #0
	adds	r4, r2, #0
.L0805C3EC:
	mov	r0, r8
	ldrb	r7, [r0, #0x10]
	movs	r1, #1
	mov	sl, r1
	mov	r0, sl
	ands	r0, r7
	cmp	r0, #0
	beq	.L0805C416
	adds	r0, r3, r4
	rsbs	r3, r0, #0
	ldr	r2, [sp]
	lsls	r1, r2, #3
	lsrs	r1, r1, #0x1f
	mov	r0, sl
	eors	r1, r0
	ands	r1, r0
	lsls	r1, r1, #0x1c
	ldr	r0, [pc, #0x11c]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp]
.L0805C416:
	movs	r0, #2
	ands	r0, r7
	cmp	r0, #0
	beq	.L0805C438
	adds	r0, r5, r6
	rsbs	r5, r0, #0
	ldr	r2, [sp]
	lsls	r1, r2, #2
	lsrs	r1, r1, #0x1f
	mov	r0, sl
	eors	r1, r0
	ands	r1, r0
	lsls	r1, r1, #0x1d
	ldr	r0, [pc, #0xfc]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp]
.L0805C438:
	mov	r1, r8
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	adds	r3, r3, r0
	movs	r2, #2
	ldrsh	r0, [r1, r2]
	adds	r5, r5, r0
	adds	r0, r3, r4
	cmp	r0, #0
	ble	.L0805C510
	cmp	r3, #0xef
	bgt	.L0805C510
	adds	r0, r5, r6
	cmp	r0, #0
	ble	.L0805C510
	cmp	r5, #0x9f
	bgt	.L0805C510
	ldr	r0, [pc, #0xd8]
	ands	r3, r0
	lsls	r2, r3, #0x10
	ldr	r1, [pc, #0xd4]
	ldr	r0, [sp]
	ands	r0, r1
	orrs	r0, r2
	lsls	r2, r5, #0x18
	lsrs	r2, r2, #0x18
	ldr	r1, [pc, #0xcc]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [sp]
	mov	r4, sp
	ldr	r0, [sp, #4]
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x1c
	lsls	r0, r0, #3
	ldr	r3, [sp, #0x30]
	adds	r0, r0, r3
	adds	r0, #8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r1, [pc, #0xa8]
	ldr	r2, [sp, #4]
	ands	r2, r1
	orrs	r2, r0
	lsls	r0, r2, #0x16
	lsrs	r0, r0, #0x16
	mov	r1, r8
	ldrh	r1, [r1, #6]
	adds	r0, r0, r1
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r1, [pc, #0x98]
	ands	r1, r2
	orrs	r1, r0
	mov	r2, r8
	ldrh	r0, [r2, #8]
	movs	r3, #3
	ands	r0, r3
	lsls	r0, r0, #0xa
	ldr	r2, [pc, #0x8c]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #4]
	mov	r1, r8
	ldr	r0, [r1, #0xc]
	ands	r0, r3
	lsls	r0, r0, #0xa
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	mov	r3, r8
	ldr	r2, [r3, #0x14]
	movs	r0, #3
	ands	r2, r0
	lsls	r2, r2, #8
	ldr	r0, [pc, #0x70]
	ands	r1, r0
	orrs	r1, r2
	ldrb	r2, [r3, #0x18]
	mov	r3, sl
	ands	r2, r3
	lsls	r2, r2, #0xc
	ldr	r0, [pc, #0x64]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp]
	ldr	r0, [sp, #8]
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L0805C510
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [sp]
	str	r0, [r1]
	ldrh	r0, [r4, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L0805C510:
	movs	r0, #8
	add	sb, r0
	ldr	r1, [sp, #0xc]
	cmp	sb, r1
	beq	.L0805C51C
	b	.L0805C3A2
.L0805C51C:
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xEFFFFFFF
	.word	0xDFFFFFFF
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFF00
	.word	0xFFFF0FFF
	.word	0xFFFFFC00
	.word	0xFFFFF3FF
	.word	0xFFFFFCFF
	.word	0xFFFFEFFF
	.size func_0805C384, .-func_0805C384

@ ------------------------------------------------------------
@ func_0805C554  @ ROM 0x05C554  (348 bytes, 148 ins)  [Stan: func_0805C80C @ 0805C80C]
@   refs: 0x080FA1DE
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805C554
	.type func_0805C554, %function
func_0805C554:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	mov	r8, r0
	ldr	r6, [pc, #0xf0]
	add	r6, r8
	ldr	r0, [pc, #0xf0]
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #1
	bne	.L0805C5BA
	ldr	r1, [pc, #0xec]
	add	r1, r8
	movs	r0, #0x80
	strh	r0, [r1]
	ldr	r4, [pc, #0xe8]
	add	r4, r8
	ldr	r0, [r4]
	bl	func_0809ADAC
	ldr	r5, [pc, #0xe0]
	add	r5, r8
	strb	r0, [r5]
	ldr	r0, [r4]
	bl	func_0809AC60
	ldr	r1, [pc, #0xd8]
	add	r1, r8
	strb	r0, [r1]
	ldrb	r1, [r5]
	movs	r0, #0xfa
	subs	r0, r0, r1
	adds	r1, r0, #0
	muls	r1, r0, r1
	adds	r0, r1, #0
	movs	r1, #0xfa
	lsls	r1, r1, #2
	bl	func_080D0680
	adds	r4, r0, #0
	bl	func_080D099C
	movs	r1, #3
	ands	r0, r1
	adds	r0, #1
	adds	r4, r4, r0
	ldr	r0, [pc, #0xb4]
	add	r0, r8
	strh	r4, [r0]
.L0805C5BA:
	movs	r5, #0
	ldr	r0, [pc, #0xb0]
	mov	sl, r0
	mov	sb, r5
.L0805C5C2:
	ldrb	r0, [r6, #0x1d]
	mov	r1, sl
	muls	r1, r0, r1
	adds	r0, r1, #0
	movs	r1, #0xb0
	lsls	r1, r1, #0xf
	adds	r0, r0, r1
	movs	r1, #0x3c
	bl	func_080D0680
	adds	r4, r0, #0
	str	r4, [r6]
	ldrb	r0, [r6, #0x1e]
	mov	r1, sl
	muls	r1, r0, r1
	adds	r0, r1, #0
	movs	r1, #0xc0
	lsls	r1, r1, #0xc
	adds	r0, r0, r1
	movs	r1, #0x3c
	bl	func_080D0680
	adds	r0, r0, r4
	str	r0, [r6, #4]
	subs	r0, r0, r4
	movs	r1, #0x3c
	bl	func_080D0680
	str	r0, [r6, #8]
	mov	r0, sb
	str	r0, [r6, #0xc]
	movs	r0, #0xc
	strh	r0, [r6, #0x18]
	movs	r0, #0xff
	strh	r0, [r6, #0x1a]
	mov	r1, sb
	strb	r1, [r6, #0x1c]
	str	r4, [r6, #0x10]
	movs	r0, #0xd7
	lsls	r0, r0, #0x13
	str	r0, [r6, #0x14]
	movs	r0, #0xff
	strb	r0, [r6, #0x1f]
	mov	r0, sb
	strh	r0, [r6, #0x22]
	strh	r0, [r6, #0x2a]
	ldr	r0, [pc, #0x54]
	add	r0, r8
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	adds	r4, r5, #1
	adds	r7, r6, #0
	adds	r7, #0x2c
	cmp	r0, #0
	bne	.L0805C69A
	ldr	r0, [pc, #0x24]
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #1
	bne	.L0805C678
	cmp	r5, #2
	bne	.L0805C678
	adds	r1, r6, #0
	adds	r1, #0x24
	movs	r2, #0
	adds	r0, r6, #0
	adds	r0, #0x27
.L0805C648:
	strb	r2, [r0]
	subs	r0, #1
	cmp	r0, r1
	bge	.L0805C648
	b	.L0805C69A
	.word	0x110C0000
	.word	0x10EE0000
	.word	0x11840000
	.word	0x11BC0000
	.word	0x11810000
	.word	0x11820000
	.word	0x118C0000
	.word	0x0C490000
	.word	0x11040000
	.byte	0x00
	.byte	0x00
.L0805C678:
	movs	r2, #0
	adds	r4, r5, #1
	adds	r7, r6, #0
	adds	r7, #0x2c
	adds	r3, r6, #0
	adds	r3, #0x24
	ldr	r5, [pc, #0x28]
.L0805C686:
	adds	r0, r3, r2
	ldrh	r1, [r6, #0x20]
	lsls	r1, r1, #2
	adds	r1, r2, r1
	adds	r1, r1, r5
	ldrb	r1, [r1]
	strb	r1, [r0]
	adds	r2, #1
	cmp	r2, #3
	ble	.L0805C686
.L0805C69A:
	adds	r5, r4, #0
	adds	r6, r7, #0
	cmp	r5, #3
	ble	.L0805C5C2
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FA1DE
	.size func_0805C554, .-func_0805C554

@ ------------------------------------------------------------
@ func_0805C6B4  @ ROM 0x05C6B4  (1338 bytes, 371 ins)  [Stan: func_0805C96C @ 0805C96C]
@   refs: 0x0805C714, 0x0805CAA8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805C6B4
	.type func_0805C6B4, %function
func_0805C6B4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x24
	adds	r6, r0, #0
	ldr	r0, [pc, #0x48]
	adds	r5, r6, r0
	movs	r1, #0xd7
	lsls	r1, r1, #0x13
	str	r1, [sp, #0x20]
	movs	r2, #0
	mov	r8, r2
	add	r3, sp, #0x10
	mov	sl, r3
.L0805C6D4:
	ldrb	r0, [r5, #0x1c]
	adds	r0, #1
	movs	r1, #0
	strb	r0, [r5, #0x1c]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #9
	bls	.L0805C6F8
	strb	r1, [r5, #0x1c]
	ldrh	r0, [r5, #0x1a]
	adds	r0, #3
	strh	r0, [r5, #0x1a]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0xfe
	ble	.L0805C6F8
	movs	r0, #0xff
	strh	r0, [r5, #0x1a]
.L0805C6F8:
	ldrh	r0, [r5, #0x22]
	cmp	r0, #4
	bls	.L0805C700
	b	.L0805C8EE
.L0805C700:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000110C
	.word	0x0805C714
	.word	0x0805C8EE
	.word	0x0805C728
	.word	0x0805C7DE
	.word	0x0805C80C
	.word	0x0805C83C
	.word	0x2F014647
	.word	0x2F01D017
	.word	0x2F00DC02
	.word	0xE04ED006
	.word	0x28024640
	.word	0x2803D01D
	.word	0xE048D039
	.word	0x00892182
	.word	0x39881870
	.word	0x22E48201
	.word	0x18B00092
	.word	0x238E8201
	.word	0x18F000DB
	.word	0x2790E027
	.word	0x19F000BF
	.word	0x004921C0
	.word	0x22F28201
	.word	0x18B00092
	.word	0x23958201
	.word	0x18F000DB
	.word	0x4F04E019
	.word	0x780019F0
	.word	0xD1052800
	.word	0x0080209E
	.word	0xE0041831
	.word	0x000010EE
	.word	0x009222BA
	.word	0x20C018B1
	.word	0x82080040
	.word	0x00DB2380
	.word	0x21C018F0
	.word	0x82010049
	.word	0x00FF279C
	.word	0x210019F0
	.word	0xFEF8F001
	.word	0x21ACE00F
	.word	0x18700089
	.word	0x004921C0
	.word	0x22878201
	.word	0x18B000D2
	.word	0x23A38201
	.word	0x18F000DB
	.word	0xF0012100
	.word	0x203CFEE7
	.word	0x20028328
	.word	0x69298468
	.word	0x180968A8
	.word	0x8B286129
	.word	0x23003801
	.word	0x68688328
	.word	0x42911C02
	.word	0x832BDB00
	.word	0x5FE82718
	.word	0xDC762800
	.word	0x84682003
	.word	0x203C612A
	.word	0xE0708328
	.word	0x38018B28
	.word	0x04008328
	.word	0xDC6A2800
	.word	0x84682004
	.word	0x5E29201A
	.word	0xF073203C
	.word	0x301EFF2D
	.word	0x68688328
	.word	0x1A406829
	.word	0x5EA92218
	.word	0xFF24F073
	.word	0xE05860E8
	.word	0x68E86929
	.word	0x61291A09
	.word	0x38018B28
	.word	0x83282300
	.word	0x1C026828
	.word	0xDC004291
	.word	0x2718832B
	.word	0x28005FE8
	.word	0x846BDC47
	.word	0x200C612A
	.word	0x46408328
	.word	0xD0142801
	.word	0xDC022801
	.word	0xD0062800
	.word	0x4641E03B
	.word	0xD0162902
	.word	0xD02C2903
	.word	0x2282E035
	.word	0x18B00092
	.word	0x00492180
	.word	0x23E48201
	.word	0x18F0009B
	.word	0x2790E02A
	.word	0x19F000BF
	.word	0x00492180
	.word	0x22F28201
	.word	0x18B00092
	.word	0x4B04E020
	.word	0x780018F0
	.word	0xD1052800
	.word	0x00BF279E
	.word	0xE00419F1
	.word	0x000010EE
	.word	0x008020BA
	.word	0x20801831
	.word	0x82080040
	.word	0x00D22280
	.word	0x208018B1
	.word	0x82080040
	.word	0x23ACE009
	.word	0x18F0009B
	.word	0x00492180
	.word	0x27878201
	.word	0x19F000FF
	.byte	0x01
	.byte	0x82
.L0805C8EE:
	ldr	r1, [r5, #0x14]
	ldr	r0, [r5, #0x10]
	subs	r1, r1, r0
	str	r1, [r5, #0x14]
	mov	r2, r8
	lsls	r0, r2, #2
	add	r0, sl
	str	r1, [r0]
	ldr	r3, [sp, #0x20]
	cmp	r3, r1
	ble	.L0805C906
	str	r1, [sp, #0x20]
.L0805C906:
	lsrs	r7, r1, #0x10
	lsls	r0, r7, #0x10
	asrs	r4, r0, #0x10
	cmp	r4, #0x1f
	ble	.L0805C938
	asrs	r0, r0, #0x15
	movs	r2, #7
	mov	r3, r8
	lsls	r1, r3, #3
	ands	r0, r2
	adds	r1, r1, r0
	lsls	r1, r1, #2
	movs	r2, #0xd7
	lsls	r2, r2, #3
	adds	r0, r6, r2
	adds	r3, r0, r1
	movs	r0, #0
	ldrsh	r1, [r3, r0]
	ldr	r2, [pc, #0xb8]
	ands	r1, r2
	adds	r0, r4, #0
	ands	r0, r2
	cmp	r1, r0
	beq	.L0805C938
	strh	r7, [r3]
.L0805C938:
	movs	r1, #1
	add	r8, r1
	adds	r5, #0x2c
	mov	r2, r8
	cmp	r2, #3
	bgt	.L0805C946
	b	.L0805C6D4
.L0805C946:
	movs	r3, #0
	mov	r8, r3
	mov	r7, sl
	mov	r5, sl
.L0805C94E:
	movs	r0, #0
	mov	sb, r0
	movs	r3, #0
	adds	r4, r5, #0
	adds	r2, r7, #0
.L0805C958:
	cmp	r8, r3
	beq	.L0805C968
	ldr	r1, [r4]
	ldr	r0, [r2]
	cmp	r1, r0
	ble	.L0805C968
	movs	r1, #1
	add	sb, r1
.L0805C968:
	adds	r2, #4
	adds	r3, #1
	cmp	r3, #3
	ble	.L0805C958
	mov	r2, sb
	lsls	r0, r2, #2
	add	r0, sp, r0
	mov	r3, r8
	str	r3, [r0]
	adds	r5, #4
	movs	r0, #1
	add	r8, r0
	mov	r1, r8
	cmp	r1, #3
	ble	.L0805C94E
	movs	r2, #0
	mov	sb, r2
	mov	r8, r2
.L0805C98C:
	mov	r3, r8
	lsls	r1, r3, #2
	mov	r7, sp
	adds	r4, r7, r1
	ldr	r3, [r4]
	movs	r0, #0x2c
	muls	r0, r3, r0
	ldr	r2, [pc, #0x4c]
	adds	r0, r0, r2
	adds	r5, r6, r0
	ldrb	r0, [r5, #0x1f]
	cmp	r0, #0xff
	beq	.L0805C9A8
	b	.L0805CB6E
.L0805C9A8:
	movs	r0, #0xb8
	lsls	r0, r0, #0x10
	ldr	r7, [r5, #0x14]
	cmp	r7, r0
	bgt	.L0805CA60
	ldr	r7, [pc, #0x38]
	adds	r2, r6, r7
	movs	r0, #0
	ldrsh	r1, [r2, r0]
	lsls	r1, r1, #1
	adds	r7, #2
	adds	r0, r6, r7
	adds	r0, r0, r1
	strh	r3, [r0]
	ldrh	r1, [r2]
	adds	r0, r1, #1
	strh	r0, [r2]
	strb	r1, [r5, #0x1f]
	lsls	r1, r1, #0x18
	cmp	r1, #0
	beq	.L0805C9D4
	b	.L0805CB7C
.L0805C9D4:
	ldr	r0, [r4]
	cmp	r0, #1
	beq	.L0805CA08
	cmp	r0, #1
	bgt	.L0805C9F0
	cmp	r0, #0
	beq	.L0805C9FA
	b	.L0805CB7C
	.word	0x0000FFE0
	.word	0x0000110C
	.word	0x000010DC
.L0805C9F0:
	cmp	r0, #2
	beq	.L0805CA18
	cmp	r0, #3
	beq	.L0805CA44
	b	.L0805CB7C
.L0805C9FA:
	movs	r0, #0x82
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [pc, #0]
	b	.L0805CA4C
	.word	0x0000076A
.L0805CA08:
	movs	r1, #0x90
	lsls	r1, r1, #2
	adds	r4, r6, r1
	ldr	r1, [pc, #4]
	b	.L0805CA4C
	.word	0x07460000
	.byte	0x00
	.byte	0x00
.L0805CA18:
	ldr	r2, [pc, #0x10]
	adds	r0, r6, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0805CA34
	movs	r3, #0x9e
	lsls	r3, r3, #2
	adds	r4, r6, r3
	ldr	r1, [pc, #4]
	b	.L0805CA4C
	.word	0x000010EE
	.word	0x00000752
.L0805CA34:
	movs	r7, #0xba
	lsls	r7, r7, #2
	adds	r4, r6, r7
	ldr	r1, [pc, #4]
	b	.L0805CA4C
	.word	0x07760000
	.byte	0x00
	.byte	0x00
.L0805CA44:
	movs	r0, #0xac
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [pc, #0x10]
.L0805CA4C:
	adds	r0, r4, #0
	bl	func_0805E5A4
	movs	r0, #0x80
	lsls	r0, r0, #1
	strh	r0, [r4, #0x10]
	b	.L0805CB7C
	.word	0x075E0000
	.byte	0x00
	.byte	0x00
.L0805CA60:
	ldr	r2, [pc, #0x3c]
	adds	r0, r6, r2
	ldrb	r0, [r0]
	cmp	r0, #1
	bne	.L0805CAD0
	cmp	r3, #2
	bne	.L0805CAD0
	adds	r0, r6, #0
	bl	func_080088D4
	movs	r1, #1
	ands	r0, r1
	cmp	r0, #0
	bne	.L0805CA7E
	b	.L0805CB7C
.L0805CA7E:
	adds	r0, r6, #0
	adds	r0, #0x1c
	movs	r1, #0xa8
	bl	func_08008B74
	movs	r3, #0x1a
	ldrsh	r0, [r5, r3]
	cmp	r0, #0x28
	ble	.L0805CB7C
	ldrh	r0, [r5, #0x22]
	cmp	r0, #4
	bhi	.L0805CB7C
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x000010EE
	.word	0x0805CAA8
	.word	0x0805CABC
	.word	0x0805CB7C
	.word	0x0805CB7C
	.word	0x0805CAC2
	.word	0x0805CABC
	.word	0x84682001
	.word	0x8B28E002
	.word	0x8328303C
	.word	0x38288B68
	.word	0xE0558368
.L0805CAD0:
	ldrh	r0, [r5, #0x22]
	cmp	r0, #0
	bne	.L0805CB7C
	ldrh	r2, [r5, #0x18]
	movs	r3, #0x18
	ldrsh	r0, [r5, r3]
	cmp	r0, #0
	ble	.L0805CAE6
	subs	r0, r2, #1
	strh	r0, [r5, #0x18]
	b	.L0805CB7C
.L0805CAE6:
	movs	r2, #0
	mov	r0, r8
	cmp	r0, #0
	ble	.L0805CB14
	mov	r3, sp
	adds	r0, r3, r1
	ldr	r1, [r0]
	lsls	r1, r1, #2
	add	r1, sl
	mov	r0, r8
	subs	r0, #1
	lsls	r0, r0, #2
	add	r0, sp, r0
	ldr	r0, [r0]
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r1]
	ldr	r0, [r0]
	subs	r1, r1, r0
	ldr	r0, [pc, #0x4c]
	cmp	r1, r0
	ble	.L0805CB14
	movs	r2, #1
.L0805CB14:
	ldr	r0, [pc, #0x48]
	cmp	r7, r0
	bgt	.L0805CB1C
	adds	r2, #2
.L0805CB1C:
	adds	r0, r5, #0
	adds	r0, #0x24
	adds	r0, r0, r2
	ldrb	r4, [r0]
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	cmp	r4, r0
	ble	.L0805CB68
	ldrh	r1, [r5, #0x1a]
	movs	r7, #0x1a
	ldrsh	r0, [r5, r7]
	cmp	r0, #0x27
	ble	.L0805CB7C
	adds	r0, r1, #0
	subs	r0, #0x28
	strh	r0, [r5, #0x1a]
	movs	r0, #1
	strh	r0, [r5, #0x22]
	ldr	r1, [pc, #0x1c]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0805CB7C
	adds	r0, r6, #0
	adds	r0, #0x1c
	movs	r1, #0xa8
	bl	func_08008B74
	b	.L0805CB7C
	.word	0x001FFFFF
	.word	0x02FFFFFF
	.word	0x000010EE
.L0805CB68:
	movs	r0, #0xc
	strh	r0, [r5, #0x18]
	b	.L0805CB7C
.L0805CB6E:
	ldr	r0, [r5, #0x14]
	cmp	r0, #0
	bge	.L0805CB7C
	movs	r0, #0
	str	r0, [r5, #0x10]
	movs	r2, #1
	add	sb, r2
.L0805CB7C:
	movs	r3, #1
	add	r8, r3
	mov	r7, r8
	cmp	r7, #3
	bgt	.L0805CB88
	b	.L0805C98C
.L0805CB88:
	ldr	r1, [pc, #0x64]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #1
	bne	.L0805CB98
	mov	r2, sl
	ldr	r2, [r2, #8]
	str	r2, [sp, #0x20]
.L0805CB98:
	ldr	r3, [pc, #0x58]
	adds	r2, r6, r3
	ldrh	r0, [r2]
	cmp	r0, #0x30
	bls	.L0805CBDC
	ldr	r7, [sp, #0x20]
	asrs	r7, r7, #0x10
	str	r7, [sp, #0x20]
	ldrh	r0, [r2]
	adds	r0, #0x78
	cmp	r7, r0
	bge	.L0805CBDC
	adds	r0, r7, #0
	subs	r0, #0x78
	strh	r0, [r2]
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #0x2f
	bhi	.L0805CBC2
	movs	r0, #0x30
	strh	r0, [r2]
.L0805CBC2:
	ldrh	r0, [r2]
	movs	r1, #0xc0
	lsls	r1, r1, #3
	subs	r0, r1, r0
	lsls	r0, r0, #1
	subs	r1, r1, r0
	ldr	r3, [pc, #0x28]
	adds	r0, r6, r3
	strh	r1, [r0]
	ldrh	r1, [r2]
	ldr	r7, [pc, #0x24]
	adds	r0, r6, r7
	strh	r1, [r0]
.L0805CBDC:
	mov	r0, sb
	add	sp, #0x24
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000010EE
	.word	0x000010CC
	.word	0x000010CA
	.word	0x000010CE
	.size func_0805C6B4, .-func_0805C6B4

@ ------------------------------------------------------------
@ func_0805CC00  @ ROM 0x05CC00  (60 bytes, 28 ins)  [Stan: func_0805CEB8 @ 0805CEB8]
@   refs: 0x080E6DBC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805CC00
	.type func_0805CC00, %function
func_0805CC00:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	adds	r5, r0, #0
	mov	r8, r1
	adds	r6, r2, #0
	lsls	r4, r3, #0x18
	lsrs	r4, r4, #0x18
	ldr	r0, [pc, #0x28]
	str	r0, [r5]
	ldr	r0, [pc, #0x28]
	bl	func_080005D4
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_08057DFC
	str	r0, [r5, #4]
	mov	r0, r8
	ldr	r1, [r0]
	movs	r0, #0
	mov	r2, r8
	str	r0, [r2]
	str	r1, [r5, #8]
	adds	r0, r5, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6DBC
	.word	0x000011DC
	.size func_0805CC00, .-func_0805CC00

@ ------------------------------------------------------------
@ func_0805CC44  @ ROM 0x05CC44  (60 bytes, 27 ins)  [Stan: func_0805CEFC @ 0805CEFC]
@   refs: 0x080E6DBC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805CC44
	.type func_0805CC44, %function
func_0805CC44:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0805CC60
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805CC60:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0805CC72
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805CC72:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6DBC
	.size func_0805CC44, .-func_0805CC44

@ ------------------------------------------------------------
@ func_0805CC84  @ ROM 0x05CC84  (52 bytes, 24 ins)  [Stan: func_0805CF3C @ 0805CF3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805CC84
	.type func_0805CC84, %function
func_0805CC84:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r1, [r4, #4]
	mov	r0, sp
	bl	func_0805863C
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L0805CCA6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805CCA6:
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0805CC84, .-func_0805CC84

@ ------------------------------------------------------------
@ func_0805CCB8  @ ROM 0x05CCB8  (482 bytes, 214 ins)  [Stan: func_0805CF70 @ 0805CF70]
@   refs: 0x080E6DCC, 0x080E6DD8, 0x082AD1F0, 0x084AE370
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805CCB8
	.type func_0805CCB8, %function
func_0805CCB8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	adds	r4, r1, #0
	add	r1, sp, #0x14
	movs	r0, #0x1e
	movs	r2, #1
	movs	r3, #0
	mov	r8, r3
	movs	r5, #0
	strh	r0, [r1]
	strh	r2, [r1, #2]
	adds	r0, r7, #0
	bl	func_080084E4
	ldr	r0, [pc, #0x1c0]
	str	r0, [r7, #4]
	str	r4, [r7, #8]
	str	r5, [r7, #0xc]
	movs	r0, #4
	bl	func_080005D4
	adds	r6, r0, #0
	add	r0, sp, #0xc
	bl	func_08008364
	add	r4, sp, #0x10
	adds	r0, r4, #0
	bl	func_08007714
	ldr	r0, [r7, #0xc]
	str	r0, [sp]
	add	r0, sp, #0xc
	str	r0, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #0x1f
	movs	r3, #0
	bl	func_08050A4C
	str	r0, [r7, #0x10]
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	adds	r0, r7, #0
	adds	r0, #0x14
	movs	r1, #1
	bl	func_08008B5C
	adds	r0, r7, #0
	adds	r0, #0x18
	movs	r1, #0
	bl	func_08008B5C
	adds	r0, r7, #0
	adds	r0, #0x1c
	movs	r1, #2
	bl	func_08008B5C
	adds	r4, r7, #0
	adds	r4, #0x20
	ldr	r1, [pc, #0x15c]
	adds	r0, r4, #0
	bl	func_0805E410
	adds	r6, r7, #0
	adds	r6, #0x50
	ldr	r1, [pc, #0x154]
	adds	r0, r6, #0
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0x80
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x94
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	mov	r1, r8
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r1, [r0, #0x18]
	adds	r0, #0x1c
	strb	r1, [r0]
	adds	r0, #4
	adds	r1, r4, #0
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0xc8
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	mov	r3, r8
	strb	r3, [r0, #0x10]
	strb	r3, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r3, [r0, #0x18]
	adds	r0, #0x1c
	strb	r3, [r0]
	adds	r0, #4
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0xfc
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	mov	r1, r8
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r1, [r0, #0x18]
	movs	r3, #0x8c
	lsls	r3, r3, #1
	adds	r0, r7, r3
	strb	r1, [r0]
	movs	r0, #0x8e
	lsls	r0, r0, #1
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #7
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r1, #0x92
	lsls	r1, r1, #1
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r3, #0x96
	lsls	r3, r3, #1
	adds	r4, r7, r3
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0x9a
	lsls	r0, r0, #1
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r1, #0x9e
	lsls	r1, r1, #1
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r3, #0xa2
	lsls	r3, r3, #1
	adds	r4, r7, r3
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x48]
	adds	r1, r7, r0
	ldr	r0, [pc, #0x48]
	str	r0, [r1]
	str	r5, [r1, #4]
	movs	r1, #0xad
	lsls	r1, r1, #4
	adds	r2, r7, r1
	ldr	r0, [r7, #8]
	ldr	r3, [pc, #0x3c]
	adds	r0, r0, r3
	ldr	r0, [r0]
	lsls	r0, r0, #0xd
	lsrs	r0, r0, #0xf
	str	r0, [r2]
	ldr	r1, [pc, #0x34]
	cmp	r0, r1
	ble	.L0805CE84
	str	r1, [r2]
.L0805CE84:
	movs	r1, #0xa6
	lsls	r1, r1, #1
	adds	r0, r7, r1
	strh	r5, [r0]
	adds	r0, r7, #0
	add	sp, #0x18
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6DCC
	.word	0x082AD1F0
	.word	0x084AE370
	.word	0x00000AEC
	.word	0x080E6DD8
	.word	0x00002C48
	.word	0x0001869F
	.size func_0805CCB8, .-func_0805CCB8

@ ------------------------------------------------------------
@ func_0805CEB8  @ ROM 0x05CEB8  (1520 bytes, 171 ins)  [Stan: func_0805D170 @ 0805D170]
@   refs: 0x0805CFEC, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805CEB8
	.type func_0805CEB8, %function
func_0805CEB8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	mov	sb, r0
	adds	r6, r1, #0
	adds	r0, r6, #0
	bl	func_0800872C
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xc8]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xc
	bl	func_08009308
	str	r4, [sp, #4]
	ldr	r0, [r6, #0x10]
	movs	r1, #0x75
	bl	func_08050BDC
	add	r7, sp, #8
	add	r0, sp, #0x14
	mov	sl, r0
	movs	r1, #9
	ldr	r2, [pc, #0xb0]
	adds	r0, r6, r2
.L0805CF16:
	strb	r1, [r0]
	subs	r0, #1
	subs	r1, #1
	cmp	r1, #0
	bge	.L0805CF16
	ldr	r0, [r6, #8]
	ldr	r2, [pc, #0xa4]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0805CF38
	movs	r3, #0xae
	lsls	r3, r3, #4
	adds	r1, r6, r3
	movs	r0, #0xa
	strb	r0, [r1]
.L0805CF38:
	ldr	r0, [r6, #8]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0805CF4C
	ldr	r4, [pc, #0x84]
	adds	r1, r6, r4
	movs	r0, #0xb
	strb	r0, [r1]
.L0805CF4C:
	adds	r0, r6, #0
	bl	func_0805D708
	adds	r0, r6, #0
	bl	func_0805D968
	ldr	r1, [pc, #0x74]
	adds	r0, r6, r1
	movs	r1, #0
	strh	r1, [r0]
	ldr	r2, [pc, #0x70]
	adds	r0, r6, r2
	strh	r1, [r0]
	ldr	r3, [pc, #0x70]
	adds	r0, r6, r3
	strh	r1, [r0]
	ldr	r4, [pc, #0x6c]
	adds	r2, r6, r4
	movs	r0, #2
	strh	r0, [r2]
	ldr	r2, [pc, #0x68]
	adds	r0, r6, r2
	strh	r1, [r0]
	ldr	r0, [sp, #4]
	ldr	r1, [pc, #0x64]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r3, #0
	mov	r8, r3
.L0805CF9C:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	ldr	r4, [pc, #0x34]
	adds	r0, r6, r4
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	cmp	r0, #0xc
	bls	.L0805CFB6
	b	.L0805D434
.L0805CFB6:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080E4FC0
	.word	0x00000AE9
	.word	0x00002C4A
	.word	0x00000AE1
	.word	0x00000AD4
	.word	0x00000AD6
	.word	0x00000AD8
	.word	0x00000ADC
	.word	0x00000ADA
	.word	0x00000889
	.word	0x0805CFEC
	.word	0x0805D020
	.word	0x0805D038
	.word	0x0805D1D0
	.word	0x0805D1D0
	.word	0x0805D1D0
	.word	0x0805D204
	.word	0x0805D21C
	.word	0x0805D23C
	.word	0x0805D258
	.word	0x0805D258
	.word	0x0805D258
	.word	0x0805D3F0
	.word	0x0805D424
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0x4A01E202
	.word	0xE1EE18B1
	.word	0x00000ADA
	.word	0xF7AB1C30
	.word	0x2140FC4F
	.word	0x28004008
	.word	0x1C30D02E
	.word	0x21CB301C
	.word	0xFD92F7AB
	.word	0x18F14B05
	.word	0x2400880A
	.word	0x28005F08
	.word	0x1E50DD06
	.word	0x1C018008
	.word	0x0000E003
	.word	0x00000AD4
	.word	0x4A0A2100
	.word	0x800118B0
	.word	0x18F24B09
	.word	0x14090409
	.word	0x24008813
	.word	0x42815F10
	.word	0xE1D5DB00
	.word	0x80101E58
	.word	0x18314804
	.word	0x80082005
	.word	0x0000E1CE
	.word	0x00000AD4
	.word	0x00000AD6
	.word	0x00000ADA
	.word	0xF7AB1C30
	.word	0x2180FC19
	.word	0x06004008
	.word	0x2D000E05
	.word	0x1C30D02E
	.word	0x21CB301C
	.word	0xFD5AF7AB
	.word	0x18B14A05
	.word	0x2300880A
	.word	0x28085EC8
	.word	0x1C50DC06
	.word	0x1C018008
	.word	0x0000E003
	.word	0x00000AD4
	.word	0x4C0A2109
	.word	0x80011930
	.word	0x5E812200
	.word	0x18F24B08
	.word	0x5F102400
	.word	0x29071A09
	.word	0xE19DDC00
	.word	0x30018810
	.word	0x48048010
	.word	0x20061831
	.word	0xE1958008
	.word	0x00000AD4
	.word	0x00000AD6
	.word	0x00000ADA
	.word	0xF7AB1C30
	.word	0x1C04FBDD
	.word	0x40042001
	.word	0xD03B2C00
	.word	0x301C1C30
	.word	0xF7AB21C5
	.word	0x4913FD23
	.word	0x80051870
	.word	0x18B04A12
	.word	0x5EC12300
	.word	0x012424AE
	.word	0x18401930
	.word	0x32047800
	.word	0x800818B1
	.word	0x24004A0D
	.word	0x00985F0B
	.word	0x008018C0
	.word	0x22101880
	.word	0x24AD5E81
	.word	0x19300124
	.word	0x42816800
	.word	0x21AFDC10
	.word	0x18700109
	.word	0x4A056003
	.word	0x200818B1
	.word	0xE15B8008
	.word	0x00000ADC
	.word	0x00000AD4
	.word	0x080FA898
	.word	0x00000ADA
	.word	0x18F14B02
	.word	0x80082007
	.word	0x0000E14E
	.word	0x00000ADA
	.word	0xF7AB1C30
	.word	0x2102FB99
	.word	0x28004008
	.word	0xE143D100
	.word	0x301C1C30
	.word	0xF7AB21C6
	.word	0x4904FCDF
	.word	0x80041870
	.word	0x18B14A03
	.word	0x80082002
	.word	0x0000E136
	.word	0x00000ADC
	.word	0x00000ADA
	.word	0x18F04B07
	.word	0x5F002400
	.word	0xD0002802
	.word	0x4905E12A
	.word	0x22001870
	.word	0x28005E80
	.word	0x3B02D106
	.word	0xE0DB18F1
	.word	0x00000ADC
	.word	0x00000ADE
	.word	0x19314C01
	.word	0x0000E0F2
	.word	0x00000ADA
	.word	0x004921A6
	.word	0x88011870
	.word	0x80013904
	.word	0x4001200F
	.word	0xD0002900
	.word	0xE0E1E10C
	.word	0x005B23A6
	.word	0x880118F0
	.word	0x80013104
	.word	0x4001200F
	.word	0xD0002900
	.word	0x4C01E100
	.word	0xE0D51931
	.word	0x00000ADA
	.word	0x18704904
	.word	0x5E802200
	.word	0xD0002802
	.word	0x4B02E0F4
	.word	0xE0C918F1
	.word	0x00000ADC
	.word	0x00000ADA
	.word	0x19304C0C
	.word	0x5E402100
	.word	0xD0002802
	.word	0x4A0AE0E6
	.word	0x230018B0
	.word	0x28005EC0
	.word	0xE0B5D000
	.word	0x19303C04
	.word	0x5E402100
	.word	0xD00C2801
	.word	0xDC072801
	.word	0xD0432800
	.word	0x0000E05E
	.word	0x00000ADC
	.word	0x00000ADE
	.word	0xD01B2808
	.word	0x68B0E056
	.word	0x18804A08
	.word	0xFC1CF7B1
	.word	0x4B0768B2
	.word	0x781018D2
	.word	0x43082108
	.word	0x68B07010
	.word	0x19004C04
	.word	0xF7B24904
	.word	0xE055F919
	.word	0x00001BD8
	.word	0x00002C4A
	.word	0x00001C2C
	.word	0x0000015F
	.word	0x8A01480D
	.word	0xF7B01C38
	.word	0x68B5FCD7
	.word	0x182D480B
	.word	0x1C20AC03
	.word	0x22031C39
	.word	0xFF30F075
	.word	0x46687821
	.word	0x7802300D
	.word	0x430A0212
	.word	0x78013001
	.word	0x43110409
	.word	0xF7B21C28
	.word	0xE031F845
	.word	0x080FA988
	.word	0x00001C2C
	.word	0x492768B2
	.word	0x78101852
	.word	0x43082110
	.word	0x68B27010
	.word	0x18D24B24
	.word	0x03D96813
	.word	0x31010F09
	.word	0x4001200F
	.word	0x48210349
	.word	0x43084018
	.word	0x68B26010
	.word	0x19124C1F
	.word	0x21047810
	.word	0x70104308
	.word	0x491DAC04
	.word	0x18B04A1D
	.word	0x5EC02300
	.word	0x18400040
	.word	0x1C208801
	.word	0xFDE8F7B0
	.word	0x491968B0
	.word	0x78211840
	.word	0xF82EF7B2
	.word	0x011222AD
	.word	0x4A1618B3
	.word	0x19304C13
	.word	0x5F012400
	.word	0x18400088
	.word	0x18800080
	.word	0x5E402110
	.word	0x1A12681A
	.word	0x68B3601A
	.word	0x191B4C0F
	.word	0x4002480F
	.word	0x68180092
	.word	0x4008490E
	.word	0x60184310
	.word	0x1831480D
	.word	0x8008200B
	.word	0x0000E042
	.word	0x00002C4A
	.word	0x0000218C
	.word	0xFFFE1FFF
	.word	0x000021C7
	.word	0x080FA988
	.word	0x00000AD8
	.word	0x00001C2C
	.word	0x080FA898
	.word	0x00002C48
	.word	0x0001FFFF
	.word	0xFFF80003
	.word	0x00000ADA
	.word	0x18B14A02
	.word	0x80082001
	.word	0x0000E024
	.word	0x00000ADA
	.word	0x490A9801
	.word	0x2201300C
	.word	0xF7AB2301
	.word	0x1C30FFC1
	.word	0xFAA2F7AB
	.word	0x99016882
	.word	0xF0756912
	.word	0x4B04FE5F
	.word	0x880818F1
	.word	0x80083001
	.word	0x0000E00C
	.word	0x00000889
	.word	0x00000ADA
	.word	0x68019801
	.word	0x43084248
	.word	0xDB012800
	.word	0x46A02401
.L0805D434:
	adds	r0, r6, #0
	bl	func_0805D4A8
	adds	r0, r6, #0
	bl	func_08008920
	mov	r2, sp
	movs	r3, #0xa6
	lsls	r3, r3, #1
	adds	r1, r6, r3
	ldrh	r1, [r1]
	strh	r1, [r2]
	strh	r1, [r0, #0x16]
	adds	r0, r6, #0
	bl	func_0805DB68
	adds	r0, r6, #0
	bl	func_0805DD08
	mov	r4, r8
	cmp	r4, #1
	beq	.L0805D462
	b	.L0805CF9C
.L0805D462:
	movs	r0, #0
	str	r0, [sp, #8]
	str	r7, [sp, #0x14]
	mov	r1, sl
	str	r0, [r1, #4]
	str	r0, [r7]
	mov	r2, sb
	str	r0, [r2]
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L0805D484
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805D484:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L0805D496
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805D496:
	mov	r0, sb
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0805CEB8, .-func_0805CEB8

@ ------------------------------------------------------------
@ func_0805D4A8  @ ROM 0x05D4A8  (598 bytes, 47 ins)  [Stan: func_0805D760 @ 0805D760]
@   refs: 0x0805D508
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805D4A8
	.type func_0805D4A8, %function
func_0805D4A8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	ldr	r0, [r7, #0x10]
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
	adds	r1, r7, #0
	adds	r1, #0x14
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bls	.L0805D4FA
	b	.L0805D6F0
.L0805D4FA:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0805D508
	.word	0x0805D524
	.word	0x0805D6F0
	.word	0x0805D6F0
	.word	0x0805D546
	.word	0x0805D6F0
	.word	0x0805D6F0
	.word	0x0805D6F0
	.word	0x187C4905
	.word	0x5EE02300
	.word	0xD1072800
	.word	0xF7F36938
	.word	0x2003FAD9
	.word	0xE0D98020
	.word	0x00000ADC
	.word	0x80202002
	.word	0x4C06E0D4
	.word	0x2600193D
	.word	0x2C055FAC
	.word	0x6938D108
	.word	0xFAD4F7F3
	.word	0x80282001
	.word	0x0000E0C8
	.word	0x00000ADC
	.word	0xD1412C04
	.word	0xF7F36938
	.word	0x2100FB07
	.word	0x23034688
	.word	0x4E04802B
	.word	0x260019BA
	.word	0x29025F91
	.word	0x2908D004
	.word	0xE0B3D018
	.word	0x00000ADA
	.word	0xD1072801
	.word	0x18784902
	.word	0x80044644
	.word	0xE0A98013
	.word	0x00000ADE
	.word	0xD0002802
	.word	0x4E03E0A4
	.word	0x200119B9
	.word	0x80148008
	.word	0x0000E09E
	.word	0x00000ADE
	.word	0xD10B2801
	.word	0x18784904
	.word	0x80034643
	.word	0x80282005
	.word	0x80102009
	.word	0x0000E090
	.word	0x00000ADE
	.word	0xD0002802
	.word	0x4C03E08A
	.word	0x21011938
	.word	0x200A8001
	.word	0xE0838010
	.word	0x00000ADE
	.word	0xD0002C03
	.word	0x2005E07E
	.word	0x4E068028
	.word	0x880019B8
	.word	0x04003802
	.word	0x28081400
	.word	0x0080D874
	.word	0x18404902
	.word	0x46876800
	.word	0x00000ADA
	.word	0x0805D618
	.word	0x0805D63C
	.word	0x0805D670
	.word	0x0805D67C
	.word	0x0805D6F0
	.word	0x0805D6F0
	.word	0x0805D6E4
	.word	0x0805D694
	.word	0x0805D6F0
	.word	0x0805D6CC
	.word	0x49076938
	.word	0x4B084A07
	.word	0x193D4C08
	.word	0x94002400
	.word	0x95029401
	.word	0xFAB4F7F3
	.word	0x19B94E05
	.word	0x0000E02A
	.word	0x080FA9A0
	.word	0x080FA9B8
	.word	0x080FA9C0
	.word	0x00000AEC
	.word	0x00000ADC
	.word	0x49016938
	.word	0x0000E02C
	.word	0x080FA9C8
	.word	0x49036938
	.word	0x193A4C03
	.word	0xFA52F7F3
	.word	0x0000E032
	.word	0x080FA9D8
	.word	0x00000AEC
	.word	0x49086938
	.word	0x4B094A08
	.word	0x19BD4E09
	.word	0x94002400
	.word	0x95029401
	.word	0xFA88F7F3
	.word	0x18394806
	.word	0x80082004
	.word	0x0000E01C
	.word	0x080FA9F4
	.word	0x080FA9B8
	.word	0x080FA9C0
	.word	0x00000AEC
	.word	0x00000ADC
	.word	0x49036938
	.word	0x18FA4B03
	.word	0xFA2AF7F3
	.word	0x0000E00A
	.word	0x080FAA04
	.word	0x00000AEC
	.word	0x49066938
	.word	0x193A4C06
	.word	0xFA1EF7F3
.L0805D6F0:
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FAA18
	.word	0x00000AEC
	.size func_0805D4A8, .-func_0805D4A8

@ ------------------------------------------------------------
@ func_0805D708  @ ROM 0x05D708  (534 bytes, 237 ins)  [Stan: func_0805D9C0 @ 0805D9C0]
@   refs: 0x080F97CC, 0x080F97D0, 0x080F97D4, 0x080FAA38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805D708
	.type func_0805D708, %function
func_0805D708:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x98
	adds	r7, r0, #0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r4, #0
	strh	r4, [r1]
	strh	r4, [r0, #0x14]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r3, #0xa6
	lsls	r3, r3, #1
	adds	r1, r7, r3
	ldrh	r1, [r1]
	strh	r1, [r2]
	strh	r1, [r0, #0x16]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x18]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1a]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1c]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	ldr	r1, [pc, #0x1b8]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r0, [pc, #0x1ac]
	mov	r8, r0
	movs	r6, #0x80
	lsls	r6, r6, #4
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r6, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x1a0]
	mov	sb, r1
	adds	r0, r4, #0
	adds	r2, r6, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x198]
	adds	r0, r4, #0
	adds	r2, r6, #0
	bl	func_08008EC0
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r3, #0xf2
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r5, #0
	strh	r2, [r0]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x174]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x168]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x15c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	ldr	r0, [pc, #0x158]
	ldr	r0, [r0]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	ldr	r2, [pc, #0x154]
	ldr	r2, [r2]
	bl	func_08008E6C
	ldr	r0, [pc, #0x150]
	mov	r1, r8
	adds	r2, r6, #0
	bl	func_08008EC0
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x1c]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x1e]
	movs	r0, #3
	str	r0, [sp]
	str	r5, [sp, #4]
	str	r5, [sp, #8]
	mov	r0, sb
	movs	r1, #0
	movs	r2, #0
	movs	r3, #0x20
	bl	func_080510AC
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x18]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x1a]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x14]
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r5, [r1]
	strh	r5, [r0, #0x16]
	ldr	r0, [pc, #0xf0]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r0, [pc, #0xe4]
	movs	r1, #0xf8
	lsls	r1, r1, #2
	adds	r6, r1, #0
	strh	r6, [r0]
	adds	r0, #2
	strh	r5, [r0]
	adds	r0, #2
	ldr	r3, [pc, #0xd8]
	mov	r8, r3
	strh	r3, [r0]
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r4, r7, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r1, [pc, #0xc8]
	adds	r0, r0, r1
	strh	r6, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r3, [pc, #0xbc]
	adds	r0, r0, r3
	strh	r5, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r1, [pc, #0xb0]
	adds	r0, r0, r1
	mov	r3, r8
	strh	r3, [r0]
	movs	r4, #0
	add	r5, sp, #0x94
	add	r0, sp, #0x14
	mov	sb, r0
	movs	r1, #1
	mov	sl, r1
	movs	r3, #2
	mov	r8, r3
	adds	r6, r5, #0
.L0805D8C4:
	ldr	r1, [pc, #0x98]
	lsls	r0, r4, #1
	adds	r0, r0, r1
	ldrh	r1, [r0]
	mov	r0, r8
	strh	r0, [r6]
	strh	r0, [r5, #2]
	ldr	r0, [r6]
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	mov	r3, sl
	str	r3, [sp, #8]
	add	r1, sp, #0x14
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E3D4
	movs	r1, #0x8e
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r0, r4, #2
	adds	r1, r1, r0
	lsls	r1, r1, #5
	ldr	r3, [pc, #0x64]
	adds	r1, r1, r3
	mov	r0, sb
	movs	r2, #0x80
	bl	func_08008E6C
	adds	r4, #1
	cmp	r4, #0x13
	ble	.L0805D8C4
	add	sp, #0x98
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x06007FE0
	.word	0x0600E000
	.word	0x0600E800
	.word	0x0600F000
	.word	0x00005C43
	.word	0x00001D41
	.word	0x00005E42
	.word	0x080F97CC
	.word	0x080F97D0
	.word	0x00030003
	.word	0x080F97D4
	.word	0x05000040
	.word	0x00004218
	.word	0x05000200
	.word	0x05000202
	.word	0x05000204
	.word	0x080FAA38
	.word	0x06010000
	.size func_0805D708, .-func_0805D708

@ ------------------------------------------------------------
@ func_0805D968  @ ROM 0x05D968  (486 bytes, 229 ins)  [Stan: func_0805DC24 @ 0805DC24]
@   refs: 0x080FA898
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805D968
	.type func_0805D968, %function
func_0805D968:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x1dc]
	add	sp, r4
	mov	r8, r0
	add	r1, sp, #0xc
	movs	r0, #0
	str	r0, [sp, #0xc]
	strh	r0, [r1, #4]
	add	r1, sp, #0x14
	mov	sb, r1
	str	r0, [sp, #0x14]
	strh	r0, [r1, #4]
	add	r6, sp, #0x1c
	str	r0, [sp, #0x1c]
	strh	r0, [r6, #4]
	add	r1, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r1, #4]
	mov	r0, r8
	adds	r0, #0x80
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	adds	r0, #4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x2c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x2c
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r5, r7}
	stm	r1!, {r5, r7}
	ldr	r5, [sp, #0x1c]
	movs	r0, #0x9a
	lsls	r0, r0, #1
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r7, [pc, #0x174]
	adds	r1, r0, r7
	ldr	r0, [sp, #0x1c]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805D9EA
	ldrh	r2, [r6, #4]
.L0805D9EA:
	adds	r0, r5, #0
	bl	func_08008E6C
	mov	r1, r8
	adds	r1, #0x50
	adds	r0, r4, #0
	movs	r2, #0
	bl	func_0805E4D4
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r4, r5}
	stm	r1!, {r4, r5}
	ldr	r4, [sp, #0x1c]
	movs	r0, #0xa2
	lsls	r0, r0, #1
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r7
	ldr	r0, [sp, #0x1c]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805DA28
	ldrh	r2, [r6, #4]
.L0805DA28:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [sp, #0x14]
	movs	r0, #0x9e
	lsls	r0, r0, #1
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r7, [pc, #0x118]
	adds	r1, r0, r7
	ldr	r0, [sp, #0x14]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0805DA4E
	mov	r0, sb
	ldrh	r2, [r0, #4]
.L0805DA4E:
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r4, #0
	add	r6, sp, #0x3d0
	movs	r1, #0xf5
	lsls	r1, r1, #2
	add	r1, sp, r1
	str	r1, [sp, #0x3d8]
	mov	r2, sp
	adds	r2, #0x50
	str	r2, [sp, #0x3dc]
	movs	r3, #0xe
	mov	sl, r3
	movs	r5, #2
	mov	sb, r5
	ldr	r5, [pc, #0xec]
	adds	r7, r6, #0
.L0805DA72:
	mov	r0, sl
	strh	r0, [r7]
	mov	r1, sb
	strh	r1, [r6, #2]
	ldr	r0, [r7]
	add	r1, sp, #0x50
	movs	r2, #0
	bl	func_0804E5C8
	movs	r0, #0xae
	lsls	r0, r0, #4
	add	r0, r8
	adds	r0, r0, r4
	ldrb	r0, [r0]
	lsls	r1, r0, #2
	adds	r1, r1, r0
	lsls	r1, r1, #2
	ldr	r0, [pc, #0xc8]
	adds	r1, r1, r0
	add	r0, sp, #0x3d4
	mov	r2, sl
	strh	r2, [r0]
	mov	r2, sb
	ldr	r3, [sp, #0x3d8]
	strh	r2, [r3, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	movs	r3, #0
	str	r3, [sp, #4]
	movs	r1, #1
	str	r1, [sp, #8]
	add	r1, sp, #0x50
	movs	r2, #0
	bl	func_0804E780
	ldr	r0, [sp, #0x3dc]
	adds	r1, r5, #0
	movs	r2, #0xe0
	lsls	r2, r2, #2
	bl	func_08008E6C
	movs	r2, #0xe0
	lsls	r2, r2, #2
	adds	r5, r5, r2
	adds	r4, #1
	cmp	r4, #9
	ble	.L0805DA72
	movs	r0, #1
	rsbs	r0, r0, #0
	movs	r1, #0xb4
	lsls	r1, r1, #2
	add	r1, r8
	movs	r2, #0x80
	lsls	r2, r2, #4
	bl	func_08008EC0
	movs	r5, #0x85
	lsls	r5, r5, #6
	movs	r1, #0
	movs	r3, #0xb5
	lsls	r3, r3, #2
	add	r3, r8
	mov	ip, r3
.L0805DAF0:
	movs	r4, #0
	lsls	r0, r1, #1
	adds	r6, r5, #0
	adds	r6, #0x1c
	adds	r1, #1
	mov	sb, r1
	adds	r1, r0, #4
	lsls	r1, r1, #6
	adds	r0, #5
	lsls	r0, r0, #6
	adds	r3, r5, #0
	adds	r3, #0xe
	mov	r7, ip
	adds	r2, r0, r7
	add	r1, ip
.L0805DB0E:
	adds	r0, r5, r4
	strh	r0, [r1]
	strh	r3, [r2]
	adds	r3, #1
	adds	r2, #2
	adds	r1, #2
	adds	r4, #1
	cmp	r4, #0xd
	ble	.L0805DB0E
	lsls	r0, r6, #0x10
	lsrs	r5, r0, #0x10
	mov	r1, sb
	cmp	r1, #9
	ble	.L0805DAF0
	movs	r0, #0xb4
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [pc, #0x30]
	movs	r2, #0x80
	lsls	r2, r2, #4
	bl	func_08008E6C
	movs	r3, #0xf8
	lsls	r3, r3, #2
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFC20
	.word	0x05000200
	.word	0x06010000
	.word	0x06002800
	.word	0x080FA898
	.word	0x0600F000
	.size func_0805D968, .-func_0805D968

@ ------------------------------------------------------------
@ func_0805DB68  @ ROM 0x05DB68  (148 bytes, 71 ins)  [Stan: func_0805DE24 @ 0805DE24]
@   refs: 0x080FA898
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805DB68
	.type func_0805DB68, %function
func_0805DB68:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	ldr	r0, [pc, #0x8c]
	adds	r1, r5, r0
	movs	r0, #0
	strh	r0, [r1]
	movs	r4, #0
	ldr	r6, [pc, #0x84]
.L0805DB7A:
	lsls	r2, r4, #4
	movs	r1, #0xa6
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldrh	r0, [r0]
	subs	r0, #0x20
	subs	r2, r2, r0
	movs	r1, #0xae
	lsls	r1, r1, #4
	adds	r0, r5, r1
	adds	r0, r0, r4
	ldrb	r1, [r0]
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, r0, r6
	movs	r1, #0x10
	ldrsh	r0, [r0, r1]
	str	r0, [sp]
	movs	r0, #4
	str	r0, [sp, #4]
	movs	r0, #0xa
	str	r0, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0x90
	movs	r3, #3
	bl	func_0805DC04
	adds	r4, #1
	cmp	r4, #9
	ble	.L0805DB7A
	movs	r4, #0
	movs	r7, #1
	movs	r6, #8
.L0805DBBE:
	adds	r3, r4, #0
	adds	r3, #0xd
	str	r7, [sp]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #4
	bl	func_0805DCAC
	adds	r6, #0x10
	adds	r4, #1
	cmp	r4, #6
	ble	.L0805DBBE
	movs	r1, #0xad
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	str	r0, [sp]
	movs	r0, #5
	str	r0, [sp, #4]
	movs	r0, #0xa
	str	r0, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0x88
	movs	r2, #4
	movs	r3, #1
	bl	func_0805DC04
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000002CE
	.word	0x080FA898
	.size func_0805DB68, .-func_0805DB68

@ ------------------------------------------------------------
@ func_0805DC04  @ ROM 0x05DC04  (168 bytes, 80 ins)  [Stan: func_0805DEC0 @ 0805DEC0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805DC04
	.type func_0805DC04, %function
func_0805DC04:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	mov	sl, r0
	adds	r6, r1, #0
	str	r2, [sp, #4]
	mov	sb, r3
	ldr	r0, [sp, #0x28]
	mov	r8, r0
	ldr	r4, [sp, #0x2c]
	cmp	r4, #1
	ble	.L0805DC3A
	subs	r4, #1
	movs	r5, #0xa
	cmp	r4, #1
	ble	.L0805DC36
.L0805DC2A:
	lsls	r0, r5, #2
	adds	r0, r0, r5
	lsls	r5, r0, #1
	subs	r4, #1
	cmp	r4, #1
	bgt	.L0805DC2A
.L0805DC36:
	adds	r4, r5, #0
	b	.L0805DC3C
.L0805DC3A:
	movs	r4, #1
.L0805DC3C:
	movs	r7, #0
	cmp	r4, #0
	ble	.L0805DC86
.L0805DC42:
	cmp	r4, #1
	bne	.L0805DC48
	movs	r7, #1
.L0805DC48:
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_080D0680
	adds	r5, r0, #0
	cmp	r5, #0
	bne	.L0805DC5A
	cmp	r7, #0
	beq	.L0805DC6C
.L0805DC5A:
	mov	r1, sb
	str	r1, [sp]
	mov	r0, sl
	adds	r1, r6, #0
	ldr	r2, [sp, #4]
	adds	r3, r5, #0
	bl	func_0805DCAC
	movs	r7, #1
.L0805DC6C:
	adds	r6, #0x10
	adds	r0, r5, #0
	muls	r0, r4, r0
	mov	r1, r8
	subs	r1, r1, r0
	mov	r8, r1
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_080D0680
	adds	r4, r0, #0
	cmp	r4, #0
	bgt	.L0805DC42
.L0805DC86:
	ldr	r0, [sp, #0x30]
	cmp	r0, #0
	beq	.L0805DC9C
	mov	r1, sb
	str	r1, [sp]
	mov	r0, sl
	adds	r1, r6, #0
	ldr	r2, [sp, #4]
	ldr	r3, [sp, #0x30]
	bl	func_0805DCAC
.L0805DC9C:
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0805DC04, .-func_0805DC04

@ ------------------------------------------------------------
@ func_0805DCAC  @ ROM 0x05DCAC  (86 bytes, 43 ins)  [Stan: func_0805DF68 @ 0805DF68]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805DCAC
	.type func_0805DCAC, %function
func_0805DCAC:
	push	{r4, r5, r6, lr}
	mov	ip, r0
	ldr	r6, [sp, #0x10]
	ldr	r5, [pc, #0x50]
	add	r5, ip
	movs	r0, #0
	ldrsh	r4, [r5, r0]
	lsls	r4, r4, #3
	movs	r0, #0xa7
	lsls	r0, r0, #1
	add	r0, ip
	adds	r0, r0, r4
	strh	r1, [r0]
	movs	r0, #0
	ldrsh	r1, [r5, r0]
	lsls	r1, r1, #3
	movs	r0, #0xa8
	lsls	r0, r0, #1
	add	r0, ip
	adds	r0, r0, r1
	strh	r2, [r0]
	movs	r0, #0
	ldrsh	r1, [r5, r0]
	lsls	r1, r1, #3
	movs	r0, #0xa9
	lsls	r0, r0, #1
	add	r0, ip
	adds	r0, r0, r1
	strh	r3, [r0]
	movs	r0, #0
	ldrsh	r1, [r5, r0]
	lsls	r1, r1, #3
	movs	r0, #0xaa
	lsls	r0, r0, #1
	add	r0, ip
	adds	r0, r0, r1
	strh	r6, [r0]
	ldrh	r0, [r5]
	adds	r0, #1
	strh	r0, [r5]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000002CE
	.size func_0805DCAC, .-func_0805DCAC

@ ------------------------------------------------------------
@ func_0805DD08  @ ROM 0x05DD08  (1570 bytes, 738 ins)  [Stan: func_0805DFC4 @ 0805DFC4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805DD08
	.type func_0805DD08, %function
func_0805DD08:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x80
	adds	r6, r0, #0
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
	add	r3, sp, #0x1c
	str	r0, [sp, #0x1c]
	strh	r0, [r3, #4]
	add	r2, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r2, #4]
	add	r1, sp, #0x2c
	str	r0, [sp, #0x2c]
	strh	r0, [r1, #4]
	add	r1, sp, #0x34
	str	r0, [sp, #0x34]
	strh	r0, [r1, #4]
	ldr	r1, [pc, #0x1b8]
	adds	r0, r6, r1
	movs	r4, #0
	ldrsh	r0, [r0, r4]
	cmp	r0, #0
	ble	.L0805DE0C
	adds	r4, r6, #0
	adds	r4, #0xe8
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	adds	r0, r6, #0
	adds	r0, #0xec
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x3c
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x1c
	ldm	r4!, {r1, r5, r7}
	stm	r0!, {r1, r5, r7}
	ldm	r4!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldm	r4!, {r1, r7}
	stm	r0!, {r1, r7}
	mov	r1, sp
	adds	r0, r6, #0
	adds	r0, #0xfc
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r0, #0xc
	strh	r0, [r1]
	mov	r2, sp
	ldr	r3, [pc, #0x158]
	adds	r0, r6, r3
	movs	r4, #0
	ldrsh	r1, [r0, r4]
	lsls	r1, r1, #4
	ldr	r5, [pc, #0x154]
	adds	r0, r6, r5
	movs	r7, #0
	ldrsh	r0, [r0, r7]
	lsls	r0, r0, #4
	subs	r0, #0x28
	subs	r1, r1, r0
	strh	r1, [r2, #2]
	movs	r1, #0x9e
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r0, r6, r2
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r0, #2
	strh	r0, [r1, #8]
	movs	r0, #1
	strb	r0, [r1, #0x18]
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805DE04
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L0805DE04:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L0805DE0C:
	movs	r5, #0xa6
	lsls	r5, r5, #1
	adds	r0, r6, r5
	ldrh	r0, [r0]
	mov	r7, sp
	adds	r7, #0x6c
	str	r7, [sp, #0x74]
	cmp	r0, #0
	bne	.L0805DE20
	b	.L0805E00C
.L0805DE20:
	adds	r4, r6, #0
	adds	r4, #0x80
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	adds	r0, r6, #0
	adds	r0, #0x84
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r7, sp, #0x3c
	adds	r0, r7, #0
	adds	r1, r7, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x1c
	adds	r0, r7, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r4, r5}
	stm	r1!, {r4, r5}
	mov	r1, sp
	adds	r0, r6, #0
	adds	r0, #0x94
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r0, #0xe8
	strh	r0, [r1]
	movs	r0, #0x1a
	strh	r0, [r1, #2]
	movs	r5, #0x96
	lsls	r5, r5, #1
	adds	r4, r6, r5
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	adds	r0, #4
	strh	r0, [r1, #6]
	movs	r1, #0x9a
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r0, #2
	strh	r0, [r1, #8]
	mov	r0, sp
	movs	r2, #1
	mov	sb, r2
	mov	r3, sb
	strb	r3, [r0, #0x18]
	adds	r0, r6, #0
	bl	func_08008918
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
	beq	.L0805DED0
	mov	r1, sp
	ldrh	r3, [r1, #0x28]
.L0805DED0:
	str	r5, [sp, #0x78]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_08008F14
	mov	sl, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L0805DF14
	cmp	r1, #0
	beq	.L0805DEFA
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805DEFA:
	ldr	r3, [sp, #0x78]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L0805DFEE
	.word	0x00000ADA
	.word	0x00000AD4
	.word	0x00000AD6
	.word	0x06010080
.L0805DF14:
	str	r1, [sp, #0x7c]
	mov	r4, sb
	str	r4, [sp, #0x60]
	ldr	r5, [sp, #0x78]
	ldr	r0, [r5]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x5c]
	add	r1, sp, #0x60
	add	r0, sp, #0x5c
	cmp	r4, #1
	bhs	.L0805DF30
	adds	r0, r1, #0
.L0805DF30:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0805DF4E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0805DF52
	mov	r0, sb
	bl	func_080D3378
	b	.L0805DF52
.L0805DF4E:
	movs	r0, #0
	mov	sb, r0
.L0805DF52:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r0, [sp, #0x78]
	ldr	r2, [r0]
	mov	r3, r8
	mov	r1, sp
	adds	r1, #0x6c
	str	r1, [sp, #0x74]
	ldr	r4, [sp, #0x7c]
	cmp	r2, r4
	beq	.L0805DF82
.L0805DF68:
	cmp	r3, #0
	beq	.L0805DF78
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805DF78:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x7c]
	cmp	r2, r5
	bne	.L0805DF68
.L0805DF82:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x60]
	cmp	r0, #1
	bne	.L0805DF9E
	cmp	r4, #0
	beq	.L0805DF9A
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805DF9A:
	adds	r4, #0x10
	b	.L0805DFC6
.L0805DF9E:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L0805DFC4
.L0805DFA6:
	cmp	r2, #0
	beq	.L0805DFB6
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805DFB6:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	ip, r0
	adds	r2, #0x10
	mov	r1, ip
	cmp	r1, #0
	bne	.L0805DFA6
.L0805DFC4:
	adds	r4, r2, #0
.L0805DFC6:
	ldr	r3, [sp, #0x78]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0805DFD8
.L0805DFD2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0805DFD2
.L0805DFD8:
	cmp	r0, #0
	beq	.L0805DFE0
	bl	func_080CFAE4
.L0805DFE0:
	mov	r0, sb
	add	r0, r8
	mov	r5, r8
	ldr	r7, [sp, #0x78]
	str	r5, [r7]
	str	r4, [r7, #4]
	str	r0, [r7, #0xc]
.L0805DFEE:
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805E004
	mov	r0, sp
	ldrh	r2, [r0, #0x20]
.L0805E004:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L0805E00C:
	movs	r1, #0xa6
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldrh	r0, [r0]
	cmp	r0, #0x1f
	bls	.L0805E01A
	b	.L0805E1F6
.L0805E01A:
	adds	r4, r6, #0
	adds	r4, #0xb4
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	adds	r0, r6, #0
	adds	r0, #0xb8
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r7, sp, #0x3c
	adds	r0, r7, #0
	adds	r1, r7, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x1c
	adds	r0, r7, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r4, r5}
	stm	r1!, {r4, r5}
	mov	r1, sp
	adds	r0, r6, #0
	adds	r0, #0xc8
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r0, #0xe8
	strh	r0, [r1]
	movs	r0, #0x98
	strh	r0, [r1, #2]
	movs	r5, #0x96
	lsls	r5, r5, #1
	adds	r4, r6, r5
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	adds	r0, #8
	strh	r0, [r1, #6]
	movs	r1, #0x9a
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r0, #2
	strh	r0, [r1, #8]
	mov	r0, sp
	movs	r2, #1
	mov	sb, r2
	mov	r3, sb
	strb	r3, [r0, #0x18]
	adds	r0, r6, #0
	bl	func_08008918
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
	beq	.L0805E0CA
	mov	r1, sp
	ldrh	r3, [r1, #0x28]
.L0805E0CA:
	str	r5, [sp, #0x78]
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x30]
	adds	r2, r2, r4
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_08008F14
	mov	sl, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L0805E104
	cmp	r1, #0
	beq	.L0805E0F4
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805E0F4:
	ldr	r3, [sp, #0x78]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L0805E1D8
	.word	0x01000000
	.byte	0x01
	.byte	0x06
.L0805E104:
	str	r1, [sp, #0x7c]
	mov	r4, sb
	str	r4, [sp, #0x68]
	ldr	r5, [sp, #0x78]
	ldr	r0, [r5]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x64]
	add	r1, sp, #0x68
	add	r0, sp, #0x64
	cmp	r4, #1
	bhs	.L0805E120
	adds	r0, r1, #0
.L0805E120:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0805E13E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0805E142
	mov	r0, sb
	bl	func_080D3378
	b	.L0805E142
.L0805E13E:
	movs	r0, #0
	mov	sb, r0
.L0805E142:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r0, [sp, #0x78]
	ldr	r2, [r0]
	mov	r3, r8
	ldr	r1, [sp, #0x7c]
	cmp	r2, r1
	beq	.L0805E16C
.L0805E152:
	cmp	r3, #0
	beq	.L0805E162
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805E162:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x7c]
	cmp	r2, r0
	bne	.L0805E152
.L0805E16C:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x68]
	cmp	r0, #1
	bne	.L0805E188
	cmp	r4, #0
	beq	.L0805E184
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805E184:
	adds	r4, #0x10
	b	.L0805E1B0
.L0805E188:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L0805E1AE
.L0805E190:
	cmp	r2, #0
	beq	.L0805E1A0
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805E1A0:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	ip, r5
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L0805E190
.L0805E1AE:
	adds	r4, r2, #0
.L0805E1B0:
	ldr	r0, [sp, #0x78]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0805E1C2
.L0805E1BC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0805E1BC
.L0805E1C2:
	cmp	r0, #0
	beq	.L0805E1CA
	bl	func_080CFAE4
.L0805E1CA:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x78]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L0805E1D8:
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0805E1EE
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L0805E1EE:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L0805E1F6:
	ldr	r1, [pc, #0x134]
	ldr	r0, [sp, #0x6c]
	ands	r0, r1
	ldr	r1, [pc, #0x130]
	ands	r0, r1
	movs	r4, #0x80
	lsls	r4, r4, #5
	orrs	r0, r4
	ldr	r1, [pc, #0x12c]
	ands	r0, r1
	ldr	r1, [pc, #0x12c]
	ands	r0, r1
	ldr	r1, [pc, #0x12c]
	ands	r0, r1
	ldr	r1, [pc, #0x12c]
	ands	r0, r1
	ldr	r1, [pc, #0x12c]
	ands	r0, r1
	ldr	r1, [pc, #0x12c]
	ands	r0, r1
	adds	r1, #1
	orrs	r0, r1
	str	r0, [sp, #0x6c]
	movs	r5, #0x92
	lsls	r5, r5, #1
	adds	r0, r6, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x110]
	ldr	r7, [sp, #0x74]
	ldr	r1, [r7, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x108]
	ands	r1, r0
	str	r1, [r7, #4]
	ldr	r0, [sp, #0x6c]
	orrs	r0, r4
	str	r0, [sp, #0x6c]
	ldr	r0, [pc, #0x100]
	adds	r1, r6, r0
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	blt	.L0805E31A
	adds	r4, r1, #0
	ldr	r5, [sp, #0x74]
.L0805E264:
	movs	r2, #0
	ldrsh	r1, [r4, r2]
	lsls	r1, r1, #3
	movs	r3, #0xaa
	lsls	r3, r3, #1
	adds	r0, r6, r3
	adds	r0, r0, r1
	ldrh	r1, [r0]
	movs	r0, #3
	ands	r1, r0
	lsls	r1, r1, #0xa
	ldr	r2, [pc, #0xb4]
	ldr	r0, [r5, #4]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r5, #4]
	movs	r7, #0
	ldrsh	r1, [r4, r7]
	lsls	r1, r1, #3
	movs	r2, #0xa7
	lsls	r2, r2, #1
	adds	r0, r6, r2
	adds	r0, r0, r1
	movs	r3, #0
	ldrsh	r1, [r0, r3]
	ldr	r0, [pc, #0xc0]
	ands	r1, r0
	lsls	r1, r1, #0x10
	ldr	r0, [pc, #0xbc]
	ldr	r2, [sp, #0x6c]
	ands	r2, r0
	orrs	r2, r1
	movs	r7, #0
	ldrsh	r1, [r4, r7]
	lsls	r1, r1, #3
	movs	r3, #0xa8
	lsls	r3, r3, #1
	adds	r0, r6, r3
	adds	r0, r0, r1
	ldrb	r1, [r0]
	ldr	r0, [pc, #0xa8]
	ands	r2, r0
	orrs	r2, r1
	str	r2, [sp, #0x6c]
	movs	r7, #0x8e
	lsls	r7, r7, #1
	adds	r0, r6, r7
	ldr	r1, [r0, #4]
	bl	func_08007D54
	movs	r1, #0
	ldrsh	r2, [r4, r1]
	lsls	r2, r2, #3
	movs	r3, #0xa9
	lsls	r3, r3, #1
	adds	r1, r6, r3
	adds	r1, r1, r2
	movs	r7, #0
	ldrsh	r1, [r1, r7]
	lsls	r1, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x80]
	ldr	r1, [r5, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r5, #4]
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L0805E30E
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [sp, #0x6c]
	str	r0, [r1]
	ldr	r7, [sp, #0x74]
	ldrh	r0, [r7, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L0805E30E:
	ldrh	r0, [r4]
	subs	r0, #1
	strh	r0, [r4]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L0805E264
.L0805E31A:
	add	sp, #0x80
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFCFF
	.word	0xFFFFF3FF
	.word	0xFFFFDFFF
	.word	0xFFFF3FFF
	.word	0xF1FFFFFF
	.word	0xEFFFFFFF
	.word	0xDFFFFFFF
	.word	0x3FFFFFFF
	.word	0xFFFF0FFF
	.word	0x0000FFFF
	.word	0x000002CE
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFF00
	.word	0xFFFFFC00
	.size func_0805DD08, .-func_0805DD08

@ ------------------------------------------------------------
@ func_0805E368  @ ROM 0x05E368  (42 bytes, 19 ins)  [Stan: func_0805E624 @ 0805E624]
@   refs: 0x080E6DE8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E368
	.type func_0805E368, %function
func_0805E368:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	ldr	r0, [pc, #0x20]
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_0805CCB8
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6DE8
	.word	0x00000AF4
	.size func_0805E368, .-func_0805E368

@ ------------------------------------------------------------
@ func_0805E39C  @ ROM 0x05E39C  (60 bytes, 27 ins)  [Stan: func_0805E658 @ 0805E658]
@   refs: 0x080E6DE8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E39C
	.type func_0805E39C, %function
func_0805E39C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0805E3B8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805E3B8:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0805E3CA
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805E3CA:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6DE8
	.size func_0805E39C, .-func_0805E39C

@ ------------------------------------------------------------
@ func_0805E3DC  @ ROM 0x05E3DC  (52 bytes, 24 ins)  [Stan: func_0805E698 @ 0805E698]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E3DC
	.type func_0805E3DC, %function
func_0805E3DC:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r1, [r4, #4]
	mov	r0, sp
	bl	func_0805CEB8
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L0805E3FE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805E3FE:
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0805E3DC, .-func_0805E3DC

@ ------------------------------------------------------------
@ func_0805E410  @ ROM 0x05E410  (146 bytes, 70 ins)  [Stan: func_0805E6CC @ 0805E6CC]
@   refs: 0x080E6DF8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E410
	.type func_0805E410, %function
func_0805E410:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x64]
	str	r0, [r2]
	cmp	r1, #0
	beq	.L0805E480
	ldrh	r0, [r1]
	strh	r0, [r2, #0x20]
	adds	r1, #4
	str	r1, [r2, #4]
	ldrh	r0, [r2, #0x20]
	lsls	r0, r0, #2
	adds	r1, r1, r0
	ldrh	r0, [r1]
	strh	r0, [r2, #0x22]
	adds	r1, #4
	str	r1, [r2, #8]
	ldrh	r0, [r2, #0x22]
	lsls	r0, r0, #4
	adds	r1, r1, r0
	ldrh	r0, [r1]
	strh	r0, [r2, #0x24]
	adds	r1, #4
	str	r1, [r2, #0xc]
	ldrh	r0, [r2, #0x24]
	lsls	r0, r0, #3
	adds	r1, r1, r0
	ldrh	r0, [r1]
	strh	r0, [r2, #0x26]
	adds	r1, #4
	str	r1, [r2, #0x10]
	ldrh	r0, [r2, #0x26]
	lsls	r0, r0, #5
	adds	r1, r1, r0
	ldrh	r0, [r1]
	strh	r0, [r2, #0x28]
	adds	r1, #4
	str	r1, [r2, #0x14]
	ldrh	r0, [r2, #0x28]
	lsls	r0, r0, #5
	adds	r1, r1, r0
	ldrh	r0, [r1]
	strh	r0, [r2, #0x2a]
	adds	r1, #4
	str	r1, [r2, #0x18]
	ldrh	r0, [r2, #0x2a]
	lsls	r0, r0, #3
	adds	r1, r1, r0
	ldrh	r0, [r1]
	strh	r0, [r2, #0x2c]
	adds	r0, r1, #4
	str	r0, [r2, #0x1c]
	b	.L0805E49C
	.word	0x6DF80000
	.byte	0x0E
	.byte	0x08
.L0805E480:
	strh	r1, [r2, #0x20]
	str	r1, [r2, #4]
	strh	r1, [r2, #0x22]
	str	r1, [r2, #8]
	strh	r1, [r2, #0x24]
	str	r1, [r2, #0xc]
	strh	r1, [r2, #0x26]
	str	r1, [r2, #0x10]
	strh	r1, [r2, #0x28]
	str	r1, [r2, #0x14]
	strh	r1, [r2, #0x2a]
	str	r1, [r2, #0x18]
	strh	r1, [r2, #0x2c]
	str	r1, [r2, #0x1c]
.L0805E49C:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_0805E410, .-func_0805E410

@ ------------------------------------------------------------
@ func_0805E4A4  @ ROM 0x05E4A4  (48 bytes, 24 ins)  [Stan: func_0805E760 @ 0805E760]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E4A4
	.type func_0805E4A4, %function
func_0805E4A4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r3, r1, #0
	ldrh	r0, [r3, #0x20]
	cmp	r2, r0
	bhs	.L0805E4C6
	lsls	r1, r2, #2
	ldr	r0, [r3, #4]
	adds	r0, r0, r1
	ldrh	r1, [r0, #2]
	ldrh	r2, [r0]
	lsls	r1, r1, #2
	ldr	r0, [r3, #0x1c]
	adds	r1, r1, r0
	str	r1, [r4]
	strh	r2, [r4, #4]
	b	.L0805E4CC
.L0805E4C6:
	movs	r0, #0
	str	r0, [r4]
	strh	r0, [r4, #4]
.L0805E4CC:
	adds	r0, r4, #0
	pop	{r4}
	pop	{r2}
	bx	r2
	.size func_0805E4A4, .-func_0805E4A4

@ ------------------------------------------------------------
@ func_0805E4D4  @ ROM 0x05E4D4  (138 bytes, 69 ins)  [Stan: func_0805E790 @ 0805E790]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E4D4
	.type func_0805E4D4, %function
func_0805E4D4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	mov	ip, r0
	adds	r7, r1, #0
	ldrh	r0, [r7, #0x22]
	cmp	r2, r0
	bhs	.L0805E534
	lsls	r1, r2, #4
	ldr	r0, [r7, #8]
	adds	r0, r0, r1
	ldrh	r3, [r0, #2]
	ldrh	r1, [r0]
	mov	sb, r1
	ldrh	r4, [r0, #6]
	lsls	r4, r4, #5
	ldr	r1, [r7, #0x10]
	adds	r4, r4, r1
	ldrh	r6, [r0, #4]
	ldrh	r2, [r0, #0xa]
	lsls	r2, r2, #5
	ldr	r1, [r7, #0x14]
	adds	r2, r2, r1
	ldrh	r5, [r0, #8]
	ldrh	r1, [r0, #0xe]
	ldrh	r0, [r0, #0xc]
	mov	r8, r0
	lsls	r3, r3, #3
	ldr	r0, [r7, #0xc]
	adds	r3, r3, r0
	lsls	r6, r6, #5
	lsls	r5, r5, #5
	lsls	r1, r1, #3
	ldr	r0, [r7, #0x18]
	adds	r1, r1, r0
	mov	r0, ip
	str	r3, [r0]
	mov	r3, sb
	strh	r3, [r0, #4]
	str	r4, [r0, #8]
	strh	r6, [r0, #0xc]
	str	r2, [r0, #0x10]
	strh	r5, [r0, #0x14]
	str	r1, [r0, #0x18]
	mov	r1, r8
	strh	r1, [r0, #0x1c]
	b	.L0805E550
.L0805E534:
	movs	r0, #0
	mov	r2, ip
	str	r0, [r2]
	strh	r0, [r2, #4]
	mov	r1, ip
	adds	r1, #8
	str	r0, [r2, #8]
	strh	r0, [r1, #4]
	adds	r1, #8
	str	r0, [r2, #0x10]
	strh	r0, [r1, #4]
	adds	r1, #8
	str	r0, [r2, #0x18]
	strh	r0, [r1, #4]
.L0805E550:
	mov	r0, ip
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x47708C40
	.word	0x47708C00
	.size func_0805E4D4, .-func_0805E4D4

@ ------------------------------------------------------------
@ func_0805E568  @ ROM 0x05E568  (42 bytes, 20 ins)  [Stan: func_0805E824 @ 0805E824]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E568
	.type func_0805E568, %function
func_0805E568:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r3, #0
	stm	r0!, {r1}
	ldr	r3, [r1]
	ldr	r3, [r3, #0xc]
	bl	func_080D30D0
	movs	r0, #0
	strh	r0, [r4, #0xc]
	ldr	r0, [r4, #4]
	ldrh	r0, [r0, #2]
	lsls	r0, r0, #8
	strh	r0, [r4, #0xe]
	strh	r5, [r4, #0x10]
	movs	r0, #1
	strb	r0, [r4, #0x12]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0805E568, .-func_0805E568

@ ------------------------------------------------------------
@ func_0805E594  @ ROM 0x05E594  (14 bytes, 6 ins)  [Stan: func_0805E850 @ 0805E850]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E594
	.type func_0805E594, %function
func_0805E594:
	push	{lr}
	str	r1, [r0]
	adds	r1, r2, #0
	bl	func_0805E5A4
	pop	{r0}
	bx	r0
	.size func_0805E594, .-func_0805E594

@ ------------------------------------------------------------
@ func_0805E5A4  @ ROM 0x05E5A4  (52 bytes, 25 ins)  [Stan: func_0805E860 @ 0805E860]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E5A4
	.type func_0805E5A4, %function
func_0805E5A4:
	push	{r4, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r2, r1, #0
	ldr	r1, [r4]
	ldr	r3, [r1]
	mov	r0, sp
	ldr	r3, [r3, #0xc]
	bl	func_080D30D0
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r4, #4]
	str	r1, [r4, #8]
	movs	r0, #0
	strh	r0, [r4, #0xc]
	ldr	r0, [r4, #4]
	ldrh	r0, [r0, #2]
	lsls	r0, r0, #8
	strh	r0, [r4, #0xe]
	movs	r0, #1
	strb	r0, [r4, #0x12]
	add	sp, #8
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0805E5A4, .-func_0805E5A4

@ ------------------------------------------------------------
@ func_0805E5D8  @ ROM 0x05E5D8  (92 bytes, 46 ins)  [Stan: func_0805E894 @ 0805E894]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E5D8
	.type func_0805E5D8, %function
func_0805E5D8:
	push	{r4, r5, lr}
	movs	r1, #0x10
	ldrsh	r3, [r0, r1]
	ldrh	r2, [r0, #0xe]
	cmp	r3, #0
	beq	.L0805E62C
	cmp	r2, #0
	beq	.L0805E62C
	adds	r1, r3, #0
	cmp	r3, #0
	bge	.L0805E5F0
	rsbs	r1, r3, #0
.L0805E5F0:
	subs	r2, r2, r1
	cmp	r2, #0
	bgt	.L0805E62C
	ldrh	r1, [r0, #0xc]
	adds	r4, r0, #4
	ldr	r0, [r0, #4]
	movs	r5, #0
	cmp	r0, #0
	beq	.L0805E604
	ldrh	r5, [r4, #4]
.L0805E604:
	adds	r4, r0, #0
.L0805E606:
	cmp	r3, #0
	ble	.L0805E614
	adds	r1, #1
	cmp	r1, r5
	blo	.L0805E61A
.L0805E610:
	movs	r0, #1
	b	.L0805E62E
.L0805E614:
	cmp	r1, #0
	beq	.L0805E610
	subs	r1, #1
.L0805E61A:
	lsls	r0, r1, #2
	adds	r0, r4, r0
	ldrh	r0, [r0, #2]
	cmp	r0, #0
	beq	.L0805E62C
	lsls	r0, r0, #8
	adds	r2, r2, r0
	cmp	r2, #0
	ble	.L0805E606
.L0805E62C:
	movs	r0, #0
.L0805E62E:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0805E5D8, .-func_0805E5D8

@ ------------------------------------------------------------
@ func_0805E634  @ ROM 0x05E634  (170 bytes, 85 ins)  [Stan: func_0805E8F0 @ 0805E8F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E634
	.type func_0805E634, %function
func_0805E634:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r4, r0, #0
	movs	r7, #0
	ldrb	r0, [r4, #0x12]
	cmp	r0, #0
	beq	.L0805E64C
	movs	r7, #2
	movs	r0, #0
	strb	r0, [r4, #0x12]
.L0805E64C:
	movs	r1, #0x10
	ldrsh	r0, [r4, r1]
	mov	ip, r0
	ldrh	r3, [r4, #0xe]
	cmp	r0, #0
	beq	.L0805E6D0
	cmp	r3, #0
	beq	.L0805E6D0
	cmp	r0, #0
	bge	.L0805E662
	rsbs	r0, r0, #0
.L0805E662:
	subs	r3, r3, r0
	cmp	r3, #0
	bgt	.L0805E6CE
	ldrh	r2, [r4, #0xc]
	adds	r5, r4, #4
	lsls	r0, r2, #2
	ldr	r1, [r4, #4]
	adds	r0, r1, r0
	ldrh	r0, [r0]
	mov	sb, r0
	movs	r0, #1
	orrs	r7, r0
	movs	r0, #0
	adds	r6, r1, #0
	cmp	r6, #0
	beq	.L0805E684
	ldrh	r0, [r5, #4]
.L0805E684:
	adds	r5, r0, #0
	movs	r0, #4
	mov	r8, r0
.L0805E68A:
	mov	r1, ip
	cmp	r1, #0
	ble	.L0805E69E
	adds	r2, #1
	cmp	r2, r5
	blo	.L0805E6AA
	movs	r2, #0
	mov	r0, r8
	orrs	r7, r0
	b	.L0805E6AA
.L0805E69E:
	cmp	r2, #0
	bne	.L0805E6A8
	adds	r2, r5, #0
	mov	r1, r8
	orrs	r7, r1
.L0805E6A8:
	subs	r2, #1
.L0805E6AA:
	lsls	r1, r2, #2
	adds	r0, r6, r1
	ldrh	r0, [r0, #2]
	cmp	r0, #0
	beq	.L0805E6BE
	lsls	r0, r0, #8
	adds	r3, r3, r0
	cmp	r3, #0
	bgt	.L0805E6C0
	b	.L0805E68A
.L0805E6BE:
	movs	r3, #0
.L0805E6C0:
	adds	r0, r6, r1
	ldrh	r0, [r0]
	cmp	r0, sb
	beq	.L0805E6CC
	movs	r0, #2
	orrs	r7, r0
.L0805E6CC:
	strh	r2, [r4, #0xc]
.L0805E6CE:
	strh	r3, [r4, #0xe]
.L0805E6D0:
	adds	r0, r7, #0
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0805E634, .-func_0805E634

@ ------------------------------------------------------------
@ func_0805E6E0  @ ROM 0x05E6E0  (594 bytes, 292 ins)  [Stan: func_0805E99C @ 0805E99C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E6E0
	.type func_0805E6E0, %function
func_0805E6E0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	str	r0, [sp, #0x24]
	adds	r7, r3, #0
	mov	sl, r1
	lsls	r2, r2, #3
	add	r2, sl
	str	r2, [sp, #0x28]
	cmp	sl, r2
	bne	.L0805E6FE
	b	.L0805E922
.L0805E6FE:
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	str	r0, [sp, #0x1c]
	str	r1, [sp, #0x20]
	ldr	r1, [sp, #0x1c]
	lsls	r0, r1, #0x10
	lsrs	r0, r0, #0x1e
	adds	r3, r0, #0
	lsrs	r1, r1, #0x1e
	cmp	r3, #0
	bne	.L0805E724
	movs	r3, #8
	mov	sb, r3
	mov	r0, sb
	lsls	r0, r1
	mov	sb, r0
	mov	r6, sb
	b	.L0805E744
.L0805E724:
	adds	r0, r1, #1
	lsrs	r0, r0, #1
	adds	r0, #1
	movs	r2, #8
	lsls	r2, r0
	movs	r0, #8
	cmp	r1, #1
	beq	.L0805E736
	lsrs	r0, r2, #1
.L0805E736:
	cmp	r3, #1
	beq	.L0805E740
	mov	sb, r2
	adds	r6, r0, #0
	b	.L0805E744
.L0805E740:
	mov	sb, r0
	adds	r6, r2, #0
.L0805E744:
	ldr	r4, [sp, #0x1c]
	lsls	r0, r4, #7
	asrs	r5, r0, #0x17
	str	r5, [sp, #0xc]
	add	r1, sp, #0x1c
	movs	r0, #0
	ldrsb	r0, [r1, r0]
	str	r0, [sp, #0x10]
	ldr	r2, [r7, #0x14]
	mov	r8, r2
	adds	r3, r4, #0
	cmp	r2, #0
	bne	.L0805E7B0
	ldrb	r2, [r7, #0x10]
	movs	r4, #1
	adds	r0, r4, #0
	ands	r0, r2
	cmp	r0, #0
	beq	.L0805E782
	adds	r0, r5, r6
	rsbs	r0, r0, #0
	str	r0, [sp, #0xc]
	lsls	r1, r3, #3
	lsrs	r1, r1, #0x1f
	eors	r1, r4
	ands	r1, r4
	lsls	r1, r1, #0x1c
	ldr	r0, [pc, #0x2c]
	ands	r0, r3
	orrs	r0, r1
	str	r0, [sp, #0x1c]
.L0805E782:
	movs	r0, #2
	ands	r0, r2
	cmp	r0, #0
	beq	.L0805E848
	ldr	r0, [sp, #0x10]
	add	r0, sb
	rsbs	r0, r0, #0
	str	r0, [sp, #0x10]
	ldr	r2, [sp, #0x1c]
	lsls	r1, r2, #2
	lsrs	r1, r1, #0x1f
	eors	r1, r4
	ands	r1, r4
	lsls	r1, r1, #0x1d
	ldr	r0, [pc, #0xc]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x1c]
	b	.L0805E848
	.word	0xEFFFFFFF
	.word	0xDFFFFFFF
.L0805E7B0:
	ldrb	r3, [r7, #0x11]
	movs	r0, #7
	ands	r0, r3
	lsls	r0, r0, #0x19
	ldr	r2, [pc, #0x178]
	ands	r2, r4
	orrs	r2, r0
	movs	r0, #8
	ands	r0, r3
	lsrs	r0, r0, #3
	movs	r1, #1
	ands	r0, r1
	lsls	r0, r0, #0x1c
	ldr	r1, [pc, #0x16c]
	ands	r2, r1
	orrs	r2, r0
	movs	r0, #0x10
	ands	r0, r3
	lsrs	r0, r0, #4
	movs	r1, #1
	ands	r0, r1
	lsls	r0, r0, #0x1d
	ldr	r1, [pc, #0x15c]
	ands	r2, r1
	orrs	r2, r0
	str	r2, [sp, #0x1c]
	movs	r0, #0x1f
	ands	r3, r0
	lsls	r3, r3, #5
	adds	r3, #4
	ldr	r2, [sp, #0x24]
	adds	r3, r2, r3
	ldr	r2, [pc, #0x14c]
	ldrh	r1, [r3, #0xe]
	lsls	r1, r1, #0x10
	ldr	r4, [pc, #0x14c]
	ldrh	r0, [r3, #6]
	orrs	r0, r1
	str	r0, [sp, #4]
	ldrh	r1, [r3, #0x16]
	ldr	r0, [sp, #8]
	ands	r0, r2
	orrs	r0, r1
	ldrh	r1, [r3, #0x1e]
	lsls	r1, r1, #0x10
	ands	r0, r4
	orrs	r0, r1
	str	r0, [sp, #8]
	ldr	r0, [sp, #4]
	ldr	r1, [sp, #8]
	str	r0, [sp, #0x14]
	str	r1, [sp, #0x18]
	add	r0, sp, #0x14
	str	r0, [sp]
	add	r0, sp, #0xc
	add	r1, sp, #0x10
	adds	r2, r6, #0
	mov	r3, sb
	bl	func_0805E968
	mov	r3, r8
	cmp	r3, #3
	bne	.L0805E848
	lsrs	r1, r6, #0x1f
	adds	r1, r6, r1
	asrs	r1, r1, #1
	ldr	r0, [sp, #0xc]
	subs	r0, r0, r1
	str	r0, [sp, #0xc]
	mov	r0, sb
	lsrs	r1, r0, #0x1f
	add	r1, sb
	asrs	r1, r1, #1
	ldr	r0, [sp, #0x10]
	subs	r0, r0, r1
	str	r0, [sp, #0x10]
.L0805E848:
	movs	r2, #0
	ldrsh	r1, [r7, r2]
	ldr	r0, [sp, #0xc]
	adds	r3, r0, r1
	str	r3, [sp, #0xc]
	movs	r0, #2
	ldrsh	r1, [r7, r0]
	ldr	r0, [sp, #0x10]
	adds	r1, r0, r1
	str	r1, [sp, #0x10]
	mov	r2, r8
	cmp	r2, #0
	bne	.L0805E878
	adds	r0, r3, r6
	cmp	r0, #0
	ble	.L0805E916
	cmp	r3, #0xef
	bgt	.L0805E916
	mov	r2, sb
	adds	r0, r1, r2
	cmp	r0, #0
	ble	.L0805E916
	cmp	r1, #0x9f
	bgt	.L0805E916
.L0805E878:
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0xc8]
	ldr	r1, [sp, #0x1c]
	ands	r1, r2
	orrs	r1, r0
	mov	r0, r8
	movs	r2, #3
	ands	r0, r2
	lsls	r2, r0, #8
	ldr	r0, [pc, #0xbc]
	ands	r1, r0
	orrs	r1, r2
	ldr	r0, [r7, #0xc]
	movs	r2, #3
	ands	r0, r2
	lsls	r0, r0, #0xa
	ldr	r2, [pc, #0xb4]
	ands	r1, r2
	orrs	r1, r0
	ldrb	r2, [r7, #0x18]
	movs	r0, #1
	ands	r2, r0
	lsls	r2, r2, #0xc
	ldr	r0, [pc, #0xa8]
	ands	r1, r0
	orrs	r1, r2
	ldr	r0, [pc, #0xa8]
	ands	r3, r0
	lsls	r2, r3, #0x10
	ldr	r0, [pc, #0xa4]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp, #0x1c]
	ldr	r1, [sp, #0x20]
	lsls	r0, r1, #0x16
	lsrs	r0, r0, #0x16
	ldrh	r2, [r7, #6]
	adds	r0, r0, r2
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x94]
	ands	r2, r1
	orrs	r2, r0
	ldrh	r0, [r7, #8]
	movs	r3, #3
	ands	r0, r3
	lsls	r0, r0, #0xa
	ldr	r1, [pc, #0x74]
	ands	r2, r1
	orrs	r2, r0
	lsls	r1, r2, #0x10
	lsrs	r1, r1, #0x1c
	ldrh	r3, [r7, #4]
	adds	r1, r1, r3
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r0, #0xf
	ands	r1, r0
	lsls	r1, r1, #0xc
	ldr	r0, [pc, #0x70]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x20]
	ldr	r0, [sp, #0x24]
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0805E916
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r0, r1
	ldr	r0, [sp, #0x1c]
	str	r0, [r1]
	mov	r3, sp
	ldrh	r0, [r3, #0x20]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	ldr	r1, [sp, #0x24]
	strb	r0, [r1]
.L0805E916:
	movs	r2, #8
	add	sl, r2
	ldr	r3, [sp, #0x28]
	cmp	sl, r3
	beq	.L0805E922
	b	.L0805E6FE
.L0805E922:
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xF1FFFFFF
	.word	0xEFFFFFFF
	.word	0xDFFFFFFF
	.word	0xFFFF0000
	.word	0x0000FFFF
	.word	0xFFFFFF00
	.word	0xFFFFFCFF
	.word	0xFFFFF3FF
	.word	0xFFFFEFFF
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFC00
	.word	0xFFFF0FFF
	.size func_0805E6E0, .-func_0805E6E0

@ ------------------------------------------------------------
@ func_0805E968  @ ROM 0x05E968  (296 bytes, 143 ins)  [Stan: func_0805EC24 @ 0805EC24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805E968
	.type func_0805E968, %function
func_0805E968:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	mov	sb, r0
	mov	sl, r1
	ldr	r4, [sp, #0x20]
	lsrs	r2, r2, #1
	ldr	r0, [r0]
	adds	r0, r0, r2
	lsls	r7, r0, #8
	lsrs	r3, r3, #1
	ldr	r0, [r1]
	adds	r0, r0, r3
	lsls	r0, r0, #8
	mov	r8, r0
	movs	r0, #0
	ldrsh	r1, [r4, r0]
	lsls	r0, r1, #4
	adds	r0, r0, r1
	lsls	r0, r0, #4
	cmp	r0, #0
	bge	.L0805E99A
	adds	r0, #0xff
.L0805E99A:
	lsls	r0, r0, #8
	lsrs	r5, r0, #0x10
	movs	r2, #2
	ldrsh	r1, [r4, r2]
	lsls	r0, r1, #4
	adds	r0, r0, r1
	lsls	r0, r0, #4
	cmp	r0, #0
	bge	.L0805E9AE
	adds	r0, #0xff
.L0805E9AE:
	lsls	r0, r0, #8
	lsrs	r2, r0, #0x10
	movs	r3, #4
	ldrsh	r1, [r4, r3]
	lsls	r0, r1, #4
	adds	r0, r0, r1
	lsls	r0, r0, #4
	cmp	r0, #0
	bge	.L0805E9C2
	adds	r0, #0xff
.L0805E9C2:
	lsls	r0, r0, #8
	lsrs	r3, r0, #0x10
	movs	r0, #6
	ldrsh	r1, [r4, r0]
	lsls	r0, r1, #4
	adds	r0, r0, r1
	lsls	r0, r0, #4
	cmp	r0, #0
	bge	.L0805E9D6
	adds	r0, #0xff
.L0805E9D6:
	lsls	r1, r0, #8
	lsls	r0, r5, #0x10
	asrs	r6, r0, #0x10
	asrs	r4, r1, #0x10
	adds	r1, r6, #0
	muls	r1, r4, r1
	lsls	r0, r2, #0x10
	asrs	r2, r0, #0x10
	lsls	r0, r3, #0x10
	asrs	r3, r0, #0x10
	adds	r0, r2, #0
	muls	r0, r3, r0
	subs	r1, r1, r0
	cmp	r1, #0
	bge	.L0805E9F6
	adds	r1, #0xff
.L0805E9F6:
	asrs	r5, r1, #8
	cmp	r5, #0
	beq	.L0805EA82
	adds	r1, r4, #0
	muls	r1, r7, r1
	mov	r0, r8
	muls	r0, r2, r0
	subs	r2, r1, r0
	mov	r1, r8
	muls	r1, r6, r1
	adds	r0, r3, #0
	muls	r0, r7, r0
	subs	r4, r1, r0
	movs	r0, #0x80
	lsls	r0, r0, #1
	cmp	r5, r0
	bne	.L0805EA2E
	adds	r0, r2, #0
	cmp	r2, #0
	bge	.L0805EA20
	adds	r0, #0xff
.L0805EA20:
	asrs	r6, r0, #8
	adds	r0, r4, #0
	cmp	r4, #0
	bge	.L0805EA2A
	adds	r0, #0xff
.L0805EA2A:
	asrs	r2, r0, #8
	b	.L0805EA68
.L0805EA2E:
	ldr	r0, [pc, #0x20]
	cmp	r5, r0
	bne	.L0805EA54
	adds	r0, r2, #0
	cmp	r2, #0
	bge	.L0805EA3C
	adds	r0, #0xff
.L0805EA3C:
	asrs	r6, r0, #8
	rsbs	r6, r6, #0
	adds	r0, r4, #0
	cmp	r4, #0
	bge	.L0805EA48
	adds	r0, #0xff
.L0805EA48:
	asrs	r2, r0, #8
	rsbs	r2, r2, #0
	b	.L0805EA68
	.word	0xFF000000
	.byte	0xFF
	.byte	0xFF
.L0805EA54:
	adds	r0, r2, #0
	adds	r1, r5, #0
	bl	func_080D0680
	adds	r6, r0, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080D0680
	adds	r2, r0, #0
.L0805EA68:
	subs	r1, r6, r7
	asrs	r1, r1, #8
	mov	r3, sb
	ldr	r0, [r3]
	adds	r0, r0, r1
	str	r0, [r3]
	mov	r0, r8
	subs	r1, r2, r0
	asrs	r1, r1, #8
	mov	r2, sl
	ldr	r0, [r2]
	adds	r0, r0, r1
	str	r0, [r2]
.L0805EA82:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0805E968, .-func_0805E968

@ ------------------------------------------------------------
@ func_0805EA90  @ ROM 0x05EA90  (212 bytes, 94 ins)  [Stan: func_0805ED4C @ 0805ED4C]
@   refs: 0x080E6E0C, 0x080E6E18
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805EA90
	.type func_0805EA90, %function
func_0805EA90:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0x18
	adds	r4, r0, #0
	adds	r5, r1, #0
	add	r1, sp, #0x14
	movs	r0, #0x1e
	movs	r2, #1
	movs	r3, #0
	mov	r8, r3
	strh	r0, [r1]
	strh	r2, [r1, #2]
	adds	r0, r4, #0
	bl	func_080084E4
	ldr	r0, [pc, #0xb0]
	str	r0, [r4, #4]
	str	r5, [r4, #8]
	mov	r0, r8
	str	r0, [r4, #0xc]
	movs	r0, #4
	bl	func_080005D4
	adds	r6, r0, #0
	add	r0, sp, #0xc
	bl	func_08008364
	add	r5, sp, #0x10
	adds	r0, r5, #0
	bl	func_08007714
	ldr	r0, [r4, #0xc]
	str	r0, [sp]
	add	r1, sp, #0xc
	str	r1, [sp, #4]
	str	r5, [sp, #8]
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #0x1f
	movs	r3, #0xf
	bl	func_08050A4C
	str	r0, [r4, #0x10]
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	adds	r0, r4, #0
	adds	r0, #0x14
	movs	r1, #1
	bl	func_08008B5C
	adds	r0, r4, #0
	adds	r0, #0x18
	movs	r1, #0
	bl	func_08008B5C
	adds	r0, r4, #0
	adds	r0, #0x1c
	movs	r1, #2
	bl	func_08008B5C
	ldr	r2, [pc, #0x50]
	adds	r1, r4, r2
	ldr	r0, [pc, #0x50]
	str	r0, [r1]
	mov	r3, r8
	str	r3, [r1, #4]
	ldr	r0, [r4, #0x10]
	movs	r1, #0xb
	bl	func_08050C24
	ldr	r1, [pc, #0x44]
	adds	r0, r4, r1
	mov	r2, r8
	strh	r2, [r0]
	ldr	r3, [pc, #0x40]
	adds	r0, r4, r3
	strh	r2, [r0]
	ldr	r0, [pc, #0x3c]
	adds	r1, r4, r0
	movs	r0, #2
	strh	r0, [r1]
	ldr	r1, [pc, #0x38]
	adds	r0, r4, r1
	strh	r2, [r0]
	ldr	r0, [r4, #8]
	ldr	r2, [pc, #0x34]
	adds	r0, r0, r2
	bl	func_0800E4C0
	ldr	r3, [pc, #0x30]
	adds	r1, r4, r3
	str	r0, [r1]
	adds	r0, r4, #0
	add	sp, #0x18
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6E0C
	.word	0x00006428
	.word	0x080E6E18
	.word	0x00006420
	.word	0x00006422
	.word	0x00006426
	.word	0x00006424
	.word	0x00001BD8
	.word	0x0000642C
	.size func_0805EA90, .-func_0805EA90

@ ------------------------------------------------------------
@ func_0805EB88  @ ROM 0x05EB88  (1968 bytes, 122 ins)  [Stan: func_0805EE44 @ 0805EE44]
@   refs: 0x0805EC54, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805EB88
	.type func_0805EB88, %function
func_0805EB88:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	str	r0, [sp, #0x30]
	adds	r5, r1, #0
	movs	r0, #0
	str	r0, [sp, #0x34]
	movs	r1, #0
	str	r1, [sp, #0x38]
	adds	r0, r5, #0
	bl	func_0800872C
	adds	r0, r5, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_08008920
	adds	r1, r0, #0
	ldr	r2, [sp, #0x38]
	str	r2, [r4]
	str	r2, [r4, #4]
	ldr	r0, [pc, #0x74]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xc
	bl	func_08009308
	str	r4, [sp, #4]
	adds	r0, r5, #0
	bl	func_0805F8FC
	adds	r0, r5, #0
	adds	r0, #0x18
	movs	r1, #0x25
	bl	func_08008B74
	ldr	r0, [sp, #4]
	ldr	r1, [pc, #0x58]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #0
	bl	func_08009354
	adds	r0, r5, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	ldr	r3, [pc, #0x40]
	adds	r1, r5, r3
	movs	r0, #4
	strh	r0, [r1]
	mov	r4, sp
	adds	r4, #8
	str	r4, [sp, #0x40]
	mov	r7, sp
	adds	r7, #0x28
	str	r7, [sp, #0x44]
.L0805EC1C:
	adds	r0, r5, #0
	bl	func_080087D0
	adds	r0, r5, #0
	bl	func_080088C0
	ldr	r1, [pc, #0x20]
	adds	r0, r5, r1
	ldrh	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #9
	bls	.L0805EC3A
	b	.L0805F2E2
.L0805EC3A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x00006422
	.word	0x0805EC54
	.word	0x0805EC7C
	.word	0x0805ECA8
	.word	0x0805ECCC
	.word	0x0805ECF8
	.word	0x0805ED3A
	.word	0x0805EE60
	.word	0x0805EE7C
	.word	0x0805EEA0
	.word	0x0805EF3E
	.word	0x0805F2D2
	.word	0x49089801
	.word	0x2202300C
	.word	0xF7AA2300
	.word	0x1C28FB65
	.word	0xFE5CF7A9
	.word	0x99016882
	.word	0xF0746912
	.word	0x4A02FA19
	.word	0xE09918A9
	.word	0x00000889
	.word	0x00006422
	.word	0x04189B0D
	.word	0x19004C05
	.word	0x970D0C07
	.word	0xDB002800
	.word	0x4803E313
	.word	0x20031829
	.word	0xE30E8008
	.word	0xFFFF0000
	.word	0x00006422
	.word	0x49089801
	.word	0x2201300C
	.word	0xF7AA2300
	.word	0x1C28FB3D
	.word	0xFE34F7A9
	.word	0x99016882
	.word	0xF0746912
	.word	0x4A02F9F1
	.word	0xE07118A9
	.word	0x00000889
	.word	0x00006422
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0x4B09E2ED
	.word	0x210518E8
	.word	0x4C088001
	.word	0x27001928
	.word	0x28015FC0
	.word	0x2801D005
	.word	0x280CDB0A
	.word	0x280BDC08
	.word	0x203CDB06
	.word	0xE2DA900D
	.word	0x00006422
	.word	0x00006420
	.word	0x910D2100
	.word	0x9A0DE2D3
	.word	0x4B0D0410
	.word	0x0C0418C0
	.word	0x2800940D
	.word	0xE2CADB00
	.word	0x19E94F0A
	.word	0x20062200
	.word	0x49098008
	.word	0x80021868
	.word	0x18A84A08
	.word	0x5EC02300
	.word	0xD86B280D
	.word	0x49060080
	.word	0x68001840
	.word	0x00004687
	.word	0xFFFF0000
	.word	0x00006422
	.word	0x00006426
	.word	0x00006420
	.word	0x0805ED88
	.word	0x0805EDC0
	.word	0x0805EDD0
	.word	0x0805EDE0
	.word	0x0805EE40
	.word	0x0805EE40
	.word	0x0805EE40
	.word	0x0805EE40
	.word	0x0805EE40
	.word	0x0805EE40
	.word	0x0805EDF0
	.word	0x0805EE00
	.word	0x0805EE10
	.word	0x0805EE20
	.word	0x0805EE30
	.word	0x19294C02
	.word	0x80082000
	.word	0x0000E28B
	.word	0x00006424
	.word	0x19E94F02
	.word	0x80082004
	.word	0x0000E283
	.word	0x00006424
	.word	0x18294802
	.word	0x80082005
	.word	0x0000E27B
	.word	0x00006424
	.word	0x18A94A02
	.word	0x8008200E
	.word	0x0000E273
	.word	0x00006424
	.word	0x18E94B02
	.word	0x80082010
	.word	0x0000E26B
	.word	0x00006424
	.word	0x19294C02
	.word	0x80082013
	.word	0x0000E263
	.word	0x00006424
	.word	0x19E94F02
	.word	0x80082016
	.word	0x0000E25B
	.word	0x00006424
	.word	0x18294802
	.word	0x80082019
	.word	0x0000E253
	.word	0x00006424
	.word	0x910D21B4
	.word	0x18A94A04
	.word	0x80082002
	.word	0x18E94B03
	.word	0x80082007
	.word	0x0000E245
	.word	0x00006426
	.word	0x00006422
	.word	0x19284C04
	.word	0x5FC02700
	.word	0xD0002802
	.word	0x4802E239
	.word	0xE00E1829
	.word	0x00006426
	.word	0x00006422
	.word	0x0408990D
	.word	0x18804A05
	.word	0x930D0C03
	.word	0xDB002800
	.word	0x4C03E229
	.word	0x20081929
	.word	0xE2248008
	.word	0xFFFF0000
	.word	0x00006422
	.word	0x19E94F0F
	.word	0x1C50880A
	.word	0x04008008
	.word	0x280D1400
	.word	0x1C10DC32
	.word	0x04003808
	.word	0x28020C00
	.word	0x9801D814
	.word	0x300C4908
	.word	0x23002201
	.word	0xFA5AF7AA
	.word	0xF7A91C28
	.word	0x6882FD3B
	.word	0x69129901
	.word	0xF8F8F074
	.word	0x0000E013
	.word	0x00006420
	.word	0x00000889
	.word	0x49099801
	.word	0x2202300C
	.word	0xF7AA2300
	.word	0x1C28FA45
	.word	0xFD26F7A9
	.word	0x99016882
	.word	0xF0746912
	.word	0x4803F8E3
	.word	0x20091829
	.word	0x0000E016
	.word	0x00000889
	.word	0x00006422
	.word	0x49159801
	.word	0x2201300C
	.word	0xF7AA2301
	.word	0x1C28FA2D
	.word	0xFD0EF7A9
	.word	0x99016882
	.word	0xF0746912
	.word	0x4A0FF8CB
	.word	0x200A18A9
	.word	0x98018008
	.word	0x42486801
	.word	0x28004308
	.word	0xE1CADA00
	.word	0x425B2301
	.word	0x4C09469A
	.word	0x88001928
	.word	0x04003801
	.word	0x280C1400
	.word	0xE086D900
	.word	0x49050080
	.word	0x68001840
	.word	0x00004687
	.word	0x00000889
	.word	0x00006422
	.word	0x00006420
	.word	0x0805EF80
	.word	0x0805EFB4
	.word	0x0805EFC4
	.word	0x0805F000
	.word	0x0805F000
	.word	0x0805F000
	.word	0x0805F000
	.word	0x0805F000
	.word	0x0805F000
	.word	0x0805EFE0
	.word	0x0805F020
	.word	0x0805F03C
	.word	0x0805F05C
	.word	0x0805EFC4
	.word	0x46BA2700
	.word	0x18294801
	.word	0x0000E029
	.word	0x00006422
	.word	0xF7A91C28
	.word	0x466AFCAB
	.word	0x015B2392
	.word	0x80111C19
	.word	0x4C018001
	.word	0xE01A1929
	.word	0x00006422
	.word	0xF7A91C28
	.word	0x466AFC9D
	.word	0x017F2782
	.word	0x80111C39
	.word	0x48028001
	.word	0x20031829
	.word	0xE03A8008
	.word	0x00006422
	.word	0x18684905
	.word	0x5E802200
	.word	0x00403802
	.word	0x4B034682
	.word	0x200118E9
	.word	0xE02C8008
	.word	0x00006420
	.word	0x00006422
	.word	0x19294C04
	.word	0x80082003
	.word	0x19E84F03
	.word	0x5E402100
	.word	0x0000E01C
	.word	0x00006422
	.word	0x00006420
	.word	0x920D2278
	.word	0x18E94B04
	.word	0x80082002
	.word	0x19284C03
	.word	0x5FC02700
	.word	0x0000E00C
	.word	0x00006422
	.word	0x00006420
	.word	0x18294819
	.word	0x80082001
	.word	0x18684918
	.word	0x5E802200
	.word	0x00403803
	.word	0x20014682
	.word	0x45824240
	.word	0xE132D100
	.word	0xF7A91C28
	.word	0x1C06FC4B
	.word	0x009C4653
	.word	0x020918E1
	.word	0x31201949
	.word	0x4A0EA802
	.word	0x00DB23A0
	.word	0xFF3CF7A9
	.word	0x970F9F10
	.word	0x68F06871
	.word	0x42819412
	.word	0x2900D012
	.word	0x1C08D005
	.word	0xC91C1C39
	.word	0x6809C01C
	.word	0x68706001
	.word	0x60703010
	.word	0x0000E070
	.word	0x00006422
	.word	0x00006420
	.word	0x0600F000
	.word	0x20019113
	.word	0x68319007
	.word	0x1A789F13
	.word	0x94061104
	.word	0xA806AA07
	.word	0xD2002C01
	.word	0x68001C10
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0701C20
	.word	0x46A1FCC1
	.word	0xD1022800
	.word	0xF0744648
	.word	0x6831F939
	.word	0x2000E001
	.word	0x1C044681
	.word	0x1C0A46A0
	.word	0x981346C4
	.word	0xD00E4282
	.word	0x29004661
	.word	0x4660D005
	.word	0xC9981C11
	.word	0x6809C098
	.word	0x32106001
	.word	0x44842010
	.word	0x428A9913
	.word	0x4664D1F0
	.word	0x28019807
	.word	0x2C00D109
	.word	0x1C20D005
	.word	0xC98C990F
	.word	0x6809C08C
	.word	0x34106001
	.word	0x4684E013
	.word	0x28001C22
	.word	0x2A00D00E
	.word	0x1C10D005
	.word	0xC998990F
	.word	0x6809C098
	.word	0x20016001
	.word	0x44844240
	.word	0x46613210
	.word	0xD1F02900
	.word	0x68721C14
	.word	0x1C086831
	.word	0xD0024291
	.word	0x42903010
	.word	0x2900D1FC
	.word	0x1C08D002
	.word	0xFCA6F070
	.word	0x44404648
	.word	0x60324642
	.word	0x60F06074
	.word	0xF7A91C28
	.word	0x1C06FBB7
	.word	0x44519912
	.word	0x19490209
	.word	0x00DB23A4
	.word	0xA80218C9
	.word	0x3B204A0A
	.word	0xFEA8F7A9
	.word	0x46A29C10
	.word	0x68F06871
	.word	0xD00D4281
	.word	0xD0052900
	.word	0x1C211C08
	.word	0xC08CC98C
	.word	0x60016809
	.word	0x30106870
	.word	0xE06A6070
	.word	0x0600E800
	.word	0x20019113
	.word	0x68319009
	.word	0x1A609C13
	.word	0x94081104
	.word	0xA808AA09
	.word	0xD2002C01
	.word	0x68001C10
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0701C20
	.word	0x46A1FC33
	.word	0xD1022800
	.word	0xF0744648
	.word	0x6831F8AB
	.word	0x2000E001
	.word	0x1C044681
	.word	0x1C0A46A0
	.word	0x9F1346C4
	.word	0xD00D42BA
	.word	0x28004660
	.word	0x1C11D004
	.word	0xC098C998
	.word	0x60016809
	.word	0x20103210
	.word	0x99134484
	.word	0xD1F1428A
	.word	0x98094664
	.word	0xD1092801
	.word	0xD0052C00
	.word	0x46511C20
	.word	0xC08CC98C
	.word	0x60016809
	.word	0xE0133410
	.word	0x1C224684
	.word	0xD00E2800
	.word	0xD0052A00
	.word	0x46511C10
	.word	0xC098C998
	.word	0x60016809
	.word	0x42402001
	.word	0x32104484
	.word	0x29004661
	.word	0x1C14D1F0
	.word	0x68316872
	.word	0x42911C08
	.word	0x3010D002
	.word	0xD1FC4290
	.word	0xD0022900
	.word	0xF0701C08
	.word	0x4648FC19
	.word	0x46424440
	.word	0x60746032
	.word	0x1C2860F0
	.word	0xFB2EF7A9
	.word	0x23E2466A
	.word	0x1C19015B
	.word	0x80018011
	.word	0x9801E007
	.word	0x42486801
	.word	0x28004308
	.word	0x2401DB01
	.byte	0x0E
	.byte	0x94
.L0805F2E2:
	adds	r0, r5, #0
	bl	func_0805F338
	ldr	r7, [sp, #0x38]
	cmp	r7, #0
	bne	.L0805F2F0
	b	.L0805EC1C
.L0805F2F0:
	movs	r0, #0
	str	r0, [sp, #8]
	ldr	r1, [sp, #0x40]
	str	r1, [sp, #0x28]
	ldr	r2, [sp, #0x44]
	str	r0, [r2, #4]
	str	r0, [r1]
	ldr	r3, [sp, #0x30]
	str	r0, [r3]
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L0805F314
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805F314:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L0805F326
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805F326:
	ldr	r0, [sp, #0x30]
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0805EB88, .-func_0805EB88

@ ------------------------------------------------------------
@ func_0805F338  @ ROM 0x05F338  (1462 bytes, 47 ins)  [Stan: func_0805F5F4 @ 0805F5F4]
@   refs: 0x0805F398
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805F338
	.type func_0805F338, %function
func_0805F338:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	ldr	r0, [r7, #0x10]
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
	adds	r1, r7, #0
	adds	r1, #0x14
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bls	.L0805F38A
	b	.L0805F8E0
.L0805F38A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0805F398
	.word	0x0805F3B4
	.word	0x0805F8E0
	.word	0x0805F8E0
	.word	0x0805F3E8
	.word	0x0805F8E0
	.word	0x0805F8E0
	.word	0x0805F8E0
	.word	0x187C4907
	.word	0x5EA02200
	.word	0xD10B2800
	.word	0xF7F16938
	.word	0x6938FC1D
	.word	0xFB8EF7F1
	.word	0x80202003
	.word	0x0000E286
	.word	0x00006426
	.word	0xD1022806
	.word	0x80202000
	.word	0x2002E27E
	.word	0xE27B8020
	.word	0x18FC4B05
	.word	0x5E602100
	.word	0xD1072805
	.word	0xF7F16938
	.word	0x2001FB83
	.word	0xE26F8020
	.word	0x00006426
	.word	0xD1032806
	.word	0xF7F16938
	.word	0xE267FB79
	.word	0xD0002803
	.word	0x2005E264
	.word	0x4A068020
	.word	0x230018B8
	.word	0x28195EC0
	.word	0xE25BD900
	.word	0x49030080
	.word	0x68001840
	.word	0x00004687
	.word	0x00006424
	.word	0x0805F43C
	.word	0x0805F4A4
	.word	0x0805F4E0
	.word	0x0805F51C
	.word	0x0805F558
	.word	0x0805F570
	.word	0x0805F588
	.word	0x0805F5C0
	.word	0x0805F5FC
	.word	0x0805F8E0
	.word	0x0805F638
	.word	0x0805F674
	.word	0x0805F6B0
	.word	0x0805F8E0
	.word	0x0805F8E0
	.word	0x0805F6C8
	.word	0x0805F704
	.word	0x0805F710
	.word	0x0805F74C
	.word	0x0805F788
	.word	0x0805F7A0
	.word	0x0805F7DC
	.word	0x0805F818
	.word	0x0805F830
	.word	0x0805F86C
	.word	0x0805F8A8
	.word	0x0805F8CC
	.word	0x49096938
	.word	0xFBA4F7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xFB3AF7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x80082001
	.word	0x0000E20A
	.word	0x080FAABC
	.word	0x080FAAC0
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49096938
	.word	0xFB86F7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xFB1CF7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x80082002
	.word	0x0000E1EC
	.word	0x080FAB08
	.word	0x080FAB0C
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49096938
	.word	0xFB68F7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xFAFEF7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x80082003
	.word	0x0000E1CE
	.word	0x080FAABC
	.word	0x080FAB5C
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49036938
	.word	0xFB4AF7F1
	.word	0x49026938
	.word	0x0000E1A6
	.word	0x080FAB08
	.word	0x080FAB94
	.word	0x49036938
	.word	0xFB3EF7F1
	.word	0x49026938
	.word	0x0000E19A
	.word	0x080FABA4
	.word	0x080FABB0
	.word	0x49086938
	.word	0xFB32F7F1
	.word	0x49076938
	.word	0x18FA4B07
	.word	0xFAC8F7F1
	.word	0x18784906
	.word	0x80012106
	.word	0x18B84A05
	.word	0xE1998001
	.word	0x080FAABC
	.word	0x080FAC58
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49096938
	.word	0xFB16F7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xFAACF7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x80082007
	.word	0x0000E17C
	.word	0x080FAB08
	.word	0x080FAC90
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49096938
	.word	0xFAF8F7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xFA8EF7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x80082009
	.word	0x0000E15E
	.word	0x080FABA4
	.word	0x080FACF8
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49096938
	.word	0xFADAF7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xFA70F7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x8008200A
	.word	0x0000E140
	.word	0x080FAB08
	.word	0x080FAD50
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49096938
	.word	0xFABCF7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xFA52F7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x8008200B
	.word	0x0000E122
	.word	0x080FABA4
	.word	0x080FAD6C
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49036938
	.word	0xFA9EF7F1
	.word	0x49026938
	.word	0x0000E0FA
	.word	0x080FAABC
	.word	0x080FADB4
	.word	0x49096938
	.word	0xFA92F7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xFA28F7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x8008200F
	.word	0x0000E0F8
	.word	0x080FADF0
	.word	0x080FADF8
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49016938
	.word	0x0000E0D4
	.word	0x080FAE14
	.word	0x49096938
	.word	0xFA6EF7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xFA04F7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x80082011
	.word	0x0000E0D4
	.word	0x080FAE1C
	.word	0x080FAE24
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49096938
	.word	0xFA50F7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xF9E6F7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x80082012
	.word	0x0000E0B6
	.word	0x080FAE1C
	.word	0x080FAE58
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49036938
	.word	0xFA32F7F1
	.word	0x49026938
	.word	0x0000E08E
	.word	0x080FAE1C
	.word	0x080FAEAC
	.word	0x49096938
	.word	0xFA26F7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xF9BCF7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x80082014
	.word	0x0000E08C
	.word	0x080FABA4
	.word	0x080FAF28
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49096938
	.word	0xFA08F7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xF99EF7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x80082015
	.word	0x0000E06E
	.word	0x080FABA4
	.word	0x080FAFBC
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49036938
	.word	0xF9EAF7F1
	.word	0x49026938
	.word	0x0000E046
	.word	0x080FABA4
	.word	0x080FAFF4
	.word	0x49096938
	.word	0xF9DEF7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xF974F7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x80082017
	.word	0x0000E044
	.word	0x080FAE1C
	.word	0x080FB034
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49096938
	.word	0xF9C0F7F1
	.word	0x49086938
	.word	0x18FA4B08
	.word	0xF956F7F1
	.word	0x18394807
	.word	0x80082006
	.word	0x18B94A06
	.word	0x80082018
	.word	0x0000E026
	.word	0x080FAE1C
	.word	0x080FB054
	.word	0x00006428
	.word	0x00006426
	.word	0x00006424
	.word	0x49056938
	.word	0xF9A2F7F1
	.word	0x49046938
	.word	0x18FA4B04
	.word	0xF938F7F1
	.word	0x0000E010
	.word	0x080FABA4
	.word	0x080FB0B0
	.word	0x00006428
	.word	0x49086938
	.word	0xF990F7F1
	.word	0x49076938
	.word	0x18FA4B07
	.word	0xF926F7F1
.L0805F8E0:
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FABA4
	.word	0x080FB0F4
	.word	0x00006428
	.size func_0805F338, .-func_0805F338

@ ------------------------------------------------------------
@ func_0805F8FC  @ ROM 0x05F8FC  (232 bytes, 101 ins)  [Stan: func_0805FBB8 @ 0805FBB8]
@   refs: 0x080FAA6C, 0x084C91C0, 0x084CDB7C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805F8FC
	.type func_0805F8FC, %function
func_0805F8FC:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r6, r0, #0
	ldr	r1, [pc, #0xe0]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	ldr	r4, [pc, #0xd8]
	ldr	r1, [pc, #0xdc]
	movs	r5, #0x80
	lsls	r5, r5, #4
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0xd0]
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0xcc]
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r0, [pc, #0xc4]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	ldr	r0, [pc, #0xc0]
	movs	r4, #0xa0
	lsls	r4, r4, #0x13
	adds	r1, r4, #0
	movs	r2, #0x40
	bl	func_08008E6C
	ldr	r1, [pc, #0xb4]
	adds	r0, r1, #0
	strh	r0, [r4]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	movs	r3, #0xe2
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r4, #0
	strh	r2, [r0]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x98]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x8c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x80]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x18]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1a]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1c]
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	adds	r6, #0x20
	ldr	r5, [pc, #0x48]
	movs	r4, #0x13
.L0805F9C8:
	ldm	r5!, {r0}
	adds	r1, r6, #0
	bl	func_080D07E4
	movs	r0, #0xa0
	lsls	r0, r0, #3
	adds	r6, r6, r0
	subs	r4, #1
	cmp	r4, #0
	bge	.L0805F9C8
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x06007FE0
	.word	0x10661066
	.word	0x0600E000
	.word	0x0600E800
	.word	0x0600F000
	.word	0x084C91C0
	.word	0x084CDB7C
	.word	0x00007FFF
	.word	0x00001E43
	.word	0x00001D42
	.word	0x00001C41
	.word	0x080FAA6C
	.size func_0805F8FC, .-func_0805F8FC

@ ------------------------------------------------------------
@ func_0805FA14  @ ROM 0x05FA14  (42 bytes, 19 ins)  [Stan: func_0805FCD0 @ 0805FCD0]
@   refs: 0x080E6E28
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805FA14
	.type func_0805FA14, %function
func_0805FA14:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	ldr	r0, [pc, #0x20]
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_0805EA90
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6E28
	.word	0x00006430
	.size func_0805FA14, .-func_0805FA14

@ ------------------------------------------------------------
@ func_0805FA48  @ ROM 0x05FA48  (60 bytes, 27 ins)  [Stan: func_0805FD04 @ 0805FD04]
@   refs: 0x080E6E28
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805FA48
	.type func_0805FA48, %function
func_0805FA48:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0805FA64
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805FA64:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0805FA76
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805FA76:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6E28
	.size func_0805FA48, .-func_0805FA48

@ ------------------------------------------------------------
@ func_0805FA88  @ ROM 0x05FA88  (52 bytes, 24 ins)  [Stan: func_0805FD44 @ 0805FD44]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805FA88
	.type func_0805FA88, %function
func_0805FA88:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r1, [r4, #4]
	mov	r0, sp
	bl	func_0805EB88
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L0805FAAA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0805FAAA:
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0805FA88, .-func_0805FA88

@ ------------------------------------------------------------
@ func_0805FABC  @ ROM 0x05FABC  (406 bytes, 198 ins)  [Stan: func_0805FD78 @ 0805FD78]
@   refs: 0x080E6EB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805FABC
	.type func_0805FABC, %function
func_0805FABC:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x18
	bl	func_08075AD8
	ldr	r0, [pc, #0x184]
	str	r0, [r5, #4]
	movs	r1, #0x90
	lsls	r1, r1, #1
	adds	r0, r5, r1
	str	r4, [r0]
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r6, r5, r0
	movs	r0, #0
	str	r0, [r6]
	mov	r1, sp
	str	r0, [sp]
	strh	r0, [r1, #4]
	str	r0, [sp]
	movs	r1, #0x94
	lsls	r1, r1, #1
	adds	r2, r5, r1
	cmp	r2, #0
	beq	.L0805FAFC
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
.L0805FAFC:
	ldr	r0, [r6]
	adds	r0, #1
	str	r0, [r6]
	movs	r0, #0x90
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r0, [r4]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800C610
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	bge	.L0805FB40
	movs	r0, #1
	str	r0, [sp]
	adds	r1, r6, #0
	ldr	r0, [r1]
	cmp	r0, #6
	bhi	.L0805FB40
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0805FB3A
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
.L0805FB3A:
	ldr	r0, [r6]
	adds	r0, #1
	str	r0, [r6]
.L0805FB40:
	ldr	r0, [r4]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800CFA4
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	bge	.L0805FB7C
	movs	r0, #2
	str	r0, [sp]
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r2, r5, r0
	ldr	r0, [r2]
	cmp	r0, #6
	bhi	.L0805FB7C
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r3, r2, r0
	cmp	r3, #0
	beq	.L0805FB76
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r3]
	str	r1, [r3, #4]
.L0805FB76:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0805FB7C:
	ldr	r0, [r4]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800CFD4
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	bge	.L0805FBB8
	movs	r0, #3
	str	r0, [sp]
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r2, r5, r0
	ldr	r0, [r2]
	cmp	r0, #6
	bhi	.L0805FBB8
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r3, r2, r0
	cmp	r3, #0
	beq	.L0805FBB2
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r3]
	str	r1, [r3, #4]
.L0805FBB2:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0805FBB8:
	movs	r0, #4
	str	r0, [sp]
	movs	r1, #0x92
	lsls	r1, r1, #1
	adds	r2, r5, r1
	ldr	r0, [r2]
	cmp	r0, #6
	bhi	.L0805FBE0
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r3, r2, r0
	cmp	r3, #0
	beq	.L0805FBDA
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r3]
	str	r1, [r3, #4]
.L0805FBDA:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0805FBE0:
	movs	r0, #5
	str	r0, [sp]
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r2, r5, r0
	ldr	r0, [r2]
	cmp	r0, #6
	bhi	.L0805FC08
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r3, r2, r0
	cmp	r3, #0
	beq	.L0805FC02
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r3]
	str	r1, [r3, #4]
.L0805FC02:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0805FC08:
	movs	r0, #6
	str	r0, [sp]
	movs	r1, #0x92
	lsls	r1, r1, #1
	adds	r2, r5, r1
	ldr	r0, [r2]
	cmp	r0, #6
	bhi	.L0805FC30
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r3, r2, r0
	cmp	r3, #0
	beq	.L0805FC2A
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r3]
	str	r1, [r3, #4]
.L0805FC2A:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0805FC30:
	movs	r0, #0xb0
	lsls	r0, r0, #1
	adds	r1, r5, r0
	movs	r0, #0
	str	r0, [r1]
	movs	r1, #0x94
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r1, [r0]
	adds	r0, r5, #0
	bl	func_08069AC8
	adds	r0, r5, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6EB8
	.size func_0805FABC, .-func_0805FABC

@ ------------------------------------------------------------
@ func_0805FC58  @ ROM 0x05FC58  (7916 bytes, 3557 ins)  [Stan: func_0805FF14 @ 0805FF14]
@   refs: 0x080613AC, 0x080E6EA8, 0x080FB11C, 0x080FB128, 0x080FB12C, 0x080FB130, 0x080FB134, 0x080FB138 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0805FC58
	.type func_0805FC58, %function
func_0805FC58:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x184]
	add	sp, r4
	str	r0, [sp, #0x1c4]
	str	r1, [sp, #0x1c8]
	mov	sl, r2
	mov	r0, sl
	adds	r0, #0x14
	bl	func_08009AFC
	adds	r6, r0, #0
	add	r5, sp, #0x20
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x16
	bls	.L0805FC84
	movs	r4, #0x16
.L0805FC84:
	adds	r0, r5, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r5, r4
	movs	r1, #0
	mov	sb, r1
	strb	r1, [r0]
	adds	r7, r5, #0
	ldr	r2, [pc, #0x150]
	mov	r8, r2
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r6, r7, r0
	movs	r1, #0x16
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0805FCCA
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0805FCBA
	adds	r4, r5, #0
.L0805FCBA:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	mov	r3, sb
	strb	r3, [r0]
.L0805FCCA:
	add	r0, sp, #8
	adds	r1, r7, #0
	bl	func_080D32E0
	add	r0, sp, #8
	adds	r1, r0, #0
	movs	r2, #0x18
	bl	func_080D314C
	add	r4, sp, #8
	str	r4, [sp]
	ldr	r0, [sp, #0x1c4]
	ldr	r1, [sp, #0x1c8]
	mov	r2, sl
	movs	r3, #0x40
	bl	func_0807685C
	ldr	r5, [sp, #0x1c4]
	ldr	r7, [pc, #0x100]
	adds	r1, r5, r7
	ldr	r0, [pc, #0x100]
	str	r0, [r1]
	ldr	r0, [r5, #4]
	str	r0, [sp, #0x1cc]
	ldr	r2, [pc, #0xfc]
	add	r1, sp, #0x58
	movs	r0, #2
	strh	r0, [r1]
	strh	r0, [r1, #2]
	ldr	r0, [sp, #0x58]
	ldr	r1, [pc, #0xf4]
	adds	r4, r5, r1
	str	r2, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r0, [r5]
	bl	func_08008918
	adds	r6, r0, #0
	movs	r3, #0x38
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0x38
	adds	r1, r4, #0
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #0x38
	mov	r8, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	mov	sl, r8
	cmp	r1, r0
	beq	.L0805FE14
	cmp	r1, #0
	beq	.L0805FD50
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805FD50:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r3, sp
	adds	r3, #0x64
	str	r3, [sp, #0x22c]
	movs	r5, #0xc8
	lsls	r5, r5, #3
	ldr	r4, [sp, #0x1c4]
	adds	r5, r4, r5
	str	r5, [sp, #0x1f4]
	mov	r7, sp
	adds	r7, #0x70
	str	r7, [sp, #0x230]
	ldr	r0, [pc, #0x90]
	adds	r0, r4, r0
	str	r0, [sp, #0x1f8]
	mov	r1, sp
	adds	r1, #0x7c
	str	r1, [sp, #0x234]
	movs	r2, #0xe9
	lsls	r2, r2, #3
	adds	r2, r4, r2
	str	r2, [sp, #0x1fc]
	adds	r3, #0x24
	str	r3, [sp, #0x23c]
	ldr	r5, [pc, #0x7c]
	adds	r5, r4, r5
	str	r5, [sp, #0x200]
	adds	r7, #0x24
	str	r7, [sp, #0x240]
	movs	r0, #0x85
	lsls	r0, r0, #4
	adds	r0, r4, r0
	str	r0, [sp, #0x204]
	adds	r1, #0x24
	str	r1, [sp, #0x244]
	ldr	r2, [pc, #0x6c]
	adds	r2, r4, r2
	str	r2, [sp, #0x208]
	adds	r3, #0x74
	str	r3, [sp, #0x248]
	ldr	r5, [pc, #0x64]
	adds	r5, r4, r5
	str	r5, [sp, #0x20c]
	movs	r7, #0x80
	lsls	r7, r7, #1
	add	r7, sp, r7
	str	r7, [sp, #0x24c]
	mov	r0, sp
	adds	r0, #0x48
	str	r0, [sp, #0x228]
	movs	r1, #0xaa
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x274]
	ldr	r2, [pc, #0x4c]
	adds	r2, r4, r2
	str	r2, [sp, #0x224]
	movs	r3, #0xac
	lsls	r3, r3, #1
	add	r3, sp, r3
	str	r3, [sp, #0x278]
	movs	r4, #0xb2
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x27c]
	movs	r5, #0xb4
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x280]
	movs	r7, #0x38
	lsls	r7, r7, #0x10
	str	r7, [sp, #0x238]
	b	.L0805FF7A
	.word	0xFD640000
	.word	0xB11CFFFF
	.word	0x05B4080F
	.word	0x6EA80000
	.word	0xB128080E
	.word	0x05BC080F
	.word	0x06C40000
	.word	0x07CC0000
	.word	0x08D40000
	.word	0x09580000
	.word	0x15680000
	.byte	0x00
	.byte	0x00
.L0805FE14:
	str	r1, [sp, #0x294]
	movs	r0, #1
	str	r0, [sp, #0x60]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x5c]
	add	r1, sp, #0x60
	add	r0, sp, #0x5c
	cmp	r4, #1
	bhs	.L0805FE2C
	adds	r0, r1, #0
.L0805FE2C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0805FE4A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0805FE4E
	mov	r0, sb
	bl	func_080D3378
	b	.L0805FE4E
.L0805FE4A:
	movs	r0, #0
	mov	sb, r0
.L0805FE4E:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r4, sp
	adds	r4, #0x64
	str	r4, [sp, #0x22c]
	movs	r7, #0xc8
	lsls	r7, r7, #3
	ldr	r5, [sp, #0x1c4]
	adds	r7, r5, r7
	str	r7, [sp, #0x1f4]
	mov	r0, sp
	adds	r0, #0x70
	str	r0, [sp, #0x230]
	ldr	r1, [pc, #0xb0]
	adds	r1, r5, r1
	str	r1, [sp, #0x1f8]
	adds	r4, #0x18
	str	r4, [sp, #0x234]
	movs	r7, #0xe9
	lsls	r7, r7, #3
	adds	r7, r5, r7
	str	r7, [sp, #0x1fc]
	adds	r0, #0x18
	str	r0, [sp, #0x23c]
	ldr	r1, [pc, #0xa0]
	adds	r1, r5, r1
	str	r1, [sp, #0x200]
	adds	r4, #0x18
	str	r4, [sp, #0x240]
	movs	r7, #0x85
	lsls	r7, r7, #4
	adds	r7, r5, r7
	str	r7, [sp, #0x204]
	adds	r0, #0x18
	str	r0, [sp, #0x244]
	ldr	r1, [pc, #0x8c]
	adds	r1, r5, r1
	str	r1, [sp, #0x208]
	adds	r4, #0x68
	str	r4, [sp, #0x248]
	ldr	r7, [pc, #0x88]
	adds	r7, r5, r7
	str	r7, [sp, #0x20c]
	movs	r0, #0x80
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x24c]
	mov	r1, sp
	adds	r1, #0x48
	str	r1, [sp, #0x228]
	movs	r4, #0xaa
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x274]
	ldr	r7, [pc, #0x70]
	adds	r7, r5, r7
	str	r7, [sp, #0x224]
	movs	r0, #0xac
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x278]
	movs	r1, #0xb2
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x27c]
	movs	r4, #0xb4
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x280]
	movs	r5, #0x38
	lsls	r5, r5, #0x10
	str	r5, [sp, #0x238]
	ldr	r7, [sp, #0x294]
	cmp	r2, r7
	beq	.L0805FF02
.L0805FEE8:
	cmp	r3, #0
	beq	.L0805FEF8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805FEF8:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L0805FEE8
.L0805FF02:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x60]
	cmp	r0, #1
	bne	.L0805FF34
	cmp	r5, #0
	beq	.L0805FF1A
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805FF1A:
	adds	r5, #0x10
	b	.L0805FF56
	.word	0x06C40000
	.word	0x07CC0000
	.word	0x08D40000
	.word	0x09580000
	.word	0x15680000
	.byte	0x00
	.byte	0x00
.L0805FF34:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0805FF54
.L0805FF3C:
	cmp	r2, #0
	beq	.L0805FF4C
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805FF4C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0805FF3C
.L0805FF54:
	adds	r5, r2, #0
.L0805FF56:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0805FF66
.L0805FF60:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0805FF60
.L0805FF66:
	cmp	r0, #0
	beq	.L0805FF6E
	bl	func_080CFAE4
.L0805FF6E:
	ldr	r0, [sp, #0x298]
	add	r0, sb
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0805FF7A:
	ldr	r2, [pc, #0x60]
	movs	r1, #2
	add	r0, sp, #0x64
	strh	r1, [r0]
	ldr	r0, [sp, #0x22c]
	strh	r1, [r0, #2]
	ldr	r0, [sp, #0x64]
	str	r2, [sp]
	ldr	r1, [sp, #0x1f4]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r1, [sp, #0x1c4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	movs	r3, #0x3c
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0x38
	ldr	r1, [sp, #0x1f4]
	movs	r3, #0x80
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0805FFE0
	cmp	r1, #0
	beq	.L0805FFCC
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0805FFCC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r0, #0x3c
	lsls	r0, r0, #0x10
	str	r0, [sp, #0x260]
	b	.L080600AA
	.word	0xB12C0000
	.byte	0x0F
	.byte	0x08
.L0805FFE0:
	str	r1, [sp, #0x294]
	movs	r0, #1
	str	r0, [sp, #0x6c]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x68]
	add	r1, sp, #0x6c
	add	r0, sp, #0x68
	cmp	r4, #1
	bhs	.L0805FFF8
	adds	r0, r1, #0
.L0805FFF8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08060016
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806001A
	mov	r0, r8
	bl	func_080D3378
	b	.L0806001A
.L08060016:
	movs	r0, #0
	mov	r8, r0
.L0806001A:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	movs	r4, #0x3c
	lsls	r4, r4, #0x10
	str	r4, [sp, #0x260]
	ldr	r5, [sp, #0x294]
	cmp	r2, r5
	beq	.L08060048
.L0806002E:
	cmp	r3, #0
	beq	.L0806003E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806003E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x294]
	cmp	r2, r7
	bne	.L0806002E
.L08060048:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x6c]
	cmp	r0, #1
	bne	.L08060064
	cmp	r5, #0
	beq	.L08060060
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060060:
	adds	r5, #0x10
	b	.L08060086
.L08060064:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060084
.L0806006C:
	cmp	r2, #0
	beq	.L0806007C
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806007C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806006C
.L08060084:
	adds	r5, r2, #0
.L08060086:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060096
.L08060090:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08060090
.L08060096:
	cmp	r0, #0
	beq	.L0806009E
	bl	func_080CFAE4
.L0806009E:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080600AA:
	ldr	r2, [pc, #0x50]
	movs	r1, #2
	add	r0, sp, #0x70
	strh	r1, [r0]
	ldr	r0, [sp, #0x230]
	strh	r1, [r0, #2]
	ldr	r0, [sp, #0x70]
	str	r2, [sp]
	ldr	r1, [sp, #0x1f8]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r1, [sp, #0x1c4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r2, [pc, #0x30]
	add	r0, sp, #0x38
	ldr	r1, [sp, #0x1f8]
	movs	r3, #0x80
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08060104
	cmp	r1, #0
	beq	.L080600F4
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080600F4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080601CA
	.word	0x080FB130
	.word	0x06000800
.L08060104:
	str	r1, [sp, #0x294]
	movs	r0, #1
	str	r0, [sp, #0x78]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x74]
	add	r1, sp, #0x78
	add	r0, sp, #0x74
	cmp	r4, #1
	bhs	.L0806011E
	adds	r0, r1, #0
.L0806011E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806013C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08060140
	mov	r0, r8
	bl	func_080D3378
	b	.L08060140
.L0806013C:
	movs	r0, #0
	mov	r8, r0
.L08060140:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x294]
	cmp	r2, r7
	beq	.L08060168
.L0806014E:
	cmp	r3, #0
	beq	.L0806015E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806015E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L0806014E
.L08060168:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x78]
	cmp	r0, #1
	bne	.L08060184
	cmp	r5, #0
	beq	.L08060180
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060180:
	adds	r5, #0x10
	b	.L080601A6
.L08060184:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080601A4
.L0806018C:
	cmp	r2, #0
	beq	.L0806019C
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806019C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806018C
.L080601A4:
	adds	r5, r2, #0
.L080601A6:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080601B6
.L080601B0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080601B0
.L080601B6:
	cmp	r0, #0
	beq	.L080601BE
	bl	func_080CFAE4
.L080601BE:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080601CA:
	ldr	r2, [pc, #0x60]
	movs	r1, #2
	add	r0, sp, #0x7c
	strh	r1, [r0]
	ldr	r0, [sp, #0x234]
	strh	r1, [r0, #2]
	ldr	r0, [sp, #0x7c]
	str	r2, [sp]
	ldr	r1, [sp, #0x1fc]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r1, [sp, #0x1c4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	movs	r3, #0x44
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0x38
	ldr	r1, [sp, #0x1fc]
	movs	r3, #0x80
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08060230
	cmp	r1, #0
	beq	.L0806021C
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806021C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r0, #0x44
	lsls	r0, r0, #0x10
	str	r0, [sp, #0x1e4]
	b	.L080602FA
	.word	0xB1340000
	.byte	0x0F
	.byte	0x08
.L08060230:
	str	r1, [sp, #0x294]
	movs	r0, #1
	str	r0, [sp, #0x84]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x80]
	add	r1, sp, #0x84
	add	r0, sp, #0x80
	cmp	r4, #1
	bhs	.L08060248
	adds	r0, r1, #0
.L08060248:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08060266
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806026A
	mov	r0, r8
	bl	func_080D3378
	b	.L0806026A
.L08060266:
	movs	r0, #0
	mov	r8, r0
.L0806026A:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	movs	r4, #0x44
	lsls	r4, r4, #0x10
	str	r4, [sp, #0x1e4]
	ldr	r5, [sp, #0x294]
	cmp	r2, r5
	beq	.L08060298
.L0806027E:
	cmp	r3, #0
	beq	.L0806028E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806028E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x294]
	cmp	r2, r7
	bne	.L0806027E
.L08060298:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x84]
	cmp	r0, #1
	bne	.L080602B4
	cmp	r5, #0
	beq	.L080602B0
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080602B0:
	adds	r5, #0x10
	b	.L080602D6
.L080602B4:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080602D4
.L080602BC:
	cmp	r2, #0
	beq	.L080602CC
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080602CC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080602BC
.L080602D4:
	adds	r5, r2, #0
.L080602D6:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080602E6
.L080602E0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080602E0
.L080602E6:
	cmp	r0, #0
	beq	.L080602EE
	bl	func_080CFAE4
.L080602EE:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080602FA:
	ldr	r2, [pc, #0x60]
	movs	r0, #2
	add	r1, sp, #0x88
	strh	r0, [r1]
	ldr	r3, [sp, #0x23c]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x200]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r4, [sp, #0x1c4]
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	movs	r5, #0x48
	lsls	r2, r5, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0x38
	ldr	r1, [sp, #0x200]
	movs	r3, #0x80
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08060360
	cmp	r1, #0
	beq	.L0806034C
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806034C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r4, #0x48
	lsls	r4, r4, #0x10
	str	r4, [sp, #0x1e8]
	b	.L0806042A
	.word	0xB1380000
	.byte	0x0F
	.byte	0x08
.L08060360:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0x90
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x294]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x8c
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L0806037C
	adds	r0, r1, #0
.L0806037C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806039A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806039E
	mov	r0, r8
	bl	func_080D3378
	b	.L0806039E
.L0806039A:
	movs	r0, #0
	mov	r8, r0
.L0806039E:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	movs	r7, #0x48
	lsls	r7, r7, #0x10
	str	r7, [sp, #0x1e8]
	b	.L080603C2
.L080603AE:
	cmp	r3, #0
	beq	.L080603BE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080603BE:
	adds	r2, #0x10
	adds	r3, #0x10
.L080603C2:
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L080603AE
	adds	r5, r3, #0
	ldr	r1, [sp, #0x90]
	cmp	r1, #1
	bne	.L080603E4
	cmp	r5, #0
	beq	.L080603E0
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080603E0:
	adds	r5, #0x10
	b	.L08060406
.L080603E4:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060404
.L080603EC:
	cmp	r2, #0
	beq	.L080603FC
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080603FC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080603EC
.L08060404:
	adds	r5, r2, #0
.L08060406:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060416
.L08060410:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08060410
.L08060416:
	cmp	r0, #0
	beq	.L0806041E
	bl	func_080CFAE4
.L0806041E:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806042A:
	ldr	r2, [pc, #0x60]
	movs	r0, #2
	add	r1, sp, #0x94
	strh	r0, [r1]
	ldr	r3, [sp, #0x240]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x204]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r4, [sp, #0x1c4]
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	movs	r5, #0x4c
	lsls	r2, r5, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0x38
	ldr	r1, [sp, #0x204]
	movs	r3, #0x80
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08060490
	cmp	r1, #0
	beq	.L0806047C
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806047C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r4, #0x4c
	lsls	r4, r4, #0x10
	str	r4, [sp, #0x1ec]
	b	.L0806055A
	.word	0xB13C0000
	.byte	0x0F
	.byte	0x08
.L08060490:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0x9c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x294]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x98
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080604AC
	adds	r0, r1, #0
.L080604AC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080604CA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080604CE
	mov	r0, r8
	bl	func_080D3378
	b	.L080604CE
.L080604CA:
	movs	r0, #0
	mov	r8, r0
.L080604CE:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	movs	r7, #0x4c
	lsls	r7, r7, #0x10
	str	r7, [sp, #0x1ec]
	b	.L080604F2
.L080604DE:
	cmp	r3, #0
	beq	.L080604EE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080604EE:
	adds	r2, #0x10
	adds	r3, #0x10
.L080604F2:
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L080604DE
	adds	r5, r3, #0
	ldr	r1, [sp, #0x9c]
	cmp	r1, #1
	bne	.L08060514
	cmp	r5, #0
	beq	.L08060510
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060510:
	adds	r5, #0x10
	b	.L08060536
.L08060514:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060534
.L0806051C:
	cmp	r2, #0
	beq	.L0806052C
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806052C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806051C
.L08060534:
	adds	r5, r2, #0
.L08060536:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060546
.L08060540:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08060540
.L08060546:
	cmp	r0, #0
	beq	.L0806054E
	bl	func_080CFAE4
.L0806054E:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806055A:
	ldr	r2, [pc, #0x60]
	movs	r0, #2
	add	r1, sp, #0xa0
	strh	r0, [r1]
	ldr	r3, [sp, #0x244]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x208]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r4, [sp, #0x1c4]
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	movs	r5, #0x50
	lsls	r2, r5, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0x38
	ldr	r1, [sp, #0x208]
	movs	r3, #0x80
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080605C0
	cmp	r1, #0
	beq	.L080605AC
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080605AC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r4, #0x50
	lsls	r4, r4, #0x10
	str	r4, [sp, #0x1f0]
	b	.L0806068A
	.word	0xB1400000
	.byte	0x0F
	.byte	0x08
.L080605C0:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0xa8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x294]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080605DC
	adds	r0, r1, #0
.L080605DC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080605FA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080605FE
	mov	r0, r8
	bl	func_080D3378
	b	.L080605FE
.L080605FA:
	movs	r0, #0
	mov	r8, r0
.L080605FE:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	movs	r7, #0x50
	lsls	r7, r7, #0x10
	str	r7, [sp, #0x1f0]
	b	.L08060622
.L0806060E:
	cmp	r3, #0
	beq	.L0806061E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806061E:
	adds	r2, #0x10
	adds	r3, #0x10
.L08060622:
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L0806060E
	adds	r5, r3, #0
	ldr	r1, [sp, #0xa8]
	cmp	r1, #1
	bne	.L08060644
	cmp	r5, #0
	beq	.L08060640
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060640:
	adds	r5, #0x10
	b	.L08060666
.L08060644:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060664
.L0806064C:
	cmp	r2, #0
	beq	.L0806065C
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806065C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806064C
.L08060664:
	adds	r5, r2, #0
.L08060666:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060676
.L08060670:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08060670
.L08060676:
	cmp	r0, #0
	beq	.L0806067E
	bl	func_080CFAE4
.L0806067E:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806068A:
	ldr	r1, [sp, #0x1c4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x54
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0x38
	movs	r3, #0x80
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080606D0
	cmp	r1, #0
	beq	.L080606C2
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080606C2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08060798
	.word	0x79180000
	.byte	0x4D
	.byte	0x08
.L080606D0:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0xb0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x294]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xac
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080606EC
	adds	r0, r1, #0
.L080606EC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806070A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806070E
	mov	r0, r8
	bl	func_080D3378
	b	.L0806070E
.L0806070A:
	movs	r0, #0
	mov	r8, r0
.L0806070E:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x294]
	cmp	r2, r4
	beq	.L08060736
.L0806071C:
	cmp	r3, #0
	beq	.L0806072C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806072C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x294]
	cmp	r2, r5
	bne	.L0806071C
.L08060736:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xb0]
	cmp	r1, #1
	bne	.L08060752
	cmp	r5, #0
	beq	.L0806074E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806074E:
	adds	r5, #0x10
	b	.L08060774
.L08060752:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060772
.L0806075A:
	cmp	r2, #0
	beq	.L0806076A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806076A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806075A
.L08060772:
	adds	r5, r2, #0
.L08060774:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060784
.L0806077E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806077E
.L08060784:
	cmp	r0, #0
	beq	.L0806078C
	bl	func_080CFAE4
.L0806078C:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08060798:
	ldr	r2, [sp, #0x1c4]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x2c]
	add	r0, sp, #0x38
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x20
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080607D8
	cmp	r1, #0
	beq	.L080607C8
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080607C8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0806089C
	.word	0x084D7998
	.word	0x05000020
.L080607D8:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0xb8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x294]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080607F4
	adds	r0, r1, #0
.L080607F4:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08060812
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08060816
	mov	r0, r8
	bl	func_080D3378
	b	.L08060816
.L08060812:
	movs	r0, #0
	mov	r8, r0
.L08060816:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L08060834
.L08060820:
	cmp	r3, #0
	beq	.L08060830
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060830:
	adds	r2, #0x10
	adds	r3, #0x10
.L08060834:
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L08060820
	adds	r5, r3, #0
	ldr	r1, [sp, #0xb8]
	cmp	r1, #1
	bne	.L08060856
	cmp	r5, #0
	beq	.L08060852
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060852:
	adds	r5, #0x10
	b	.L08060878
.L08060856:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060876
.L0806085E:
	cmp	r2, #0
	beq	.L0806086E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806086E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806085E
.L08060876:
	adds	r5, r2, #0
.L08060878:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060888
.L08060882:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08060882
.L08060888:
	cmp	r0, #0
	beq	.L08060890
	bl	func_080CFAE4
.L08060890:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806089C:
	ldr	r1, [sp, #0x1c4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x58
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0x38
	movs	r3, #0x20
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080608E0
	cmp	r1, #0
	beq	.L080608D4
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080608D4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080609A8
	.word	0x084D84F8
.L080608E0:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0xc0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x294]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xbc
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080608FC
	adds	r0, r1, #0
.L080608FC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806091A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0806091E
	mov	r0, r8
	bl	func_080D3378
	b	.L0806091E
.L0806091A:
	movs	r0, #0
	mov	r8, r0
.L0806091E:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x294]
	cmp	r2, r4
	beq	.L08060946
.L0806092C:
	cmp	r3, #0
	beq	.L0806093C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806093C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x294]
	cmp	r2, r5
	bne	.L0806092C
.L08060946:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xc0]
	cmp	r1, #1
	bne	.L08060962
	cmp	r5, #0
	beq	.L0806095E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806095E:
	adds	r5, #0x10
	b	.L08060984
.L08060962:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060982
.L0806096A:
	cmp	r2, #0
	beq	.L0806097A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806097A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806096A
.L08060982:
	adds	r5, r2, #0
.L08060984:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060994
.L0806098E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0806098E
.L08060994:
	cmp	r0, #0
	beq	.L0806099C
	bl	func_080CFAE4
.L0806099C:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080609A8:
	ldr	r2, [sp, #0x1c4]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x2c]
	add	r0, sp, #0x38
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x20
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080609E8
	cmp	r1, #0
	beq	.L080609D8
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080609D8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08060AAC
	.word	0x084D8578
	.word	0x05000040
.L080609E8:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0xc8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x294]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08060A04
	adds	r0, r1, #0
.L08060A04:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08060A22
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08060A26
	mov	r0, r8
	bl	func_080D3378
	b	.L08060A26
.L08060A22:
	movs	r0, #0
	mov	r8, r0
.L08060A26:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L08060A44
.L08060A30:
	cmp	r3, #0
	beq	.L08060A40
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060A40:
	adds	r2, #0x10
	adds	r3, #0x10
.L08060A44:
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L08060A30
	adds	r5, r3, #0
	ldr	r1, [sp, #0xc8]
	cmp	r1, #1
	bne	.L08060A66
	cmp	r5, #0
	beq	.L08060A62
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060A62:
	adds	r5, #0x10
	b	.L08060A88
.L08060A66:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060A86
.L08060A6E:
	cmp	r2, #0
	beq	.L08060A7E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060A7E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08060A6E
.L08060A86:
	adds	r5, r2, #0
.L08060A88:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060A98
.L08060A92:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08060A92
.L08060A98:
	cmp	r0, #0
	beq	.L08060AA0
	bl	func_080CFAE4
.L08060AA0:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08060AAC:
	ldr	r1, [sp, #0x1c4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x5c
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0x38
	movs	r3, #0x20
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08060AF0
	cmp	r1, #0
	beq	.L08060AE4
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060AE4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08060BB8
	.word	0x084D9078
.L08060AF0:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0xd0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x294]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xcc
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08060B0C
	adds	r0, r1, #0
.L08060B0C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08060B2A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08060B2E
	mov	r0, r8
	bl	func_080D3378
	b	.L08060B2E
.L08060B2A:
	movs	r0, #0
	mov	r8, r0
.L08060B2E:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x294]
	cmp	r2, r4
	beq	.L08060B56
.L08060B3C:
	cmp	r3, #0
	beq	.L08060B4C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060B4C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x294]
	cmp	r2, r5
	bne	.L08060B3C
.L08060B56:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xd0]
	cmp	r1, #1
	bne	.L08060B72
	cmp	r5, #0
	beq	.L08060B6E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060B6E:
	adds	r5, #0x10
	b	.L08060B94
.L08060B72:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060B92
.L08060B7A:
	cmp	r2, #0
	beq	.L08060B8A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060B8A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08060B7A
.L08060B92:
	adds	r5, r2, #0
.L08060B94:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060BA4
.L08060B9E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08060B9E
.L08060BA4:
	cmp	r0, #0
	beq	.L08060BAC
	bl	func_080CFAE4
.L08060BAC:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08060BB8:
	ldr	r2, [sp, #0x1c4]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x2c]
	add	r0, sp, #0x38
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x20
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08060BF8
	cmp	r1, #0
	beq	.L08060BE8
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060BE8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08060CBC
	.word	0x084D90F8
	.word	0x05000060
.L08060BF8:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0xd8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x294]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xd4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08060C14
	adds	r0, r1, #0
.L08060C14:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08060C32
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08060C36
	mov	r0, r8
	bl	func_080D3378
	b	.L08060C36
.L08060C32:
	movs	r0, #0
	mov	r8, r0
.L08060C36:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L08060C54
.L08060C40:
	cmp	r3, #0
	beq	.L08060C50
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060C50:
	adds	r2, #0x10
	adds	r3, #0x10
.L08060C54:
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L08060C40
	adds	r5, r3, #0
	ldr	r1, [sp, #0xd8]
	cmp	r1, #1
	bne	.L08060C76
	cmp	r5, #0
	beq	.L08060C72
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060C72:
	adds	r5, #0x10
	b	.L08060C98
.L08060C76:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060C96
.L08060C7E:
	cmp	r2, #0
	beq	.L08060C8E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060C8E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08060C7E
.L08060C96:
	adds	r5, r2, #0
.L08060C98:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060CA8
.L08060CA2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08060CA2
.L08060CA8:
	cmp	r0, #0
	beq	.L08060CB0
	bl	func_080CFAE4
.L08060CB0:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08060CBC:
	ldr	r1, [sp, #0x1c4]
	ldr	r0, [r1]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x34]
	movs	r3, #0x5d
	lsls	r2, r3, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0x38
	movs	r3, #0x20
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08060D00
	cmp	r1, #0
	beq	.L08060CF4
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060CF4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08060DC8
	.word	0x084D9438
.L08060D00:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0xe0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x294]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xdc
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08060D1C
	adds	r0, r1, #0
.L08060D1C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08060D3A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08060D3E
	mov	r0, r8
	bl	func_080D3378
	b	.L08060D3E
.L08060D3A:
	movs	r0, #0
	mov	r8, r0
.L08060D3E:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x294]
	cmp	r2, r4
	beq	.L08060D66
.L08060D4C:
	cmp	r3, #0
	beq	.L08060D5C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060D5C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x294]
	cmp	r2, r5
	bne	.L08060D4C
.L08060D66:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xe0]
	cmp	r1, #1
	bne	.L08060D82
	cmp	r5, #0
	beq	.L08060D7E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060D7E:
	adds	r5, #0x10
	b	.L08060DA4
.L08060D82:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060DA2
.L08060D8A:
	cmp	r2, #0
	beq	.L08060D9A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060D9A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08060D8A
.L08060DA2:
	adds	r5, r2, #0
.L08060DA4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060DB4
.L08060DAE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08060DAE
.L08060DB4:
	cmp	r0, #0
	beq	.L08060DBC
	bl	func_080CFAE4
.L08060DBC:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08060DC8:
	ldr	r2, [sp, #0x1c4]
	ldr	r0, [r2]
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x2c]
	add	r0, sp, #0x38
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x20
	bl	func_08008F14
	mov	sb, sl
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08060E08
	cmp	r1, #0
	beq	.L08060DF8
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060DF8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08060ECC
	.word	0x084D94B8
	.word	0x05000080
.L08060E08:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0xe8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x294]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xe4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08060E24
	adds	r0, r1, #0
.L08060E24:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08060E42
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08060E46
	mov	r0, r8
	bl	func_080D3378
	b	.L08060E46
.L08060E42:
	movs	r0, #0
	mov	r8, r0
.L08060E46:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L08060E64
.L08060E50:
	cmp	r3, #0
	beq	.L08060E60
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060E60:
	adds	r2, #0x10
	adds	r3, #0x10
.L08060E64:
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L08060E50
	adds	r5, r3, #0
	ldr	r1, [sp, #0xe8]
	cmp	r1, #1
	bne	.L08060E86
	cmp	r5, #0
	beq	.L08060E82
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060E82:
	adds	r5, #0x10
	b	.L08060EA8
.L08060E86:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060EA6
.L08060E8E:
	cmp	r2, #0
	beq	.L08060E9E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060E9E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08060E8E
.L08060EA6:
	adds	r5, r2, #0
.L08060EA8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08060EB8
.L08060EB2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08060EB2
.L08060EB8:
	cmp	r0, #0
	beq	.L08060EC0
	bl	func_080CFAE4
.L08060EC0:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08060ECC:
	movs	r0, #4
	str	r0, [sp, #0x1d0]
	movs	r0, #0x20
	movs	r1, #0
	mov	r2, sl
	strh	r0, [r2]
	str	r1, [r2, #4]
	ldr	r0, [pc, #0x30]
	str	r0, [r2, #8]
	ldr	r0, [pc, #0x30]
	str	r0, [r2, #0xc]
	ldr	r3, [sp, #0x1c4]
	ldr	r4, [pc, #0x2c]
	adds	r6, r3, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08060F18
	cmp	r1, #0
	beq	.L08060F00
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08060F00:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r3, #7
	str	r3, [sp, #0x210]
	b	.L08060FF0
	.word	0x084D8F38
	.word	0x084D8FB8
	.word	0x00000594
.L08060F18:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0xf0
	str	r0, [r1]
	ldr	r3, [r6]
	ldr	r4, [sp, #0x294]
	subs	r0, r4, r3
	asrs	r4, r0, #4
	add	r0, sp, #0xec
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sb, r1
	adds	r1, r3, #0
	cmp	r4, r2
	bhs	.L08060F38
	mov	r0, sb
.L08060F38:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08060F58
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08060F54
	mov	r0, r8
	bl	func_080D3378
.L08060F54:
	ldr	r1, [r6]
	b	.L08060F5C
.L08060F58:
	movs	r0, #0
	mov	r8, r0
.L08060F5C:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r3, r1, #0
	adds	r2, r5, #0
	ldr	r5, [sp, #0x1d0]
	adds	r5, #3
	str	r5, [sp, #0x210]
	ldr	r7, [sp, #0x294]
	cmp	r3, r7
	beq	.L08060F8A
.L08060F70:
	cmp	r2, #0
	beq	.L08060F80
	adds	r0, r2, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08060F80:
	adds	r3, #0x10
	adds	r2, #0x10
	ldr	r0, [sp, #0x294]
	cmp	r3, r0
	bne	.L08060F70
.L08060F8A:
	adds	r5, r2, #0
	mov	r2, sb
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L08060FA8
	cmp	r5, #0
	beq	.L08060FA4
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08060FA4:
	adds	r5, #0x10
	b	.L08060FCA
.L08060FA8:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08060FC8
.L08060FB0:
	cmp	r2, #0
	beq	.L08060FC0
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08060FC0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08060FB0
.L08060FC8:
	adds	r5, r2, #0
.L08060FCA:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08060FDA
.L08060FD4:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08060FD4
.L08060FDA:
	cmp	r1, #0
	beq	.L08060FE4
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08060FE4:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08060FF0:
	ldr	r2, [sp, #0x1c4]
	ldr	r3, [pc, #0x84]
	adds	r0, r2, r3
	ldr	r0, [r0]
	ldr	r4, [pc, #0x80]
	adds	r0, r0, r4
	ldr	r0, [r0]
	ldr	r5, [sp, #0x1cc]
	ldr	r1, [r5, #0x18]
	ldr	r7, [sp, #0x1d0]
	lsls	r4, r7, #6
	adds	r1, r1, r4
	adds	r1, #0x2c
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r5, #0x20
	str	r5, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r1, [sp, #0x1cc]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x2e
	ldr	r2, [sp, #0x1f0]
	lsrs	r1, r2, #0x10
	movs	r4, #0
	str	r4, [sp]
	str	r5, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x210]
	str	r3, [sp, #0x1d0]
	lsls	r0, r3, #3
	mov	r5, sl
	strh	r0, [r5]
	str	r4, [r5, #4]
	ldr	r0, [pc, #0x40]
	str	r0, [r5, #8]
	ldr	r0, [pc, #0x40]
	str	r0, [r5, #0xc]
	ldr	r7, [sp, #0x1c4]
	ldr	r0, [pc, #0x3c]
	adds	r6, r7, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0806108C
	cmp	r1, #0
	beq	.L08061064
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08061064:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r5, [sp, #0x1d0]
	lsls	r5, r5, #6
	str	r5, [sp, #0x220]
	ldr	r7, [sp, #0x1d0]
	adds	r7, #4
	str	r7, [sp, #0x214]
	b	.L0806116A
	.word	0x0000058C
	.word	0x00001AA8
	.word	0x084D7878
	.word	0x084D78F8
	.word	0x00000594
.L0806108C:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0xf8
	str	r0, [r1]
	ldr	r3, [r6]
	ldr	r2, [sp, #0x294]
	subs	r0, r2, r3
	asrs	r4, r0, #4
	add	r0, sp, #0xf4
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sb, r1
	adds	r1, r3, #0
	cmp	r4, r2
	bhs	.L080610AC
	mov	r0, sb
.L080610AC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080610CC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080610C8
	mov	r0, r8
	bl	func_080D3378
.L080610C8:
	ldr	r1, [r6]
	b	.L080610D0
.L080610CC:
	movs	r0, #0
	mov	r8, r0
.L080610D0:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r3, r1, #0
	adds	r2, r5, #0
	ldr	r4, [sp, #0x1d0]
	lsls	r4, r4, #6
	str	r4, [sp, #0x220]
	ldr	r5, [sp, #0x1d0]
	adds	r5, #4
	str	r5, [sp, #0x214]
	ldr	r7, [sp, #0x294]
	cmp	r3, r7
	beq	.L08061104
.L080610EA:
	cmp	r2, #0
	beq	.L080610FA
	adds	r0, r2, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080610FA:
	adds	r3, #0x10
	adds	r2, #0x10
	ldr	r0, [sp, #0x294]
	cmp	r3, r0
	bne	.L080610EA
.L08061104:
	adds	r5, r2, #0
	mov	r2, sb
	ldr	r1, [r2]
	cmp	r1, #1
	bne	.L08061122
	cmp	r5, #0
	beq	.L0806111E
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L0806111E:
	adds	r5, #0x10
	b	.L08061144
.L08061122:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08061142
.L0806112A:
	cmp	r2, #0
	beq	.L0806113A
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L0806113A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806112A
.L08061142:
	adds	r5, r2, #0
.L08061144:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08061154
.L0806114E:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L0806114E
.L08061154:
	cmp	r1, #0
	beq	.L0806115E
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0806115E:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806116A:
	movs	r4, #0xc
	movs	r5, #2
	add	r0, sp, #0xfc
	strh	r4, [r0]
	ldr	r2, [sp, #0x248]
	strh	r5, [r2, #2]
	ldr	r0, [r0]
	ldr	r1, [sp, #0x20c]
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r3, [sp, #0x1c4]
	ldr	r7, [pc, #0x60]
	adds	r0, r3, r7
	ldr	r0, [r0]
	ldr	r1, [pc, #0x5c]
	adds	r0, r0, r1
	bl	func_0800E4C0
	adds	r1, r0, #0
	add	r0, sp, #0x100
	strh	r4, [r0]
	ldr	r2, [sp, #0x24c]
	strh	r5, [r2, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	ldr	r1, [sp, #0x20c]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r3, [sp, #0x1c4]
	ldr	r0, [r3]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r6, r0, #0
	add	r0, sp, #0x48
	ldr	r1, [sp, #0x20c]
	ldr	r2, [pc, #0x30]
	bl	func_08008F14
	ldr	r4, [sp, #0x228]
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080611F0
	cmp	r1, #0
	beq	.L080611DC
	adds	r0, r1, #0
	adds	r1, r4, #0
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080611DC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080612BC
	.word	0x0000058C
	.word	0x00001BD8
	.word	0x06003000
.L080611F0:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r2, sp, #0x108
	str	r0, [r2]
	ldr	r0, [r6]
	ldr	r3, [sp, #0x294]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r1, sp, #0x104
	str	r4, [r1]
	adds	r3, r2, #0
	ldr	r0, [r2]
	cmp	r4, r0
	bhs	.L0806120E
	adds	r1, r3, #0
.L0806120E:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0806122C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08061230
	mov	r0, r8
	bl	func_080D3378
	b	.L08061230
.L0806122C:
	movs	r0, #0
	mov	r8, r0
.L08061230:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x294]
	cmp	r2, r4
	beq	.L08061258
.L0806123E:
	cmp	r3, #0
	beq	.L0806124E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806124E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x294]
	cmp	r2, r5
	bne	.L0806123E
.L08061258:
	adds	r5, r3, #0
	add	r0, sp, #0x108
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08061276
	cmp	r5, #0
	beq	.L08061272
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061272:
	adds	r5, #0x10
	b	.L08061298
.L08061276:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08061296
.L0806127E:
	cmp	r2, #0
	beq	.L0806128E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0806128E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0806127E
.L08061296:
	adds	r5, r2, #0
.L08061298:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080612A8
.L080612A2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080612A2
.L080612A8:
	cmp	r0, #0
	beq	.L080612B0
	bl	func_080CFAE4
.L080612B0:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080612BC:
	ldr	r2, [sp, #0x1cc]
	ldr	r0, [r2, #0x18]
	ldr	r3, [sp, #0x220]
	adds	r0, r0, r3
	adds	r0, #4
	movs	r1, #0xc0
	lsls	r1, r1, #1
	movs	r2, #0
	str	r2, [sp]
	movs	r6, #0x20
	str	r6, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	ldr	r5, [sp, #0x1c4]
	ldr	r7, [pc, #0xbc]
	adds	r4, r5, r7
	ldr	r0, [r4]
	ldr	r5, [pc, #0xbc]
	adds	r0, r0, r5
	bl	func_0800E51C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0806130E
	ldr	r1, [sp, #0x1d0]
	adds	r1, #2
	ldr	r2, [sp, #0x1cc]
	ldr	r0, [r2, #0x18]
	lsls	r1, r1, #6
	adds	r0, r0, r1
	adds	r0, #4
	movs	r1, #0x5d
	movs	r2, #4
	str	r2, [sp]
	str	r6, [sp, #4]
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
.L0806130E:
	ldr	r0, [r4]
	adds	r0, r0, r5
	bl	func_0800E510
	adds	r6, r0, #0
	movs	r4, #0
	cmp	r4, r6
	bhs	.L0806134E
	ldr	r0, [sp, #0x1d0]
	adds	r0, #2
	lsls	r0, r0, #6
	mov	r8, r0
	movs	r5, #8
	movs	r3, #0x5c
	lsls	r7, r3, #0x10
.L0806132C:
	ldr	r1, [sp, #0x1cc]
	ldr	r0, [r1, #0x18]
	add	r0, r8
	adds	r0, r0, r5
	movs	r1, #3
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r7, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #2
	adds	r4, #1
	cmp	r4, r6
	blo	.L0806132C
.L0806134E:
	ldr	r2, [sp, #0x214]
	str	r2, [sp, #0x1d0]
	ldr	r3, [sp, #0x1c4]
	ldr	r5, [pc, #0x44]
	adds	r4, r3, r5
	ldr	r0, [r4]
	ldr	r7, [pc, #0x48]
	adds	r0, r0, r7
	bl	func_0809FF3C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0806136C
	bl	func_08061B44
.L0806136C:
	ldr	r0, [r4]
	adds	r1, r7, #0
	adds	r0, r0, r1
	bl	func_0809FEC8
	str	r0, [sp, #0x1d4]
	ldr	r0, [r4]
	adds	r2, r7, #0
	adds	r0, r0, r2
	ldr	r1, [sp, #0x1d4]
	bl	func_0809FC30
	str	r0, [sp, #0x1d8]
	ldr	r0, [sp, #0x1d4]
	subs	r0, #3
	cmp	r0, #0x1c
	bls	.L08061390
	b	.L08061498
.L08061390:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000058C
	.word	0x00001BD8
	.word	0x00001CD4
	.word	0x080613AC
	.word	0x08061420
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061434
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061448
	.word	0x08061498
	.word	0x08061470
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x0806145C
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061498
	.word	0x08061484
	.word	0x46534802
	.word	0x48026098
	.word	0xE03760D8
	.word	0x084D79B8
	.word	0x084D7A38
	.word	0x46544802
	.word	0x480260A0
	.word	0xE02D60E0
	.word	0x084D8DF8
	.word	0x084D8E78
	.word	0x46554802
	.word	0x480260A8
	.word	0xE02360E8
	.word	0x084D8458
	.word	0x084D84D8
	.word	0x46574802
	.word	0x480260B8
	.word	0xE01960F8
	.word	0x084D8818
	.word	0x084D8898
	.word	0x46514802
	.word	0x48026088
	.word	0xE00F60C8
	.word	0x084D8FD8
	.word	0x084D9058
	.word	0x46524802
	.word	0x48026090
	.word	0xE00560D0
	.word	0x084D83B8
	.word	0x084D8438
.L08061498:
	movs	r3, #0
	str	r3, [sp, #0x1d8]
	ldr	r4, [sp, #0x1d0]
	adds	r4, #5
	str	r4, [sp, #0x218]
	ldr	r5, [sp, #0x1d8]
	cmp	r5, #0
	bne	.L080614AA
	b	.L080617E8
.L080614AA:
	ldr	r7, [sp, #0x1d0]
	lsls	r0, r7, #3
	movs	r1, #0
	mov	r2, sl
	strh	r0, [r2]
	str	r1, [r2, #4]
	ldr	r3, [sp, #0x1c4]
	ldr	r4, [pc, #0x50]
	adds	r6, r3, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08061514
	cmp	r1, #0
	beq	.L080614D4
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L080614D4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r3, [sp, #0x1d0]
	lsls	r3, r3, #6
	str	r3, [sp, #0x220]
	movs	r4, #0x8a
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x250]
	ldr	r5, [sp, #0x1c4]
	ldr	r7, [pc, #0x24]
	adds	r5, r5, r7
	mov	sb, r5
	movs	r0, #0x8c
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x254]
	movs	r1, #0x92
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x258]
	movs	r2, #0x94
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x25c]
	b	.L0806161C
	.word	0x05940000
	.word	0x0C5C0000
	.byte	0x00
	.byte	0x00
.L08061514:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0x110
	str	r0, [r1]
	ldr	r2, [r6]
	ldr	r3, [sp, #0x294]
	subs	r0, r3, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x10c
	str	r4, [r0]
	adds	r5, r1, #0
	ldr	r0, [r1]
	add	r3, sp, #0x10c
	adds	r1, r2, #0
	cmp	r4, r0
	bhs	.L08061536
	adds	r3, r5, #0
.L08061536:
	ldr	r0, [r3]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08061556
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08061552
	mov	r0, r8
	bl	func_080D3378
.L08061552:
	ldr	r1, [r6]
	b	.L0806155A
.L08061556:
	movs	r0, #0
	mov	r8, r0
.L0806155A:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r4, [sp, #0x1d0]
	lsls	r4, r4, #6
	str	r4, [sp, #0x220]
	movs	r5, #0x8a
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x250]
	ldr	r7, [sp, #0x1c4]
	ldr	r0, [pc, #0x24]
	adds	r7, r7, r0
	mov	sb, r7
	movs	r1, #0x8c
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x254]
	movs	r4, #0x92
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x258]
	movs	r5, #0x94
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x25c]
	ldr	r7, [sp, #0x1d0]
	adds	r7, #5
	str	r7, [sp, #0x218]
	b	.L080615B0
	.word	0x00000C5C
.L0806159C:
	cmp	r3, #0
	beq	.L080615AC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080615AC:
	adds	r2, #0x10
	adds	r3, #0x10
.L080615B0:
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L0806159C
	adds	r5, r3, #0
	add	r0, sp, #0x110
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080615D4
	cmp	r5, #0
	beq	.L080615D0
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L080615D0:
	adds	r5, #0x10
	b	.L080615F6
.L080615D4:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080615F4
.L080615DC:
	cmp	r2, #0
	beq	.L080615EC
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L080615EC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080615DC
.L080615F4:
	adds	r5, r2, #0
.L080615F6:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L08061606
.L08061600:
	adds	r0, #0x10
	cmp	r0, r3
	bne	.L08061600
.L08061606:
	cmp	r1, #0
	beq	.L08061610
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08061610:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0806161C:
	movs	r4, #0xc
	movs	r5, #2
	add	r0, sp, #0x114
	strh	r4, [r0]
	ldr	r1, [sp, #0x250]
	strh	r5, [r1, #2]
	ldr	r0, [r0]
	mov	r1, sb
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r2, [sp, #0x1c4]
	ldr	r3, [pc, #0x60]
	adds	r0, r2, r3
	ldr	r0, [r0]
	ldr	r7, [pc, #0x60]
	adds	r0, r0, r7
	ldr	r1, [sp, #0x1d4]
	bl	func_0809F874
	adds	r1, r0, #0
	add	r0, sp, #0x118
	strh	r4, [r0]
	ldr	r2, [sp, #0x254]
	strh	r5, [r2, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	mov	r1, sb
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r3, [sp, #0x1c4]
	ldr	r0, [r3]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r6, r0, #0
	add	r0, sp, #0x48
	mov	r1, sb
	ldr	r2, [pc, #0x30]
	bl	func_08008F14
	ldr	r4, [sp, #0x228]
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080616A4
	cmp	r1, #0
	beq	.L08061690
	adds	r0, r1, #0
	adds	r1, r4, #0
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061690:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08061772
	.word	0x0000058C
	.word	0x00001CD4
	.word	0x06003300
.L080616A4:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0x120
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0x294]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x11c
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x11c
	cmp	r4, r0
	bhs	.L080616C4
	adds	r1, r2, #0
.L080616C4:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080616E2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080616E6
	mov	r0, r8
	bl	func_080D3378
	b	.L080616E6
.L080616E2:
	movs	r0, #0
	mov	r8, r0
.L080616E6:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x294]
	cmp	r2, r4
	beq	.L0806170E
.L080616F4:
	cmp	r3, #0
	beq	.L08061704
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061704:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x294]
	cmp	r2, r5
	bne	.L080616F4
.L0806170E:
	adds	r5, r3, #0
	add	r0, sp, #0x120
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0806172C
	cmp	r5, #0
	beq	.L08061728
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061728:
	adds	r5, #0x10
	b	.L0806174E
.L0806172C:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0806174C
.L08061734:
	cmp	r2, #0
	beq	.L08061744
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061744:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08061734
.L0806174C:
	adds	r5, r2, #0
.L0806174E:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0806175E
.L08061758:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08061758
.L0806175E:
	cmp	r0, #0
	beq	.L08061766
	bl	func_080CFAE4
.L08061766:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08061772:
	ldr	r2, [sp, #0x1cc]
	ldr	r0, [r2, #0x18]
	ldr	r3, [sp, #0x220]
	adds	r0, r0, r3
	adds	r0, #4
	movs	r1, #0xcc
	lsls	r1, r1, #1
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #0xa
	add	r4, sp, #0x124
	str	r0, [r4]
	ldr	r0, [sp, #0x1d8]
	bl	func_0809DED0
	ldr	r1, [pc, #0xcc]
	bl	func_080D0692
	add	r1, sp, #0x128
	str	r0, [r1]
	ldr	r1, [r4]
	ldr	r2, [sp, #0x258]
	cmp	r1, r0
	bls	.L080617B0
	ldr	r2, [sp, #0x25c]
.L080617B0:
	ldr	r6, [r2]
	movs	r4, #0
	cmp	r4, r6
	bhs	.L080617E8
	ldr	r0, [sp, #0x1d0]
	adds	r0, #2
	lsls	r0, r0, #6
	mov	r8, r0
	movs	r5, #8
	movs	r0, #0x58
	lsls	r7, r0, #0x10
.L080617C6:
	ldr	r1, [sp, #0x1cc]
	ldr	r0, [r1, #0x18]
	add	r0, r8
	adds	r0, r0, r5
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r7, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #2
	adds	r4, #1
	cmp	r4, r6
	blo	.L080617C6
.L080617E8:
	ldr	r2, [sp, #0x1c4]
	ldr	r3, [pc, #0x84]
	adds	r0, r2, r3
	ldr	r0, [r0]
	ldr	r4, [pc, #0x80]
	adds	r0, r0, r4
	bl	func_0809FDBC
	str	r0, [sp, #0x1dc]
	cmp	r0, #0
	bne	.L08061800
	b	.L08061B40
.L08061800:
	ldr	r5, [sp, #0x1d0]
	lsls	r0, r5, #3
	mov	r7, sl
	strh	r0, [r7]
	movs	r0, #0x78
	str	r0, [r7, #4]
	ldr	r0, [pc, #0x68]
	str	r0, [r7, #8]
	ldr	r0, [pc, #0x68]
	str	r0, [r7, #0xc]
	ldr	r0, [sp, #0x1c4]
	ldr	r1, [pc, #0x68]
	adds	r6, r0, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08061884
	cmp	r1, #0
	beq	.L08061832
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08061832:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r5, [sp, #0x1d0]
	lsls	r5, r5, #6
	str	r5, [sp, #0x220]
	movs	r7, #0x9a
	lsls	r7, r7, #1
	add	r7, sp, r7
	str	r7, [sp, #0x264]
	ldr	r0, [sp, #0x1c4]
	movs	r1, #0xf6
	lsls	r1, r1, #4
	adds	r0, r0, r1
	mov	sb, r0
	movs	r2, #0x9c
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x268]
	movs	r3, #0xa2
	lsls	r3, r3, #1
	add	r3, sp, r3
	str	r3, [sp, #0x26c]
	movs	r4, #0xa4
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x270]
	b	.L08061988
	.word	0x19990000
	.word	0x058C0000
	.word	0x1CD40000
	.word	0x7A580000
	.word	0x7AD8084D
	.word	0x0594084D
	.byte	0x00
	.byte	0x00
.L08061884:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0x130
	str	r0, [r1]
	ldr	r2, [r6]
	ldr	r5, [sp, #0x294]
	subs	r0, r5, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x12c
	str	r4, [r0]
	adds	r5, r1, #0
	ldr	r0, [r1]
	add	r3, sp, #0x12c
	adds	r1, r2, #0
	cmp	r4, r0
	bhs	.L080618A6
	adds	r3, r5, #0
.L080618A6:
	ldr	r0, [r3]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080618C6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080618C2
	mov	r0, r8
	bl	func_080D3378
.L080618C2:
	ldr	r1, [r6]
	b	.L080618CA
.L080618C6:
	movs	r0, #0
	mov	r8, r0
.L080618CA:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r7, [sp, #0x1d0]
	lsls	r7, r7, #6
	str	r7, [sp, #0x220]
	movs	r0, #0x9a
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x264]
	ldr	r1, [sp, #0x1c4]
	movs	r4, #0xf6
	lsls	r4, r4, #4
	adds	r1, r1, r4
	mov	sb, r1
	movs	r5, #0x9c
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x268]
	movs	r7, #0xa2
	lsls	r7, r7, #1
	add	r7, sp, r7
	str	r7, [sp, #0x26c]
	movs	r0, #0xa4
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x270]
	ldr	r1, [sp, #0x294]
	cmp	r2, r1
	beq	.L08061922
.L08061908:
	cmp	r3, #0
	beq	.L08061918
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061918:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x294]
	cmp	r2, r0
	bne	.L08061908
.L08061922:
	adds	r5, r3, #0
	add	r0, sp, #0x130
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08061940
	cmp	r5, #0
	beq	.L0806193C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L0806193C:
	adds	r5, #0x10
	b	.L08061962
.L08061940:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08061960
.L08061948:
	cmp	r2, #0
	beq	.L08061958
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [sp, #0x44]
	str	r1, [r0]
.L08061958:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08061948
.L08061960:
	adds	r5, r2, #0
.L08061962:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L08061972
.L0806196C:
	adds	r0, #0x10
	cmp	r0, r3
	bne	.L0806196C
.L08061972:
	cmp	r1, #0
	beq	.L0806197C
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0806197C:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r7, [sp, #0x298]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08061988:
	movs	r4, #0xc
	movs	r5, #2
	add	r0, sp, #0x134
	strh	r4, [r0]
	ldr	r1, [sp, #0x264]
	strh	r5, [r1, #2]
	ldr	r0, [r0]
	mov	r1, sb
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [sp, #0x1dc]
	bl	func_0809E504
	adds	r1, r0, #0
	add	r0, sp, #0x138
	strh	r4, [r0]
	ldr	r2, [sp, #0x268]
	strh	r5, [r2, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	mov	r1, sb
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r3, [sp, #0x1c4]
	ldr	r0, [r3]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r6, r0, #0
	add	r0, sp, #0x48
	mov	r1, sb
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	ldr	r4, [sp, #0x228]
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080619FC
	cmp	r1, #0
	beq	.L080619F0
	adds	r0, r1, #0
	adds	r1, r4, #0
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080619F0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08061ACA
	.word	0x06003600
.L080619FC:
	str	r1, [sp, #0x294]
	movs	r0, #1
	add	r1, sp, #0x140
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0x294]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x13c
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x13c
	cmp	r4, r0
	bhs	.L08061A1C
	adds	r1, r2, #0
.L08061A1C:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08061A3A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08061A3E
	mov	r0, r8
	bl	func_080D3378
	b	.L08061A3E
.L08061A3A:
	movs	r0, #0
	mov	r8, r0
.L08061A3E:
	adds	r5, r0, #0
	str	r5, [sp, #0x298]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x294]
	cmp	r2, r4
	beq	.L08061A66
.L08061A4C:
	cmp	r3, #0
	beq	.L08061A5C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061A5C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x294]
	cmp	r2, r5
	bne	.L08061A4C
.L08061A66:
	adds	r5, r3, #0
	add	r0, sp, #0x140
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08061A84
	cmp	r5, #0
	beq	.L08061A80
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061A80:
	adds	r5, #0x10
	b	.L08061AA6
.L08061A84:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08061AA4
.L08061A8C:
	cmp	r2, #0
	beq	.L08061A9C
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08061A9C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08061A8C
.L08061AA4:
	adds	r5, r2, #0
.L08061AA6:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08061AB6
.L08061AB0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08061AB0
.L08061AB6:
	cmp	r0, #0
	beq	.L08061ABE
	bl	func_080CFAE4
.L08061ABE:
	ldr	r0, [sp, #0x298]
	add	r0, r8
	ldr	r1, [sp, #0x298]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08061ACA:
	ldr	r2, [sp, #0x1cc]
	ldr	r0, [r2, #0x18]
	ldr	r3, [sp, #0x220]
	adds	r0, r0, r3
	adds	r0, #0x22
	movs	r1, #0xd8
	lsls	r1, r1, #1
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #0xa
	add	r4, sp, #0x144
	str	r0, [r4]
	ldr	r0, [sp, #0x1dc]
	bl	func_0809DD74
	movs	r1, #0x19
	bl	func_080D0692
	add	r1, sp, #0x148
	str	r0, [r1]
	ldr	r1, [r4]
	ldr	r2, [sp, #0x26c]
	cmp	r1, r0
	bls	.L08061B08
	ldr	r2, [sp, #0x270]
.L08061B08:
	ldr	r6, [r2]
	movs	r4, #0
	cmp	r4, r6
	bhs	.L08061B40
	ldr	r0, [sp, #0x1d0]
	adds	r0, #2
	lsls	r0, r0, #6
	mov	r8, r0
	movs	r5, #0x26
	movs	r0, #0x58
	lsls	r7, r0, #0x10
.L08061B1E:
	ldr	r1, [sp, #0x1cc]
	ldr	r0, [r1, #0x18]
	add	r0, r8
	adds	r0, r0, r5
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r7, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r5, #2
	adds	r4, #1
	cmp	r4, r6
	blo	.L08061B1E
.L08061B40:
	ldr	r2, [sp, #0x218]
	str	r2, [sp, #0x1d0]
	.size func_0805FC58, .-func_0805FC58
